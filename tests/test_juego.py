"""El juego ejecutado (tools/maquina.py) contra lo leido en el listado. Hacen falta numpy, PIL, la BIOS de un MSX1 (MSX_BIOS) y work/ hecho."""
import json
import os
import random
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import claves  # noqa: E402
import escenas  # noqa: E402
import formatos as F  # noqa: E402
import modelo  # noqa: E402
import pintor as P  # noqa: E402
import sonidos  # noqa: E402
from coteja import Espejo  # noqa: E402
from maquina import HZ, Maquina  # noqa: E402
from partida import ABANDONA, ARRIBA, CUALQUIERA, MENU, PASO, Partida, Piloto, PilotoRapido, abandona, espera, repite  # noqa: E402
from z80run import Z80  # noqa: E402


def practicas(g=None):
    g = g or Partida()
    g.toca("1")
    g.toca("1")
    g.toca("espacio")
    return g


class Emulador(unittest.TestCase):
    def test_carga(self):
        """La BIOS arranca, RUN"CAS:" lee los 46.915 bytes y el juego queda donde dice el listado."""
        g = Maquina().carga()
        self.assertEqual(g.leidos, sum(len(b) for b in g.bloques))
        self.assertEqual(bytes(g.mem[0x4D35:0x8000]), F.M[0x4D35:0x8000])
        self.assertEqual(bytes(g.mem[0x83E8:0xDC5C]), F.M[0x83E8:0xDC5C])
        g.hasta_pc(0xC66C)                             # tras 0x97F4
        self.assertEqual(bytes(g.mem[0x8000:0x83E8]), F.M[0x8000:0x83E8])
        self.assertEqual(bytes(g.mem[0xDC5C:0xE5A9]), F.M[0xDC5C:0xE5A9])

    def test_los_dos_z80_van_igual(self):
        """Componer la pista, pintar un dibujo, el semaforo y mirar choques, en el Z80 de C y en el de Python: la misma memoria."""
        g = practicas()
        p = Piloto(g)
        for sitio in (0x501E, 0x5177, 0x8731, 0x841A, 0x501E, 0x5177):
            g.pulsa()
            for _ in range(7):
                g.paso(p.mandos())
            pc = g.hasta_pc(sitio)
            sp, ret = g.z.sp, g.w(g.z.sp)
            q = Z80()
            q.mem[:] = bytes(g.mem)
            for r in "abcdehl":
                setattr(q, r, getattr(g.z, r))
            q.f, q.ix, q.iy, q.sp = g.z.f, g.z.ix, g.z.iy, sp
            g.z.iff, prox = 0, g._v["prox_cuadro"].value
            g._v["prox_cuadro"].value = 1 << 60
            g.hasta_pc(ret)
            q.corre_hasta(pc, ret)
            self.assertEqual((q.sp & 0xFFFF, q.a), (g.z.sp, g.z.a), hex(pc))
            self.assertEqual(bytes(q.mem[0x4000:sp - 64]), bytes(g.mem[0x4000:sp - 64]), hex(pc))
            g._v["prox_cuadro"].value, g.z.iff = max(prox, g.ciclos), 1


class Dibujos(unittest.TestCase):
    def test_portada(self):
        g = Maquina().carga(0xC3E8)
        self.assertEqual(int((P.portada().puntos() != g.indices()).sum()), 0)

    def test_menus(self):
        g = Partida()
        self.assertEqual(int((P.menu().puntos() != g.indices()).sum()), 0)
        g.toca("1")
        self.assertEqual(int((P.menu_competicion().puntos() != g.indices()).sum()), 0)

    def test_los_siete_circuitos(self):
        """El mapa entero de cada uno, ficha a ficha, y su pantalla, punto a punto. Aqui si se cambia la memoria: el numero de circuito."""
        g = Partida()
        f = g.guarda()
        for n in range(7):
            g.vuelve(f)
            g.mem[0xCFA1], g.mem[0xCFA2] = n, 0
            g.z.pc = 0x61F8
            g.hasta_pc(0x4E55)
            k = F.mapa(n)
            m = bytearray(g.mem[0xE5A9:0xE5A9 + len(k.m)])
            c = k.c
            i = ((c["salida_y"] - 64) >> 4) * k.ancho + ((c["salida_x"] - 12) >> 3)
            m[i], m[i + 7] = 17, 16                    # los postes los pone despues el compilado (0xB6A0)
            self.assertEqual(bytes(m), bytes(k.m), n)
            self.assertEqual(int((P.ficha_circuito(n).puntos() != g.indices()).sum()), 0, n)

    def test_parrilla_y_resultado(self):
        """La parrilla, orden a orden; y la clasificacion, dibujada entera de la lista de corredores y la tabla de puntos."""
        g = Espejo()
        g.toca("1")
        g.toca("2")
        g.toca("espacio")
        abandona(g)
        self.assertEqual(g.mira(), 0)
        sale = [g.mem[0x4E2F + k] for k in range(8)]
        g.toca("r")
        g.toca("r")
        self.assertEqual(g.w(g.z.sp), 0x9A5C)
        orden = [sale[g.mem[0x8950 + k]] for k in range(8)]
        self.assertEqual(int((P.resultado(0, orden).puntos() != g.indices()).sum()), 0)

    def test_una_carrera_punto_a_punto(self):
        """400 pasos de practicas y 250 de la demostracion con ocho motos: la pantalla entera, sin un punto distinto."""
        g = practicas(Espejo())
        p = PilotoRapido(g)
        for _ in range(400):
            self.assertEqual(g.mira(), 0)
            g.paso(p.mandos())
        g = Espejo()
        g.toca("1")
        g.toca("5")
        for _ in range(250):
            self.assertEqual(g.mira(), 0)
            g.paso(0)


class Reglas(unittest.TestCase):
    def test_modelo_de_la_moto(self):
        """tools/modelo.py contra el juego: posicion, velocidad, gas, derrape, dibujo y caidas, con mandos buenos y mandos al azar."""
        g = practicas()
        g.paso()
        f = g.guarda()
        n, fines = 0, set()

        def lee():
            m = g.mia
            return modelo.Moto(m.x, m.y, m.vx, m.vy, m.gx, m.gy, m.derrape, m.dibujo, m.estado)

        def t(m):
            return (m.x, m.y, m.vx, m.vy, m.gx, m.gy, m.derrape, m.dib, m.estado)
        for sem in range(14):
            random.seed(sem)
            g.vuelve(f)
            p, az = Piloto(g), 0
            for _ in range(400):
                a = lee()
                if az <= 0 and random.random() < .05:
                    az, rm = random.randint(1, 12), random.choice([0, 1, 2, 4, 8, 5, 6, 9, 10, 16, 17, 18, 20, 24, 12, 3])
                r = g.paso(rm if az > 0 else p.mandos(), fin=(MENU, CUALQUIERA))
                az -= 1
                if r != PASO or a.estado != 1 or g.w(0xFC81) != 2:
                    break
                b = lee()
                a.paso(g.w(0xFCAF), p.k)               # los mandos que ha leido de verdad
                self.assertEqual(t(a), t(b))
                n += 1
                fines.add(b.estado)
        self.assertGreater(n, 2000)
        self.assertEqual(fines, {1, 2, 9})

    def test_velocimetro(self):
        """Los km/h son la mitad de las revoluciones, y se quedan en 220."""
        g = practicas()
        p, visto = PilotoRapido(g), set()
        for _ in range(300):
            g.paso(p.mandos())
            visto.add(g.w(0xFCE9))
        self.assertLessEqual(max(visto), 220)
        self.assertGreater(max(visto), 200)

    def test_moverse_en_rojo_descalifica(self):
        g = Partida()
        g.toca("1")
        s = escenas.en_la_parrilla(g)
        while s == CUALQUIERA:
            s = g.toca("i")
        self.assertEqual(s, PASO)
        while g.luz == 65:
            g.paso()
        for _ in range(4):
            g.paso(8)
        self.assertEqual(g.suceso, 5)

    def test_la_meta_sin_el_control_descalifica(self):
        g = Partida()
        g.toca("1")
        g.toca("2")
        g.toca("espacio")
        for _ in range(14):
            g.paso(8)
        while g.mia.vy < 0:
            g.paso(16)
        for _ in range(8):
            g.paso(1)
        n = 0
        while g.suceso != 5 and n < 60:
            g.paso(4)
            n += 1
        self.assertEqual((g.suceso, g.w(0xFC9B)), (5, 1))

    def test_de_cara_no_se_da_la_vuelta(self):
        """Parada y mirando arriba, abajo no hace nada (0xA7B5)."""
        g = practicas()
        for _ in range(10):
            g.paso(4)
        self.assertEqual((g.mia.x, g.mia.y), (32, 920))

    def test_una_moto_menos(self):
        """Empiezan cinco motos; cada choque gordo fuera de las practicas quita una."""
        g = Partida()
        g.toca("1")
        self.assertEqual(g.w(0xFC83), 5)
        g.toca("2")
        g.toca("espacio")
        for _ in range(22):
            g.paso(8)
        while g.suceso != 6:
            g.paso(9)
        g.pulsa()
        g.hasta_pc(CUALQUIERA)
        self.assertEqual(g.w(0xFC83), 4)

    def test_ritmo(self):
        """Un paso de practicas, sin otras motos, dura unas dos decimas; en carrera nunca espera."""
        g = practicas()
        p, t = PilotoRapido(g), g.ciclos
        for _ in range(100):
            g.paso(p.mandos())
        self.assertAlmostEqual((g.ciclos - t) / HZ / 100, 0.19, delta=0.03)


class Campeonato(unittest.TestCase):
    def test_el_guion_se_juega_entero(self):
        """Los siete premios de src/guiones.json, solo con teclas, del menu a la clasificacion final."""
        with open(os.path.join(RAIZ, "src", "guiones.json"), encoding="utf-8") as f:
            o = json.load(f)["campeonato"]
        g = Partida()
        visto = []

        def cam(g, orden, s):
            if s == CUALQUIERA and g.w(g.z.sp) == 0x9A5C:
                visto.append(tuple(g.mem[0x9410 + 16 * k] for k in range(12)))
        repite(g, o, cam)
        self.assertEqual(len(visto), 7)
        self.assertEqual([sum(v) for v in visto], [99 * (k + 1) for k in range(7)])
        self.assertGreater(visto[-1][0], 60)


class Claves(unittest.TestCase):
    def test_la_clave_se_teclea(self):
        g = Espejo()
        b = [14, 5, 0, 120, 1, 60, 2, 50, 3, 40]
        self.assertEqual(escenas.teclea(g, claves.escribe(b)), MENU)
        self.assertEqual((g.w(0xFC79), g.w(0xFC83)), (6, 5))
        p = [g.mem[0x9410 + 16 * k] for k in range(12)]
        self.assertEqual(p[:4], [120, 60, 50, 40])
        self.assertTrue(all(v < 40 for v in p[4:]))

    def test_las_claves_que_hace_el_juego(self):
        """0x7DA1 contra tools/claves.py. Se ponen los puntos en la memoria y se pide la clasificacion."""
        for pts in ([25, 60, 50, 40, 30, 20, 10, 5, 0, 0, 0, 0], [35, 60, 50, 40, 30, 20, 10, 5, 0, 0, 0, 0], [18, 60, 50, 40, 30, 20, 10, 5, 0, 0, 0, 0]):
            g = Partida()
            g.toca("1")
            for i, p in enumerate(pts):
                g.mem[0x9410 + 16 * i] = p
            g.mem[0xCFA5], g.mem[0xCFA6], g.mem[0xCFA7], g.mem[0xCFA8] = 5, 0, 3, 0
            g.pulsa()
            g.z.pc = 0x800F
            g.hasta_pc(0x81DE)
            k = "".join("%X" % g.mem[0x4E07 + i] for i in range(15))
            b = claves.lee(k)
            self.assertEqual(claves.escribe(b), k)
            ganan = sorted(range(12), key=lambda i: (-pts[i], i))
            self.assertEqual([b[2], b[4], b[6]], ganan[:3])
            # el jugador, el quinto: la clave no lleva sus puntos
            self.assertEqual(0 in b[2:10:2] if b[0] & 8 else b[9] == pts[0], pts[0] != 25)

    def test_la_clave_del_quinto_pierde_sus_puntos(self):
        g = Espejo()
        escenas.teclea(g, "253E328B31BC214")           # la hace el juego con el jugador quinto y 25 puntos
        self.assertNotIn(0, claves.lee("253E328B31BC214")[2:10:2])
        self.assertLess(g.mem[0x9410], 30)

    def test_la_clave_del_campeon_no_vale(self):
        g = Espejo()
        self.assertNotEqual(escenas.teclea(g, claves.escribe([15, 5, 0, 120, 1, 60, 2, 50, 3, 40])), MENU)

    def test_el_circuito_ocho_cuelga_el_juego(self):
        """Una clave correcta con el circuito 7 (el octavo) entra, y al correr el juego no vuelve."""
        g = Partida()
        k = claves.escribe([7, 5, 1, 60, 2, 50, 3, 40, 7, 3])
        g.li = P.Lienzo()
        e = Espejo()
        self.assertEqual(escenas.teclea(e, k), MENU)
        self.assertEqual(e.w(0xFC79), 7)
        f = e.guarda()
        g.vuelve(f)
        g.pulsa("2")
        g.hasta_pc(0x74D4)
        g.pulsa()
        with self.assertRaises(RuntimeError):
            g.hasta_pc(MENU, CUALQUIERA, PASO, tope=30_000_000)


class Curiosidades(unittest.TestCase):
    def test_el_guion_del_teclado_tambien_para(self):
        """La tecla 10 (el -), escrita a pelo en 0xA4AA, para el juego sin decir nada, hasta otra tecla."""
        g = practicas()
        for _ in range(5):
            g.paso(8)
        g.pulsa("-", ARRIBA)
        while g.hasta_pc(PASO, 0xCA8A) != 0xCA8A:
            pass
        self.assertEqual(g.w(g.z.sp), 0xA4B8)
        g.pulsa()
        g.hasta_pc(CUALQUIERA)
        with self.assertRaises(RuntimeError):
            g.hasta_pc(PASO, tope=5_000_000)
        g.pulsa("m")
        self.assertEqual(g.hasta_pc(PASO), PASO)

    def test_la_primera_linea_no_se_corre(self):
        """Con la camara en una Y multiplo de 16 y una X que no lo es de 4, la linea de arriba sale hasta seis puntos movida."""
        g = practicas()
        p, n = PilotoRapido(g), 0
        for _ in range(400):
            g.paso(p.mandos())
            x, y = g.camara
            n += y & 15 == 0 and x & 3 != 0
        self.assertGreater(n, 5)


class Sonidos(unittest.TestCase):
    def test_todos_suenan(self):
        t = sonidos.todos()
        self.assertEqual(len(t), 7)
        for n, (ev, t0, t1) in t.items():
            self.assertTrue(any(r in (8, 9, 10) and v for _t, r, v in ev), n)

    def test_no_hay_musica(self):
        """En los menus, sin tocar nada, el PSG no recibe ningun volumen."""
        g = Partida()
        g.sonido()
        espera(g, 500)
        self.assertEqual([e for e in g.sonido() if e[1] in (8, 9, 10) and e[2]], [])


if __name__ == "__main__":
    unittest.main()
