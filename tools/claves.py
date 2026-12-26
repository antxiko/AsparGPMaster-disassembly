#!/usr/bin/env python3
"""Las claves de CONTINUAR COMPETICION: quince letras de 0 a F (0x7B44 las lee y 0x7DA1 las hace).

Llevan once bytes: el circuito que viene (con 8 mas si el jugador va entre los cinco primeros), las motos que quedan y cuatro parejas de
corredor y puntos, los de los cuatro primeros. Si el jugador va mas atras, tres parejas, su puesto (desde 0) y sus puntos. El undecimo es
la suma de control: 10 y los veinte nibbles anteriores, con xor. Los bytes que nunca pasan de 15 ocupan una letra y los otros, dos.

Uso: claves.py <clave>                                       que lleva
     claves.py <circuito 1-7> <motos> <corredor:puntos> x4   la hace (el jugador es el corredor 0)
"""
import sys
import os

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402

LETRAS = [(F.M[0x745C + 2 * i], F.M[0x745D + 2 * i]) for i in range(11)]


def control(b):
    c = 10
    for v in b[:10]:
        c ^= v >> 4 ^ v & 15
    return c


def escribe(diez):
    """La clave de esos diez bytes."""
    b, t = list(diez) + [control(diez)], [0] * 15
    for v, (baja, alta) in zip(b, LETRAS):
        t[baja] = v & 15
        if alta:
            t[alta] = v >> 4
    return "".join("%X" % v for v in t)


def lee(clave):
    """Los diez bytes, o None si el juego dice CLAVE ERRONEA."""
    t = [int(c, 16) for c in clave]
    b = [t[baja] + (t[alta] << 4 if alta else 0) for baja, alta in LETRAS]
    if b[10] != control(b) or any(v > k for v, k in zip(b, F.TOPES)) or not b[0] & 0xF7 and not b[1]:
        return None
    return b[:10]


def cuenta(b):
    s = "circuito %d, %d motos; " % ((b[0] & 7) + 1, b[1])
    n = 4 if b[0] & 8 else 3
    s += ", ".join("%s %d" % (F.CORREDORES[b[2 + 2 * i]] if b[2 + 2 * i] < 12 else "?", b[3 + 2 * i]) for i in range(n))
    return s if n == 4 else s + "; el jugador va el %d con %d" % (b[8] + 1, b[9])


if __name__ == "__main__":
    a = sys.argv[1:]
    if len(a) == 1:
        r = lee(a[0])
        print(cuenta(r) if r else "CLAVE ERRONEA")
    else:
        par = [int(x) for q in a[2:] for x in q.split(":")]
        print(escribe([int(a[0]) - 1 | 8, int(a[1])] + par))
