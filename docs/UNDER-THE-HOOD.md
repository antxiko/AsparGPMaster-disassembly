# Under the hood

## Rebuilding the tape

The tape is not distributed. With yours in the root as `aspar.tsx` (47,266 bytes, sha1 `5af899adb396a5d738c8831277601d07b094baba`):

    make              # trace, listings, the tape put together byte by byte and checks
    make test         # the tests of the listing
    make test_juego   # the tests of the game (they need gcc and an MSX BIOS)
    make imagenes     # the pictures (needs PIL)
    make gif          # the races and the GIFs
    make sonidos      # the MP3s (needs lameenc)
    make coteja       # what is drawn against what is run
    make web          # the pages, with Jekyll

`make verify` reassembles the three listings, puts the tape back together with them and compares all of it with the original.

## The figures

| | |
|---|---|
| bytes in the three listings | 46,577 |
| of which, code | 17,983 |
| and data, all named | 28,594 |
| unidentified bytes | 0 |
| instructions | 8,629 |
| commented instructions | 4,740 (54.9%) |
| routines and labels | 993 |

The pace comes from counting cycles on our emulator: it has not been compared with an MSX.

## The tape

| | Listing | What it is |
|---|---|---|
| aspar | `cargador.bas` | the loader |
| scr | `portada.asm` | the loading screen |
| asp1 | `arranque.asm` and `aspar.asm` | the circuits and the track, which move underneath the BASIC |
| asp2 | `aspar.asm` | the race, the championship and the screen and sound routines |

To find out whether there is memory somewhere it writes the word `DiNaMiC` and looks to see if it stays.

## Half of it is a compiled program

From 0x9858 to 0xB829, each statement always comes out as the same string of instructions: it was written in another language and a machine translated it. `tools/compilado.py` reads back **1,044 statements**, and the listing carries them alongside. The tape does not say which compiler was used.

| In `aspar.asm` | |
|---|---|
| `compone_pista` (0x501E) | paints the piece in view |
| `monta_circuito` (0x61F8) | rebuilds a whole circuit |
| `hace_clave` (0x7DA1) | makes the code |
| `tiempos_rivales` (0x81E2) | the draw for the times |
| `mira_choques` (0x8731) | whether two bikes touch |
| `ruido_motor` (0x8FAB) | the engine's noise |
| `cortina` (0x9387) | wipes the screen |
| `gran_premio` (0x9991) | from qualifying to the points |
| `bucle_de_carrera` (0x9C8A) | one step of all the bikes |
| `espera_la_salida` (0xA006) | the lights |
| `pasa_por_meta` (0xA1D5) | the lap and the checkpoints |
| `motor_de_la_moto` (0xA644) | push and friction |
| `piensa_la_otra` (0xAC91) | how the others ride |

## A circuit in 300 bytes

There is no ready-made map. Each circuit is a **list of sections**, straights and bends hooked together by their corners, and two lists of things around them: stands, hoardings and trees (0x61F8). The program lays them down until it has filled a map of 5,800 pieces.

The tufts in the grass come from a sum that always starts the same, so **they are always in the same place** (0x655D).

## A hundred pieces per step

On each step the piece of track in view is painted all over again: a hundred pieces, shifted to the exact dot, with the bikes on top (0x501E). That is some five pictures per second in practice and fewer with bikes in view.
