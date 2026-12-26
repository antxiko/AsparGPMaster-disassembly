#!/usr/bin/env python3
"""Las imagenes fijas, dibujadas desde la cinta con tools/pintor.py. No ejecuta el juego. Las pantallas que dependen de como va una
partida (parrilla, clasificaciones, campeon) las hace tools/escenas.py.

Uso: imagenes.py <carpeta>
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np  # noqa: E402
from PIL import Image  # noqa: E402
import formatos as F  # noqa: E402
import pintor as P  # noqa: E402
from formatos import M  # noqa: E402
from pantalla import a_imagen  # noqa: E402

NOMBRES = ["jarama", "jerez", "imola", "nurburgring", "assen", "rijeka", "brno"]
VERDE, NEGRO, BLANCO, ROJO, AMARILLO, AZUL, CIAN = 2, 1, 15, 6, 11, 4, 7


# ------------------------------------------------------------------ los circuitos

def mapa_puntos(n):
    """El circuito entero, a tamano real: 16 x 16 puntos por ficha, verde sobre negro como en la carrera."""
    k = F.mapa(n)
    fi = {}
    out = np.full((k.alto * 16, k.ancho * 16), NEGRO, np.uint8)
    for i, v in enumerate(k.m):
        if v not in fi:
            b = np.unpackbits(np.array([[x, y] for x, y in P.ficha(v)], np.uint8), axis=1)
            fi[v] = np.where(b, VERDE, NEGRO)
        y, x = i // k.ancho * 16, i % k.ancho * 16
        out[y:y + 16, x:x + 16] = fi[v]
    # el puente de la salida, como lo pone 0x857F
    sx, sy = k.c["salida_x"], k.c["salida_y"]
    for t in range(12):
        x, y = (sx - 8 + 4 * t) * 2, sy - 72
        for f in range(16):
            di, ma = M[P.RAYA + 2 + 2 * f], M[P.RAYA + 3 + 2 * f]
            for b in range(8):
                if not ma >> (7 - b) & 1:
                    out[y + f, x + b] = NEGRO
                if di >> (7 - b) & 1:
                    out[y + f, x + b] = VERDE
    return out


def letra(out, x, y, t, color, escala=1, fondo=NEGRO):
    """Un rotulo con las letras del juego (0xCCDB)."""
    for i, c in enumerate(t):
        o = ord(c)
        o = o if o == 0x20 else o - 0x0B
        g = np.unpackbits(np.frombuffer(M[0xCCDB + 8 * o:0xCCE3 + 8 * o], np.uint8)[:, None], axis=1)
        g = np.kron(g, np.ones((escala, escala), np.uint8))
        a, b = y, x + 8 * escala * i
        if a < 0 or b < 0 or a + g.shape[0] > out.shape[0] or b + g.shape[1] > out.shape[1]:
            continue
        out[a:a + g.shape[0], b:b + g.shape[1]] = np.where(g, color, fondo)


def recuadro(out, x0, y0, x1, y1, color, g=2):
    h, w = out.shape
    x0, y0, x1, y1 = max(0, x0), max(0, y0), min(w - 1, x1), min(h - 1, y1)
    out[y0:y0 + g, x0:x1 + 1] = out[y1 - g + 1:y1 + 1, x0:x1 + 1] = color
    out[y0:y1 + 1, x0:x0 + g] = out[y0:y1 + 1, x1 - g + 1:x1 + 1] = color


def camino(n):
    """Por donde lleva el suelo a las otras motos (0xAC91), desde la salida: puntos en pasos (x, y)."""
    k = F.mapa(n)
    c = k.c

    def suelo(x, y):
        f, q = (y + 8) >> 4, (x + 4) >> 3
        v = F.suelo(k.m[f * k.ancho + q]) if 0 <= f < k.alto and 0 <= q < k.ancho else 0
        return v if 1 <= v & 15 <= 10 else 0

    x, y, v, r = c["salida_x"] + 16, c["salida_y"], 8, []
    for t in range(6000):
        w = suelo(x, y)
        if not w:
            for b, dx, dy in ((1, 8, 0), (2, -8, 0), (4, 0, 16), (8, 0, -16)):
                q = suelo(x + dx, y + dy)
                if q:
                    w = b | q
                    break
        v = w or v
        r.append((x, y, v & 15))
        x += (v & 1) - (v >> 1 & 1)
        y += 2 * ((v >> 2 & 1) - (v >> 3 & 1))
        if t > 300 and abs(x - r[0][0]) < 24 and abs(y - r[0][1]) < 8:
            break
    return r


FLECHA = {1: (1, 0), 2: (-1, 0), 4: (0, 1), 8: (0, -1), 5: (1, 1), 6: (-1, 1), 9: (1, -1), 10: (-1, -1)}


def flecha(out, x, y, v, color, t=20):
    """Una flecha en (x, y) hacia donde dicen los mandos v."""
    dx, dy = FLECHA.get(v, (0, 0))
    if not (dx or dy):
        return
    n = (dx * dx + dy * dy) ** .5
    ux, uy = dx / n, dy / n
    for s in range(-t, t + 1):
        ancho = 2 if s < 0 else max(0, (t - s) * .6)
        for q in np.arange(-ancho, ancho + .5, .5):
            a, b = int(round(y + uy * s + ux * q)), int(round(x + ux * s - uy * q))
            if 0 <= a < out.shape[0] and 0 <= b < out.shape[1]:
                out[a, b] = color


TEXTOS = {"": ("META", "CONTROL %d"), "_en": ("FINISH LINE", "CHECKPOINT %d")}


def rotula(out, n, idioma, d=1):
    """La meta, los controles de paso y el sentido. d: entre cuanto se ha reducido la imagen."""
    k = F.mapa(n)
    c = k.c
    meta, control = TEXTOS[idioma]
    e = 2 if d == 1 else 1
    for x, y, v in camino(n)[70::130]:
        flecha(out, (2 * x + 8) // d, (y + 8) // d, v, AMARILLO, 22 if d == 1 else 9)
    for i, (cx, cy) in enumerate(c["controles"]):
        x, y = cx * 16 // d, cy * 16 // d
        recuadro(out, x, y, x + 240 // d, y + 120 // d, CIAN, e)
        letra(out, min(max(0, x) + 4 * e, out.shape[1] - 8 * e * len(control % 1) - 2), max(0, y) + 4 * e, control % (i + 1), CIAN, e)
    # la linea de meta: 0xA17E cuenta entre meta_x y 83 pasos mas, y 32 lineas
    x, y = (c["salida_x"] - 8) * 2 // d, (c["salida_y"] - 8) // d
    recuadro(out, x, y, x + 96 * 2 // d // 2 * 1 + (0 if d > 1 else 0), y + 8 // d + e, ROJO, e)
    letra(out, x, y + 12 * e, meta, BLANCO, e)
    return out


def mapas(d):
    for n, nom in enumerate(NOMBRES):
        base = mapa_puntos(n)
        rgb = a_imagen(base).convert("RGB")
        k = 3
        h, w = base.shape[0] // k * k, base.shape[1] // k * k
        peq = rgb.crop((0, 0, w, h)).resize((w // k, h // k), Image.BOX)
        for idioma in ("", "_en"):
            im = a_imagen(rotula(base.copy(), n, idioma))
            im.save(os.path.join(d, "mapa_%s%s.png" % (nom, idioma)), optimize=True)
            capa = np.zeros((h // k, w // k), np.uint8)
            rotula(capa, n, idioma, k)
            q = peq.copy()
            q.paste(a_imagen(capa).convert("RGB"), (0, 0), Image.fromarray(np.where(capa, 255, 0).astype(np.uint8), "L"))
            q.save(os.path.join(d, "mapa_%s%s_peq.png" % (nom, idioma)), optimize=True)
        print("mapa_%s %dx%d y %dx%d" % (nom, base.shape[1], base.shape[0], w // k, h // k), flush=True)


# ------------------------------------------------------------------ dibujos sueltos

def suelto(a, reves=False, hueco=False, fondo=NEGRO, tinta=VERDE):
    """Un dibujo de la cinta con su mascara, sobre un fondo."""
    n, w = M[a], M[a + 1] >> 1
    out = np.full((n, 8 * w), fondo, np.uint8)
    for f in range(n):
        k = a + 2 + (n - 1 - f if reves else f) * 2 * w
        di = np.unpackbits(np.frombuffer(M[k:k + w], np.uint8))
        ma = np.unpackbits(np.frombuffer(M[k + w:k + 2 * w], np.uint8))
        out[f] = np.where(ma, out[f], NEGRO)
        if not hueco:
            out[f] = np.where(di, tinta, out[f])
    return out


def moto(n, jugador=False):
    """El rumbo n de 16 (0, a la izquierda; 4, arriba; 8, a la derecha; 12, abajo)."""
    d = n if n < 9 else 0x90 - n
    b = suelto(0x899C + 66 * (d & 0x7F), reves=bool(d & 0x80), hueco=jugador)
    if jugador:
        s = d - 0x78 if d & 0x80 else d
        for f, fila in enumerate(P.dibujo_sprite(s)):
            for x in range(16):
                if fila >> (15 - x) & 1:
                    b[f, x] = ROJO
    return b


def hoja(dibujos, por_fila, margen=4, fondo=NEGRO):
    h = max(q.shape[0] for q in dibujos) + margen
    w = max(q.shape[1] for q in dibujos) + margen
    filas = (len(dibujos) + por_fila - 1) // por_fila
    out = np.full((filas * h + margen, por_fila * w + margen), fondo, np.uint8)
    for i, q in enumerate(dibujos):
        y, x = i // por_fila * h + margen, i % por_fila * w + margen
        out[y:y + q.shape[0], x:x + q.shape[1]] = q
    return out


def guarda(d, n, p, escala=2):
    im = a_imagen(p, escala)
    im.save(os.path.join(d, n + ".png"), optimize=True)
    print("%-28s %4d x %4d" % (n, im.width, im.height), flush=True)


def ficha_puntos(v):
    return np.where(np.unpackbits(np.array([[x, y] for x, y in P.ficha(v)], np.uint8), axis=1), VERDE, NEGRO).astype(np.uint8)


def semaforo(luz):
    """Las cuatro luces en su sitio, con el color que toca (0x41, 0x46 o 0x43), en la salida de Jarama con el jugador el segundo."""
    li = P.Lienzo()
    li.decorado(0)
    c = F.circuito(0)
    sx, sy = c["salida_x"], c["salida_y"]
    p = P.Pista(F.mapa(0), sx - 20, sy - 76)
    ms = [(1, sx + 16 * (i & 1) + 8 * (i >> 1 & 1), sy + 16 * (i >> 1), 4, 0x0F if i == 1 else 12) for i in range(8)]
    P.pon_motos(p, ms)
    P.pon_salida(p, sx, sy)
    P.pon_semaforo(p)
    P.color_semaforo(li, luz)
    p.vuelca(li)
    li.sprite = P.sprite_moto(ms[1], p.camx, p.camy)
    return li


def mensaje_escondido():
    """La fila 7 de la pantalla de carga: arriba, como se ve; abajo, con otra tinta donde la tinta es igual que el papel (columnas 7 a 20)."""
    li = P.portada()
    a = li.puntos()[48:72, 48:176]
    for i in range(7 * 256, 8 * 256):
        if li.col[i] >> 4 == (li.col[i] & 15):
            li.col[i] = CIAN << 4 | li.col[i] & 15
    return np.vstack([a, np.full((4, a.shape[1]), AZUL, np.uint8), li.puntos()[48:72, 48:176]])


def main(d):
    os.makedirs(d, exist_ok=True)
    guarda(d, "portada", P.portada().puntos())
    guarda(d, "mensaje_escondido", mensaje_escondido(), 4)
    guarda(d, "menu_principal", P.menu().puntos())
    guarda(d, "menu_con_joystick", P.menu(True).puntos())
    guarda(d, "menu_competicion", P.menu_competicion().puntos())
    for n, nom in enumerate(NOMBRES):
        guarda(d, "ficha_" + nom, P.ficha_circuito(n).puntos())
    mapas(d)
    guarda(d, "motos_rivales", hoja([moto(n) for n in range(16)], 8), 4)
    guarda(d, "moto_del_jugador", hoja([moto(n, True) for n in range(16)], 8), 4)
    guarda(d, "moto_explota", hoja([suelto(a) for a in P.CAIDA[:6]], 6), 4)
    guarda(d, "moto_en_el_suelo", hoja([suelto(P.SUELO)], 1), 6)
    usadas = sorted({v for n in range(7) for v in F.mapa(n).m if v < 0xAD})
    guarda(d, "fichas", hoja([ficha_puntos(v) for v in usadas], 16, 2, AZUL), 2)
    print("fichas distintas", len(usadas))
    guarda(d, "letra", _abecedario(), 3)
    for n in range(12):
        li = P.Lienzo()
        li.decorado(n, seguir=n == 11)
        guarda(d, "decorado_%02d" % n, li.puntos(), 1)
    for luz, nom in ((0x41, "apagado"), (0x46, "rojo"), (0x43, "verde")):
        guarda(d, "semaforo_" + nom, semaforo(luz).puntos()[32:176, 24:168], 2)


def _abecedario():
    out = np.full((3 * 12 + 4, 16 * 12 + 4), NEGRO, np.uint8)
    for i in range(48):
        letra(out, i % 16 * 12 + 4, i // 16 * 12 + 4, chr(0x2B + i), BLANCO)
    return out


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "work/web/imagenes")
