# Secretos y fallos

Encontrados leyendo el listado y comprobados ejecutando el juego, salvo donde se dice.

## Un mensaje escondido en la pantalla de carga

![el mensaje](../imagenes/mensaje_escondido.png)

*Arriba, la pantalla de carga como se ve. Abajo, el mismo trozo con otra tinta.*

Entre las dos franjas, debajo del nombre, parece que no hay nada. **Sí lo hay: pone `DINAMIC: LA PASADA`**, en letras negras sobre fondo negro (fila 7 de los colores, 0xB800 de `portada.asm`). Lleva ahí desde 1988. Por qué lo taparon en vez de borrarlo, la cinta no lo dice.

## Entrar en la última carrera

![la clave](../imagenes/clave.gif)

**C528712E32A8303** empieza en Brno, el último circuito, con cinco motos y 120 puntos. Con esa ventaja basta con abandonar para ser campeón.

La clave guarda el circuito, las motos y los puntos de los primeros. Los de los demás **se pierden**, y al volver se sortean (0x7BD2 de `aspar.asm`). `tools/claves.py` las lee y las fabrica.

## Ir quinto sale mal

Si vas quinto, la clave guarda a los cuatro primeros **y a ti no** (0x7DBC). Al continuar te tocan puntos al azar.

## La clave del campeón

![la clave del campeón](../imagenes/campeon.png)

Al ganar el campeonato sale una última clave. Si la tecleas, CLAVE ERRONEA: el programa la rechaza (0x7452). Para qué era, la cinta no lo dice.

## El octavo circuito

El programa deja pasar una clave del octavo circuito, que no existe. Al empezar los entrenamientos busca uno donde no lo hay **y se cuelga**. El juego nunca da una clave así: hay que fabricarla.

## La otra pausa

La tecla del guion también para la carrera, **y no lo dice en ninguna parte** (0xA4AA). No pita, ni para el reloj. Suponemos que es un resto de las pruebas.

## La Z no tiene letra

Al elegir las teclas, la Z sale como un cuadro (0x7D33). La cuenta de las letras acaba una antes. Funciona igual.

## La línea que baila

Cada cierto tiempo, la primera línea de la pista sale movida: el programa que corre el dibujo empieza una línea más abajo de lo que debe (0x514F).

## Jerez, Gran Premio de Portugal

![la ficha de Jerez](../imagenes/ficha_jerez.png)

Lo dice el juego. Y la vuelta récord de Imola pone SIN DATOS, NUEVO TRAZADO.

## Imola va de polizón

Los circuitos no cabían seguidos en la memoria. Imola está metido **entre los dibujos de las piezas**, en el sitio de diez que ningún mapa usa (0xE309). Y su último objeto se sale una fila por debajo del mapa.

## Lo que se quedó por la cinta

- Un enlace para recibir el programa **desde otro ordenador**, por los puertos (0xBF66).
- Trozos del programa **tal como se escribió**: `FINAL: CALL INIT` (0x53DE).
- Una versión vieja de los menús y de la clave (0xC125).

## Las otras ediciones

Las hemos comparado, no jugado.

- Hay **tres versiones españolas**. En la tercera las otras motos corren más: 600 de ventaja en vez de 500.
- **La inglesa** es esa tercera, traducida. En vez de ASPAR pone GRAND PRIX.
