#!/usr/bin/env python3
"""Juega el campeonato entero con las teclas y guarda lo pulsado en src/guiones.json. Tarda del orden de media hora: solo hace falta
para volver a buscarlo; las escenas y los tests repiten lo guardado.

En cada Gran Premio da unas vueltas de entrenamientos, corre, y si no gana lo intenta otra vez dejando pasar antes unos cuadros mas (con
eso cambia el azar del juego). El guion que queda es una sola partida seguida, del menu al final.
"""
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
from partida import CUALQUIERA, HZ, MENU, PASO, Guion, Partida, PilotoRapido  # noqa: E402

RUTA = os.path.join(F.RAIZ, "src", "guiones.json")


def tanda(u, hasta=None):
    """Conduce hasta que el programa espera algo. hasta(g, vueltas): cuando dejarlo."""
    g = u.g
    p, s, antes, vueltas = PilotoRapido(g), PASO, None, 0
    n = 0
    while s == PASO:
        n += 1
        if n > 4000:
            return u.abandona()
        s = u.paso(p.mandos())
        if s != PASO:
            break
        v = g.mia.vuelta
        if antes is not None and antes & 0x80 and not v & 0x80:
            vueltas += 1
            if hasta and hasta(g, vueltas):
                return u.abandona()
        antes = v
    return s


def premio(u, esperas, quiero):
    """Un Gran Premio desde el menu de la competicion."""
    g = u.g
    u.espera(1 + 7 * esperas)
    s = u.tecla("2")
    if s == CUALQUIERA:                                # la ficha del circuito
        s = u.tecla("espacio")
    n = g.w(0xFC79)
    base = F.circuito(n)["base"]
    s = tanda(u, lambda g, v: v > 1 and g.w(0xFC7B) <= base + 1 or v == 4)
    mejor = g.w(0xFC7B)
    # la parrilla
    while s == CUALQUIERA:
        s = u.tecla("i" if g.mem[g.z.sp] == 0x8C and g.mem[g.z.sp + 1] == 0x78 else "r")
    if s == PASO:
        s = tanda(u)
    puntos = [g.mem[0x9410 + 16 * k] for k in range(12)]
    return s, mejor, puntos


def main():
    g = Partida()
    u = Guion(g)
    u.tecla("1")
    foto = g.guarda()
    antes = [0] * 12
    for n in range(7):
        mejor = None
        for e in range(4):
            g.vuelve(foto)
            v = u.copia()
            s, t, puntos = premio(v, e, None)
            gana = puntos[0] - antes[0]
            print("premio %d, intento %d: %d s, +%d, %s, %.0f s de juego" % (n, e, t, gana, puntos, g.ciclos / HZ), flush=True)
            if mejor is None or gana > mejor[0]:
                mejor = gana, v, g.guarda(), s, puntos
            if gana == 20:
                break
        _gana, u, foto, s, antes = mejor
        g.vuelve(foto)
        while s == CUALQUIERA:
            s = u.tecla("espacio")
        foto = g.guarda()
        with open(RUTA, "w", encoding="utf-8", newline="\n") as f:
            json.dump({"campeonato": u.o}, f, separators=(",", ":"))
    print("puntos", antes)


if __name__ == "__main__":
    main()
