#!/usr/bin/env python3
"""Las pantallas del juego, dibujadas desde la cinta transcribiendo sus rutinas. No ejecuta nada.

Lienzo son las tablas de dibujo y color de SCREEN 2 tal como las deja el juego en la VRAM. Pista es el bufer de 0x4000.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np  # noqa: E402
import formatos as F  # noqa: E402
from formatos import M, W  # noqa: E402

AZUL = 0x41
HUECO = (4, 3, 18, 18)                                # la pista: fila, columna, filas y columnas


class Lienzo:
    """0xC763: todo en blanco, letras blancas sobre negro."""

    def __init__(self):
        self.pat, self.col = bytearray(6144), bytearray([0xF1]) * 6144
        self.sprite = None                            # (y, x, dibujo, color)
        self.color, self.x, self.y = 0xF1, 0, 0

    # ---------------------------------------------------------------- piezas
    def pieza(self, n, y, x):
        """0x933F: y en puntos, x en medios caracteres."""
        d = 0x5C41 + W(0x5BBB + 2 * n)
        alto, ancho = M[d], M[d + 1]
        pun, atr = d + 2, d + 2 + alto * ancho
        for f in range(alto >> 3):
            for c in range(ancho):
                a = ((y >> 3) + f) * 256 + ((x >> 1) + c) * 8
                self.col[a:a + 8] = bytes([M[0xC4D9 + (M[atr + f * ancho + c] & 0xBF)]]) * 8
        for f in range(alto):
            for c in range(ancho):
                self.pat[((y + f) >> 3) * 256 + ((x >> 1) + c) * 8 + (y + f & 7)] = M[pun + f * ancho + c]

    def decorado(self, n, seguir=False):
        """0x92AE. seguir: el 0xFF de 0x5BB2 cambiado por 0x2E, como en el menu de la competicion."""
        if n == 9:
            self.firma()
        a = W(0x5790 + 2 * n)
        while M[a] != 0xFF or (seguir and a == 0x5BB2):
            p, y, x, r = (0x2E if a == 0x5BB2 else M[a]), M[a + 1], M[a + 2], M[a + 3]
            d = 0x5C41 + W(0x5BBB + 2 * p)
            dy, dx = (M[d], 0) if r & 0x80 else (0, M[d + 1] * 2)
            for k in range(max(1, r & 0x7F)):
                self.pieza(p, y + k * dy, x + k * dx)
            a += 4
        if n == 0:                                    # 0x932C: la pista, verde sobre negro
            f, c, nf, nc = HUECO
            for k in range(f, f + nf):
                self.col[k * 256 + c * 8:k * 256 + (c + nc) * 8] = bytes([0x21]) * (nc * 8)

    # ---------------------------------------------------------------- letras
    def letra(self, ch, doble=False):
        """0xCB29"""
        o = ord(ch)
        if 0x61 <= o < 0x7B:
            o &= 0xDF
        if o != 0x20:
            o -= 0x0B
        g = M[0xCCDB + 8 * o:0xCCE3 + 8 * o]
        t = AZUL if ch == ";" else self.color
        a = self.y * 256 + self.x * 8
        if doble:
            for k in range(8):
                self.pat[a + 2 * k if k < 4 else a + 256 + 2 * k - 8] = g[k]
                self.pat[a + 2 * k + 1 if k < 4 else a + 257 + 2 * k - 8] = g[k]
            self.col[a:a + 8] = self.col[a + 256:a + 264] = bytes([t]) * 8
        else:
            self.pat[a:a + 8] = g
            self.col[a:a + 8] = bytes([t]) * 8
        self.x += 1
        if self.x == 32:
            self.x, self.y = 0, self.y + 1

    def texto(self, x, y, t, doble=False):
        self.x, self.y = x, y
        self.sigue(t, doble)

    def sigue(self, t, doble=False):
        for c in t:
            self.letra(c, doble)

    def firma(self):
        self.texto(0, 22, "? DINAMIC SOFT. 1988 ")

    # ---------------------------------------------------------------- comparar y pintar
    def puntos(self):
        """192 x 256 colores del MSX."""
        p = np.frombuffer(bytes(self.pat), np.uint8).reshape(24, 32, 8)
        c = np.frombuffer(bytes(self.col), np.uint8).reshape(24, 32, 8)
        b = np.unpackbits(p[:, :, :, None], axis=3)
        r = np.where(b, (c >> 4)[..., None], (c & 15)[..., None])
        r = np.where(r == 0, 1, r).astype(np.uint8).transpose(0, 2, 1, 3).reshape(192, 256)
        if self.sprite:
            y, x, d, col = self.sprite
            r = r.copy()
            for f, fila in enumerate(dibujo_sprite(d)):
                for k in range(16):
                    if fila >> (15 - k) & 1 and 0 <= y + 1 + f < 192 and x + k < 256:
                        r[y + 1 + f, x + k] = col
        return r


def dibujo_sprite(n):
    """El sprite que da color a la moto del jugador (0xC5BE a 0xC64B): nueve de la cinta, siete de ellos de abajo arriba (9 a 15) y la
    moto caida sin su mascara (16)."""
    if n == 16:
        return [M[0x8E43 + 4 * f] << 8 | M[0x8E44 + 4 * f] for f in range(16)]
    a = 0x5670 + 32 * (n if n < 9 else n - 8)
    filas = [M[a + f] << 8 | M[a + 16 + f] for f in range(16)]
    return filas if n < 9 else filas[::-1]


# ------------------------------------------------------------------ la pista

def ficha(v):
    """0x507B-0x510F: las 16 lineas de dos bytes de una ficha del mapa."""
    if 0x1A <= v < 0x22 or 0x9A <= v < 0xA2:
        v = 0x1A
    if v < 0xAD:
        a = 0xD009 + 32 * v
        return [(M[a + 2 * k], M[a + 2 * k + 1]) for k in range(16)]
    a = 0xD009 + 32 * (v & 0x7F)
    return [(M[a + 2 * k], M[a + 2 * k + 1]) for k in range(15, -1, -1)]


class Pista:
    """0x501E: diez por diez fichas en 160 lineas de 21 bytes, corridas a la X de la camara; y encima, los dibujos con mascara."""

    def __init__(self, mapa, camx, camy):
        self.camx, self.camy = camx, camy
        self.b = [0] * 160                            # cada linea, un numero de 160 bits: 20 bytes desde el 0x4001
        fil, col = camy >> 4, camx >> 3
        for f in range(10):
            for c in range(10):
                i = (fil + f) * mapa.ancho + col + c
                g = ficha(mapa.m[i] if i < len(mapa.m) else 0)
                for k in range(16):
                    self.b[f * 16 + k] |= (g[k][0] << 8 | g[k][1]) << (144 - 16 * c)
        self.y0 = camy & 15
        d = (camx & 3) * 2 + (8 if camx >> 2 & 1 else 0)
        self.ven = [0] * 144
        for k in range(144):
            q = self.y0 + k
            # la primera linea del bufer (0x4001) no se corre: 0x514F va de abajo arriba y para una linea antes
            r = d - (camx & 3) * 2 if q == 0 else d
            self.ven[k] = self.b[q] >> (160 - 144 - r) & ((1 << 144) - 1)

    def pon(self, a, y, x, reves=False, hueco=False):
        """0x5177: el dibujo de a (lineas, bytes, dibujo y mascara) en (x, y) del circuito. hueco: sin el dibujo (0x8718)."""
        n, w = M[a], M[a + 1] >> 1
        c0 = ((x & ~1) - self.camx) * 2               # cada paso de X son dos puntos
        sube = 144 - 8 * w - c0
        corre = (lambda v: v << sube) if sube >= 0 else (lambda v: v >> -sube)
        for f in range(n):
            q = y - self.camy + f
            if 0 <= q < 144:
                k = a + 2 + (n - 1 - f if reves else f) * 2 * w
                di, ma = (int.from_bytes(M[k + z:k + z + w], "big") for z in (0, w))
                self.ven[q] &= ~corre(ma ^ (1 << 8 * w) - 1) & (1 << 144) - 1
                if not hueco:
                    self.ven[q] |= corre(di) & (1 << 144) - 1

    def vuelca(self, li):
        """0x5382"""
        f0, c0, nf, nc = HUECO
        for k in range(144):
            v = self.ven[k].to_bytes(18, "big")
            for c in range(18):
                li.pat[(f0 + (k >> 3)) * 256 + (c0 + c) * 8 + (k & 7)] = v[c]


CAIDA = [W(0x8E83 + 2 * k) for k in range(8)]         # los dibujos de los estados 2 a 9
SUELO, RAYA, LUZ = 0x8E41, 0xD3EB, 0xD369


def pon_motos(p, motos):
    """0x8643. motos: [(estado, x, y, dibujo, pinta)]. Tres pasadas: en el suelo, corriendo y explotando."""
    for e, x, y, _d, t in motos:
        if 9 <= e < 0xFE:
            p.pon(SUELO, y, x - 2, hueco=t == 0x0F)
    for e, x, y, d, t in motos:
        if e == 1:
            p.pon(0x899C + 66 * (d & 0x7F), y, x, reves=bool(d & 0x80), hueco=t == 0x0F)
    for e, x, y, _d, t in motos:
        if 2 <= e < 8:
            p.pon(CAIDA[e - 2], y, x - 2)


def pon_salida(p, sx, sy):
    """0x857F: la raya de la salida, doce trozos de cuatro pasos."""
    for k in range(12):
        p.pon(RAYA, sy - 72, sx - 8 + 4 * k)


def pon_semaforo(p, sube=0):
    """0x85BD: cuatro luces fijas en la pantalla. sube: las lineas que ya se han ido por arriba (0x85A4)."""
    for d in (0, 8, 0x38, 0x40):
        p.pon(LUZ, p.camy - sube, p.camx + d)


def color_semaforo(li, color):
    """0x8603"""
    for f in (5, 6):
        for c in (3, 17):
            li.col[f * 256 + c * 8:f * 256 + (c + 4) * 8] = bytes([color]) * 32


def sprite_moto(m, camx, camy):
    """0x84EA: (y, x, dibujo, color) del sprite 0, o None."""
    e, x, y, d, _t = m
    if y < camy or not (e == 1 or 9 <= e < 0x14):
        return None
    n = 16 if e != 1 else d - 0x78 if d & 0x80 else d
    return (y - camy + 31 & 255, (x - camx) * 2 + 24 & 255, n, 6)


# ------------------------------------------------------------------ pantallas

def portada():
    """0x9E98: la pantalla de carga, con el orden de lineas del Spectrum y la tabla de colores de 0x9F80."""
    li, d = Lienzo(), F.PORTADA
    img, atr, tabla = d[0xA000 - 0x9E98:0xB800 - 0x9E98], d[0xB800 - 0x9E98:], d[0x9F80 - 0x9E98:0xA000 - 0x9E98]
    for f in range(24):
        for c in range(32):
            for k in range(8):
                li.pat[f * 256 + c * 8 + k] = img[(f >> 3) * 2048 + k * 256 + (f & 7) * 32 + c]
            li.col[f * 256 + c * 8:f * 256 + c * 8 + 8] = bytes([tabla[atr[f * 32 + c] & 0x7F]]) * 8
    return li


def cortina(li):
    """0x9387: borra lineas de un caracter de alto, empezando en la 16, en franjas de 18 a 29 caracteres. Los colores se quedan."""
    e, d, c = 0x10, 0x0E, 0x12
    p = 0
    while True:
        if e < 0x60:
            c, d = c + 1, d - 1
        elif e < 0x80:
            d -= 1
        else:
            c -= 1
        while True:
            a = W(0x4E76 + 2 * p) + d
            p += 1
            for k in range(c):
                q = a + k - 0x4000                    # direccion del Spectrum: tercio, linea, fila, columna
                li.pat[(q >> 11) * 2048 + (q >> 5 & 7) * 256 + (q & 31) * 8 + (q >> 8 & 7)] = 0
            e += 1
            if not e & 7:
                break
        if e == 0xB0:
            return li


def cabecera_premio(n):
    """0x76BB"""
    li = Lienzo()
    li.decorado(6)
    li.decorado(7)
    li.texto(21, 8, "GP. DE")
    con_ix(li, 17, 9, F.circuito(n)["dir"] + 7)
    return li


def resultado(n, orden, sin_acabar=(), mio=None):
    """0x75F8. orden: los corredores por orden de meta; mio, el puesto del jugador."""
    li = cabecera_premio(n)
    li.texto(6, 4, "CLASIFICACION", doble=True)
    for k, q in enumerate(orden):
        li.texto(4, 12 + k, "%d  %s" % (k + 1, F.CORREDORES[q]))
        li.texto(25, 12 + k, str(F.PUNTOS[k]))
    f = 12 + len(orden) + 1
    for q in sin_acabar:
        li.texto(7, f, F.CORREDORES[q])
        li.texto(26, f, "0")
        f += 1
    if mio is not None:
        li.texto(5, 12 + mio, ";")
    return li


def menu(joystick=False):
    """0x7A91"""
    li = Lienzo()
    li.decorado(9)
    opcion(li, 13, 7, "1", "COMENZAR")
    li.texto(17, 8, "CAMPEONATO")
    opcion(li, 10, 10, "2", "CONTINUAR")
    li.texto(14, 11, "COMPETICION")
    li.firma()
    li.texto(18, 2, "A S P A R", doble=True)
    li.texto(17, 4, "G.P. MASTER")
    mandos(li, joystick)
    return li


def opcion(li, x, y, tecla, t):
    """0x7D81: la tecla y, tres columnas a la derecha, el texto."""
    li.texto(x, y, tecla)
    li.texto(x + 3, y, t)


def mandos(li, joystick):
    """0x7EA0"""
    opcion(li, 7, 13, "3" if joystick else ";", "TECLADO")
    opcion(li, 4, 16, ";" if joystick else "4", "JOYSTICK")


def menu_competicion():
    """0x7EDC. Se pinta encima del decorado 9 (0xB60B)."""
    li = Lienzo()
    li.decorado(9)
    li.firma()
    li.decorado(11, seguir=True)
    for x, y, n, t in ((16, 4, "1", "PRACTICAR"), (13, 7, "2", "ENTRENAMIENTOS")):
        opcion(li, x, y, n, t)
    li.texto(17, 8, "OFICIALES")
    opcion(li, 10, 10, "3", "CLASIFICACION")
    li.texto(14, 11, "MUNDIAL")
    for x, y, n, t in ((7, 13, "4", "VER CIRCUITO"), (4, 16, "5", "DEMO"), (1, 19, "6", "MENU PRINCIPAL")):
        opcion(li, x, y, n, t)
    return li


def plano(li, n):
    """0x725F: cuatro puntos por ficha de pista. Cada fila del mapa baja dos lineas; una de cada tantas, solo una."""
    c, k = F.circuito(n), F.mapa(n)
    cada, margen, y = M[c["mapa"] - 3], M[c["mapa"] - 2], M[c["mapa"] - 1]
    b, falta, meta = bytearray(0x2000), cada, None
    for f in range(1, k.alto - 1):
        falta -= 1
        y += 1 if falta == 0 else 2
        falta = falta or cada
        for i in range(k.ancho):
            v, x = k.pelado[f * k.ancho + i], margen + 2 * i
            if not (0x12 <= v < 0x27 or 0x2D <= v < 0x46 or 0x9A <= v < 0xC3):
                continue
            if v in (0x25, 0x26):
                meta = meta or (x, y)
            elif v & 0x7F in (0x31, 0x32):
                continue
            for d in (0, 1):
                for e in (0, 1):
                    b[(y + d) * 19 + (x + e >> 3)] |= 0x80 >> (x + e & 7)
    for f in range(y):                                # 0x7357
        for x in range(19):
            li.pat[(f >> 3) * 256 + x * 8 + (f & 7)] = b[f * 19 + x]
    if meta:                                          # 0x7374: una raya de ocho lineas en la salida
        for f in range(8):
            q = meta[1] + f
            li.pat[(q >> 3) * 256 + (meta[0] >> 3) * 8 + (q & 7)] = 0x55 if not f & 1 else 0xAA
    for f in range(16 if c["alto"] == 0x45 else 22):
        li.col[f * 256:f * 256 + 19 * 8] = bytes([M[0xC4D9 + M[0x7256]]]) * (19 * 8)
    return li


def con_ix(li, x, y, a, doble=False):
    """0x9232"""
    t, a = F.con_espacios(a)
    li.texto(x, y, t, doble)
    return a


def numero(v, cifras, relleno):
    """0xCADA y 0xCACF: relleno es lo que va en los ceros de delante."""
    t = "%0*d" % (cifras, v)
    k = len(t) - len(t.lstrip("0")) if v else cifras - 1
    return relleno * k + t[k:]


def ficha_circuito(n):
    """0x913E, encima del plano."""
    li = plano(Lienzo(), n)
    c = F.circuito(n)
    li.decorado(2 if n == 1 else 1)
    li.decorado(4 if n == 3 else 5)
    li.decorado(10)
    li.decorado(3)
    li.texto(20, 15, "GP. DE")
    a = con_ix(li, 16, 16, c["dir"] + 7)
    a = con_ix(li, 17 if n == 3 else 19, 5, a, doble=True)
    li.texto(21, 8, numero(c["metros"], 4, "") + " m.")
    li.texto(17, 18, "VUELTA RECORD")
    if c["record"] is None:
        li.texto(16, 20, "   SIN DATOS")
        li.texto(16, 22, " NUEVO TRAZADO")
    else:
        q, t, v = c["record"]
        esp, nom = F.corredor(q)
        li.texto(16, 20, " " * esp + nom)
        li.texto(16, 22, t + " " + (numero(v, 3, "") + " K/H" if v else ""))
    return li
