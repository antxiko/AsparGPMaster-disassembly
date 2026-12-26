#!/usr/bin/env python3
"""Jugar a Aspar GP Master con las teclas: los menus, el piloto que da vueltas y lo que hace falta para las escenas.

Los sitios donde se para salen del listado: 0x749A espera una tecla de un menu, 0xCA8A espera cualquier tecla y 0x9E58 acaba de volcar
un paso de la carrera. Nada cambia la memoria salvo donde se dice.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
from maquina import CUADRO, HZ, Maquina  # noqa: E402,F401

MENU, CUALQUIERA, PASO = 0x74B9, 0xCA91, 0x9E58
# las siete teclas que trae puestas la cinta (0x8E93)
MANDOS = list(F.M[0x8E93:0x8E9A])
ARRIBA, ABAJO, IZQUIERDA, DERECHA, FRENO, PAUSA, ABANDONA = MANDOS
DIR = {8: ARRIBA, 4: ABAJO, 2: IZQUIERDA, 1: DERECHA, 16: FRENO}
_INICIO = [None]


class Moto:
    def __init__(self, m, a):
        self.a, self.estado = a, m[a]
        s = lambda k: (m[a + k] | m[a + k + 1] << 8)
        c = lambda v: v - 65536 if v > 32767 else v
        self.x, self.y = s(1), s(3)
        self.vx, self.gx, self.vy, self.gy = (c(s(k)) for k in (5, 7, 9, 11))
        self.dibujo, self.pinta, self.rumbo, self.derrape, self.vuelta, self.orden = m[a + 13:a + 19]


class Partida(Maquina):
    """En el menu principal, con la cinta recien cargada."""

    def __init__(self):
        if _INICIO[0] is None:
            super().__init__()
            self.carga()
            self.hasta_pc(MENU)
            _INICIO[0] = self.guarda()
        else:
            super().__init__()
        self.vuelve(_INICIO[0])
        self.pulsa()

    # ---------------------------------------------------------------- menus
    def toca(self, tecla, *sitios):
        """Pulsa una tecla hasta que el programa la recoge, la suelta y sigue hasta el siguiente sitio donde espera algo."""
        self.pulsa(tecla)
        self.hasta_pc(0x74D4, 0xCA98)
        self.pulsa()
        return self.hasta_pc(*(sitios or (MENU, CUALQUIERA, PASO)))

    v = property(lambda s: s.w)

    def var(self, a):
        return self.w(a)

    def motos(self):
        out, a = [], 0x8877
        while self.mem[a] != 0xFF and len(out) < 9:
            out.append(Moto(self.mem, a))
            a += 19
        return out

    mia = property(lambda s: Moto(s.mem, s.w(0xFC95)))
    suceso = property(lambda s: s.w(0xFCA3))
    camara = property(lambda s: (s.w(0xFC97), s.w(0xFC99)))
    luz = property(lambda s: s.w(0xFCA1))

    def paso(self, *mandos, fin=()):
        """Un paso de la carrera con esos mandos (los bits de 0xFCAF). Devuelve donde ha parado."""
        self.pulsa(*[DIR[b] for b in (1, 2, 4, 8, 16) if sum(mandos) & b])
        p = self.hasta_pc(PASO, 0xCA8A, *fin)
        if p == 0xCA8A:                               # espera a que no haya nada pulsado
            self.pulsa()
            p = self.hasta_pc(PASO, *fin)
        return p


class Piloto:
    """Lleva la moto del jugador como el programa lleva las otras (0xAC91): mira que mandos dice el suelo un poco mas adelante."""

    def __init__(self, g):
        self.g, self.k, self.ultimo = g, F.mapa(g.w(0xFC79)), 8

    def suelo(self, x, y):
        k = self.k
        f, c = (y + 8) >> 4, (x + 4) >> 3
        v = F.suelo(k.m[f * k.ancho + c]) if 0 <= f < k.alto and 0 <= c < k.ancho else 0
        return v if 1 <= v & 15 <= 10 else 0

    def mandos(self):
        m = self.g.mia
        if self.g.luz in (65, 70):                    # moverse antes del verde descalifica
            return 0
        vx, vy = m.vx >> 8, m.vy >> 8
        v = self.suelo(m.x + vx, m.y + 2 * vy) or self.suelo(m.x, m.y)
        if not v:
            for b, dx, dy in ((1, 8, 0), (2, -8, 0), (4, 0, 16), (8, 0, -16)):
                q = self.suelo(m.x + dx, m.y + dy)
                if q:
                    v = b | q
                    break
        self.ultimo = v or self.ultimo
        return self.ultimo


class PilotoRapido(Piloto):
    """Prueba con tools/modelo.py unos cuantos mandos y se queda con el que mas avanza. Avanzar es lo que queda hasta la meta por el
    asfalto, medido una vez por circuito (campo)."""
    PASO_X, PASO_Y = 2, 4                              # celdas de 4 x 4 puntos
    MANDOS = (8, 9, 1, 5, 4, 6, 2, 10, 0)
    _campos = {}

    def __init__(self, g):
        super().__init__(g)
        n = g.w(0xFC79)
        if n not in self._campos:
            self._campos[n] = self.campo(n)
        self.c, self.nx = self._campos[n]
        self.plan = []

    @classmethod
    def campo(cls, n):
        """Lo que falta desde cada celda, sin poder cruzar la meta hacia atras."""
        import heapq
        k = F.mapa(n)
        c = k.c
        nx, ny = k.ancho * 8 // cls.PASO_X, k.alto * 16 // cls.PASO_Y
        def libre(ix, iy):
            f, q = (iy * cls.PASO_Y + 8) >> 4, (ix * cls.PASO_X + 4) >> 3
            return 0 <= f < k.alto and 0 <= q < k.ancho and F.suelo(k.m[f * k.ancho + q]) & 15 <= 10
        ok = [[libre(x, y) for x in range(nx)] for y in range(ny)]
        # lejos de los bordes sale mas barato
        borde = [[99] * nx for _ in range(ny)]
        cola = []
        for y in range(ny):
            for x in range(nx):
                if not ok[y][x]:
                    borde[y][x] = 0
                    cola.append((x, y))
        for x, y in cola:
            d = borde[y][x] + 1
            if d < 6:
                for a, b in ((1, 0), (-1, 0), (0, 1), (0, -1)):
                    if 0 <= x + a < nx and 0 <= y + b < ny and borde[y + b][x + a] > d:
                        borde[y + b][x + a] = d
                        cola.append((x + a, y + b))
        corte = (c["salida_y"] + 28) // cls.PASO_Y
        x0 = c["salida_x"] // cls.PASO_X
        a = b = x0
        while ok[corte][a - 1]:
            a -= 1
        while ok[corte][b + 1]:
            b += 1
        for x in range(a, b + 1):
            ok[corte][x] = False
        campo, cola = {}, []
        for x in range(a, b + 1):
            if ok[corte + 1][x]:
                campo[(x, corte + 1)] = 0
                cola.append((0, x, corte + 1))
        heapq.heapify(cola)
        while cola:
            d, x, y = heapq.heappop(cola)
            if campo[(x, y)] < d:
                continue
            for i, j in ((1, 0), (-1, 0), (0, 1), (0, -1), (1, 1), (1, -1), (-1, 1), (-1, -1)):
                u, v = x + i, y + j
                if 0 <= u < nx and 0 <= v < ny and ok[v][u]:
                    e = d + (cls.DIAG if i and j else 1) * (1 + (0, 6, 3, 1.5, .5, .2)[min(5, borde[v][u])] * cls.BORDE)
                    if e < campo.get((u, v), 1e9):
                        campo[(u, v)] = e
                        heapq.heappush(cola, (e, u, v))
        # al otro lado del corte, la vuelta siguiente
        campo_total = max(campo.values()) if campo else 0
        for x in range(a, b + 1):
            campo[(x, corte)] = campo.get((x, corte - 1), campo_total)
        return campo, nx

    def falta(self, x, y):
        return self.c.get((x // self.PASO_X, y // self.PASO_Y))

    def mandos(self):
        import modelo
        if self.g.luz in (65, 70):
            return 0
        g = self.g.mia
        if g.estado != 1:
            self.plan = []
            return 8
        m0 = modelo.Moto(g.x, g.y, g.vx, g.vy, g.gx, g.gy, g.derrape, g.dibujo)
        d0 = self.falta(m0.x, m0.y)
        if d0 is None:
            return self._sal(m0)
        # en haz: tramos de tres pasos con el mismo mando, y de cada tanda siguen los mejores
        haz = [(d0, d0, m0, None)]
        yo = g.a
        self.otras = [(o.x, o.y, modelo.pasos(o.vx), 2 * modelo.pasos(o.vy)) for o in self.g.motos()
                      if o.a != yo and 0 < o.estado < 16 and abs(o.x - g.x) < 90 and abs(o.y - g.y) < 180]
        for nivel in range(self.NIVELES):
            sig = {}
            for _c, d, m1, primero in haz:
                for c in self.MANDOS:
                    m2 = m1.copia()
                    vivo, e = self._corre(m2, c, self.TRAMO, d, nivel * self.TRAMO)
                    if not vivo:
                        continue
                    # adelantar ahora y llevar la velocidad hacia donde baja lo que falta
                    clave = (m2.x >> 1, m2.y >> 2, m2.gx >> 7, m2.gy >> 7)
                    coste = e - self.PESO * self._tira(m2, e)
                    if clave not in sig or sig[clave][0] > coste:
                        sig[clave] = (coste, e, m2, c if primero is None else primero)
            if not sig:
                break
            haz = sorted(sig.values(), key=lambda t: t[0])[:self.ANCHO_HAZ]
        return haz[0][3] if haz[0][3] is not None else 16 if abs(m0.vx) + abs(m0.vy) > 700 else self._sal(m0)

    NIVELES, ANCHO_HAZ, PESO, TRAMO, DIAG, BORDE = 9, 14, 4, 2, 1.414, .3

    def _sal(self, m0):
        """Salir de donde sea: el mando con el que, sin caerse, antes se llega a un sitio que lleve a la meta."""
        mejor = (1e9, 8)
        for c in self.MANDOS[:-1]:
            m = m0.copia()
            for t in range(14):
                m.paso(c, self.k)
                d = self.falta(m.x, m.y)
                if m.estado != 1:
                    break
                if d is not None and (m.x, m.y) != (m0.x, m0.y):
                    if d + 40 * t < mejor[0]:
                        mejor = (d + 40 * t, c)
        return mejor[1]

    def _tira(self, m, d):
        """Lo que baja lo que falta si la moto sigue tres pasos en linea recta."""
        import modelo
        e = self.falta(m.x + 3 * modelo.pasos(m.vx), m.y + 6 * modelo.pasos(m.vy))
        if e is None:
            return -4
        return max(-4, min(12, d - e)) / 4

    def _corre(self, m, c, n, d, t):
        """n pasos con el mando c, desde el paso t. (sigue en pie y sin chocar, lo que falta)"""
        k = self.k
        for _ in range(n):
            t += 1
            s = m.paso(c, k)
            if m.estado != 1 or s > 10:
                return False, 0
            e = self.falta(m.x, m.y)
            if e is None or e < d - 400 and d > 400:       # fuera, o cruzando la meta al reves
                return False, 0
            if t < 9:
                for ox, oy, ux, uy in self.otras:
                    if abs(ox + ux * t - m.x) < 9 and abs(oy + uy * t - m.y) < 18:
                        return False, 0
            if e > d + 400:                            # ha pasado por la meta: ya cuenta la vuelta siguiente
                e = d - 5
            d = e
        return True, d


class Guion:
    """Lo pulsado, para repetirlo igual: el juego y el emulador hacen siempre lo mismo con las mismas teclas a los mismos pasos.
    Una lista de [orden, valor]: t tecla en un menu, p pasos de carrera (una lista de mandos), a abandonar, w cuadros de espera."""

    def __init__(self, g, ordenes=None):
        self.g, self.o = g, ordenes if ordenes is not None else []

    def copia(self):
        return Guion(self.g, [[a, list(b) if a == "p" else b] for a, b in self.o])

    def tecla(self, t):
        self.o.append(["t", t])
        return self.g.toca(t)

    def espera(self, n):
        self.o.append(["w", n])
        espera(self.g, n)

    def paso(self, m):
        if not self.o or self.o[-1][0] != "p":
            self.o.append(["p", []])
        self.o[-1][1].append(m)
        return self.g.paso(m, fin=(MENU, CUALQUIERA))

    def abandona(self):
        self.o.append(["a", 0])
        return abandona(self.g)


def espera(g, cuadros):
    """Deja pasar interrupciones sin tocar nada, dentro de una espera de tecla."""
    for _ in range(cuadros):
        g.hasta_pc(0xC72C)


def repite(g, ordenes, cam=None):
    """Vuelve a jugar un guion. cam(g, orden, sitio) se llama tras cada tecla y cada paso."""
    for a, b in ordenes:
        if a == "p":
            for m in b:
                s = g.paso(m, fin=(MENU, CUALQUIERA))
                if cam:
                    cam(g, a, s)
            continue
        s = g.toca(b) if a == "t" else abandona(g) if a == "a" else espera(g, b)
        if cam:
            cam(g, a, s)


def abandona(g):
    """La tecla de abandonar, un paso, y suelta. Sigue hasta el siguiente sitio donde el programa espera."""
    g.pulsa(ABANDONA)
    g.hasta_pc(PASO)
    g.pulsa()
    p = PASO
    while p == PASO:
        p = g.hasta_pc(PASO, MENU, CUALQUIERA)
    return p


if __name__ == "__main__":
    print("teclas de la cinta:", MANDOS, [chr(F.M[0xC365 + k]) for k in MANDOS])
