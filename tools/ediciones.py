#!/usr/bin/env python3
"""Compara los tres BIN de esta cinta con los de otras ediciones, byte a byte. Las que descargan el juego de otra manera se comparan ya
puestas en su sitio, si traen los mismos dos BIN.

    ediciones.py <carpeta de los volcados MSX1>      (solo lectura; no se distribuyen)
"""
import glob
import os
import re
import struct
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
CAS = bytes.fromhex("1FA6DEBACC137D74")


def bloques(ruta):
    with open(ruta, "rb") as f:
        d = f.read()
    if d[:7] == b"ZXTape!":
        i, o = 10, []
        while i < len(d):
            t = d[i]
            i += 1
            if t == 0x4B:
                n = struct.unpack("<I", d[i:i + 4])[0]
                o.append(d[i + 16:i + 4 + n])
                i += 4 + n
            elif t == 0x35:
                i += 20 + struct.unpack("<I", d[i + 16:i + 20])[0]
            elif t == 0x32:
                i += 2 + struct.unpack("<H", d[i:i + 2])[0]
            elif t == 0x30:
                i += 1 + d[i]
            elif t == 0x12:
                i += 4
            elif t == 0x13:
                i += 1 + 2 * d[i]
            elif t == 0x20:
                i += 2
            elif t == 0x10:
                i += 4 + struct.unpack("<H", d[i + 2:i + 4])[0]
            else:
                raise SystemExit("bloque 0x%02X" % t)
        return o
    p = [m.start() for m in re.finditer(re.escape(CAS), d) if m.start() % 8 == 0] + [len(d)]
    return [d[a + 8:b] for a, b in zip(p, p[1:])]


def bines(ruta):
    """[(carga, final, arranque, bytes)] de los BIN de la cinta."""
    o, sig = [], False
    for b in bloques(ruta):
        if b[:10] == bytes([0xD0] * 10):
            sig = True
        elif sig:
            c, f, e = struct.unpack("<3H", b[:6])
            o.append((c, f, e, b[6:6 + f - c + 1]))
            sig = False
    return o


def suelta(d):
    """La edicion [a2] trae "asp2" comprimido (0x83B0-0xD6CF) y lo descomprime de atras adelante hasta 0x83E8 antes de saltar a 0x9858:
    lotes de un byte de clase (bit 1, repetir un byte; bit 2, cuenta de dos bytes), la cuenta y los datos."""
    a = bytearray(65536)
    a[0x83B0:0x83B0 + len(d)] = d
    hl, de = 0xD6CE, 0xDC5A
    while a[hl]:
        f, n, hl = a[hl], a[hl - 1], hl - 2
        if f & 4:
            n, hl = n | a[hl] << 8, hl - 1
        for _ in range(n):
            a[de] = a[hl]
            de -= 1
            hl -= 0 if f & 2 else 1
        hl -= 1 if f & 2 else 0
    return bytes(a[0x83E8:0xDC5C])


def donde(i, a):
    """Donde se ejecuta el byte a del BIN i."""
    if i == 1 and a < 0xC3E8:
        a = a - 0x83E8 + 0x4000
        return a + 0x4000 if a < 0x43E8 else a - 0x43E8 + 0xDC5C if a < 0x4D35 else a
    return a


def main():
    base = sys.argv[1]
    mia = bines(os.path.join(RAIZ, "aspar.tsx"))
    rutas = [r for p in ("*/*Aspar*.cas", "*/*Aspar*.tsx") for r in sorted(glob.glob(os.path.join(base, p)))]
    for r in rutas:
        print("==", os.path.basename(os.path.dirname(r)), "|", os.path.basename(r))
        for c, f, e, d in bines(r):
            if c == e == 0x83B0:
                print("  comprimido, de %d bytes:" % len(d))
                c, f, e, d = 0x83E8, 0xDC5B, 0x9858, suelta(d)
            i = next((k for k, x in enumerate(mia) if x[0] == c and x[2] == e), None)
            if i is None:
                j = next((k for k, x in enumerate(mia) if x[3][:256] == d[:256] or x[3][-256:] == d[-256:]), None)
                print("  BIN %04X-%04X arranque %04X: %d bytes%s" % (c, f, e, len(d), "" if j is None else ", se parece al %d" % (j + 1)))
                continue
            m = mia[i][3]
            n = min(len(d), len(m))
            dif = [k for k in range(n) if d[k] != m[k]]
            print("  BIN %d (%04X-%04X): %d bytes%s, %d distintos%s" % (i + 1, c, f, len(d), "" if len(d) == len(m) else " y la nuestra %d" % len(m), len(dif),
                  "" if not dif else ": " + " ".join("%04X:%02X>%02X" % (donde(i, c + k), m[k], d[k]) for k in dif[:24])))


if __name__ == "__main__":
    main()
