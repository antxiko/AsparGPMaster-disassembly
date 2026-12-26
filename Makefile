# Aspar GP Master (Dinamic, MSX, cinta) - desensamblado
#
# Una cinta con cuatro ficheros: el cargador en BASIC ("aspar"), la pantalla de carga ("scr") y las dos mitades del juego
# ("asp1" y "asp2"). La primera se carga en 0x83E8 y se muda a 0x4000; la segunda se carga encima y se queda. Cada listado va
# en las direcciones donde se ejecuta (el juego, seguido, de 0x4D35 a 0xE5A8); tools/monta_cinta.py dice que trozo de la cinta es cada uno.
#
# El orden: sacar los ficheros -> trazar y generar los listados -> reensamblar, volver a montar la cinta y comprobar que sale
# byte a byte -> lo que el reensamblado NO cubre.
# La cinta no se distribuye: hace falta en la raiz, aspar.tsx.

TSX  = aspar.tsx
SHA  = 47b6ade6d6f40eca6b10987059cf03b60bc35ae77c7420960fd85789802e0f4e
SRC  = src
W    = work
WORK = work
PY  ?= python3
PYIMG ?= /c/Users/Antxiko/AppData/Local/Programs/Python/Python313/python.exe
MSX_BIOS ?= C:/Users/Antxiko/Documents/openMSX/share/systemroms/vg8020_basic-bios1.rom
SALIDA ?= work/web
export MSX_BIOS W

MODS = portada arranque aspar
ORG_portada  = 0x9E98
ORG_arranque = 0xC3E8
ORG_aspar    = 0x4D35
SYM_portada  = $(W)/msx.sym
SYM_arranque = $(W)/msx.sym
SYM_aspar    = $(W)/msx.sym
TIT_portada  = ASPAR GP MASTER - MSX (Dinamic) - la pantalla de carga
TIT_arranque = ASPAR GP MASTER - MSX (Dinamic) - busca RAM en la pagina 1 y muda alli la primera mitad del juego
TIT_aspar    = ASPAR GP MASTER - MSX (Dinamic) - el juego, en las direcciones donde se ejecuta

.PHONY: all cinta trace listado verify sanity densidad test test_juego imagenes gif sonidos coteja ediciones

all: listado verify sanity

$(TSX):
	@echo " Falta $@, y este repositorio NO la distribuye. Es Aspar GP Master (Dinamic) para MSX."
	@echo "     sha256: $(SHA)"
	@false

cinta: $(W)/.cinta
$(W)/.cinta: $(TSX) tools/tsx_parse.py tools/monta_cinta.py
	@echo "$(SHA)  $(TSX)" | shasum -a 256 -c -
	@$(PY) tools/tsx_parse.py $(TSX) $(W)/cinta --manifest >/dev/null
	@$(PY) tools/monta_cinta.py prepara
	@touch $@

$(W)/%.trace.json: $(W)/.cinta $(SRC)/%.entries $(SRC)/%.nocode tools/z80trace.py
	$(PY) tools/z80trace.py $(W)/$*.raw $(ORG_$*) $(SRC)/$*.entries $(W)/$* $(SRC)/$*.nocode

trace: $(MODS:%=$(W)/%.trace.json)

$(SRC)/%.notes: $(SRC)/%.mano $(SRC)/variables.txt $(W)/%.trace.json tools/anota.py tools/compilado.py
	$(PY) tools/anota.py $*

$(SRC)/%.asm: $(W)/%.trace.json $(SRC)/%.notes tools/mkasm.py
	$(PY) tools/mkasm.py $(W)/$*.raw $(ORG_$*) $(W)/$*.trace.json $(SRC)/$*.notes $(SYM_$*) $@ "$(TIT_$*)"

.PRECIOUS: $(W)/%.trace.json $(SRC)/%.notes

listado: $(MODS:%=$(SRC)/%.asm)

# La prueba que decide si el desensamblado es fiable: los listados dan los ficheros, y la cinta entera.
verify: listado
	@mkdir -p $(W)/monta
	@for m in $(MODS); do sh tools/verify_build.sh $(SRC)/$$m.asm $(W)/$$m.raw - sin $(W)/monta || exit 1; done
	@echo "== la cinta, montada con lo reensamblado =="
	@$(PY) tools/monta_cinta.py monta $(W)/monta

# Lo que el reensamblado NO puede cazar: que unos datos se esten leyendo como codigo, o que un byte no este explicado.
sanity: listado
	@for m in $(MODS); do echo "================ $$m"; \
	  $(PY) tools/check_trace.py $(W)/$$m.trace.json $(SRC)/$$m.nocode && \
	  JUEGO=$$m $(PY) tools/check_datos_como_codigo.py $(W) $(SRC) && \
	  $(PY) tools/check_entradas.py $(SRC)/$$m.entries $(SRC)/$$m.notes $(SRC)/$$m.nocode && \
	  $(PY) tools/check_notas.py $(SRC)/$$m.notes $(SRC)/$$m.asm && \
	  $(PY) tools/valida_c.py $(SRC)/$$m.asm $(SRC)/$$m.notes && \
	  $(PY) tools/presupuesto.py $(W) $(SRC) $$m || exit 1; done

densidad:
	@for m in $(MODS); do echo "== $$m"; $(PY) tools/densidad.py $(SRC)/$$m.asm; done

test:
	@$(PY) -m unittest tests.test_listado -v

# ---------------------------------------------------------------------------
# Lo que sale de leer y ejecutar la cinta. Necesitan PIL, numpy y lameenc (PYIMG) y, menos las imagenes, la BIOS de un MSX1.
# ---------------------------------------------------------------------------
test_juego:
	$(PYIMG) -m unittest tests.test_juego -v

imagenes:
	$(PYIMG) tools/imagenes.py $(SALIDA)/imagenes

gif:
	$(PYIMG) tools/escenas.py $(SALIDA)/gif $(SALIDA)/imagenes

sonidos:
	$(PYIMG) tools/sonidos.py $(SALIDA)/audio

coteja:
	$(PYIMG) tools/coteja.py

# Otras ediciones: solo para comparar, no se distribuyen. OTRAS es la carpeta de los volcados.
OTRAS ?= C:/Users/Antxiko/Documents/FERPECT/FERPECT MSX1
ediciones:
	$(PY) tools/ediciones.py "$(OTRAS)"

JEKYLL ?= C:/msys64/mingw64/bin/ruby C:/msys64/mingw64/bin/jekyll
web:
	python3 tools/jekyll.py docs
	python3 tools/make_web.py docs/imagenes docs/index.html en
	python3 tools/make_web.py docs/imagenes docs/es/index.html es
	rm -rf $(WORK)/_site
	$(JEKYLL) build -s docs -d $(WORK)/_site
	python3 tools/check_enlaces.py $(WORK)/_site

.PHONY: web
