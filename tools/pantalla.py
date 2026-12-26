#!/usr/bin/env python3
"""La pantalla del TMS9918 en SCREEN 2, pintada con numpy: patrones (0x0000), nombres (0x1800) y colores (0x2000). Encima van los
sprites de 16 x 16 (el juego solo usa el 0, que da color a la moto del jugador). Los registros mandan."""
import numpy as np
from vdp import PALETA

_P = []
for _c in PALETA:
    _P += list(_c)
_P += [0] * (768 - len(_P))


def indices(vram, regs):
    v = np.frombuffer(bytes(vram), np.uint8)
    assert regs[0] & 2 and not regs[1] & 0x18, "no es SCREEN 2"
    fondo = regs[7] & 15
    if not regs[1] & 0x40:
        return np.full((192, 256), fondo, np.uint8)
    nom = v[(regs[2] & 15) * 0x400:][:768].astype(int)
    idx = (np.arange(768) // 256) * 256 + nom
    pat = v[((regs[4] & 4) << 11) + (idx & ((regs[4] & 3) << 8 | 255))[:, None] * 8 + np.arange(8)]
    col = v[((regs[3] & 0x80) << 6) + (idx & ((regs[3] & 0x7F) << 3 | 7))[:, None] * 8 + np.arange(8)]
    bits = np.unpackbits(pat[:, :, None], axis=2)
    pix = np.where(bits, (col >> 4)[:, :, None], (col & 15)[:, :, None])
    pix = np.where(pix == 0, fondo, pix).astype(np.uint8)
    out = pix.reshape(24, 32, 8, 8).transpose(0, 2, 1, 3).reshape(192, 256)
    sprites(out, v, regs)
    return out


def sprites(out, v, regs):
    """Los 32 de la tabla, de atras adelante, con el limite de cuatro por linea."""
    y, vistos = (regs[5] & 0x7F) * 0x80, []
    if regs[1] & 3 != 2:                              # la portada, con los sprites de la BIOS: ninguno a la vista
        assert v[y] in (0xD0, 0xD1), "se esperan sprites de 16 x 16 sin ampliar"
        return
    for k in range(32):
        a = v[y + 4 * k:y + 4 * k + 4]
        if a[0] == 0xD0:
            break
        vistos.append([int(z) for z in a])
    linea = [0] * 192
    pinta = []
    for sy, sx, pat, col in vistos:
        sy = sy - 256 if sy > 0xE0 else sy
        x0 = sx - (32 if col & 0x80 else 0)
        p = v[(regs[6] & 7) * 0x800 + (pat & 0xFC) * 8:][:32]
        for f in range(16):
            yy = sy + 1 + f
            if 0 <= yy < 192:
                linea[yy] += 1
                if linea[yy] <= 4 and col & 15:
                    b = int(p[f]) << 8 | int(p[f + 16])
                    pinta += [(yy, x0 + c, col & 15) for c in range(16) if b >> (15 - c) & 1]
    for yy, xx, c in reversed(pinta):
        if 0 <= xx < 256:
            out[yy, xx] = c


def a_imagen(pix, escala=1):
    from PIL import Image
    im = Image.fromarray(np.asarray(pix, np.uint8), "P")
    im.putpalette(_P)
    return im.resize((im.width * escala, im.height * escala), Image.NEAREST) if escala > 1 else im


def pinta(vram, regs, escala=1):
    return a_imagen(indices(vram, regs), escala)
