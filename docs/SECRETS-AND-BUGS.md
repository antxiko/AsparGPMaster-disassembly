# Secrets and bugs

Found by reading the listing and checked by running the game, except where stated.

## A message hidden in the loading screen

![the message](imagenes/mensaje_escondido.png)

*Above, the loading screen as it is seen. Below, the same piece with another ink.*

Between the two stripes, under the name, there seems to be nothing. **There is: it says `DINAMIC: LA PASADA`** (something like "Dinamic: awesome"), in black letters on a black background (row 7 of the colours, 0xB800 in `portada.asm`). It has been there since 1988. Why they covered it instead of erasing it, the tape does not say.

## Into the last race

![the code](imagenes/clave.gif)

**C528712E32A8303** starts in Brno, the last circuit, with five bikes and 120 points. With that lead, quitting is enough to be champion.

The code holds the circuit, the bikes and the points of the leaders. Those of the rest **are lost**, and drawn by lot on returning (0x7BD2 in `aspar.asm`). `tools/claves.py` reads and makes them.

## Being fifth ends badly

If you are fifth, the code keeps the first four **and not you** (0x7DBC). On continuing you get random points.

## The champion's code

![the champion's code](imagenes/campeon.png)

On winning the championship a last code appears. If you type it in, CLAVE ERRONEA ("wrong code"): the program turns it down (0x7452). The tape does not say what it was for.

## The eighth circuit

The program lets through a code for the eighth circuit, which does not exist. On starting to qualify it looks for one where there is none **and hangs**. The game never gives such a code: you have to make it.

## The other pause

The hyphen key stops the race as well, **and nothing says so** (0xA4AA). It does not beep, nor does it stop the clock. We suppose it is left over from testing.

## Z has no letter

When choosing the keys, Z comes out as a square (0x7D33). The count of the letters ends one short. It works all the same.

## The line that dances

Every now and then the top line of the track comes out shifted: the program that slides the picture starts one line lower than it should (0x514F).

## Jerez, Portuguese Grand Prix

![Jerez's card](imagenes/ficha_jerez.png)

So says the game. And Imola's record lap reads SIN DATOS, NUEVO TRAZADO: no data, new track.

## Imola is a stowaway

The circuits did not fit in a row in the memory. Imola is tucked **in among the drawings of the pieces**, in the place of ten that no map uses (0xE309). And its last object sticks out a row below the map.

## Left behind on the tape

- A link to receive the program **from another computer**, through the ports (0xBF66).
- Bits of the program **as it was written**: `FINAL: CALL INIT` (0x53DE).
- An old version of the menus and of the code (0xC125).

## The other editions

We compared them, we did not play them.

- There are **three Spanish versions**. In the third the other bikes run faster: 600 ahead instead of 500.
- **The English one** is that third one, translated. Instead of ASPAR it says GRAND PRIX.
