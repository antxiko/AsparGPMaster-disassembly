#!/usr/bin/env python3
"""La cinta, en las dos direcciones.

  prepara   de los bloques que saca tools/tsx_parse.py (work/cinta) a los binarios que se desensamblan:
              portada.raw   el BIN "scr", 0x9E98-0xBAFF, donde se carga
              arranque.raw  la cola del BIN "asp1", 0xC3E8-0xC4FC: busca RAM y muda lo demas
              aspar.raw     el juego donde se ejecuta, seguido de 0x4D35 a 0xE5A8. Sale de tres trozos:
                              0x4D35-0x7FFF  el final de "asp1", que el arranque muda de 0x83E8 a 0x4000
                              0x8000-0x83E7  el principio de "asp1": va a 0x4000 y 0x97F4 lo sube aqui
                              0x83E8-0xDC5B  "asp2", que no se mueve
                              0xDC5C-0xE5A8  de "asp1", lo que cae en 0x43E8-0x4D34: 0x97F4 lo sube aqui
  monta     de lo ensamblado (work/monta/*.bin) y src/cargador.bas a la cinta entera, y mira que su sha256 es el de la original
"""
import hashlib
import json
import os
import struct
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
W = os.path.join(RAIZ, "work")
SHA = "47b6ade6d6f40eca6b10987059cf03b60bc35ae77c7420960fd85789802e0f4e"
CARGA = 0x83E8                     # donde se cargan los dos BIN del juego
COLA = 0xC3E8                      # donde empieza el programa que muda el primero
ORG = 0x4D35                       # donde empieza el listado del juego
MEDIO, ALTO = 0x3E8, 0xD35         # por donde corta 0x97F4 el principio de "asp1"
BINES = (("scr", 0x9E98, 0xBAFF, 0x9E98), ("asp1", 0x83E8, 0xC4FC, 0xC3E8), ("asp2", 0x83E8, 0xDC5B, 0x9858))


def prepara():
    lee = lambda f: open(os.path.join(W, "cinta", f), "rb").read()
    uno, dos, tres = (lee(f) for f in ("07_scr.bin", "09_asp1.bin", "11_asp2.bin"))
    for d, (_, a, b, e) in zip((uno, dos, tres), BINES):
        assert struct.unpack("<HHH", d[:6]) == (a, b, e) and len(d) == b - a + 7
    dos, tres = dos[6:], tres[6:]
    juego = dos[ALTO:0x4000] + dos[:MEDIO] + tres + dos[MEDIO:ALTO]
    assert len(tres) == 0xDC5C - CARGA and len(juego) == 0xE5A9 - ORG
    for n, d in (("portada", uno[6:]), ("arranque", dos[0x4000:]), ("aspar", juego)):
        open(os.path.join(W, n + ".raw"), "wb").write(d)


def ficheros(d):
    """Los cuatro ficheros de la cinta: (tipo, nombre, contenido), desde la carpeta de lo ensamblado."""
    lee = lambda f: open(os.path.join(d, f + ".bin"), "rb").read()
    bas = open(os.path.join(RAIZ, "src", "cargador.bas"), "rb").read()
    j = lee("aspar")
    trozo = lambda a, b: j[a - ORG:b - ORG]
    uno = trozo(0x8000, CARGA) + trozo(0xDC5C, 0xE5A9) + trozo(ORG, 0x8000)
    cont = (lee("portada"), uno + lee("arranque"), trozo(CARGA, 0xDC5C))
    out = [(0xEA, "aspar", bas)]
    for (n, a, b, e), c in zip(BINES, cont):
        out.append((0xD0, n, struct.pack("<HHH", a, b, e) + c))
    return out


def monta(d):
    datos = []
    for tipo, nombre, cont in ficheros(d):
        datos += [bytes([tipo] * 10) + nombre.ljust(6).encode("ascii"), cont]
    man = json.load(open(os.path.join(RAIZ, "src", "cinta.json"), encoding="utf-8"))
    out, q = bytearray(b"ZXTape!\x1a" + bytes(man["version"])), iter(datos)
    for b in man["blocks"]:
        head = bytes.fromhex(b["head"])
        out.append(b["id"])
        if b["id"] == 0x4B:
            pay = next(q)
            out += struct.pack("<I", len(head) + len(pay)) + head + pay
        else:
            out += head
    return bytes(out)


def main():
    if sys.argv[1] == "prepara":
        prepara()
        return 0
    t = monta(sys.argv[2])
    h = hashlib.sha256(t).hexdigest()
    print("  cinta: %d bytes  %s  %s" % (len(t), h, "IDENTICA a la original" if h == SHA else "DISTINTA"))
    return h != SHA


if __name__ == "__main__":
    sys.exit(main())
