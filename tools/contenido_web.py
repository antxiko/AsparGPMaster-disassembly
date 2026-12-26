#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Aspar GP Master'
EDITOR = 'Dinamic'
ANIO = 1988
REPOSITORIO = 'https://github.com/antxiko/AsparGPMaster-disassembly'
SHA1 = '5af899adb396a5d738c8831277601d07b094baba'
TAM = 46577
CODIGO = 17983
DATOS = 28594
RUTINAS = 993
INSTRUCCIONES = 8629
COMENTARIOS = 4740


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Aspar GP Master</em> es un juego de Dinamic de 1988 para MSX. Todos los derechos sobre el juego siguen siendo de sus '
       'titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': '<em>Aspar GP Master</em> is a 1988 Dinamic game for the MSX. All rights in the game remain with their holders. This is '
       'preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Aspar GP Master - desensamblado comentado',
        'claim': 'El campeonato del mundo de 80 c.c. Aqu&iacute; est&aacute;n <b>los siete circuitos enteros</b>, un campeonato '
                 'jugado de principio a fin y las reglas de verdad: <b>la moto que sale delante corre m&aacute;s que la tuya</b> '
                 'y el veloc&iacute;metro no mide la velocidad. Y sus secretos: la clave que entra en la &uacute;ltima carrera y '
                 '<b>la del campe&oacute;n, que no vale</b>.',
        'ficha': ['Dinamic Soft. - <b>1988</b>',
                  'programa de <b>Pedro Sudon</b>, <b>Jose Juan Garcia</b>, <b>Orlando Araujo</b> y <b>Paco Martin</b>',
                  'dise&ntilde;o de <b>Javier Cubedo</b>',
                  'cinta de <b>47.266 bytes</b>',
                  'Volcado <b>5af899ad...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos de la cinta</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro, y las carreras est&aacute;n jugadas con las teclas.'},
 'en': {'titulo': 'Aspar GP Master - commented disassembly',
        'claim': 'The 80 cc world championship. Here are <b>the seven circuits in full</b>, a championship played from beginning '
                 'to end and the real rules: <b>the bike that starts in front runs faster than yours</b> and the speedometer '
                 "does not measure the speed. And its secrets: the code that gets into the last race and <b>the champion's one, "
                 'which does not work</b>.',
        'ficha': ['Dinamic Soft. - <b>1988</b>',
                  'program by <b>Pedro Sudon</b>, <b>Jose Juan Garcia</b>, <b>Orlando Araujo</b> and <b>Paco Martin</b>',
                  'design by <b>Javier Cubedo</b>',
                  '<b>47,266-byte</b> tape',
                  'Dump <b>5af899ad...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the tape's own "
                 'data</b> or from <b>running it</b> on an emulator of ours, and the races are played with the keys.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'the keys, a Grand Prix and the championship',
   'las teclas, un Gran Premio y el campeonato'),
  ('THE-CIRCUITS.html',
   'LOS-CIRCUITOS.html',
   'The circuits',
   'Los circuitos',
   'the seven maps and a lap of each',
   'los siete mapas y una vuelta en cada uno'),
  ('THE-RULES.html',
   'LAS-REGLAS.html',
   'The rules',
   'Las reglas',
   'your bike, the ground, the other bikes and the times',
   'tu moto, el suelo, las otras motos y los tiempos'),
  ('THE-PICTURES.html',
   'LOS-DIBUJOS.html',
   'The pictures',
   'Los dibujos',
   'the bikes, the pieces of the circuits and the menus',
   'las motos, las piezas de los circuitos y los men&uacute;s'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'the engine and six effects, in MP3',
   'el motor y seis efectos, en MP3'),
  ('THE-TEXTS.html',
   'LOS-TEXTOS.html',
   'The texts',
   'Los textos',
   'everything it writes, translated, and who signs it',
   'todo lo que escribe, traducido, y qui&eacute;n lo firma')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'the codes, the other pause and Imola the stowaway',
   'las claves, la otra pausa e Imola de poliz&oacute;n')],
 [('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'the tape, the compiled program and a circuit in 300 bytes',
   'la cinta, el programa compilado y un circuito en 300 bytes')]]

VIEJAS = {}

LOGOTIPO = 'portada.png'
