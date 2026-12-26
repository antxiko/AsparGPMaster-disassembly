# Aspar GP Master - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **Aspar GP Master** (Dinamic, 1988) para MSX, una cinta con la pantalla de carga y el juego en dos partes.

- **100 %** del binario explicado: 17.983 bytes de código y 28.594 de datos con nombre; ni un byte sin asignar.
- **54,9 %** de las instrucciones comentadas, 993 rutinas y etiquetas.
- El listado reensambla en el volcado **byte a byte** (`make verify`).
- Los siete circuitos, con su mapa y su carrera: [LOS CIRCUITOS](docs/es/LOS-CIRCUITOS.md). Por qué te adelantan: [LAS REGLAS](docs/es/LAS-REGLAS.md).
- La clave de la última carrera, la del campeón que no vale y otros hallazgos: [SECRETOS Y FALLOS](docs/es/SECRETOS-Y-FALLOS.md).
- Cada imagen y cada sonido sale de leer la cinta o de ejecutarla en nuestro propio emulador.

La web: <https://antxiko.github.io/AsparGPMaster-disassembly/es/>
(en inglés: <https://antxiko.github.io/AsparGPMaster-disassembly/>).

## Rehacerlo

La imagen del original no se distribuye. Pon la tuya en la raíz como `aspar.tsx` (sha1 `5af899ad...`) y ejecuta `make`. Los detalles están en [POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

El juego es de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios, el análisis y la documentación. Lee [AVISO-LEGAL.md](AVISO-LEGAL.md).
