#!/usr/bin/env python3
"""De las notas escritas a mano (src/X.mano) a las que lee mkasm.py (src/X.notes).

  DIR =nombre titulo    nombre de la rutina o del dato
  DIR == texto          cabecera
  DIR texto             comentario de esa instruccion
  D ini fin nombre txt  datos
  F dir anchura         como se escriben

Para el juego anade ademas lo que tools/compilado.py relee de la parte compilada, donde no haya un comentario a mano.

Uso: anota.py <modulo>
"""
import os
import re
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))


def lee(m):
    L, C, B, D, F = {}, {}, [], [], []
    for n, ln in enumerate(open(os.path.join(RAIZ, "src", m + ".mano"), encoding="utf-8"), 1):
        ln = ln.rstrip()
        if not ln or ln.startswith("#"):
            continue
        k = re.match(r"^D ([0-9a-f]{4}) ([0-9a-f]{4}) (\S+) ?(.*)$", ln)
        if k:
            D.append((int(k[1], 16), int(k[2], 16), k[3], k[4]))
            continue
        k = re.match(r"^F ([0-9a-f]{4}) (\S+)$", ln)
        if k:
            F.append((int(k[1], 16), k[2]))
            continue
        k = re.match(r"^([0-9a-f]{4}) (.*)$", ln)
        if not k:
            sys.exit("%s.mano:%d: no la entiendo: %s" % (m, n, ln))
        a, t = int(k[1], 16), k[2]
        if t.startswith("== ") or t == "==":
            B.append((a, t[3:]))
        elif t.startswith("="):
            p = t[1:].split(None, 1)
            if a in L:
                sys.exit("%s.mano:%d: nombre repetido en %04X" % (m, n, a))
            L[a] = (p[0], p[1] if len(p) > 1 else "")
        else:
            if a in C:
                sys.exit("%s.mano:%d: comentario repetido en %04X" % (m, n, a))
            C[a] = t
    return L, C, B, D, F


def main():
    m = sys.argv[1]
    L, C, B, D, F = lee(m)
    if m == "aspar":
        import compilado
        for a, t in compilado.comentarios(L).items():
            C.setdefault(a, t)
        # que variable o tabla es cada direccion que se lee o se escribe
        X = compilado.Lector()
        quien = {a: n.replace("_", " ") for a, _, n, _ in D if a > 0x4E00}
        quien.update({a: n.replace("_", " ") for a, n in X.var.items()})
        for a in sorted(X.tr_inicios()):
            o = X.b(a)
            k = 1 if o in (0x22, 0x2A, 0x32, 0x3A, 0x21, 0x11, 0x01) else 2 if o == 0xED and X.b(a + 1) in (0x43, 0x4B, 0x53, 0x5B) \
                else 2 if o in (0xDD, 0xFD) and X.b(a + 1) in (0x21, 0x22, 0x2A) else 0
            if k and a not in C:
                d = X.w(a + k)
                if d in quien:
                    C[a] = quien[d]
                elif o in (0x22, 0x32, 0xED) and compilado.ORG <= d < 0xD009:
                    i = max(y for y in X.tr_inicios() if y <= d)
                    if d - i < 4 and X.cod[d]:
                        C[a] = "cambia la instruccion de 0x%04X" % i
        # columna y fila de cada texto que se coloca
        ini = sorted(X.tr_inicios())
        for i, x in enumerate(ini):
            if X.b(x) == 0xCD and X.w(x + 1) in (0x92A5, 0x7D81):
                for y in ini[max(0, i - 3):i]:
                    o = X.b(y)
                    t = "columna %d, fila %d" % (X.b(y + 2), X.b(y + 1)) if o == 0x21 else "columna %d" % X.b(y + 1) if o == 0x26 \
                        else "fila %d" % X.b(y + 1) if o == 0x2E else "la tecla %s" % chr(X.b(y + 1)) if o == 0x3E and X.w(x + 1) == 0x7D81 else None
                    if t and (y not in C or C[y] == "p1"):
                        C[y] = t
        # los textos y las teclas pegados detras de un call
        import json
        raw = open(os.path.join(RAIZ, "work", "aspar.raw"), "rb").read()
        for a, b in json.load(open(os.path.join(RAIZ, "work", "aspar.trace.json")))["params"]:
            t = raw[a - compilado.ORG:b - 1 - compilado.ORG].decode("latin1")
            if raw[b - 1 - compilado.ORG] == 0xFF:
                D.append((a, b, "teclas_%04x" % a, "Las teclas que valen aqui: %s. El 0xFE es que se acabo el tiempo" % t.rstrip("\xfe")))
            else:
                D.append((a, b, "texto_%04x" % a, ("Texto: " + t.strip()) if t.strip() else "%d espacios, para borrar" % len(t)))
            F.append((a, "32"))
    out = ["# Generado por tools/anota.py a partir de src/%s.mano. No se edita a mano" % m]
    out += ["L 0x%04x %s %s" % (a, n, t) for a, (n, t) in sorted(L.items())]
    out += ["B 0x%04x %s" % x for x in B]
    out += ["C 0x%04x %s" % x for x in sorted(C.items())]
    out += ["D 0x%04x 0x%04x %s %s" % x for x in D]
    out += ["F 0x%04x %s" % x for x in F]
    with open(os.path.join(RAIZ, "src", m + ".notes"), "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(x.rstrip() for x in out) + "\n")


if __name__ == "__main__":
    main()
