# Las reglas de verdad

Las que aplica el programa. Las de tu moto las hemos escrito aparte (`tools/modelo.py`) y dan lo mismo que el juego en más de 2.000 pasos seguidos.

## Tu moto

- **Cuanto más corre, menos acelera.** El tope son 2.000, en las cuentas del juego (0xA644 de `aspar.asm`).
- **En recto se corre más.** En cada paso se pierde un décimo de velocidad de lado; en diagonal, en los dos sentidos.
- **No se puede dar la vuelta de golpe.** Yendo hacia arriba, mandar abajo solo frena. Hay que girar antes.
- **El velocímetro miente.** No mide la velocidad: es la mitad de las revoluciones del ruido del motor (0xA5B0). Nunca pasa de 220.
- **No hay marchas, solo se oyen.** El tono sube y vuelve abajo cada 43 km/h. El programa calcula la marcha y no la usa para nada (0x9007).

## El suelo

| Contra | Qué pasa |
|---|---|
| Bordillos | nada |
| Hierba | se pierde el doble de velocidad |
| Neumáticos, árboles y carteles | deprisa, al suelo; despacio, se para |
| Piedras, muros y postes | muy deprisa, la moto explota; si no, como los neumáticos |

## Las otras motos

**La que sale delante corre más que tú**: hasta 2.450 contra tus 2.000. Cada puesto de la parrilla quita cien, así que las últimas son más lentas (0xA661).

No conocen el circuito. **Leen el camino en el suelo**: cada trozo de asfalto lleva escrito hacia dónde hay que ir (0xAC91). Un 2 % de las veces se les cruza una orden al azar.

Si dos motos chocan deprisa, **se cae la que salió detrás en la parrilla** (0xAF50). La que salió delante pasa por encima. Una de cada once veces, dice el programa, caen las dos; eso solo lo hemos leído.

## Los tiempos

- **El reloj no va en segundos.** Cuenta los pasos del programa, y cada circuito dice cuántos hacen un segundo: de 2 en Brno a casi 4 en Jarama (0x93C7).
- **Los tiempos de los rivales son un sorteo.** Al del circuito se le suman de 0 a 4 segundos al líder del campeonato y de 14 a 24 al último (0x81E2).
- **Si no te clasificas y no ves la carrera, no se corre**: se sortea (0x9A14).
