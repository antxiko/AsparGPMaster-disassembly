#!/usr/bin/env python3
"""Los GIF y las pantallas que dependen de una partida. Se juega con las teclas (tools/partida.py y src/guiones.json) y cada imagen la dibuja
tools/pintor.py desde la cinta; el emulador da la posicion de las cosas, el ritmo, y sirve para comprobar que la imagen es la misma.
No se cambia la memoria en ninguna: las que empiezan en otro circuito entran con una clave tecleada en el menu.

Uso: escenas.py <carpeta de gif> <carpeta de imagenes> [escena ...]
"""
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np  # noqa: E402
import claves  # noqa: E402
import formatos as F  # noqa: E402
from campeonato import RUTA  # noqa: E402
from coteja import Espejo  # noqa: E402
from imagenes import NOMBRES  # noqa: E402
from pantalla import a_imagen  # noqa: E402
from partida import (ABANDONA, CUALQUIERA, HZ, MENU, PASO, Piloto, PilotoRapido, abandona, espera, repite)  # noqa: E402


class Camara:
    """Una imagen por llamada, con la hora del juego. Comprueba que la dibujada y la del emulador son iguales."""

    def __init__(self, escala=2, recorte=None):
        self.im, self.t, self.escala, self.recorte = [], [], escala, recorte
        self.malas = 0

    def __call__(self, g):
        p = g.li.puntos()
        self.malas += bool((p != g.indices()).any())
        if self.recorte:
            y0, x0, y1, x1 = self.recorte
            p = p[y0:y1, x0:x1]
        self.im.append(p)
        self.t.append(g.ciclos)

    def guarda(self, ruta, cola=1.5):
        assert not self.malas, "%s: %d imagenes no son las del juego" % (ruta, self.malas)
        t0 = self.t[0]
        t = [(x - t0) * 100 / HZ for x in self.t] + [(self.t[-1] - t0) * 100 / HZ + cola * 100]
        ims, ini = [], []
        for k, p in enumerate(self.im):
            if not ims or (p != ims[-1]).any():
                ims.append(p)
                ini.append(round(t[k]))
        ini.append(round(t[-1]))
        ok_i, ok_t = [], []
        for k, p in enumerate(ims):
            if ini[k + 1] - ini[k] >= 2:               # menos de dos centesimas no las respetan los navegadores
                ok_i.append(a_imagen(p, self.escala))
                ok_t.append(ini[k])
        ok_t.append(ini[-1])
        ok_i[0].save(ruta, save_all=True, append_images=ok_i[1:], duration=[10 * (b - a) for a, b in zip(ok_t, ok_t[1:])], loop=0, disposal=1,
                     optimize=False)
        print("%-30s %4d imagenes %6.1f s %5d KB" % (os.path.basename(ruta), len(ok_i), ok_t[-1] / 100, os.path.getsize(ruta) // 1024), flush=True)


def foto(g, nombre, escala=2):
    p = g.li.puntos()
    assert not (p != g.indices()).any(), nombre
    a_imagen(p, escala).save(os.path.join(IMG, nombre + ".png"), optimize=True)
    print("%-30s" % nombre, flush=True)


def practicar(clave=None):
    """Hasta el primer paso de PRACTICAR; con clave, en el circuito de la clave."""
    g = Espejo()
    if clave:
        teclea(g, clave)
    else:
        g.toca("1")
    g.toca("1")
    g.toca("espacio")
    return g


def teclea(g, clave, cam=None):
    """CONTINUAR COMPETICION y las quince letras."""
    cam = cam or (lambda g: None)
    g.pulsa("2")
    g.hasta_pc(0x74D4)
    g.pulsa()
    for ch in clave:
        g.hasta_pc(0xC9B0)
        for _ in range(3):
            espera(g, 4)
            cam(g)
        g.pulsa(ch.lower())
        g.hasta_pc(0xC9F1)
        g.pulsa()
        espera(g, 2)
        cam(g)
    espera(g, 12)
    cam(g)
    g.pulsa("return")
    g.hasta_pc(0xC9C9)
    g.pulsa()
    s = g.hasta_pc(MENU, 0x7C74)
    cam(g)
    return s


def sigue(g, cam, mandos, n):
    for _ in range(n):
        s = g.paso(mandos if isinstance(mandos, int) else mandos.mandos(), fin=(MENU, CUALQUIERA))
        cam(g)
        if s != PASO:
            return s
    return PASO


# ------------------------------------------------------------------ escenas

def rotulo_del_menu():
    g, c = Espejo(), Camara(1)
    c(g)
    while True:
        p = g.hasta_pc(0x7507, 0x74D5)                 # una letra mas, o se acabo
        if p == 0x74D5:
            break
        c(g)
    c.guarda(ruta("rotulo_del_menu"))


def cortina():
    g, c = Espejo(), Camara(2)
    c(g)
    g.pulsa("1")
    g.hasta_pc(0x74D4)
    g.pulsa()
    k = 0
    while True:
        p = g.hasta_pc(0x93B6, 0x93C6)
        if p == 0x93C6:
            break
        k += 1
        if k % 4 == 0:
            # el pintor hace la cortina entera de una vez: aqui se ensena la del juego
            c.im.append(g.indices().copy())
            c.t.append(g.ciclos)
    c(g)
    g.hasta_pc(MENU)
    c(g)
    c.guarda(ruta("cortina"))


def practicas():
    g, c = practicar(), Camara(2)
    c(g)
    p = PilotoRapido(g)
    sigue(g, c, p, 60)
    c.guarda(ruta("practicas"))


def caida():
    """El canto de la valla del final de los boxes es de los suelos que tiran siempre, sin romper la moto."""
    g, c = practicar(), Camara(2)
    c(g)
    sigue(g, c, 8, 4)
    sigue(g, c, 9, 9)
    while g.mia.estado == 1:
        sigue(g, c, 8, 1)
    assert g.mia.estado == 9, g.mia.estado
    while g.mia.estado != 1:
        sigue(g, c, 0, 1)
    sigue(g, c, PilotoRapido(g), 14)
    c.guarda(ruta("caida"))


def moto_rota():
    """La misma valla, a toda velocidad, en los entrenamientos: una moto menos."""
    g, c = Espejo(), Camara(2)
    g.toca("1")
    g.toca("2")
    g.toca("espacio")
    c(g)
    sigue(g, c, 8, 22)
    s = PASO
    while s == PASO:
        s = sigue(g, c, 9 if g.mia.estado == 1 else 0, 1)
        if g.pc == PASO and g.mia.estado == 0 and g.w(0xFCC5) == 0:
            break
    assert g.suceso == 6
    g.hasta_pc(0xCA91)
    c(g)
    foto(g, "te_quedan_4_motos")
    c.guarda(ruta("moto_rota"), 2.5)


def sin_motos():
    g = Espejo()
    teclea(g, claves.escribe([0 | 8, 1, 0, 1, 1, 0, 2, 0, 3, 0]))
    g.toca("2")
    g.toca("espacio")
    for _ in range(22):
        g.paso(8)
    while g.suceso != 6:
        g.paso(9)
    g.pulsa()
    g.hasta_pc(0xCA91)
    foto(g, "sin_motos")


def hierba():
    """Salirse por la derecha en la recta de Jarama y volver."""
    g, c = practicar(), Camara(2)
    p = PilotoRapido(g)
    while g.mia.y > 590:
        g.paso(p.mandos())
    c(g)

    def en_hierba():
        m, k = g.mia, F.mapa(0)
        return F.suelo(k.m[((m.y + 8) >> 4) * k.ancho + ((m.x + 4) >> 3)]) == 13
    while not en_hierba():
        sigue(g, c, 1, 1)
    n = 0
    while n < 7 and en_hierba():
        sigue(g, c, 1 if n < 2 else 8, 1)
        n += 1
    assert n >= 5, n
    sigue(g, c, p, 24)
    c.guarda(ruta("hierba"))


def frenazo():
    """A 100 por hora, el freno; y luego, freno y gas a la vez: el motor empuja y la moto no se mueve hasta soltarlo."""
    g, c = practicar(), Camara(2)
    sigue(g, lambda g: None, 8, 14)
    c(g)
    sigue(g, c, 8, 8)
    sigue(g, c, 16, 12)
    sigue(g, c, 24, 12)
    sigue(g, c, 8, 14)
    c.guarda(ruta("freno_y_embrague"))


def ver_circuito():
    g, c = Espejo(), Camara(2)
    g.toca("1")
    g.toca("4")
    g.toca("espacio")
    c(g)
    for m, n in ((8, 26), (1, 26), (5, 20), (4, 14)):
        sigue(g, c, m, n)
    c.guarda(ruta("ver_circuito"))


def demostracion():
    g, c = Espejo(), Camara(2)
    g.toca("1")
    g.toca("5")
    s = PASO
    c(g)
    while s == PASO and g.luz in (65, 70):
        s = sigue(g, c, 0, 1)
    sigue(g, c, 0, 110)
    c.guarda(ruta("demostracion"))


def en_la_parrilla(g, piloto=None):
    """Del menu de la competicion a la salida: unas vueltas y las teclas que pida."""
    g.toca("2")
    g.toca("espacio")
    p, v, antes = PilotoRapido(g), 0, None
    while v < 3:
        g.paso(p.mandos())
        w = g.mia.vuelta
        v += antes is not None and bool(antes & 0x80) and not w & 0x80
        antes = w
    return abandona(g)


def descalificado():
    """Moverse con el semaforo en rojo."""
    g, c = Espejo(), Camara(2)
    g.toca("1")
    s = en_la_parrilla(g)
    while s == CUALQUIERA:
        s = g.toca("i")
    c(g)
    while g.luz == 65:
        sigue(g, c, 0, 1)
    sigue(g, c, 0, 5)
    while g.suceso != 5:
        sigue(g, c, 8, 1)
    foto(g, "descalificado")
    sigue(g, c, 0, 20)
    c.guarda(ruta("descalificado"))


def sin_pasar_el_control():
    """Los entrenamientos: por la meta y, dando la vuelta, otra vez por la meta sin haber pasado por el control 1."""
    g, c = Espejo(), Camara(2)
    g.toca("1")
    g.toca("2")
    g.toca("espacio")
    sigue(g, lambda g: None, 8, 14)
    while g.mia.vy < 0:
        sigue(g, lambda g: None, 16, 1)
    c(g)
    sigue(g, c, 1, 8)                                  # de cara, primero hay que girar
    for _ in range(80):
        sigue(g, c, 4 if g.suceso != 5 else 0, 1)
        if g.suceso == 5 and g.w(0xFCC5) < 20:
            break
    assert g.suceso == 5
    foto(g, "descalificado_control")
    c.guarda(ruta("sin_pasar_el_control"))


def clave():
    g, c = Espejo(), Camara(2)
    c(g)
    k = claves.escribe([6 | 8, 5, 0, 120, 1, 60, 2, 50, 3, 40])
    s = teclea(g, k, c)
    assert s == MENU
    c.guarda(ruta("clave"))
    g2 = Espejo()
    g2.pulsa("2")
    g2.hasta_pc(0x74D4)
    g2.pulsa()
    for ch in "123":
        g2.hasta_pc(0xC9B0)
        espera(g2, 8)
        g2.pulsa(ch)
        g2.hasta_pc(0xC9F1)
        g2.pulsa()
    espera(g2, 8)
    g2.pulsa("return")
    g2.hasta_pc(0xC9C9)
    g2.pulsa()
    g2.hasta_pc(0x7C5B)
    foto(g2, "clave_erronea")


def redefinir():
    """TECLADO: W, S, N, M, Z, H y X. La Z sale como un cuadro (0x7D33)."""
    g, c = Espejo(), Camara(2)
    c(g)
    g.toca("3", 0xCA91)
    for t in "wsnmzhx":
        espera(g, 25)
        c(g)
        g.pulsa(t)
        g.hasta_pc(0x7D03)
        c(g)
        espera(g, 6)
        g.pulsa()
        g.hasta_pc(0xCA91, MENU)
        c(g)
    if g.pc != MENU:
        g.hasta_pc(MENU)
    c(g)
    c.guarda(ruta("redefinir_teclas"))


def campeon():
    """El ultimo Gran Premio entrando con una clave de 120 puntos: basta con acabar."""
    g = Espejo()
    teclea(g, claves.escribe([6 | 8, 5, 0, 120, 1, 60, 2, 50, 3, 40]))
    g.toca("2")
    g.toca("espacio")
    s = abandona(g)
    while True:
        r = g.w(g.z.sp)
        if r == 0x815A:
            foto(g, "clasificacion_final")
            g.toca("espacio")
            foto(g, "campeon")
            return
        s = g.toca("r")
        assert s == CUALQUIERA


def pantallas():
    """Las de antes y despues de una carrera, sin haberse clasificado."""
    g = Espejo()
    g.toca("1")
    g.toca("3")
    foto(g, "mundial_sin_empezar")
    g.toca("espacio")
    g.toca("2")
    g.toca("espacio")
    abandona(g)
    g.toca("r")
    foto(g, "fuera_de_la_parrilla")


def premios():
    """El campeonato de src/guiones.json: la primera vuelta de cada carrera, y las pantallas de alrededor."""
    with open(RUTA, encoding="utf-8") as f:
        o = json.load(f)["campeonato"]
    g = Espejo()
    e = {"cam": None, "n": None, "hechas": set(), "llegada": None}

    def cam(g, orden, s):
        n = g.w(0xFC79)
        if s == PASO and orden == "p" and g.w(0xFC81) == 0 and not g.w(0xFC89) and n < 7:
            if e["n"] != n:
                e.update(n=n, cam=Camara(1), cola=0)
            c = e["cam"]
            if c:
                c(g)
                if g.mia.vuelta & 0x7F == 4:
                    e["cola"] += 1
                    if e["cola"] > 12:
                        c.guarda(ruta("carrera_" + NOMBRES[n]))
                        e["cam"] = None
            if n == 0 and g.luz and "salida" not in e["hechas"]:
                e["sal"] = e.get("sal") or Camara(2)
            if n == 0 and "sal" in e and "salida" not in e["hechas"]:
                e["sal"](g)
                if len(e["sal"].im) > 95:
                    e["sal"].guarda(ruta("semaforo_y_salida"))
                    e["hechas"].add("salida")
            # un choque: se guardan los pasos de antes por si alguien se cae cerca
            v = e.setdefault("roce", Camara(2))
            if "choque" not in e["hechas"]:
                v.im, v.t = v.im[-22:] if not e.get("queda") else v.im, v.t[-22:] if not e.get("queda") else v.t
                v(g)
                est = [(m.estado, abs(m.x - g.mia.x) < 36 and abs(m.y - g.mia.y) < 72) for m in g.motos()]
                caen = {i for i, (a, b) in enumerate(est) if a == 9 and b}
                if caen - e.get("caidos", set()) and not e.get("queda") and len(v.im) > 15:
                    e["queda"] = 16
                e["caidos"] = caen
                if e.get("queda"):
                    e["queda"] -= 1
                    if not e["queda"]:
                        v.guarda(ruta("choque"))
                        e["hechas"].add("choque")
            if n == 0 and g.mia.vuelta & 0x7F == 1:
                e["llegada"] = e["llegada"] or Camara(2)
                e["llegada"].im, e["llegada"].t = e["llegada"].im[-45:], e["llegada"].t[-45:]
                e["llegada"](g)
        elif s in (CUALQUIERA, MENU):
            r = g.w(g.z.sp) if s == CUALQUIERA else 0
            if n == 0 and e["llegada"] and "llegada" not in e["hechas"]:
                e["llegada"].guarda(ruta("llegada"))
                e["hechas"].add("llegada")
            nom = {0x7755: "parrilla", 0x788C: "mejor_tiempo", 0x9A5C: "resultado", 0x9A74: "mundial_provisional"}.get(r)
            if nom and nom not in e["hechas"]:
                e["hechas"].add(nom)
                foto(g, nom)
    repite(g, o, cam)


TODAS = [rotulo_del_menu, cortina, practicas, caida, moto_rota, sin_motos, hierba, frenazo, ver_circuito, demostracion, descalificado,
         sin_pasar_el_control, clave, redefinir, campeon, pantallas, premios]
GIF = IMG = "."


def ruta(n):
    return os.path.join(GIF, n + ".gif")


if __name__ == "__main__":
    GIF, IMG = sys.argv[1], sys.argv[2]
    os.makedirs(GIF, exist_ok=True)
    os.makedirs(IMG, exist_ok=True)
    for f in TODAS:
        if len(sys.argv) < 4 or f.__name__ in sys.argv[3:]:
            f()
