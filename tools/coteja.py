#!/usr/bin/env python3
"""Lo que dibuja tools/pintor.py desde la cinta contra la VRAM del juego ejecutado (tools/maquina.py), punto a punto.

Espejo juega y, cada vez que el juego borra, pinta un decorado, un plano, una letra o un paso de carrera, lo repite con el pintor en otra
pantalla. Lo unico que le pide al juego es que pinta y donde (numero de decorado, letra, posicion de cada moto y de la camara).

Uso: coteja.py
"""
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import pintor as P  # noqa: E402
from partida import PASO, Partida, repite  # noqa: E402

LETRA = 0xCB29


def dif(li, g):
    return int((li.puntos() != g.indices()).sum())


def cuadro(li, g):
    """Un paso de carrera entero, desde el estado del juego en 0x9E58."""
    camx, camy = g.camara
    p = P.Pista(F.mapa(g.w(0xFC79)), camx, camy)
    ms = [(m.estado, m.x, m.y, m.dibujo, m.pinta) for m in g.motos()]
    P.pon_motos(p, ms)
    P.pon_salida(p, g.w(0xFC85), g.w(0xFC87))
    sitio, sube = g.w(0x85A2), g.w(0x85A5)
    if g.w(0xCFC7) and (sitio == 0x85BD or sitio == 0x85A4):
        P.pon_semaforo(p, sube if sitio == 0x85A4 else 0)
        P.color_semaforo(li, 0x21 if sitio == 0x85A4 else g.w(0xCFC7) & 255)
    p.vuelca(li)
    k = g.mem[0x7E44]
    li.sprite = P.sprite_moto(ms[k], camx, camy) if k < len(ms) else li.sprite
    return li


class Espejo(Partida):
    """El juego, y al lado lo mismo dibujado por el pintor: cada orden de dibujar del juego (borrar, decorado, plano, letra, paso de
    carrera) se repite con las rutinas de tools/pintor.py. mira() cuenta los puntos distintos."""
    ORDENES = {0xC763: "borra", 0x92AE: "decorado", 0x9387: "cortina", 0x725F: "plano", LETRA: "letra", PASO: "carrera"}

    def __init__(self, li=None):
        self.li = None
        super().__init__()
        self.li = li or P.menu()

    def hasta_pc(self, *pcs, tope=400_000_000):
        if self.li is None:
            return super().hasta_pc(*pcs, tope=tope)
        while True:
            p = super().hasta_pc(*pcs, *self.ORDENES, tope=tope)
            if p in self.ORDENES:
                getattr(self, "_" + self.ORDENES[p])()
            if p in pcs:
                return p

    def _borra(self):
        self.li = P.Lienzo()

    def _decorado(self):
        a = self.z.a
        self.li.decorado(a, seguir=a == 11 or a == 9 and self.mem[0x5BB2] != 0xFF)

    def _cortina(self):
        P.cortina(self.li)

    def _plano(self):
        P.plano(self.li, self.mem[0x8E9D])

    def _letra(self):
        a, li = self.z.a, self.li
        if 0x20 <= a < 0x7B:
            li.x, li.y, li.color = self.mem[0xC302], self.mem[0xC301], self.mem[0xC300]
            li.letra(chr(a), doble=bool(self.mem[0xC340]))

    def _carrera(self):
        cuadro(self.li, self)

    def mira(self):
        return dif(self.li, self)


def campeonato(salto=1):
    """El campeonato de src/guiones.json entero, comparado en cada paso de carrera (o uno de cada `salto`) y en cada pantalla.
    {que: [imagenes, puntos distintos]}"""
    with open(os.path.join(F.RAIZ, "src", "guiones.json"), encoding="utf-8") as f:
        o = json.load(f)["campeonato"]
    g, r, n = Espejo(), {"pantallas": [0, 0]}, [0]

    def cam(g, _orden, s):
        if s == PASO:
            n[0] += 1
            if n[0] % salto:
                return
            q = r.setdefault("circuito %d, %s" % (g.w(0xFC79) + 1, "entrenamientos" if g.w(0xFC81) else "carrera"), [0, 0])
        else:
            q = r["pantallas"]
        q[0] += 1
        q[1] += g.mira()
    repite(g, o, cam)
    return r


if __name__ == "__main__":
    t = [0, 0]
    for k, (a, b) in campeonato().items():
        print("%-28s %5d imagenes, %d puntos distintos" % (k, a, b))
        t = [t[0] + a, t[1] + b]
    print("%-28s %5d imagenes, %d puntos distintos" % (("en total",) + tuple(t)))
