# Por dentro

## Rehacer la cinta

La cinta no se distribuye. Con la tuya en la raíz como `aspar.tsx` (47.266 bytes, sha1 `5af899adb396a5d738c8831277601d07b094baba`):

    make              # trazado, listados, la cinta montada byte a byte y comprobaciones
    make test         # las pruebas del listado
    make test_juego   # las pruebas del juego (necesitan gcc y una BIOS de MSX)
    make imagenes     # las imágenes (necesita PIL)
    make gif          # las carreras y los GIF
    make sonidos      # los MP3 (necesita lameenc)
    make coteja       # lo dibujado contra lo ejecutado
    make web          # las páginas, con Jekyll

`make verify` reensambla los tres listados, vuelve a montar la cinta con ellos y la compara entera con la original.

## Las cifras

| | |
|---|---|
| bytes en los tres listados | 46.577 |
| de ellos, código | 17.983 |
| y datos, con nombre | 28.594 |
| bytes sin identificar | 0 |
| instrucciones | 8.629 |
| instrucciones comentadas | 4.740 (54,9 %) |
| rutinas y etiquetas | 993 |

El ritmo sale de contar ciclos en nuestro emulador: no está comparado con un MSX.

## La cinta

| | Listado | Qué es |
|---|---|---|
| aspar | `cargador.bas` | el cargador |
| scr | `portada.asm` | la pantalla de carga |
| asp1 | `arranque.asm` y `aspar.asm` | los circuitos y la pista, que se mudan debajo del BASIC |
| asp2 | `aspar.asm` | la carrera, el campeonato y las rutinas de pantalla y sonido |

Para saber si hay memoria en un sitio escribe la palabra `DiNaMiC` y mira si se queda.

## La mitad es un programa compilado

Desde 0x9858 hasta 0xB829, cada orden sale siempre con la misma ristra de instrucciones: lo escribieron en otro lenguaje y lo tradujo una máquina. `tools/compilado.py` vuelve a leer **1.044 órdenes**, y el listado las lleva al lado. Con qué compilador se hizo no lo dice la cinta.

| En `aspar.asm` | |
|---|---|
| `compone_pista` (0x501E) | pinta el trozo que se ve |
| `monta_circuito` (0x61F8) | rehace un circuito entero |
| `hace_clave` (0x7DA1) | hace la clave |
| `tiempos_rivales` (0x81E2) | el sorteo de los tiempos |
| `mira_choques` (0x8731) | si dos motos se tocan |
| `ruido_motor` (0x8FAB) | el ruido del motor |
| `cortina` (0x9387) | borra la pantalla |
| `gran_premio` (0x9991) | de los entrenamientos a los puntos |
| `bucle_de_carrera` (0x9C8A) | un paso de todas las motos |
| `espera_la_salida` (0xA006) | el semáforo |
| `pasa_por_meta` (0xA1D5) | la vuelta y los controles |
| `motor_de_la_moto` (0xA644) | empujar y rozar |
| `piensa_la_otra` (0xAC91) | cómo conducen las demás |

## Un circuito en 300 bytes

No hay ningún mapa hecho. Cada circuito es una **lista de tramos**, rectas y curvas que se enganchan por las esquinas, y dos listas de cosas alrededor: gradas, carteles y árboles (0x61F8). El programa los va colocando hasta llenar un mapa de 5.800 piezas.

Los matojos de la hierba salen de una cuenta que empieza siempre igual, así que **están siempre en el mismo sitio** (0x655D).

## Cien piezas por paso

En cada paso se vuelve a pintar entero el trozo de pista que se ve: cien piezas, corridas al punto exacto, con las motos encima (0x501E). Son unas cinco imágenes por segundo en las prácticas y menos con motos a la vista.
