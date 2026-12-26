#!/usr/bin/env python3
"""La moto del jugador, en Python: las cuentas de 0xA644 a 0xAC90, 0xADC9, 0xB12F y 0x841A transcritas del listado, sin las otras motos.

tests/test_juego.py la compara con el juego paso a paso. Sirve para que el piloto de tools/partida.py pruebe antes de pulsar.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402

TOPE, REPARTO, DERRAPE = 2000, 10, 4                   # 0xA68E, 0xA6A8 y 0xA69A


def _s8(v):
    return v - 256 if v > 127 else v


def alto(v):
    """El byte alto de la velocidad, con signo."""
    return _s8((v & 0xFFFF) >> 8)


def pasos(v):
    """Lo que se mueve (0xB09F): el byte alto, y uno mas si es negativo."""
    return alto(v) + (v < 0)


def acelera(v):
    """0xA994"""
    if v > TOPE:
        return 0
    if v <= 250:
        return 256
    return (TOPE - v) // (TOPE >> 8) // 3


def proporcion(b, c):
    """0x8498: (veces que cabe el menor en el mayor, si gana c)."""
    if b & 0xFE == 0:
        return 15, True
    if b & 0x80:
        b = -(b & 0xFE) - 1 & 255
        if b == 0:
            return 15, True
    a = c & 0xFE
    if a == 0:
        return 15, False
    if a & 0x80:
        a = c = -a - 1 & 255
        if a == 0:
            return 15, False
    gana = a > b
    if gana:
        b, c = c, b
    q, r = divmod(b, c)
    return q + (r >= 2), gana


def _a16(d):
    return 0x90 - d if d & 0x80 else d


def gira(dib, vx, vy):
    """0x841A: el dibujo se acerca un paso, de dieciseis, a la direccion de la velocidad."""
    c, b = alto(vx) & 255, -alto(vy) & 255
    if not b | c:
        return dib
    veces, horizontal = proporcion(b, c)
    e = 6 if veces == 1 else 7 if veces < 7 else 8
    abajo = bool(b & 0x80) and not (e == 8 and horizontal)
    if not horizontal:
        e = 12 - e
    if c & 0x80:
        e = 8 - e
    quiere, hay = _a16(e | (0x80 if abajo else 0)), _a16(dib)
    if quiere == hay:
        return dib
    paso, d = (1, quiere - hay) if quiere > hay else (-1, hay - quiere)
    n = hay + (-paso if d >= 8 else paso) & 15
    return n if n < 9 else 0x90 - n


class Moto:
    """El estado de la moto del jugador. paso(mandos) la mueve una vez; estado pasa a 2 si se rompe y a 9 si se cae."""
    __slots__ = "x y vx vy gx gy derrape dib estado suena".split()

    def __init__(self, x=0, y=0, vx=0, vy=0, gx=0, gy=0, derrape=0, dib=4, estado=1):
        self.x, self.y, self.vx, self.vy, self.gx, self.gy, self.derrape, self.dib, self.estado = x, y, vx, vy, gx, gy, derrape, dib, estado
        self.suena = 0

    def copia(self):
        return Moto(self.x, self.y, self.vx, self.vy, self.gx, self.gy, self.derrape, self.dib, self.estado)

    @staticmethod
    def _roza(g, r):
        if g >= 0:
            g -= r
        if g < 0:
            g += r
        return g

    def _motor(self, m):
        """0xA644"""
        ex, ey = abs(self.gx), abs(self.gy)
        gx, gy = (0 if ex <= 255 else self.gx), (0 if ey <= 255 else self.gy)
        rx = ry = 0
        d = self.dib

        def rozax():
            nonlocal gx, rx
            rx = ex // REPARTO
            gx = self._roza(gx, rx)

        def rozay():
            nonlocal gy, ry
            ry = ey // REPARTO
            gy = self._roza(gy, ry)

        def devuelve():
            """0xA91B"""
            nonlocal gx, gy
            if ex <= TOPE:
                gx += (0 if m & 2 else ry) - (0 if m & 1 else ry)
            if ey <= TOPE:
                gy += (0 if m & 8 else rx) - (0 if m & 4 else rx)

        if not m & 15:
            rozax(), rozay()
        else:
            if not m & 12:
                rozay()
            else:
                rozax()
                if m & 3:
                    rozay()
                if m & 12 != 12:
                    a = acelera(ey)
                    gy += -a if m & 8 else a
                    para = False
                    if m & 4 and not m & 3 and 1 <= d <= 7 and gy >= 0:
                        gy, para, self.suena = 0, True, 3
                    if not para and not m & 3 and 0x81 <= d <= 0x87 and gy < 0:
                        gy, self.suena = 0, 3
            if m & 3 in (1, 2):
                a = acelera(ex)
                gx += a if m & 1 else -a
                if m & 2 and not m & 12 and d & 15 > 4 and gx < 0:
                    gx, self.suena = 0, 3
                elif not m & 12 and d & 15 <= 3 and gx >= 0:
                    gx, self.suena = 0, 3
            devuelve()
        # 0xAB10: el freno/embrague
        if m == 16 and abs(self.vx) + abs(self.vy) <= 512:
            gx = gy = 0
        elif not m & 16:
            self.derrape -= 1
            if self.derrape < 0:
                self.derrape = 0
            else:
                rx, ry = ey // DERRAPE, ex // DERRAPE
                devuelve()
        else:
            self.derrape = min(4, self.derrape + 1) if self.derrape < 4 else self.derrape
            if abs(self.vx) + abs(self.vy) <= 255 and m != 16:
                self.vx = self.vy = 0
                self.gx, self.gy, self.suena = gx, gy, 1
                return
            rozax(), rozay()
            self.suena = 3
        self.gx, self.gy = gx, gy
        self.vx, self.vy = (0, 0) if abs(gx) + abs(gy) <= 255 else (gx, gy)

    def paso(self, m, k):
        """Un paso con los mandos m en el mapa k."""
        self.suena = 0
        ex, ey = abs(self.gx), abs(self.gy)
        self._motor(m)
        antes = self.x, self.y
        self.dib = gira(self.dib, self.vx, self.vy)
        self.x += pasos(self.vx)
        self.y += 2 * pasos(self.vy)
        i = ((self.y + 8) >> 4) * k.ancho + ((self.x + 4) >> 3)
        s = F.suelo(k.m[i]) & 15 if 0 <= i < len(k.m) else 11
        if s <= 10:
            return s
        if s == 13:                                   # 0xB241: hierba
            if ex + ey > 500:
                self.gx, self.gy = self._roza(self.gx, ex // REPARTO), self._roza(self.gy, ey // REPARTO)
            return s
        self.x, self.y = antes
        if s != 11 and ex + ey > 1200:
            self.estado = 2
        else:
            self.gx = self.gy = self.vx = self.vy = 0
            if ex + ey > 600:
                self.estado = 9
        return s
