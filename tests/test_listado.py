"""Los listados contra la cinta. Sin numpy ni PIL: lo corre el python3 del sistema. Hace falta aspar.tsx y haber hecho `make listado verify`."""
import hashlib
import json
import os
import re
import subprocess
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import claves  # noqa: E402
import compilado  # noqa: E402
import formatos as F  # noqa: E402
import monta_cinta  # noqa: E402

MODS = ("portada", "arranque", "aspar")


def lee(*p):
    with open(os.path.join(RAIZ, *p), encoding="utf-8") as f:
        return f.read()


def asm(m):
    return lee("src", m + ".asm")


def codigo():
    return [(a, b) for k, a, b in json.loads(lee("work", "aspar.trace.json"))["blocks"] if k == "c"]


class Cinta(unittest.TestCase):
    def test_sha_de_la_cinta(self):
        with open(F.TSX, "rb") as f:
            self.assertEqual(hashlib.sha256(f.read()).hexdigest(), monta_cinta.SHA)

    def test_los_listados_rehacen_la_cinta(self):
        d = os.path.join(RAIZ, "work", "prueba")
        os.makedirs(d, exist_ok=True)
        for m in MODS:
            subprocess.run(["pasmo", "--bin", os.path.join(RAIZ, "src", m + ".asm"), os.path.join(d, m + ".bin")], check=True, capture_output=True)
        self.assertEqual(hashlib.sha256(monta_cinta.monta(d)).hexdigest(), monta_cinta.SHA)

    def test_cabeceras_de_los_tres_bin(self):
        self.assertEqual([b[:3] for b in F.BINES], [(0x9E98, 0xBAFF, 0x9E98), (0x83E8, 0xC4FC, 0xC3E8), (0x83E8, 0xDC5B, 0x9858)])

    def test_el_cargador(self):
        self.assertEqual(F.BASIC.split(b"\x1a")[0],
                         b'10 CLEAR 20,33767!:COLOR 15,1,1\r\n20 KEY OFF:CLS:LOCATE 10,10:PRINT"ASPAR  G.P. MASTER"\r\n30 BLOAD"cas:",R:GOTO 30\r\n')
        self.assertEqual(33767, 0x83E8 - 1)


class Listado(unittest.TestCase):
    def test_medio_listado_comentado(self):
        for m in MODS:
            ins = [x for x in asm(m).splitlines() if re.search(r"^\t[a-z].*;[0-9a-f]{4}\b", x) and not re.match(r"^\t(defb|defw) [^;]*\t; ", x)]
            con = [x for x in ins if re.search(r";[0-9a-f]{4}\s+;", x)]
            self.assertGreaterEqual(len(con) / len(ins), 0.5, m)

    def test_rutinas_llamadas_con_nombre(self):
        for m in MODS:
            self.assertEqual(set(re.findall(r"\tcall (?:\w+,)?(L_\w+|sub_\w+)", asm(m))), set(), m)

    def test_ni_un_byte_sin_explicar(self):
        for m in MODS:
            r = subprocess.run([sys.executable, os.path.join(RAIZ, "tools", "presupuesto.py"), "work", "src", m], cwd=RAIZ, capture_output=True, text=True)
            self.assertEqual(r.returncode, 0, r.stdout)

    def test_nadie_salta_a_lo_que_se_da_por_muerto(self):
        """Ni un call, ni un jp, ni un jr del codigo trazado, ni un puntero escrito en una instruccion, llevan a estos trozos."""
        L = compilado.Lector()
        van = set()
        for a in L.tr_inicios():
            o = L.b(a)
            if o in (0xC3, 0xCD) or o & 0xC7 in (0xC2, 0xC4) or o in (0x21, 0x11, 0x01, 0x22, 0x2A):
                van.add(L.w(a + 1))
            elif o in (0x18, 0x20, 0x28, 0x30, 0x38, 0x10):
                d = L.b(a + 1)
                van.add(a + 2 + (d - 256 if d > 127 else d))
        for a, b in ((0x61ED, 0x61F8), (0x7D90, 0x7DA1), (0x84DA, 0x84DF), (0x900F, 0x901A), (0x9256, 0x92A5), (0xA06F, 0xA0A4), (0xB06A, 0xB09F),
                     (0xB82A, 0xC300), (0xC3C6, 0xC415), (0xC7E8, 0xC807), (0xC93A, 0xC9A3), (0xCA66, 0xCA7B), (0xCD60, 0xCDDB), (0xCF84, 0xCFA1),
                     (0x4D36, 0x4D45), (0x4D60, 0x4D66)):
            self.assertEqual([hex(d) for d in van if a <= d < b], [], hex(a))

    def test_la_parte_compilada_se_relee_entera(self):
        """Ninguna instruccion de 0x9858-0xB829 se queda sin entender."""
        o = compilado.Lector().bloques(compilado.INI, compilado.FIN)
        self.assertEqual([t for t in o if "??" in t[2]], [])
        self.assertGreater(sum(1 for t in o if t[1] is not None), 800)


class Datos(unittest.TestCase):
    def test_circuitos(self):
        v = [(F.mapa(n).ancho, F.mapa(n).alto, F.circuito(n)["metros"], F.circuito(n)["base"], F.circuito(n)["segundo"], len(F.circuito(n)["controles"]),
              len(F.mapa(n).tramos), len(F.mapa(n).objetos)) for n in range(7)]
        self.assertEqual(v, [(57, 101, 3312, 98, 39, 6, 231, 98), (68, 69, 4218, 123, 28, 6, 222, 105), (57, 100, 5040, 120, 24, 2, 166, 103),
                             (58, 99, 4542, 117, 23, 1, 159, 92), (51, 113, 6134, 151, 22, 5, 199, 84), (58, 100, 4168, 100, 30, 2, 157, 85),
                             (58, 100, 5394, 144, 20, 3, 167, 90)])
        self.assertEqual({F.circuito(n)["vueltas"] for n in range(7)}, {5})

    def test_los_datos_de_cada_circuito_van_seguidos(self):
        r = sorted((F.circuito(n)["ini"], F.mapa(n).fin_objetos) for n in range(7))
        self.assertEqual(r[:6], [(0x6B29, 0x6C78), (0x6C78, 0x6DBC), (0x6DBC, 0x6EE9), (0x6EE9, 0x7014), (0x7014, 0x7134), (0x7134, 0x7252)])
        self.assertEqual(r[6], (0xE309, 0xE449))

    def test_puntos_y_corredores(self):
        self.assertEqual(F.PUNTOS, [20, 17, 15, 13, 10, 9, 8, 7, 6, 5])
        self.assertEqual(F.CORREDORES[0], "JORGE M.ASPAR")
        self.assertEqual(len(F.CORREDORES), 13)

    def test_textos_traducidos(self):
        """El original de cada texto de tools/traducciones.tsv esta en la cinta donde dice."""
        f = [x.split("\t") for x in lee("tools", "traducciones.tsv").splitlines() if x and not x.startswith("#")]
        self.assertGreater(len(f), 55)
        for d, orig, en, _de in f:
            t = orig.split(" ... ")[0].split(" / ")[0]
            a = int(d, 16)
            self.assertTrue(F.M[a:a + 40].decode("latin1").strip().upper().startswith(t.upper()), d)
            self.assertTrue(en)

    def test_claves(self):
        self.assertEqual(claves.escribe([14, 5, 0, 120, 1, 60, 2, 50, 3, 40]), "C528712E32A8303")
        self.assertEqual(claves.lee("C528712E32A8303"), [14, 5, 0, 120, 1, 60, 2, 50, 3, 40])
        self.assertIsNone(claves.lee("C528712E32A8304"))
        self.assertIsNone(claves.lee(claves.escribe([15, 5, 0, 120, 1, 60, 2, 50, 3, 40])))         # la del campeon

    def test_mensaje_escondido_en_la_portada(self):
        """Fila 7, columnas 7 a 20: hay dibujo, y la tinta y el papel son los dos negros."""
        d, o = F.PORTADA, 0x9E98
        for c in range(7, 21):
            self.assertEqual(d[0x9F80 - o + (d[0xB800 - o + 7 * 32 + c] & 0x7F)], 0x11)
        self.assertEqual([c for c in range(32) if d[0x9F80 - o + (d[0xB800 - o + 7 * 32 + c] & 0x7F)] == 0x11 and any(d[0xA000 - o + k * 256 + 7 * 32 + c] for k in range(8))], list(range(7, 21)))

    def test_colores_de_la_portada_no_son_los_del_juego(self):
        a, b = F.PORTADA[0x9F80 - 0x9E98:0xA000 - 0x9E98], F.M[0xC4D9:0xC559]
        self.assertEqual(sum(x != y for x, y in zip(a[:64], b[:64])), 27)


if __name__ == "__main__":
    unittest.main()
