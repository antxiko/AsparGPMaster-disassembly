#!/usr/bin/env python3
"""Lo que trae la cinta, leido sin ejecutar nada: el juego en su sitio (M), los textos, los corredores, los siete circuitos y sus mapas.

Uso: formatos.py        ensena un resumen de los circuitos
"""
import os
import struct

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
TSX = os.path.join(RAIZ, "aspar.tsx")


def _bloques(t):
    """Los bloques 0x4B (MSX) de una TSX; los demas se saltan."""
    i, out = 10, []
    while i < len(t):
        b, i = t[i], i + 1
        if b == 0x35:
            i += 20 + struct.unpack("<I", t[i + 16:i + 20])[0]
        elif b == 0x32:
            i += 2 + struct.unpack("<H", t[i:i + 2])[0]
        elif b == 0x4B:
            n = struct.unpack("<I", t[i:i + 4])[0]
            out.append(t[i + 16:i + 4 + n])
            i += 4 + n
        else:
            raise SystemExit("bloque %02X sin prever" % b)
    return out


def abre(ruta=TSX):
    """(BASIC, [(carga, fin, arranque, datos) de cada BIN])"""
    with open(ruta, "rb") as f:
        bl = _bloques(f.read())
    bas, bines, k = None, [], 0
    while k < len(bl):
        if bl[k][:10] == b"\xEA" * 10:
            k += 1
            bas = b""
            while k < len(bl) and len(bl[k]) == 256:
                bas += bl[k]
                k += 1
        else:
            assert bl[k][:10] == b"\xD0" * 10, bl[k][:16]
            a, b, e = struct.unpack("<HHH", bl[k + 1][:6])
            bines.append((a, b, e, bl[k + 1][6:]))
            k += 2
    return bas, bines


BASIC, BINES = abre()
PORTADA = BINES[0][3]


def memoria(bines=None):
    """El juego donde se ejecuta: ver tools/monta_cinta.py."""
    b = bines or BINES
    m = bytearray(65536)
    uno, dos = b[1][3], b[2][3]
    m[0x4D35:0x8000] = uno[0xD35:0x4000]
    m[0x8000:0x83E8] = uno[:0x3E8]
    m[0x83E8:0x83E8 + len(dos)] = dos
    m[0xDC5C:0xE5A9] = uno[0x3E8:0xD35]
    return bytes(m)


M = memoria()


def W(a):
    return M[a] | M[a + 1] << 8


# ------------------------------------------------------------------ textos

TRAD = str.maketrans({"<": "Ñ", "?": "©"})


def con_espacios(a):
    """0x9232: cuantos espacios y el texto, con el bit 7 en la ultima letra. (texto con sus espacios, lo que sigue)"""
    t, a = " " * M[a], a + 1
    while True:
        t += chr(M[a] & 0x7F)
        a += 1
        if M[a - 1] & 0x80:
            return t, a


def corredor(n):
    """0x9410: (espacios para centrarlo, nombre)."""
    a = 0x9410 + 16 * n
    return M[a + 1], bytes(M[a + 2:M.index(0, a + 2)]).decode("ascii")


CORREDORES = [corredor(n)[1] for n in range(13)]
PUNTOS = list(M[0x7472:0x747C])
TOPES = list(M[0x7452:0x745C])
TECLAS = ["ARRIBA", "ABAJO", "IZQUIERDA", "DERECHA", "FRENO/EMBRAGUE", "PAUSA", "ABANDONAR"]


def tramos_en_linea():
    """Los textos pegados detras de un call, de la traza: {direccion: texto}. Solo con work/ hecho."""
    import json
    with open(os.path.join(RAIZ, "work", "aspar.trace.json")) as f:
        return {a: M[a:b - 1].decode("latin1") for a, b in json.load(f)["params"] if M[b - 1] == 0}


# ------------------------------------------------------------------ circuitos

def circuito(n):
    """Los datos de la ficha (0x8E9E) y la cabecera del mapa."""
    a = W(0x8E9E + 2 * n)
    m = W(a)
    c = {"n": n, "dir": a, "mapa": m, "segundo": M[a + 2], "base": M[a + 3], "vueltas": M[a + 4], "suelto": W(a + 5)}
    c["pais"], p = con_espacios(a + 7)
    c["nombre"], p = con_espacios(p)
    c["metros"], c["record"] = W(p), None
    p += 2
    if M[p] != 0xFF:
        q = M[p]
        t, p2 = con_espacios(p + 1)
        c["record"] = (q, t, M[p2])
        p = p2
    c["fin"] = p + 1
    c["alto"], c["ancho"], c["salida"], c["correccion"] = M[m], M[m + 1], W(m + 2), M[m + 4] * 16
    k = M[m - 4]
    c["controles"] = [(M[m - 4 - 2 * k + 2 * i], M[m - 3 - 2 * k + 2 * i]) for i in range(k)]
    c["ini"] = m - 4 - 2 * k
    # donde sale la moto (0xB3CC y 0xB3EA), en pasos
    c["salida_y"] = (c["salida"] // c["ancho"]) * 16 - c["correccion"] + 24
    c["salida_x"] = (c["salida"] % c["ancho"]) * 8 + 32
    c["meta"] = (c["salida_x"] - 32, c["salida_y"] - 8)
    return c


class Mapa:
    """0x61F8: el mapa de un circuito, montado como lo monta el juego. mapa[y * ancho + x] es el numero de ficha."""

    def __init__(self, n):
        self.c = c = circuito(n)
        self.ancho, self.alto = c["ancho"], c["alto"]
        self.m = bytearray([0x71]) * (self.ancho * self.alto)
        self.tramos, self.objetos = [], []
        self._hierba()
        self._cerca()
        self._pista(c["mapa"])
        # 0xB6A0: los dos postes del puente de la salida
        i = ((c["salida_y"] - 72 + 8) >> 4) * self.ancho + ((c["salida_x"] - 16 + 4) >> 3)
        self.m[i], self.m[i + 7] = 17, 16

    def _hierba(self):
        """0x655D: 256 parejas de matojos; cada numero sale del anterior por 41, con un xor de lo que queda de la cuenta."""
        s, tope = self.c["mapa"], self.ancho * self.alto
        for b in [0] + list(range(255, 0, -1)):
            for ficha in (0x84, 0x85):
                while True:
                    s = s * 41 & 0xFFFF
                    s = s & 0xFF00 | ((-b & 0xFF) ^ (s & 0xFF))     # C vale 0: sub b, xor l
                    if s <= tope:
                        break
                if s < tope:
                    self.m[s] = ficha

    def _cerca(self):
        an, al = self.ancho, self.alto
        w = (al - 1) * an - (an - 1)
        t = [0x84, an >> 1, 0, 0x46, al >> 1, 0, 0x46, al >> 1, an - 1, 0x84, an >> 1, 0x80, w & 255, w >> 8, 0xFF, 0x04, 0, 0xFF]
        self._objetos(t, None)

    def _objetos(self, t, guarda):
        """0x65A9: dos listas seguidas, cada una hasta un 0xFF."""
        i = 0
        for _lista in range(2):
            d = 0
            while t[i] != 0xFF:
                cod, i, veces = t[i], i + 1, 1
                if cod & 0xC0:
                    veces, i = t[i], i + 1
                if t[i] == 0x80:
                    d, i = d + (t[i + 1] | t[i + 2] << 8), i + 3
                else:
                    d, i = d + t[i], i + 1
                p = W(0x6987 + 2 * (cod & 0x3F))
                w, h, datos = M[p], M[p + 1], M[p + 2:]
                if guarda is not None:
                    guarda.append((cod, veces, d))
                for k in range(veces):
                    s = d + k * (w if cod & 0x80 else h * self.ancho)
                    for y in range(h):
                        for x in range(w):
                            q = s + y * self.ancho + x
                            if q < len(self.m):        # el ultimo objeto de Imola se sale una fila del mapa
                                self.m[q] = datos[y * w + x]
            i += 1
        return i

    def _pista(self, mapa):
        A = self.ancho
        an_bord, fi_bord, curvas = M[0x61D5:0x61DE], M[0x61DE:0x61E9], M[0x66C5:0x66D5]
        p, sitio, rumbo, faltan = mapa + 5, self.c["salida"], 0, 1

        def saca():
            """0x6436"""
            nonlocal p, faltan, sigue
            cod = M[p]
            if cod & 0x80:
                p += 1
                faltan = M[p]
            if M[p + 1] != 0xFF:
                sigue = M[p + 1]
            r = 0x66D5 + 5 * (cod & 0x1F)
            d = W(r)
            return {"cod": cod, "n": cod & 0x1F, "ini": bool(cod & 0x20), "an": M[d], "al": M[d + 1], "datos": d + 2, "e": M[r + 2:r + 5]}

        def pinta(t):
            """0x6376, para los tramos"""
            n = t["n"]
            resta = 0x0F if n < 8 or 0x10 <= n < 0x14 or n >= 0x18 else 0x13
            k = rumbo - 0x7C if rumbo & 0x80 else rumbo
            for y in range(t["al"]):
                for x in range(t["an"]):
                    v = M[t["datos"] + y * t["an"] + x]
                    if v == 0:
                        continue
                    if 0x80 <= v < 0x88:
                        c = an_bord[v - 0x80] | an_bord[k]
                        if c not in an_bord[:8]:
                            b = c & 3
                            c = c & 0x0C if b == 3 else c & 3 if c & 0x0C == 0x0C else b
                        f = fi_bord[c] - resta
                    elif v == 1:
                        f = rumbo + 0x2D - resta
                    else:
                        f = v + (0x23 if v < 10 else 0x27)
                    self.m[sitio + y * A + x] = f & 255
            self.tramos.append((n, rumbo, sitio % A, sitio // A, t["an"], t["al"], t["ini"]))

        sigue = 0
        t = saca()
        faltan = 1                         # 0x6245 lo deja en 1 antes; el primer tramo nunca trae cuenta
        pinta(t)
        while True:
            e, lado_e = (t["e"][1], 0) if t["ini"] else (t["e"][0], 1)
            punto = sitio + (e >> 4) + (e & 15) * A
            lados = t["e"][2]
            faltan -= 1
            if faltan == 0:
                p += 1
                if M[p] == 0xFF:
                    break
                k = (rumbo - 0x7C if rumbo & 0x80 else rumbo) * 2      # 0x64EA
                if curvas[k] == sigue & 0x1F:
                    rumbo = {0x83: 0, 3: 0x80}.get(rumbo, rumbo + 1)
                elif curvas[k + 1] == sigue & 0x1F:
                    rumbo = {0: 0x83, 0x80: 3}.get(rumbo, rumbo - 1)
                t = saca()
            else:
                t = dict(t)
            lado = lados >> 4 if lado_e else lados & 15
            sitio = punto - (t["an"] if lado in (2, 4) else 0) - (t["al"] * A if lado in (3, 4) else 0)
            if faltan == 0:
                faltan = 1
            pinta(t)
        self.fin_tramos = p
        self.pelado = bytes(self.m)        # sin objetos: el plano se saca de aqui (0x64B6)
        self.fin_objetos = p + 1 + self._objetos(M[p + 1:p + 600], self.objetos)


MAPAS = {}


def mapa(n):
    if n not in MAPAS:
        MAPAS[n] = Mapa(n)
    return MAPAS[n]


def suelo(ficha):
    """0xD089: 0 nada, 1-10 asfalto, 11-15 lo demas."""
    return M[0xD089 + ficha]


if __name__ == "__main__":
    for i in range(7):
        k = mapa(i)
        c = k.c
        print(i, c["pais"].strip().translate(TRAD), c["nombre"].strip(), "%d m, %d vueltas, base %d s, segundo %d, record %s" %
              (c["metros"], c["vueltas"], c["base"], c["segundo"], c["record"] and (CORREDORES[c["record"][0]],) + c["record"][1:]))
        print("   %d x %d fichas en %04X-%04X; %d tramos, %d objetos; salida (%d, %d); controles %s" %
              (k.ancho, k.alto, c["ini"], k.fin_objetos - 1, len(k.tramos), len(k.objetos), c["salida_x"], c["salida_y"], c["controles"]))
