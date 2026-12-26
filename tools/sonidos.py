#!/usr/bin/env python3
"""Los sonidos de Aspar GP Master, en MP3: lo que escribe el juego en el PSG, con la hora de cada escritura, pasado por un AY-3-8910.

No hay musica: en toda la cinta solo escriben en el PSG los cuatro efectos (0xCCC5), el motor (0x8FAB) y los pitidos del texto (0xCC31).

Uso: sonidos.py <carpeta>
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np  # noqa: E402
from maquina import CUADRO, HZ  # noqa: E402
from partida import CUALQUIERA, MENU, PASO, Partida, PilotoRapido, espera  # noqa: E402
from psg_sintesis import MUESTREO, a_mp3, sintetiza  # noqa: E402

FINO = 8                                               # trozos por cuadro
EFECTOS = {"caida": (1, 0x9056), "moto_rota": (2, 0x9077), "derrape": (3, 0x908E), "parada": (1, 0x9091)}     # 0xB25B, 0xB26A, 0xB288, 0xB279


def cuadros(ev, t0, t1):
    n = (t1 - t0) * FINO // CUADRO + 1
    r = [[] for _ in range(n)]
    for t, reg, v in ev:
        r[min(n - 1, max(0, (t - t0) * FINO // CUADRO))].append((reg, v))
    return r


def onda(ev, t0, t1, minimo=0.25):
    """El sonido entre dos ciclos, con el volumen que manda el PSG y silencio detras si es muy corto."""
    psg0 = {8: 0, 9: 0, 10: 0}
    w = sintetiza(cuadros(ev, t0, t1), hz=HZ / CUADRO * FINO, psg0=psg0)
    falta = int(minimo * MUESTREO) - len(w)
    return np.concatenate([w, np.zeros(max(falta, MUESTREO // 20), np.int16)])


def en_carrera():
    g = Partida()
    g.toca("1")
    g.toca("1")
    g.toca("espacio")
    return g


def efecto(nombre):
    """El que pide el compilado: p1, lo que dura cada paso, y p2, los datos. Se oye hasta que se para el canal."""
    p1, p2 = EFECTOS[nombre]
    g = en_carrera()
    g.mem[0xCFA1], g.mem[0xCFA2], g.mem[0xCFA3], g.mem[0xCFA4] = p1, 0, p2 & 255, p2 >> 8
    g.sonido()
    g.z.iff = 0
    g.llama(0xCC94)
    t0 = g.ciclos
    canales = (0xCD45, 0xCD4E)
    g.sonido()
    espera(g, 1)
    while any(g.mem[c] for c in canales):
        espera(g, 1)
    espera(g, 1)
    ev = [e for e in g.sonido() if e[1] not in (4, 5, 10)]      # sin el motor, que va parado
    return ev, t0, g.ciclos


def pitidos():
    """El del menu (0xCB1F) al elegir y el chasquido (0xCC1B) de cada letra de la clave."""
    r = {}
    g = Partida()
    for n, d in (("pitido", 0xCB1F), ("tecla", 0xCC1B)):
        g.sonido()
        t0 = g.ciclos
        g.llama(d)
        r[n] = g.sonido(), t0, g.ciclos
    return r


def motor(pasos=150):
    """La salida de Jarama en las practicas y las primeras curvas, con lo que suene."""
    g = en_carrera()
    p = PilotoRapido(g)
    g.sonido()
    t0 = g.ciclos
    for _ in range(pasos):
        g.paso(p.mandos())
    for _ in range(12):
        g.paso(16)
    return g.sonido(), t0, g.ciclos


def todos():
    r = {n: efecto(n) for n in EFECTOS}
    r.update(pitidos())
    r["motor"] = motor()
    return r


if __name__ == "__main__":
    d = sys.argv[1] if len(sys.argv) > 1 else "work/web/audio"
    os.makedirs(d, exist_ok=True)
    for n, (ev, t0, t1) in todos().items():
        w = onda(ev, t0, t1)
        assert np.abs(w).max() > 1000, n + " no suena"
        a_mp3(w, os.path.join(d, n + ".mp3"))
        print("%-12s %5d escrituras %6.2f s (con silencio, %.2f)" % (n, len(ev), (t1 - t0) / HZ, len(w) / MUESTREO), flush=True)
