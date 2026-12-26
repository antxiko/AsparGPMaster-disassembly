; ==========================================================================
; ASPAR GP MASTER - MSX (Dinamic) - el juego, en las direcciones donde se ejecuta
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04d35


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
lccdbh:	equ 0x0ccdb

; ----------------------------------------------------------------------
; DATOS saltos_sin_uso: Cinco saltos y un ret que no usa nadie: el arranque
;   con enlace de desarrollo (0xCD60, dos veces), pintar un dibujo (0xC3C6 y
;   0xC415) y preparar la maquina (0xC591)
;   0x4d35..0x4d45  (16 bytes)

; ----------------------------------------------------------------------
; LA TABLA DE SALTOS
; El juego son dos mitades: un programa compilado (0x9858-0xB829), que lleva la carrera, y las rutinas en
; ensamblador. El compilado llama siempre por esta tabla. Los datos se pasan por 0xCFA1, 0xCFA3...
; Aqui acaba tambien el bufer de la pista (0x4001-0x4D34): al correrlo a la izquierda, 0x514F empieza un
; byte mas alla y estropea este 0xC3. No pasa nada: nadie entra por el primer salto.
; ----------------------------------------------------------------------
DATA_saltos_sin_uso:
	defb 0c3h,060h,0cdh	; 4d35
	defb 0c9h	; 4d38
	defb 0c3h,0c6h,0c3h	; 4d39
	defb 0c3h,015h,0c4h	; 4d3c
	defb 0c3h,091h,0c5h	; 4d3f
	defb 0c3h,060h,0cdh	; 4d42

; ======================================================================
; CODIGO 0x4d45..0x4d48  (3 bytes)
; ======================================================================


v_borra_pantalla:
	jp borra_pantalla		;4d45   ; borra la pantalla

; ----------------------------------------------------------------------
; DATOS saltos_vacios_1: Dos saltos a 0x4E55, que es un ret
;   0x4d48..0x4d4e  (6 bytes)
DATA_saltos_vacios_1:
	defb 0c3h,055h,04eh	; 4d48
	defb 0c3h,055h,04eh	; 4d4b

; ======================================================================
; CODIGO 0x4d4e..0x4d51  (3 bytes)
; ======================================================================


v_borra_memoria:
	jp borra_memoria		;4d4e   ; BC bytes a cero desde HL

; ----------------------------------------------------------------------
; DATOS salto_vacio_2: Otro salto a un ret
;   0x4d51..0x4d54  (3 bytes)
DATA_salto_vacio_2:
	defb 0c3h,055h,04eh	; 4d51

; ======================================================================
; CODIGO 0x4d54..0x4d5a  (6 bytes)
; ======================================================================


v_tecla_pulsada:
	jp tecla_pulsada		;4d54   ; 0 si la tecla A esta pulsada
v_azar:
	jp azar		;4d57   ; un numero al azar

; ----------------------------------------------------------------------
; DATOS salto_azar_entre: Al azar entre dos limites (0xC905). El compilado no
;   lo usa
;   0x4d5a..0x4d5d  (3 bytes)
DATA_salto_azar_entre:
	defb 0c3h,005h,0c9h	; 4d5a

; ======================================================================
; CODIGO 0x4d5d..0x4d60  (3 bytes)
; ======================================================================


v_guarda_palabra:
	jp guarda_palabra		;4d5d   ; HL en la direccion DE, y DE + 2

; ----------------------------------------------------------------------
; DATOS saltos_sin_uso_2: Leer un numero (0xC93A) y un texto (0xC99F) del
;   teclado. No los usa nadie
;   0x4d60..0x4d66  (6 bytes)
DATA_saltos_sin_uso_2:
	defb 0c3h,03ah,0c9h	; 4d60
	defb 0c3h,09fh,0c9h	; 4d63

; ======================================================================
; CODIGO 0x4d66..0x4d6f  (9 bytes)
; ======================================================================


v_multiplica:
	jp multiplica		;4d66   ; HL = HL x BC
v_multiplica_8:
	jp multiplica_8		;4d69   ; A = A x C
v_divide:
	jp divide		;4d6c   ; HL = HL / BC

; ----------------------------------------------------------------------
; DATOS salto_divide_8: Division de ocho bits. No la usa nadie
;   0x4d6f..0x4d72  (3 bytes)
DATA_salto_divide_8:
	defb 0c3h,066h,0cah	; 4d6f

; ======================================================================
; CODIGO 0x4d72..0x4d75  (3 bytes)
; ======================================================================


v_espera:
	jp espera		;4d72   ; espera un rato, o una tecla si A es 0

; ----------------------------------------------------------------------
; DATOS salto_vacio_3: Otro salto a un ret
;   0x4d75..0x4d78  (3 bytes)
DATA_salto_vacio_3:
	defb 0c3h,055h,04eh	; 4d75

; ======================================================================
; CODIGO 0x4d78..0x4d84  (12 bytes)
; ======================================================================


v_escribe_byte:
	jp escribe_byte		;4d78   ; escribe el numero A
v_escribe_numero:
	jp escribe_numero		;4d7b   ; escribe el numero HL
v_escribe_texto:
	jp escribe_texto		;4d7e   ; escribe el texto que va detras del call
v_escribe_letra:
	jp escribe_letra		;4d81   ; escribe la letra A

; ----------------------------------------------------------------------
; DATOS saltos_sin_uso_3: Salto de linea y tabulador
;   0x4d84..0x4d8a  (6 bytes)
DATA_saltos_sin_uso_3:
	defb 0c3h,023h,0cbh	; 4d84
	defb 0c3h,027h,0cbh	; 4d87

; ======================================================================
; CODIGO 0x4d8a..0x4d9f  (21 bytes)
; ======================================================================


v_prepara_pista:
	jp prepara_pista		;4d8a   ; apunta mapa, fichas y salida para pintar la pista
v_compone_pista:
	jp compone_pista		;4d8d   ; la pista que se ve, al bufer
v_pinta_dibujo:
	jp pinta_dibujo		;4d90   ; un dibujo con mascara, al bufer
v_vuelca_pista:
	jp vuelca_pista		;4d93   ; el bufer, a la pantalla
v_pinta_motos:
	jp pinta_motos		;4d96   ; todas las motos y el puente de la salida
v_mira_choques:
	jp mira_choques		;4d99   ; si la moto choca con otra
v_monta_circuito:
	jp monta_circuito		;4d9c   ; construye el mapa del circuito

; ----------------------------------------------------------------------
; DATOS salto_84da: Salto a 0x84DA. No lo usa nadie
;   0x4d9f..0x4da2  (3 bytes)
DATA_salto_84da:
	defb 0c3h,0dah,084h	; 4d9f

; ======================================================================
; CODIGO 0x4da2..0x4da5  (3 bytes)
; ======================================================================


v_marca_reloj:
	jp marca_reloj		;4da2   ; adelanta el reloj

; ----------------------------------------------------------------------
; DATOS saltos_sin_uso_4: A 0x9023 y 0xCC57, callar el sonido. No los usa
;   nadie
;   0x4da5..0x4dab  (6 bytes)
DATA_saltos_sin_uso_4:
	defb 0c3h,023h,090h	; 4da5
	defb 0c3h,057h,0cch	; 4da8

; ======================================================================
; CODIGO 0x4dab..0x4dc0  (21 bytes)
; ======================================================================


v_calla_motor:
	jp calla_motor		;4dab   ; calla el ruido del motor
v_prepara_sonido:
	jp prepara_sonido		;4dae   ; deja el sonido listo
v_mitad_p1:
	jp mitad_de_p1		;4db1   ; p1 / 2, con signo
v_efecto:
	jp lanza_efecto		;4db4   ; lanza un efecto de sonido
v_pinta_decorado:
	jp pinta_decorado_p1		;4db7   ; pinta uno de los doce decorados
v_menu_principal:
	jp menu_principal		;4dba   ; el menu principal
v_menu_competicion:
	jp menu_competicion		;4dbd   ; el menu de la competicion

; ----------------------------------------------------------------------
; DATOS salto_reloj_a_cero: A 0x93ED, escribir 00:00
;   0x4dc0..0x4dc3  (3 bytes)
DATA_salto_reloj_a_cero:
	defb 0c3h,0edh,093h	; 4dc0

; ======================================================================
; CODIGO 0x4dc3..0x4ddb  (24 bytes)
; ======================================================================


v_puntos_a_cero:
	jp puntos_a_cero		;4dc3   ; los puntos del campeonato, a cero
v_clasificacion_mundial:
	jp clasificacion_mundial		;4dc6   ; la clasificacion del campeonato
v_puesto_por_tiempo:
	jp puesto_por_tiempo		;4dc9   ; el puesto que da un tiempo
v_parrilla:
	jp parrilla_de_salida		;4dcc   ; la parrilla de salida
v_tiempos_rivales:
	jp tiempos_rivales		;4dcf   ; sortea los tiempos de los rivales
v_cruza_meta:
	jp cruza_meta		;4dd2   ; apunta un paso por meta y rehace el orden
v_resultado_carrera:
	jp resultado_carrera		;4dd5   ; la clasificacion de la carrera
v_mueve_camara:
	jp mueve_camara		;4dd8   ; la camara sigue a la moto

; ----------------------------------------------------------------------
; DATOS direcciones: De aqui saca el compilado donde esta cada tabla: 21
;   palabras, de las que usa trece
;   0x4ddb..0x4e05  (42 bytes)
DATA_direcciones:
	defw 0d009h,04000h,0e5a9h,08877h	; 4ddb  -> DATA_fichas_0_3 0x4000 0xe5a9 DATA_tabla_motos
	defw 0c341h,0899ch,00000h,00000h	; 4de3  -> DATA_formato_numeros DATA_dibujos_moto 0x0000 0x0000
	defw 08e9eh,090dch,090e8h,04e56h	; 4deb  -> DATA_indice_circuitos DATA_pintas DATA_mandos_sueltos DATA_filas_de_pantalla
	defw 090f2h,0c365h,08e93h,093f0h	; 4df3  -> DATA_nombres_teclas DATA_letra_de_cada_tecla DATA_teclas DATA_texto_93f0
	defw 0d089h,04e17h,08950h,08f9bh	; 4dfb  -> DATA_suelos DATA_tiempos DATA_orden DATA_tono_motor
	defw 0904eh	; 4e03  -> DATA_indice_efectos

; ----------------------------------------------------------------------
; DATOS en_campeonato: 0 al arrancar; a 1 cuando hay un campeonato empezado
;   0x4e05..0x4e07  (2 bytes)
DATA_en_campeonato:
	defb 000h,000h	; 4e05

; ----------------------------------------------------------------------
; DATOS clave: Los diez bytes de la clave y sus letras. Tambien sirve para
;   ordenar los puntos (doce bytes)
;   0x4e07..0x4e17  (16 bytes)
DATA_clave:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4e07  ................

; ----------------------------------------------------------------------
; DATOS tiempos: El tiempo de entrenamientos de cada corredor, en segundos
;   0x4e17..0x4e23  (12 bytes)
DATA_tiempos:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4e17  ............

; ----------------------------------------------------------------------
; DATOS tiempos_en_orden: Los mismos, de menor a mayor
;   0x4e23..0x4e2f  (12 bytes)
DATA_tiempos_en_orden:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4e23  ............

; ----------------------------------------------------------------------
; DATOS parrilla: El corredor que sale en cada puesto. Los ocho primeros
;   corren
;   0x4e2f..0x4e3b  (12 bytes)
DATA_parrilla:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4e2f  ............

; ----------------------------------------------------------------------
; DATOS vueltas_y_paso: Vuelta y orden de paso de cada moto, para saber quien
;   va delante
;   0x4e3b..0x4e55  (26 bytes)
DATA_vueltas_y_paso:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4e3b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4e4b  ..........

; ======================================================================
; CODIGO 0x4e55..0x4e56  (1 bytes)
; ======================================================================


nada:		; Donde acaban los saltos que no hacen nada
	ret			;4e55   ; vuelve sin hacer nada

; ----------------------------------------------------------------------
; DATOS filas_de_pantalla: La direccion de cada linea en una pantalla del
;   Spectrum, 192 palabras. Solo se leen las 0x4E76-0x4E9D, para borrar la
;   pantalla a oleadas
;   0x4e56..0x4fd6  (384 bytes)
DATA_filas_de_pantalla:
	defw 04000h,04100h,04200h,04300h,04400h,04500h,04600h,04700h	; 4e56
	defw 04020h,04120h,04220h,04320h,04420h,04520h,04620h,04720h	; 4e66
	defw 04040h,04140h,04240h,04340h,04440h,04540h,04640h,04740h	; 4e76
	defw 04060h,04160h,04260h,04360h,04460h,04560h,04660h,04760h	; 4e86
	defw 04080h,04180h,04280h,04380h,04480h,04580h,04680h,04780h	; 4e96
	defw 040a0h,041a0h,042a0h,043a0h,044a0h,045a0h,046a0h,047a0h	; 4ea6
	defw 040c0h,041c0h,042c0h,043c0h,044c0h,045c0h,046c0h,047c0h	; 4eb6
	defw 040e0h,041e0h,042e0h,043e0h,044e0h,045e0h,046e0h,047e0h	; 4ec6
	defw 04800h,04900h,04a00h,04b00h,04c00h,04d00h,04e00h,04f00h	; 4ed6
	defw 04820h,04920h,04a20h,04b20h,04c20h,04d20h,04e20h,04f20h	; 4ee6
	defw 04840h,04940h,04a40h,04b40h,04c40h,04d40h,04e40h,04f40h	; 4ef6
	defw 04860h,04960h,04a60h,04b60h,04c60h,04d60h,04e60h,04f60h	; 4f06
	defw 04880h,04980h,04a80h,04b80h,04c80h,04d80h,04e80h,04f80h	; 4f16
	defw 048a0h,049a0h,04aa0h,04ba0h,04ca0h,04da0h,04ea0h,04fa0h	; 4f26
	defw 048c0h,049c0h,04ac0h,04bc0h,04cc0h,04dc0h,04ec0h,04fc0h	; 4f36
	defw 048e0h,049e0h,04ae0h,04be0h,04ce0h,04de0h,04ee0h,04fe0h	; 4f46
	defw 05000h,05100h,05200h,05300h,05400h,05500h,05600h,05700h	; 4f56
	defw 05020h,05120h,05220h,05320h,05420h,05520h,05620h,05720h	; 4f66
	defw 05040h,05140h,05240h,05340h,05440h,05540h,05640h,05740h	; 4f76
	defw 05060h,05160h,05260h,05360h,05460h,05560h,05660h,05760h	; 4f86
	defw 05080h,05180h,05280h,05380h,05480h,05580h,05680h,05780h	; 4f96
	defw 050a0h,051a0h,052a0h,053a0h,054a0h,055a0h,056a0h,057a0h	; 4fa6
	defw 050c0h,051c0h,052c0h,053c0h,054c0h,055c0h,056c0h,057c0h	; 4fb6
	defw 050e0h,051e0h,052e0h,053e0h,054e0h,055e0h,056e0h,057e0h	; 4fc6

; ======================================================================
; CODIGO 0x4fd6..0x53da  (1028 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; LA PISTA
; Se compone en 0x4001, 21 bytes por 160 lineas, y de ahi se vuelcan 144 x 144 puntos. El mapa son fichas de
; 16 x 16 puntos; X va de dos en dos puntos (ocho pasos por ficha) e Y de uno en uno.
; ----------------------------------------------------------------------
prepara_pista:		; p1 mapa, p2 fichas, p3 ancho y p4 alto del mapa, p_x y p_y la salida. Lo escribe todo dentro de las rutinas que lo usan
	ld hl,(0cfa1h)		;4fd6   ; el mapa
	ld (0506ah),hl		;4fd9   ; al ld de 0x5069
	ld hl,(0cfa3h)		;4fdc   ; los dibujos de las fichas
	ld (050a3h),hl		;4fdf   ; al ld de 0x50A2
	ld a,(0cfa5h)		;4fe2   ; el ancho del mapa
	ld (05041h),a		;4fe5   ; para multiplicar la fila
	ld (050d6h),a		;4fe8   ; y para saltar de fila
	ld l,a			;4feb
	ld h,000h		;4fec   ; una palabra
	add hl,hl			;4fee   ; x 8, los pasos de una ficha
	add hl,hl			;4fef
	add hl,hl			;4ff0   ; por ocho
	ld de,0ffb8h		;4ff1   ; 72 pasos es lo que se ve
	add hl,de			;4ff4   ; menos lo que se ve
	ld (083ech),hl		;4ff5   ; lo mas a la derecha que va la camara
	ld a,(0cfa7h)		;4ff8   ; el alto del mapa
	ld l,a			;4ffb
	ld h,000h		;4ffc   ; una palabra
	add hl,hl			;4ffe   ; x 16 lineas
	add hl,hl			;4fff
	add hl,hl			;5000
	add hl,hl			;5001   ; por dieciseis
	ld de,0ff70h		;5002   ; menos las 144 que se ven
	add hl,de			;5005   ; menos lo que se ve
	ld (083f8h),hl		;5006   ; lo mas abajo que va la camara
	ld hl,(0cfc3h)		;5009   ; donde se sale
	ld de,0fff8h		;500c   ; 8 pasos a la izquierda
	add hl,de			;500f
	ld (08627h),hl		;5010   ; ahi empieza el puente de la salida
	ld hl,(0cfc5h)		;5013   ; y en vertical
	ld de,0ffb8h		;5016   ; 72 lineas mas arriba
	add hl,de			;5019
	ld (0862eh),hl		;501a   ; tambien para el puente
	ret			;501d
compone_pista:		; p1 = Y y p2 = X de la esquina que se ve. Monta diez por diez fichas y corre el bufer lo que falte
	ld hl,(0cfa1h)		;501e   ; la Y de la camara
	ld (053feh),hl		;5021   ; la guarda para pintar encima
	ld (085e9h),hl		;5024   ; y para el sprite del jugador
	ld a,l			;5027   ; lo que pasa de una ficha entera
	and 00fh		;5028   ; los cuatro bits bajos
	ld (05128h),a		;502a   ; lineas que habra que saltarse
	srl h		;502d   ; la fila del mapa: Y / 16
	rr l		;502f
	srl h		;5031
	rr l		;5033
	srl h		;5035
	rr l		;5037
	srl h		;5039
	rr l		;503b
	ex de,hl			;503d   ; DE = la fila
	ld b,008h		;503e   ; ocho vueltas de multiplicar
	ld a,000h		;5040   ; el ancho lo escribe 0x4FE5
	ld hl,00000h		;5042   ; empieza en cero
L_5045:
	add hl,hl			;5045   ; HL = fila x ancho
	rla			;5046   ; el bit que sale del ancho
	jr nc,L_504A		;5047
	add hl,de			;5049   ; toca sumar la fila
L_504A:
	djnz L_5045		;504a
	ex de,hl			;504c   ; a DE
	ld hl,(0cfa3h)		;504d   ; la X de la camara
	ld (085e2h),hl		;5050   ; para el sprite
	srl h		;5053   ; X / 4 = bytes desde la izquierda
	rr l		;5055
	srl h		;5057
	rr l		;5059
	ld (05400h),hl		;505b   ; para pintar encima
	ld a,l			;505e   ; una ficha son dos bytes
	and 001h		;505f   ; el bit bajo de los bytes
	ld (L_5136+1),a		;5061   ; si sobra uno, se salta luego
	srl h		;5064   ; X / 8 = la columna del mapa
	rr l		;5066
	add hl,de			;5068   ; fila x ancho + columna
	ld de,00000h		;5069   ; mas donde esta el mapa
	add hl,de			;506c   ; la primera ficha que se ve
	ld iy,05544h		;506d   ; aqui se apuntan las cien fichas
	ex de,hl			;5071   ; DE recorre el mapa
	defb 0ddh,026h,00ah	;ld ixh,00ah		;5072   ; diez filas
L_5075:
	push de			;5075   ; el principio de la fila
	push iy		;5076   ; y su sitio en la lista
	defb 0ddh,02eh,00ah	;ld ixl,00ah		;5078   ; diez fichas
L_507B:
	ld a,(de)			;507b   ; la ficha del mapa
	cp 01ah		;507c   ; de 0x1A a 0x21 son la misma,
	jr c,L_5090		;507e
	cp 022h		;5080   ; con distinto suelo:
	jr nc,L_5086		;5082
	ld a,01ah		;5084   ; se pinta siempre la 0x1A
L_5086:
	cp 09ah		;5086   ; y sus reflejadas, igual
	jr c,L_5090		;5088
	cp 0a2h		;508a   ; hasta 0xA1
	jr nc,L_5090		;508c
	ld a,01ah		;508e   ; la misma ficha
L_5090:
	ld b,a			;5090   ; numero sin el bit 7
	res 7,b		;5091   ; fuera el bit de reflejar
	ld c,000h		;5093   ; x 32: lo que ocupa una ficha
	inc de			;5095   ; la ficha siguiente
	srl b		;5096
	rr c		;5098
	srl b		;509a
	rr c		;509c
	srl b		;509e
	rr c		;50a0   ; tres pasos a la derecha: x 32 en BC
	ld hl,00000h		;50a2   ; 0xD009, escrito por 0x4FDF
	add hl,bc			;50a5   ; su dibujo
	bit 7,a		;50a6   ; con el bit 7...
	jr z,L_50BA		;50a8
	cp 0adh		;50aa   ; hasta 0xAC son fichas propias,
	jr nc,L_50B6		;50ac
	ld bc,01000h		;50ae   ; 128 mas adelante
	add hl,bc			;50b1   ; 4.096 bytes mas
	res 7,a		;50b2   ; y no se reflejan
	jr L_50BA		;50b4
L_50B6:
	ld bc,0001eh		;50b6   ; desde 0xAD, la misma ficha de abajo arriba:
	add hl,bc			;50b9   ; empieza por la ultima linea
L_50BA:
	ld (iy+000h),l		;50ba   ; apunta el dibujo
	ld (iy+001h),h		;50bd   ; en la lista
	ld (iy+002h),a		;50c0   ; y si va del reves (bit 7)
	ld bc,0001eh		;50c3   ; las fichas se apuntan por columnas
	add iy,bc		;50c6   ; a la columna siguiente de la lista
	defb 0ddh,02dh	;dec ixl		;50c8   ; fichas de la fila
	jr nz,L_507B		;50ca
	pop iy		;50cc   ; la fila siguiente
	inc iy		;50ce
	inc iy		;50d0
	inc iy		;50d2   ; tres bytes: la fila siguiente
	pop hl			;50d4   ; el principio de la fila del mapa
	ld bc,00000h		;50d5   ; mas el ancho, escrito por 0x4FE8
	add hl,bc			;50d8
	ex de,hl			;50d9
	defb 0ddh,025h	;dec ixh		;50da   ; filas
	jr nz,L_5075		;50dc
	ld de,04001h		;50de   ; el bufer
	ld iy,05544h		;50e1   ; la lista de fichas
	defb 0ddh,026h,00ah	;ld ixh,00ah		;50e5   ; diez columnas
L_50E8:
	defb 0ddh,02eh,00ah	;ld ixl,00ah		;50e8   ; diez fichas hacia abajo
L_50EB:
	ld l,(iy+000h)		;50eb   ; el dibujo
	inc iy		;50ee
	ld h,(iy+000h)		;50f0   ; y su byte alto
	inc iy		;50f3
	bit 7,(iy+000h)		;50f5   ; del reves?
	inc iy		;50f9
	ld a,004h		;50fb   ; derecho: salta la resta de abajo
	jr z,L_5100		;50fd
	xor a			;50ff   ; cero: que reste
L_5100:
	ld (0510ah),a		;5100   ; el desplazamiento del jr de 0x5109
	ld a,010h		;5103   ; dieciseis lineas
L_5105:
	ldi		;5105   ; dos bytes
	ldi		;5107   ; los dos bytes de la linea
	jr L_510F		;5109   ; con 0 resta; con 4 sigue por 0x510F
L_510B:
	ld bc,0fffch		;510b   ; dos lineas atras: la ficha, de abajo arriba
	add hl,bc			;510e
L_510F:
	ex de,hl			;510f   ; la linea de abajo del bufer
	ld bc,00013h		;5110   ; 21 bytes menos los dos escritos
	add hl,bc			;5113   ; la linea de abajo
	ex de,hl			;5114
	dec a			;5115
	jr nz,L_5105		;5116   ; las 16 lineas
	defb 0ddh,02dh	;dec ixl		;5118   ; fichas de la columna
	jr nz,L_50EB		;511a   ; la ficha de debajo
	ex de,hl			;511c
	ld bc,00d1eh		;511d   ; vuelve arriba, dos bytes a la derecha
	sbc hl,bc		;5120   ; 340 lineas de vuelta, 0x0D1E bytes
	ex de,hl			;5122
	defb 0ddh,025h	;dec ixh		;5123   ; columnas
	jr nz,L_50E8		;5125   ; las diez columnas
	ld a,000h		;5127   ; las lineas que sobran por arriba
	ld hl,00000h		;5129   ; sin saltar nada
	and a			;512c
	jr z,L_5136		;512d
	ld de,00015h		;512f   ; 21 bytes cada una
L_5132:
	add hl,de			;5132   ; se las salta
	dec a			;5133
	jr nz,L_5132		;5134
L_5136:
	ld de,00000h		;5136   ; y el byte que sobra por la izquierda
	add hl,de			;5139   ; el byte de mas
	ld de,04001h		;513a   ; desde el principio del bufer
	add hl,de			;513d   ; dentro del bufer
	ld (05402h),hl		;513e   ; lo primero que se ve
	ld a,(0cfa3h)		;5141   ; lo que falta para la X exacta
	and 003h		;5144   ; cuatro pasos por byte
	ld (051aah),a		;5146   ; para correr luego los dibujos
	ret z			;5149   ; nada que correr
	cp 002h		;514a   ; dos pasos o tres?
	jr c,L_5161		;514c
	ex af,af'			;514e
	ld hl,04d35h		;514f   ; desde el final del bufer
	ld c,0a0h		;5152   ; 160 lineas
L_5154:
	xor a			;5154   ; entra un cero
	ld b,015h		;5155   ; 21 bytes
L_5157:
	rld		;5157   ; cuatro puntos a la izquierda
	dec hl			;5159
	djnz L_5157		;515a
	dec c			;515c   ; lineas
	jr nz,L_5154		;515d
	ex af,af'			;515f   ; si eran justo dos pasos, ya esta
	ret z			;5160
L_5161:
	ld e,002h		;5161   ; uno: dos veces un punto
L_5163:
	ld hl,04d35h		;5163   ; otra vez desde el final
	ld c,0a0h		;5166   ; 160 lineas
L_5168:
	ld b,015h		;5168   ; 21 bytes
	and a			;516a
L_516B:
	rl (hl)		;516b   ; un punto a la izquierda
	dec hl			;516d
	djnz L_516B		;516e
	dec c			;5170   ; lineas
	jr nz,L_5168		;5171
	dec e			;5173   ; pasadas
	jr nz,L_5163		;5174
	ret			;5176   ; vuelve con la pista en el bufer
pinta_dibujo:		; p1 = Y, p2 = X, p3 = el dibujo (lineas, bytes y datos), p4 bit 7: de abajo arriba. Lo recorta por los cuatro lados
	ld hl,(0cfa5h)		;5177   ; el dibujo
	ld c,(hl)			;517a   ; sus lineas
	inc hl			;517b
	ld b,(hl)			;517c   ; y bytes por linea: la mitad dibujo y la mitad mascara
	inc hl			;517d
	ld (052c6h),hl		;517e   ; donde empiezan los puntos
	ld a,c			;5181   ; la ultima linea
	dec a			;5182
	ld (052dfh),a		;5183   ; por si va del reves
	ld a,b			;5186
	ld (L_5314+1),a		;5187   ; para el ldir que copia la linea
	ld (052c9h),a		;518a   ; cambia la instruccion de 0x52C8
	add a,a			;518d   ; dos lineas atras
	neg		;518e   ; en negativo
	ld (L_531C+1),a		;5190   ; al ld de 0x531C
	ld (L_5337+1),a		;5193   ; y al de 0x5337
	srl b		;5196   ; lo que ocupa el dibujo sin la mascara
	ld a,b			;5198
	ld (L_5324+1),a		;5199   ; para copiarlo en dos mitades
	ld (0532eh),a		;519c   ; a cada lado del relleno
	ld hl,(0cfa3h)		;519f   ; la X
	ld a,l			;51a2
	and 0feh		;51a3   ; siempre par
	ld l,a			;51a5
	ld (0cfa3h),hl		;51a6   ; p2
	ld de,00000h		;51a9   ; la mitad del dibujo, si se corre
	and a			;51ac
	sbc hl,de		;51ad
	ld (05258h),hl		;51af   ; cambia la instruccion de 0x5257
	ld a,l			;51b2
	and 003h		;51b3   ; lo que hay que correrlo
	ld (0533dh),a		;51b5   ; 0, 1, 2 o 3 pasos
	ld hl,L_5314		;51b8   ; sin correr, copia seguida
	jr z,L_51CD		;51bb
	inc b			;51bd   ; corrido, ocupa un byte mas
	ld hl,L_5324		;51be   ; y se copia en dos mitades
	cp 002h		;51c1   ; el relleno: dos bits por paso
	ld a,003h		;51c3   ; un paso: dos bits
	jr c,L_51CD		;51c5
	ld a,00fh		;51c7   ; dos: cuatro
	jr z,L_51CD		;51c9
	ld a,03fh		;51cb   ; tres: seis
L_51CD:
	ld (05312h),hl		;51cd   ; por donde entra la copia
	ld (0532ah),a		;51d0   ; los bits que rellenan
	ld a,b			;51d3
	ld (0536dh),a		;51d4   ; la mascara va detras del dibujo
	add a,a			;51d7   ; las dos mitades
	ld (05348h),a		;51d8   ; cuantos bytes hay que correr
	ld (05357h),a		;51db   ; cambia la instruccion de 0x5356
	ld a,(0cfa7h)		;51de   ; del reves?
	bit 7,a		;51e1   ; el bit de reflejar
	ld hl,L_5320		;51e3   ; del derecho: suma nada
	ld de,L_533B		;51e6   ; derecho
	ld a,05ah		;51e9   ; adc hl,de
	jr z,L_51F5		;51eb
	ld hl,L_531C		;51ed   ; del reves: dos lineas atras
	ld de,L_5337		;51f0   ; del reves
	ld a,052h		;51f3   ; sbc hl,de
L_51F5:
	ld (0531ah),hl		;51f5   ; el salto de la copia seguida
	ld (05335h),de		;51f8   ; el de la copia corrida
	ld (052d0h),a		;51fc   ; sumar o restar al recortar
	ld ix,053dah		;51ff   ; los bordes de la ventana: 0, 143, 0 y 17
	ld hl,(0cfa1h)		;5203   ; la Y
	ld de,(053feh)		;5206   ; menos la de la camara
	and a			;520a
	sbc hl,de		;520b   ; DE = la camara
	jp p,L_521A		;520d   ; cae por debajo del borde de arriba
	inc h			;5210   ; sale por arriba: cuanto
	ret nz			;5211   ; demasiado lejos
	ld a,l			;5212   ; las lineas que se salen
	and a			;5213
	ret z			;5214
	dec a			;5215
	add a,c			;5216   ; se ve algo?
	ret nc			;5217   ; no
	jr L_522D		;5218   ; recorta por arriba
L_521A:
	ld a,h			;521a   ; mas de 255 lineas mas abajo: no se ve
	and a			;521b
	ret nz			;521c
	ld a,l			;521d
	cp (ix+000h)		;521e   ; contra el borde de arriba
	jr c,L_522B		;5221
	cp (ix+001h)		;5223   ; contra el de abajo
	jr z,L_523B		;5226
	jr c,L_523B		;5228
	ret			;522a   ; debajo de la ventana
L_522B:
	dec a			;522b
	add a,c			;522c
L_522D:
	sub (ix+000h)		;522d   ; lineas que se pierden
	ret c			;5230   ; no se pierde ninguna
	inc a			;5231
	ld h,a			;5232   ; las que se salta
	ld a,c			;5233   ; las que quedan
	sub h			;5234
	ld c,h			;5235
	ld h,a			;5236
	ld a,(053dah)		;5237   ; empieza en el borde
	ld l,a			;523a
L_523B:
	add a,c			;523b   ; la ultima linea
	dec a			;523c
	jr nc,L_5244		;523d
	sub (ix+001h)		;523f   ; se pasa del borde de abajo?
	jr L_524B		;5242
L_5244:
	sub (ix+001h)		;5244
	jr z,L_524F		;5247   ; llega justo
	jr c,L_524F		;5249
L_524B:
	sub c			;524b   ; quita las que sobran
	neg		;524c   ; en positivo
	ld c,a			;524e   ; lineas que quedan
L_524F:
	ld a,l			;524f   ; la linea donde empieza
	ld (L_52A6+1),a		;5250   ; cambia la instruccion de 0x52A6
	ld a,h			;5253   ; y el byte
	ld (052a9h),a		;5254   ; cambia la instruccion de 0x52A8
	ld hl,00000h		;5257   ; la X en bytes
	ld de,(05400h)		;525a   ; la de la camara
	sra h		;525e   ; X / 4
	rr l		;5260
	sra h		;5262
	rr l		;5264   ; ya en bytes
	and a			;5266
	sbc hl,de		;5267   ; lo que se separan
	jp p,L_5276		;5269   ; lo mismo, por la izquierda
	inc h			;526c   ; demasiado a la izquierda
	ret nz			;526d
	ld a,l			;526e
	and a			;526f   ; pegado al borde: no se ve
	ret z			;5270
	dec a			;5271
	add a,b			;5272   ; se ve algo?
	ret nc			;5273
	jr L_528B		;5274
L_5276:
	ld a,h			;5276   ; demasiado a la derecha
	and a			;5277
	ret nz			;5278
	ld d,h			;5279
	ld a,l			;527a
	ld h,a			;527b
	cp (ix+002h)		;527c   ; contra el borde izquierdo
	jr c,L_5289		;527f
	cp (ix+003h)		;5281   ; contra el derecho
	jr z,L_5299		;5284
	jr c,L_5299		;5286
	ret			;5288
L_5289:
	dec a			;5289
	add a,b			;528a
L_528B:
	sub (ix+002h)		;528b   ; columnas que se pierden
	ret c			;528e
	inc a			;528f   ; las que se salta
	ld d,a			;5290
	ld a,b			;5291   ; las que quedan
	sub d			;5292
	ld b,d			;5293   ; bytes que se salta
	ld d,a			;5294
	ld a,(053dch)		;5295   ; empieza en el borde
	ld h,a			;5298
L_5299:
	add a,b			;5299   ; y por la derecha
	dec a			;529a
	sub (ix+003h)		;529b
	jr z,L_52A6		;529e
	jr c,L_52A6		;52a0
	sub b			;52a2   ; quita las que sobran
	neg		;52a3
	ld b,a			;52a5   ; los bytes que quedan
L_52A6:
	ld l,000h		;52a6   ; lineas que se salta, escritas por 0x522D
	ld e,000h		;52a8   ; bytes que se salta
	ld a,h			;52aa   ; la columna
	ld (05304h),a		;52ab   ; al ld bc de 0x5303
	ld a,b			;52ae   ; lo que se pinta de cada linea
	ld (05369h),a		;52af   ; cambia la instruccion de 0x5368
	ld a,c			;52b2   ; cuantas lineas
	ld (0530ch),a		;52b3   ; cambia la instruccion de 0x530B
	ld a,l			;52b6   ; y desde cual
	ld (052eeh),a		;52b7   ; cambia la instruccion de 0x52ED
	ld c,e			;52ba
	ld hl,053deh		;52bb   ; la linea ya corrida
	ld e,d			;52be
	ld d,000h		;52bf
	add hl,de			;52c1   ; desde el primero que se ve
	ld (05366h),hl		;52c2   ; se empieza por lo que se ve
	ld hl,00000h		;52c5   ; los puntos del dibujo
	ld e,000h		;52c8
	ld a,c			;52ca   ; lineas que se salta
	and a			;52cb
	jr z,L_52D4		;52cc
L_52CE:
	and a			;52ce   ; una linea del dibujo; con el del reves es una resta
	adc hl,de		;52cf   ; una linea mas (o menos)
	dec a			;52d1
	jr nz,L_52CE		;52d2
L_52D4:
	ld a,(0cfa7h)		;52d4   ; del reves?
	bit 7,a		;52d7
	jr z,L_52EC		;52d9
	push hl			;52db   ; entonces hay que empezar por el final:
	ld b,008h		;52dc   ; ocho bits
	ld a,000h		;52de   ; lineas - 1
	ld hl,00000h		;52e0   ; desde cero
L_52E3:
	add hl,hl			;52e3   ; por los bytes de una linea
	rla			;52e4
	jr nc,L_52E8		;52e5
	add hl,de			;52e7
L_52E8:
	djnz L_52E3		;52e8
	pop de			;52ea
	add hl,de			;52eb   ; la ultima linea
L_52EC:
	push hl			;52ec   ; linea por 21 bytes
	ld de,00000h		;52ed
	ld b,008h		;52f0   ; ocho bits
	ld a,015h		;52f2   ; los 21 bytes
	ld hl,00000h		;52f4   ; desde cero
L_52F7:
	add hl,hl			;52f7   ; una multiplicacion por sumas
	rla			;52f8
	jr nc,L_52FC		;52f9
	add hl,de			;52fb
L_52FC:
	djnz L_52F7		;52fc
	ld bc,(05402h)		;52fe   ; el principio de lo que se ve
	add hl,bc			;5302   ; desde el principio de la ventana
	ld bc,00000h		;5303   ; mas la columna
	add hl,bc			;5306   ; y la columna
	push hl			;5307   ; IX = donde se pinta
	pop ix		;5308
	pop hl			;530a   ; HL = de donde se lee
	ld b,000h		;530b
L_530D:
	push bc			;530d   ; las lineas que quedan
	ld de,053deh		;530e   ; aqui se prepara la linea
	jp L_5314		;5311   ; 0x5314 seguida o 0x5324 corrida
L_5314:
	ld bc,00000h		;5314   ; los bytes de la linea, dibujo y mascara
	ldir		;5317
	jp L_5320		;5319   ; 0x5320 del derecho, 0x531C del reves
L_531C:
	ld bc,0ffffh		;531c   ; dos lineas atras
	add hl,bc			;531f
L_5320:
	ex de,hl			;5320   ; HL = la linea preparada
	jp L_5361		;5321   ; a mezclarla
L_5324:
	ld bc,00000h		;5324   ; la mitad del dibujo
	ldir		;5327
	ld a,000h		;5329   ; ceros que entran por la derecha
	ld (de),a			;532b   ; el byte de relleno del dibujo
	inc de			;532c
	ld c,000h		;532d   ; y la mitad de la mascara
	ldir		;532f
	ld a,0ffh		;5331   ; unos que entran por la derecha
	ld (de),a			;5333   ; y el de la mascara
	jp L_533B		;5334   ; 0x533B del derecho, 0x5337 del reves
L_5337:
	ld bc,0ffffh		;5337   ; dos lineas atras
	add hl,bc			;533a   ; la linea de antes
L_533B:
	ex de,hl			;533b   ; guarda por donde va
	ld a,000h		;533c   ; los pasos que hay que correrla
	cp 002h		;533e   ; uno solo?
	jr c,L_5351		;5340
	ex af,af'			;5342   ; dos o mas: cuatro puntos de golpe
	ld hl,053deh		;5343   ; linea corrida
	xor a			;5346   ; entra un cero
	ld b,000h		;5347
L_5349:
	rrd		;5349   ; a la derecha
	inc hl			;534b
	djnz L_5349		;534c
	ex af,af'			;534e
	jr z,L_5361		;534f   ; si eran dos, ya esta
L_5351:
	ld b,002h		;5351   ; uno: dos puntos
L_5353:
	ld hl,053deh		;5353   ; linea corrida
	ld a,000h		;5356   ; cuantos bytes, escrito por 0x51DB
	and a			;5358
L_5359:
	rr (hl)		;5359   ; a la derecha
	inc hl			;535b
	dec a			;535c
	jr nz,L_5359		;535d
	djnz L_5353		;535f   ; y otra vez
L_5361:
	push ix		;5361   ; donde se pinta
	pop hl			;5363
	ld iy,053deh		;5364   ; la linea, desde lo que se ve
	ld b,000h		;5368   ; los bytes de la linea
L_536A:
	ld a,(hl)			;536a   ; lo que hay en la pista
	and (iy+000h)		;536b   ; la mascara abre el hueco
	or (iy+000h)		;536e   ; y se pone el dibujo. 0x8718 lo quita (dos nop) para dejar solo el hueco
	ld (hl),a			;5371   ; a la pista
	inc iy		;5372
	inc hl			;5374
	djnz L_536A		;5375
	ex de,hl			;5377
	ld c,015h		;5378   ; la linea de abajo
	add ix,bc		;537a   ; la linea de abajo, 21 bytes mas alla
	pop bc			;537c
	dec b			;537d   ; quedan lineas
	jp nz,L_530D		;537e
	ret			;5381   ; vuelve
vuelca_pista:		; 144 x 144 puntos del bufer al VDP: 18 filas de 18 caracteres, a partir de la fila 4 y la columna 3
	ld hl,(05402h)		;5382   ; lo primero que se ve
	ld (053cch),hl		;5385   ; cambia la instruccion de 0x53CB
	ld de,00015h		;5388   ; 21 bytes por linea
	ld b,012h		;538b   ; dieciocho filas
	ld c,004h		;538d   ; desde la cuarta
L_538F:
	push bc			;538f
	di			;5390
	ld a,003h		;5391   ; columna 3 x 8 bytes
	rlca			;5393
	rlca			;5394
	rlca			;5395   ; por ocho
	out (099h),a		;5396
	ld a,c			;5398   ; un tercio cada ocho filas: la direccion es fila x 256
	or 040h		;5399   ; bit 6: para escribir
	out (099h),a		;539b   ; la direccion
	ei			;539d
	ld bc,(053cch)		;539e   ; cambia la instruccion de 0x53CB
	ld a,012h		;53a2   ; dieciocho caracteres
L_53A4:
	ex af,af'			;53a4
	ld h,b			;53a5
	ld l,c			;53a6
	ld a,(hl)			;53a7   ; ocho lineas de cada uno
	out (098h),a		;53a8   ; al VDP
	add hl,de			;53aa
	ld a,(hl)			;53ab   ; la segunda linea
	out (098h),a		;53ac
	add hl,de			;53ae
	ld a,(hl)			;53af   ; la tercera
	out (098h),a		;53b0
	add hl,de			;53b2
	ld a,(hl)			;53b3   ; la cuarta
	out (098h),a		;53b4
	add hl,de			;53b6
	ld a,(hl)			;53b7   ; la quinta
	out (098h),a		;53b8
	add hl,de			;53ba
	ld a,(hl)			;53bb   ; la sexta
	out (098h),a		;53bc
	add hl,de			;53be
	ld a,(hl)			;53bf   ; la septima
	out (098h),a		;53c0
	add hl,de			;53c2
	ld a,(hl)			;53c3   ; y la octava
	out (098h),a		;53c4
	inc bc			;53c6   ; el caracter de la derecha
	ex af,af'			;53c7
	dec a			;53c8   ; caracteres
	jr nz,L_53A4		;53c9
	ld hl,00000h		;53cb   ; por donde va, escrito por 0x5385
	ld bc,000a8h		;53ce   ; ocho lineas mas abajo
	add hl,bc			;53d1   ; las ocho lineas
	ld (053cch),hl		;53d2   ; cambia la instruccion de 0x53CB
	pop bc			;53d5
	inc c			;53d6   ; la fila siguiente
	djnz L_538F		;53d7
	ret			;53d9

; ----------------------------------------------------------------------
; DATOS ventana: Lo que se ve: lineas 0 a 143 y bytes 0 a 17
;   0x53da..0x53de  (4 bytes)
DATA_ventana:
	defb 000h,08fh,000h,011h	; 53da

; ----------------------------------------------------------------------
; DATOS linea_corrida: Aqui prepara 0x5177 cada linea. En la cinta hay un
;   trozo del fuente
;   0x53de..0x53fe  (32 bytes)
DATA_linea_corrida:
	defb 011h,065h,020h,041h,020h,065h,06eh,061h,062h,06ch,065h,02dh,064h,069h,073h,061h	; 53de  .e A enable-disa
	defb 062h,06ch,065h,00dh,00ah,009h,044h,042h,009h,030h,009h,03bh,020h,064h,075h,072h	; 53ee  ble...DB.0.; dur

; ----------------------------------------------------------------------
; DATOS camara_y_copia
;   0x53fe..0x5400  (2 bytes)
DATA_camara_y_copia:
	defw 06361h	; 53fe

; ----------------------------------------------------------------------
; DATOS camara_x_copia: En bytes
;   0x5400..0x5402  (2 bytes)
DATA_camara_x_copia:
	defw 06f69h	; 5400

; ----------------------------------------------------------------------
; DATOS principio_ventana
;   0x5402..0x5404  (2 bytes)
DATA_principio_ventana:
	defw 00d6eh	; 5402

; ----------------------------------------------------------------------
; DATOS relleno_ff: No lo lee ni lo escribe ninguna instruccion del listado
;   0x5404..0x5544  (320 bytes)
DATA_relleno_ff:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5404  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5414  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5424  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5434  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5444  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5454  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5464  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5474  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5484  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5494  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 54a4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 54b4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 54c4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 54d4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 54e4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 54f4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5504  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5514  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5524  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5534  ................

; ----------------------------------------------------------------------
; DATOS lista_de_fichas: Diez columnas de diez fichas: direccion del dibujo y
;   si va del reves. En la cinta queda un trozo del fuente
;   0x5544..0x5670  (300 bytes)
DATA_lista_de_fichas:
	defb 0ffh,06ch,065h,02dh,064h,069h,073h,061h,062h,06ch,065h,00dh,00ah,009h,044h,042h	; 5544  .le-disable...DB
	defb 009h,030h,00dh,00ah,03bh,00dh,00ah,046h,049h,04eh,041h,04ch,03ah,009h,043h,041h	; 5554  .0..;..FINAL:.CA
	defb 04ch,04ch,009h,049h,04eh,049h,054h,00dh,00ah,046h,049h,04eh,041h,04ch,031h,03ah	; 5564  LL.INIT..FINAL1:
	defb 009h,043h,041h,04ch,04ch,009h,052h,055h,049h,044h,04fh,04eh,00dh,00ah,009h,044h	; 5574  .CALL.RUIDON...D
	defb 049h,00dh,00ah,046h,049h,04eh,041h,04ch,032h,03ah,009h,043h,041h,04ch,04ch,009h	; 5584  I..FINAL2:.CALL.
	defb 052h,045h,041h,044h,04bh,045h,059h,042h,00dh,00ah,009h,04ch,044h,009h,041h,02ch	; 5594  READKEYB...LD.A,
	defb 033h,039h,009h,03bh,020h,074h,065h,063h,06ch,061h,020h,022h,052h,022h,00dh,00ah	; 55a4  39.; tecla "R"..
	defb 009h,043h,041h,04ch,04ch,009h,04bh,045h,059h,034h,00dh,00ah,009h,04ah,052h,009h	; 55b4  .CALL.KEY4...JR.
	defb 05ah,02ch,024h,031h,00dh,00ah,009h,04ch,044h,009h,041h,02ch,033h,037h,009h,03bh	; 55c4  Z,$1...LD.A,37.;
	defb 020h,074h,065h,063h,06ch,061h,020h,022h,050h,022h,00dh,00ah,009h,043h,041h,04ch	; 55d4   tecla "P"...CAL
	defb 04ch,020h,04bh,045h,059h,034h,00dh,00ah,009h,04ah,050h,009h,05ah,02ch,050h,044h	; 55e4  L KEY4...JP.Z,PD
	defb 053h,05fh,052h,055h,054h,00dh,00ah,009h,04ch,044h,009h,041h,02ch,032h,038h,009h	; 55f4  S_RUT...LD.A,28.
	defb 03bh,020h,074h,065h,063h,06ch,061h,020h,022h,047h,022h,00dh,00ah,009h,043h,041h	; 5604  ; tecla "G"...CA
	defb 04ch,04ch,020h,04bh,045h,059h,034h,009h,00dh,00ah,009h,04ah,050h,009h,05ah,02ch	; 5614  LL KEY4....JP.Z,
	defb 044h,05fh,045h,04ah,045h,043h,00dh,00ah,009h,04ah,052h,009h,046h,049h,04eh,041h	; 5624  D_EJEC...JR.FINA
	defb 04ch,032h,00dh,00ah,024h,031h,009h,043h,041h,04ch,04ch,009h,052h,045h,043h,050h	; 5634  L2..$1.CALL.RECP
	defb 049h,04fh,00dh,00ah,044h,05fh,045h,04ah,045h,043h,03ah,009h,04ah,050h,009h,044h	; 5644  IO..D_EJEC:.JP.D
	defb 049h,052h,05fh,042h,041h,053h,049h,043h,009h,03bh,044h,05fh,045h,04ah,045h,043h	; 5654  IR_BASIC.;D_EJEC
	defb 00dh,00ah,00dh,00ah,050h,044h,053h,05fh,052h,055h,054h,009h	; 5664  ....PDS_RUT.

; ----------------------------------------------------------------------
; DATOS sprites_moto: Nueve dibujos de 16 x 16 del sprite que colorea la moto
;   del jugador. 0xC5D2 hace los que van de abajo arriba
;   0x5670..0x5790  (288 bytes)

; ----------------------------------------------------------------------
; LOS DECORADOS
; Menus y marcos se montan con 67 piezas de 8 puntos o mas, repetidas en fila o en columna. Cada pieza lleva sus
; puntos linea a linea y sus atributos del Spectrum, que 0xC4D9 pasa a colores del MSX.
; ----------------------------------------------------------------------
DATA_sprites_moto:
	defb 000h,000h,000h,000h,00dh,018h,02ah,0d7h,0d7h,02ah,018h,00dh,000h,000h,000h,000h,000h,000h,000h,000h,080h,060h,09ch,04bh,04bh,09ch,060h,080h,000h,000h,000h,000h	; 5670  ......*..*...........`.KK.`.....
	defb 000h,000h,000h,0deh,0e7h,04ch,04bh,057h,073h,038h,00eh,003h,000h,000h,000h,000h,000h,000h,000h,000h,080h,060h,010h,088h,018h,024h,04ah,0f7h,003h,000h,000h,000h	; 5690  .....LKWs8...........`...$J.....
	defb 060h,07eh,031h,027h,02ch,03bh,017h,013h,008h,006h,001h,000h,000h,000h,000h,000h,000h,000h,080h,040h,020h,020h,090h,030h,058h,088h,0d8h,074h,00eh,006h,000h,000h	; 56b0  `~1',;.............@  .0X..t....
	defb 018h,01dh,00ch,013h,016h,01dh,00bh,009h,004h,002h,001h,000h,000h,000h,000h,000h,000h,000h,080h,0c0h,020h,0a0h,0d0h,090h,028h,058h,088h,050h,068h,01ch,00ch,000h	; 56d0  .................... ...(X.Ph...
	defb 003h,003h,004h,00bh,01ch,013h,007h,013h,014h,00bh,008h,004h,007h,004h,003h,003h,000h,000h,080h,040h,0e0h,020h,080h,020h,0a0h,040h,040h,080h,080h,080h,000h,000h	; 56f0  ...................@. . .@@.....
	defb 000h,000h,001h,003h,004h,005h,00bh,009h,014h,01ah,011h,00ah,016h,038h,030h,000h,018h,0b8h,030h,0c8h,068h,0b8h,0d0h,090h,020h,040h,080h,000h,000h,000h,000h,000h	; 5710  .............80...0.h... @......
	defb 000h,000h,001h,002h,004h,004h,009h,00ch,01ah,011h,01bh,02eh,070h,060h,000h,000h,006h,07eh,08ch,0e4h,034h,0dch,0e8h,0c8h,010h,060h,080h,000h,000h,000h,000h,000h	; 5730  ............p`...~..4....`......
	defb 000h,000h,000h,000h,001h,006h,008h,011h,018h,024h,052h,0efh,0c0h,000h,000h,000h,000h,000h,000h,07bh,0e7h,032h,0d2h,0eah,0ceh,01ch,070h,0c0h,000h,000h,000h,000h	; 5750  .........$R........{.2....p.....
	defb 000h,000h,000h,000h,001h,006h,039h,0d2h,0d2h,039h,006h,001h,000h,000h,000h,000h,000h,000h,000h,000h,0b0h,018h,054h,0ebh,0ebh,054h,018h,0b0h,000h,000h,000h,000h	; 5770  ......9..9............T..T......

; ----------------------------------------------------------------------
; DATOS indice_decorados: Donde empieza cada uno de los doce
;   0x5790..0x57a8  (24 bytes)
DATA_indice_decorados:
	defw 0581bh,057d9h,057fah,059d4h,059e1h,05a0eh,05a3bh,05a90h,05ab1h,05aceh,057a8h,05ba2h	; 5790

; ----------------------------------------------------------------------
; DATOS decorados: Por pieza, cuatro bytes: numero, Y, X en medios caracteres
;   y repeticiones (con el bit 7, hacia abajo). Acaban en 0xFF
;   0x57a8..0x5bb2  (1034 bytes)
DATA_decorados:
	defb 03dh,0b8h,03eh,000h,03fh,078h,03eh,088h,03bh,070h,03eh,000h,040h,070h,020h,00fh	; 57a8  =.>.?x>.;p>.@p .
	defb 03ah,070h,01eh,000h,041h,078h,01eh,088h,03ch,0b8h,01eh,000h,03eh,0b8h,020h,00fh	; 57b8  :p..Ax..<...>. .
	defb 034h,078h,020h,088h,034h,078h,022h,088h,034h,078h,024h,088h,034h,078h,026h,088h	; 57c8  4x .4x".4x$.4x&.
	defb 0ffh,03ah,000h,000h,000h,040h,000h,002h,012h,03bh,000h,026h,000h,03fh,008h,026h	; 57d8  .:...@...;.&.?.&
	defb 095h,03dh,0b0h,026h,000h,041h,008h,000h,095h,03ch,0b0h,000h,000h,03eh,0b0h,002h	; 57e8  .=.&.A...<...>..
	defb 012h,0ffh,03ah,000h,000h,000h,041h,008h,000h,08fh,03ch,080h,000h,000h,03eh,080h	; 57f8  ..:...A...<...>.
	defb 002h,012h,03dh,080h,026h,000h,03fh,008h,026h,08fh,03bh,000h,026h,000h,040h,000h	; 5808  ..=.&.?.&.;.&.@.
	defb 002h,012h,0ffh,00dh,008h,000h,003h,005h,000h,006h,000h,006h,008h,006h,082h,004h	; 5818  ................
	defb 018h,000h,000h,007h,018h,006h,000h,008h,018h,008h,002h,00ah,010h,00ch,000h,009h	; 5828  ................
	defb 000h,008h,011h,00ch,000h,02ah,000h,008h,018h,026h,002h,00bh,010h,024h,000h,012h	; 5838  .....*...&...$..
	defb 010h,00eh,00bh,026h,0b0h,000h,000h,003h,020h,000h,092h,024h,020h,02ah,000h,00fh	; 5848  ...&.... ..$ *..
	defb 010h,02ch,000h,00dh,008h,02ch,00ah,013h,028h,02ah,000h,013h,048h,02ah,000h,013h	; 5858  .,...,..(*..H*..
	defb 070h,02ah,000h,013h,090h,02ah,000h,015h,028h,032h,004h,015h,048h,032h,004h,015h	; 5868  p*...*..(2..H2..
	defb 070h,032h,004h,015h,090h,032h,004h,016h,028h,03ah,000h,016h,048h,03ah,000h,016h	; 5878  p2...2..(:..H:..
	defb 070h,03ah,000h,016h,090h,03ah,000h,01ah,030h,03ah,000h,01ah,050h,03ah,000h,01ah	; 5888  p:...:..0:..P:..
	defb 078h,03ah,000h,01ah,098h,03ah,000h,019h,038h,03ah,000h,019h,058h,03ah,000h,019h	; 5898  x:...:..8:..X:..
	defb 080h,03ah,000h,019h,0a0h,03ah,000h,014h,038h,02ah,000h,014h,058h,02ah,000h,014h	; 58a8  .:...:..8*..X*..
	defb 080h,02ah,000h,014h,0a0h,02ah,000h,017h,038h,032h,004h,017h,058h,032h,004h,017h	; 58b8  .*...*..82..X2..
	defb 080h,032h,004h,017h,0a0h,032h,004h,024h,040h,02ah,000h,024h,060h,02ah,000h,024h	; 58c8  .2...2.$@*.$`*.$
	defb 088h,02ah,000h,024h,0a8h,02ah,000h,025h,0b0h,02ah,000h,028h,0b0h,006h,012h,024h	; 58d8  .*.$.*.%.*.(...$
	defb 068h,02ah,000h,023h,068h,02ch,000h,022h,060h,02ch,000h,022h,040h,02ch,000h,020h	; 58e8  h*.#h,."`,."@,. 
	defb 010h,032h,005h,01bh,018h,032h,005h,01bh,020h,032h,005h,01bh,068h,032h,005h,01bh	; 58f8  .2...2.. 2..h2..
	defb 0b0h,032h,005h,01bh,0b8h,032h,005h,01fh,040h,032h,005h,01fh,088h,032h,005h,01fh	; 5908  .2...2..@2...2..
	defb 0a8h,032h,005h,01ch,040h,03ah,000h,01ch,060h,03ah,000h,01ch,088h,03ah,000h,01ch	; 5918  .2..@:..`:...:..
	defb 0a8h,03ah,000h,01fh,060h,032h,004h,01eh,068h,03ch,000h,01eh,0b0h,03ch,082h,01eh	; 5928  .:..`2..h<...<..
	defb 018h,03ch,082h,021h,010h,03ch,000h,01dh,030h,03eh,000h,02bh,048h,03ch,000h,016h	; 5938  .<.!.<..0>.+H<..
	defb 048h,03ah,000h,02bh,028h,03ch,000h,02bh,070h,03ch,000h,02bh,090h,03ch,000h,016h	; 5948  H:.+(<.+p<.+.<..
	defb 028h,03ah,000h,016h,070h,03ah,000h,016h,090h,03ah,000h,01dh,050h,03eh,000h,01dh	; 5958  (:..p:...:..P>..
	defb 078h,03eh,000h,01dh,098h,03eh,000h,023h,040h,02ch,000h,023h,088h,02ch,000h,023h	; 5968  x>...>.#@,.#.,.#
	defb 0a8h,02ch,000h,022h,040h,02ch,000h,02ch,000h,00ch,000h,02ch,000h,020h,000h,010h	; 5978  .,."@,.,...,. ..
	defb 010h,010h,000h,011h,010h,01ah,000h,000h,030h,000h,000h,002h,090h,000h,000h,001h	; 5988  ........0.......
	defb 0a0h,002h,000h,001h,060h,002h,000h,02ah,0b0h,008h,000h,02ah,0b0h,014h,000h,029h	; 5998  ....`..*...*...)
	defb 0b0h,00ah,002h,029h,0b0h,016h,002h,027h,0b0h,00eh,000h,027h,0b0h,01ah,000h,02ah	; 59a8  ...)...'...'...*
	defb 0b0h,020h,000h,029h,0b0h,022h,002h,027h,0b0h,026h,000h,018h,038h,036h,002h,018h	; 59b8  . .).".'.&..86..
	defb 058h,034h,002h,018h,080h,034h,000h,018h,0a0h,034h,003h,0ffh,030h,050h,028h,00ch	; 59c8  X4...4...4..0P(.
	defb 030h,058h,028h,00ch,030h,060h,028h,00ch,0ffh,00eh,028h,03eh,000h,03bh,020h,03ch	; 59d8  0X(.0`(...(>.; <
	defb 000h,03fh,028h,03ch,082h,03dh,038h,03ch,000h,03eh,038h,022h,00dh,040h,020h,022h	; 59e8  .?(<.=8<.>8".@ "
	defb 00dh,03ah,020h,020h,000h,041h,028h,020h,082h,03ch,038h,020h,000h,034h,028h,022h	; 59f8  .:  .A( .<8 .4("
	defb 00dh,034h,030h,022h,00dh,0ffh,00dh,028h,03ch,002h,00eh,028h,03ah,000h,03bh,020h	; 5a08  .40"...(<..(:.; 
	defb 038h,000h,03fh,028h,038h,082h,03dh,038h,038h,000h,03eh,038h,026h,009h,040h,020h	; 5a18  8.?(8.=88.>8&.@ 
	defb 026h,009h,03ah,020h,024h,000h,041h,028h,024h,082h,03ch,038h,024h,000h,034h,028h	; 5a28  &.: $.A($.<8$.4(
	defb 026h,082h,0ffh,00dh,020h,000h,004h,03ah,018h,008h,000h,041h,020h,008h,082h,03ch	; 5a38  &... ..:...A ..<
	defb 030h,008h,000h,03eh,030h,00ah,00fh,040h,018h,00ah,00fh,03bh,018h,028h,000h,03fh	; 5a48  0..>0..@...;.(.?
	defb 020h,028h,082h,03dh,030h,028h,000h,00eh,020h,02ah,000h,00dh,020h,02ch,00ah,030h	; 5a58   (.=0(.. *.. ,.0
	defb 000h,00eh,00ah,030h,008h,00eh,00ah,030h,010h,00eh,00ah,030h,038h,00eh,00ah,030h	; 5a68  ...0...0...08..0
	defb 040h,00eh,00ah,030h,048h,00eh,00ah,030h,0b8h,00eh,00ah,02eh,000h,02ah,000h,02eh	; 5a78  @..0H..0.....*..
	defb 000h,032h,000h,02eh,000h,03ah,000h,0ffh,03ch,0b0h,000h,000h,03eh,0b0h,002h,01eh	; 5a88  .2...:..<...>...
	defb 03dh,0b0h,03eh,000h,03fh,058h,03eh,08bh,03bh,050h,03eh,000h,03ah,050h,000h,000h	; 5a98  =.>.?X>.;P>.:P..
	defb 041h,058h,000h,08bh,040h,050h,002h,01eh,0ffh,00dh,010h,000h,020h,00dh,040h,000h	; 5aa8  AX..@P...... .@.
	defb 020h,030h,000h,00eh,00ah,030h,008h,00eh,00ah,030h,0b8h,00eh,00ah,02fh,020h,006h	; 5ab8   0...0...0.../ .
	defb 000h,02fh,020h,038h,000h,0ffh,032h,010h,000h,085h,031h,010h,002h,085h,032h,010h	; 5ac8  ./ 8..2...1...2.
	defb 004h,084h,031h,010h,006h,084h,032h,010h,008h,083h,031h,010h,00ah,083h,032h,010h	; 5ad8  ..1...2...1...2.
	defb 00ch,082h,031h,010h,00eh,082h,032h,010h,010h,000h,031h,010h,012h,000h,035h,018h	; 5ae8  ..1...2...1...5.
	defb 014h,000h,035h,020h,012h,000h,035h,028h,010h,000h,035h,030h,00eh,000h,035h,038h	; 5af8  ..5 ..5(..50..58
	defb 00ch,000h,035h,040h,00ah,000h,035h,048h,008h,000h,035h,050h,006h,000h,035h,058h	; 5b08  ..5@..5H..5P..5X
	defb 004h,000h,035h,060h,002h,000h,035h,068h,000h,000h,035h,010h,016h,000h,037h,010h	; 5b18  ..5`..5h..5...7.
	defb 018h,000h,01bh,010h,014h,000h,01bh,020h,010h,000h,01bh,030h,00ch,000h,01bh,040h	; 5b28  ....... ...0...@
	defb 008h,000h,01bh,050h,004h,000h,01bh,060h,000h,000h,036h,060h,03eh,000h,036h,068h	; 5b38  ...P...`..6`>.6h
	defb 03ch,000h,036h,070h,03ah,000h,036h,078h,038h,000h,036h,080h,036h,000h,036h,088h	; 5b48  <.6p:.6x8.6.6.6.
	defb 034h,000h,036h,090h,032h,000h,036h,098h,030h,000h,036h,0a0h,02eh,000h,036h,0a8h	; 5b58  4.6.2.6.0.6...6.
	defb 02ch,000h,038h,0b0h,02ah,000h,01bh,0b0h,02eh,000h,01bh,0a0h,032h,000h,01bh,090h	; 5b68  ,.8.*.......2...
	defb 036h,000h,01bh,080h,03ah,000h,01bh,070h,03eh,000h,032h,0a8h,030h,000h,031h,0a8h	; 5b78  6...:..p>.2.0.1.
	defb 032h,000h,032h,098h,034h,082h,031h,098h,036h,082h,032h,088h,038h,083h,031h,088h	; 5b88  2.2.4.1.6.2.8.1.
	defb 03ah,083h,032h,078h,03ch,084h,031h,078h,03eh,084h,02eh,030h,018h,000h,02eh,048h	; 5b98  :.2x<.1x>..0...H
	defb 012h,000h,02eh,060h,00ch,000h,02eh,078h,006h,000h	; 5ba8  ...`...x..

; ----------------------------------------------------------------------
; DATOS fin_del_menu: 0xFF: el decorado 11 acaba aqui. El menu de la
;   competicion pone 0x2E y salen dos piezas 46 mas
;   0x5bb2..0x5bbb  (9 bytes)
DATA_fin_del_menu:
	defb 0ffh	; 5bb2
	defb 018h,01eh,000h,02eh	; 5bb3
	defb 090h,000h,000h	; 5bb7
	defb 0ffh	; 5bba

; ----------------------------------------------------------------------
; DATOS indice_piezas: Donde empieza cada pieza, contando desde 0x5C41
;   0x5bbb..0x5c41  (134 bytes)
DATA_indice_piezas:
	defw 00000h,0001dh,00031h,00045h,00062h,0007fh,0008ah,00095h	; 5bbb
	defw 000a0h,000abh,000b6h,000cah,000deh,00104h,0010fh,0011ah	; 5bcb
	defw 0016dh,00181h,00195h,001a9h,001cfh,001f5h,00200h,00214h	; 5bdb
	defw 0021fh,0022ah,0023eh,00252h,0025dh,00271h,00285h,00290h	; 5beb
	defw 0029bh,002a6h,002b1h,002c5h,002e2h,00308h,00352h,0038ah	; 5bfb
	defw 0039eh,003b2h,003c6h,003dah,003eeh,003f9h,00404h,00457h	; 5c0b
	defw 004aah,004b5h,004c9h,004ddh,004e8h,004f3h,00507h,0051bh	; 5c1b
	defw 00526h,00531h,0053ch,00547h,00552h,0055dh,00568h,00573h	; 5c2b
	defw 0057eh,00589h,00594h	; 5c3b

; ----------------------------------------------------------------------
; DATOS piezas: Lineas, bytes de ancho, los puntos y los atributos
;   0x5c41..0x61d5  (1428 bytes)
DATA_piezas:
	defb 008h,003h,02fh,0edh,090h,00fh,080h,0c8h,02fh,060h,010h,00eh,0fch,008h,02fh,0fch	; 5c41  ../...../`..../.
	defb 010h,00fh,0feh,008h,02fh,0fdh,090h,00fh,0ffh,0c8h,001h,001h,001h,008h,002h,0ffh	; 5c51  ..../...........
	defb 0d0h,0feh,0c8h,0f4h,050h,0b0h,048h,0c4h,010h,0feh,008h,0ffh,0d0h,0ffh,0c8h,001h	; 5c61  ....P.H.........
	defb 001h,008h,002h,02fh,0ffh,022h,0efh,020h,04fh,020h,01bh,021h,07fh,022h,0ffh,027h	; 5c71  .../.". O .!.".'
	defb 0ffh,02bh,0ffh,001h,001h,008h,003h,02fh,0ffh,0d0h,02fh,0ffh,0c8h,02fh,0ffh,0d0h	; 5c81  .+...../../../..
	defb 02fh,0ffh,0c8h,02fh,0ffh,0d0h,02fh,0ffh,0c8h,02fh,0ffh,0d0h,02fh,0ffh,0c8h,001h	; 5c91  /../../../../...
	defb 001h,001h,008h,003h,000h,000h,000h,000h,07fh,0ffh,003h,080h,097h,004h,00bh,0ffh	; 5ca1  ................
	defb 008h,067h,0dbh,00ah,0f0h,0e5h,011h,0feh,074h,013h,0ffh,0e8h,001h,001h,001h,008h	; 5cb1  .g......t.......
	defb 001h,000h,000h,000h,003h,00ch,013h,027h,02eh,001h,008h,001h,05eh,05dh,04eh,04dh	; 5cc1  .......'....^]NM
	defb 056h,05dh,05eh,05dh,001h,008h,001h,01eh,0ffh,0ffh,055h,0aah,000h,000h,000h,001h	; 5cd1  V]^]......U.....
	defb 008h,001h,000h,0ffh,0ffh,055h,0aah,000h,000h,000h,001h,008h,001h,000h,000h,0ffh	; 5ce1  .....U..........
	defb 000h,0ffh,0ffh,0aah,000h,001h,010h,001h,000h,000h,00fh,010h,02fh,03fh,03fh,03fh	; 5cf1  ............/???
	defb 07fh,0ffh,0ffh,055h,0aah,000h,000h,000h,001h,001h,010h,001h,000h,000h,0f0h,008h	; 5d01  ...U............
	defb 0f4h,0fch,0fch,0fch,0feh,0ffh,0ffh,055h,0aah,000h,000h,000h,001h,001h,020h,001h	; 5d11  .......U...... .
	defb 000h,000h,000h,0c0h,030h,0c8h,0e4h,074h,072h,0b2h,07ah,0bah,07ah,0b2h,072h,0aah	; 5d21  ....0..tr.z.z.r.
	defb 07ah,0bah,072h,0b2h,06ah,0bah,07ah,0bah,038h,0ffh,0ffh,0ffh,05fh,0afh,027h,013h	; 5d31  z.r.j.z.8..._.'.
	defb 001h,001h,001h,001h,008h,001h,000h,0ffh,000h,000h,0ffh,0ffh,000h,000h,002h,008h	; 5d41  ................
	defb 001h,000h,00fh,000h,000h,03fh,07fh,000h,000h,002h,018h,003h,000h,000h,000h,000h	; 5d51  .....?..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,005h,055h,055h,00ah,0aah,0aah,005h,055h	; 5d61  .........UU....U
	defb 055h,00ah,0abh,0aah,000h,000h,0d5h,0ffh,0f0h,02ah,0a4h,00ch,015h,0ffh,002h,00ah	; 5d71  U........*......
	defb 0ffh,001h,005h,0feh,081h,002h,0fdh,011h,001h,0fch,021h,001h,0fch,050h,080h,0f8h	; 5d81  ..........!..P..
	defb 0f8h,080h,0f9h,0fch,080h,0f3h,0fch,080h,0f7h,0feh,080h,0f7h,0ffh,080h,0f7h,0feh	; 5d91  ................
	defb 080h,0ffh,0ffh,080h,007h,007h,007h,001h,001h,007h,001h,001h,001h,010h,001h,000h	; 5da1  ................
	defb 000h,0ffh,000h,0c9h,0e3h,0dfh,07fh,0ffh,0ffh,0ffh,055h,0aah,000h,000h,000h,001h	; 5db1  ..........U.....
	defb 001h,010h,001h,000h,000h,0ffh,000h,0ffh,0bfh,0bfh,0dfh,0cfh,0e3h,081h,055h,0aah	; 5dc1  ..............U.
	defb 000h,000h,000h,001h,001h,010h,001h,000h,000h,0ffh,000h,0ffh,0ffh,0ffh,0ffh,0ffh	; 5dd1  ................
	defb 0ffh,0ffh,055h,0aah,000h,000h,000h,001h,001h,008h,004h,027h,0ffh,0fdh,000h,017h	; 5de1  ..U........'....
	defb 0ffh,0fdh,0ffh,027h,0ffh,0fch,000h,017h,0ffh,0ffh,0ffh,02fh,0ffh,0ffh,0ffh,015h	; 5df1  ...'......./....
	defb 055h,055h,055h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,008h	; 5e01  UUU.............
	defb 004h,000h,000h,000h,000h,000h,000h,000h,000h,00ah,0aah,0aah,0aah,017h,0ffh,0ffh	; 5e11  ................
	defb 0ffh,02fh,0ffh,0ffh,0ffh,017h,0ffh,0fch,000h,027h,0ffh,0fdh,0ffh,017h,0ffh,0fdh	; 5e21  ./.......'......
	defb 000h,001h,001h,001h,001h,008h,001h,000h,0ffh,000h,0ffh,0ffh,055h,000h,000h,001h	; 5e31  ............U...
	defb 008h,002h,000h,000h,0fch,000h,006h,000h,0f2h,000h,0fah,000h,0fah,000h,07ah,0ffh	; 5e41  ..............z.
	defb 03ah,000h,001h,002h,008h,001h,000h,000h,0aah,0ffh,0ffh,000h,0ffh,000h,001h,008h	; 5e51  :...............
	defb 001h,000h,000h,0aah,0c7h,0f1h,000h,0ffh,000h,001h,008h,002h,03ah,0ffh,07ah,0ffh	; 5e61  ............:.z.
	defb 0fah,000h,0fah,000h,0f2h,000h,006h,000h,0fch,000h,000h,000h,001h,002h,008h,002h	; 5e71  ................
	defb 07ah,000h,02ah,0ffh,072h,0ffh,032h,000h,072h,000h,032h,0ffh,07ah,000h,03ah,000h	; 5e81  z.*.r.2.r.2.z.:.
	defb 001h,007h,008h,001h,055h,0aah,055h,0aah,055h,0aah,055h,0aah,007h,008h,002h,000h	; 5e91  ....U.U.U.U.....
	defb 000h,000h,000h,000h,010h,000h,0a0h,001h,050h,00ah,0a0h,055h,050h,0aah,0a0h,007h	; 5ea1  ........P..UP...
	defb 007h,010h,001h,000h,0ffh,0ffh,000h,000h,0ffh,000h,000h,0ffh,0ffh,000h,000h,000h	; 5eb1  ................
	defb 000h,000h,000h,007h,002h,008h,001h,050h,0a0h,050h,0a0h,050h,0a0h,050h,0a0h,007h	; 5ec1  .......P.P.P.P..
	defb 008h,001h,000h,000h,000h,000h,000h,000h,055h,0aah,007h,008h,001h,000h,000h,000h	; 5ed1  ........U.......
	defb 000h,055h,0aah,055h,0aah,007h,008h,001h,000h,000h,000h,000h,050h,0a0h,050h,0a0h	; 5ee1  .U.U........P.P.
	defb 007h,008h,002h,0ffh,0fdh,0e0h,0bdh,0e8h,07dh,0e8h,0bdh,0e8h,07dh,0e8h,0bdh,0e8h	; 5ef1  ........}...}...
	defb 07dh,0e0h,0bdh,001h,001h,008h,003h,0ffh,0fdh,000h,0f0h,07dh,000h,0f1h,0fdh,000h	; 5f01  }..........}....
	defb 0f3h,0fdh,000h,0f3h,0fdh,000h,0f7h,0fdh,000h,0f7h,0fdh,000h,0ffh,0fdh,000h,001h	; 5f11  ................
	defb 001h,001h,008h,004h,027h,0ffh,0fdh,000h,017h,0ffh,0fdh,000h,027h,0ffh,0fdh,000h	; 5f21  ....'.......'...
	defb 017h,0ffh,0fdh,000h,027h,0ffh,0fdh,000h,017h,0ffh,0fdh,000h,027h,0ffh,0fdh,000h	; 5f31  ....'.......'...
	defb 017h,0ffh,0fdh,000h,001h,001h,001h,001h,010h,004h,027h,0ffh,0fdh,000h,015h,0ffh	; 5f41  ..........'.....
	defb 0f9h,000h,0a4h,0ffh,0f1h,000h,048h,07fh,0edh,000h,0b0h,07fh,0fdh,000h,0f8h,03fh	; 5f51  ......H........?
	defb 0f9h,000h,0f6h,00fh,0f1h,000h,0feh,033h,0e9h,000h,0feh,07fh,09ah,000h,0feh,0ffh	; 5f61  .......3........
	defb 0fah,000h,0fdh,0ffh,0f4h,000h,0f7h,0ffh,0f4h,000h,0ffh,0bfh,0d8h,000h,0ffh,0ceh	; 5f71  ................
	defb 030h,000h,000h,001h,0c0h,001h,0ffh,0feh,000h,002h,001h,001h,001h,001h,001h,001h	; 5f81  0...............
	defb 001h,007h,010h,003h,02fh,0ffh,0d0h,02fh,0ffh,0c8h,02fh,0ffh,0c2h,023h,0ffh,0e5h	; 5f91  ..../../../..#..
	defb 021h,0cfh,0f0h,024h,03fh,0ffh,02eh,07fh,0ffh,02eh,07fh,0ffh,014h,07fh,0ffh,010h	; 5fa1  !..$?...........
	defb 07fh,0ffh,008h,0dfh,0ffh,009h,0e3h,0ffh,006h,0f8h,07fh,003h,01ch,01fh,000h,0e0h	; 5fb1  ................
	defb 000h,000h,01fh,0ffh,001h,001h,001h,001h,001h,001h,010h,001h,000h,000h,0aah,055h	; 5fc1  ...............U
	defb 0ffh,0ffh,003h,0ebh,013h,00bh,053h,0abh,0ffh,0ffh,000h,0ffh,001h,001h,010h,001h	; 5fd1  ......S.........
	defb 000h,000h,0aah,055h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,0ffh	; 5fe1  ...U............
	defb 001h,001h,010h,001h,000h,000h,0aah,055h,0ffh,0ffh,000h,0ffh,000h,000h,055h,0aah	; 5ff1  .......U......U.
	defb 0ffh,0ffh,000h,0ffh,001h,001h,010h,001h,000h,000h,0aah,055h,0ffh,0ffh,0c0h,0cfh	; 6001  ...........U....
	defb 0d0h,0c8h,0d5h,0cah,0ffh,0ffh,000h,0ffh,001h,001h,008h,002h,000h,000h,0fch,000h	; 6011  ................
	defb 006h,000h,0f2h,000h,0fah,000h,0fah,000h,07ah,0ffh,03ah,000h,001h,002h,008h,001h	; 6021  ........z.:.....
	defb 000h,000h,0ffh,000h,0e3h,0dfh,0aah,000h,001h,008h,001h,0c3h,03ch,0ffh,0fch,03ch	; 6031  ............<..<
	defb 0f3h,0f3h,030h,006h,018h,003h,000h,000h,000h,000h,000h,000h,001h,000h,080h,014h	; 6041  ..0.............
	defb 001h,028h,00bh,000h,0d0h,05ch,000h,03ah,034h,000h,02ch,050h,000h,00ah,020h,000h	; 6051  .(...\.:4.,P.. .
	defb 004h,0d0h,000h,00bh,060h,000h,006h,0a0h,000h,005h,070h,000h,00eh,0a8h,000h,015h	; 6061  ....`.....p.....
	defb 068h,000h,00eh,034h,000h,01ch,059h,000h,02ah,026h,02ah,064h,01ah,0f7h,05ah,02dh	; 6071  h..4..Y.*&*d..Z-
	defb 036h,0b0h,00bh,014h,0c8h,002h,028h,060h,000h,06ch,000h,000h,044h,000h,004h,004h	; 6081  6.....(`.l..D...
	defb 004h,004h,007h,004h,004h,002h,004h,018h,003h,000h,030h,000h,018h,048h,060h,03ch	; 6091  ..........0..H`<
	defb 048h,0f0h,066h,031h,098h,042h,001h,008h,042h,031h,008h,040h,09ch,008h,041h,03eh	; 60a1  H.f1.B..B1.@..A>
	defb 008h,060h,000h,018h,022h,07dh,010h,022h,07dh,010h,012h,07bh,020h,013h,03bh,020h	; 60b1  .`.."}."}..{ .; 
	defb 009h,03ah,040h,005h,0b6h,080h,000h,0dch,000h,000h,030h,000h,000h,000h,000h,000h	; 60c1  .:@.......0.....
	defb 030h,000h,000h,030h,000h,000h,048h,000h,000h,0fch,000h,003h,0ffh,000h,000h,000h	; 60d1  0..0..H.........
	defb 000h,006h,006h,006h,006h,006h,006h,006h,006h,007h,008h,001h,0f0h,0f0h,0f0h,0f0h	; 60e1  ................
	defb 00fh,00fh,00fh,00fh,007h,010h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,055h	; 60f1  ...............U
	defb 0aah,055h,0aah,055h,0aah,055h,0aah,007h,007h,010h,001h,055h,0aah,055h,0aah,055h	; 6101  .U.U.U.....U.U.U
	defb 0aah,055h,0aah,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,047h,007h,008h,001h,0ffh	; 6111  .U.........G....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,007h,008h,001h,000h,000h,000h,000h,000h,000h	; 6121  ................
	defb 000h,000h,007h,010h,001h,0ffh,0feh,0fch,0f8h,0f0h,0e0h,0c0h,080h,0feh,0fch,0f8h	; 6131  ................
	defb 0f0h,0e0h,0c0h,080h,000h,017h,002h,010h,001h,000h,001h,003h,007h,00fh,01fh,03fh	; 6141  ...............?
	defb 07fh,001h,003h,007h,00fh,01fh,03fh,07fh,0ffh,002h,017h,008h,001h,0feh,0fch,0f8h	; 6151  ......?.........
	defb 0f0h,0e0h,0c0h,080h,000h,002h,008h,001h,000h,001h,003h,007h,00fh,01fh,03fh,07fh	; 6161  ..............?.
	defb 002h,008h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,001h,008h,001h,000h,000h	; 6171  ................
	defb 03fh,03fh,030h,037h,034h,034h,001h,008h,001h,000h,000h,0fch,0fch,00ch,0ech,02ch	; 6181  ??0744.........,
	defb 02ch,001h,008h,001h,034h,034h,037h,030h,03fh,03fh,000h,000h,001h,008h,001h,02ch	; 6191  ,...4470??.....,
	defb 02ch,0ech,00ch,0fch,0fch,000h,000h,001h,008h,001h,000h,000h,0ffh,000h,0ffh,0ffh	; 61a1  ,...............
	defb 000h,000h,001h,008h,001h,02ch,02ch,02ch,02ch,02ch,02ch,02ch,02ch,001h,008h,001h	; 61b1  .....,,,,,,,,...
	defb 000h,000h,0ffh,0ffh,000h,0ffh,000h,000h,001h,008h,001h,034h,034h,034h,034h,034h	; 61c1  ...........44444
	defb 034h,034h,034h,001h	; 61d1

; ----------------------------------------------------------------------
; DATOS lados_de_bordillo: Que lados del bordillo se tocan: bits 1, 2, 4 y 8
;   0x61d5..0x61de  (9 bytes)
DATA_lados_de_bordillo:
	defb 008h,009h,001h,005h,004h,006h,002h,00ah,0ffh	; 61d5  .........

; ----------------------------------------------------------------------
; DATOS fichas_de_bordillo: La ficha de cada pareja de lados
;   0x61de..0x61e9  (11 bytes)
DATA_fichas_de_bordillo:
	defb 000h,02fh,0afh,000h,0adh,030h,0aeh,000h,02dh,02eh,0b0h	; 61de  ./...0..-..

; ----------------------------------------------------------------------
; DATOS ancho_mapa
;   0x61e9..0x61eb  (2 bytes)
DATA_ancho_mapa:
	defw 00000h	; 61e9

; ----------------------------------------------------------------------
; DATOS alto_mapa
;   0x61eb..0x61ed  (2 bytes)
DATA_alto_mapa:
	defw 00000h	; 61eb

; ----------------------------------------------------------------------
; DATOS borra_mapa_suelto: Codigo que borra el mapa desde 0xE5A9. No lleva a
;   el ningun salto
;   0x61ed..0x61f8  (11 bytes)
DATA_borra_mapa_suelto:
	defb 021h,0a9h,0e5h,03eh,000h,077h,023h,03ch,020h,0fbh,0c9h	; 61ed  !..>.w#< ..

; ======================================================================
; CODIGO 0x61f8..0x6299  (161 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; MONTAR UN CIRCUITO
; El mapa no viene hecho. Cada circuito es una lista de tramos (recta, curva...) que se encadenan, mas otra de
; objetos (gradas, letreros, arboles). Se llena de hierba el mapa de 0xE5A9, se cerca y se van poniendo.
; ----------------------------------------------------------------------
monta_circuito:		; p1 = el circuito. Rehace el mapa entero en 0xE5A9 y ensena su ficha
	call cortina		;61f8   ; borra la pantalla con la cortina
	di			;61fb   ; nada de interrupciones mientras se monta
	ld a,(0cfa1h)		;61fc   ; el circuito
	ld (08e9dh),a		;61ff   ; para todos los demas
	ld e,000h		;6202   ; desde el primer byte
	call dato_circuito		;6204   ; su descripcion
	ld e,(hl)			;6207   ; la primera palabra, el mapa
	inc hl			;6208
	ld d,(hl)			;6209
	inc hl			;620a
	ld (08e9bh),hl		;620b   ; lo demas, para la ficha
	ex de,hl			;620e
	ld (0725ah),hl		;620f   ; para el plano
	ld d,000h		;6212
	ld e,(hl)			;6214   ; alto
	ld (061ebh),de		;6215   ; para las cuentas
	inc hl			;6219
	ld c,(hl)			;621a   ; ancho
	ld b,d			;621b
	ld (061e9h),bc		;621c   ; ancho mapa
	inc hl			;6220
	push hl			;6221
	ex de,hl			;6222   ; alto x ancho
	call multiplica		;6223   ; fichas que tiene
	ld b,h			;6226
	ld c,l			;6227   ; BC = las fichas
	ld hl,0e5a9h		;6228   ; donde se monta
	ld a,071h		;622b   ; hierba (la ficha 0x71)
	ld (hl),a			;622d   ; la primera
	ld e,l			;622e
	ld d,h			;622f
	inc de			;6230
	dec bc			;6231
	ldir		;6232   ; todo el mapa
	call salpica_hierba		;6234   ; le salpica matojos
	call pone_cerca		;6237   ; y le pone la cerca
	xor a			;623a
	ld (066b9h),a		;623b   ; empieza con piezas enteras
	ld (066b6h),a		;623e   ; y con el rumbo 0
	ld (066b5h),a		;6241   ; los tramos no se copian tal cual
	inc a			;6244
	ld (066bah),a		;6245   ; el primero, una vez
	pop hl			;6248
	ld e,(hl)			;6249   ; donde empieza el primer tramo
	inc hl			;624a
	ld d,(hl)			;624b
	ex de,hl			;624c
	ld bc,0e5a9h		;624d
	add hl,bc			;6250   ; en el mapa
	ld (066abh),hl		;6251   ; el primer sitio
	ex de,hl			;6254
	inc hl			;6255
	inc hl			;6256   ; detras vienen los tramos
	ld (066b3h),hl		;6257   ; el primer tramo
	call saca_tramo		;625a   ; el primer tramo
	call pinta_pieza_en_mapa		;625d   ; a pintarlo
L_6260:
	ld ix,(066adh)		;6260   ; el tramo que se acaba de poner
	ld a,(066b9h)		;6264   ; por que extremo se sigue
	cp 001h		;6267   ; bit 5 del tramo?
	jr z,L_627C		;6269
	ld a,(ix+002h)		;626b   ; por el final
	call siguiente_tramo		;626e   ; donde empalma, y saca el siguiente
	and 0f0h		;6271   ; el lado por el que se une
	rrca			;6273
	rrca			;6274
	rrca			;6275
	rrca			;6276   ; los cuatro bits altos
	call coloca_tramo		;6277   ; coloca el nuevo
	jr L_6287		;627a
L_627C:
	ld a,(ix+003h)		;627c   ; por el principio
	call siguiente_tramo		;627f   ; donde empalma, y saca el siguiente
	and 00fh		;6282   ; el lado
	call coloca_tramo		;6284
L_6287:
	ld a,(066bah)		;6287
	cp 000h		;628a   ; ya ha salido?
	jr nz,L_6293		;628c
	ld a,001h		;628e   ; al menos una vez
	ld (066bah),a		;6290   ; una vez
L_6293:
	call pinta_pieza_en_mapa		;6293   ; lo pinta
	jp L_6260		;6296   ; y a por otro. Se sale por 0x64B1

; ----------------------------------------------------------------------
; DATOS objetos_cerca: La cerca, escrita como una lista de objetos: 0x62AF
;   rellena las cuentas
;   0x6299..0x62ab  (18 bytes)
DATA_objetos_cerca:
	defb 000h,000h	; 6299
	defb 084h,000h,000h	; 629b
	defb 046h,000h,000h	; 629e
	defb 046h,000h,000h	; 62a1
	defb 084h,000h,080h,000h,000h	; 62a4
	defb 0ffh	; 62a9
	defb 004h	; 62aa

; ----------------------------------------------------------------------
; DATOS relleno_cerca: Cuatro 0xFF; el primero cierra la lista
;   0x62ab..0x62af  (4 bytes)
DATA_relleno_cerca:
	defb 000h,0ffh,0ffh,0ffh	; 62ab

; ======================================================================
; CODIGO 0x62af..0x65a3  (756 bytes)
; ======================================================================


pone_cerca:		; Rellena la lista de 0x6299 con las medidas del mapa y la pinta
	ld a,(061e9h)		;62af   ; ancho mapa
	sra a		;62b2   ; la mitad del ancho: el objeto 0x44 mide dos
	ld (0629ch),a		;62b4   ; en la cerca de arriba
	ld (062a5h),a		;62b7   ; y en la de abajo
	ld a,(061e9h)		;62ba   ; ancho - 1
	dec a			;62bd
	ld (06299h),a		;62be   ; objetos cerca
	inc a			;62c1
	dec a			;62c2
	ld (062a3h),a		;62c3   ; la cerca de la derecha
	ld hl,(061ebh)		;62c6   ; alto - 1
	dec hl			;62c9
	ld bc,(061e9h)		;62ca   ; ancho mapa
	call multiplica		;62ce   ; por el ancho
	ld bc,(06299h)		;62d1   ; objetos cerca
	and a			;62d5
	sbc hl,bc		;62d6   ; menos ancho - 1
	ld (062a7h),hl		;62d8   ; de la derecha a la fila de abajo
	ld a,(061ebh)		;62db   ; alto mapa
	sra a		;62de   ; la mitad del alto
	ld (062a2h),a		;62e0   ; cerca de la izquierda
	ld (0629fh),a		;62e3   ; y cerca de la derecha
	ld hl,0629bh		;62e6   ; donde empieza la lista
	dec hl			;62e9
	ld (066b3h),hl		;62ea   ; la lista de la cerca
	call pone_objetos		;62ed   ; la pinta
	ret			;62f0
punto_de_empalme:		; A = desplazamiento: 4 bits de columna y 4 de fila. Deja el punto en 0x66BB
	push af			;62f1   ; la guarda
	and 0f0h		;62f2   ; las columnas
	rrca			;62f4
	rrca			;62f5
	rrca			;62f6
	rrca			;62f7   ; los cuatro bits altos
	ld e,a			;62f8   ; a DE
	ld d,000h		;62f9
	pop af			;62fb
	and 00fh		;62fc   ; las filas
	ld b,d			;62fe
	ld c,a			;62ff
	ld hl,(061e9h)		;6300   ; por el ancho
	call multiplica		;6303   ; fila x ancho
	add hl,de			;6306   ; mas las columnas
	ld de,(066abh)		;6307   ; desde el tramo actual
	add hl,de			;630b   ; en el mapa
	ld (066bbh),hl		;630c   ; el punto
	ret			;630f
coloca_tramo:		; A = por que esquina se une el nuevo: 1 arriba izquierda, 2 arriba derecha, 3 abajo izquierda, 4 abajo derecha
	cp 001h		;6310   ; la esquina de arriba a la izquierda
	jr z,L_6320		;6312
	cp 002h		;6314   ; la de arriba a la derecha
	jr z,L_6327		;6316
	cp 003h		;6318   ; la de abajo a la izquierda
	jr z,L_6337		;631a
	cp 004h		;631c   ; la de abajo a la derecha
	jr z,L_634F		;631e
L_6320:
	ld hl,(066bbh)		;6320   ; tal cual
	ld (066abh),hl		;6323   ; variables montaje
	ret			;6326
L_6327:
	ld a,(066b8h)		;6327   ; el ancho del tramo nuevo
	ld c,a			;632a
	ld b,000h		;632b
	ld hl,(066bbh)		;632d   ; el punto
	and a			;6330
	sbc hl,bc		;6331   ; a la izquierda
	ld (066abh),hl		;6333   ; variables montaje
	ret			;6336
L_6337:
	ld a,(066b7h)		;6337   ; el alto
	ld c,a			;633a
	ld b,000h		;633b
	ld hl,(061e9h)		;633d   ; por el ancho del mapa
	call multiplica		;6340   ; alto x ancho del mapa
	and a			;6343
	push hl			;6344
	ld hl,(066bbh)		;6345   ; el punto
	pop bc			;6348
	sbc hl,bc		;6349   ; hacia arriba
	ld (066abh),hl		;634b   ; variables montaje
	ret			;634e
L_634F:
	ld a,(066b7h)		;634f   ; el alto
	ld c,a			;6352
	ld b,000h		;6353
	ld hl,(061e9h)		;6355   ; ancho mapa
	call multiplica		;6358   ; alto x ancho del mapa
	and a			;635b   ; por el ancho del mapa
	push hl			;635c
	ld hl,(066bbh)		;635d   ; el punto
	pop bc			;6360
	sbc hl,bc		;6361   ; hacia arriba
	ld (066abh),hl		;6363   ; variables montaje
	ld a,(066b8h)		;6366   ; y ademas el ancho
	ld c,a			;6369
	ld b,000h		;636a
	ld hl,(066abh)		;636c   ; variables montaje
	and a			;636f
	sbc hl,bc		;6370   ; a la izquierda
	ld (066abh),hl		;6372   ; variables montaje
	ret			;6375
pinta_pieza_en_mapa:		; La pieza de 0x66AF (alto 0x66B7, ancho 0x66B8) en 0x66AB
	ld a,(066b7h)		;6376   ; filas
	ld b,a			;6379
	ld hl,(066afh)		;637a   ; de donde sale
	ld de,(066abh)		;637d   ; donde va
L_6381:
	ld (066b1h),de		;6381   ; el principio de la fila
	push bc			;6385
	ld a,(066b8h)		;6386   ; columnas
	ld b,a			;6389
L_638A:
	push bc			;638a
	ld a,(066b5h)		;638b   ; objeto o tramo?
	cp 000h		;638e   ; un tramo
	jr z,L_6395		;6390
	ld a,(hl)			;6392   ; un objeto se copia tal cual
	jr L_63F9		;6393
L_6395:
	ld a,(hl)			;6395   ; 0 en un tramo: no se toca
	cp 000h		;6396   ; vacio
	jr z,L_63FA		;6398
	cp 080h		;639a   ; de 0x80 a 0x87, bordillo
	jr nc,L_63A0		;639c
	jr L_63F1		;639e
L_63A0:
	cp 088h		;63a0   ; pasado el 0x87
	jr c,L_63A6		;63a2
	jr L_63F1		;63a4
L_63A6:
	sub 080h		;63a6   ; cual de los ocho
	ld ix,061d5h		;63a8   ; lados de bordillo
	ld c,a			;63ac
	ld b,000h		;63ad
	add ix,bc		;63af   ; en la tabla
	ld a,(ix+000h)		;63b1   ; el lado del tramo
	ld b,a			;63b4
	ld a,(066b6h)		;63b5   ; el rumbo que se lleva
	push bc			;63b8
	call lado_del_rumbo		;63b9   ; el lado que pone el rumbo
	pop bc			;63bc
	or b			;63bd   ; los dos juntos
	ld ix,061d5h		;63be   ; lados de bordillo
	ld c,a			;63c2
L_63C3:
	ld a,c			;63c3
	cp (ix+000h)		;63c4   ; existe esa pareja?
	jr z,L_6410		;63c7
	inc ix		;63c9   ; la siguiente
	ld b,(ix+000h)		;63cb   ; la siguiente pareja
	ld a,b			;63ce
	cp 0ffh		;63cf   ; se acabo la tabla
	jr z,L_63D5		;63d1
	jr L_63C3		;63d3
L_63D5:
	ld a,c			;63d5   ; no existe: quita un lado
	and 003h		;63d6   ; izquierda y derecha
	ld b,a			;63d8
	cp 003h		;63d9   ; las dos?
	jr z,L_63E7		;63db
	ld a,c			;63dd
	and 00ch		;63de   ; arriba y abajo
	cp 00ch		;63e0   ; las dos?
	jr z,L_63EC		;63e2
	ld a,b			;63e4
	jr L_6410		;63e5
L_63E7:
	ld a,00ch		;63e7   ; deja solo los de arriba y abajo
	and c			;63e9   ; sin izquierda ni derecha
	jr L_6410		;63ea
L_63EC:
	ld a,003h		;63ec   ; deja solo los de izquierda y derecha
	and c			;63ee   ; sin arriba ni abajo
	jr L_6410		;63ef
L_63F1:
	cp 001h		;63f1   ; 1 es la raya del centro
	jp z,raya_del_centro		;63f3
	call ficha_de_asfalto		;63f6   ; lo demas: asfalto y hierba del borde
L_63F9:
	ld (de),a			;63f9   ; al mapa
L_63FA:
	inc de			;63fa
	inc hl			;63fb
	pop bc			;63fc
	djnz L_638A		;63fd
	ld de,(066b1h)		;63ff   ; la fila de debajo
	ld bc,(061e9h)		;6403   ; ancho mapa
	ex de,hl			;6407
	add hl,bc			;6408   ; mas el ancho
	ex de,hl			;6409
	pop bc			;640a
	dec b			;640b   ; quedan filas
	jp nz,L_6381		;640c
	ret			;640f
L_6410:
	ld c,a			;6410
	ld b,000h		;6411
	ld ix,061deh		;6413   ; la ficha de esa pareja
	add ix,bc		;6417   ; en la tabla
	ld a,(ix+000h)		;6419   ; su ficha
	call color_de_bordillo		;641c   ; segun la clase de tramo
	jr L_63F9		;641f
lado_del_rumbo:		; El lado que corresponde al rumbo A (0-3, o 0x80-0x83 al reves)
	bit 7,a		;6421
	jr nz,L_6432		;6423
L_6425:
	ld ix,061d5h		;6425   ; lados de bordillo
	ld b,000h		;6429
	ld c,a			;642b
	add ix,bc		;642c   ; en la tabla
	ld a,(ix+000h)		;642e   ; el lado
	ret			;6431
L_6432:
	sub 07ch		;6432   ; 0x80-0x83 son el 4 a 7
	jr L_6425		;6434
saca_tramo:		; Lee de la lista el tramo que viene
	ld hl,(066b3h)		;6436   ; por donde va la lista
	ld a,(hl)			;6439   ; el codigo
	ld (066bdh),a		;643a   ; lo guarda
	bit 7,a		;643d   ; bit 7: detras viene cuantas veces
	jr z,L_644C		;643f
	ld hl,(066b3h)		;6441
	inc hl			;6444
	ld (066b3h),hl		;6445   ; la lista, en el numero de veces
	ld a,(hl)			;6448   ; las veces
	ld (066bah),a		;6449   ; las veces
L_644C:
	inc hl			;644c   ; el que vendra despues
	ld a,(hl)			;644d
	cp 0ffh		;644e   ; se acaba la lista?
	jr z,L_6455		;6450
	ld (066c3h),a		;6452   ; lo guarda para girar el rumbo
L_6455:
	xor a			;6455   ; por el final
	ld (066b9h),a		;6456   ; se une por el final
	ld a,(066bdh)		;6459   ; el codigo otra vez
	push af			;645c
	bit 5,a		;645d   ; bit 5: se une por el principio
	jr z,L_6466		;645f
	ld a,001h		;6461
	ld (066b9h),a		;6463   ; por el principio
L_6466:
	pop af			;6466   ; los otros cinco bits, el numero de tramo
	and 01fh		;6467   ; el numero de tramo
	ld l,a			;6469
	ld h,000h		;646a   ; cinco bytes por tramo
	ld c,005h		;646c
	ld b,h			;646e
	call multiplica		;646f   ; por cinco
	ld bc,066d5h		;6472   ; la tabla de tramos
	add hl,bc			;6475
	ld (066adh),hl		;6476   ; el tramo
	ld e,(hl)			;6479   ; donde esta su dibujo
	inc hl			;647a
	ld d,(hl)			;647b
	ld a,(de)			;647c   ; el ancho
	ld (066b8h),a		;647d   ; lo guarda
	inc de			;6480
	ld a,(de)			;6481   ; el alto
	ld (066b7h),a		;6482   ; lo guarda
	inc de			;6485
	ld (066afh),de		;6486   ; y las fichas
	ret			;648a
siguiente_tramo:		; A = desplazamiento del empalme. Resta una repeticion y, si se acabaron, saca otro tramo. Vuelve con el lado por el que se une
	call punto_de_empalme		;648b   ; el punto donde acaba el actual
	ld a,(066bah)		;648e   ; las veces que faltan
	dec a			;6491
	ld (066bah),a		;6492   ; una menos
	jr z,L_649B		;6495
L_6497:
	ld a,(ix+004h)		;6497   ; el lado
	ret			;649a
L_649B:
	ld de,(066b3h)		;649b   ; el siguiente de la lista
	inc de			;649f
	ld (066b3h),de		;64a0   ; avanza
	ld a,(de)			;64a4   ; el que viene
	cp 0ffh		;64a5   ; 0xFF: circuito acabado
	jr z,L_64B1		;64a7
	jp gira_rumbo		;64a9   ; primero, el rumbo
L_64AC:
	call saca_tramo		;64ac   ; y saca el tramo
	jr L_6497		;64af
L_64B1:
	pop bc			;64b1   ; tira la vuelta
	push hl			;64b2
	call borra_pantalla		;64b3   ; borra la pantalla
	call pinta_plano		;64b6   ; el plano
	pop hl			;64b9
	call pone_objetos		;64ba   ; los objetos
	ei			;64bd
	jp ficha_circuito		;64be   ; y la ficha con los datos
color_de_bordillo:		; A menos 0x0F o 0x13, segun el tramo: son dos juegos de fichas
	push af			;64c1
	ld a,(066bdh)		;64c2   ; el tramo que se pinta
	and 01fh		;64c5   ; el numero de tramo
	cp 008h		;64c7   ; menos de 8
	jr c,L_64CF		;64c9   ; del 0 al 7
	cp 010h		;64cb   ; menos de 16
	jr c,L_64DB		;64cd   ; del 8 al 15
L_64CF:
	cp 014h		;64cf   ; menos de 20
	jr c,L_64D7		;64d1   ; del 16 al 19
	cp 018h		;64d3   ; menos de 24
	jr c,L_64DB		;64d5   ; del 20 al 23
L_64D7:
	pop af			;64d7
	sub 00fh		;64d8   ; uno
	ret			;64da
L_64DB:
	pop af			;64db
	sub 013h		;64dc   ; el otro
	ret			;64de
raya_del_centro:		; La ficha de la raya, segun el rumbo
	ld a,(066b6h)		;64df   ; el rumbo
	add a,02dh		;64e2   ; 0x2D mas el rumbo
	call color_de_bordillo		;64e4   ; y el juego de fichas
	jp L_63F9		;64e7
gira_rumbo:		; Cambia el rumbo si el tramo que se acaba es una curva
	push hl			;64ea
	push de			;64eb
	push ix		;64ec
	ld ix,066c5h		;64ee   ; una pareja de curvas por rumbo
	ld a,(066b6h)		;64f2   ; el rumbo
	bit 7,a		;64f5   ; los cuatro del reves
	jr nz,L_6539		;64f7
L_64F9:
	ld c,002h		;64f9   ; dos bytes por rumbo
	call multiplica_8		;64fb   ; por dos
	ld c,a			;64fe
	ld b,000h		;64ff
	add ix,bc		;6501   ; la pareja de este rumbo
	ld a,(066c3h)		;6503   ; el tramo que viene
	and 01fh		;6506
	ld b,a			;6508
	ld a,(ix+000h)		;6509   ; la curva que lo adelanta
	cp b			;650c   ; gira a un lado?
	jr z,L_6528		;650d
	ld a,(ix+001h)		;650f   ; la que lo atrasa
	cp b			;6512   ; al otro?
	jr z,L_651A		;6513
	ld a,(066b6h)		;6515   ; no: sigue igual
	jr L_654C		;6518
L_651A:
	ld a,(066b6h)		;651a   ; gira hacia atras
	cp 000h		;651d   ; del 0 se pasa al 0x83
	jr z,L_653D		;651f
	cp 080h		;6521   ; y del 0x80 al 3
	jr z,L_6541		;6523
	dec a			;6525
	jr L_6534		;6526
L_6528:
	ld a,(066b6h)		;6528   ; gira hacia delante
	cp 083h		;652b   ; del 0x83 se pasa al 0
	jr z,L_6545		;652d
	cp 003h		;652f   ; y del 3 al 0x80
	jr z,L_6548		;6531
	inc a			;6533
L_6534:
	ld (066b6h),a		;6534   ; el rumbo nuevo
	jr L_654C		;6537
L_6539:
	sub 07ch		;6539   ; 0x80-0x83 son el 4 a 7
	jr L_64F9		;653b
L_653D:
	ld a,083h		;653d   ; los saltos de un grupo a otro
	jr L_6534		;653f
L_6541:
	ld a,003h		;6541   ; el ultimo del derecho
	jr L_6534		;6543
L_6545:
	xor a			;6545
	jr L_6534		;6546
L_6548:
	ld a,080h		;6548   ; el primero del reves
	jr L_6534		;654a
L_654C:
	pop ix		;654c
	pop de			;654e
	pop hl			;654f
	jp L_64AC		;6550
ficha_de_asfalto:		; Del numero del tramo a la ficha: 0x23 o 0x27 mas
	cp 00ah		;6553   ; menos de 10 es asfalto con borde
	jr c,L_655A		;6555
	add a,027h		;6557   ; los demas
	ret			;6559
L_655A:
	add a,023h		;655a   ; los diez primeros
	ret			;655c
salpica_hierba:		; 256 parejas de fichas 0x84 y 0x85 en sitios que salen de la direccion del circuito: siempre los mismos
	ld hl,(0725ah)		;655d   ; la semilla
	ld (sitio_al_azar+1),hl		;6560   ; cambia la instruccion de 0x6583
	ld hl,(061ebh)		;6563   ; el tamano del mapa
	ld bc,(061e9h)		;6566   ; ancho mapa
	call multiplica		;656a   ; las fichas del mapa
	ld (06598h),hl		;656d   ; para no salirse
	ld b,000h		;6570   ; 256 veces
L_6572:
	push bc			;6572
	call sitio_al_azar		;6573   ; un sitio
	ld a,084h		;6576   ; un matojo
	ld (hl),a			;6578   ; lo pone
	call sitio_al_azar		;6579   ; otro sitio
	ld a,085h		;657c   ; y el otro
	ld (hl),a			;657e   ; lo pone
	pop bc			;657f
	djnz L_6572		;6580
	ret			;6582
sitio_al_azar:		; HL = un sitio del mapa. Cada numero sale del anterior por 105
	ld hl,00000h		;6583   ; la semilla, que va cambiando
	ld d,h			;6586
	ld e,l			;6587
	add hl,hl			;6588   ; x 4
	add hl,hl			;6589
	add hl,de			;658a   ; x 5
	add hl,hl			;658b   ; x 40
	add hl,hl			;658c
	add hl,hl			;658d
	add hl,de			;658e   ; por 41
	ld a,c			;658f   ; y lo que queda de la cuenta
	sub b			;6590
	xor l			;6591   ; con xor
	ld l,a			;6592
	ld (sitio_al_azar+1),hl		;6593   ; para la proxima
	ex de,hl			;6596
	ld hl,00000h		;6597   ; las fichas que hay
	sbc hl,de		;659a   ; cabe?
	jr c,sitio_al_azar		;659c   ; fuera del mapa: otro
	ld hl,0e5a9h		;659e   ; en el mapa
	add hl,de			;65a1   ; el sitio
	ret			;65a2

; ----------------------------------------------------------------------
; DATOS variables_objetos: Vuelta por la lista, sitio, suma y si el
;   desplazamiento es largo
;   0x65a3..0x65a9  (6 bytes)
DATA_variables_objetos:
	defb 000h,064h,000h,000h,000h,000h	; 65a3

; ======================================================================
; CODIGO 0x65a9..0x66ab  (258 bytes)
; ======================================================================


pone_objetos:		; Los objetos: codigo, cuantos si es una fila, y lo que hay desde el anterior. La lista se lee dos veces seguidas, separadas por 0xFF
	xor a			;65a9   ; la primera lista
	ld (065a3h),a		;65aa   ; variables objetos
L_65AD:
	ld a,001h		;65ad   ; las fichas se copian tal cual
	ld (066b5h),a		;65af   ; objetos
	ld de,00000h		;65b2   ; desde el principio del mapa
	ld (065a6h),de		;65b5   ; suma a cero
	ld hl,(066b3h)		;65b9   ; por donde va
	inc hl			;65bc
L_65BD:
	xor a			;65bd   ; desplazamiento de un byte
	ld (065a8h),a		;65be   ; corto
	inc a			;65c1
	ld (066c4h),a		;65c2   ; uno solo
	ld a,(hl)			;65c5   ; el codigo
	cp 0ffh		;65c6   ; se acabo esta lista
	jp z,L_6697		;65c8
	ld (066beh),a		;65cb   ; lo guarda
	and 0c0h		;65ce   ; bits 6 y 7: una fila de varios
	jr z,L_65D5		;65d0
	inc hl			;65d2
	jr L_65E4		;65d3
L_65D5:
	inc hl			;65d5   ; el desplazamiento
	ld a,(hl)			;65d6   ; 0x80?
	cp 080h		;65d7   ; 0x80: son dos bytes
	jp z,desplazamiento_largo		;65d9
	ld a,001h		;65dc
	ld (066c4h),a		;65de   ; uno solo
	dec hl			;65e1
	jr L_65F2		;65e2
L_65E4:
	ld a,(hl)			;65e4   ; cuantos
	ld (066c4h),a		;65e5   ; cuantos son
	inc hl			;65e8
	ld a,(hl)			;65e9   ; 0x80?
	cp 080h		;65ea   ; el desplazamiento, corto o largo
	jp z,desplazamiento_largo		;65ec
	dec hl			;65ef
	jr L_65F2		;65f0
L_65F2:
	inc hl			;65f2
	ld (066b3h),hl		;65f3   ; avanza
	ld a,(065a8h)		;65f6   ; corto o largo?
	cp 000h		;65f9   ; un byte?
	jr z,L_6605		;65fb
	ld e,(hl)			;65fd   ; dos bytes
	inc hl			;65fe
	ld d,(hl)			;65ff   ; la parte alta
	ld (066b3h),hl		;6600   ; avanza
	jr L_660C		;6603
L_6605:
	ld a,(hl)			;6605   ; un byte
	ld e,a			;6606
	ld d,000h		;6607
	ld (066b3h),hl		;6609   ; avanza
L_660C:
	call suma_desplazamiento		;660c   ; desde el anterior
	ex de,hl			;660f
	ld bc,0e5a9h		;6610   ; en el mapa
	add hl,bc			;6613   ; dentro del mapa
	ex de,hl			;6614
	ld (066abh),de		;6615   ; para pintarlo
	ld (065a4h),de		;6619
	call saca_objeto		;661d   ; que objeto es
	call pinta_pieza_en_mapa		;6620   ; lo pinta
L_6623:
	ld a,(066c4h)		;6623   ; quedan de la fila?
	cp 001h		;6626   ; el ultimo?
	jr nz,L_664F		;6628
	ld hl,(066b3h)		;662a   ; el siguiente
	inc hl			;662d
	jr L_65BD		;662e
saca_objeto:		; El dibujo del objeto
	ld a,(066beh)		;6630   ; el codigo
	and 03fh		;6633   ; seis bits
	add a,a			;6635   ; dos bytes cada uno
	ld c,a			;6636
	ld b,000h		;6637
	ld hl,06987h		;6639   ; la tabla
	add hl,bc			;663c   ; en la tabla
	ld e,(hl)			;663d
	inc hl			;663e
	ld d,(hl)			;663f
	ld a,(de)			;6640   ; el ancho
	ld (066b8h),a		;6641   ; lo guarda
	inc de			;6644
	ld a,(de)			;6645   ; el alto
	ld (066b7h),a		;6646   ; lo guarda
	inc de			;6649
	ld (066afh),de		;664a   ; y las fichas
	ret			;664e
L_664F:
	ld a,(066beh)		;664f   ; hacia abajo o a la derecha?
	bit 7,a		;6652   ; el bit 7
	jr nz,L_6669		;6654
	ld a,(066b7h)		;6656   ; hacia abajo: su alto
	ld c,a			;6659
	ld b,000h		;665a
	ld hl,(061e9h)		;665c   ; ancho mapa
	call multiplica		;665f   ; por el ancho del mapa
	push hl			;6662
	pop bc			;6663
	call repite_objeto		;6664   ; alto x ancho mas alla
	jr L_6623		;6667
L_6669:
	ld a,(066b8h)		;6669   ; a la derecha: su ancho
	ld c,a			;666c
	ld b,000h		;666d
	call repite_objeto		;666f   ; a la derecha
	jr L_6623		;6672
repite_objeto:		; Uno mas, BC fichas mas alla
	ld hl,(066abh)		;6674   ; variables montaje
	add hl,bc			;6677   ; el nuevo sitio
	ld (066abh),hl		;6678   ; el sitio
	call pinta_pieza_en_mapa		;667b   ; lo pinta
	ld a,(066c4h)		;667e   ; uno menos
	dec a			;6681
	ld (066c4h),a		;6682   ; los que faltan
	ret			;6685
suma_desplazamiento:		; DE = lo sumado hasta ahora
	ld hl,(065a6h)		;6686
	add hl,de			;6689
	ld (065a6h),hl		;668a   ; hasta el proximo
	ex de,hl			;668d
	ret			;668e
desplazamiento_largo:		; Apunta que vienen dos bytes
	ld a,001h		;668f
	ld (065a8h),a		;6691   ; dos bytes
	jp L_65F2		;6694
L_6697:
	ld a,(065a3h)		;6697   ; era la segunda lista?
	cp 001h		;669a   ; la segunda?
	ret z			;669c   ; si: acabado
	inc a			;669d
	ld (065a3h),a		;669e   ; no: a por la segunda
	ld hl,(066b3h)		;66a1   ; detras del 0xFF
	inc hl			;66a4
	ld (066b3h),hl		;66a5   ; la segunda lista
	jp L_65AD		;66a8

; ----------------------------------------------------------------------
; DATOS variables_montaje: Sitio, tramo, lista, alto y ancho, rumbo, veces que
;   faltan
;   0x66ab..0x66c5  (26 bytes)
DATA_variables_montaje:
	defb 000h,000h	; 66ab
	defb 000h,000h	; 66ad
	defb 000h,000h	; 66af
	defb 000h,000h	; 66b1
	defb 000h,000h	; 66b3
	defb 000h,000h	; 66b5
	defb 000h,000h	; 66b7
	defb 000h,001h	; 66b9
	defb 000h,000h	; 66bb
	defb 000h,000h	; 66bd
	defb 000h,000h	; 66bf
	defb 000h,000h	; 66c1
	defb 000h,000h	; 66c3

; ----------------------------------------------------------------------
; DATOS curvas_por_rumbo: Para cada uno de los ocho rumbos, la curva que lo
;   adelanta y la que lo atrasa
;   0x66c5..0x66d5  (16 bytes)
DATA_curvas_por_rumbo:
	defb 000h,003h	; 66c5
	defb 001h,013h	; 66c7
	defb 002h,012h	; 66c9
	defb 003h,011h	; 66cb
	defb 013h,010h	; 66cd
	defb 012h,000h	; 66cf
	defb 011h,001h	; 66d1
	defb 010h,002h	; 66d3

; ----------------------------------------------------------------------
; DATOS tramos: 26 tramos: donde esta su dibujo, desplazamiento de los dos
;   extremos y lados por los que se unen
;   0x66d5..0x6757  (130 bytes)
DATA_tramos:
	defb 057h,067h,034h,006h,031h	; 66d5
	defb 07dh,067h,050h,032h,012h	; 66da
	defb 09dh,067h,022h,000h,012h	; 66df
	defb 0bdh,067h,034h,006h,041h	; 66e4
	defb 0e3h,067h,014h,031h,032h	; 66e9
	defb 0f9h,067h,014h,030h,032h	; 66ee
	defb 00bh,068h,034h,010h,041h	; 66f3
	defb 01dh,068h,034h,011h,041h	; 66f8
	defb 033h,068h,014h,031h,032h	; 66fd
	defb 049h,068h,034h,011h,041h	; 6702
	defb 05fh,068h,010h,000h,012h	; 6707
	defb 067h,068h,000h,001h,031h	; 670c
	defb 06fh,068h,000h,000h,033h	; 6711
	defb 07dh,068h,000h,000h,033h	; 6716
	defb 08bh,068h,000h,000h,033h	; 671b
	defb 099h,068h,030h,033h,033h	; 6720
	defb 0beh,068h,000h,032h,031h	; 6725
	defb 0e4h,068h,034h,050h,041h	; 672a
	defb 004h,069h,024h,000h,032h	; 672f
	defb 024h,069h,000h,032h,032h	; 6734
	defb 0a8h,068h,034h,011h,041h	; 6739
	defb 04ah,069h,014h,031h,032h	; 673e
	defb 060h,069h,010h,000h,012h	; 6743
	defb 068h,069h,000h,000h,033h	; 6748
	defb 077h,069h,010h,000h,012h	; 674d
	defb 07fh,069h,010h,000h,012h	; 6752

; ----------------------------------------------------------------------
; DATOS dibujos_tramos: Ancho, alto y fichas de cada tramo
;   0x6757..0x6987  (560 bytes)
DATA_dibujos_tramos:
	defb 006h,006h,04ah,04ah,039h,000h,000h,000h,04ah,049h,021h,083h,000h,000h,04ah,02fh	; 6757  ..JJ9...JI!...J/
	defb 00dh,001h,001h,000h,047h,01dh,001h,001h,001h,013h,045h,00fh,001h,001h,087h,02bh	; 6767  ....G.....E....+
	defb 042h,001h,001h,001h,087h,041h,005h,006h,04ah,04ah,04ah,03bh,035h,049h,029h,01bh	; 6777  B....A..JJJ;5I).
	defb 011h,084h,01fh,083h,001h,001h,001h,000h,001h,001h,001h,001h,000h,000h,001h,080h	; 6787  ................
	defb 080h,000h,000h,000h,027h,03dh,005h,006h,034h,03ah,04ah,04ah,04ah,084h,010h,01ah	; 6797  ....'=..4:JJJ...
	defb 028h,048h,001h,001h,001h,085h,01eh,001h,001h,001h,001h,000h,084h,001h,001h,000h	; 67a7  (H..............
	defb 000h,03ch,026h,000h,000h,000h,006h,006h,000h,000h,000h,038h,04ah,04ah,000h,000h	; 67b7  .<&........8JJ..
	defb 085h,020h,048h,04ah,000h,001h,001h,00ch,02eh,04ah,012h,001h,001h,001h,01ch,046h	; 67c7  . HJ.....J.....F
	defb 02ah,081h,001h,001h,00eh,044h,040h,082h,001h,001h,086h,043h,004h,005h,033h,000h	; 67d7  *....D@....C..3.
	defb 000h,000h,015h,083h,000h,000h,000h,001h,001h,000h,000h,000h,087h,017h,000h,000h	; 67e7  ................
	defb 000h,031h,004h,004h,023h,000h,000h,000h,000h,001h,000h,000h,000h,000h,001h,000h	; 67f7  .1..#...........
	defb 000h,000h,000h,025h,004h,004h,000h,000h,000h,022h,000h,000h,001h,000h,000h,001h	; 6807  ...%....."......
	defb 000h,000h,024h,000h,000h,000h,004h,005h,000h,000h,000h,032h,000h,000h,085h,014h	; 6817  ..$........2....
	defb 000h,001h,001h,000h,016h,081h,000h,000h,030h,000h,000h,000h,004h,005h,039h,000h	; 6827  ........0.....9.
	defb 000h,000h,019h,083h,000h,000h,000h,001h,001h,000h,000h,000h,087h,013h,000h,000h	; 6837  ................
	defb 000h,02dh,004h,005h,000h,000h,000h,038h,000h,000h,085h,018h,000h,001h,001h,000h	; 6847  .-.....8........
	defb 012h,081h,000h,000h,02ch,000h,000h,000h,001h,006h,036h,084h,001h,001h,080h,03eh	; 6857  ....,.....6....>
	defb 006h,001h,042h,082h,001h,001h,086h,043h,00ch,001h,0e7h,009h,007h,005h,001h,001h	; 6867  ..B....C........
	defb 001h,001h,004h,006h,008h,0e6h,00ch,001h,0e7h,009h,007h,005h,002h,002h,002h,002h	; 6877  ................
	defb 004h,006h,008h,0e6h,00ch,001h,0e7h,009h,007h,005h,003h,003h,003h,003h,004h,006h	; 6887  ................
	defb 008h,0e6h,00dh,001h,000h,056h,054h,00bh,001h,001h,001h,001h,00ah,053h,055h,050h	; 6897  .....VT......SUP
	defb 052h,004h,005h,000h,000h,000h,0adh,000h,000h,085h,093h,000h,001h,001h,000h,099h	; 68a7  R...............
	defb 081h,000h,000h,0b9h,000h,000h,000h,006h,006h,0c2h,082h,001h,001h,086h,0c1h,0c5h	; 68b7  ................
	defb 08fh,001h,001h,085h,0abh,0c7h,09dh,001h,001h,001h,093h,04ah,0afh,08dh,001h,001h	; 68c7  ...........J....
	defb 000h,04ah,0c9h,0a1h,081h,000h,000h,04ah,04ah,0b9h,000h,000h,000h,005h,006h,000h	; 68d7  .J.....JJ.......
	defb 000h,000h,0a7h,0bdh,000h,000h,001h,085h,084h,000h,001h,001h,001h,001h,09fh,081h	; 68e7  ................
	defb 001h,001h,001h,0c9h,0a9h,09bh,091h,080h,04ah,04ah,04ah,0bbh,0b5h,005h,006h,0bch	; 68f7  ........JJJ.....
	defb 0a6h,000h,000h,000h,084h,083h,001h,000h,000h,001h,001h,001h,001h,000h,001h,001h	; 6907  ................
	defb 001h,087h,09eh,080h,090h,09ah,0a8h,0c8h,0b4h,0bah,04ah,04ah,04ah,006h,006h,0c0h	; 6917  ..........JJJ...
	defb 082h,001h,001h,086h,0c3h,0aah,083h,001h,001h,08eh,0c4h,092h,001h,001h,001h,09ch	; 6927  ................
	defb 0c6h,000h,001h,001h,08ch,0aeh,04ah,000h,000h,087h,0a0h,0c8h,04ah,000h,000h,000h	; 6937  ......J.....J...
	defb 0b8h,04ah,04ah,004h,005h,0ach,000h,000h,000h,092h,083h,000h,000h,000h,001h,001h	; 6947  .JJ.............
	defb 000h,000h,000h,087h,098h,000h,000h,000h,0b8h,001h,006h,0beh,084h,001h,001h,080h	; 6957  ................
	defb 0b6h,00dh,001h,000h,0d6h,0d4h,08bh,082h,001h,001h,086h,08ah,0d3h,0d5h,0d0h,0d2h	; 6967  ................
	defb 001h,006h,034h,084h,001h,001h,080h,03ch,001h,006h,0bch,084h,001h,001h,080h,0b4h	; 6977  ..4....<........

; ----------------------------------------------------------------------
; DATOS indice_objetos: Donde esta cada objeto
;   0x6987..0x6a07  (128 bytes)
DATA_indice_objetos:
	defw 06a07h,06a0dh,06a0dh,06a17h,06a1fh,06a23h,06a27h,06a2bh	; 6987
	defw 06a2eh,06a31h,06a34h,06a37h,06a3dh,06a44h,06a49h,06a4eh	; 6997
	defw 06a53h,06a59h,06a5fh,06a65h,06a6bh,06a70h,06a73h,06a76h	; 69a7
	defw 06a79h,06a7fh,06a82h,06a86h,06a8dh,06a91h,06a95h,06a99h	; 69b7
	defw 06aa7h,06a9dh,06aa1h,06aa4h,06ac1h,06ac4h,06ac7h,06acah	; 69c7
	defw 06acdh,06ad0h,06ad3h,06ad6h,06ad9h,06adch,06adfh,06ae3h	; 69d7
	defw 06ae9h,06af3h,06afdh,06b00h,06b03h,06b06h,06b09h,06b0ch	; 69e7
	defw 06b0fh,06b12h,06b16h,06b19h,06b1ch,06b1fh,06b22h,06b26h	; 69f7

; ----------------------------------------------------------------------
; DATOS dibujos_objetos: Ancho, alto y fichas
;   0x6a07..0x6b29  (290 bytes)
DATA_dibujos_objetos:
	defb 001h,004h,02dh,02eh,02fh,030h,004h,002h,012h,013h,014h,015h,016h,017h,018h,019h	; 6a07  ..-./0..........
	defb 006h,001h,01dh,01dh,01dh,01dh,01dh,01dh,002h,001h,080h,081h,002h,001h,07ah,07ch	; 6a17  ..............z|
	defb 001h,002h,081h,080h,001h,001h,003h,001h,001h,082h,001h,001h,083h,001h,001h,085h	; 6a27  ................
	defb 002h,002h,071h,071h,071h,085h,005h,001h,086h,087h,088h,089h,075h,003h,001h,08ah	; 6a37  ..qqq.......u...
	defb 08bh,075h,003h,001h,08ch,08dh,075h,003h,001h,08eh,08fh,075h,004h,001h,0a2h,0a3h	; 6a47  .u....u....u....
	defb 0a4h,075h,004h,001h,0a6h,0a7h,0a8h,075h,004h,001h,0a9h,0aah,0abh,075h,002h,002h	; 6a57  .u.....u.....u..
	defb 090h,091h,092h,093h,003h,001h,094h,095h,096h,001h,001h,097h,001h,001h,072h,001h	; 6a67  ..............r.
	defb 001h,07fh,002h,002h,0f3h,0f4h,073h,074h,001h,001h,0feh,002h,001h,077h,079h,005h	; 6a77  ......st.....wy.
	defb 001h,003h,00dh,00ch,0ach,00eh,002h,001h,0f7h,0f9h,002h,001h,079h,078h,002h,001h	; 6a87  ............yx..
	defb 00ch,00eh,002h,001h,0f9h,0f8h,002h,001h,0a5h,075h,001h,001h,079h,001h,001h,07eh	; 6a97  .........u..y..~
	defb 006h,004h,0f3h,072h,072h,072h,072h,0f4h,003h,071h,071h,071h,071h,0f6h,003h,071h	; 6aa7  ...rrrr..qqqq..q
	defb 071h,071h,071h,0f6h,073h,0f2h,0f2h,0f2h,0f2h,074h,001h,001h,024h,001h,001h,0f2h	; 6ab7  qqq.s....t..$...
	defb 001h,001h,0f3h,001h,001h,0f4h,001h,001h,0f6h,001h,001h,073h,001h,001h,074h,001h	; 6ac7  ...........s..t.
	defb 001h,0ach,001h,001h,071h,001h,001h,000h,002h,001h,00dh,00ch,004h,001h,0ach,00ch	; 6ad7  ....q...........
	defb 00eh,0f6h,004h,002h,072h,072h,072h,0f4h,079h,079h,078h,0f6h,004h,002h,0f9h,0f9h	; 6ae7  ....rrr.yyx.....
	defb 0f8h,0f6h,0f2h,0f2h,0f2h,074h,001h,001h,00fh,001h,001h,00ch,001h,001h,00dh,001h	; 6af7  .....t..........
	defb 001h,00eh,001h,001h,001h,001h,001h,0ffh,001h,001h,003h,002h,001h,0a9h,075h,001h	; 6b07  ..............u.
	defb 001h,0f7h,001h,001h,0f8h,001h,001h,077h,001h,001h,078h,002h,001h,089h,075h,001h	; 6b17  .......w..x...u.
	defb 001h,0f9h	; 6b27

; ----------------------------------------------------------------------
; DATOS circuito_jarama: Controles de paso (X, Y en fichas, uno por linea),
;   cuantos son, tres datos para el plano, alto, ancho, donde empieza el
;   primer tramo, correccion de la salida, los tramos y las dos listas de
;   objetos
;   0x6b29..0x6c78  (335 bytes)
DATA_circuito_jarama:
	defb 007h,001h,013h,01dh,029h,017h,02dh,05dh,015h,03eh,01eh,05eh,006h,003h,008h,007h	; 6b29  ....).-].>.^....
	defb 065h,039h,096h,00fh,00eh,017h,08ch,009h,08dh,003h,00eh,08ch,012h,00fh,08bh,01dh	; 6b39  e9..............
	defb 000h,001h,002h,0a9h,008h,023h,033h,0b5h,005h,025h,020h,030h,0b4h,001h,031h,012h	; 6b49  .....#3..% 0..1.
	defb 095h,00ah,004h,001h,002h,023h,033h,0b5h,00bh,025h,020h,030h,0b4h,013h,0b4h,000h	; 6b59  .....#3..% 0....
	defb 026h,023h,0abh,010h,033h,032h,011h,010h,08bh,00ch,003h,089h,002h,022h,039h,011h	; 6b69  &#..32......."9.
	defb 094h,003h,007h,022h,021h,0a8h,001h,020h,030h,0b4h,004h,026h,0a9h,008h,023h,033h	; 6b79  ..."!.. 0..&..#3
	defb 032h,0b6h,008h,011h,094h,00ah,010h,08bh,00bh,0ffh,0b2h,004h,080h,0d1h,001h,0b2h	; 6b89  2...............
	defb 003h,03ah,072h,003h,080h,07ch,005h,072h,002h,001h,072h,003h,037h,072h,003h,038h	; 6b99  .:r..|.r..r.7r.8
	defb 072h,002h,038h,0a2h,002h,054h,06fh,01eh,038h,0bfh,003h,080h,001h,004h,0a2h,003h	; 6ba9  r.8..To.8.......
	defb 080h,0adh,002h,0ffh,00ah,03dh,019h,080h,05bh,001h,02dh,001h,032h,001h,037h,001h	; 6bb9  .....=..[.-.2.7.
	defb 037h,03ah,023h,035h,017h,004h,013h,035h,014h,002h,036h,070h,001h,06dh,013h,081h	; 6bc9  7:#5...5..6p.m..
	defb 015h,03ah,036h,071h,012h,046h,008h,05bh,00dh,024h,001h,010h,03eh,080h,007h,001h	; 6bd9  .:6q.F.[.$..>...
	defb 008h,014h,020h,010h,002h,03ah,015h,005h,036h,051h,001h,00dh,036h,02ah,019h,039h	; 6be9  .. ..:..6Q..6*.9
	defb 037h,001h,036h,001h,019h,036h,037h,003h,019h,035h,02dh,002h,017h,002h,008h,02ah	; 6bf9  7.6..67..5-....*
	defb 019h,00ah,017h,004h,019h,034h,017h,004h,008h,02bh,023h,00ah,017h,003h,022h,00ch	; 6c09  .....4...+#...".
	defb 009h,017h,036h,013h,023h,001h,017h,001h,009h,09ah,011h,07ah,013h,0a8h,014h,001h	; 6c19  ..6.#......z....
	defb 000h,01ah,000h,007h,013h,018h,00ah,080h,016h,001h,021h,0f2h,03fh,011h,00dh,01eh	; 6c29  ..........!.?...
	defb 004h,080h,015h,001h,004h,079h,014h,0e9h,00dh,006h,03ch,01dh,02ah,003h,03fh,02ah	; 6c39  .....y....<.*.?*
	defb 03bh,00dh,020h,008h,002h,03ah,036h,030h,00ah,01fh,036h,03ch,008h,03ah,010h,02bh	; 6c49  ;. ..:60..6<.:.+
	defb 036h,00fh,039h,083h,00eh,006h,039h,093h,00fh,0a0h,008h,050h,00fh,008h,00bh,080h	; 6c59  6.9...9....P....
	defb 040h,001h,013h,027h,015h,002h,036h,049h,00ch,022h,006h,080h,077h,001h,0ffh	; 6c69  @..'..6I."..w..

; ----------------------------------------------------------------------
; DATOS circuito_jerez: Lo mismo
;   0x6c78..0x6dbc  (324 bytes)
DATA_circuito_jerez:
	defb 03dh,006h,03dh,029h,00bh,03bh,00eh,017h,011h,005h,021h,035h,006h,003h,004h,007h	; 6c78  =.=).;....!5....
	defb 045h,044h,06ah,00dh,012h,017h,08ch,00dh,08dh,003h,00eh,08ch,014h,00fh,08bh,002h	; 6c88  EDj.............
	defb 000h,088h,001h,001h,08ah,00dh,002h,023h,033h,0b5h,009h,025h,020h,0abh,006h,030h	; 6c98  .......#3..% ..0
	defb 031h,019h,002h,0a9h,002h,023h,0abh,00bh,033h,032h,0b6h,00ah,038h,021h,0a8h,002h	; 6ca8  1....#..32..8!..
	defb 024h,032h,0b6h,013h,011h,010h,000h,005h,095h,005h,013h,08bh,010h,003h,022h,021h	; 6cb8  $2............"!
	defb 024h,032h,011h,094h,001h,010h,000h,088h,00ah,001h,002h,0a9h,006h,023h,0abh,020h	; 6cc8  $2...........#. 
	defb 030h,031h,012h,013h,0ffh,05eh,025h,080h,0a2h,003h,074h,023h,037h,046h,00bh,080h	; 6cd8  01...^%...t#7F..
	defb 0f5h,003h,0bfh,002h,080h,023h,001h,0bfh,002h,0cch,0ffh,014h,06ch,015h,043h,036h	; 6ce8  .....#......l.C6
	defb 001h,00fh,041h,018h,02dh,008h,002h,009h,004h,00ah,002h,009h,043h,015h,047h,010h	; 6cf8  ..A.-.......C.G.
	defb 059h,036h,00bh,008h,016h,00dh,010h,036h,022h,011h,041h,00ah,012h,010h,04eh,012h	; 6d08  Y6.....6".A...N.
	defb 00ch,022h,056h,00ah,019h,015h,002h,036h,019h,01ah,002h,008h,018h,00ah,051h,03eh	; 6d18  ."V....6......Q>
	defb 0e3h,011h,018h,019h,01ch,032h,001h,036h,001h,015h,001h,001h,01ah,023h,027h,036h	; 6d28  .....2.6.....#'6
	defb 001h,02dh,001h,00ah,041h,015h,003h,00ch,047h,008h,005h,00dh,07dh,008h,00fh,036h	; 6d38  .-..A...G...}..6
	defb 003h,013h,01ch,008h,06bh,021h,01dh,001h,034h,015h,054h,013h,01eh,036h,08bh,039h	; 6d48  ....k!..4.T..6.9
	defb 023h,036h,048h,009h,024h,014h,01dh,03ah,02eh,036h,01ch,036h,0edh,03ah,007h,013h	; 6d58  #6H.$..:.6.6.:..
	defb 09eh,036h,027h,013h,01fh,021h,01dh,001h,014h,008h,0c0h,03ah,007h,008h,036h,036h	; 6d68  .6'..!.....:..66
	defb 087h,01ch,053h,013h,01ah,03fh,038h,019h,00bh,02dh,001h,006h,022h,018h,009h,036h	; 6d78  ..S..?8..-.."..6
	defb 018h,017h,001h,015h,001h,00ah,033h,00eh,024h,006h,00dh,008h,042h,008h,039h,020h	; 6d88  ......3.$...B.9 
	defb 00ah,00ch,023h,006h,015h,002h,00dh,00eh,013h,036h,00ch,036h,03ah,00bh,06fh,00bh	; 6d98  ..#......6.6:.o.
	defb 00fh,00fh,006h,006h,027h,014h,012h,013h,003h,008h,037h,036h,007h,014h,002h,004h	; 6da8  ....'.....76....
	defb 00ah,012h,091h,0ffh	; 6db8

; ----------------------------------------------------------------------
; DATOS circuito_rijeka: Lo mismo
;   0x6dbc..0x6ee9  (301 bytes)
DATA_circuito_rijeka:
	defb 032h,007h,005h,04ah,002h,003h,012h,007h,064h,03ah,075h,012h,00bh,017h,08ch,006h	; 6dbc  2..J....d:u.....
	defb 08dh,003h,00eh,08ch,012h,00fh,08bh,002h,000h,005h,013h,003h,089h,007h,006h,010h	; 6dcc  ................
	defb 000h,088h,005h,001h,002h,0a9h,001h,027h,031h,012h,095h,004h,013h,08bh,001h,003h	; 6ddc  .......'1.......
	defb 089h,001h,022h,0aah,017h,021h,0a8h,003h,020h,033h,0b5h,001h,032h,038h,021h,0a8h	; 6dec  .."..!.. 3..28!.
	defb 001h,020h,030h,0b4h,009h,026h,023h,033h,025h,0a8h,003h,020h,030h,0b4h,003h,026h	; 6dfc  . 0..&#3%.. 0..&
	defb 023h,033h,025h,0a8h,004h,020h,030h,0b4h,00fh,031h,096h,002h,012h,095h,001h,013h	; 6e0c  #3%.. 0..1......
	defb 003h,006h,010h,0ffh,0b2h,002h,080h,0abh,004h,0b2h,002h,039h,0b2h,002h,039h,05bh	; 6e1c  ...........9..9[
	defb 01ch,080h,0fch,006h,0a2h,004h,001h,06fh,01ch,00fh,0a4h,004h,080h,024h,003h,0a4h	; 6e2c  .......o.....$..
	defb 004h,03ah,0a4h,004h,03ah,0a4h,004h,03ah,0bfh,003h,041h,0a2h,003h,03ah,0bfh,004h	; 6e3c  .:..:..:..A..:..
	defb 080h,0c2h,001h,0ffh,012h,05dh,011h,00bh,00eh,07bh,00fh,080h,005h,001h,00dh,052h	; 6e4c  .....]...{.....R
	defb 015h,076h,036h,01ch,036h,033h,00ah,019h,00eh,01eh,00ah,095h,008h,02bh,008h,030h	; 6e5c  .v6.63.......+.0
	defb 00dh,079h,019h,00bh,037h,002h,009h,025h,019h,012h,02dh,002h,017h,001h,036h,001h	; 6e6c  .y..7..%..-...6.
	defb 009h,022h,009h,00ah,019h,009h,017h,003h,00ch,01eh,023h,019h,032h,001h,017h,001h	; 6e7c  ."........#.2...
	defb 036h,004h,02dh,035h,020h,009h,001h,03bh,015h,02ch,013h,03ah,021h,080h,093h,001h	; 6e8c  6.-5 ..;.,.:!...
	defb 009h,00ah,009h,03bh,039h,076h,00bh,091h,039h,08ah,008h,026h,036h,056h,036h,098h	; 6e9c  ...;9v..9..&6V6.
	defb 036h,04ch,036h,098h,00ah,039h,030h,01ah,026h,02ah,03ch,001h,00fh,0d6h,00bh,047h	; 6eac  6L6..90.&*<....G
	defb 018h,0e0h,013h,074h,00dh,080h,07fh,002h,029h,080h,02dh,001h,03ah,001h,03fh,048h	; 6ebc  ...t....).-.:.?H
	defb 031h,001h,029h,039h,021h,02fh,021h,076h,008h,029h,036h,086h,039h,03ch,019h,036h	; 6ecc  1.)9!/!v.)6.9<.6
	defb 014h,001h,014h,039h,017h,003h,015h,038h,017h,001h,008h,02fh,0ffh	; 6edc  ...9...8.../.

; ----------------------------------------------------------------------
; DATOS circuito_assen: Lo mismo
;   0x6ee9..0x7014  (299 bytes)
DATA_circuito_assen:
	defb 00bh,001h,028h,01ch,00bh,019h,022h,04ch,01ah,069h,005h,002h,010h,007h,071h,033h	; 6ee9  ..(..."L.i....q3
	defb 05dh,009h,009h,017h,08ch,004h,08dh,003h,00eh,08ch,001h,00fh,08bh,018h,000h,088h	; 6ef9  ]...............
	defb 004h,001h,08ah,017h,002h,0a9h,004h,023h,0abh,00dh,033h,032h,011h,007h,022h,021h	; 6f09  .......#..32.."!
	defb 024h,032h,011h,007h,089h,001h,022h,021h,020h,030h,0b4h,001h,026h,023h,0abh,007h	; 6f19  $2...."! 0..&#..
	defb 030h,0b4h,00ah,026h,0a9h,008h,023h,033h,0b5h,00bh,025h,020h,030h,026h,0a9h,003h	; 6f29  0..&..#3..% 0&..
	defb 023h,033h,032h,0b6h,005h,011h,094h,009h,010h,08bh,002h,000h,088h,006h,005h,013h	; 6f39  #32.............
	defb 08bh,009h,003h,089h,003h,006h,010h,08bh,003h,003h,006h,010h,0ffh,0a2h,003h,080h	; 6f49  ................
	defb 097h,002h,05eh,015h,033h,068h,015h,002h,0b2h,002h,080h,08ch,002h,0bfh,002h,080h	; 6f59  ..^.3h..........
	defb 0a1h,001h,05eh,007h,080h,00bh,001h,0ffh,003h,077h,009h,02ah,008h,058h,009h,00ch	; 6f69  ..^......w.*.X..
	defb 013h,06eh,036h,013h,008h,00fh,009h,006h,036h,023h,00ch,018h,00eh,01ch,008h,048h	; 6f79  .n6.....6#.....H
	defb 00ah,080h,032h,001h,00dh,099h,008h,022h,00eh,0bfh,008h,00dh,008h,011h,00eh,013h	; 6f89  ..2...."........
	defb 019h,00eh,037h,001h,019h,031h,014h,033h,008h,013h,00bh,06ch,008h,003h,00ah,0cch	; 6f99  ..7..1.3...l....
	defb 008h,016h,00dh,002h,02ah,00bh,005h,06dh,022h,02ah,008h,00bh,022h,033h,01dh,001h	; 6fa9  ....*..m"*.."3..
	defb 00ah,0d4h,03fh,085h,03fh,040h,00ah,007h,008h,054h,008h,007h,009h,03fh,008h,054h	; 6fb9  ..?.?@...T...?.T
	defb 00dh,009h,008h,093h,004h,03eh,008h,00ah,00ch,08bh,004h,007h,009h,061h,004h,03bh	; 6fc9  .....>.......a.;
	defb 00eh,08ah,012h,080h,0b8h,002h,00ch,013h,013h,01fh,021h,080h,042h,001h,009h,065h	; 6fd9  ..........!.B..e
	defb 004h,00ah,036h,03ah,009h,021h,00ah,065h,004h,009h,032h,009h,036h,033h,00fh,007h	; 6fe9  ..6:.!.e..2.63..
	defb 004h,055h,036h,03eh,00ah,0efh,00eh,047h,014h,066h,015h,0a2h,036h,032h,036h,032h	; 6ff9  .U6>...G.f..6262
	defb 017h,001h,036h,031h,017h,001h,006h,045h,006h,000h,0ffh	; 7009  ..61...E...

; ----------------------------------------------------------------------
; DATOS circuito_nurburgring: Lo mismo
;   0x7014..0x7134  (288 bytes)
DATA_circuito_nurburgring:
	defb 00dh,001h,001h,003h,008h,008h,063h,03ah,03eh,014h,00bh,017h,08ch,006h,08dh,003h	; 7014  ......c:>.......
	defb 00eh,08ch,013h,00fh,00bh,000h,005h,013h,003h,089h,005h,022h,0aah,003h,021h,024h	; 7024  ..........."..!$
	defb 032h,011h,010h,000h,005h,095h,003h,013h,08bh,011h,000h,001h,002h,023h,0abh,00fh	; 7034  2............#..
	defb 030h,0b4h,002h,031h,019h,002h,027h,0b4h,004h,031h,012h,004h,001h,002h,023h,0abh	; 7044  0..1..'..1....#.
	defb 01dh,033h,0b5h,008h,025h,020h,033h,0b5h,004h,032h,0b6h,002h,011h,010h,0ffh,046h	; 7054  .3..% 3..2.....F
	defb 00ah,080h,018h,002h,046h,00ah,003h,072h,003h,080h,06ch,005h,072h,002h,001h,0a2h	; 7064  ....F..r..l.r...
	defb 002h,080h,0f7h,005h,05bh,01dh,029h,0a2h,004h,001h,06fh,01dh,00fh,0a4h,004h,080h	; 7074  ....[.)...o.....
	defb 00ch,004h,0bfh,003h,080h,03eh,002h,0bfh,002h,049h,0ffh,036h,045h,036h,038h,008h	; 7084  .....>...I.6E68.
	defb 001h,014h,009h,036h,02fh,008h,001h,009h,00ch,014h,02ch,009h,00fh,032h,02bh,036h	; 7094  ...6/.....,..2+6
	defb 001h,036h,00fh,036h,02ah,017h,001h,009h,00fh,036h,06ch,006h,032h,036h,009h,015h	; 70a4  .6.6*....6l.26..
	defb 008h,00dh,0e8h,036h,029h,008h,0bfh,006h,063h,008h,04ch,00eh,0adh,013h,0afh,036h	; 70b4  ...6)...c.L....6
	defb 002h,021h,025h,013h,015h,015h,001h,008h,066h,006h,039h,036h,030h,008h,043h,008h	; 70c4  .!%.....f.960.C.
	defb 009h,008h,010h,014h,049h,013h,002h,010h,02bh,00fh,02eh,00ch,060h,015h,074h,036h	; 70d4  ....I...+...`.t6
	defb 002h,013h,027h,00dh,060h,020h,003h,002h,03bh,008h,012h,011h,017h,036h,04ah,036h	; 70e4  ..'.` ..;....6J6
	defb 06ch,008h,01bh,015h,020h,00eh,074h,008h,054h,036h,093h,009h,055h,039h,05fh,006h	; 70f4  l... .t.T6..U9_.
	defb 089h,027h,02bh,026h,027h,03ch,001h,000h,0edh,000h,007h,006h,015h,006h,080h,022h	; 7104  .'+&'<........."
	defb 001h,000h,058h,000h,007h,021h,085h,021h,073h,013h,07ch,012h,066h,015h,0aeh,036h	; 7114  ..X..!.!s.|.f..6
	defb 009h,011h,071h,036h,0a6h,029h,025h,03ah,001h,02ah,012h,039h,06eh,039h,0a7h,0ffh	; 7124  ..q6.)%:.*.9n9..

; ----------------------------------------------------------------------
; DATOS circuito_brno: Lo mismo
;   0x7134..0x7252  (286 bytes)
DATA_circuito_brno:
	defb 031h,03ah,01dh,036h,021h,05ch,003h,003h,008h,008h,064h,03ah,07ah,007h,00dh,017h	; 7134  1:.6!\....d:z...
	defb 08ch,008h,08dh,003h,00eh,08ch,00bh,00fh,000h,001h,002h,023h,0abh,005h,030h,0b4h	; 7144  ...........#..0.
	defb 00eh,031h,019h,002h,0a9h,00dh,023h,0abh,005h,033h,032h,011h,010h,003h,089h,001h	; 7154  .1....#..32.....
	defb 022h,021h,020h,0abh,00fh,030h,031h,019h,08ah,005h,002h,023h,033h,0b5h,00bh,032h	; 7164  "! ..01....#3..2
	defb 011h,010h,08bh,00bh,003h,022h,039h,011h,010h,08bh,01ah,003h,022h,039h,011h,010h	; 7174  ....."9....."9..
	defb 0ffh,075h,00ah,080h,050h,002h,0a2h,002h,080h,00bh,002h,06fh,00dh,039h,0bfh,002h	; 7184  .u..P......o.9..
	defb 080h,0f3h,002h,046h,004h,080h,044h,002h,048h,003h,007h,046h,003h,080h,047h,004h	; 7194  ...F..D.H..F..G.
	defb 0ffh,010h,077h,008h,00dh,008h,076h,036h,075h,009h,030h,009h,00ah,022h,061h,012h	; 71a4  ..w...v6u.0.."a.
	defb 080h,035h,001h,008h,0e2h,015h,0b1h,039h,009h,036h,031h,036h,001h,023h,039h,036h	; 71b4  .5.....9.616.#96
	defb 001h,00dh,046h,00bh,0b2h,008h,06bh,03fh,0d0h,02ah,00fh,009h,06fh,036h,003h,00ah	; 71c4  ..F...k?.*..o6..
	defb 012h,036h,02ah,009h,001h,036h,013h,036h,03ch,004h,00ah,021h,00eh,009h,00fh,00eh	; 71d4  .6*..6.6<..!....
	defb 04eh,004h,00bh,004h,0b1h,014h,0d8h,00dh,036h,00ah,046h,015h,08eh,037h,001h,023h	; 71e4  N.......6.F..7.#
	defb 039h,036h,001h,00ah,039h,008h,01ah,036h,00ch,006h,02ch,008h,02ah,019h,01ch,036h	; 71f4  96..9..6..,.*..6
	defb 001h,037h,001h,021h,024h,009h,00ch,019h,007h,02bh,001h,032h,000h,02dh,001h,032h	; 7204  .7.!$....+.2.-.2
	defb 001h,014h,037h,017h,003h,00ah,01ch,006h,043h,00ah,0efh,00fh,02ah,00ch,01bh,00ah	; 7214  ..7.....C...*...
	defb 0a3h,036h,05dh,00ah,048h,010h,034h,00bh,092h,013h,080h,005h,001h,00ch,00eh,036h	; 7224  .6].H.4........6
	defb 02eh,015h,039h,018h,080h,022h,001h,00eh,054h,020h,028h,001h,03bh,00eh,048h,00dh	; 7234  ..9.."..T (.;.H.
	defb 09fh,032h,0a8h,037h,001h,036h,038h,023h,001h,032h,001h,015h,03bh,0ffh	; 7244  .2.7.68#.2..;.

; ----------------------------------------------------------------------
; DATOS variables_plano: Margen, posicion, media de los puntos del plano y la
;   descripcion del circuito
;   0x7252..0x725f  (13 bytes)
DATA_variables_plano:
	defb 005h	; 7252
	defb 011h	; 7253
	defb 003h	; 7254
	defb 002h	; 7255
	defb 00fh	; 7256
	defb 000h	; 7257
	defb 000h	; 7258
	defb 000h	; 7259
	defb 000h	; 725a
	defb 000h	; 725b
	defb 000h	; 725c
	defb 000h	; 725d
	defb 000h	; 725e

; ======================================================================
; CODIGO 0x725f..0x73de  (383 bytes)
; ======================================================================


pinta_plano:		; El plano del circuito: dos puntos por ficha de asfalto, en el bufer 0x4000, y de ahi a la pantalla
	ld bc,00d10h		;725f   ; 3.344 bytes
	ld hl,04000h		;7262   ; el bufer
	xor a			;7265   ; el bufer, limpio
	ld (hl),a			;7266
	ld de,04001h		;7267   ; el siguiente byte
	ldir		;726a
	xor a			;726c
	ld (0725ch),a		;726d   ; no ha encontrado la primera ficha
	ld a,016h		;7270   ; 22 filas de color
	ld (072bdh),a		;7272   ; para 0x742E
	ld hl,(0725ah)		;7275   ; la descripcion del mapa
	push hl			;7278
	ld a,(hl)			;7279   ; el alto
	ld (061ebh),a		;727a   ; alto mapa
	ld b,a			;727d   ; y para el bucle
	inc hl			;727e
	ld a,(hl)			;727f   ; el ancho
	ld (061e9h),a		;7280   ; ancho mapa
	pop hl			;7283
	dec hl			;7284   ; los tres bytes de delante
	ld a,(hl)			;7285   ; 0x7253
	ld (07253h),a		;7286   ; donde empieza en vertical
	dec hl			;7289
	ld a,(hl)			;728a   ; 0x7252
	ld (07252h),a		;728b   ; donde empieza en horizontal
	dec hl			;728e
	ld a,(hl)			;728f   ; 0x7254
	ld (07254h),a		;7290   ; y cada cuantas filas del mapa se baja una linea en vez de dos
	ld a,b			;7293   ; el alto
	cp 045h		;7294   ; un circuito de 69 filas (Jerez)...
	jr nz,L_729D		;7296
	ld a,010h		;7298   ; se queda en 16 filas de color
	ld (072bdh),a		;729a   ; cambia la instruccion de 0x72BC
L_729D:
	ld a,020h		;729d   ; este 32 no sirve: 0x72B1 lo pisa
	ld (07258h),a		;729f
	ld a,(07252h)		;72a2   ; variables plano
	ld (07259h),a		;72a5   ; la columna de cada fila
	ld a,(07254h)		;72a8   ; el mismo dato, como contador
	ld (07255h),a		;72ab   ; lo que falta para eso
	ld a,(07253h)		;72ae   ; la linea del margen
	ld (07258h),a		;72b1   ; la fila
	ld a,0c3h		;72b4   ; un 0xC3 que no se usa
	ld hl,00108h		;72b6
	ld (0cfa1h),hl		;72b9   ; donde va el nombre, que tampoco: 0x7339 lo cambia
	ld b,016h		;72bc   ; 22, aunque se cambia enseguida
	ld hl,(061e9h)		;72be   ; la segunda fila del mapa
	ld bc,0e5a9h		;72c1   ; el mapa
	add hl,bc			;72c4   ; en el mapa
	ld d,h			;72c5
	ld e,l			;72c6
	ld a,(061ebh)		;72c7   ; alto mapa
	dec a			;72ca   ; sin la primera ni la ultima
	dec a			;72cb
	ld b,a			;72cc
L_72CD:
	push bc			;72cd
	and a			;72ce   ; vuelve a la columna del margen
	ld a,(07252h)		;72cf   ; variables plano
	ld (07259h),a		;72d2   ; columna del margen
	ld a,(07258h)		;72d5   ; la fila siguiente
	inc a			;72d8
	ld b,a			;72d9
	ld a,(07255h)		;72da   ; toca bajar solo una?
	dec a			;72dd
	cp 000h		;72de   ; se acabo la cuenta?
	jr z,L_72E8		;72e0   ; si
	inc b			;72e2   ; no: dos lineas
	ld (07255h),a		;72e3   ; una fila menos
	jr L_72EE		;72e6
L_72E8:
	ld a,(07254h)		;72e8   ; vuelve a contar
	ld (07255h),a		;72eb   ; empieza otra cuenta
L_72EE:
	ld a,b			;72ee
	ld (07258h),a		;72ef   ; la linea
	ld a,(061e9h)		;72f2   ; las fichas de la fila
	ld b,a			;72f5
L_72F6:
	push bc			;72f6
	ld a,(hl)			;72f7   ; la ficha
	ld (07257h),a		;72f8   ; para pintarla
	cp 012h		;72fb   ; de 0x12 a 0x26: asfalto
	jr c,L_7304		;72fd
	cp 027h		;72ff   ; hasta 0x26
	call c,punto_del_plano		;7301
L_7304:
	cp 02dh		;7304   ; de 0x2D a 0x45: bordillos y raya
	jr nc,L_730A		;7306
	jr L_730F		;7308
L_730A:
	cp 046h		;730a   ; hasta 0x45
	call c,punto_del_plano		;730c
L_730F:
	cp 09ah		;730f   ; de 0x9A a 0xC2: las reflejadas
	jr nc,L_7315		;7311
	jr L_731A		;7313
L_7315:
	cp 0c3h		;7315
	call c,punto_del_plano		;7317   ; pinta sus puntos
L_731A:
	and a			;731a
	ld a,(07259h)		;731b   ; dos puntos a la derecha
	inc a			;731e
	inc a			;731f
	ld (07259h),a		;7320   ; la columna
	inc hl			;7323   ; la ficha siguiente
	pop bc			;7324
	djnz L_72F6		;7325
	push de			;7327   ; el principio de la fila
	pop hl			;7328
	ld bc,(061e9h)		;7329   ; mas el ancho
	add hl,bc			;732d   ; la fila siguiente del mapa
	ld d,h			;732e
	ld e,l			;732f
	pop bc			;7330
	djnz L_72CD		;7331   ; la fila siguiente
	call apaga_pantalla		;7333   ; apaga la pantalla
	ld hl,00000h		;7336   ; arriba a la izquierda
	ld (0cfa1h),hl		;7339   ; p1
	ld hl,04000h		;733c   ; desde el bufer
	ld (0cfa3h),hl		;733f   ; p2
	ld hl,(061e9h)		;7342   ; ancho mapa
	srl l		;7345
	srl l		;7347   ; el ancho entre cuatro, que no se usa
	ld hl,00013h		;7349   ; 19 bytes de ancho
	ld (0cfabh),hl		;734c   ; p6
	ld hl,(07258h)		;734f   ; y las lineas que haya
	xor a			;7352
	ld h,a			;7353
	ld (0cfa9h),hl		;7354   ; p5
	call pinta_puntos		;7357   ; a la pantalla
	ld hl,(0725dh)		;735a   ; la linea de salida: donde salio el primer punto del contorno
	srl h		;735d
	ld (0cfa1h),hl		;735f   ; p1
	ld hl,073f8h		;7362   ; rayada
	ld (0cfa3h),hl		;7365   ; p2
	ld hl,00008h		;7368   ; ocho lineas
	ld (0cfa9h),hl		;736b   ; p5
	ld hl,00001h		;736e   ; un byte
	ld (0cfabh),hl		;7371   ; p6
	call pinta_puntos		;7374   ; en su sitio
	ld bc,00d10h		;7377   ; borra otra vez el bufer
	ld hl,04000h		;737a   ; desde el principio
	ld a,(07256h)		;737d   ; con lo que haya en 0x7256
	ld (hl),a			;7380   ; el primer byte
	ld de,04001h		;7381
	ldir		;7384
	call borra_colores_plano		;7386   ; los colores, a cero: los pone el decorado
	call enciende_pantalla		;7389   ; enciende la pantalla
	ret			;738c
punto_del_plano:		; Pinta la ficha de 0x7257 si es de asfalto
	push hl			;738d   ; guarda por donde iba
	push de			;738e
	ld a,(07257h)		;738f   ; la ficha
	cp 025h		;7392   ; 0x25 y 0x26, la linea de meta:
	jr z,$+79		;7394   ; apunta el sitio, por 0x73E3
	cp 026h		;7396   ; o 0x26
	jr z,$+75		;7398
	res 7,a		;739a   ; sin mirar si va del reves
	cp 032h		;739c   ; 0x31 y 0x32 no cuentan
	jr z,L_73DB		;739e
	cp 031h		;73a0   ; 0x31
	jr z,L_73DB		;73a2
L_73A4:
	ld a,(07258h)		;73a4   ; la linea
	ld b,a			;73a7
	ld a,(07259h)		;73a8   ; la columna
	ld c,a			;73ab
	call pon_punto		;73ac   ; un punto
	ld a,(07259h)		;73af   ; la columna
	inc a			;73b2   ; el de su derecha
	ld c,a			;73b3
	ld a,(07258h)		;73b4
	ld b,a			;73b7
	call pon_punto		;73b8   ; lo pinta
	ld a,(07255h)		;73bb   ; (nunca es 0)
	cp 000h		;73be   ; cada cuantas filas
	jr z,L_73DB		;73c0
	ld a,(07258h)		;73c2   ; los dos de debajo
	ld b,a			;73c5
	inc b			;73c6
	ld a,(07259h)		;73c7
	ld c,a			;73ca
	call pon_punto		;73cb   ; el de debajo
	ld a,(07259h)		;73ce   ; la columna
	inc a			;73d1
	ld c,a			;73d2
	ld a,(07258h)		;73d3
	inc a			;73d6
	ld b,a			;73d7
	call pon_punto		;73d8   ; y el ultimo
L_73DB:
	pop de			;73db   ; y vuelve
	pop hl			;73dc
	ret			;73dd

; ----------------------------------------------------------------------
; DATOS trozo_suelto_1: Un ld (0x7256),a, pop bc suelto. No lleva a el ningun
;   salto
;   0x73de..0x73e3  (5 bytes)
DATA_trozo_suelto_1:
	defb 032h,056h,072h,018h,0c1h	; 73de

; ======================================================================
; CODIGO 0x73e3..0x73f8  (21 bytes)
; ======================================================================


apunta_meta:		; La primera ficha de meta que sale en el plano
	ld a,(0725ch)		;73e3   ; ya la tenia?
	cp 000h		;73e6   ; aun no?
	jr nz,L_73F6		;73e8
	inc a			;73ea   ; no
	ld (0725ch),a		;73eb   ; solo la primera
	ld hl,(07258h)		;73ee   ; su sitio
	srl h		;73f1   ; columna en bytes y linea
	ld (0725dh),hl		;73f3   ; donde se vera la raya
L_73F6:
	jr $-82		;73f6   ; y a pintarla

; ----------------------------------------------------------------------
; DATOS raya_de_salida: 0x55 y 0xAA, para marcar la salida en el plano
;   0x73f8..0x7400  (8 bytes)
DATA_raya_de_salida:
	defb 055h,0aah,055h,0aah,055h,0aah,055h,0aah	; 73f8  U.U.U.U.

; ======================================================================
; CODIGO 0x7400..0x7444  (68 bytes)
; ======================================================================


pon_punto:		; El punto de linea B y columna C del bufer de 19 bytes por linea
	ld h,000h		;7400
	ld l,b			;7402
	ld b,h			;7403
	ld a,c			;7404
	srl c		;7405   ; columna / 8
	srl c		;7407
	srl c		;7409   ; entre ocho
	and 007h		;740b   ; el punto dentro del byte
	push af			;740d
	push bc			;740e
	ld a,(061e9h)		;740f   ; no se usa: lo pisa el 0x13
	ld a,013h		;7412   ; 19 bytes por linea
	ld c,a			;7414
	call multiplica		;7415   ; linea x 19
	pop bc			;7418   ; mas la columna
	add hl,bc			;7419
	ld bc,04000h		;741a   ; desde 0x4000
	add hl,bc			;741d   ; en el bufer
	pop af			;741e
	ld c,080h		;741f   ; el punto de la izquierda
	and 007h		;7421   ; cual de los ocho
	jr z,L_742A		;7423
	ld b,a			;7425
L_7426:
	rr c		;7426   ; lo corre hasta el
	djnz L_7426		;7428
L_742A:
	ld a,c			;742a
	or (hl)			;742b   ; se suma a lo que hay
	ld (hl),a			;742c   ; lo pone
	ret			;742d
borra_colores_plano:		; Los colores del plano, con lo que quede en el bufer
	ld hl,04000h		;742e   ; desde el bufer, que esta a cero
	ld hl,00000h		;7431
	ld (0cfa1h),hl		;7434   ; p1
	ld hl,04000h		;7437   ; los atributos, a cero
	ld a,(072bdh)		;743a   ; 22 o 16 filas
	ld b,a			;743d
	ld c,013h		;743e   ; 19 caracteres
	call pinta_colores		;7440   ; los pinta
	ret			;7443

; ----------------------------------------------------------------------
; DATOS variables_parrilla: Sitio de cada moto y el ultimo tiempo escrito
;   0x7444..0x744a  (6 bytes)
DATA_variables_parrilla:
	defw 00000h	; 7444
	defw 00000h	; 7446
	defb 000h	; 7448
	defb 000h	; 7449

; ----------------------------------------------------------------------
; DATOS joystick: 0 teclado, 1 joystick
;   0x744a..0x744b  (1 bytes)
DATA_joystick:
	defb 000h	; 744a

; ----------------------------------------------------------------------
; DATOS teclas_joystick: Las siete de la palanca y el boton; pausa y abandono
;   se eligen
;   0x744b..0x7452  (7 bytes)
DATA_teclas_joystick:
	defb 048h,049h,04ah,04bh,04ch,0ffh,0ffh	; 744b

; ----------------------------------------------------------------------
; DATOS topes_clave: El valor mas alto de cada uno de los diez bytes de la
;   clave
;   0x7452..0x745c  (10 bytes)
DATA_topes_clave:
	defb 00eh,005h,00fh,08ch,00fh,08ch,00fh,08ch,00fh,08ch	; 7452  ..........

; ----------------------------------------------------------------------
; DATOS orden_clave: Que dos letras de la clave dan cada byte: la baja y la
;   alta (0, ninguna)
;   0x745c..0x7472  (22 bytes)
DATA_orden_clave:
	defb 007h,000h	; 745c
	defb 001h,000h	; 745e
	defb 00dh,000h	; 7460
	defb 00bh,004h	; 7462
	defb 005h,000h	; 7464
	defb 000h,008h	; 7466
	defb 002h,000h	; 7468
	defb 006h,00ch	; 746a
	defb 00eh,000h	; 746c
	defb 003h,009h	; 746e
	defb 00ah,000h	; 7470

; ----------------------------------------------------------------------
; DATOS puntos_por_puesto: 20, 17, 15, 13, 10, 9, 8, 7, 6 y 5. Puntuan los
;   ocho que corren
;   0x7472..0x747c  (10 bytes)
DATA_puntos_por_puesto:
	defb 014h,011h,00fh,00dh,00ah,009h,008h,007h,006h,005h	; 7472  ..........

; ----------------------------------------------------------------------
; DATOS margenes_de_tiempo: De cada uno de los doce corredores, el minimo y el
;   maximo que se suma al tiempo base del circuito, en cuartos de segundo
;   0x747c..0x7494  (24 bytes)
DATA_margenes_de_tiempo:
	defb 000h,010h	; 747c
	defb 004h,010h	; 747e
	defb 008h,014h	; 7480
	defb 00ch,018h	; 7482
	defb 010h,01ch	; 7484
	defb 010h,020h	; 7486
	defb 010h,024h	; 7488
	defb 010h,03ch	; 748a
	defb 028h,03ch	; 748c
	defb 038h,04ch	; 748e
	defb 038h,060h	; 7490
	defb 038h,060h	; 7492

; ----------------------------------------------------------------------
; DATOS tiempo_base: El del circuito, en segundos
;   0x7494..0x7495  (1 bytes)
DATA_tiempo_base:
	defb 078h	; 7494

; ----------------------------------------------------------------------
; DATOS pasos_por_meta: Cuantos han pasado
;   0x7495..0x7496  (1 bytes)
DATA_pasos_por_meta:
	defb 000h	; 7495

; ----------------------------------------------------------------------
; DATOS esperas: Vueltas que dura cada letra del rotulo y cada parada
;   0x7496..0x749a  (4 bytes)
DATA_esperas:
	defw 00200h,00100h	; 7496

; ======================================================================
; CODIGO 0x749a..0x7527  (141 bytes)
; ======================================================================


espera_opcion:		; Corre el rotulo de abajo hasta que se pulsa una de las teclas que van detras del call, o se acaba. Vuelve con ella
	pop hl			;749a   ; las teclas, detras del call
	ld (074cbh),hl		;749b   ; para el cpir de 0x74CA
	ld c,000h		;749e   ; donde acaban
	ld a,0ffh		;74a0   ; el final de la lista
	cpir		;74a2   ; el 0xFF
	ld a,c			;74a4
	neg		;74a5   ; cuantas son
	ld (074ceh),a		;74a7   ; cambia la instruccion de 0x74CD
	ld (074dah),hl		;74aa   ; y la vuelta
	ld hl,0752ch		;74ad   ; el rotulo desde el principio
	ld (07527h),hl		;74b0   ; por donde va
	ld hl,(07496h)		;74b3   ; la primera espera
	ld (07529h),hl		;74b6
L_74B9:
	call paso_del_rotulo		;74b9   ; un paso del rotulo
	jr z,L_74C5		;74bc   ; se ha acabado: vuelve con 0xFE
	call tecla_ahora		;74be   ; mira el teclado
	cp 0ffh		;74c1   ; nada
	jr z,L_74B9		;74c3
L_74C5:
	push af			;74c5
	call pitido		;74c6   ; un pitido
	pop af			;74c9
	ld hl,00000h		;74ca   ; es de las que valen?
	ld bc,00000h		;74cd   ; cuantas, escrito por 0x74A7
	cpir		;74d0
	jr nz,L_74B9		;74d2   ; no
	push af			;74d4
	call firma		;74d5   ; vuelve a poner DINAMIC SOFT.
	pop af			;74d8
	jp 00000h		;74d9   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT] | a donde diga 0x74DA
paso_del_rotulo:		; Deja pasar una interrupcion y, cuando toca, corre el rotulo una letra. Z si se acaba
	halt			;74dc   ; la interrupcion
	ld hl,(07529h)		;74dd   ; lo que falta
	ld a,h			;74e0
	or l			;74e1
	jr z,L_74EB		;74e2
	dec hl			;74e4   ; todavia no toca
	ld (07529h),hl		;74e5   ; una menos
	or 001h		;74e8   ; no se ha acabado
	ret			;74ea
L_74EB:
	ld a,00ah		;74eb   ; diez interrupciones por letra
	ld (07529h),a		;74ed   ; la espera de esta letra
	ld hl,00016h		;74f0   ; la ultima fila
	ld (0c301h),hl		;74f3   ; posicion
	ld hl,(07527h)		;74f6   ; una letra mas adelante
	inc hl			;74f9
	ld (07527h),hl		;74fa   ; por donde va
	dec hl			;74fd
	ld b,015h		;74fe   ; 21 letras
L_7500:
	ld a,(hl)			;7500   ; la letra
	call letra_del_rotulo		;7501   ; la escribe
	inc hl			;7504
	djnz L_7500		;7505
	ld a,(hl)			;7507   ; la siguiente es el final?
	inc a			;7508
	ret nz			;7509
	ld a,0feh		;750a   ; si: como si se pulsara 0xFE
	ret			;750c
letra_del_rotulo:		; 0xFE es una parada: hueco, y si llega a la columna 21 espera mas
	cp 0feh		;750d   ; una parada?
	jp nz,escribe_letra		;750f   ; una letra normal
	ld a,020h		;7512   ; un espacio
	call escribe_letra		;7514   ; lo escribe
	ld a,(0c302h)		;7517   ; la columna
	cp 015h		;751a   ; la 21
	ret nz			;751c
	ld hl,(07498h)		;751d   ; la espera larga
	ld (07529h),hl		;7520   ; la nueva espera
	pop hl			;7523   ; y deja la fila a medias
	or 001h		;7524
	ret			;7526

; ----------------------------------------------------------------------
; DATOS por_donde_va: Letra del rotulo y espera
;   0x7527..0x752c  (5 bytes)
DATA_por_donde_va:
	defb 02ch,075h,000h,000h	; 7527
	defb 000h	; 752b

; ----------------------------------------------------------------------
; DATOS rotulo: El texto que corre por los menus: 0xFE son paradas y 0xFF el
;   final. El ? es el signo de copyright, < la N con tilde
;   0x752c..0x75db  (175 bytes)
DATA_rotulo:
	defb 03fh,020h,044h,049h,04eh,041h,04dh,049h,043h,020h,053h,04fh,046h,054h,02eh,020h,031h,039h,038h,038h,0feh,020h,020h,020h,020h,020h,050h,052h,04fh,047h,052h,041h	; 752c  ? DINAMIC SOFT. 1988.     PROGRA
	defb 04dh,041h,03ah,020h,020h,020h,020h,050h,045h,044h,052h,04fh,020h,053h,055h,044h,04fh,04eh,020h,041h,047h,055h,049h,04ch,041h,052h,0feh,020h,020h,020h,04ah,04fh	; 754c  MA:    PEDRO SUDON AGUILAR.   JO
	defb 053h,045h,020h,04ah,055h,041h,04eh,020h,047h,041h,052h,043h,049h,041h,020h,0feh,020h,020h,020h,020h,04fh,052h,04ch,041h,04eh,044h,04fh,020h,041h,052h,041h,055h	; 756c  SE JUAN GARCIA .    ORLANDO ARAU
	defb 04ah,04fh,020h,020h,0feh,020h,020h,020h,020h,059h,020h,020h,020h,050h,041h,043h,04fh,020h,04dh,041h,052h,054h,049h,04eh,02eh,020h,0feh,020h,044h,049h,053h,045h	; 758c  JO  .    Y   PACO MARTIN. . DISE
	defb 03ch,04fh,03ah,04ah,041h,056h,049h,045h,052h,020h,043h,055h,042h,045h,044h,04fh,0feh,020h,020h,020h,020h,020h,020h,020h,020h,020h,03fh,020h,044h,049h,04eh,041h	; 75ac  <O:JAVIER CUBEDO.         ? DINA
	defb 04dh,049h,043h,020h,053h,04fh,046h,054h,02eh,020h,031h,039h,038h,038h,0ffh	; 75cc  MIC SOFT. 1988.

; ======================================================================
; CODIGO 0x75db..0x75e1  (6 bytes)
; ======================================================================


firma:		; Escribe DINAMIC SOFT. 1988 en la ultima fila
	ld hl,00016h		;75db   ; columna 0, fila 22
	call escribe_en		;75de

; ----------------------------------------------------------------------
; DATOS texto_75e1: Texto: ? DINAMIC SOFT. 1988
;   0x75e1..0x75f7  (22 bytes)
DATA_texto_75e1:
	defb 03fh,020h,044h,049h,04eh,041h,04dh,049h,043h,020h,053h,04fh,046h,054h,02eh,020h,031h,039h,038h,038h,020h,000h	; 75e1  ? DINAMIC SOFT. 1988 .

; ======================================================================
; CODIGO 0x75f7..0x7606  (15 bytes)
; ======================================================================


	ret			;75f7
resultado_carrera:		; La clasificacion de la carrera. Reparte los puntos
	call cabecera_premio		;75f8   ; el decorado y el nombre del premio
	ld a,001h		;75fb   ; letra doble
	ld (0c340h),a		;75fd   ; letra doble
	ld hl,00604h		;7600   ; columna 6, fila 4
	call escribe_en		;7603

; ----------------------------------------------------------------------
; DATOS texto_7606: Texto: CLASIFICACION
;   0x7606..0x7614  (14 bytes)
DATA_texto_7606:
	defb 043h,04ch,041h,053h,049h,046h,049h,043h,041h,043h,049h,04fh,04eh,000h	; 7606  CLASIFICACION.

; ======================================================================
; CODIGO 0x7614..0x7633  (31 bytes)
; ======================================================================


	xor a			;7614
	ld (0c340h),a		;7615   ; letra normal
	ld b,001h		;7618   ; del primero
	ld ix,08950h		;761a   ; por el orden de meta
	ld l,00ch		;761e   ; fila 12
L_7620:
	ld a,(ix+000h)		;7620   ; la moto
	inc a			;7623
	jr z,$+80		;7624   ; no hay mas
	ld h,004h		;7626   ; columna 4
	ld (0c301h),hl		;7628   ; posicion
	push bc			;762b
	ld a,b			;762c   ; el puesto
	call escribe_byte		;762d   ; el puesto, en cifras
	call escribe_texto		;7630

; ----------------------------------------------------------------------
; DATOS texto_7633: 2 espacios, para borrar
;   0x7633..0x7636  (3 bytes)
DATA_texto_7633:
	defb 020h,020h,000h	; 7633

; ======================================================================
; CODIGO 0x7636..0x76d2  (156 bytes)
; ======================================================================


	ld d,000h		;7636   ; de byte a palabra
	ld e,(ix+000h)		;7638   ; que corredor la lleva
	ld hl,04e2fh		;763b   ; por su sitio en la parrilla
	add hl,de			;763e
	ld a,(hl)			;763f   ; el corredor
	ld (hl),0ffh		;7640   ; y lo borra: ese ya esta
	ld (07662h),a		;7642   ; para el ld de 0x7661
	call escribe_corredor		;7645   ; su nombre
	pop bc			;7648
	push bc			;7649
	ld hl,07472h		;764a   ; los puntos de su puesto
	ld e,b			;764d
	dec e			;764e
	ld d,000h		;764f
	add hl,de			;7651   ; en la tabla
	ld a,(hl)			;7652   ; los puntos
	ld (07667h),a		;7653   ; para el add de 0x7666
	ld hl,(0c301h)		;7656   ; posicion
	ld h,019h		;7659   ; columna 25
	ld (0c301h),hl		;765b   ; posicion
	call escribe_byte		;765e   ; los escribe
	ld a,000h		;7661   ; el corredor
	call ficha_corredor		;7663   ; su ficha
	ld a,000h		;7666   ; los puntos
	add a,(hl)			;7668   ; se le suman
	ld (hl),a			;7669   ; en su ficha
	ld hl,(0c301h)		;766a   ; la fila siguiente
	inc l			;766d
	inc ix		;766e
	pop bc			;7670
	inc b			;7671
	jr $-82		;7672
L_7674:
	ld a,l			;7674   ; debajo, los que no han acabado
	inc a			;7675
	ld (0c301h),a		;7676   ; posicion
	ld ix,04e2fh		;7679   ; quien queda en la parrilla
	ld b,008h		;767d   ; ocho
L_767F:
	push bc			;767f
	ld a,007h		;7680   ; columna 7
	ld (0c302h),a		;7682
	ld a,(ix+000h)		;7685
	inc ix		;7688
	cp 0ffh		;768a   ; vacio
	jr z,L_769E		;768c
	call escribe_corredor		;768e   ; su nombre
	ld a,01ah		;7691   ; columna 26
	ld (0c302h),a		;7693   ; y ahi se escribe
	xor a			;7696   ; cero puntos
	call escribe_byte		;7697   ; lo escribe
	ld hl,0c301h		;769a   ; la fila siguiente
	inc (hl)			;769d   ; la fila de abajo
L_769E:
	pop bc			;769e
	djnz L_767F		;769f
	call puesto_de_la_moto		;76a1   ; el puesto del jugador
	cp 0ffh		;76a4   ; no ha acabado
	jr z,L_76B5		;76a6
	add a,00ch		;76a8   ; su fila
	ld l,a			;76aa
	ld h,005h		;76ab   ; columna 5
	ld (0c301h),hl		;76ad   ; posicion
	ld a,03bh		;76b0   ; le marca con el signo ;
	call escribe_letra		;76b2   ; la marca
L_76B5:
	call nada		;76b5   ; (no hace nada)
	jp espera_tecla		;76b8   ; a esperar una tecla
cabecera_premio:		; Decorados 6 y 7 y el nombre del Gran Premio. Prepara tambien las vueltas de la parrilla
	call borra_pantalla		;76bb   ; borra la pantalla
	call nada		;76be   ; (no hace nada)
	ld a,006h		;76c1   ; los dos decorados
	call pinta_decorado		;76c3   ; el 6
	ld a,007h		;76c6
	call pinta_decorado		;76c8   ; y el 7
	ld h,015h		;76cb   ; columna 21, fila 8
	ld l,008h		;76cd   ; fila 8
	call escribe_en		;76cf

; ----------------------------------------------------------------------
; DATOS texto_76d2: Texto: GP. DE
;   0x76d2..0x76d9  (7 bytes)
DATA_texto_76d2:
	defb 047h,050h,02eh,020h,044h,045h,000h	; 76d2

; ======================================================================
; CODIGO 0x76d9..0x776f  (150 bytes)
; ======================================================================


	ld a,(08e9dh)		;76d9   ; el circuito
	ld e,004h		;76dc   ; su descripcion, desde el quinto byte
	call dato_circuito		;76de   ; la descripcion
	ld a,(hl)			;76e1   ; las vueltas
	inc a			;76e2   ; mas una: la primera es para llegar a la meta
	ld (07a71h),a		;76e3   ; en el ld de 0x7A6E
	inc hl			;76e6   ; detras viene el nombre
	inc hl			;76e7
	inc hl			;76e8
	push hl			;76e9
	pop ix		;76ea
	ld h,011h		;76ec   ; columna 17, fila 9
	ld l,009h		;76ee
	jp escribe_con_espacios		;76f0
parrilla_de_salida:		; Ordena, coloca las motos y las ensena. p1 sale con el puesto, desde 1
	call monta_parrilla		;76f3   ; la monta
	ld hl,0cfa1h		;76f6   ; p1
	inc (hl)			;76f9   ; desde 1
	ret			;76fa
monta_parrilla:		; Con p1 = 0 deja elegir lado; de 8 en adelante, correr no se puede
	call cabecera_premio		;76fb   ; la cabecera
	ld hl,085bdh		;76fe   ; el semaforo se vera
	ld (085a2h),hl		;7701   ; cambia la instruccion de 0x85A1
L_7704:
	call ordena_parrilla		;7704   ; el puesto del jugador
	ld (07e44h),a		;7707   ; lo guarda
	ld l,a			;770a
	ld h,000h		;770b
	ld (0cfa1h),hl		;770d   ; para el programa compilado
	ld a,(0cfbbh)		;7710   ; es una demostracion?
	and a			;7713
	jr z,L_7724		;7714
	ld a,l			;7716
	cp 008h		;7717   ; entre los ocho?
	jr c,L_7724		;7719
	ld a,(04e17h)		;771b   ; no: le quita un segundo y otra vez
	dec a			;771e
	ld (04e17h),a		;771f   ; tiempos
	jr L_7704		;7722
L_7724:
	ld hl,08950h		;7724   ; el orden de meta, de 0 a 11
	xor a			;7727
	ld (07495h),a		;7728   ; nadie ha pasado
L_772B:
	ld (hl),a			;772b   ; el numero
	inc hl			;772c
	inc a			;772d
	cp 00ch		;772e   ; doce
	jr nz,L_772B		;7730
	call coloca_motos		;7732   ; las motos en su sitio
	call escribe_parrilla		;7735   ; y la lista
	ld hl,04e2fh		;7738   ; el orden, de la parrilla
	ld de,08950h		;773b   ; orden
	ld bc,00008h		;773e   ; ocho
	ldir		;7741
	ld a,0ffh		;7743
	ld (de),a			;7745   ; y el final
	call nada		;7746   ; (no hace nada)
	ld a,(0cfbbh)		;7749   ; en la demostracion...
	and a			;774c
	ld a,0c8h		;774d   ; espera y sigue
	jp nz,espera_tandas		;774f
	call espera_tecla		;7752   ; espera una tecla
	ld a,(0cfa1h)		;7755   ; el puesto
	and a			;7758
	jp z,L_7808		;7759   ; el primero
	cp 008h		;775c   ; dentro
	ret c			;775e
	ld hl,00000h		;775f   ; se queda fuera
	ld (0cfa3h),hl		;7762   ; p2
	call borra_centro		;7765   ; borra el centro
	ld h,003h		;7768   ; columna 3, fila 12
	ld l,00ch		;776a   ; fila 12
	call escribe_en		;776c

; ----------------------------------------------------------------------
; DATOS texto_776f: Texto: NO HAS CONSEGUIDO UN PUESTO
;   0x776f..0x778b  (28 bytes)
DATA_texto_776f:
	defb 04eh,04fh,020h,048h,041h,053h,020h,043h,04fh,04eh,053h,045h,047h,055h,049h,044h,04fh,020h,055h,04eh,020h,050h,055h,045h,053h,054h,04fh,000h	; 776f  NO HAS CONSEGUIDO UN PUESTO.

; ======================================================================
; CODIGO 0x778b..0x7792  (7 bytes)
; ======================================================================


	ld h,003h		;778b   ; columna 3
	ld l,00dh		;778d   ; fila 13
	call escribe_en		;778f

; ----------------------------------------------------------------------
; DATOS texto_7792: Texto: EN LA PARRILLA DE SALIDA.
;   0x7792..0x77ac  (26 bytes)
DATA_texto_7792:
	defb 045h,04eh,020h,04ch,041h,020h,050h,041h,052h,052h,049h,04ch,04ch,041h,020h,044h,045h,020h,053h,041h,04ch,049h,044h,041h,02eh,000h	; 7792  EN LA PARRILLA DE SALIDA..

; ======================================================================
; CODIGO 0x77ac..0x77b3  (7 bytes)
; ======================================================================


	ld h,003h		;77ac   ; columna 3
	ld l,010h		;77ae   ; fila 16
	call escribe_en		;77b0

; ----------------------------------------------------------------------
; DATOS texto_77b3: Texto: PULSA:
;   0x77b3..0x77ba  (7 bytes)
DATA_texto_77b3:
	defb 050h,055h,04ch,053h,041h,03ah,000h	; 77b3

; ======================================================================
; CODIGO 0x77ba..0x77c1  (7 bytes)
; ======================================================================


	ld h,005h		;77ba   ; columna 5
	ld l,012h		;77bc   ; fila 18
	call escribe_en		;77be

; ----------------------------------------------------------------------
; DATOS texto_77c1: Texto: C - PARA VER LA CARRERA
;   0x77c1..0x77d9  (24 bytes)
DATA_texto_77c1:
	defb 043h,020h,02dh,020h,050h,041h,052h,041h,020h,056h,045h,052h,020h,04ch,041h,020h,043h,041h,052h,052h,045h,052h,041h,000h	; 77c1  C - PARA VER LA CARRERA.

; ======================================================================
; CODIGO 0x77d9..0x77e0  (7 bytes)
; ======================================================================


	ld h,005h		;77d9   ; columna 5
	ld l,014h		;77db   ; fila 20
	call escribe_en		;77dd

; ----------------------------------------------------------------------
; DATOS texto_77e0: Texto: R - PARA VER RESULTADOS
;   0x77e0..0x77f8  (24 bytes)
DATA_texto_77e0:
	defb 052h,020h,02dh,020h,050h,041h,052h,041h,020h,056h,045h,052h,020h,052h,045h,053h,055h,04ch,054h,041h,044h,04fh,053h,000h	; 77e0  R - PARA VER RESULTADOS.

; ======================================================================
; CODIGO 0x77f8..0x7817  (31 bytes)
; ======================================================================


L_77F8:
	call espera_tecla		;77f8   ; espera una tecla
	cp 052h		;77fb   ; R
	ret z			;77fd
	cp 043h		;77fe   ; C
	jr nz,L_77F8		;7800
	ld a,001h		;7802   ; 1: quiere verla
	ld (0cfa3h),a		;7804   ; p2
	ret			;7807
L_7808:
	ld a,(0cfbbh)		;7808   ; en la demostracion no elige
	and a			;780b
	ret nz			;780c
	call borra_centro		;780d   ; borra el centro
	ld h,003h		;7810   ; columna 3
	ld l,00dh		;7812   ; fila 13
	call escribe_en		;7814

; ----------------------------------------------------------------------
; DATOS texto_7817: Texto: HAS CONSEGUIDO EL
;   0x7817..0x7829  (18 bytes)
DATA_texto_7817:
	defb 048h,041h,053h,020h,043h,04fh,04eh,053h,045h,047h,055h,049h,044h,04fh,020h,045h,04ch,000h	; 7817  HAS CONSEGUIDO EL.

; ======================================================================
; CODIGO 0x7829..0x7830  (7 bytes)
; ======================================================================


	ld h,003h		;7829   ; columna 3
	ld l,00eh		;782b   ; fila 14
	call escribe_en		;782d

; ----------------------------------------------------------------------
; DATOS texto_7830: Texto: MEJOR TIEMPO.
;   0x7830..0x783e  (14 bytes)
DATA_texto_7830:
	defb 04dh,045h,04ah,04fh,052h,020h,054h,049h,045h,04dh,050h,04fh,02eh,000h	; 7830  MEJOR TIEMPO..

; ======================================================================
; CODIGO 0x783e..0x7845  (7 bytes)
; ======================================================================


	ld h,003h		;783e   ; columna 3
	ld l,010h		;7840   ; fila 16
	call escribe_en		;7842

; ----------------------------------------------------------------------
; DATOS texto_7845: Texto: ELIGE POSICION EN PARRILLA:
;   0x7845..0x7861  (28 bytes)
DATA_texto_7845:
	defb 045h,04ch,049h,047h,045h,020h,050h,04fh,053h,049h,043h,049h,04fh,04eh,020h,045h,04eh,020h,050h,041h,052h,052h,049h,04ch,04ch,041h,03ah,000h	; 7845  ELIGE POSICION EN PARRILLA:.

; ======================================================================
; CODIGO 0x7861..0x7868  (7 bytes)
; ======================================================================


	ld h,006h		;7861   ; columna 6
	ld l,012h		;7863   ; fila 18
	call escribe_en		;7865

; ----------------------------------------------------------------------
; DATOS texto_7868: Texto: I - IZQUIERDA
;   0x7868..0x7876  (14 bytes)
DATA_texto_7868:
	defb 049h,020h,02dh,020h,049h,05ah,051h,055h,049h,045h,052h,044h,041h,000h	; 7868  I - IZQUIERDA.

; ======================================================================
; CODIGO 0x7876..0x787d  (7 bytes)
; ======================================================================


	ld h,006h		;7876   ; columna 6
	ld l,013h		;7878   ; fila 19
	call escribe_en		;787a

; ----------------------------------------------------------------------
; DATOS texto_787d: Texto: D - DERECHA
;   0x787d..0x7889  (12 bytes)
DATA_texto_787d:
	defb 044h,020h,02dh,020h,044h,045h,052h,045h,043h,048h,041h,000h	; 787d  D - DERECHA.

; ======================================================================
; CODIGO 0x7889..0x78aa  (33 bytes)
; ======================================================================


L_7889:
	call espera_tecla		;7889   ; espera una tecla
	cp 049h		;788c   ; I: se queda el primero
	ret z			;788e
	cp 044h		;788f   ; D
	jr nz,L_7889		;7891
	ld hl,04e2fh		;7893   ; cambia los dos primeros
	ld a,(hl)			;7896   ; el primero
	inc hl			;7897
	ld c,(hl)			;7898   ; y el segundo
	ld (hl),a			;7899   ; al reves
	dec hl			;789a
	ld (hl),c			;789b   ; ya estan cambiados
	call coloca_motos		;789c   ; y vuelve a colocarlos
	ld hl,00001h		;789f   ; sale el segundo
	ld (0cfa1h),hl		;78a2   ; p1
	ld a,l			;78a5
	ld (07e44h),a		;78a6   ; moto del jugador
	ret			;78a9

; ----------------------------------------------------------------------
; DATOS mejor_del_jugador: Su mejor tiempo de entrenamientos. 0xFE si no lo
;   hay
;   0x78aa..0x78ab  (1 bytes)
DATA_mejor_del_jugador:
	defb 0ffh	; 78aa

; ======================================================================
; CODIGO 0x78ab..0x78bc  (17 bytes)
; ======================================================================


escribe_parrilla:		; Los ocho que corren, con su tiempo
	ld a,001h		;78ab   ; letra doble
	ld (0c340h),a		;78ad   ; letra doble
	ld hl,00000h		;78b0   ; aun no hay tiempo escrito
	ld (07448h),hl		;78b3   ; a cero
	ld hl,00804h		;78b6   ; columna 4, fila 8
	call escribe_en		;78b9

; ----------------------------------------------------------------------
; DATOS texto_78bc: Texto: PARRILLA
;   0x78bc..0x78c5  (9 bytes)
DATA_texto_78bc:
	defb 050h,041h,052h,052h,049h,04ch,04ch,041h,000h	; 78bc  PARRILLA.

; ======================================================================
; CODIGO 0x78c5..0x78e4  (31 bytes)
; ======================================================================


	xor a			;78c5
	ld (0c340h),a		;78c6   ; letra doble
	ld b,008h		;78c9   ; ocho
	ld ix,04e2fh		;78cb   ; quienes
	ld iy,04e23h		;78cf   ; y sus tiempos
	ld l,00ch		;78d3   ; fila 12
L_78D5:
	ld h,004h		;78d5
	ld (0c301h),hl		;78d7   ; posicion
	ld a,009h		;78da   ; el puesto
	sub b			;78dc
	push bc			;78dd
	call escribe_byte		;78de
	call escribe_texto		;78e1   ; tres espacios

; ----------------------------------------------------------------------
; DATOS texto_78e4: 3 espacios, para borrar
;   0x78e4..0x78e8  (4 bytes)
DATA_texto_78e4:
	defb 020h,020h,020h,000h	; 78e4

; ======================================================================
; CODIGO 0x78e8..0x7aa9  (449 bytes)
; ======================================================================


	ld a,(ix+000h)		;78e8   ; el corredor
	call escribe_corredor		;78eb   ; su nombre
	ld hl,(0c301h)		;78ee   ; posicion
	ld h,017h		;78f1   ; columna 23
	ld (0c301h),hl		;78f3   ; posicion
	ld l,(iy+000h)		;78f6   ; su tiempo
	ld h,000h		;78f9
	call escribe_tiempo		;78fb   ; lo escribe
	inc ix		;78fe
	inc iy		;7900
	ld hl,(0c301h)		;7902   ; la fila siguiente
	inc l			;7905
	pop bc			;7906
	djnz $-50		;7907
	ld a,(0cfa1h)		;7909   ; el jugador
	cp 008h		;790c   ; dentro de los ocho?
	ret nc			;790e
	ld l,00ch		;790f   ; fuera de la parrilla
	ld h,006h		;7911   ; columna 6
	add a,l			;7913   ; su fila
	ld l,a			;7914
	ld (0c301h),hl		;7915   ; posicion
	ld a,03bh		;7918   ; le marca con el signo ;
	jp escribe_letra		;791a
escribe_tiempo:		; HL segundos, como M'SS"CC. Las centesimas son al azar, salvo si repite el de antes
	ld de,centesimas_1		;791d   ; centesimas al azar
	ld a,(07448h)		;7920   ; igual que el anterior?
	sub l			;7923
	jr nz,L_7929		;7924
	ld de,centesimas_2		;7926   ; si: mayores que las suyas
L_7929:
	ld (07953h),de		;7929   ; cambia la instruccion de 0x7952
	ld a,l			;792d   ; para el siguiente
	ld (07448h),a		;792e   ; el ultimo
	ld bc,0003ch		;7931   ; los minutos
	call divide		;7934   ; segundos entre 60
	ld a,l			;7937
	add a,030h		;7938   ; en cifra
	call escribe_letra		;793a   ; los escribe
	ld a,03eh		;793d   ; el signo de minutos
	call escribe_letra		;793f   ; lo escribe
	ld a,005h		;7942   ; con ceros a la izquierda
	ld (0c341h),a		;7944   ; formato numeros
	ld a,(0c316h)		;7947   ; los segundos
	call escribe_byte		;794a   ; los escribe
	ld a,03dh		;794d   ; el signo de segundos
	call escribe_letra		;794f   ; lo escribe
	call centesimas_1		;7952   ; 0x7960 o 0x796A
	ld (07449h),a		;7955   ; para que el siguiente no sea menor
	call escribe_byte		;7958   ; las centesimas
	xor a			;795b
	ld (0c341h),a		;795c   ; formato numeros
	ret			;795f
centesimas_1:		; De 0 a 49
	call azar		;7960   ; un numero
	and 07fh		;7963   ; de 0 a 127
	cp 032h		;7965   ; otra vez si se pasa
	jr nc,centesimas_1		;7967
	ret			;7969
centesimas_2:		; El mismo segundo que el de antes: centesimas mayores que las suyas
	ld a,(07449h)		;796a   ; las del anterior
	cp 03bh		;796d   ; 59: no cabe otra
	ret z			;796f
	inc a			;7970   ; al menos una mas
	cp 037h		;7971   ; cerca del limite, esa misma
	ret nc			;7973
	ld e,a			;7974   ; si no, al azar
L_7975:
	call azar		;7975   ; un numero
	and 07fh		;7978   ; de 0 a 127
	cp e			;797a   ; que sea mayor
	jr c,L_7975		;797b
	cp 03ch		;797d   ; y menor de 60
	jr nc,L_7975		;797f
	ret			;7981
puesto_por_tiempo:		; p1 = el tiempo del jugador. Sale con el puesto en p1 y el mejor tiempo en p2
	ld a,(078aah)		;7982   ; su mejor marca
	ld b,a			;7985
	ld hl,(0cfa1h)		;7986   ; la de ahora
	ld a,h			;7989
	and a			;798a   ; mas de 255 segundos...
	jr z,L_798F		;798b
	ld l,0feh		;798d   ; vale 254
L_798F:
	ld a,l			;798f
	cp b			;7990   ; mejora?
	jr nc,L_7996		;7991
	ld (078aah),a		;7993   ; la apunta
L_7996:
	ld (04e17h),a		;7996   ; en la lista de tiempos
	call ordena_parrilla		;7999   ; la ordena
	inc a			;799c   ; desde 1
	ld l,a			;799d
	ld h,000h		;799e   ; a palabra
	ld (0cfa1h),hl		;79a0   ; p1
	ld a,(04e23h)		;79a3   ; el mejor de todos
	ld l,a			;79a6
	ld (0cfa3h),hl		;79a7   ; p2
	ret			;79aa
ordena_parrilla:		; Ordena los doce tiempos. A = el puesto del jugador
	ld hl,04e2fh		;79ab   ; los doce corredores
	xor a			;79ae
L_79AF:
	ld (hl),a			;79af   ; en orden
	inc hl			;79b0
	inc a			;79b1
	cp 00ch		;79b2   ; doce
	jr nz,L_79AF		;79b4
	ld hl,04e17h		;79b6   ; una copia de los tiempos
	ld de,04e23h		;79b9   ; tiempos en orden
	ld bc,0000ch		;79bc   ; doce tiempos
	ldir		;79bf
	ld d,h			;79c1   ; donde empieza
	ld e,l			;79c2
L_79C3:
	ld l,e			;79c3   ; cada uno...
	ld h,d			;79c4
L_79C5:
	inc hl			;79c5   ; con los que siguen
	ld a,(de)			;79c6   ; el que toca
	sub (hl)			;79c7   ; cual es menor?
	jr z,L_79E4		;79c8
	jr c,L_79E4		;79ca   ; esta bien
	ld b,000h		;79cc   ; cambia los tiempos
	ld c,(hl)			;79ce
	ld a,(de)			;79cf   ; los cambia
	ld (hl),a			;79d0
	ld a,c			;79d1
	ld (de),a			;79d2
	ld c,00ch		;79d3   ; doce mas alla
	add hl,bc			;79d5   ; y los corredores
	ex de,hl			;79d6
	add hl,bc			;79d7
	ld c,(hl)			;79d8   ; y sus corredores
	ld a,(de)			;79d9
	ld (hl),a			;79da
	ld a,c			;79db
	ld (de),a			;79dc
	ld c,00ch		;79dd   ; vuelve a los tiempos
	sbc hl,bc		;79df   ; de vuelta a los tiempos
	ex de,hl			;79e1
	sbc hl,bc		;79e2
L_79E4:
	ld a,l			;79e4   ; hasta el ultimo
	cp 02eh		;79e5   ; el ultimo
	jr nz,L_79C5		;79e7
	inc de			;79e9   ; el siguiente
	ld a,e			;79ea
	cp 02eh		;79eb   ; el penultimo
	jr nz,L_79C3		;79ed
	xor a			;79ef   ; busca al jugador, el corredor 0
	ld hl,04e2fh		;79f0   ; parrilla
	ld bc,0000ch		;79f3   ; doce puestos
	cpir		;79f6   ; busca el cero
	ld a,00bh		;79f8   ; su puesto
	sub c			;79fa
	ret			;79fb
coloca_motos:		; Las ocho en la parrilla, de dos en dos
	ld hl,(0cfb7h)		;79fc   ; la X de salida
	ld (07444h),hl		;79ff   ; variables parrilla
	ld hl,(0cfb9h)		;7a02   ; la Y
	ld (07446h),hl		;7a05
	ld iy,04e2fh		;7a08   ; los corredores por orden
	ld ix,08877h		;7a0c   ; la tabla de motos
	ld d,000h		;7a10
	ld b,004h		;7a12   ; cuatro filas
L_7A14:
	ld c,002h		;7a14   ; de dos
L_7A16:
	push ix		;7a16   ; borra la ficha
	pop hl			;7a18
	ld a,013h		;7a19   ; 19 bytes
L_7A1B:
	ld (hl),d			;7a1b   ; a cero
	inc hl			;7a1c
	dec a			;7a1d
	jr nz,L_7A1B		;7a1e
	ld (ix+000h),001h		;7a20   ; estado 1: corre
	ld hl,(07444h)		;7a24   ; variables parrilla
	bit 0,b		;7a27   ; las filas alternas...
	jr z,L_7A2E		;7a29
	ld e,008h		;7a2b   ; ocho pasos mas a la derecha
	add hl,de			;7a2d   ; los suma
L_7A2E:
	bit 0,c		;7a2e   ; y la primera de cada fila
	jr z,L_7A35		;7a30
	ld e,010h		;7a32   ; dieciseis mas
	add hl,de			;7a34   ; los suma
L_7A35:
	ld (ix+001h),l		;7a35   ; X
	ld (ix+002h),h		;7a38   ; X
	ld hl,(07446h)		;7a3b   ; y la Y
	ld (ix+003h),l		;7a3e   ; Y, parte baja
	ld (ix+004h),h		;7a41   ; y alta
	ld (ix+00dh),004h		;7a44   ; mirando hacia arriba
	ld e,(iy+000h)		;7a48   ; el corredor
	ld hl,090dch		;7a4b   ; como se pinta su moto
	add hl,de			;7a4e   ; en la tabla
	ld a,(hl)			;7a4f
	ld (ix+00eh),a		;7a50   ; la pinta
	ld a,b			;7a53   ; mas atras, mas tarda:
	add a,c			;7a54
	ex af,af'			;7a55
	call azar		;7a56   ; fila + lado + 0 a 3
	and 003h		;7a59   ; de 0 a 3
	ld l,a			;7a5b
	ex af,af'			;7a5c
	add a,l			;7a5d
	ld l,a			;7a5e
	ld a,e			;7a5f   ; es el jugador?
	and a			;7a60
	jr nz,L_7A6B		;7a61
	ld a,(0cfbbh)		;7a63   ; y corre el
	and a			;7a66
	jr nz,L_7A6B		;7a67
	ld l,000h		;7a69   ; el no espera
L_7A6B:
	ld (ix+010h),l		;7a6b   ; lo guarda en derrape
	ld (ix+011h),000h		;7a6e   ; vueltas + 1. El numero lo escribe 0x76E3
	ld (ix+012h),0feh		;7a72   ; el orden de paso, detras de todos
	ld e,013h		;7a76   ; la siguiente moto
	add ix,de		;7a78   ; 19 bytes mas alla
	inc iy		;7a7a
	dec c			;7a7c
	jr nz,L_7A16		;7a7d
	ld hl,(07446h)		;7a7f   ; la fila de atras
	ld e,010h		;7a82   ; dieciseis lineas
	add hl,de			;7a84
	ld (07446h),hl		;7a85   ; para la fila de atras
	dec b			;7a88
	jp nz,L_7A14		;7a89
	ld (ix+000h),0ffh		;7a8c   ; el final de la tabla
	ret			;7a90
menu_principal:		; El menu de entrada. Sale con p1: 0 empezar, 2 continuar con una clave, 0xFE nadie toca nada
	call borra_con_clase		;7a91   ; borra la pantalla
	ld a,0ffh		;7a94   ; nada elegido
	ld (0cfa1h),a		;7a96   ; p1
	ld (05bb2h),a		;7a99   ; cierra la lista del decorado 11
	ld a,009h		;7a9c   ; el decorado 9
	call pinta_decorado		;7a9e   ; lo pinta
	ld hl,00d07h		;7aa1   ; columna 13, fila 7
	ld a,031h		;7aa4   ; la tecla 1
	call opcion_de_menu		;7aa6

; ----------------------------------------------------------------------
; DATOS texto_7aa9: Texto: COMENZAR
;   0x7aa9..0x7ab2  (9 bytes)
DATA_texto_7aa9:
	defb 043h,04fh,04dh,045h,04eh,05ah,041h,052h,000h	; 7aa9  COMENZAR.

; ======================================================================
; CODIGO 0x7ab2..0x7ab8  (6 bytes)
; ======================================================================


	ld hl,01108h		;7ab2   ; columna 17, fila 8
	call escribe_en		;7ab5

; ----------------------------------------------------------------------
; DATOS texto_7ab8: Texto: CAMPEONATO
;   0x7ab8..0x7ac3  (11 bytes)
DATA_texto_7ab8:
	defb 043h,041h,04dh,050h,045h,04fh,04eh,041h,054h,04fh,000h	; 7ab8  CAMPEONATO.

; ======================================================================
; CODIGO 0x7ac3..0x7acb  (8 bytes)
; ======================================================================


	ld hl,00a0ah		;7ac3   ; columna 10, fila 10
	ld a,032h		;7ac6   ; la tecla 2
	call opcion_de_menu		;7ac8

; ----------------------------------------------------------------------
; DATOS texto_7acb: Texto: CONTINUAR
;   0x7acb..0x7ad5  (10 bytes)
DATA_texto_7acb:
	defb 043h,04fh,04eh,054h,049h,04eh,055h,041h,052h,000h	; 7acb  CONTINUAR.

; ======================================================================
; CODIGO 0x7ad5..0x7adb  (6 bytes)
; ======================================================================


	ld hl,00e0bh		;7ad5   ; columna 14, fila 11
	call escribe_en		;7ad8

; ----------------------------------------------------------------------
; DATOS texto_7adb: Texto: COMPETICION
;   0x7adb..0x7ae7  (12 bytes)
DATA_texto_7adb:
	defb 043h,04fh,04dh,050h,045h,054h,049h,043h,049h,04fh,04eh,000h	; 7adb  COMPETICION.

; ======================================================================
; CODIGO 0x7ae7..0x7af5  (14 bytes)
; ======================================================================


	call firma		;7ae7   ; la firma, abajo
	ld hl,01202h		;7aea   ; columna 18, fila 2
	ld a,001h		;7aed   ; letra doble
	ld (0c340h),a		;7aef   ; letra doble
	call escribe_en		;7af2

; ----------------------------------------------------------------------
; DATOS texto_7af5: Texto: A S P A R
;   0x7af5..0x7aff  (10 bytes)
DATA_texto_7af5:
	defb 041h,020h,053h,020h,050h,020h,041h,020h,052h,000h	; 7af5  A S P A R.

; ======================================================================
; CODIGO 0x7aff..0x7b0b  (12 bytes)
; ======================================================================


	ld a,000h		;7aff   ; letra normal
	ld (0c340h),a		;7b01   ; letra doble
	ld h,011h		;7b04   ; columna 17, fila 4
	ld l,004h		;7b06   ; fila 4
	call escribe_en		;7b08

; ----------------------------------------------------------------------
; DATOS texto_7b0b: Texto: G.P. MASTER
;   0x7b0b..0x7b17  (12 bytes)
DATA_texto_7b0b:
	defb 047h,02eh,050h,02eh,020h,04dh,041h,053h,054h,045h,052h,000h	; 7b0b  G.P. MASTER.

; ======================================================================
; CODIGO 0x7b17..0x7b1d  (6 bytes)
; ======================================================================


	call escribe_mandos		;7b17   ; y los mandos
L_7B1A:
	call espera_opcion		;7b1a   ; que tecla?

; ----------------------------------------------------------------------
; DATOS teclas_7b1d: Las teclas que valen aqui: 1234. El 0xFE es que se acabo
;   el tiempo
;   0x7b1d..0x7b23  (6 bytes)
DATA_teclas_7b1d:
	defb 031h,032h,033h,034h,0feh,0ffh	; 7b1d

; ======================================================================
; CODIGO 0x7b23..0x7b51  (46 bytes)
; ======================================================================


	cp 031h		;7b23   ; 1: comenzar
	jr z,L_7B3A		;7b25
	cp 032h		;7b27   ; 2: continuar
	jp z,L_7B44		;7b29
	cp 033h		;7b2c   ; 3: teclado
	jp z,elige_teclado		;7b2e
	cp 034h		;7b31   ; 4: joystick
	jp z,elige_joystick		;7b33
	ld a,0feh		;7b36   ; nadie ha tocado nada
	jr L_7B3B		;7b38
L_7B3A:
	xor a			;7b3a   ; un campeonato nuevo
L_7B3B:
	ld l,a			;7b3b   ; lo que se ha elegido
	ld h,000h		;7b3c
	ld (0cfa1h),hl		;7b3e   ; p1
	jp cortina		;7b41   ; cierra la cortina
L_7B44:
	ld a,(04e05h)		;7b44   ; hay uno empezado?
	and a			;7b47
	jp nz,L_7B3B		;7b48   ; si: sigue sin pedir clave
	ld hl,00013h		;7b4b   ; columna 0, fila 19
	call escribe_en		;7b4e

; ----------------------------------------------------------------------
; DATOS texto_7b51: Texto: CODIGO:
;   0x7b51..0x7b59  (8 bytes)
DATA_texto_7b51:
	defb 043h,04fh,044h,049h,047h,04fh,03ah,000h	; 7b51  CODIGO:.

; ======================================================================
; CODIGO 0x7b59..0x7c48  (239 bytes)
; ======================================================================


	ld hl,00014h		;7b59   ; la clave, debajo
	ld (0c301h),hl		;7b5c   ; posicion
	ld c,00fh		;7b5f   ; quince letras
	call lee_texto		;7b61   ; las lee
	cp 00fh		;7b64   ; tienen que ser quince
	jp nz,L_7C3F		;7b66
	ld ix,04e07h		;7b69   ; aqui va quedando la clave
	ld iy,0745ch		;7b6d   ; que dos letras hacen cada byte
	ld b,00bh		;7b71   ; once bytes
L_7B73:
	ld e,(iy+000h)		;7b73   ; la de los cuatro bits bajos
	inc iy		;7b76
	ld d,(iy+000h)		;7b78   ; y la de los altos
	inc iy		;7b7b
	ld a,d			;7b7d   ; la letra de los altos
	call valor_de_letra		;7b7e   ; su valor, o 0
	add a,a			;7b81   ; a la parte alta
	add a,a			;7b82
	add a,a			;7b83
	add a,a			;7b84   ; a los cuatro bits de arriba
	ld c,a			;7b85
	ld a,e			;7b86
	call valor_de_letra_2		;7b87   ; la otra
	add a,c			;7b8a   ; juntos
	ld (ix+000h),a		;7b8b   ; el byte
	inc ix		;7b8e
	djnz L_7B73		;7b90
	ld hl,04e07h		;7b92   ; los diez primeros...
	call suma_de_control		;7b95   ; dan la suma de control
	cp (hl)			;7b98   ; que es el undecimo
	jp nz,L_7C3F		;7b99
	ld de,07452h		;7b9c   ; el valor mas alto de cada uno
	ld hl,04e07h		;7b9f   ; clave
	ld b,00ah		;7ba2   ; diez
L_7BA4:
	ld a,(de)			;7ba4   ; se pasa?
	cp (hl)			;7ba5   ; el tope contra el byte
	inc de			;7ba6
	inc hl			;7ba7
	jp c,L_7C3F		;7ba8
	djnz L_7BA4		;7bab
	call borra_codigo		;7bad   ; borra el CODIGO
	ld hl,04e07h		;7bb0   ; el primer byte
	ld d,000h		;7bb3
	ld e,(hl)			;7bb5   ; el circuito
	ld c,e			;7bb6   ; con su bit 3
	res 3,e		;7bb7   ; el circuito que viene
	ld (0cfa5h),de		;7bb9   ; p3
	inc hl			;7bbd
	ld e,(hl)			;7bbe   ; las motos que quedan
	ld (0cfa7h),de		;7bbf   ; p4
	ld a,e			;7bc3   ; circuito 0 y ninguna moto: no vale
	or d			;7bc4   ; los dos a cero?
	jp z,L_7C3F		;7bc5
	bit 3,c		;7bc8   ; bit 3: hay cuatro corredores
	jr z,L_7BF0		;7bca
	ld a,(04e10h)		;7bcc   ; los puntos del cuarto
	ld e,a			;7bcf
	ld b,00ch		;7bd0   ; doce corredores
L_7BD2:
	push hl			;7bd2   ; los demas, al azar
	call azar		;7bd3   ; al azar
	pop hl			;7bd6
	and 00fh		;7bd7   ; de 0 a 15
	inc a			;7bd9   ; por debajo del cuarto
	sub e			;7bda   ; lo que sobra
	neg		;7bdb
	jp p,L_7BE1		;7bdd
	xor a			;7be0   ; o cero
L_7BE1:
	ld c,a			;7be1   ; se los da
	ld a,b			;7be2
	dec a			;7be3
	call puntos_de		;7be4   ; al corredor B - 1
	djnz L_7BD2		;7be7
	ld e,004h		;7be9   ; y los cuatro primeros
	call pone_puntos		;7beb   ; cuatro parejas
	jr L_7C1E		;7bee
L_7BF0:
	call puntos_a_cero		;7bf0   ; todos a cero
	ld e,003h		;7bf3   ; los tres primeros
	call pone_puntos		;7bf5   ; tres parejas
	ld hl,04e0fh		;7bf8   ; el ultimo de los tres
	ld a,(hl)			;7bfb   ; corredor o puntos del tercero
	inc hl			;7bfc
	sub 003h		;7bfd   ; de 3 en adelante, tantos
	ld b,a			;7bff
	ld a,(hl)			;7c00
	dec hl			;7c01
	dec hl			;7c02
	ld (09410h),a		;7c03   ; los del jugador
	ld c,a			;7c06
	ld a,(hl)			;7c07   ; los del segundo de la clave
	sub c			;7c08   ; la diferencia
	rr a		;7c09   ; la mitad
	jr z,L_7C0E		;7c0b
	inc a			;7c0d
L_7C0E:
	add a,c			;7c0e   ; entre los dos
	ld c,a			;7c0f
	ld de,00010h		;7c10   ; 16 bytes por corredor
	ld hl,09410h		;7c13   ; el jugador
L_7C16:
	add hl,de			;7c16   ; el siguiente que no tenga
	ld a,(hl)			;7c17   ; tiene puntos?
	and a			;7c18
	jr nz,L_7C16		;7c19
	ld (hl),c			;7c1b   ; esos puntos
	djnz L_7C16		;7c1c
L_7C1E:
	call ordena_puntos		;7c1e   ; ordena la clasificacion
	ld a,001h		;7c21   ; en marcha
	ld (04e05h),a		;7c23   ; campeonato empezado
	inc a			;7c26   ; sale con un 2
	jp L_7B3B		;7c27
pone_puntos:		; Reparte E parejas de la clave: corredor y puntos
	ld hl,04e09h		;7c2a   ; detras del circuito y las motos
L_7C2D:
	ld a,(hl)			;7c2d   ; el corredor
	inc hl			;7c2e
	ld c,(hl)			;7c2f   ; y sus puntos
	inc hl			;7c30
	call puntos_de		;7c31   ; se los pone
	dec e			;7c34
	jr nz,L_7C2D		;7c35
	ret			;7c37
puntos_de:		; C puntos al corredor A
	push hl			;7c38
	call ficha_corredor		;7c39   ; su ficha
	ld (hl),c			;7c3c   ; el primer byte
	pop hl			;7c3d
	ret			;7c3e
L_7C3F:
	call borra_codigo		;7c3f   ; borra lo escrito
	ld hl,00013h		;7c42   ; columna 0, fila 19
	call escribe_en		;7c45

; ----------------------------------------------------------------------
; DATOS texto_7c48: Texto: CLAVE ERRONEA
;   0x7c48..0x7c56  (14 bytes)
DATA_texto_7c48:
	defb 043h,04ch,041h,056h,045h,020h,045h,052h,052h,04fh,04eh,045h,041h,000h	; 7c48  CLAVE ERRONEA.

; ======================================================================
; CODIGO 0x7c56..0x7c66  (16 bytes)
; ======================================================================


	ld a,007h		;7c56   ; un pitido
	call escribe_letra		;7c58   ; lo toca
	ld a,000h		;7c5b   ; A = 0: 256 vueltas de espera
	call espera_tandas		;7c5d
	ld hl,00013h		;7c60   ; columna 0, fila 19
	call escribe_en		;7c63

; ----------------------------------------------------------------------
; DATOS texto_7c66: 13 espacios, para borrar
;   0x7c66..0x7c74  (14 bytes)
DATA_texto_7c66:
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,000h	; 7c66               .

; ======================================================================
; CODIGO 0x7c74..0x7c7d  (9 bytes)
; ======================================================================


	jp L_7B1A		;7c74   ; otra vez al menu
borra_codigo:		; Borra las dos filas del codigo
	ld hl,00013h		;7c77   ; columna 0, fila 19
	call escribe_en		;7c7a

; ----------------------------------------------------------------------
; DATOS texto_7c7d: 7 espacios, para borrar
;   0x7c7d..0x7c85  (8 bytes)
DATA_texto_7c7d:
	defb 020h,020h,020h,020h,020h,020h,020h,000h	; 7c7d         .

; ======================================================================
; CODIGO 0x7c85..0x7c8b  (6 bytes)
; ======================================================================


	ld hl,00014h		;7c85   ; columna 0, fila 20
	call escribe_en		;7c88

; ----------------------------------------------------------------------
; DATOS texto_7c8b: 15 espacios, para borrar
;   0x7c8b..0x7c9b  (16 bytes)
DATA_texto_7c8b:
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,000h	; 7c8b                 .

; ======================================================================
; CODIGO 0x7c9b..0x7d18  (125 bytes)
; ======================================================================


	ret			;7c9b
elige_joystick:		; Las cinco primeras teclas son las de la palanca; pide la pausa y el abandono
	ld a,001h		;7c9c
	ld (0744ah),a		;7c9e   ; apunta que es joystick
	call escribe_mandos		;7ca1   ; lo marca en el menu
	ld de,08e93h		;7ca4   ; donde estan las teclas
	ld hl,0744bh		;7ca7   ; las de la palanca
	ld bc,00007h		;7caa   ; siete
	ldir		;7cad   ; cinco y dos a 0xFF
	ld ix,08e98h		;7caf   ; la sexta
	ld hl,0912ah		;7cb3   ; PAUSA:
	ld b,002h		;7cb6   ; pide dos
	jr L_7CD7		;7cb8
elige_teclado:		; Pide las siete teclas
	xor a			;7cba
	ld (0744ah),a		;7cbb   ; apunta que es teclado
	call escribe_mandos		;7cbe   ; lo marca en el menu
	ld hl,08e93h		;7cc1   ; borra las siete
	ld d,h			;7cc4
	ld e,l			;7cc5
	inc de			;7cc6
	ld (hl),0ffh		;7cc7   ; 0xFF: sin elegir
	ld bc,00006h		;7cc9   ; las otras seis
	ldir		;7ccc
	ld ix,08e93h		;7cce   ; desde la primera
	ld hl,090f2h		;7cd2   ; ARRIBA:
	ld b,007h		;7cd5   ; siete
L_7CD7:
	call pide_tecla		;7cd7   ; pide una
	djnz L_7CD7		;7cda
	jp L_7B1A		;7cdc   ; otra vez al menu
pide_tecla:		; Escribe el nombre y espera una que no este elegida. La guarda en IX
	call escribe_nombre		;7cdf   ; el nombre
	push hl			;7ce2
	push bc			;7ce3
L_7CE4:
	call espera_tecla		;7ce4   ; espera a que se pulse
	ld hl,(0c30eh)		;7ce7   ; L = el numero de tecla, H = la letra
	call pitido		;7cea   ; un pitido
	pop bc			;7ced
	push bc			;7cee
	push hl			;7cef
	ld a,l			;7cf0
	call tecla_repetida		;7cf1   ; ya elegida?
	pop hl			;7cf4
	jr c,L_7CE4		;7cf5   ; si: otra
	ld (ix+000h),a		;7cf7   ; la guarda
	inc ix		;7cfa
	ld a,h			;7cfc
	call letra_visible		;7cfd   ; la que se pueda escribir
	call escribe_letra		;7d00   ; escribe su letra
L_7D03:
	call tecla_ahora		;7d03   ; espera a que se suelte
	jr nz,L_7D03		;7d06
	ld e,002h		;7d08   ; y un poco mas
L_7D0A:
	ld a,00fh		;7d0a   ; quince tandas
	call espera_tandas		;7d0c
	dec e			;7d0f
	jr nz,L_7D0A		;7d10
	ld hl,00014h		;7d12   ; borra la fila
	call escribe_en		;7d15

; ----------------------------------------------------------------------
; DATOS texto_7d18: 19 espacios, para borrar
;   0x7d18..0x7d2c  (20 bytes)
DATA_texto_7d18:
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,000h	; 7d18                     .

; ======================================================================
; CODIGO 0x7d2c..0x7d90  (100 bytes)
; ======================================================================


	pop bc			;7d2c
	pop hl			;7d2d
	ret			;7d2e
letra_visible:		; Los signos y las teclas sin letra se escriben con el cuadro 0x2C
	cp 030h		;7d2f   ; antes del 0
	jr c,L_7D3D		;7d31
	cp 05ah		;7d33   ; despues de la Y. La Z tambien sale como un cuadro
	jr nc,L_7D3D		;7d35
	cp 041h		;7d37   ; una letra
	ret nc			;7d39
	cp 03ah		;7d3a   ; una cifra
	ret c			;7d3c
L_7D3D:
	ld a,02ch		;7d3d   ; el cuadro
	ret			;7d3f
tecla_repetida:		; Carry si A ya esta entre las elegidas
	ld d,a			;7d40
	ld a,007h		;7d41   ; siete menos las que faltan
	sub b			;7d43   ; las que ya van
	ld e,a			;7d44
	ld a,d			;7d45
	ret z			;7d46
	ld hl,08e93h		;7d47   ; desde la primera
L_7D4A:
	cp (hl)			;7d4a   ; es esta?
	inc hl			;7d4b
	ccf			;7d4c   ; el carry, al reves
	ret z			;7d4d
	dec e			;7d4e
	jr nz,L_7D4A		;7d4f
	and a			;7d51
	ret			;7d52
escribe_nombre:		; El texto de HL, hasta un cero, en la fila 20
	ld de,00014h		;7d53   ; fila 20, columna 0
	ld (0c301h),de		;7d56   ; posicion
L_7D5A:
	ld a,(hl)			;7d5a   ; una letra
	inc hl			;7d5b
	and a			;7d5c
	ret z			;7d5d
	call escribe_letra		;7d5e   ; la escribe
	jr L_7D5A		;7d61
suma_nibbles:		; La suma de control: los dos nibbles de A, en C con xor
	push af			;7d63
	call suma_nibble		;7d64
	pop af			;7d67
	rra			;7d68
	rra			;7d69
	rra			;7d6a
	rra			;7d6b   ; los cuatro bits altos
suma_nibble:
	and 00fh		;7d6c   ; los cuatro bits bajos
	xor c			;7d6e   ; con lo que llevaba
	ld c,a			;7d6f
	ret			;7d70
valor_de_letra:		; La letra A de lo tecleado, de 0 a 15. A = 0 da 0
	and a			;7d71
	ret z			;7d72
valor_de_letra_2:		; Igual, contando la 0
	ld hl,0c318h		;7d73   ; lo que se ha escrito
	add a,l			;7d76
	ld l,a			;7d77
	ld a,(hl)			;7d78   ; la letra
	sub 030h		;7d79   ; una cifra
	cp 00ah		;7d7b   ; del 0 al 9
	ret c			;7d7d
	sub 007h		;7d7e   ; o de la A en adelante
	ret			;7d80
opcion_de_menu:		; Escribe la tecla A y, tres columnas a la derecha, el texto que va detras del call
	ld (0c301h),hl		;7d81   ; posicion
	call escribe_letra		;7d84   ; la tecla
	inc h			;7d87
	inc h			;7d88
	inc h			;7d89   ; tres columnas mas
	ld (0c301h),hl		;7d8a   ; posicion
	jp escribe_texto		;7d8d

; ----------------------------------------------------------------------
; DATOS letra_visible_vieja: Otra copia de 0x7D2F, que deja pasar el .. No
;   lleva a ella ninguna instruccion
;   0x7d90..0x7da1  (17 bytes)
DATA_letra_visible_vieja:
	defb 0feh,030h,038h,00ah,0feh,05bh,030h,006h,0feh,041h,0d0h,0feh,03ah,0d8h,03eh,02ch	; 7d90  .08..[0..A..:.>,
	defb 0c9h	; 7da0

; ======================================================================
; CODIGO 0x7da1..0x7e44  (163 bytes)
; ======================================================================


hace_clave:		; Monta la clave del campeonato en 0x4E07
	ld ix,04000h		;7da1   ; en 0x4000, el bufer de la pista
	ld a,(08e9dh)		;7da5   ; el circuito que viene
	ld (ix+000h),a		;7da8   ; primer byte
	inc ix		;7dab
	ld a,(0cfa5h)		;7dad   ; las motos
	ld (ix+000h),a		;7db0   ; segundo
	inc ix		;7db3
	xor a			;7db5
	call puesto_de		;7db6   ; el puesto del jugador
	ld (ix+006h),a		;7db9   ; al septimo byte. Lo pisa lo que viene despues
	cp 005h		;7dbc   ; entre los cinco primeros?
	jr nc,L_7DCB		;7dbe
	set 3,(ix-002h)		;7dc0   ; si: bit 3
	ld b,004h		;7dc4   ; cuatro corredores con sus puntos
	call apunta_puntos		;7dc6   ; cuatro
	jr L_7DDA		;7dc9
L_7DCB:
	ld b,003h		;7dcb   ; no: tres
	call apunta_puntos		;7dcd   ; tres
	inc ix		;7dd0   ; deja uno vacio
	ld a,(09410h)		;7dd2   ; los puntos del jugador
	ld (ix+000h),a		;7dd5   ; sus puntos
	inc ix		;7dd8
L_7DDA:
	ld hl,04000h		;7dda   ; la suma de los diez
	call suma_de_control		;7ddd   ; diez bytes
	ld (ix+000h),a		;7de0   ; el undecimo
	ld hl,04000h		;7de3   ; desde el primero
	ld de,0745ch		;7de6   ; que dos letras hacen cada uno
	ld b,00bh		;7de9   ; once
L_7DEB:
	call reparte_byte		;7deb   ; uno
	inc hl			;7dee
	inc de			;7def
	djnz L_7DEB		;7df0
	ret			;7df2
reparte_byte:		; Los cuatro bits bajos a una letra y los altos a otra
	ld a,(hl)			;7df3   ; el byte
	call guarda_nibble		;7df4   ; los cuatro bits bajos
	inc de			;7df7
	ld a,(de)			;7df8   ; la otra letra
	and a			;7df9   ; 0: los altos van siempre a cero
	ret z			;7dfa
	ld a,(hl)			;7dfb
	rra			;7dfc   ; los altos
	rra			;7dfd
	rra			;7dfe
	rra			;7dff   ; los cuatro altos
guarda_nibble:		; Los cuatro bits de A, en la letra que diga la tabla
	push hl			;7e00
	and 00fh		;7e01   ; cuatro bits
	ld c,a			;7e03
	ld a,(de)			;7e04   ; que letra es
	ld hl,04e07h		;7e05   ; clave
	add a,l			;7e08
	ld l,a			;7e09   ; las letras, en 0x4E07
	ld (hl),c			;7e0a   ; la guarda
	pop hl			;7e0b
	ret			;7e0c
suma_de_control:		; C = 10 y los veinte nibbles, con xor
	ld b,00ah		;7e0d   ; diez bytes
	ld c,00ah		;7e0f   ; empieza en 10
L_7E11:
	ld a,(hl)			;7e11   ; un byte
	inc hl			;7e12
	call suma_nibbles		;7e13   ; sus dos nibbles
	djnz L_7E11		;7e16
	ret			;7e18
apunta_puntos:		; Los B primeros de la clasificacion: corredor y puntos
	ld hl,08950h		;7e19   ; la clasificacion
L_7E1C:
	ld a,(hl)			;7e1c
	inc hl			;7e1d
	ld (ix+000h),a		;7e1e   ; el corredor
	inc ix		;7e21
	call puntos_que_tiene		;7e23   ; sus puntos
	ld (ix+000h),a		;7e26   ; y los puntos
	inc ix		;7e29
	djnz L_7E1C		;7e2b
	ret			;7e2d
puesto_de_la_moto:		; En que sitio de la lista 0x8950 esta el jugador
	ld a,(07e44h)		;7e2e   ; moto del jugador
puesto_de:		; En que sitio esta A. 0xFF si no esta
	push hl			;7e31
	push de			;7e32
	ld hl,0895bh		;7e33   ; desde el ultimo
	ld e,00bh		;7e36   ; doce puestos
L_7E38:
	cp (hl)			;7e38   ; es el?
	jr z,L_7E40		;7e39
	dec hl			;7e3b
	dec e			;7e3c
	jp p,L_7E38		;7e3d
L_7E40:
	ld a,e			;7e40   ; 0xFF si no ha salido
	pop de			;7e41
	pop hl			;7e42
	ret			;7e43

; ----------------------------------------------------------------------
; DATOS moto_del_jugador: El puesto de la parrilla donde sale, que es el
;   numero de su moto
;   0x7e44..0x7e45  (1 bytes)
DATA_moto_del_jugador:
	defb 000h	; 7e44

; ======================================================================
; CODIGO 0x7e45..0x7eb5  (112 bytes)
; ======================================================================


puntos_que_tiene:		; A = los puntos del corredor A
	push hl			;7e45
	call ficha_corredor		;7e46   ; su ficha
	ld a,(hl)			;7e49   ; los puntos
	pop hl			;7e4a
	ret			;7e4b
ficha_corredor:		; HL = la ficha del corredor A
	add a,a			;7e4c   ; 16 bytes por corredor
	add a,a			;7e4d
	add a,a			;7e4e
	add a,a			;7e4f   ; por dieciseis
	ld hl,09410h		;7e50   ; corredores
	add a,l			;7e53
	ld l,a			;7e54
	ld a,000h		;7e55
	adc a,h			;7e57
	ld h,a			;7e58   ; desde 0x9410
	ret			;7e59
ordena_puntos:		; La lista 0x8950, por puntos
	ld ix,04e07h		;7e5a   ; los puntos de los doce...
	ld hl,09410h		;7e5e   ; corredores
	ld de,00010h		;7e61   ; el siguiente
	ld b,00ch		;7e64   ; ...en fila
L_7E66:
	ld a,(hl)			;7e66
	ld (ix+000h),a		;7e67   ; a la lista
	inc ix		;7e6a
	add hl,de			;7e6c
	djnz L_7E66		;7e6d
	ld ix,08950h		;7e6f   ; el orden
	ld d,00ch		;7e73   ; doce
L_7E75:
	ld e,000h		;7e75   ; menos no se puede
	call el_que_mas		;7e77   ; el que mas tenga
	ld (ix+000h),a		;7e7a   ; el siguiente del orden
	inc ix		;7e7d
	dec d			;7e7f
	jr nz,L_7E75		;7e80
	ret			;7e82
el_que_mas:		; A = el corredor con mas puntos de los que quedan. Le deja un 0xFF
	ld hl,04e12h		;7e83   ; desde el ultimo
	ld b,00ch		;7e86   ; doce
	ld c,0ffh		;7e88   ; ninguno
L_7E8A:
	ld a,(hl)			;7e8a   ; ya sacado
	inc a			;7e8b
	jr z,L_7E95		;7e8c
	dec a			;7e8e
	cp e			;7e8f   ; empata o gana: se queda el mas bajo de la tabla
	jr c,L_7E95		;7e90
	ld e,a			;7e92   ; el mejor hasta ahora
	ld c,b			;7e93
	dec c			;7e94   ; y quien es
L_7E95:
	dec hl			;7e95
	djnz L_7E8A		;7e96
	ld hl,04e07h		;7e98   ; clave
	add hl,bc			;7e9b
	ld (hl),0ffh		;7e9c   ; ya no cuenta
	ld a,c			;7e9e   ; el corredor
	ret			;7e9f
escribe_mandos:		; TECLADO y JOYSTICK, con el signo ; en el elegido
	ld d,03bh		;7ea0   ; el teclado, elegido
	ld e,034h		;7ea2   ; y el 4 para el joystick
	ld a,(0744ah)		;7ea4   ; joystick
	and a			;7ea7
	jr z,L_7EAE		;7ea8
	ld d,033h		;7eaa   ; al reves
	ld e,03bh		;7eac   ; el joystick, elegido
L_7EAE:
	ld hl,0070dh		;7eae   ; columna 7, fila 13
	ld a,d			;7eb1
	call opcion_de_menu		;7eb2   ; TECLADO

; ----------------------------------------------------------------------
; DATOS texto_7eb5: Texto: TECLADO
;   0x7eb5..0x7ebd  (8 bytes)
DATA_texto_7eb5:
	defb 054h,045h,043h,04ch,041h,044h,04fh,000h	; 7eb5  TECLADO.

; ======================================================================
; CODIGO 0x7ebd..0x7ec4  (7 bytes)
; ======================================================================


	ld hl,00410h		;7ebd   ; columna 4, fila 16
	ld a,e			;7ec0
	call opcion_de_menu		;7ec1   ; JOYSTICK

; ----------------------------------------------------------------------
; DATOS texto_7ec4: Texto: JOYSTICK
;   0x7ec4..0x7ecd  (9 bytes)
DATA_texto_7ec4:
	defb 04ah,04fh,059h,053h,054h,049h,043h,04bh,000h	; 7ec4  JOYSTICK.

; ======================================================================
; CODIGO 0x7ecd..0x7ef2  (37 bytes)
; ======================================================================


	ret			;7ecd
puntos_a_cero:		; Los doce corredores
	ld hl,09410h		;7ece   ; corredores
	ld de,00010h		;7ed1
	ld b,00ch		;7ed4   ; doce
L_7ED6:
	ld (hl),000h		;7ed6   ; el primer byte de la ficha
	add hl,de			;7ed8
	djnz L_7ED6		;7ed9
	ret			;7edb
menu_competicion:		; Entre carrera y carrera. Sale con p1 de 1 a 5, 0xFE para el menu principal
	xor a			;7edc   ; el jugador, en el puesto 0
	ld (07e44h),a		;7edd   ; moto del jugador
	ld a,02eh		;7ee0   ; el decorado 11 sigue
	ld (05bb2h),a		;7ee2   ; fin del menu
	ld a,00bh		;7ee5   ; el decorado 11
	call pinta_decorado		;7ee7   ; lo pinta
	ld hl,01004h		;7eea   ; columna 16, fila 4
	ld a,031h		;7eed   ; la tecla 1
	call opcion_de_menu		;7eef

; ----------------------------------------------------------------------
; DATOS texto_7ef2: Texto: PRACTICAR
;   0x7ef2..0x7efc  (10 bytes)
DATA_texto_7ef2:
	defb 050h,052h,041h,043h,054h,049h,043h,041h,052h,000h	; 7ef2  PRACTICAR.

; ======================================================================
; CODIGO 0x7efc..0x7f04  (8 bytes)
; ======================================================================


	ld hl,00d07h		;7efc   ; columna 13, fila 7
	ld a,032h		;7eff   ; la tecla 2
	call opcion_de_menu		;7f01

; ----------------------------------------------------------------------
; DATOS texto_7f04: Texto: ENTRENAMIENTOS
;   0x7f04..0x7f13  (15 bytes)
DATA_texto_7f04:
	defb 045h,04eh,054h,052h,045h,04eh,041h,04dh,049h,045h,04eh,054h,04fh,053h,000h	; 7f04  ENTRENAMIENTOS.

; ======================================================================
; CODIGO 0x7f13..0x7f19  (6 bytes)
; ======================================================================


	ld hl,01108h		;7f13   ; columna 17, fila 8
	call escribe_en		;7f16

; ----------------------------------------------------------------------
; DATOS texto_7f19: Texto: OFICIALES
;   0x7f19..0x7f23  (10 bytes)
DATA_texto_7f19:
	defb 04fh,046h,049h,043h,049h,041h,04ch,045h,053h,000h	; 7f19  OFICIALES.

; ======================================================================
; CODIGO 0x7f23..0x7f2b  (8 bytes)
; ======================================================================


	ld hl,00a0ah		;7f23   ; columna 10, fila 10
	ld a,033h		;7f26   ; la tecla 3
	call opcion_de_menu		;7f28

; ----------------------------------------------------------------------
; DATOS texto_7f2b: Texto: CLASIFICACION
;   0x7f2b..0x7f39  (14 bytes)
DATA_texto_7f2b:
	defb 043h,04ch,041h,053h,049h,046h,049h,043h,041h,043h,049h,04fh,04eh,000h	; 7f2b  CLASIFICACION.

; ======================================================================
; CODIGO 0x7f39..0x7f3f  (6 bytes)
; ======================================================================


	ld hl,00e0bh		;7f39   ; columna 14, fila 11
	call escribe_en		;7f3c

; ----------------------------------------------------------------------
; DATOS texto_7f3f: Texto: MUNDIAL
;   0x7f3f..0x7f47  (8 bytes)
DATA_texto_7f3f:
	defb 04dh,055h,04eh,044h,049h,041h,04ch,000h	; 7f3f  MUNDIAL.

; ======================================================================
; CODIGO 0x7f47..0x7f4f  (8 bytes)
; ======================================================================


	ld hl,0070dh		;7f47   ; columna 7, fila 13
	ld a,034h		;7f4a   ; la tecla 4
	call opcion_de_menu		;7f4c

; ----------------------------------------------------------------------
; DATOS texto_7f4f: Texto: VER CIRCUITO
;   0x7f4f..0x7f5c  (13 bytes)
DATA_texto_7f4f:
	defb 056h,045h,052h,020h,043h,049h,052h,043h,055h,049h,054h,04fh,000h	; 7f4f  VER CIRCUITO.

; ======================================================================
; CODIGO 0x7f5c..0x7f64  (8 bytes)
; ======================================================================


	ld hl,00410h		;7f5c   ; columna 4, fila 16
	ld a,035h		;7f5f   ; la tecla 5
	call opcion_de_menu		;7f61

; ----------------------------------------------------------------------
; DATOS texto_7f64: Texto: DEMO
;   0x7f64..0x7f69  (5 bytes)
DATA_texto_7f64:
	defb 044h,045h,04dh,04fh,000h	; 7f64

; ======================================================================
; CODIGO 0x7f69..0x7f71  (8 bytes)
; ======================================================================


	ld hl,00113h		;7f69   ; columna 1, fila 19
	ld a,036h		;7f6c   ; la tecla 6
	call opcion_de_menu		;7f6e

; ----------------------------------------------------------------------
; DATOS texto_7f71: Texto: MENU PRINCIPAL
;   0x7f71..0x7f80  (15 bytes)
DATA_texto_7f71:
	defb 04dh,045h,04eh,055h,020h,050h,052h,049h,04eh,043h,049h,050h,041h,04ch,000h	; 7f71  MENU PRINCIPAL.

; ======================================================================
; CODIGO 0x7f80..0x7f83  (3 bytes)
; ======================================================================


	call espera_opcion		;7f80   ; que tecla?

; ----------------------------------------------------------------------
; DATOS teclas_7f83: Las teclas que valen aqui: 123456. El 0xFE es que se
;   acabo el tiempo
;   0x7f83..0x7f8b  (8 bytes)
DATA_teclas_7f83:
	defb 031h,032h,033h,034h,035h,036h,0feh,0ffh	; 7f83  123456..

; ======================================================================
; CODIGO 0x7f8b..0x7fe5  (90 bytes)
; ======================================================================


	cp 0feh		;7f8b   ; nadie toca nada...
	jr nz,L_7F91		;7f8d
	ld a,035h		;7f8f   ; es la demostracion
L_7F91:
	sub 030h		;7f91   ; de 1 a 6
	ld l,a			;7f93
	ld h,000h		;7f94
	ld (0cfa1h),hl		;7f96   ; p1
	ld a,0feh		;7f99   ; sin tiempo de entrenamientos
	ld (078aah),a		;7f9b   ; mejor del jugador
	ret			;7f9e
escribe_corredor:		; El nombre del corredor A
	call ficha_corredor		;7f9f   ; su ficha
	inc hl			;7fa2
	jr L_7FB7		;7fa3
escribe_corredor_centrado:		; Con los espacios que diga su segundo byte
	push bc			;7fa5
	call ficha_corredor		;7fa6   ; su ficha
	inc hl			;7fa9   ; los espacios
	ld b,(hl)			;7faa   ; cuantos
	dec b			;7fab
	inc b			;7fac
	jr z,L_7FB6		;7fad
L_7FAF:
	ld a,020h		;7faf   ; un espacio
	call escribe_letra		;7fb1   ; lo escribe
	djnz L_7FAF		;7fb4
L_7FB6:
	pop bc			;7fb6
L_7FB7:
	inc hl			;7fb7   ; el nombre, hasta el cero
	ld a,(hl)			;7fb8   ; una letra
	and a			;7fb9
	ret z			;7fba
	call escribe_letra		;7fbb   ; la escribe
	jr L_7FB7		;7fbe
escribe_puntos:		; B filas de la clasificacion, desde el puesto C + 1. HL = quienes
	ld a,c			;7fc0   ; al ld de 0x7FD9
	ld (07fdah),a		;7fc1   ; cambia la instruccion de 0x7FD9
L_7FC4:
	ld a,(hl)			;7fc4   ; el corredor
	ld (07fe9h),a		;7fc5   ; al de 0x7FE8 y al de 0x7FFB
	inc hl			;7fc8
	push hl			;7fc9
	push bc			;7fca
	ld hl,(0c301h)		;7fcb   ; la fila siguiente
	inc l			;7fce
	ld h,002h		;7fcf   ; columna 2
	ld (0c301h),hl		;7fd1   ; posicion
	ld a,002h		;7fd4   ; dos cifras
	ld (0c341h),a		;7fd6   ; formato numeros
	ld a,000h		;7fd9   ; el puesto
	inc a			;7fdb   ; el siguiente
	ld (07fdah),a		;7fdc   ; cambia la instruccion de 0x7FD9
	call escribe_byte		;7fdf   ; lo escribe
	call escribe_texto		;7fe2   ; dos espacios

; ----------------------------------------------------------------------
; DATOS texto_7fe5: 2 espacios, para borrar
;   0x7fe5..0x7fe8  (3 bytes)
DATA_texto_7fe5:
	defb 020h,020h,000h	; 7fe5

; ======================================================================
; CODIGO 0x7fe8..0x803a  (82 bytes)
; ======================================================================


	ld a,000h		;7fe8   ; el corredor
	call escribe_corredor		;7fea   ; su nombre
L_7FED:
	ld a,(0c302h)		;7fed   ; rellena con puntos...
	cp 01ah		;7ff0   ; hasta la columna 26
	jr z,L_7FFB		;7ff2
	ld a,02eh		;7ff4   ; un punto
	call escribe_letra		;7ff6
	jr L_7FED		;7ff9
L_7FFB:
	ld a,(07fe9h)		;7ffb   ; el corredor
	inc ix		;7ffe   ; no se usa
	call puntos_que_tiene		;8000   ; sus puntos
	call escribe_byte		;8003   ; los escribe
	xor a			;8006   ; otra vez sin formato
	ld (0c341h),a		;8007   ; numeros sin ceros
	pop bc			;800a
	pop hl			;800b
	djnz $-72		;800c   ; quedan
	ret			;800e
clasificacion_mundial:		; La del campeonato: los cuatro primeros y, si el jugador va detras, su puesto. Al acabar el ultimo premio da la clave
	call borra_pantalla		;800f   ; borra la pantalla
	call nada		;8012   ; (no hace nada)
	ld a,(0cfa7h)		;8015   ; el circuito que viene
	ld (08e9dh),a		;8018   ; para la ficha
	call ordena_puntos		;801b   ; por puntos
	xor a			;801e   ; el jugador, el corredor 0
	call puesto_de		;801f
	ld (07e44h),a		;8022   ; su puesto
	ld a,008h		;8025   ; los decorados 8 y 7
	call pinta_decorado		;8027   ; el 8
	ld a,007h		;802a
	call pinta_decorado		;802c   ; y el 7
	ld a,001h		;802f   ; letra doble
	ld (0c340h),a		;8031   ; letra doble
	ld hl,00704h		;8034   ; columna 7, fila 4
	call escribe_en		;8037

; ----------------------------------------------------------------------
; DATOS texto_803a: Texto: CAMPEONATO DEL MUNDO
;   0x803a..0x804f  (21 bytes)
DATA_texto_803a:
	defb 043h,041h,04dh,050h,045h,04fh,04eh,041h,054h,04fh,020h,044h,045h,04ch,020h,04dh,055h,04eh,044h,04fh,000h	; 803a  CAMPEONATO DEL MUNDO.

; ======================================================================
; CODIGO 0x804f..0x8055  (6 bytes)
; ======================================================================


	ld hl,00706h		;804f   ; columna 7, fila 6
	call escribe_en		;8052

; ----------------------------------------------------------------------
; DATOS texto_8055: Texto: DE VELOCIDAD 80 C.C.
;   0x8055..0x806a  (21 bytes)
DATA_texto_8055:
	defb 044h,045h,020h,056h,045h,04ch,04fh,043h,049h,044h,041h,044h,020h,038h,030h,020h,043h,02eh,043h,02eh,000h	; 8055  DE VELOCIDAD 80 C.C..

; ======================================================================
; CODIGO 0x806a..0x8074  (10 bytes)
; ======================================================================


	xor a			;806a
	ld (0c340h),a		;806b   ; letra doble
	ld hl,0040ch		;806e   ; columna 4, fila 12
	call escribe_en		;8071

; ----------------------------------------------------------------------
; DATOS texto_8074: Texto: CLASIFICACION
;   0x8074..0x8083  (15 bytes)
DATA_texto_8074:
	defb 043h,04ch,041h,053h,049h,046h,049h,043h,041h,043h,049h,04fh,04eh,020h,000h	; 8074  CLASIFICACION .

; ======================================================================
; CODIGO 0x8083..0x808d  (10 bytes)
; ======================================================================


	ld a,(08e9dh)		;8083   ; ya se han corrido los siete?
	cp 007h		;8086   ; siete
	jr nz,$+19		;8088
	call escribe_texto		;808a

; ----------------------------------------------------------------------
; DATOS texto_808d: Texto: DEFINITIVA
;   0x808d..0x8099  (12 bytes)
DATA_texto_808d:
	defb 020h,044h,045h,046h,049h,04eh,049h,054h,049h,056h,041h,000h	; 808d   DEFINITIVA.

; ======================================================================
; CODIGO 0x8099..0x809e  (5 bytes)
; ======================================================================


	jr $+17		;8099
L_809B:
	call escribe_texto		;809b

; ----------------------------------------------------------------------
; DATOS texto_809e: Texto: PROVISIONAL
;   0x809e..0x80aa  (12 bytes)
DATA_texto_809e:
	defb 050h,052h,04fh,056h,049h,053h,049h,04fh,04eh,041h,04ch,000h	; 809e  PROVISIONAL.

; ======================================================================
; CODIGO 0x80aa..0x80b6  (12 bytes)
; ======================================================================


L_80AA:
	ld a,(08e9dh)		;80aa
	and a			;80ad   ; el primero todavia?
	jr nz,$+55		;80ae
	ld hl,00810h		;80b0   ; no ha empezado
	call escribe_en		;80b3

; ----------------------------------------------------------------------
; DATOS texto_80b6: Texto: NO HA COMENZADO
;   0x80b6..0x80c7  (17 bytes)
DATA_texto_80b6:
	defb 020h,04eh,04fh,020h,048h,041h,020h,043h,04fh,04dh,045h,04eh,05ah,041h,044h,04fh,000h	; 80b6   NO HA COMENZADO.

; ======================================================================
; CODIGO 0x80c7..0x80cd  (6 bytes)
; ======================================================================


	ld hl,00812h		;80c7   ; columna 8, fila 18
	call escribe_en		;80ca

; ----------------------------------------------------------------------
; DATOS texto_80cd: Texto: AUN EL CAMPEONATO
;   0x80cd..0x80df  (18 bytes)
DATA_texto_80cd:
	defb 041h,055h,04eh,020h,045h,04ch,020h,043h,041h,04dh,050h,045h,04fh,04eh,041h,054h,04fh,000h	; 80cd  AUN EL CAMPEONATO.

; ======================================================================
; CODIGO 0x80df..0x8121  (66 bytes)
; ======================================================================


	call nada		;80df
	jp espera_tecla		;80e2
L_80E5:
	ld hl,08950h		;80e5   ; la lista
	ld a,(07e44h)		;80e8   ; moto del jugador
	cp 004h		;80eb   ; el jugador entre los cuatro?
	ld a,00dh		;80ed
	jr nc,L_80F3		;80ef   ; cabe uno mas
	ld a,00eh		;80f1
L_80F3:
	ld b,003h		;80f3   ; los tres primeros
	ld c,000h		;80f5
	ld (0c301h),a		;80f7   ; desde esta fila
	call escribe_puntos		;80fa   ; las tres
	ld a,(07e44h)		;80fd   ; moto del jugador
	cp 004h		;8100   ; detras?
	jr nc,L_810D		;8102
	ld b,001h		;8104   ; y el cuarto
	ld c,003h		;8106   ; el puesto 4
	call escribe_puntos		;8108   ; uno mas
	jr $+43		;810b
L_810D:
	ld c,a			;810d   ; si no, el suyo
	ld hl,081e1h		;810e   ; no se lee: 0x7FC4 escribe el corredor de aqui, un 0
	ld a,013h		;8111   ; en la fila 19
	ld (0c301h),a		;8113   ; posicion
	ld b,001h		;8116   ; uno
	call escribe_puntos		;8118   ; solo la suya
	ld hl,00712h		;811b   ; y una linea de puntos
	call escribe_en		;811e

; ----------------------------------------------------------------------
; DATOS texto_8121: Texto: ...................
;   0x8121..0x8136  (21 bytes)
DATA_texto_8121:
	defb 02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,020h,000h	; 8121  ................... .

; ======================================================================
; CODIGO 0x8136..0x816c  (54 bytes)
; ======================================================================


L_8136:
	ld h,005h		;8136   ; columna 5, fila 20
	ld l,014h		;8138
	ld a,(07e44h)		;813a   ; moto del jugador
	cp 004h		;813d   ; va entre los cuatro
	jr nc,L_8145		;813f
	sub 005h		;8141   ; cinco filas mas arriba, y su puesto
	add a,l			;8143
	ld l,a			;8144
L_8145:
	ld (0c301h),hl		;8145   ; le marca con el signo ;
	ld a,03bh		;8148   ; la marca
	call escribe_letra		;814a   ; la pone
	ld a,(08e9dh)		;814d   ; el ultimo?
	cp 007h		;8150   ; el septimo premio
	jr nz,$+101		;8152
	call nada		;8154   ; si
	call espera_tecla		;8157   ; espera una tecla
	ld a,(07e44h)		;815a   ; primero?
	and a			;815d
	ret nz			;815e
	call hace_clave		;815f   ; la clave, tambien al ganar
	call borra_centro		;8162   ; borra el centro
	ld h,00ah		;8165   ; columna 10
	ld l,00ch		;8167   ; fila 12
	call escribe_en		;8169

; ----------------------------------------------------------------------
; DATOS texto_816c: Texto: ENHORABUENA.
;   0x816c..0x8179  (13 bytes)
DATA_texto_816c:
	defb 045h,04eh,048h,04fh,052h,041h,042h,055h,045h,04eh,041h,02eh,000h	; 816c  ENHORABUENA..

; ======================================================================
; CODIGO 0x8179..0x8180  (7 bytes)
; ======================================================================


	ld h,004h		;8179   ; columna 4
	ld l,00eh		;817b   ; fila 14
	call escribe_en		;817d

; ----------------------------------------------------------------------
; DATOS texto_8180: Texto: HAS GANADO EL CAMPEONATO.
;   0x8180..0x819a  (26 bytes)
DATA_texto_8180:
	defb 048h,041h,053h,020h,047h,041h,04eh,041h,044h,04fh,020h,045h,04ch,020h,043h,041h,04dh,050h,045h,04fh,04eh,041h,054h,04fh,02eh,000h	; 8180  HAS GANADO EL CAMPEONATO..

; ======================================================================
; CODIGO 0x819a..0x81a1  (7 bytes)
; ======================================================================


	ld h,00ah		;819a   ; columna 10
	ld l,011h		;819c   ; fila 17
	call escribe_en		;819e

; ----------------------------------------------------------------------
; DATOS texto_81a1: Texto: TU CLAVE ES:
;   0x81a1..0x81ae  (13 bytes)
DATA_texto_81a1:
	defb 054h,055h,020h,043h,04ch,041h,056h,045h,020h,045h,053h,03ah,000h	; 81a1  TU CLAVE ES:.

; ======================================================================
; CODIGO 0x81ae..0x81c4  (22 bytes)
; ======================================================================


	ld h,008h		;81ae   ; y escribe la clave
	ld l,013h		;81b0
	ld (0c301h),hl		;81b2   ; posicion
	jr $+23		;81b5
L_81B7:
	call hace_clave		;81b7   ; la clave
	ld h,005h		;81ba   ; columna 5, fila 9
	ld l,009h		;81bc
	ld (0c301h),hl		;81be   ; posicion
	call escribe_texto		;81c1

; ----------------------------------------------------------------------
; DATOS texto_81c4: Texto: CLAVE:
;   0x81c4..0x81cc  (8 bytes)
DATA_texto_81c4:
	defb 043h,04ch,041h,056h,045h,03ah,020h,000h	; 81c4  CLAVE: .

; ======================================================================
; CODIGO 0x81cc..0x81e1  (21 bytes)
; ======================================================================


L_81CC:
	ld hl,04e07h		;81cc   ; las quince letras
	ld b,00fh		;81cf   ; quince
L_81D1:
	ld a,(hl)			;81d1   ; una
	inc hl			;81d2
	call cifra_o_letra		;81d3   ; de 0 a F
	call escribe_letra		;81d6   ; la escribe
	djnz L_81D1		;81d9
	call nada		;81db
	jp espera_tecla		;81de   ; y espera una tecla

; ----------------------------------------------------------------------
; DATOS corredor_cero: El numero del jugador
;   0x81e1..0x81e2  (1 bytes)
DATA_corredor_cero:
	defb 000h	; 81e1

; ======================================================================
; CODIGO 0x81e2..0x8313  (305 bytes)
; ======================================================================


tiempos_rivales:		; Un tiempo para cada corredor: el que va mejor en el campeonato, sale delante
	call ordena_puntos		;81e2   ; por puntos
	ld de,08950h		;81e5   ; el orden
	ld ix,0747ch		;81e8   ; cuanto se le suma a cada puesto
	ld a,(07494h)		;81ec   ; el tiempo base del circuito
	ld (L_81F4+1),a		;81ef   ; al ld de 0x81F4
	ld b,00ch		;81f2   ; doce
L_81F4:
	ld c,000h		;81f4   ; el tiempo base, escrito por 0x81EF
	exx			;81f6
	ld e,(ix+000h)		;81f7   ; el minimo
	ld l,(ix+001h)		;81fa   ; y el maximo
	ld h,000h		;81fd
	ld d,h			;81ff
	call azar_entre		;8200   ; uno entre los dos
	ld a,l			;8203
	srl a		;8204   ; en cuartos de segundo
	srl a		;8206   ; entre cuatro
	exx			;8208
	add a,c			;8209   ; mas el base
	ld c,a			;820a
	ld hl,04e17h		;820b   ; a quien le toca
	ld a,(de)			;820e
	add a,l			;820f
	ld l,a			;8210   ; su sitio en la lista
	ld (hl),c			;8211   ; su tiempo
	inc ix		;8212
	inc ix		;8214
	inc de			;8216
	djnz L_81F4		;8217
	call azar		;8219   ; al jugador, un poco mas:
	and 007h		;821c   ; de 0 a 7 segundos
	ld c,a			;821e
	ld a,(04e17h)		;821f   ; tiempos
	add a,c			;8222   ; se lo suma
	ld (04e17h),a		;8223   ; tiempos
	ret			;8226
borra_centro:		; Las filas 11 a 21, sin el marco
	ld l,00bh		;8227
L_8229:
	ld h,001h		;8229   ; columna 1
	ld (0c301h),hl		;822b   ; posicion
	ld b,01eh		;822e   ; treinta
L_8230:
	ld a,020h		;8230   ; un espacio
	call escribe_letra		;8232   ; lo escribe
	djnz L_8230		;8235
	inc l			;8237
	ld a,l			;8238
	cp 016h		;8239   ; hasta la 21
	jr nz,L_8229		;823b
	ret			;823d
dato_circuito:		; HL = el byte E de la descripcion del circuito A
	ld d,000h		;823e   ; guarda E
	push de			;8240
	add a,a			;8241   ; dos bytes por circuito
	ld l,a			;8242
	ld h,000h		;8243
	ld de,08e9eh		;8245   ; la tabla
	add hl,de			;8248   ; en la tabla
	ld e,(hl)			;8249
	inc hl			;824a
	ld d,(hl)			;824b
	ex de,hl			;824c
	pop de			;824d
	add hl,de			;824e   ; y el byte pedido
	ret			;824f
cruza_meta:		; Apunta que la moto p1 ha pasado por meta y ordena la carrera. p1 sale con un puesto, segun p2
	ld a,(0cfa1h)		;8250   ; la moto
	cp 0ffh		;8253   ; 0xFF: solo ordenar
	jr z,L_826E		;8255
	ld l,a			;8257   ; su ficha
	ld h,000h		;8258
	ld bc,00013h		;825a   ; 19 bytes por moto
	call multiplica		;825d   ; por cual es
	ld de,08888h		;8260   ; el campo vuelta
	add hl,de			;8263   ; desde el campo vuelta de la primera
	dec (hl)			;8264   ; una menos
	inc hl			;8265   ; y el orden de paso
	ld a,(07495h)		;8266   ; pasos por meta
	ld (hl),a			;8269   ; el que hace este
	inc a			;826a
	ld (07495h),a		;826b   ; pasos por meta
L_826E:
	ld hl,04e3bh		;826e   ; una lista de vuelta y paso
	ld b,000h		;8271
	ld ix,08877h		;8273   ; todas las motos
L_8277:
	ld a,(ix+000h)		;8277   ; su estado
	inc a			;827a   ; el final
	jr z,L_829F		;827b
	inc a			;827d   ; ha acabado: tambien cuenta
	jr z,L_8287		;827e
	cp 003h		;8280   ; corriendo?
	ld de,0ffffh		;8282   ; las caidas, al final
	jr nz,L_8293		;8285
L_8287:
	ld d,(ix+011h)		;8287   ; vuelta y paso
	ld e,(ix+012h)		;828a   ; el orden
	bit 7,d		;828d   ; sin el bit de estar en la meta
	jr z,L_8293		;828f
	res 7,d		;8291   ; lo quita
L_8293:
	ld (hl),e			;8293   ; a la lista
	inc hl			;8294
	ld (hl),d			;8295
	inc hl			;8296
	ld de,00013h		;8297
	add ix,de		;829a   ; la siguiente
	inc b			;829c   ; cuantas son
	jr L_8277		;829d
L_829F:
	ld a,b			;829f
	ld (082d9h),a		;82a0   ; para el ld de 0x82D8
	dec hl			;82a3
	dec hl			;82a4
	ld (082d6h),hl		;82a5   ; la ultima
	ld b,00ch		;82a8   ; doce puestos
	ld hl,08950h		;82aa   ; orden
L_82AD:
	call el_que_va_delante		;82ad   ; el que va mejor
	ld (hl),a			;82b0   ; a la lista
	inc hl			;82b1
	djnz L_82AD		;82b2
	ld a,(0cfa3h)		;82b4   ; que puesto quiere
	ld l,a			;82b7
	xor a			;82b8   ; A = 0, el jugador
	bit 1,l		;82b9   ; bit 1: el del corredor 0
	call nz,puesto_de		;82bb   ; su sitio
	srl l		;82be   ; bit 0: el de la moto del jugador
	call z,puesto_de_la_moto		;82c0   ; el de su moto
	inc a			;82c3   ; desde 1
	jr nz,L_82C7		;82c4
	dec a			;82c6   ; 0xFF si no esta
L_82C7:
	ld l,a			;82c7
	ld h,000h		;82c8
	ld (0cfa1h),hl		;82ca   ; p1
	ret			;82cd
el_que_va_delante:		; A = la moto con menos vuelta y paso. Le deja 0xFFFF para no volver a salir
	push hl			;82ce
	push bc			;82cf
	ld c,0ffh		;82d0   ; ninguna
	ld d,c			;82d2
	ld e,c			;82d3   ; nada menor aun
	ld ix,00000h		;82d4   ; la ultima, escrita por 0x82A5
	ld b,000h		;82d8   ; cuantas, por 0x82A0
L_82DA:
	ld a,(ix+000h)		;82da   ; la suya
	cp 0ffh		;82dd   ; la marca de ya sacada
	jr z,L_82F0		;82df
	ld l,a			;82e1
	ld h,(ix+001h)		;82e2   ; vuelta y paso
	and a			;82e5
	sbc hl,de		;82e6   ; menor que la mejor?
	jr z,L_82EC		;82e8
	jr nc,L_82F0		;82ea
L_82EC:
	add hl,de			;82ec   ; si: es la mejor
	ex de,hl			;82ed
	ld c,b			;82ee
	dec c			;82ef   ; cual es
L_82F0:
	dec ix		;82f0   ; la anterior
	dec ix		;82f2
	djnz L_82DA		;82f4
	ld a,c			;82f6   ; ninguna
	cp 0ffh		;82f7
	jr z,L_8308		;82f9
	ld l,a			;82fb
	ld h,000h		;82fc
	add hl,hl			;82fe
	ld de,04e3bh		;82ff   ; su sitio en la lista
	add hl,de			;8302
	ld (hl),0ffh		;8303   ; ya no cuenta
	inc hl			;8305
	ld (hl),0ffh		;8306   ; borrada
L_8308:
	pop bc			;8308
	pop hl			;8309
	ret			;830a
cifra_o_letra:		; De 0-15 a 0-9 y A-F
	add a,030h		;830b   ; una cifra
	cp 03ah		;830d   ; hasta el 9
	ret c			;830f
	add a,007h		;8310   ; de la A en adelante
	ret			;8312

; ----------------------------------------------------------------------
; DATOS color_pista: Verde sobre negro. Lo lee 0x85B1
;   0x8313..0x8314  (1 bytes)
DATA_color_pista:
	defb 021h	; 8313

; ======================================================================
; CODIGO 0x8314..0x84da  (454 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; CAMARA Y MOTOS
; ----------------------------------------------------------------------
mueve_camara:		; Con p5, la mueven las teclas (ver el circuito). Si no, sigue a la moto p1
	ld a,(0cfa9h)		;8314   ; ver el circuito?
	and a			;8317
	jr z,L_8371		;8318
	ld ix,08e93h		;831a   ; las teclas
	ld hl,(0cfa3h)		;831e   ; la X
	ld de,(0cfa5h)		;8321   ; y la Y
	ld b,0f0h		;8325   ; arriba, 16 lineas
	ld c,000h		;8327
	call tecla_de_camara		;8329   ; mira la primera
	ld b,010h		;832c   ; abajo
	call tecla_de_camara		;832e   ; la segunda
	ld b,000h		;8331   ; izquierda, 16 puntos
	ld c,0f8h		;8333
	call tecla_de_camara		;8335   ; la tercera
	ld c,008h		;8338   ; derecha
	call tecla_de_camara		;833a   ; y la cuarta
	ld (0cfa3h),hl		;833d   ; p2
	ld (0cfa5h),de		;8340   ; p3
	jp L_83EB		;8344   ; sin salirse del mapa
tecla_de_camara:		; Si esta pulsada, suma C a X y B a Y
	ld a,(ix+000h)		;8347   ; la tecla
	inc ix		;834a
	push bc			;834c
	push hl			;834d
	call mira_tecla		;834e   ; pulsada?
	pop hl			;8351
	pop bc			;8352
	ret nz			;8353   ; no
	ld a,c			;8354   ; la X
	call suma_con_signo		;8355   ; la X
	ex de,hl			;8358   ; la Y
	ld a,b			;8359
	call suma_con_signo		;835a   ; la Y
	ex de,hl			;835d
	ret			;835e
suma_con_signo:		; HL + A
	bit 7,a		;835f   ; suma o resta?
	jr nz,L_836A		;8361
	add a,l			;8363
	ld l,a			;8364
	ld a,000h		;8365
	adc a,h			;8367
	ld h,a			;8368
	ret			;8369
L_836A:
	add a,l			;836a   ; restar
	ld l,a			;836b
	ld a,0ffh		;836c   ; el acarreo de un negativo
	adc a,h			;836e
	ld h,a			;836f
	ret			;8370
L_8371:
	ld a,(0cfa1h)		;8371   ; la moto que sigue
	ld l,a			;8374
	ld h,000h		;8375
	ld bc,00013h		;8377   ; 19 bytes por moto
	call multiplica		;837a   ; por cual es
	ld bc,08877h		;837d   ; tabla motos
	add hl,bc			;8380   ; su ficha
	ld a,(hl)			;8381   ; corriendo?
	cp 001h		;8382   ; estado 1
	ret nz			;8384   ; no: se queda quieta
	push hl			;8385
	pop ix		;8386
	ld l,(ix+001h)		;8388   ; su X
	ld h,(ix+002h)		;838b
	ld de,(0cfa3h)		;838e   ; mas la de la camara
	add hl,de			;8392   ; las dos juntas
	ld de,0ffe0h		;8393   ; menos 32
	add hl,de			;8396
	call mitad		;8397   ; a la mitad: se acerca poco a poco
	ld a,(0cfa7h)		;839a   ; con el semaforo no se mueve de lado
	and a			;839d
	jr nz,L_83A3		;839e
	ld (0cfa3h),hl		;83a0   ; p2
L_83A3:
	ld l,(ix+003h)		;83a3   ; lo mismo con la Y
	ld h,(ix+004h)		;83a6
	ld de,(0cfa5h)		;83a9   ; p3
	add hl,de			;83ad
	ld de,0ffc0h		;83ae   ; menos 64
	add hl,de			;83b1   ; centrada
	call mitad		;83b2   ; a la mitad
	ld a,(0cfa7h)		;83b5   ; p4
	and a			;83b8
	jr z,L_83E8		;83b9
	ld a,(ix+011h)		;83bb   ; 6: aun no ha pasado por la salida (son 5 vueltas mas una). Hasta entonces la camara no se mueve en vertical
	cp 006h		;83be
	jr z,L_83EB		;83c0
	ld (0cfa5h),hl		;83c2   ; p3
	ld hl,085a4h		;83c5   ; ya la ha pasado: que se quite el semaforo
	ld (085a2h),hl		;83c8   ; cambia la instruccion de 0x85A1
	ld l,(ix+001h)		;83cb   ; y la X, otra media mitad
	ld h,(ix+002h)		;83ce
	ld de,(0cfa3h)		;83d1   ; p2
	and a			;83d5
	sbc hl,de		;83d6
	ld bc,0ffe0h		;83d8
	add hl,bc			;83db
	call mitad		;83dc   ; entre dos
	call mitad		;83df   ; y entre cuatro
	add hl,de			;83e2
	ld (0cfa3h),hl		;83e3   ; p2
	jr L_83EB		;83e6
L_83E8:
	ld (0cfa5h),hl		;83e8   ; la Y
L_83EB:
	ld bc,00000h		;83eb   ; el tope de la derecha, escrito por 0x4FF5
	ld hl,(0cfa3h)		;83ee   ; p2
	call limita_hl		;83f1   ; la X, en su sitio
	ld (0cfa3h),hl		;83f4   ; p2
	ld bc,00000h		;83f7   ; el de abajo, por 0x5006
	ld hl,(0cfa5h)		;83fa   ; p3
	call limita_hl		;83fd   ; y la Y
	ld (0cfa5h),hl		;8400   ; p3
	ret			;8403
limita_hl:		; Entre 0 y BC
	ld d,h			;8404
	ld e,l			;8405
	bit 7,h		;8406   ; negativo?
	jr z,L_840E		;8408
	ld hl,00000h		;840a   ; 0
	ret			;840d
L_840E:
	sbc hl,bc		;840e   ; se pasa?
	ex de,hl			;8410
	ret c			;8411   ; no
	ld h,b			;8412   ; el tope
	ld l,c			;8413
	ret			;8414
mitad:		; HL / 2, con signo
	sra h		;8415
	rr l		;8417   ; baja el bit de arriba
	ret			;8419
gira_dibujo:		; El dibujo que toca por la velocidad p4, p5. Se acerca de uno en uno
	ld a,(0cfa8h)		;841a   ; el byte alto de la velocidad X
	ld c,a			;841d
	ld a,(0cfaah)		;841e   ; y el de Y, cambiado de signo
	neg		;8421   ; para que arriba sea positivo
	ld b,a			;8423
	or c			;8424   ; alguna de las dos?
	jr z,L_8458		;8425   ; parada: se queda como esta
	call rumbo_de_velocidad		;8427   ; hacia donde va
	ld b,a			;842a
	ld a,(ix+00dh)		;842b   ; hacia donde mira
	ld (ix+00dh),e		;842e   ; no se usa: 0x8455 lo pisa
	call rumbo_a_16		;8431   ; de 0 a 15
	ld c,a			;8434
	ld a,b			;8435
	sub c			;8436   ; lo que falta para llegar
	jr z,L_8458		;8437   ; ya mira ahi
	ld l,001h		;8439   ; uno mas
	jr nc,L_8441		;843b   ; por la derecha
	ld l,0ffh		;843d   ; por la izquierda
	neg		;843f
L_8441:
	cp 008h		;8441   ; mas de media vuelta?
	jr c,L_8449		;8443
	ld a,l			;8445   ; mejor por el otro lado
	neg		;8446
	ld l,a			;8448
L_8449:
	ld a,c			;8449   ; un paso
	add a,l			;844a
	and 00fh		;844b   ; son dieciseis
	cp 009h		;844d
	jr c,L_8455		;844f
	sub 090h		;8451   ; pasado el 8, con el bit 7: el mismo dibujo del reves
	neg		;8453   ; 0x91 menos el rumbo
L_8455:
	ld (ix+00dh),a		;8455   ; lo guarda
L_8458:
	ld a,(ix+00dh)		;8458
	ret			;845b
rumbo_de_velocidad:		; E = el rumbo de C (X) y B (Y)
	ld l,000h		;845c   ; bit 7: hacia abajo
	bit 7,b		;845e
	jr z,L_8464		;8460
	ld l,080h		;8462   ; hacia abajo
L_8464:
	bit 7,c		;8464
	ld h,000h		;8466
	jr nz,L_846B		;8468   ; H = 0 si va a la izquierda
	dec h			;846a   ; hacia la derecha
L_846B:
	call proporcion		;846b   ; cuanto mas de uno que de otro
	ld e,006h		;846e   ; casi en diagonal
	cp 001h		;8470   ; iguales
	jr z,L_8480		;8472
	inc e			;8474   ; un poco mas
	cp 007h		;8475   ; menos de siete veces
	jr c,L_8480		;8477
	inc e			;8479   ; mucho mas: recto
	bit 7,d		;847a   ; que eje gana
	jr z,L_8480		;847c
	ld l,000h		;847e
L_8480:
	inc d			;8480   ; mas vertical que horizontal?
	jr z,L_8487		;8481
	ld a,00ch		;8483   ; el otro cuadrante
	sub e			;8485
	ld e,a			;8486   ; 12 menos E
L_8487:
	inc h			;8487   ; a la izquierda?
	jr z,L_848E		;8488
	ld a,008h		;848a
	sub e			;848c
	ld e,a			;848d   ; 8 menos E
L_848E:
	ld a,e			;848e   ; con el bit de abajo
	or l			;848f
	ld e,a			;8490
rumbo_a_16:		; De bit 7 y 0-8 a 0-15
	and a			;8491
	ret p			;8492
	sub 090h		;8493
	neg		;8495   ; 0x90 menos el valor
	ret			;8497
proporcion:		; A = cuantas veces cabe el menor en el mayor. D = 0xFF si gana el horizontal
	ld a,b			;8498   ; sin vertical
	and 0feh		;8499   ; 0 o 1 es casi parada
	jr z,L_84D5		;849b
	jp p,L_84A6		;849d
	neg		;84a0   ; sin signo
	dec a			;84a2
	jr z,L_84D5		;84a3
	ld b,a			;84a5
L_84A6:
	ld a,c			;84a6   ; sin horizontal
	and 0feh		;84a7   ; 0 o 1 es casi parada
	jr z,L_84D0		;84a9
	jp p,L_84B4		;84ab
	neg		;84ae   ; sin signo
	dec a			;84b0
	jr z,L_84D0		;84b1
	ld c,a			;84b3
L_84B4:
	cp b			;84b4   ; el mayor
	ld d,000h		;84b5   ; gana el vertical
	jr c,L_84BF		;84b7
	jr z,L_84BF		;84b9
	ld a,b			;84bb   ; los cambia
	ld b,c			;84bc
	ld c,a			;84bd
	dec d			;84be   ; gana el horizontal
L_84BF:
	ld e,0ffh		;84bf
	ld a,b			;84c1
L_84C2:
	inc e			;84c2   ; las veces que cabe
	sub c			;84c3   ; resta el menor
	jr nc,L_84C2		;84c4
	add a,c			;84c6
	jr z,L_84CE		;84c7
	cp 002h		;84c9   ; el resto, 2 o mas?
	jr c,L_84CE		;84cb
	inc e			;84cd   ; redondea hacia arriba
L_84CE:
	ld a,e			;84ce
	ret			;84cf
L_84D0:
	ld a,00fh		;84d0   ; vertical puro
	ld d,000h		;84d2
	ret			;84d4
L_84D5:
	ld a,00fh		;84d5   ; horizontal puro
	ld d,0ffh		;84d7
	ret			;84d9

; ----------------------------------------------------------------------
; DATOS prueba_de_parrilla: Llama a 0x76F3 una y otra vez, sin fin. No lleva a
;   el ninguna instruccion
;   0x84da..0x84df  (5 bytes)
DATA_prueba_de_parrilla:
	defb 0cdh,0f3h,076h,018h,0fbh	; 84da

; ======================================================================
; CODIGO 0x84df..0x8877  (920 bytes)
; ======================================================================


mitad_de_p1:		; p1 / 2, con signo
	ld hl,(0cfa1h)		;84df   ; p1
	sra h		;84e2
	rr l		;84e4
	ld (0cfa1h),hl		;84e6   ; p1
	ret			;84e9
pinta_motos:		; Todas las motos, el sprite de color del jugador y el puente de la salida
	call pinta_todas_las_motos		;84ea   ; las motos, en el bufer
	ld a,(07e44h)		;84ed   ; la del jugador
	cp 008h		;84f0   ; no corre
	jp nc,L_857F		;84f2
	ld hl,00000h		;84f5
	ld bc,00013h		;84f8   ; 19 bytes por moto
	or a			;84fb
	jr z,L_8502		;84fc
L_84FE:
	add hl,bc			;84fe   ; otra moto
	dec a			;84ff
	jr nz,L_84FE		;8500
L_8502:
	ld bc,08877h		;8502   ; su ficha
	add hl,bc			;8505
	ld a,(hl)			;8506   ; su estado
	cp 014h		;8507   ; fuera de la carrera?
	jr nc,L_857F		;8509
	push hl			;850b
	inc hl			;850c
	inc hl			;850d
	inc hl			;850e   ; la Y
	ld e,(hl)			;850f
	inc hl			;8510
	ld d,(hl)			;8511   ; la Y entera
	ld hl,(085e9h)		;8512   ; la de la camara
	ex de,hl			;8515
	or a			;8516
	sbc hl,de		;8517   ; se ve?
	jr nc,L_852B		;8519   ; se ve
L_851B:
	pop hl			;851b   ; no: el sprite, sin color
	ld hl,01b03h		;851c   ; el color del sprite 0
	ld (0cfa3h),hl		;851f   ; p2
	xor a			;8522
	ld (0cfa1h),a		;8523   ; p1
	call apunta_vram		;8526   ; ahi
	jr L_857F		;8529
L_852B:
	ld bc,0001fh		;852b   ; mas las 32 lineas de arriba
	add hl,bc			;852e
	ld (0cfa1h),hl		;852f   ; p1
	ld hl,01b00h		;8532   ; los atributos del sprite 0
	ld (0cfa3h),hl		;8535   ; p2
	call apunta_vram		;8538   ; ahi
	pop hl			;853b
	push hl			;853c
	inc hl			;853d   ; la X
	ld e,(hl)			;853e
	inc hl			;853f
	ld d,(hl)			;8540   ; la X entera
	ld hl,(una_luz+1)		;8541   ; menos la de la camara
	or a			;8544
	ex de,hl			;8545
	sbc hl,de		;8546   ; desde el borde
	add hl,hl			;8548   ; dos puntos por paso
	ld bc,00018h		;8549   ; y tres columnas
	add hl,bc			;854c
	ld (0cfa1h),hl		;854d   ; p1
	call byte_a_vram		;8550   ; al VDP
	pop hl			;8553
	ld a,(hl)			;8554   ; el estado otra vez
	cp 001h		;8555   ; corriendo
	jr z,L_8562		;8557
	cp 009h		;8559   ; en el suelo?
	ld a,010h		;855b   ; el dibujo 16
	jr nc,L_856D		;855d
	push hl			;855f   ; explotando no lleva sprite
	jr L_851B		;8560
L_8562:
	ld bc,0000dh		;8562   ; hacia donde mira
	add hl,bc			;8565
	ld a,(hl)			;8566
	bit 7,a		;8567   ; el bit 7
	jr z,L_856D		;8569   ; del reves: los nueve de despues
	sub 078h		;856b   ; 0x81 es el dibujo 9
L_856D:
	sla a		;856d   ; cuatro numeros por dibujo de 16 x 16
	sla a		;856f   ; por cuatro
	ld (0cfa1h),a		;8571   ; p1
	call byte_a_vram		;8574   ; el dibujo
	ld a,006h		;8577   ; rojo oscuro
	ld (0cfa1h),a		;8579   ; p1
	call byte_a_vram		;857c   ; y el color
L_857F:
	ld bc,0d3ebh		;857f   ; el puente que cruza la pista en la salida
	ld de,00000h		;8582   ; el primer trozo
	call pinta_en_salida		;8585   ; la pinta
	ld a,00ah		;8588   ; y diez mas
	ld de,00004h		;858a   ; cada cuatro pasos
L_858D:
	ld bc,0d3ebh		;858d   ; puente
	call pinta_en_salida		;8590   ; la pinta
	ld hl,00004h		;8593   ; cuatro pasos mas
	add hl,de			;8596
	ex de,hl			;8597
	dec a			;8598
	jr nz,L_858D		;8599
	ld bc,0d3ebh		;859b   ; y el ultimo
	call pinta_en_salida		;859e   ; la pinta
	jp L_85BC		;85a1   ; 0x85BD con semaforo, 0x85A4 mientras se quita y 0x85BC despues
sube_semaforo:		; Quita las luces por arriba, cuatro lineas cada paso, y les devuelve el color de la pista
	ld bc,00000h		;85a4   ; las lineas que lleva, escritas por 0x85C5
	inc bc			;85a7   ; cuatro mas
	inc bc			;85a8
	inc bc			;85a9
	inc bc			;85aa
	ld hl,0ffe0h		;85ab   ; 32: ya no se ven
	add hl,bc			;85ae
	ld a,l			;85af
	or h			;85b0
	ld a,(08313h)		;85b1   ; el verde de la pista
	jr nz,L_85C5		;85b4   ; aun no: a pintarlas
	ld hl,L_85BC		;85b6   ; ya esta: no se vuelve a llamar
	ld (085a2h),hl		;85b9   ; cambia la instruccion de 0x85A1
L_85BC:
	ret			;85bc   ; vuelve
pinta_semaforo:		; Cuatro luces, dos a cada lado de la salida
	ld a,(0cfc7h)		;85bd   ; el color; 0, no hay
	and a			;85c0
	ret z			;85c1
	ld bc,00000h		;85c2   ; arriba del todo
L_85C5:
	ld (085a5h),bc		;85c5   ; para la proxima
	call color_del_semaforo		;85c9   ; el color
	ld de,00000h		;85cc   ; dos a la izquierda
	call una_luz		;85cf
	ld de,00008h		;85d2
	call una_luz		;85d5
	ld de,00038h		;85d8   ; y dos a la derecha
	call una_luz		;85db
	ld de,00040h		;85de
una_luz:		; La luz a DE pasos
	ld hl,00000h		;85e1   ; la X de la camara
	add hl,de			;85e4
	ld (0cfa3h),hl		;85e5   ; p2
	ld hl,00000h		;85e8   ; la Y
	and a			;85eb
	sbc hl,bc		;85ec   ; menos BC
	ld (0cfa1h),hl		;85ee   ; p1
	ld hl,00000h		;85f1
	ld (0cfa7h),hl		;85f4   ; derecho
	ld hl,0d369h		;85f7   ; su dibujo
	ld (0cfa5h),hl		;85fa   ; p3
	push bc			;85fd
	call pinta_dibujo		;85fe   ; la pinta
	pop bc			;8601
	ret			;8602
color_del_semaforo:		; Pinta de A cuatro trozos de la tabla de colores
	push bc			;8603
	ld hl,02518h		;8604   ; fila 5, columna 3
	ld de,00020h		;8607   ; al lado
	ld b,002h		;860a   ; dos filas
L_860C:
	ld c,002h		;860c   ; dos trozos
L_860E:
	push bc			;860e
	ld bc,00020h		;860f   ; cuatro caracteres
	call llena_vram		;8612   ; 32 bytes de un color
	ld a,e			;8615
	ld e,070h		;8616   ; 112 bytes a la derecha
	add hl,de			;8618
	pop bc			;8619
	dec c			;861a
	jr nz,L_860E		;861b
	ld hl,02618h		;861d   ; la fila de debajo
	djnz L_860C		;8620
	pop bc			;8622
	ret			;8623
pinta_en_salida:		; El dibujo BC, a DE pasos de la salida
	push de			;8624
	push af			;8625
	ld hl,00000h		;8626   ; la X de salida, escrita por 0x5010
	add hl,de			;8629
	ld (0cfa3h),hl		;862a   ; p2
	ld hl,00000h		;862d   ; la Y, por 0x501A
	ld (0cfa1h),hl		;8630   ; p1
	ld (0cfa5h),bc		;8633   ; p3
	ld hl,00000h		;8637
	ld (0cfa7h),hl		;863a   ; p4
	call pinta_dibujo		;863d   ; la pinta
	pop af			;8640
	pop de			;8641
	ret			;8642
pinta_todas_las_motos:		; En tres pasadas: caidas, corriendo y explotando
	ld ix,08877h		;8643   ; no hay ninguna
	ld a,(ix+000h)		;8647
	inc a			;864a
	ret z			;864b
L_864C:
	ld a,(ix+000h)		;864c   ; esta no corre
	cp 0feh		;864f   ; ya ha acabado
	jr z,L_865E		;8651
	cp 009h		;8653   ; 9 o mas: en el suelo
	jr c,L_865E		;8655
	ld a,009h		;8657   ; siempre el mismo dibujo
	jr L_865B		;8659
L_865B:
	call nc,pinta_caida		;865b   ; la pinta
L_865E:
	call siguiente_moto		;865e   ; la siguiente
	jr nz,L_864C		;8661
	ld ix,08877h		;8663   ; las que corren
L_8667:
	ld a,(ix+000h)		;8667
	cp 001h		;866a   ; corriendo
	call z,pinta_moto		;866c   ; la pinta
	call siguiente_moto		;866f
	jr nz,L_8667		;8672
	ld ix,08877h		;8674   ; y las que explotan, encima
L_8678:
	ld a,(ix+000h)		;8678
	cp 002h		;867b   ; del 2...
	jr c,L_8684		;867d
	cp 008h		;867f   ; de 2 a 7
	call c,pinta_caida		;8681   ; la pinta
L_8684:
	call siguiente_moto		;8684
	jr nz,L_8678		;8687
	ret			;8689
siguiente_moto:		; Z al acabar
	ld bc,00013h		;868a   ; 19 bytes por moto
	add ix,bc		;868d
	ld a,(ix+000h)		;868f   ; su estado
	inc a			;8692
	ret			;8693
pinta_caida:		; La explosion (estados 2 a 7) o la moto en el suelo
	cp 008h		;8694   ; en el suelo?
	ld hl,L_8711		;8696
	jr nc,L_869E		;8699   ; en el suelo: la del jugador, con el sprite
	ld hl,L_86D4		;869b   ; explotando, todas con su dibujo
L_869E:
	ld (086d2h),hl		;869e   ; al jp de 0x86D1
	sub 002h		;86a1   ; el dibujo de cada momento
	ld l,a			;86a3
	ld h,000h		;86a4
	add hl,hl			;86a6
	ld de,08e83h		;86a7   ; ocho dibujos
	add hl,de			;86aa   ; en la tabla
	ld e,(hl)			;86ab
	inc hl			;86ac
	ld d,(hl)			;86ad
	ex de,hl			;86ae   ; para p3
	ld (0cfa5h),hl		;86af   ; p3
	ex de,hl			;86b2
	dec de			;86b3   ; un byte antes del dibujo
	ld l,(ix+001h)		;86b4   ; la X
	ld h,(ix+002h)		;86b7
	dec hl			;86ba
	dec hl			;86bb
	ld (0cfa3h),hl		;86bc   ; con dos pasos menos
	ld l,(ix+003h)		;86bf   ; la Y
	ld h,(ix+004h)		;86c2
	ex de,hl			;86c5
	ld c,(hl)			;86c6   ; mas el byte de delante del dibujo, que siempre es 0
	ld b,000h		;86c7
	ex de,hl			;86c9
	add hl,bc			;86ca
	ld (0cfa1h),hl		;86cb   ; p1
	ld a,(ix+00eh)		;86ce   ; la pinta
	jp L_8711		;86d1
L_86D4:
	set 6,a		;86d4   ; con dibujo, tambien la del jugador
	ld (0cfa7h),a		;86d6   ; p4
pinta_guardando_ix:		; Llama al dibujante sin perder la moto
	push ix		;86d9
	call v_pinta_dibujo		;86db   ; la pinta
	pop ix		;86de
	ret			;86e0
pinta_moto:		; La moto que corre
	ld a,(ix+00dh)		;86e1   ; hacia donde mira
	ld l,(ix+003h)		;86e4   ; la Y
	ld h,(ix+004h)		;86e7
	ld (0cfa1h),hl		;86ea   ; p1
	ld l,(ix+001h)		;86ed   ; la X
	ld h,(ix+002h)		;86f0
	ld (0cfa3h),hl		;86f3   ; p2
	ld l,a			;86f6   ; el bit 7, del reves
	and 080h		;86f7   ; solo el bit 7
	ld c,a			;86f9
	res 7,l		;86fa   ; el numero de dibujo
	ld h,000h		;86fc
	add hl,hl			;86fe   ; 66 bytes por dibujo
	ld d,h			;86ff
	ld e,l			;8700
	add hl,hl			;8701
	add hl,hl			;8702
	add hl,hl			;8703
	add hl,hl			;8704
	add hl,hl			;8705   ; x 64
	add hl,de			;8706
	ld de,0899ch		;8707   ; desde 0x899C
	add hl,de			;870a   ; su dibujo
	ld (0cfa5h),hl		;870b   ; p3
	ld a,(ix+00eh)		;870e   ; su pinta
L_8711:
	cp 00fh		;8711   ; 0x0F, la del jugador: solo el hueco. El color lo pone el sprite
	jr nz,L_871D		;8713
	ld hl,0536eh		;8715   ; quita el or de 0x536E
	ld (hl),000h		;8718
	inc hl			;871a
	ld (hl),000h		;871b
L_871D:
	or c			;871d   ; con el del reves
	ld (0cfa7h),a		;871e   ; p4
	push ix		;8721
	call pinta_guardando_ix		;8723   ; la pinta
	pop ix		;8726
	ld hl,0536eh		;8728   ; lo repone
	ld (hl),0fdh		;872b   ; el or (iy+d) son tres bytes: 0xFD...
	inc hl			;872d
	ld (hl),0b6h		;872e   ; ...y 0xB6
	ret			;8730
mira_choques:		; Si la moto p3 estaria encima de otra en p1, p2. p3 sale con la otra, o 0xFF
	xor a			;8731
	ld (090efh),a		;8732   ; nadie todavia
	ld hl,(0cfa1h)		;8735   ; la X
	ld (090f0h),hl		;8738
	ld hl,(0cfa3h)		;873b   ; y la Y
	ld (090ech),hl		;873e   ; variables choques
	ld a,(0cfa5h)		;8741   ; su ficha
	ld e,a			;8744
	ld c,a			;8745
	ld b,000h		;8746
	ld h,b			;8748
	ld d,b			;8749
	ld l,013h		;874a
	call multiplica		;874c   ; por cual es
	ld bc,08877h		;874f   ; tabla motos
	add hl,bc			;8752
	push hl			;8753
	pop ix		;8754
	call gira_dibujo		;8756   ; el dibujo que llevara
	ld (090eeh),a		;8759   ; lo guarda
	ld (ix+00dh),a		;875c   ; en su ficha
	ld d,000h		;875f
	ld a,(0cfa5h)		;8761   ; p3
	ld e,a			;8764
	ld ix,08877h		;8765   ; todas
L_8769:
	push de			;8769
	call choca_con		;876a   ; se tocan?
	pop de			;876d
	ld a,d			;876e
	jr c,L_8778		;876f
	inc d			;8771   ; la siguiente
	call siguiente_moto		;8772   ; la siguiente
	jr nz,L_8769		;8775
	dec a			;8777   ; ninguna: 0xFF
L_8778:
	ld l,a			;8778
	ld h,000h		;8779
	ld (0cfa5h),hl		;877b   ; p3
	ret			;877e
choca_con:		; Carry si la moto E toca a la D
	ld a,(ix+000h)		;877f   ; no hay moto
	and a			;8782
	ret z			;8783
	cp 0feh		;8784   ; ya ha acabado
	ret z			;8786
	ld a,(0cfbbh)		;8787   ; la demostracion y las que corren solas...
	and a			;878a
	jr z,L_8797		;878b
	cp 001h		;878d   ; chocan siempre
	jr z,L_8797		;878f
	cp 009h		;8791   ; en otro caso, solo contra las caidas
	jr z,L_8797		;8793
	and a			;8795
	ret			;8796
L_8797:
	ld a,e			;8797   ; ella misma
	cp d			;8798   ; es la misma?
	ret z			;8799
	call cuadros_se_pisan		;879a   ; los cuadros se pisan?
	ret nc			;879d
	call puntos_se_pisan		;879e   ; y los puntos?
	ld a,(090efh)		;87a1   ; cuantas filas
	cp 003h		;87a4   ; tres o mas filas en comun
	ccf			;87a6
	ret			;87a7
cuadros_se_pisan:		; Ocho pasos por dieciseis lineas. A = lo que hay en X; carry si se pisan
	ld bc,(090f0h)		;87a8   ; su X
	ld l,(ix+001h)		;87ac
	ld h,(ix+002h)		;87af
	ld de,00008h		;87b2   ; ocho pasos
	and a			;87b5
	sbc hl,bc		;87b6   ; lo que se separan
	ld a,l			;87b8
	ccf			;87b9   ; a la derecha o a la izquierda
	jr c,L_87C1		;87ba
	dec de			;87bc
	add hl,de			;87bd   ; llega a tocarla?
	ret nc			;87be
	jr L_87C5		;87bf
L_87C1:
	and a			;87c1
	sbc hl,de		;87c2   ; y por el otro lado
	ret nc			;87c4
L_87C5:
	ex af,af'			;87c5   ; lo mismo con la Y
	ld l,(ix+003h)		;87c6
	ld h,(ix+004h)		;87c9   ; su Y
	ld bc,(090ech)		;87cc   ; variables choques
	ld de,00010h		;87d0   ; dieciseis
	and a			;87d3
	sbc hl,bc		;87d4   ; lo que se separan
	ld a,l			;87d6
	ccf			;87d7
	jr c,L_87DD		;87d8
	dec de			;87da
	add hl,de			;87db   ; llega?
	ret			;87dc
L_87DD:
	and a			;87dd
	sbc hl,de		;87de   ; y por el otro lado
	ret			;87e0
puntos_se_pisan:		; Pone las siluetas de las dos en 0x8910 y cuenta las filas donde coinciden
	ld h,000h		;87e1   ; la distancia en Y
	sra a		;87e3
	ld b,a			;87e5
	jp p,L_87ED		;87e6
	neg		;87e9   ; hacia arriba
	ld b,h			;87eb
	ld h,a			;87ec
L_87ED:
	ex af,af'			;87ed   ; y en X
	ld l,000h		;87ee
	sra a		;87f0
	ld c,a			;87f2
	jp p,L_87FA		;87f3
	neg		;87f6   ; hacia la izquierda
	ld c,l			;87f8
	ld l,a			;87f9
L_87FA:
	exx			;87fa
	ld hl,08910h		;87fb   ; la hoja, en blanco
	ld d,h			;87fe
	ld e,l			;87ff
	inc de			;8800
	ld bc,0003fh		;8801   ; 64 bytes
	ld (hl),000h		;8804
	ldir		;8806
	exx			;8808
	push hl			;8809
	ld a,(ix+00dh)		;880a   ; la primera, con su rumbo
	call pone_silueta		;880d   ; en su sitio
	ld a,(090eeh)		;8810   ; y la otra
	pop bc			;8813
	call pone_silueta		;8814   ; en el suyo
	ret			;8817
pone_silueta:		; La silueta de ocho filas del rumbo A
	res 3,a		;8818   ; los rumbos de vuelta comparten silueta
	bit 7,a		;881a   ; del reves?
	res 7,a		;881c
	jr z,L_8824		;881e
	sub 008h		;8820
	neg		;8822   ; el que le corresponde del derecho
L_8824:
	add a,a			;8824   ; ocho filas
	add a,a			;8825
	add a,a			;8826   ; ocho filas por silueta
	ld e,a			;8827
	ld d,000h		;8828
	ld h,d			;882a
	ld iy,0895ch		;882b   ; la tabla
	add iy,de		;882f   ; la silueta
	ld a,b			;8831
	add a,a			;8832   ; dos bytes por fila
	ld l,a			;8833
	ld de,08910h		;8834   ; hoja de choques
	add hl,de			;8837   ; la fila
	ex de,hl			;8838
	ld a,008h		;8839   ; lo que hay que correrla
	sub c			;883b
	and 007h		;883c   ; lo que falta para el byte
	ld c,a			;883e
	ld a,008h		;883f   ; ocho filas
L_8841:
	ex af,af'			;8841
	ld h,000h		;8842
	ld l,(iy+000h)		;8844   ; una
	inc iy		;8847   ; la fila siguiente
	ld b,c			;8849
	inc b			;884a
	dec b			;884b
	jr nz,L_8854		;884c
	call mezcla_byte_bajo		;884e   ; justo en su byte
	inc de			;8851
	jr L_885D		;8852
L_8854:
	add hl,hl			;8854   ; la corre
	djnz L_8854		;8855
	call mezcla_byte_alto		;8857   ; lo que cae en el primer byte
	call mezcla_byte_bajo		;885a   ; y en el segundo
L_885D:
	ex af,af'			;885d
	dec a			;885e
	jr nz,L_8841		;885f
	ret			;8861
mezcla_byte_alto:
	ld a,(de)			;8862
	ld b,a			;8863
	xor h			;8864   ; con xor
	jr L_886A		;8865
mezcla_byte_bajo:
	ld a,(de)			;8867
	ld b,a			;8868
	xor l			;8869   ; con xor
L_886A:
	ld (de),a			;886a   ; la pone encima
	inc de			;886b
	and b			;886c   ; habia algo ahi?
	xor b			;886d   ; se han apagado puntos?
	ret z			;886e
	ld a,(090efh)		;886f   ; si: una mas
	inc a			;8872
	ld (090efh),a		;8873   ; para 0x879E
	ret			;8876

; ----------------------------------------------------------------------
; DATOS tabla_motos: Hasta ocho motos de 19 bytes y un 0xFF. La cinta trae
;   solo dos bytes sin sentido delante
;   0x8877..0x8910  (153 bytes)
DATA_tabla_motos:
	defb 090h,0c9h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8877  ...................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 888a  ...................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 889d  ...................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 88b0  ...................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 88c3  ...................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 88d6  ...................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 88e9  ...................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 88fc  ...................
	defb 000h	; 890f

; ----------------------------------------------------------------------
; DATOS hoja_de_choques: Las dos siluetas, dos bytes por fila
;   0x8910..0x8950  (64 bytes)
DATA_hoja_de_choques:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8910  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8920  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8930  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8940  ................

; ----------------------------------------------------------------------
; DATOS orden: El orden de la carrera, o el del campeonato
;   0x8950..0x895c  (12 bytes)
DATA_orden:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8950  ............

; ----------------------------------------------------------------------
; DATOS siluetas: Ocho siluetas de 8 x 8 para los choques, una por cada octavo
;   de vuelta y media
;   0x895c..0x899c  (64 bytes)
DATA_siluetas:
	defb 000h,000h,03ch,0ffh,0ffh,03ch,000h,000h	; 895c  ..<..<..
	defb 000h,000h,0e0h,078h,07ch,03eh,00eh,003h	; 8964  ...x|>..
	defb 000h,060h,078h,03ch,03ch,01eh,006h,000h	; 896c  .`x<<...
	defb 060h,078h,03ch,03eh,01eh,00fh,003h,000h	; 8974  `x<>....
	defb 018h,018h,03ch,03ch,03ch,03ch,018h,018h	; 897c  ..<<<<..
	defb 006h,01eh,03ch,07ch,078h,0f0h,0c0h,000h	; 8984  ..<|x...
	defb 000h,003h,00fh,01eh,03eh,03ch,038h,060h	; 898c  ....><8`
	defb 000h,006h,01eh,03ch,03ch,078h,060h,000h	; 8994  ...<<x`.

; ----------------------------------------------------------------------
; DATOS dibujos_moto: Nueve rumbos de la moto, de horizontal a horizontal: 16
;   lineas de 4 bytes, dos de dibujo y dos de mascara. Los otros siete rumbos
;   son estos de abajo arriba
;   0x899c..0x8bee  (594 bytes)
DATA_dibujos_moto:
	defb 010h,004h	; 899c
	defb 000h,000h,0ffh,0ffh	; 899e
	defb 000h,000h,0ffh,0ffh	; 89a2
	defb 000h,000h,0ffh,0ffh	; 89a6
	defb 000h,000h,0f0h,07fh	; 89aa
	defb 00dh,080h,0e0h,01fh	; 89ae
	defb 018h,060h,0c0h,003h	; 89b2
	defb 02ah,09ch,000h,000h	; 89b6
	defb 0d7h,04bh,000h,000h	; 89ba
	defb 0d7h,04bh,000h,000h	; 89be
	defb 02ah,09ch,000h,000h	; 89c2
	defb 018h,060h,0c0h,003h	; 89c6
	defb 00dh,080h,0e0h,01fh	; 89ca
	defb 000h,000h,0f0h,07fh	; 89ce
	defb 000h,000h,0ffh,0ffh	; 89d2
	defb 000h,000h,0ffh,0ffh	; 89d6
	defb 000h,000h,0ffh,0ffh	; 89da
	defb 010h,004h,000h,000h	; 89de
	defb 0ffh,0ffh,000h,000h	; 89e2
	defb 0ffh,0ffh,000h,000h	; 89e6
	defb 001h,0ffh,0deh,000h	; 89ea
	defb 000h,07fh,0e7h,080h	; 89ee
	defb 000h,01fh,04ch,060h	; 89f2
	defb 000h,00fh,04bh,010h	; 89f6
	defb 000h,007h,057h,088h	; 89fa
	defb 000h,003h,073h,018h	; 89fe
	defb 000h,003h,038h,024h	; 8a02
	defb 080h,001h,00eh,04ah	; 8a06
	defb 0c0h,000h,003h,0f7h	; 8a0a
	defb 0f0h,000h,000h,003h	; 8a0e
	defb 0fch,000h,000h,000h	; 8a12
	defb 0ffh,0fch,000h,000h	; 8a16
	defb 0ffh,0ffh,000h,000h	; 8a1a
	defb 0ffh,0ffh,010h,004h	; 8a1e
	defb 060h,000h,001h,0ffh	; 8a22
	defb 07eh,000h,000h,07fh	; 8a26
	defb 031h,080h,080h,03fh	; 8a2a
	defb 027h,040h,080h,01fh	; 8a2e
	defb 02ch,020h,080h,00fh	; 8a32
	defb 03bh,020h,080h,00fh	; 8a36
	defb 017h,090h,0c0h,007h	; 8a3a
	defb 013h,030h,0c0h,007h	; 8a3e
	defb 008h,058h,0e0h,003h	; 8a42
	defb 006h,088h,0f0h,003h	; 8a46
	defb 001h,0d8h,0f8h,003h	; 8a4a
	defb 000h,074h,0feh,001h	; 8a4e
	defb 000h,00eh,0ffh,080h	; 8a52
	defb 000h,006h,0ffh,0f0h	; 8a56
	defb 000h,000h,0ffh,0f9h	; 8a5a
	defb 000h,000h,0ffh,0ffh	; 8a5e
	defb 010h,004h,018h,000h	; 8a62
	defb 0c0h,0ffh,01dh,000h	; 8a66
	defb 0c0h,07fh,00ch,080h	; 8a6a
	defb 0c0h,03fh,013h,0c0h	; 8a6e
	defb 0c0h,01fh,016h,020h	; 8a72
	defb 0c0h,00fh,01dh,0a0h	; 8a76
	defb 0c0h,00fh,00bh,0d0h	; 8a7a
	defb 0e0h,007h,009h,090h	; 8a7e
	defb 0e0h,007h,004h,028h	; 8a82
	defb 0f0h,003h,002h,058h	; 8a86
	defb 0f8h,003h,001h,088h	; 8a8a
	defb 0fch,003h,000h,050h	; 8a8e
	defb 0feh,003h,000h,068h	; 8a92
	defb 0ffh,003h,000h,01ch	; 8a96
	defb 0ffh,081h,000h,00ch	; 8a9a
	defb 0ffh,0e1h,000h,000h	; 8a9e
	defb 0ffh,0f3h,010h,004h	; 8aa2
	defb 003h,000h,0f8h,07fh	; 8aa6
	defb 003h,000h,0f8h,07fh	; 8aaa
	defb 004h,080h,0f0h,03fh	; 8aae
	defb 00bh,040h,0e0h,01fh	; 8ab2
	defb 01ch,0e0h,0c0h,00fh	; 8ab6
	defb 013h,020h,0c0h,00fh	; 8aba
	defb 007h,080h,0c0h,00fh	; 8abe
	defb 013h,020h,0c0h,00fh	; 8ac2
	defb 014h,0a0h,0c0h,00fh	; 8ac6
	defb 00bh,040h,0e0h,01fh	; 8aca
	defb 008h,040h,0e0h,01fh	; 8ace
	defb 004h,080h,0f0h,03fh	; 8ad2
	defb 007h,080h,0f0h,03fh	; 8ad6
	defb 004h,080h,0f0h,03fh	; 8ada
	defb 003h,000h,0f8h,07fh	; 8ade
	defb 003h,000h,0f8h,07fh	; 8ae2
	defb 010h,004h,000h,018h	; 8ae6
	defb 0ffh,003h,000h,0b8h	; 8aea
	defb 0feh,003h,001h,030h	; 8aee
	defb 0fch,003h,003h,0c8h	; 8af2
	defb 0f8h,003h,004h,068h	; 8af6
	defb 0f0h,003h,005h,0b8h	; 8afa
	defb 0f0h,003h,00bh,0d0h	; 8afe
	defb 0e0h,007h,009h,090h	; 8b02
	defb 0e0h,007h,014h,020h	; 8b06
	defb 0c0h,00fh,01ah,040h	; 8b0a
	defb 0c0h,01fh,011h,080h	; 8b0e
	defb 0c0h,03fh,00ah,000h	; 8b12
	defb 0c0h,07fh,016h,000h	; 8b16
	defb 0c0h,0ffh,038h,000h	; 8b1a
	defb 081h,0ffh,030h,000h	; 8b1e
	defb 087h,0ffh,000h,000h	; 8b22
	defb 0cfh,0ffh,010h,004h	; 8b26
	defb 000h,006h,0ffh,080h	; 8b2a
	defb 000h,07eh,0feh,000h	; 8b2e
	defb 001h,08ch,0fch,001h	; 8b32
	defb 002h,0e4h,0f8h,001h	; 8b36
	defb 004h,034h,0f0h,001h	; 8b3a
	defb 004h,0dch,0f0h,001h	; 8b3e
	defb 009h,0e8h,0e0h,003h	; 8b42
	defb 00ch,0c8h,0e0h,003h	; 8b46
	defb 01ah,010h,0c0h,007h	; 8b4a
	defb 011h,060h,0c0h,00fh	; 8b4e
	defb 01bh,080h,0c0h,01fh	; 8b52
	defb 02eh,000h,080h,07fh	; 8b56
	defb 070h,000h,001h,0ffh	; 8b5a
	defb 060h,000h,00fh,0ffh	; 8b5e
	defb 000h,000h,09fh,0ffh	; 8b62
	defb 000h,000h,0ffh,0ffh	; 8b66
	defb 010h,004h,000h,000h	; 8b6a
	defb 0ffh,0ffh,000h,000h	; 8b6e
	defb 0ffh,0ffh,000h,000h	; 8b72
	defb 0ffh,080h,000h,07bh	; 8b76
	defb 0feh,000h,001h,0e7h	; 8b7a
	defb 0f8h,000h,006h,032h	; 8b7e
	defb 0f0h,000h,008h,0d2h	; 8b82
	defb 0e0h,000h,011h,0eah	; 8b86
	defb 0c0h,000h,018h,0ceh	; 8b8a
	defb 0c0h,000h,024h,01ch	; 8b8e
	defb 080h,001h,052h,070h	; 8b92
	defb 000h,003h,0efh,0c0h	; 8b96
	defb 000h,00fh,0c0h,000h	; 8b9a
	defb 000h,03fh,000h,000h	; 8b9e
	defb 03fh,0ffh,000h,000h	; 8ba2
	defb 0ffh,0ffh,000h,000h	; 8ba6
	defb 0ffh,0ffh,010h,004h	; 8baa
	defb 000h,000h,0ffh,0ffh	; 8bae
	defb 000h,000h,0ffh,0ffh	; 8bb2
	defb 000h,000h,0ffh,0ffh	; 8bb6
	defb 000h,000h,0feh,00fh	; 8bba
	defb 001h,0b0h,0f8h,007h	; 8bbe
	defb 006h,018h,0c0h,003h	; 8bc2
	defb 039h,054h,000h,000h	; 8bc6
	defb 0d2h,0ebh,000h,000h	; 8bca
	defb 0d2h,0ebh,000h,000h	; 8bce
	defb 039h,054h,000h,000h	; 8bd2
	defb 006h,018h,0c0h,003h	; 8bd6
	defb 001h,0b0h,0f8h,007h	; 8bda
	defb 000h,000h,0feh,00fh	; 8bde
	defb 000h,000h,0ffh,0ffh	; 8be2
	defb 000h,000h,0ffh,0ffh	; 8be6
	defb 000h,000h,0ffh,0ffh	; 8bea

; ----------------------------------------------------------------------
; DATOS dibujos_explosion: Seis dibujos de la moto rota: un 0, las 16 lineas y
;   los 6 bytes por linea (tres de dibujo y tres de mascara), y los puntos
;   0x8bee..0x8e40  (594 bytes)
DATA_dibujos_explosion:
	defb 000h,010h,006h	; 8bee
	defb 000h,040h,010h,0ffh,0bfh,0efh	; 8bf1
	defb 004h,022h,02ch,0f9h,09dh,0c3h	; 8bf7
	defb 008h,06dh,008h,0f3h,010h,0f7h	; 8bfd
	defb 040h,0b2h,000h,0beh,04dh,0ffh	; 8c03
	defb 005h,049h,040h,0f2h,086h,0bfh	; 8c09
	defb 09ah,046h,008h,020h,001h,077h	; 8c0f
	defb 04ah,022h,060h,091h,0c1h,01fh	; 8c15
	defb 040h,069h,070h,097h,080h,08fh	; 8c1b
	defb 001h,0b6h,0c8h,0f2h,008h,007h	; 8c21
	defb 002h,07ch,0b0h,0edh,002h,00fh	; 8c27
	defb 091h,02ah,0a8h,020h,001h,017h	; 8c2d
	defb 048h,061h,0d0h,090h,000h,02fh	; 8c33
	defb 012h,08ah,088h,0ech,001h,057h	; 8c39
	defb 003h,024h,040h,0fch,01bh,0bfh	; 8c3f
	defb 000h,0d0h,000h,0ffh,02fh,0ffh	; 8c45
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 8c4b
	defb 000h,010h,006h	; 8c51
	defb 000h,00ah,00dh,0ffh,0f5h,0f2h	; 8c54
	defb 009h,02dh,012h,0f6h,0c2h,0e1h	; 8c5a
	defb 056h,0c2h,0e4h,0a9h,001h,003h	; 8c60
	defb 009h,085h,084h,0f0h,000h,003h	; 8c66
	defb 010h,020h,008h,0e8h,000h,007h	; 8c6c
	defb 02ch,072h,018h,0c0h,000h,007h	; 8c72
	defb 011h,066h,024h,0e0h,000h,01bh	; 8c78
	defb 06bh,0efh,040h,090h,000h,03fh	; 8c7e
	defb 093h,0ffh,050h,000h,000h,00fh	; 8c84
	defb 0a3h,0a6h,0e8h,000h,000h,007h	; 8c8a
	defb 059h,030h,014h,0a0h,000h,00bh	; 8c90
	defb 010h,070h,068h,0e0h,000h,007h	; 8c96
	defb 021h,00ch,038h,0c0h,000h,007h	; 8c9c
	defb 044h,09ah,0c8h,081h,000h,007h	; 8ca2
	defb 09ah,055h,030h,005h,088h,0cfh	; 8ca8
	defb 060h,022h,000h,09fh,0ddh,0ffh	; 8cae
	defb 000h,010h,006h,014h,039h,08ch	; 8cb4
	defb 0ebh,0c6h,073h,02bh,0c6h,072h	; 8cba
	defb 0c4h,000h,001h,016h,019h,084h	; 8cc0
	defb 0e0h,000h,003h,008h,07ch,008h	; 8cc6
	defb 0f0h,000h,007h,012h,0fdh,028h	; 8ccc
	defb 0e0h,000h,007h,014h,076h,0b0h	; 8cd2
	defb 0e0h,000h,00fh,011h,02fh,050h	; 8cd8
	defb 0e0h,000h,00fh,009h,0e5h,010h	; 8cde
	defb 0f0h,000h,00fh,013h,0f3h,0a0h	; 8ce4
	defb 0e0h,000h,01fh,013h,0dfh,0a0h	; 8cea
	defb 0e0h,000h,01fh,013h,0cfh,0a0h	; 8cf0
	defb 0e0h,000h,01fh,011h,0e3h,050h	; 8cf6
	defb 0e0h,000h,00fh,020h,050h,0a8h	; 8cfc
	defb 0c0h,000h,047h,024h,019h,010h	; 8d02
	defb 0c0h,000h,0efh,05bh,086h,000h	; 8d08
	defb 084h,001h,0ffh,020h,078h,000h	; 8d0e
	defb 0dfh,087h,0ffh,000h,010h,006h	; 8d14
	defb 001h,0deh,004h,0feh,001h,0fbh	; 8d1a
	defb 006h,001h,08ch,0f8h,000h,063h	; 8d20
	defb 008h,036h,050h,0f0h,000h,007h	; 8d26
	defb 010h,07fh,020h,0e0h,000h,00fh	; 8d2c
	defb 023h,0bfh,090h,0c0h,000h,00fh	; 8d32
	defb 027h,0ffh,0e8h,0c0h,000h,007h	; 8d38
	defb 023h,0feh,0e4h,0c0h,000h,003h	; 8d3e
	defb 047h,0ffh,068h,080h,000h,007h	; 8d44
	defb 047h,0ffh,074h,080h,000h,003h	; 8d4a
	defb 045h,0feh,0f4h,080h,000h,003h	; 8d50
	defb 023h,0ffh,0f4h,0c0h,000h,003h	; 8d56
	defb 023h,0f6h,0c8h,0c0h,000h,007h	; 8d5c
	defb 011h,06eh,010h,0e0h,000h,00fh	; 8d62
	defb 008h,01bh,024h,0f0h,000h,01bh	; 8d68
	defb 006h,080h,0cah,0b8h,000h,031h	; 8d6e
	defb 041h,07fh,004h,09eh,000h,0f9h	; 8d74
	defb 000h,010h,006h,000h,000h,002h	; 8d7a
	defb 0ffh,0ffh,0fdh,000h,04ch,000h	; 8d80
	defb 0ffh,0b3h,0ffh,001h,0a3h,000h	; 8d86
	defb 0feh,000h,0ffh,002h,01ch,040h	; 8d8c
	defb 0fch,000h,03fh,004h,06bh,020h	; 8d92
	defb 0f8h,000h,01fh,004h,0ffh,0a0h	; 8d98
	defb 0f8h,000h,01fh,009h,0ffh,0c0h	; 8d9e
	defb 0f0h,000h,01fh,009h,0ffh,080h	; 8da4
	defb 0f0h,000h,01fh,009h,07fh,020h	; 8daa
	defb 0f0h,000h,01fh,008h,0dfh,0a0h	; 8db0
	defb 0f0h,000h,01fh,008h,0cfh,0a0h	; 8db6
	defb 0f0h,000h,01fh,004h,063h,040h	; 8dbc
	defb 0f8h,000h,03fh,006h,014h,080h	; 8dc2
	defb 0f8h,000h,07fh,001h,0abh,000h	; 8dc8
	defb 0deh,000h,0ffh,020h,000h,000h	; 8dce
	defb 0afh,0ffh,0fbh,000h,000h,004h	; 8dd4
	defb 0dfh,0ffh,0f5h,000h,010h,006h	; 8dda
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 8de0
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 8de6
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 8dec
	defb 000h,070h,000h,0ffh,08fh,0ffh	; 8df2
	defb 002h,08ch,000h,0fch,003h,0ffh	; 8df8
	defb 004h,033h,000h,0f8h,000h,0ffh	; 8dfe
	defb 008h,074h,080h,0f0h,000h,07fh	; 8e04
	defb 009h,0fdh,000h,0f0h,000h,0ffh	; 8e0a
	defb 008h,0fdh,000h,0f0h,000h,0ffh	; 8e10
	defb 011h,0fch,080h,0e0h,000h,07fh	; 8e16
	defb 008h,071h,000h,0f0h,000h,0ffh	; 8e1c
	defb 004h,002h,000h,0f8h,001h,0ffh	; 8e22
	defb 003h,08ch,000h,0fch,003h,0ffh	; 8e28
	defb 000h,070h,000h,0ffh,08fh,0ffh	; 8e2e
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 8e34
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 8e3a

; ----------------------------------------------------------------------
; DATOS dibujo_suelo: La moto en el suelo, 16 lineas de 4 bytes. Sirve tambien
;   de sprite
;   0x8e40..0x8e83  (67 bytes)
DATA_dibujo_suelo:
	defb 000h,010h,004h	; 8e40
	defb 000h,01ch,0ffh,0c1h	; 8e43
	defb 000h,077h,0ffh,080h	; 8e47
	defb 000h,067h,0feh,000h	; 8e4b
	defb 001h,095h,0fch,000h	; 8e4f
	defb 002h,039h,0e8h,000h	; 8e53
	defb 014h,0d2h,0c0h,000h	; 8e57
	defb 014h,05bh,0c0h,000h	; 8e5b
	defb 00fh,02fh,0e0h,000h	; 8e5f
	defb 009h,0a6h,0f0h,000h	; 8e63
	defb 010h,0d8h,0e0h,001h	; 8e67
	defb 05ah,0d0h,080h,007h	; 8e6b
	defb 0d4h,0f0h,000h,007h	; 8e6f
	defb 0edh,060h,000h,00fh	; 8e73
	defb 0fch,000h,000h,01fh	; 8e77
	defb 078h,000h,003h,0ffh	; 8e7b
	defb 000h,000h,087h,0ffh	; 8e7f

; ----------------------------------------------------------------------
; DATOS indice_caidas: El dibujo de los estados 2 a 9
;   0x8e83..0x8e93  (16 bytes)
DATA_indice_caidas:
	defw 08befh,08c52h,08cb5h,08d18h,08d7bh,08ddeh,08e41h,08e41h	; 8e83

; ----------------------------------------------------------------------
; DATOS teclas: La fila (x 8) y el bit de cada una de las siete, y una de
;   sobra
;   0x8e93..0x8e9b  (8 bytes)
DATA_teclas:
	defb 026h,016h,024h,025h,040h,01dh,027h,0ffh	; 8e93  &.$%@.'.

; ----------------------------------------------------------------------
; DATOS circuito_en_ficha: Direccion de los datos del circuito y su numero
;   0x8e9b..0x8e9e  (3 bytes)
DATA_circuito_en_ficha:
	defw 00000h	; 8e9b
	defb 000h	; 8e9d

; ----------------------------------------------------------------------
; DATOS indice_circuitos: Los siete
;   0x8e9e..0x8eac  (14 bytes)
DATA_indice_circuitos:
	defw 08each,08ecdh,08eefh,08f06h,08f2eh,08f4fh,08f74h	; 8e9e

; ----------------------------------------------------------------------
; DATOS datos_circuitos: De cada uno: el mapa, lo que dura el segundo, el
;   tiempo base, las vueltas, dos bytes que no se leen, los espacios y el
;   pais, los espacios y el circuito, los metros, y el record: corredor,
;   tiempo y km/h (o 0xFF)
;   0x8eac..0x8f9b  (239 bytes)
DATA_datos_circuitos:
	defb 039h,06bh,027h,062h,005h,059h,06ah,004h,045h,053h,050h,041h,03ch,0c1h,001h,04ah	; 8eac  9k'b.Yj.ESPA<..J
	defb 041h,052h,041h,04dh,0c1h,0f0h,00ch,000h,000h,031h,03eh,033h,037h,03dh,035h,0b2h	; 8ebc  ARAM.....1>37=5.
	defb 07ah,088h,06ch,01ch,07bh,005h,04eh,06ah,003h,050h,04fh,052h,054h,055h,047h,041h	; 8ecc  z.l.{.Nj.PORTUGA
	defb 0cch,002h,04ah,045h,052h,045h,0dah,07ah,010h,000h,000h,032h,03eh,030h,032h,03dh	; 8edc  ..JERE.z...2>02=
	defb 035h,0b0h,07ch,011h,0e3h,018h,078h,005h,05fh,06ah,004h,049h,054h,041h,04ch,049h	; 8eec  5.|...x._j.ITALI
	defb 0c1h,002h,049h,04dh,04fh,04ch,0c1h,0b0h,013h,0ffh,01ah,070h,017h,075h,005h,03dh	; 8efc  ..IMOL.....p.u.=
	defb 06ah,003h,041h,04ch,045h,04dh,041h,04eh,049h,0c1h,001h,04eh,055h,052h,042h,055h	; 8f0c  j.ALEMANI..NURBU
	defb 052h,047h,052h,049h,04eh,0c7h,0beh,011h,00ch,000h,031h,03eh,035h,037h,03dh,030h	; 8f1c  RGRIN.....1>57=0
	defb 0b1h,08ch,0f7h,06eh,016h,097h,005h,049h,06ah,004h,048h,04fh,04ch,041h,04eh,044h	; 8f2c  ...n...Ij.HOLAND
	defb 0c1h,002h,041h,053h,053h,045h,0ceh,0f6h,017h,00ch,000h,032h,03eh,033h,030h,03dh	; 8f3c  ..ASSE.....2>30=
	defb 037h,0b9h,06ch,0c4h,06dh,01eh,064h,005h,053h,06ah,002h,059h,055h,047h,04fh,053h	; 8f4c  7.l.m.d.Sj.YUGOS
	defb 04ch,041h,056h,049h,0c1h,002h,052h,049h,04ah,045h,04bh,0c1h,048h,010h,000h,000h	; 8f5c  LAVI..RIJEK.H...
	defb 031h,03eh,034h,030h,03dh,031h,0b6h,096h,03eh,071h,014h,090h,005h,044h,06ah,001h	; 8f6c  1>40=1..>q...Dj.
	defb 043h,048h,045h,043h,04fh,053h,04ch,04fh,056h,041h,051h,055h,049h,0c1h,003h,042h	; 8f7c  CHECOSLOVAQUI..B
	defb 052h,04eh,0cfh,012h,015h,002h,000h,032h,03eh,032h,034h,03dh,030h,0b2h,087h	; 8f8c  RN.....2>24=0..

; ----------------------------------------------------------------------
; DATOS tono_motor: El ultimo tono
;   0x8f9b..0x8f9d  (2 bytes)
DATA_tono_motor:
	defw 00000h	; 8f9b

; ----------------------------------------------------------------------
; DATOS suelo_motor: El suelo que se pisa
;   0x8f9d..0x8f9f  (2 bytes)
DATA_suelo_motor:
	defw 00000h	; 8f9d

; ----------------------------------------------------------------------
; DATOS velocidad_motor: Las dos velocidades, X e Y
;   0x8f9f..0x8fa3  (4 bytes)
DATA_velocidad_motor:
	defw 00000h,00000h	; 8f9f

; ----------------------------------------------------------------------
; DATOS revoluciones: La velocidad que cuenta y las revoluciones, que la
;   siguen poco a poco. Los km/h del marcador son la mitad de las revoluciones
;   0x8fa3..0x8fa7  (4 bytes)
DATA_revoluciones:
	defw 00000h,00000h	; 8fa3

; ======================================================================
; CODIGO 0x8fa7..0x900f  (104 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; EL RUIDO DEL MOTOR
; ----------------------------------------------------------------------
motor_solo_y:		; Suma de las dos
	add hl,de			;8fa7
	ex de,hl			;8fa8
	jr L_8FCD		;8fa9
ruido_motor:		; En cada interrupcion. Las revoluciones suben de una en una hacia un cuarto de la velocidad, y bajan de golpe
	ld hl,(08f9fh)		;8fab   ; la velocidad X
	ld de,(08fa1h)		;8fae   ; y la Y
	ld a,(08f9dh)		;8fb2   ; el suelo
	cp 008h		;8fb5   ; estos cuatro son los de ir en recto?
	jr z,motor_solo_y		;8fb7
	cp 004h		;8fb9   ; suelo 4
	jr z,motor_solo_y		;8fbb
	cp 002h		;8fbd   ; suelo 2
	jr z,motor_solo_y		;8fbf
	cp 001h		;8fc1   ; suelo 1
	jr z,motor_solo_y		;8fc3
	sbc hl,de		;8fc5   ; cual es mayor
	jr c,L_8FCD		;8fc7
	ld de,(08f9fh)		;8fc9   ; velocidad motor
L_8FCD:
	ld (08fa3h),de		;8fcd   ; la que cuenta
	ex de,hl			;8fd1
	ld bc,000ffh		;8fd2   ; menos de 256: parada
	sbc hl,bc		;8fd5   ; mas de 255?
	jr c,$+106		;8fd7
	ex de,hl			;8fd9
	srl d		;8fda   ; un cuarto de la velocidad
	rr e		;8fdc
	srl d		;8fde
	rr e		;8fe0   ; dos pasos
	ld a,d			;8fe2   ; parada: calla
	or e			;8fe3
	jr z,$+93		;8fe4
	ld hl,(08fa5h)		;8fe6   ; las revoluciones de antes
	sbc hl,de		;8fe9   ; hay que bajar?
	ld c,000h		;8feb   ; subiendo
	jr nc,L_8FF3		;8fed   ; si
	add hl,de			;8fef   ; una mas
	inc hl			;8ff0
	jr L_8FFC		;8ff1
L_8FF3:
	inc c			;8ff3   ; C = 1: baja
	add hl,de			;8ff4   ; la media de las dos
	add hl,de			;8ff5
	srl h		;8ff6
	rr l		;8ff8   ; entre dos
	ld h,d			;8ffa
	ld l,e			;8ffb
L_8FFC:
	ld (08fa5h),hl		;8ffc   ; las nuevas
	ld a,c			;8fff   ; bajando?
	or a			;9000
	jr nz,$+25		;9001   ; si: el tono baja sin saltos
	ld d,h			;9003   ; las revoluciones por tres
	ld e,l			;9004
	add hl,hl			;9005
	add hl,de			;9006
	ld a,h			;9007   ; el byte alto es la marcha (0 a 5), que no se usa
	ld h,000h		;9008   ; y el tono sale del bajo
	add hl,hl			;900a   ; por dos. El tono sube y vuelve abajo cada 85 revoluciones, como al cambiar de marcha
	ld a,c			;900b
	or a			;900c
	jr $+13		;900d

; ----------------------------------------------------------------------
; DATOS trozo_suelto_2: Otra cuenta del tono, que si usaba la marcha. No se
;   llega a ella
;   0x900f..0x901a  (11 bytes)
DATA_trozo_suelto_2:
	defb 0ebh,06fh,026h,000h,029h,029h,029h,029h,029h,029h,019h	; 900f  .o&.)))))).

; ======================================================================
; CODIGO 0x901a..0x904e  (52 bytes)
; ======================================================================


L_901A:
	ld de,00708h		;901a   ; el tono: 1.800 menos eso
	ex de,hl			;901d
	sbc hl,de		;901e
	ld (08f9bh),hl		;9020   ; tono motor
	ld a,007h		;9023   ; el mezclador: tono en A y B, ruido en C
	ld c,0a0h		;9025   ; al PSG
	call registro_psg		;9027   ; al PSG
	ld hl,(08f9bh)		;902a   ; el tono
	ld a,005h		;902d   ; el byte alto, canal C
	ld c,h			;902f
	call registro_psg		;9030   ; lo escribe
	ld a,004h		;9033   ; y el bajo
	ld c,l			;9035
	call registro_psg		;9036   ; lo escribe
	ld a,00ah		;9039   ; el volumen del canal C
	ld c,00fh		;903b   ; al maximo
	call registro_psg		;903d   ; lo escribe
	ret			;9040
L_9041:
	ld hl,00000h		;9041   ; sin revoluciones
	ld (08fa5h),hl		;9044   ; a cero
calla_motor:		; El canal C, a cero
	ld a,00ah		;9047
	ld c,000h		;9049   ; en silencio
	jp registro_psg		;904b

; ----------------------------------------------------------------------
; DATOS indice_efectos: Los cuatro efectos de sonido
;   0x904e..0x9056  (8 bytes)
DATA_indice_efectos:
	defw 09056h,09077h,0908eh,09091h	; 904e  -> DATA_efecto_1 DATA_efecto_2 DATA_efecto_3 DATA_efecto_4

; ----------------------------------------------------------------------
; DATOS efecto_1: Dos bytes por paso: volumen, mezcla y parte alta del tono; y
;   la baja. 0xFF acaba
;   0x9056..0x9077  (33 bytes)
DATA_efecto_1:
	defb 0f4h,03ch,0e4h,03eh,0d4h,040h,0c4h,042h,0b4h,044h,0a4h,046h,094h,048h,084h,04ah	; 9056  .<.>.@.B.D.F.H.J
	defb 074h,04ch,064h,04eh,054h,050h,044h,052h,034h,054h,024h,056h,014h,058h,004h,05ah	; 9066  tLdNTPDR4T$V.X.Z
	defb 0ffh	; 9076

; ----------------------------------------------------------------------
; DATOS efecto_2: El de la moto rota
;   0x9077..0x908e  (23 bytes)
DATA_efecto_2:
	defb 0d4h,050h,0e4h,05ah,0f4h,064h,0d4h,082h,0b4h,0a0h,094h,0beh,074h,0dch,054h,0fah	; 9077  .P.Z.d......t.T.
	defb 035h,018h,015h,036h,005h,054h,0ffh	; 9087

; ----------------------------------------------------------------------
; DATOS efecto_3: El del derrape
;   0x908e..0x9091  (3 bytes)
DATA_efecto_3:
	defb 0a5h,050h,0ffh	; 908e

; ----------------------------------------------------------------------
; DATOS efecto_4: El de pararse
;   0x9091..0x90dc  (75 bytes)
DATA_efecto_4:
	defb 0a4h,0b4h,0a4h,0b1h,0a4h,0aeh,0a4h,0abh,0a4h,0a8h,0a4h,0a5h,0a4h,0a2h,0a4h,09fh	; 9091  ................
	defb 0a4h,09ch,0a4h,099h,0a4h,096h,0a4h,093h,0a4h,098h,0a4h,09dh,0a4h,0a2h,0a4h,0a7h	; 90a1  ................
	defb 0a4h,0ach,0a4h,0b1h,0a4h,0b6h,0a4h,0bbh,0a4h,0c0h,0a4h,0c5h,0a4h,0cah,0a4h,0cfh	; 90b1  ................
	defb 0a4h,0d4h,0a4h,0d9h,0a4h,0d9h,094h,0d9h,094h,0d9h,084h,0e0h,074h,0e7h,064h,0eeh	; 90c1  ............t.d.
	defb 054h,0f5h,044h,0fch,035h,003h,025h,00ah,015h,011h,0ffh	; 90d1  T.D.5.%....

; ----------------------------------------------------------------------
; DATOS pintas: Una por corredor. Solo importa la del jugador, 0x0F: su moto
;   se pinta con el sprite
;   0x90dc..0x90e8  (12 bytes)
DATA_pintas:
	defb 00fh,00ch,002h,00ch,00ah,006h,007h,004h,00dh,002h,00bh,00dh	; 90dc  ............

; ----------------------------------------------------------------------
; DATOS mandos_sueltos: Arriba, abajo, derecha e izquierda: lo que hacen a
;   veces las otras motos
;   0x90e8..0x90ec  (4 bytes)
DATA_mandos_sueltos:
	defb 008h,004h,002h,001h	; 90e8

; ----------------------------------------------------------------------
; DATOS variables_choques: Y de la moto, rumbo, filas en comun y X
;   0x90ec..0x90f2  (6 bytes)
DATA_variables_choques:
	defb 000h,000h	; 90ec
	defb 000h	; 90ee
	defb 000h	; 90ef
	defb 000h,000h	; 90f0

; ----------------------------------------------------------------------
; DATOS nombres_teclas: Los siete mandos
;   0x90f2..0x913e  (76 bytes)
DATA_nombres_teclas:
	defb 041h,052h,052h,049h,042h,041h,03ah,020h,000h,041h,042h,041h,04ah,04fh,03ah,020h	; 90f2  ARRIBA: .ABAJO: 
	defb 000h,049h,05ah,051h,055h,049h,045h,052h,044h,041h,03ah,020h,000h,044h,045h,052h	; 9102  .IZQUIERDA: .DER
	defb 045h,043h,048h,041h,03ah,020h,000h,046h,052h,045h,04eh,04fh,02fh,045h,04dh,042h	; 9112  ECHA: .FRENO/EMB
	defb 052h,041h,047h,055h,045h,03ah,020h,000h,050h,041h,055h,053h,041h,03ah,020h,000h	; 9122  RAGUE: .PAUSA: .
	defb 041h,042h,041h,04eh,044h,04fh,04eh,041h,052h,03ah,020h,000h	; 9132  ABANDONAR: .

; ======================================================================
; CODIGO 0x913e..0x9182  (68 bytes)
; ======================================================================


ficha_circuito:		; La pantalla del circuito: plano, nombre, metros y vuelta record
	ld a,(08e9dh)		;913e   ; el circuito, desde 1
	inc a			;9141
	cp 002h		;9142   ; en Jerez...
	jr z,L_9148		;9144
	ld a,001h		;9146   ; el decorado 1
L_9148:
	call pinta_decorado		;9148   ; el decorado 1 o el 2
	ld a,(08e9dh)		;914b
	inc a			;914e
	cp 004h		;914f   ; en Alemania...
	jr z,L_9155		;9151
	ld a,005h		;9153   ; el decorado 5
L_9155:
	call pinta_decorado		;9155   ; decorado 4 o 5
	ld a,00ah		;9158   ; el 10
	call pinta_decorado		;915a   ; el 10
	ld a,003h		;915d   ; el 3
	call pinta_decorado		;915f   ; y el 3
	ld ix,(08e9bh)		;9162   ; los datos del circuito
	ld a,(ix+000h)		;9166   ; lo que dura el segundo
	ld (0c344h),a		;9169   ; lo guarda para el reloj
	inc ix		;916c   ; el tiempo base
	ld a,(ix+000h)		;916e   ; el tiempo base
	ld (07494h),a		;9171   ; tiempo base
	inc ix		;9174   ; se salta las vueltas y los dos que siguen
	inc ix		;9176
	inc ix		;9178
	inc ix		;917a
	ld hl,0140fh		;917c   ; columna 20, fila 15
	call escribe_en		;917f

; ----------------------------------------------------------------------
; DATOS texto_9182: Texto: GP. DE
;   0x9182..0x9189  (7 bytes)
DATA_texto_9182:
	defb 047h,050h,02eh,020h,044h,045h,000h	; 9182

; ======================================================================
; CODIGO 0x9189..0x91c2  (57 bytes)
; ======================================================================


	ld hl,01010h		;9189   ; columna 16, fila 16
	call escribe_con_espacios		;918c   ; el pais
	ld a,001h		;918f   ; letra doble
	ld (0c340h),a		;9191   ; letra doble
	ld hl,01105h		;9194   ; columna 17, fila 5
	ld a,(08e9dh)		;9197
	cp 003h		;919a   ; Nurburgring es muy largo
	jr z,L_91A0		;919c
	ld h,013h		;919e   ; columna 19 en los demas
L_91A0:
	call escribe_con_espacios		;91a0   ; el circuito
	xor a			;91a3   ; formato normal
	ld (0c340h),a		;91a4   ; letra normal
	ld (0c341h),a		;91a7   ; numeros sin ceros delante
	ld hl,01508h		;91aa   ; columna 21, fila 8
	ld (0c301h),hl		;91ad   ; posicion
	ld l,(ix+000h)		;91b0   ; los metros
	inc ix		;91b3
	ld h,(ix+000h)		;91b5   ; la parte alta
	inc ix		;91b8
	ld e,0ffh		;91ba   ; nada en los ceros
	call escribe_4_cifras		;91bc   ; cuatro cifras
	call escribe_texto		;91bf

; ----------------------------------------------------------------------
; DATOS texto_91c2: Texto: m.
;   0x91c2..0x91c6  (4 bytes)
DATA_texto_91c2:
	defb 020h,06dh,02eh,000h	; 91c2

; ======================================================================
; CODIGO 0x91c6..0x91cc  (6 bytes)
; ======================================================================


	ld hl,01112h		;91c6   ; columna 17, fila 18
	call escribe_en		;91c9

; ----------------------------------------------------------------------
; DATOS texto_91cc: Texto: VUELTA RECORD
;   0x91cc..0x91da  (14 bytes)
DATA_texto_91cc:
	defb 056h,055h,045h,04ch,054h,041h,020h,052h,045h,043h,04fh,052h,044h,000h	; 91cc  VUELTA RECORD.

; ======================================================================
; CODIGO 0x91da..0x91ec  (18 bytes)
; ======================================================================


	ld hl,01014h		;91da   ; columna 16, fila 20
	ld (0c301h),hl		;91dd   ; posicion
	ld a,(ix+000h)		;91e0   ; el corredor
	inc ix		;91e3
	cp 0ffh		;91e5   ; no hay record?
	jr nz,$+42		;91e7
	call escribe_texto		;91e9

; ----------------------------------------------------------------------
; DATOS texto_91ec: Texto: SIN DATOS
;   0x91ec..0x91f9  (13 bytes)
DATA_texto_91ec:
	defb 020h,020h,020h,053h,049h,04eh,020h,044h,041h,054h,04fh,053h,000h	; 91ec     SIN DATOS.

; ======================================================================
; CODIGO 0x91f9..0x91ff  (6 bytes)
; ======================================================================


	ld hl,01016h		;91f9   ; columna 16, fila 22
	call escribe_en		;91fc   ; NUEVO TRAZADO: no hay tiempo de antes

; ----------------------------------------------------------------------
; DATOS texto_91ff: Texto: NUEVO TRAZADO
;   0x91ff..0x920e  (15 bytes)
DATA_texto_91ff:
	defb 020h,04eh,055h,045h,056h,04fh,020h,054h,052h,041h,05ah,041h,044h,04fh,000h	; 91ff   NUEVO TRAZADO.

; ======================================================================
; CODIGO 0x920e..0x922a  (28 bytes)
; ======================================================================


	jp nada		;920e
L_9211:
	call escribe_corredor_centrado		;9211   ; quien tiene el record
	ld hl,01016h		;9214   ; debajo
	call escribe_con_espacios		;9217   ; el tiempo
	ld a,020h		;921a   ; un espacio
	call escribe_letra		;921c
	ld a,(ix+000h)		;921f   ; y la velocidad
	or a			;9222   ; sin velocidad
	ret z			;9223
	call escribe_byte		;9224
	call escribe_texto		;9227

; ----------------------------------------------------------------------
; DATOS texto_922a: Texto: K/H
;   0x922a..0x922f  (5 bytes)
DATA_texto_922a:
	defb 020h,04bh,02fh,048h,000h	; 922a

; ======================================================================
; CODIGO 0x922f..0x9256  (39 bytes)
; ======================================================================


	jp nada		;922f
escribe_con_espacios:		; En HL, los espacios que diga el primer byte de IX y el texto. La ultima letra lleva el bit 7
	ld (0c301h),hl		;9232   ; posicion
	ld a,(ix+000h)		;9235   ; cuantos
	inc ix		;9238
	and a			;923a
	jr z,L_9245		;923b   ; ninguno
	ld b,a			;923d
L_923E:
	ld a,020h		;923e   ; un espacio
	call escribe_letra		;9240   ; lo escribe
	djnz L_923E		;9243
L_9245:
	ld a,(ix+000h)		;9245   ; la letra
	and 07fh		;9248   ; sin el bit 7
	call escribe_letra		;924a   ; la escribe
	bit 7,(ix+000h)		;924d   ; era la ultima?
	inc ix		;9251
	jr z,L_9245		;9253
	ret			;9255

; ----------------------------------------------------------------------
; DATOS rejilla_de_letras: Restos de otro programa que pintaba letras con el
;   dibujante de decorados. No lleva a ellos ningun salto
;   0x9256..0x92a5  (79 bytes)
DATA_rejilla_de_letras:
	defb 0ddh,05eh,000h,0ddh,056h,001h,01ah,03dh,0f5h,013h,013h,01ah,067h,02eh,000h,0cbh	; 9256  .^..V..=....g...
	defb 03ch,0cbh,01dh,0cbh,03ch,0cbh,01dh,0cbh,03ch,0cbh,01dh,001h,009h,0d0h,009h,022h	; 9266  <...<...<......"
	defb 0a3h,0cfh,021h,008h,02ch,022h,0a1h,0cfh,03eh,010h,032h,0a9h,0cfh,03eh,002h,032h	; 9276  ..!.,"..>.2..>.2
	defb 0abh,0cfh,0c1h,0c5h,0cdh,015h,0c4h,02ah,0a3h,0cfh,001h,020h,000h,009h,022h,0a3h	; 9286  .......*... ..".
	defb 0cfh,02ah,0a1h,0cfh,001h,000h,004h,009h,022h,0a1h,0cfh,0c1h,010h,0e5h,0c9h	; 9296  .*......"......

; ======================================================================
; CODIGO 0x92a5..0x933e  (153 bytes)
; ======================================================================


escribe_en:		; Coloca en HL (columna y fila) y escribe el texto que va detras del call
	ld (0c301h),hl		;92a5   ; posicion
	jp escribe_texto		;92a8
pinta_decorado_p1:		; El decorado que diga p1
	ld a,(0cfa1h)		;92ab   ; p1
pinta_decorado:		; El decorado A
	push af			;92ae
	ld (L_9328+1),a		;92af   ; para saber luego si es el 0
	cp 009h		;92b2   ; el 9 lleva la firma
	call z,firma		;92b4   ; DINAMIC SOFT. 1988
	pop af			;92b7
	ld c,a			;92b8   ; el decorado
	ld h,000h		;92b9
	ld l,a			;92bb
	add hl,hl			;92bc   ; dos bytes
	ld de,05790h		;92bd   ; la tabla
	add hl,de			;92c0   ; en la tabla
	ld e,(hl)			;92c1
	inc hl			;92c2
	ld d,(hl)			;92c3
	push de			;92c4   ; IX = la lista de piezas
	pop ix		;92c5
L_92C7:
	ld a,(ix+000h)		;92c7   ; que pieza
	inc a			;92ca
	jr z,L_9328		;92cb   ; no hay mas
	dec a			;92cd   ; la tabla de piezas
	ld h,000h		;92ce
	ld l,a			;92d0
	add hl,hl			;92d1
	ld de,05bbbh		;92d2   ; indice piezas
	add hl,de			;92d5   ; en la tabla
	ld e,(hl)			;92d6
	inc hl			;92d7
	ld d,(hl)			;92d8
	ld hl,05c41h		;92d9   ; desde donde se cuenta
	add hl,de			;92dc   ; su principio
	ld e,(hl)			;92dd   ; las lineas y los bytes
	inc hl			;92de
	ld d,(hl)			;92df
	inc hl			;92e0
	ld c,(ix+001h)		;92e1   ; la Y
	ld b,(ix+002h)		;92e4   ; y la X
	call pinta_pieza		;92e7   ; la pinta
	ld a,(ix+003h)		;92ea   ; repetida?
	and 07fh		;92ed
	call nz,repite_pieza		;92ef   ; las demas
	ld bc,00004h		;92f2   ; la siguiente
	add ix,bc		;92f5   ; cuatro bytes por pieza
	jr L_92C7		;92f7
repite_pieza:		; A veces en total
	dec a			;92f9   ; menos la que ya esta
	ret z			;92fa
	ld (09320h),a		;92fb   ; las que faltan
	push hl			;92fe
	bit 7,(ix+003h)		;92ff   ; bit 7: hacia abajo
	ld l,e			;9303   ; lineas
	ld h,000h		;9304
	jr nz,L_930A		;9306
	ld l,h			;9308   ; 0 y los bytes de ancho
	ld h,d			;9309
L_930A:
	ld a,l			;930a   ; lo que baja
	ld (09316h),a		;930b   ; cambia la instruccion de 0x9315
	ld a,h			;930e   ; dos medios caracteres por byte
	add a,a			;930f
	ld (0931ah),a		;9310   ; lo que se corre
	pop hl			;9313
L_9314:
	ld a,c			;9314   ; la Y nueva
	add a,000h		;9315   ; mas lo que baja
	ld c,a			;9317
	ld a,b			;9318   ; y la X
	add a,000h		;9319   ; mas lo que se corre
	ld b,a			;931b
	call pinta_pieza		;931c   ; otra
	ld a,000h		;931f   ; una menos
	dec a			;9321
	ld (09320h),a		;9322   ; cambia la instruccion de 0x931F
	jr nz,L_9314		;9325
	ret			;9327
L_9328:
	ld a,000h		;9328   ; el decorado 0, que es el de la carrera?
	or a			;932a
	ret nz			;932b
	ld hl,02418h		;932c   ; el hueco de la pista: fila 4, columna 3
	ld d,012h		;932f   ; dieciocho filas
L_9331:
	ld bc,00090h		;9331   ; 18 caracteres
	ld a,021h		;9334   ; verde sobre negro
	call llena_vram		;9336   ; a la tabla de colores
	inc h			;9339   ; la fila siguiente, 256 mas alla
	dec d			;933a
	jr nz,L_9331		;933b
	ret			;933d

; ----------------------------------------------------------------------
; DATOS suelto_933e: Un ret de mas
;   0x933e..0x933f  (1 bytes)
DATA_suelto_933e:
	defb 0c9h	; 933e

; ======================================================================
; CODIGO 0x933f..0x93f0  (177 bytes)
; ======================================================================


pinta_pieza:		; Primero los colores y luego los puntos
	push hl			;933f
	push de			;9340
	push bc			;9341
	push ix		;9342
	ld (0cfa1h),bc		;9344   ; Y y X
	ld a,e			;9348   ; lineas
	ld (0cfa9h),de		;9349   ; bytes
	ld a,d			;934d
	ld (0cfabh),a		;934e   ; p6
	ld (0cfa3h),hl		;9351   ; los puntos
	ld bc,(0cfabh)		;9354   ; p6
	ld hl,(0cfa9h)		;9358   ; lineas x bytes
	ld b,000h		;935b
	ld h,b			;935d
	call multiplica		;935e   ; lineas x bytes
	ld bc,(0cfa3h)		;9361   ; detras van los atributos
	add hl,bc			;9365   ; detras de los puntos
	ld a,(0cfa9h)		;9366   ; p5
	ld bc,(0cfabh)		;9369   ; p6
	ld b,a			;936d
	srl b		;936e   ; filas de caracteres
	srl b		;9370
	srl b		;9372   ; lineas entre ocho
	call pinta_colores		;9374   ; los colores
	call pinta_puntos		;9377   ; y los puntos
	pop ix		;937a
	pop bc			;937c
	pop de			;937d
	pop hl			;937e
	ret			;937f
borra_con_clase:		; Si hay un campeonato empezado, con la cortina; si no, de golpe
	ld a,(04e05h)		;9380   ; en campeonato
	and a			;9383
	jp z,borra_pantalla		;9384
cortina:		; Borra la pantalla linea a linea, de la 16 a la 175, por una franja que se ensancha hasta la mitad y luego se estrecha. Los colores se quedan
	ld ix,04e76h		;9387   ; la direccion de cada linea
	ld e,010h		;938b   ; de la linea 16...
	ld d,00eh		;938d   ; por el margen
	ld c,012h		;938f   ; 18 caracteres
L_9391:
	ld a,e			;9391   ; hasta la linea 95...
	cp 060h		;9392
	jr nc,L_939A		;9394
	inc c			;9396   ; mas ancha
L_9397:
	dec d			;9397   ; y mas a la izquierda
	jr L_939F		;9398
L_939A:
	cp 080h		;939a   ; hasta la 127, solo mas a la izquierda
	jr c,L_9397		;939c
	dec c			;939e   ; y despues, mas estrecha
L_939F:
	push de			;939f
	ld l,d			;93a0   ; la columna
	ld h,000h		;93a1
	ld e,(ix+000h)		;93a3   ; la linea, como en el Spectrum
	inc ix		;93a6
	ld d,(ix+000h)		;93a8
	inc ix		;93ab
	add hl,de			;93ad   ; la columna
	ld b,c			;93ae
L_93AF:
	call borra_linea		;93af   ; una linea de un caracter
	inc hl			;93b2
	djnz L_93AF		;93b3
	pop de			;93b5
	ld a,001h		;93b6   ; una espera
	call espera_tandas		;93b8
	inc e			;93bb   ; la linea siguiente
	ld a,e			;93bc
	and 007h		;93bd   ; cada ocho lineas cambia de ancho
	jr nz,L_939F		;93bf
	ld a,0b0h		;93c1   ; hasta la 176
	cp e			;93c3
	jr nz,L_9391		;93c4
	ret			;93c6
marca_reloj:		; Suma diez al contador; cada vez que llega al tope del circuito, un segundo. p1 = lo que falta para volver a ensenarlo
	ld a,(0c342h)		;93c7   ; en marcha?
	and a			;93ca
	ret z			;93cb
	ld hl,0c343h		;93cc   ; el contador
	ld a,(hl)			;93cf
	add a,00ah		;93d0   ; diez mas
	ld (hl),a			;93d2   ; lo guarda
	inc hl			;93d3
	sub (hl)			;93d4   ; llega al tope?
	ret c			;93d5
	dec hl			;93d6
	ld (hl),a			;93d7   ; y el resto para el siguiente
	call suma_segundo		;93d8   ; un segundo
	ld a,(0cfa1h)		;93db   ; el tiempo de la vuelta sigue a la vista?
	and a			;93de
	jr z,L_93E6		;93df
	dec a			;93e1   ; uno menos
	ld (0cfa1h),a		;93e2   ; p1
	ret			;93e5
L_93E6:
	ld h,017h		;93e6   ; columna 23, fila 6
	ld l,006h		;93e8
	ld (0c301h),hl		;93ea   ; posicion
	call escribe_texto		;93ed   ; lo escribe

; ----------------------------------------------------------------------
; DATOS texto_93f0: Texto: 00:00
;   0x93f0..0x93f6  (6 bytes)
DATA_texto_93f0:
	defb 030h,030h,03ah,030h,030h,000h	; 93f0

; ======================================================================
; CODIGO 0x93f6..0x9410  (26 bytes)
; ======================================================================


	ret			;93f6
suma_segundo:
	ld hl,093f4h		;93f7   ; los segundos
	ld e,030h		;93fa   ; vuelta a 0
	call suma_cifra		;93fc   ; las unidades
	ret c			;93ff
	dec hl			;9400   ; los minutos, saltando los dos puntos
	dec hl			;9401
suma_cifra:		; Una cifra mas; carry si no hay que seguir
	inc (hl)			;9402   ; una mas
	ld a,(hl)			;9403
	cp 03ah		;9404   ; pasa de 9?
	ret c			;9406
	ld (hl),e			;9407   ; vuelve a 0
	dec hl			;9408   ; y la de su izquierda
	inc (hl)			;9409   ; la de la izquierda
	ld a,(hl)			;940a
	cp 036h		;940b   ; pasa de 5?
	ret c			;940d
	ld (hl),e			;940e   ; vuelve a 0
	ret			;940f

; ----------------------------------------------------------------------
; DATOS corredores: Doce fichas de 16 bytes: puntos, espacios para centrar y
;   nombre. La trece no corre: solo tiene un record
;   0x9410..0x94e2  (210 bytes)
DATA_corredores:
	defb 000h,001h,04ah,04fh,052h,047h,045h,020h,04dh,02eh,041h,053h,050h,041h,052h,000h	; 9410  ..JORGE M.ASPAR.
	defb 014h,001h,041h,04ch,045h,058h,020h,043h,052h,049h,056h,049h,04ch,04ch,045h,000h	; 9420  ..ALEX CRIVILLE.
	defb 016h,001h,053h,02eh,044h,04fh,052h,046h,04ch,049h,04eh,047h,055h,045h,052h,000h	; 9430  ..S.DORFLINGUER.
	defb 018h,001h,04dh,02eh,020h,048h,045h,052h,052h,045h,052h,04fh,053h,000h,000h,000h	; 9440  ..M. HERREROS...
	defb 01ah,001h,050h,045h,054h,045h,052h,020h,04fh,045h,054h,054h,04ch,000h,000h,000h	; 9450  ..PETER OETTL...
	defb 01ch,001h,04eh,02eh,020h,042h,04fh,047h,044h,041h,04eh,000h,000h,000h,000h,000h	; 9460  ..N. BOGDAN.....
	defb 006h,001h,04bh,02eh,020h,04ah,055h,048h,041h,053h,05ah,000h,000h,000h,000h,000h	; 9470  ..K. JUHASZ.....
	defb 005h,001h,04ah,02eh,020h,056h,041h,04eh,020h,044h,04fh,04eh,047h,045h,04eh,000h	; 9480  ..J. VAN DONGEN.
	defb 002h,001h,048h,02eh,054h,04fh,052h,052h,04fh,04eh,054h,045h,047h,055h,049h,000h	; 9490  ..H.TORRONTEGUI.
	defb 003h,001h,047h,02eh,020h,047h,04eh,041h,04eh,049h,000h,000h,000h,000h,000h,000h	; 94a0  ..G. GNANI......
	defb 004h,001h,047h,02eh,020h,041h,053h,043h,041h,052h,045h,047h,047h,049h,000h,000h	; 94b0  ..G. ASCAREGGI..
	defb 014h,001h,058h,041h,056h,049h,045h,052h,020h,041h,052h,055h,04dh,049h,000h,000h	; 94c0  ..XAVIER ARUMI..
	defb 000h,001h,049h,041h,04eh,020h,043h,04fh,04eh,04eh,041h,043h,048h,049h,045h,000h	; 94d0  ..IAN CONNACHIE.
	defb 045h,000h	; 94e0

; ----------------------------------------------------------------------
; DATOS sin_escribir_1: Relleno de memoria sin usar: tandas de 0xFF y 0x00
;   0x94e2..0x97f4  (786 bytes)
DATA_sin_escribir_1:
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 94e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 94f2  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,080h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 9502  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,080h	; 9512  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 9522  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h	; 9532  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 9542  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h	; 9552  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 9562  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,080h	; 9572  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h	; 9582  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 9592  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,080h	; 95a2  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,080h,0ffh,0ffh,0ffh,0ffh,080h,000h,080h,080h	; 95b2  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 95c2  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,080h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 95d2  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 95e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 95f2  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 9602  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 9612  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 9622  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 9632  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 9642  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 9652  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 9662  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,07fh,0ffh,0ffh,000h,000h,000h,000h	; 9672  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 9682  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 9692  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 96a2  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 96b2  ................
	defb 0ffh,0ffh,07fh,0ffh,000h,000h,000h,000h,0ffh,07fh,0ffh,0ffh,000h,000h,000h,000h	; 96c2  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 96d2  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,07fh,0ffh,0ffh,000h,000h,000h,000h	; 96e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 96f2  ................
	defb 0ffh,0bfh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0bfh,0ffh,000h,000h,000h,000h	; 9702  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 9712  ................
	defb 0ffh,0ffh,0bfh,0bfh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 9722  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 9732  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0bfh,0ffh,000h,000h,000h,000h	; 9742  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 9752  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 9762  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 9772  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0bfh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 9782  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 9792  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 97a2  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 97b2  ................
	defb 0ffh,0ffh,0bfh,0ffh,000h,000h,000h,000h,0bfh,0bfh,0ffh,0ffh,000h,000h,000h,000h	; 97c2  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 97d2  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 97e2  ................
	defb 0ffh,0ffh	; 97f2

; ======================================================================
; CODIGO 0x97f4..0x980b  (23 bytes)
; ======================================================================


sube_primer_trozo:		; Del principio de "asp1", que esta en 0x4000 porque alli hay RAM, a su sitio. 0x4000 queda para el bufer
	ld hl,04000h		;97f4   ; 1.000 bytes...
	ld de,08000h		;97f7   ; ...a 0x8000
	ld bc,003e8h		;97fa   ; los que faltaban por encima de 0x8000
	ldir		;97fd
	ld hl,043e8h		;97ff   ; los 2.381 siguientes...
	ld de,0dc5ch		;9802   ; ...detras del segundo BIN
	ld bc,0094dh		;9805   ; lo que queda hasta 0x4D35
	ldir		;9808
	ret			;980a   ; vuelve

; ----------------------------------------------------------------------
; DATOS sin_escribir_2: Mas relleno de memoria sin usar
;   0x980b..0x9858  (77 bytes)
DATA_sin_escribir_2:
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; 980b  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; 981b  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; 982b  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; 983b  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h	; 984b  .............

; ======================================================================
; CODIGO 0x9858..0x9af7  (671 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; EL PROGRAMA COMPILADO
; De 0x9858 a 0xB829. Se nota en que cada orden sale siempre con las mismas instrucciones y en que guarda y vuelve
; a leer variables que ya tiene en un registro. Los comentarios de esta parte son esa orden, releida por
; tools/compilado.py: [x] es lo que hay en la direccion x, y un si dice lo que tiene que cumplirse para seguir.
; ----------------------------------------------------------------------
arranque:
	call arranque_maquina		;9858   ; rAM en la pagina 1, el VDP, los sprites y la interrupcion
	ld hl,0fc51h		;985b   ; borra_memoria(hl=0xFC51, bc=230)
	ld bc,000e6h		;985e
	call v_borra_memoria		;9861
	call v_prepara_sonido		;9864   ; los tres canales parados y los efectos en la interrupcion
	ld hl,04ddbh		;9867   ; motos = [0x4DDB + 6]
	ld bc,00006h		;986a
	add hl,bc			;986d   ; 0x4DDB + 6
	ld a,(hl)			;986e
	inc hl			;986f
	ld h,(hl)			;9870
	ld l,a			;9871
	ld (0fc51h),hl		;9872   ; motos
	ld hl,04ddbh		;9875   ; modo_cifras = [0x4DDB + 8]
	ld bc,00008h		;9878
	add hl,bc			;987b   ; 0x4DDB + 8
	ld a,(hl)			;987c
	inc hl			;987d
	ld h,(hl)			;987e
	ld l,a			;987f
	ld (0fc53h),hl		;9880   ; modo cifras
	ld hl,04ddbh		;9883   ; circuitos = [0x4DDB + 16]
	ld bc,00010h		;9886
	add hl,bc			;9889   ; 0x4DDB + 16
	ld a,(hl)			;988a
	inc hl			;988b
	ld h,(hl)			;988c
	ld l,a			;988d
	ld (0fc55h),hl		;988e   ; circuitos
	ld hl,04ddbh		;9891   ; mandos_al_azar = [0x4DDB + 20]
	ld bc,00014h		;9894
	add hl,bc			;9897   ; 0x4DDB + 20
	ld a,(hl)			;9898
	inc hl			;9899
	ld h,(hl)			;989a
	ld l,a			;989b
	ld (0fc57h),hl		;989c   ; mandos al azar
	ld hl,04ddbh		;989f   ; letras_teclado = [0x4DDB + 26]
	ld bc,0001ah		;98a2
	add hl,bc			;98a5   ; 0x4DDB + 26
	ld a,(hl)			;98a6
	inc hl			;98a7
	ld h,(hl)			;98a8
	ld l,a			;98a9
	ld (0fc59h),hl		;98aa   ; letras teclado
	ld hl,04ddbh		;98ad   ; teclas = [0x4DDB + 28]
	ld bc,0001ch		;98b0
	add hl,bc			;98b3   ; 0x4DDB + 28
	ld a,(hl)			;98b4
	inc hl			;98b5
	ld h,(hl)			;98b6
	ld l,a			;98b7
	ld (0fc5bh),hl		;98b8   ; teclas
	ld hl,04ddbh		;98bb   ; reloj = [0x4DDB + 30]
	ld bc,0001eh		;98be
	add hl,bc			;98c1   ; 0x4DDB + 30
	ld a,(hl)			;98c2
	inc hl			;98c3
	ld h,(hl)			;98c4
	ld l,a			;98c5
	ld (0fc5dh),hl		;98c6   ; reloj
	ld hl,04ddbh		;98c9   ; suelos = [0x4DDB + 32]
	ld bc,00020h		;98cc
	add hl,bc			;98cf   ; 0x4DDB + 32
	ld a,(hl)			;98d0
	inc hl			;98d1
	ld h,(hl)			;98d2
	ld l,a			;98d3
	ld (0fc5fh),hl		;98d4   ; suelos
	ld hl,04ddbh		;98d7   ; marcas = [0x4DDB + 34]
	ld bc,00022h		;98da
	add hl,bc			;98dd   ; 0x4DDB + 34
	ld a,(hl)			;98de
	inc hl			;98df
	ld h,(hl)			;98e0
	ld l,a			;98e1
	ld (0fc61h),hl		;98e2   ; marcas
	ld hl,04ddbh		;98e5   ; orden = [0x4DDB + 36]
	ld bc,00024h		;98e8
	add hl,bc			;98eb   ; 0x4DDB + 36
	ld a,(hl)			;98ec
	inc hl			;98ed
	ld h,(hl)			;98ee
	ld l,a			;98ef
	ld (0fc63h),hl		;98f0   ; orden
	ld hl,04ddbh		;98f3   ; motor = [0x4DDB + 38]
	ld bc,00026h		;98f6
	add hl,bc			;98f9   ; 0x4DDB + 38
	ld a,(hl)			;98fa
	inc hl			;98fb
	ld h,(hl)			;98fc
	ld l,a			;98fd
	ld (0fc65h),hl		;98fe   ; motor
	ld hl,04ddbh		;9901   ; efectos = [0x4DDB + 40]
	ld bc,00028h		;9904
	add hl,bc			;9907   ; 0x4DDB + 40
	ld a,(hl)			;9908
	inc hl			;9909
	ld h,(hl)			;990a
	ld l,a			;990b
	ld (0fc67h),hl		;990c   ; efectos
	ld hl,(0fc67h)		;990f   ; efecto_caida = [efectos + 0]
	ld a,(hl)			;9912
	inc hl			;9913
	ld h,(hl)			;9914
	ld l,a			;9915
	ld (0fc69h),hl		;9916   ; efecto caida
	ld hl,(0fc67h)		;9919   ; efecto_rota = [efectos + 2]
	ld bc,00002h		;991c
	add hl,bc			;991f   ; efectos + 2
	ld a,(hl)			;9920
	inc hl			;9921
	ld h,(hl)			;9922
	ld l,a			;9923
	ld (0fc6bh),hl		;9924   ; efecto rota
	ld hl,(0fc67h)		;9927   ; efecto_derrape = [efectos + 4]
	ld bc,00004h		;992a
	add hl,bc			;992d   ; efectos + 4
	ld a,(hl)			;992e
	inc hl			;992f
	ld h,(hl)			;9930
	ld l,a			;9931
	ld (0fc6dh),hl		;9932   ; efecto derrape
	ld hl,(0fc67h)		;9935   ; efecto_parada = [efectos + 6]
	ld bc,00006h		;9938
	add hl,bc			;993b   ; efectos + 6
	ld a,(hl)			;993c
	inc hl			;993d
	ld h,(hl)			;993e
	ld l,a			;993f
	ld (0fc6fh),hl		;9940   ; efecto parada
	ld hl,(0fc53h)		;9943   ; var_C340 = modo_cifras - 1
	ld bc,00001h		;9946
	xor a			;9949
	sbc hl,bc		;994a
	ld (0fc71h),hl		;994c   ; var C340
	ld hl,(0fc53h)		;994f   ; reloj_en_marcha = modo_cifras + 1
	ld bc,00001h		;9952
	add hl,bc			;9955
	ld (0fc73h),hl		;9956   ; reloj en marcha
	ld hl,(0fc73h)		;9959   ; var_C344 = reloj_en_marcha + 2
	ld bc,00002h		;995c
	add hl,bc			;995f
	ld (0fc75h),hl		;9960   ; var C344
	ld hl,(0fc75h)		;9963   ; tabulador = var_C344 + 1
	ld bc,00001h		;9966
	add hl,bc			;9969
	ld (0fc77h),hl		;996a   ; tabulador
	ld hl,04e05h		;996d   ; [0x4E05] = 0
	ex de,hl			;9970
	ld a,000h		;9971
	ld (de),a			;9973
	ld hl,00000h		;9974   ; circuito = 0
	ld (0fc79h),hl		;9977   ; circuito
	call v_borra_pantalla		;997a   ; blanco sobre negro, sin sprites y con los 768 caracteres en su sitio
	call menu_1		;997d   ; el principal
	jp gran_premio		;9980
siguiente_premio:		; Entre un Gran Premio y el siguiente: el menu de la competicion
	call v_borra_pantalla		;9983   ; blanco sobre negro, sin sprites y con los 768 caracteres en su sitio
	ld a,009h		;9986   ; p1 = 9
	ld (0cfa1h),a		;9988   ; p1
	call v_pinta_decorado		;998b   ; el decorado que diga p1
	call menu_2		;998e   ; el de la competicion
gran_premio:		; Los tiempos de los rivales, los entrenamientos, la parrilla y la carrera
	call v_tiempos_rivales		;9991   ; un tiempo para cada corredor: el que va mejor en el campeonato, sale delante
	ld hl,000ffh		;9994   ; mejor_tiempo = 255
	ld (0fc7bh),hl		;9997   ; mejor tiempo
	ld hl,000ffh		;999a   ; p1 = 255
	ld (0cfa1h),hl		;999d   ; p1
	call v_puesto_por_tiempo		;99a0   ; p1 = el tiempo del jugador
	ld hl,(0cfa1h)		;99a3   ; puesto = p1
	ld (0fc7dh),hl		;99a6   ; puesto
	ld hl,(0cfa3h)		;99a9   ; mejor_crono = p2
	ld (0fc7fh),hl		;99ac   ; mejor crono
	call ficha_de_la_moto		;99af   ; la del jugador, quieta en la salida y con todas las vueltas
	ld a,000h		;99b2   ; puesto = 0
	ld (0fc7dh),a		;99b4   ; puesto
	ld a,001h		;99b7   ; modo = 1
	ld (0fc81h),a		;99b9   ; modo
	call tanda		;99bc   ; entrenamientos, carrera, practica o demostracion, segun modo, mirando y solo_ver
	ld hl,(0fc7bh)		;99bf   ; p1 = mejor_tiempo
	ld (0cfa1h),hl		;99c2   ; p1
	call v_puesto_por_tiempo		;99c5   ; p1 = el tiempo del jugador
	ld hl,(0fc77h)		;99c8   ; [tabulador] = 0
	ex de,hl			;99cb
	ld a,000h		;99cc
	ld (de),a			;99ce
	ld a,(0fc83h)		;99cf   ; p3 = motos_quedan
	ld (0cfa5h),a		;99d2   ; p3
	ld hl,(0fc85h)		;99d5   ; p_salida_x = salida_x
	ld (0cfb7h),hl		;99d8   ; p salida x
	ld hl,(0fc87h)		;99db   ; p_salida_y = salida_y
	ld (0cfb9h),hl		;99de   ; p salida y
	ld hl,00000h		;99e1   ; p_mirando = 0
	ld (0cfbbh),hl		;99e4   ; p mirando
	call v_parrilla		;99e7   ; ordena, coloca las motos y las ensena
	ld a,(0cfa1h)		;99ea   ; puesto = p1
	ld (0fc7dh),a		;99ed   ; puesto
	ld a,000h		;99f0   ; mirando = 0
	ld (0fc89h),a		;99f2   ; mirando
	ld a,(0cfa1h)		;99f5   ; si p1 <= 8...
	ld e,a			;99f8
	ld a,008h		;99f9
	cp e			;99fb
	jp c,fuera_de_la_parrilla		;99fc   ; si no, a fuera_de_la_parrilla
	jp corre_la_carrera		;99ff
fuera_de_la_parrilla:		; No se ha clasificado: o la ve, o la carrera se sortea
	ld a,(0cfa3h)		;9a02   ; si p2 = 1...
	ld e,a			;9a05
	ld a,001h		;9a06
	cp e			;9a08
	jp nz,sortea_carrera		;9a09   ; si no, a sortea_carrera
	ld a,002h		;9a0c   ; mirando = 2
	ld (0fc89h),a		;9a0e   ; mirando
	jp corre_la_carrera		;9a11
sortea_carrera:		; Hace pasar motos al azar por la meta: seis veces una de las cuatro primeras y once una de la 3 a la 6
	ld a,000h		;9a14   ; i = 0
	ld (0cfcdh),a		;9a16   ; i
	ld a,005h		;9a19   ; tope_i = 5
	ld (0d001h),a		;9a1b   ; tope i
sortea_delante:
	call v_azar		;9a1e   ; p1 = azar & 3
	ld c,003h		;9a21
	and c			;9a23
	ld (0cfa1h),a		;9a24   ; p1
	call v_cruza_meta		;9a27   ; apunta que la moto p1 ha pasado por meta y ordena la carrera
	ld hl,0cfcdh		;9a2a   ; i = i + 1
	inc (hl)			;9a2d
	ld a,(0d001h)		;9a2e   ; si tope_i < i...
	cp (hl)			;9a31
	jp nc,sortea_delante		;9a32   ; si no, a sortea_delante
	ld a,000h		;9a35   ; i = 0
	ld (0cfcdh),a		;9a37   ; i
	ld a,00ah		;9a3a   ; tope_i = 10
	ld (0d001h),a		;9a3c   ; tope i
sortea_detras:
	call v_azar		;9a3f   ; p1 = azar & 3 + 3
	ld c,003h		;9a42
	and c			;9a44
	ld c,003h		;9a45
	add a,c			;9a47
	ld (0cfa1h),a		;9a48   ; p1
	call v_cruza_meta		;9a4b   ; apunta que la moto p1 ha pasado por meta y ordena la carrera
	ld hl,0cfcdh		;9a4e   ; i = i + 1
	inc (hl)			;9a51
	ld a,(0d001h)		;9a52   ; si tope_i < i...
	cp (hl)			;9a55
	jp nc,sortea_detras		;9a56   ; si no, a sortea_detras
reparte_puntos:		; La clasificacion de la carrera y la del campeonato
	call v_resultado_carrera		;9a59   ; la clasificacion de la carrera
	ld a,(0fc79h)		;9a5c   ; circuito = circuito + 1
	ld c,001h		;9a5f
	add a,c			;9a61
	ld (0fc79h),a		;9a62   ; circuito
	ld a,(0fc83h)		;9a65   ; p3 = motos_quedan
	ld (0cfa5h),a		;9a68   ; p3
	ld a,(0fc79h)		;9a6b   ; p4 = circuito
	ld (0cfa7h),a		;9a6e   ; p4
	call v_clasificacion_mundial		;9a71   ; la del campeonato: los cuatro primeros y, si el jugador va detras, su puesto
	ld a,(0fc83h)		;9a74   ; si motos_quedan = 0...
	ld e,a			;9a77
	ld a,000h		;9a78
	cp e			;9a7a
	jp nz,L_9A81		;9a7b   ; si no, a 0x9A81
	jp arranque		;9a7e
L_9A81:
	ld a,(0fc79h)		;9a81   ; si circuito > 6...
	ld e,a			;9a84
	ld a,006h		;9a85
	cp e			;9a87
	jp nc,L_9A8E		;9a88   ; si no, a 0x9A8E
	jp arranque		;9a8b
L_9A8E:
	jp siguiente_premio		;9a8e
corre_la_carrera:
	ld a,000h		;9a91   ; modo = 0
	ld (0fc81h),a		;9a93   ; modo
	call tanda		;9a96   ; entrenamientos, carrera, practica o demostracion, segun modo, mirando y solo_ver
	ld a,0ffh		;9a99   ; p1 = 255
	ld (0cfa1h),a		;9a9b   ; p1
	call v_cruza_meta		;9a9e   ; apunta que la moto p1 ha pasado por meta y ordena la carrera
	jp reparte_puntos		;9aa1
tanda:		; Entrenamientos, carrera, practica o demostracion, segun modo, mirando y solo_ver
	ld hl,(0fc77h)		;9aa4   ; [tabulador] = mirando
	ex de,hl			;9aa7
	ld a,(0fc89h)		;9aa8   ; mirando
	ld (de),a			;9aab
	call prepara_y_corre		;9aac   ; pinta el decorado y el marcador y entra en el bucle
	call motor_parado		;9aaf
	ld a,000h		;9ab2   ; mirando = 0
	ld (0fc89h),a		;9ab4   ; mirando
	ld a,000h		;9ab7   ; solo_ver = 0
	ld (0fc8bh),a		;9ab9   ; solo ver
	ld a,000h		;9abc   ; modo = 0
	ld (0fc81h),a		;9abe   ; modo
	call v_borra_pantalla		;9ac1   ; blanco sobre negro, sin sprites y con los 768 caracteres en su sitio
	ret			;9ac4
prepara_y_corre:		; Pinta el decorado y el marcador y entra en el bucle
	call v_borra_pantalla		;9ac5   ; blanco sobre negro, sin sprites y con los 768 caracteres en su sitio
	ld a,000h		;9ac8   ; p1 = 0
	ld (0cfa1h),a		;9aca   ; p1
	call v_pinta_decorado		;9acd   ; el decorado que diga p1
	ld a,0ffh		;9ad0   ; vuelta_en_cabeza = 255
	ld (0fc8dh),a		;9ad2   ; vuelta en cabeza
	ld hl,(0fc73h)		;9ad5   ; [reloj_en_marcha] = 0
	ex de,hl			;9ad8
	ld a,000h		;9ad9
	ld (de),a			;9adb
	ld hl,00000h		;9adc   ; la_mia = 0
	ld (0fc8fh),hl		;9adf   ; la mia
	ld hl,(0fc8bh)		;9ae2   ; si solo_ver <> 0...
	ld a,h			;9ae5
	or l			;9ae6
	jp z,pinta_marcador		;9ae7   ; si no, a pinta_marcador
	ld a,001h		;9aea   ; posicion = columna 4, fila 1
	ld e,a			;9aec
	ld a,004h		;9aed
	ld d,a			;9aef
	ld (0c301h),de		;9af0   ; posicion
	call v_escribe_texto		;9af4   ; escribe "  "

; ----------------------------------------------------------------------
; DATOS texto_9af7: 2 espacios, para borrar
;   0x9af7..0x9afa  (3 bytes)
DATA_texto_9af7:
	defb 020h,020h,000h	; 9af7

; ======================================================================
; CODIGO 0x9afa..0x9b06  (12 bytes)
; ======================================================================


	ld hl,(0fc91h)		;9afa   ; p1 = tecla_abandonar
	ld (0cfa1h),hl		;9afd   ; p1
	call escribe_tecla		;9b00
	call v_escribe_texto		;9b03   ; escribe " PARA ACABAR  "

; ----------------------------------------------------------------------
; DATOS texto_9b06: Texto: PARA ACABAR
;   0x9b06..0x9b15  (15 bytes)
DATA_texto_9b06:
	defb 020h,050h,041h,052h,041h,020h,041h,043h,041h,042h,041h,052h,020h,020h,000h	; 9b06   PARA ACABAR  .

; ======================================================================
; CODIGO 0x9b15..0x9b2c  (23 bytes)
; ======================================================================


	ld hl,(0fc51h)		;9b15   ; [motos] = 255
	ex de,hl			;9b18
	ld a,0ffh		;9b19
	ld (de),a			;9b1b
	jp coloca_la_camara		;9b1c
pinta_marcador:
	ld a,006h		;9b1f   ; posicion = columna 23, fila 6
	ld e,a			;9b21
	ld a,017h		;9b22
	ld d,a			;9b24
	ld (0c301h),de		;9b25   ; posicion
	call v_escribe_texto		;9b29   ; escribe "00:00"

; ----------------------------------------------------------------------
; DATOS texto_9b2c: Texto: 00:00
;   0x9b2c..0x9b32  (6 bytes)
DATA_texto_9b2c:
	defb 030h,030h,03ah,030h,030h,000h	; 9b2c

; ======================================================================
; CODIGO 0x9b32..0x9b56  (36 bytes)
; ======================================================================


	ld hl,(0fc5dh)		;9b32   ; [reloj] = 48
	ex de,hl			;9b35
	ld a,030h		;9b36
	ld (de),a			;9b38
	inc de			;9b39   ; [reloj+1] = 48
	ld a,030h		;9b3a
	ld (de),a			;9b3c
	inc de			;9b3d   ; [reloj+1+1] = 58
	ld a,03ah		;9b3e
	ld (de),a			;9b40
	inc de			;9b41   ; [reloj+1+1+1] = 48
	ld a,030h		;9b42
	ld (de),a			;9b44
	inc de			;9b45   ; [reloj+1+1+1+1] = 48
	ld a,030h		;9b46
	ld (de),a			;9b48
	ld a,013h		;9b49   ; posicion = columna 23, fila 19
	ld e,a			;9b4b
	ld a,017h		;9b4c
	ld d,a			;9b4e
	ld (0c301h),de		;9b4f   ; posicion
	call v_escribe_texto		;9b53   ; escribe "000 kh"

; ----------------------------------------------------------------------
; DATOS texto_9b56: Texto: 000 kh
;   0x9b56..0x9b5d  (7 bytes)
DATA_texto_9b56:
	defb 030h,030h,030h,020h,06bh,068h,000h	; 9b56

; ======================================================================
; CODIGO 0x9b5d..0x9b74  (23 bytes)
; ======================================================================


	ld a,(0fc81h)		;9b5d   ; si modo = 2...
	ld e,a			;9b60
	ld a,002h		;9b61   ; 2: practicar
	cp e			;9b63
	jp nz,L_9B89		;9b64   ; si no, a 0x9B89
	ld a,001h		;9b67   ; posicion = columna 4, fila 1
	ld e,a			;9b69
	ld a,004h		;9b6a
	ld d,a			;9b6c
	ld (0c301h),de		;9b6d   ; posicion
	call v_escribe_texto		;9b71   ; escribe "    PRACTICAS    "

; ----------------------------------------------------------------------
; DATOS texto_9b74: Texto: PRACTICAS
;   0x9b74..0x9b86  (18 bytes)
DATA_texto_9b74:
	defb 020h,020h,020h,020h,050h,052h,041h,043h,054h,049h,043h,041h,053h,020h,020h,020h,020h,000h	; 9b74      PRACTICAS    .

; ======================================================================
; CODIGO 0x9b86..0x9b96  (16 bytes)
; ======================================================================


	jp coloca_la_camara		;9b86
L_9B89:
	ld a,00fh		;9b89   ; posicion = columna 23, fila 15
	ld e,a			;9b8b
	ld a,017h		;9b8c
	ld d,a			;9b8e
	ld (0c301h),de		;9b8f   ; posicion
	call v_escribe_texto		;9b93   ; escribe "POS "

; ----------------------------------------------------------------------
; DATOS texto_9b96: Texto: POS
;   0x9b96..0x9b9b  (5 bytes)
DATA_texto_9b96:
	defb 050h,04fh,053h,020h,000h	; 9b96

; ======================================================================
; CODIGO 0x9b9b..0x9bcb  (48 bytes)
; ======================================================================


	ld a,(0fc7dh)		;9b9b   ; escribe_byte(a=puesto)
	call v_escribe_byte		;9b9e
	ld a,(0fc81h)		;9ba1   ; si modo = 1...
	ld e,a			;9ba4
	ld a,001h		;9ba5   ; 1: entrenamientos
	cp e			;9ba7
	jp nz,L_9BD1		;9ba8   ; si no, a 0x9BD1
	ld a,00ah		;9bab   ; posicion = columna 23, fila 10
	ld e,a			;9bad
	ld a,017h		;9bae
	ld d,a			;9bb0
	ld (0c301h),de		;9bb1   ; posicion
	ld hl,(0fc7fh)		;9bb5   ; p1 = mejor_crono
	ld (0cfa1h),hl		;9bb8   ; p1
	call escribe_tiempo_p1		;9bbb
	ld a,00fh		;9bbe   ; posicion = columna 27, fila 15
	ld e,a			;9bc0
	ld a,01bh		;9bc1
	ld d,a			;9bc3
	ld (0c301h),de		;9bc4   ; posicion
	call v_escribe_texto		;9bc8   ; escribe "0 "

; ----------------------------------------------------------------------
; DATOS texto_9bcb: Texto: 0
;   0x9bcb..0x9bce  (3 bytes)
DATA_texto_9bcb:
	defb 030h,020h,000h	; 9bcb

; ======================================================================
; CODIGO 0x9bce..0x9bde  (16 bytes)
; ======================================================================


	jp coloca_la_camara		;9bce
L_9BD1:
	ld a,00ah		;9bd1   ; posicion = columna 23, fila 10
	ld e,a			;9bd3
	ld a,017h		;9bd4
	ld d,a			;9bd6
	ld (0c301h),de		;9bd7   ; posicion
	call v_escribe_texto		;9bdb   ; escribe "LAP "

; ----------------------------------------------------------------------
; DATOS texto_9bde: Texto: LAP
;   0x9bde..0x9be3  (5 bytes)
DATA_texto_9bde:
	defb 04ch,041h,050h,020h,000h	; 9bde

; ======================================================================
; CODIGO 0x9be3..0x9c0f  (44 bytes)
; ======================================================================


	ld a,(0fc93h)		;9be3   ; escribe_byte(a=vueltas - 1)
	ld c,001h		;9be6
	sub c			;9be8   ; vueltas - 1
	call v_escribe_byte		;9be9
	ld hl,(0fc7dh)		;9bec   ; la_mia = puesto - 1
	ld bc,00001h		;9bef
	xor a			;9bf2
	sbc hl,bc		;9bf3
	ld (0fc8fh),hl		;9bf5   ; la mia
	ld a,(0fc89h)		;9bf8   ; si mirando = 2...
	ld e,a			;9bfb
	ld a,002h		;9bfc   ; 2: ve la carrera
	cp e			;9bfe
	jp nz,coloca_la_camara		;9bff   ; si no, a coloca_la_camara
	ld a,00ah		;9c02   ; posicion = columna 27, fila 10
	ld e,a			;9c04
	ld a,01bh		;9c05
	ld d,a			;9c07
	ld (0c301h),de		;9c08   ; posicion
	call v_escribe_texto		;9c0c   ; escribe "1 "

; ----------------------------------------------------------------------
; DATOS texto_9c0f: Texto: 1
;   0x9c0f..0x9c12  (3 bytes)
DATA_texto_9c0f:
	defb 031h,020h,000h	; 9c0f

; ======================================================================
; CODIGO 0x9c12..0x9f8e  (892 bytes)
; ======================================================================


	ld hl,00000h		;9c12   ; la_mia = 0
	ld (0fc8fh),hl		;9c15   ; la mia
	ld hl,00001h		;9c18   ; puesto = 1
	ld (0fc7dh),hl		;9c1b   ; puesto
coloca_la_camara:		; Primero, la camara y el semaforo
	ld hl,00013h		;9c1e   ; mi_moto = 19 * la_mia + motos
	ld bc,(0fc8fh)		;9c21   ; la mia
	call v_multiplica		;9c25   ; 19 * la_mia
	ld bc,(0fc51h)		;9c28   ; motos
	add hl,bc			;9c2c
	ld (0fc95h),hl		;9c2d   ; mi moto
	ld hl,(0fc85h)		;9c30   ; camara_x = salida_x - 20
	ld bc,00014h		;9c33
	xor a			;9c36
	sbc hl,bc		;9c37
	ld (0fc97h),hl		;9c39   ; camara x
	ld hl,(0fc87h)		;9c3c   ; camara_y = salida_y - 76
	ld bc,0004ch		;9c3f
	xor a			;9c42
	sbc hl,bc		;9c43
	ld (0fc99h),hl		;9c45   ; camara y
	ld hl,(0fc9dh)		;9c48   ; control = controles
	ld (0fc9bh),hl		;9c4b   ; control
	ld hl,(0fc8fh)		;9c4e   ; seguida = la_mia
	ld (0fc9fh),hl		;9c51   ; seguida
	ld hl,00000h		;9c54   ; luz = 0
	ld (0fca1h),hl		;9c57   ; luz
	ld hl,00000h		;9c5a   ; suceso = 0
	ld (0fca3h),hl		;9c5d   ; suceso
	ld hl,00258h		;9c60   ; mejor_tiempo = 600
	ld (0fc7bh),hl		;9c63   ; mejor tiempo
	ld a,(0fc81h)		;9c66   ; si modo + solo_ver = 0...
	ld hl,0fc8bh		;9c69   ; solo ver
	ld c,(hl)			;9c6c
	add a,c			;9c6d   ; modo + solo_ver
	ld e,a			;9c6e
	ld a,000h		;9c6f
	cp e			;9c71
	jp nz,bucle_de_carrera		;9c72   ; si no, a bucle_de_carrera
	ld hl,00041h		;9c75   ; luz = 65
	ld (0fca1h),hl		;9c78   ; luz
	ld hl,0000ah		;9c7b   ; espera_del_suceso = 10
	ld (0fca5h),hl		;9c7e   ; espera del suceso
	ld hl,00001h		;9c81   ; p1 = 1
	ld (0cfa1h),hl		;9c84   ; p1
	call pon_suceso		;9c87   ; solo si es mas grave que el que hay
bucle_de_carrera:		; Un paso: todas las motos, la camara, la pantalla y el reloj
	ld hl,00000h		;9c8a   ; n = 0
	ld (0fca7h),hl		;9c8d   ; n
	ld hl,(0fc51h)		;9c90   ; moto = motos
	ld (0fca9h),hl		;9c93   ; moto
cada_moto:
	ld hl,(0fca9h)		;9c96   ; si [moto] <> 255...
	ld a,(hl)			;9c99
	ld e,a			;9c9a
	ld a,0ffh		;9c9b   ; 255: el final de la tabla
	cp e			;9c9d
	jp z,pinta_el_paso		;9c9e   ; si no, a pinta_el_paso
	ld a,(0fcabh)		;9ca1   ; si tecla(tecla_pausa) = 0...
	call v_tecla_pulsada		;9ca4   ; tecla(tecla_pausa)
	or a			;9ca7
	jp nz,L_9CD5		;9ca8   ; si no, a 0x9CD5
	call motor_parado		;9cab
	ld a,007h		;9cae   ; escribe_letra(a=7)
	call v_escribe_letra		;9cb0
	ld hl,(0fc73h)		;9cb3   ; p1 = [reloj_en_marcha].b
	ld l,(hl)			;9cb6
	ld h,000h		;9cb7
	ld (0cfa1h),hl		;9cb9   ; p1
	ld hl,(0fc73h)		;9cbc   ; [reloj_en_marcha] = 0
	ex de,hl			;9cbf
	ld a,000h		;9cc0
	ld (de),a			;9cc2
	ld a,000h		;9cc3   ; espera(a=0, de=reloj_en_marcha+1)
	call v_espera		;9cc5
	ld hl,(0fc73h)		;9cc8   ; [reloj_en_marcha] = p1
	ex de,hl			;9ccb
	ld a,(0cfa1h)		;9ccc   ; p1
	ld (de),a			;9ccf
	ld a,007h		;9cd0   ; escribe_letra(a=7, de=reloj_en_marcha+1)
	call v_escribe_letra		;9cd2
L_9CD5:
	ld a,(0fc91h)		;9cd5   ; si tecla(tecla_abandonar) = 0...
	call v_tecla_pulsada		;9cd8   ; tecla(tecla_abandonar)
	or a			;9cdb
	jp nz,L_9CEE		;9cdc   ; si no, a 0x9CEE
	ld hl,00004h		;9cdf   ; p1 = 4
	ld (0cfa1h),hl		;9ce2   ; p1
	ld hl,00000h		;9ce5   ; espera_del_suceso = 0
	ld (0fca5h),hl		;9ce8   ; espera del suceso
	call pon_suceso		;9ceb   ; solo si es mas grave que el que hay
L_9CEE:
	ld hl,(0fca9h)		;9cee   ; estado = [moto].b
	ld l,(hl)			;9cf1
	ld h,000h		;9cf2
	ld (0fcadh),hl		;9cf4   ; estado
	ld hl,(0fcadh)		;9cf7   ; si estado = 0...
	ex de,hl			;9cfa
	ld hl,00000h		;9cfb   ; 0: no esta
	xor a			;9cfe
	sbc hl,de		;9cff
	jp nz,L_9D07		;9d01   ; si no, a 0x9D07
	jp moto_siguiente		;9d04
L_9D07:
	ld hl,(0fcadh)		;9d07   ; si estado = 254...
	ex de,hl			;9d0a
	ld hl,000feh		;9d0b   ; 254: ha terminado
	xor a			;9d0e
	sbc hl,de		;9d0f
	jp nz,L_9D17		;9d11   ; si no, a 0x9D17
	jp moto_siguiente		;9d14
L_9D17:
	call saca_la_moto		;9d17   ; de la tabla a las variables
	ld hl,(0fcadh)		;9d1a   ; si estado > 1...
	ex de,hl			;9d1d
	ld hl,00001h		;9d1e   ; 1: corriendo
	xor a			;9d21
	sbc hl,de		;9d22
	jp nc,L_9D2D		;9d24   ; si no, a 0x9D2D
	call mueve_caida		;9d27   ; la explosion (estados 2 a 8) o la moto en el suelo (9 a 15), que luego sigue
	jp L_9D93		;9d2a
L_9D2D:
	ld a,000h		;9d2d   ; mandos = 0
	ld (0fcafh),a		;9d2f   ; mandos
	ld a,(0fc89h)		;9d32   ; si mirando + solo_ver <> 0...
	ld hl,0fc8bh		;9d35   ; solo ver
	ld c,(hl)			;9d38
	add a,c			;9d39   ; mirando + solo_ver
	ld e,a			;9d3a
	ld a,000h		;9d3b
	cp e			;9d3d
	jp z,L_9D44		;9d3e   ; si no, a 0x9D44
	jp L_9D55		;9d41
L_9D44:
	ld a,(0fca7h)		;9d44   ; si la_mia = n...
	ld e,a			;9d47
	ld a,(0fc8fh)		;9d48   ; la mia
	cp e			;9d4b
	jp nz,L_9D55		;9d4c   ; si no, a 0x9D55
	call mandos_del_jugador		;9d4f
	jp L_9D72		;9d52
L_9D55:
	ld a,(0fca1h)		;9d55   ; si luz = 65...
	ld e,a			;9d58
	ld a,041h		;9d59   ; 65: apagado (negro)
	cp e			;9d5b
	jp nz,L_9D62		;9d5c   ; si no, a 0x9D62
	jp moto_siguiente		;9d5f
L_9D62:
	ld a,(0fca1h)		;9d62   ; si luz = 70...
	ld e,a			;9d65
	ld a,046h		;9d66   ; 70: rojo
	cp e			;9d68
	jp nz,L_9D6F		;9d69   ; si no, a 0x9D6F
	jp moto_siguiente		;9d6c
L_9D6F:
	call piensa_la_otra		;9d6f   ; las otras motos siguen las direcciones escritas en el suelo; a veces, un mando de mas al azar
L_9D72:
	call pisa_el_suelo		;9d72   ; hierba, y se frena; una valla o una bala de paja, y se cae
	call mira_control_y_meta		;9d75   ; a menos de 120 pasos del control, vale
	ld a,(0fcb1h)		;9d78   ; si vuelta = 0...
	ld e,a			;9d7b
	ld a,000h		;9d7c
	cp e			;9d7e
	jp nz,L_9D85		;9d7f   ; si no, a 0x9D85
	call si_no_se_ve_acaba		;9d82   ; la moto que ha terminado desaparece al salir de la pantalla
L_9D85:
	ld a,(0fca7h)		;9d85   ; si seguida = n...
	ld e,a			;9d88
	ld a,(0fc9fh)		;9d89   ; seguida
	cp e			;9d8c
	jp nz,L_9D93		;9d8d   ; si no, a 0x9D93
	call velocimetro		;9d90   ; pasa la velocidad al ruido del motor y escribe los km/h: la mitad de las revoluciones, 220 como mucho
L_9D93:
	ld hl,(0fca9h)		;9d93   ; [moto+x].w = x
	ld bc,00001h		;9d96   ; su campo x
	add hl,bc			;9d99   ; moto+x
	ex de,hl			;9d9a
	ld hl,(0fcb3h)		;9d9b   ; x
	call v_guarda_palabra		;9d9e
	ld hl,(0fcb5h)		;9da1   ; [moto+x+2].w = y
	call v_guarda_palabra		;9da4
	ld hl,(0fcb7h)		;9da7   ; [moto+x+2+2].w = vel_x
	call v_guarda_palabra		;9daa
	ld hl,(0fcb9h)		;9dad   ; [moto+x+2+2+2].w = gas_x
	call v_guarda_palabra		;9db0
	ld hl,(0fcbbh)		;9db3   ; [moto+x+2+2+2+2].w = vel_y
	call v_guarda_palabra		;9db6
	ld hl,(0fcbdh)		;9db9   ; [moto+x+2+2+2+2+2].w = gas_y
	call v_guarda_palabra		;9dbc
	ld hl,(0fca9h)		;9dbf   ; [moto+rumbo] = rumbo
	ld bc,0000fh		;9dc2   ; su campo rumbo
	add hl,bc			;9dc5   ; moto+rumbo
	ex de,hl			;9dc6
	ld a,(0fcbfh)		;9dc7   ; rumbo
	ld (de),a			;9dca
	inc de			;9dcb   ; [moto+rumbo+1] = derrape
	ld a,(0fcc1h)		;9dcc   ; derrape
	ld (de),a			;9dcf
	inc de			;9dd0   ; [moto+rumbo+1+1] = vuelta
	ld a,(0fcb1h)		;9dd1   ; vuelta
	ld (de),a			;9dd4
moto_siguiente:
	ld hl,(0fca7h)		;9dd5   ; n = n + 1
	ld bc,00001h		;9dd8
	add hl,bc			;9ddb
	ld (0fca7h),hl		;9ddc   ; n
	ld hl,(0fca9h)		;9ddf   ; moto = moto + 19
	ld bc,00013h		;9de2
	add hl,bc			;9de5
	ld (0fca9h),hl		;9de6   ; moto
	jp cada_moto		;9de9
pinta_el_paso:
	call sigue_la_camara		;9dec
	ld hl,(0fc99h)		;9def   ; p1 = camara_y
	ld (0cfa1h),hl		;9df2   ; p1
	ld hl,(0fc97h)		;9df5   ; p2 = camara_x
	ld (0cfa3h),hl		;9df8   ; p2
	call v_compone_pista		;9dfb   ; p1 = Y y p2 = X de la esquina que se ve
	ld hl,(0fca1h)		;9dfe   ; si luz = 0...
	ex de,hl			;9e01
	ld hl,00000h		;9e02   ; 0: sin semaforo
	xor a			;9e05
	sbc hl,de		;9e06
	jp nz,L_9E0E		;9e08   ; si no, a 0x9E0E
	jp L_9E4C		;9e0b
L_9E0E:
	ld hl,(0fc85h)		;9e0e   ; si salida_x + 6 - camara_x > 80...
	ld bc,00006h		;9e11
	add hl,bc			;9e14   ; salida_x + 6
	ld bc,(0fc97h)		;9e15   ; camara x
	xor a			;9e19
	sbc hl,bc		;9e1a   ; salida_x + 6 - camara_x
	ex de,hl			;9e1c
	ld hl,00050h		;9e1d
	xor a			;9e20
	sbc hl,de		;9e21
	jp nc,L_9E2C		;9e23   ; si no, a 0x9E2C
	ld hl,00000h		;9e26   ; luz = 0
	ld (0fca1h),hl		;9e29   ; luz
L_9E2C:
	ld hl,(0fc87h)		;9e2c   ; si salida_y - 55 - camara_y > 160...
	ld bc,00037h		;9e2f
	xor a			;9e32
	sbc hl,bc		;9e33   ; salida_y - 55
	ld bc,(0fc99h)		;9e35   ; camara y
	xor a			;9e39
	sbc hl,bc		;9e3a   ; salida_y - 55 - camara_y
	ex de,hl			;9e3c
	ld hl,000a0h		;9e3d
	xor a			;9e40
	sbc hl,de		;9e41
	jp nc,L_9E4C		;9e43   ; si no, a 0x9E4C
	ld hl,00000h		;9e46   ; luz = 0
	ld (0fca1h),hl		;9e49   ; luz
L_9E4C:
	ld hl,(0fca1h)		;9e4c   ; segundos = luz
	ld (0cfc7h),hl		;9e4f   ; segundos
	call v_pinta_motos		;9e52   ; todas las motos, el sprite de color del jugador y el puente de la salida
	call v_vuelca_pista		;9e55   ; 144 x 144 puntos del bufer al VDP: 18 filas de 18 caracteres, a partir de la fila 4 y la columna 3
	ld a,(0fc91h)		;9e58   ; si tecla(tecla_abandonar) = 0...
	call v_tecla_pulsada		;9e5b   ; tecla(tecla_abandonar)
	or a			;9e5e
	jp nz,L_9E71		;9e5f   ; si no, a 0x9E71
	ld hl,00004h		;9e62   ; p1 = 4
	ld (0cfa1h),hl		;9e65   ; p1
	ld hl,00000h		;9e68   ; espera_del_suceso = 0
	ld (0fca5h),hl		;9e6b   ; espera del suceso
	call pon_suceso		;9e6e   ; solo si es mas grave que el que hay
L_9E71:
	ld a,(0fc81h)		;9e71   ; si modo > 0...
	ld e,a			;9e74
	ld a,000h		;9e75   ; 0: la carrera
	cp e			;9e77
	jp nc,L_9E90		;9e78   ; si no, a 0x9E90
espera_ocho:		; Menos en carrera, no antes de ocho interrupciones del anterior
	ld hl,0c310h		;9e7b   ; si [pasos] <= 7...
	ld a,(hl)			;9e7e
	ld e,a			;9e7f
	ld a,007h		;9e80
	cp e			;9e82
	jp c,L_9E89		;9e83   ; si no, a 0x9E89
	jp espera_ocho		;9e86
L_9E89:
	ld hl,0c310h		;9e89   ; [0xC310] = 0
	ex de,hl			;9e8c
	ld a,000h		;9e8d
	ld (de),a			;9e8f
L_9E90:
	ld hl,(0fcc3h)		;9e90   ; p1 = espera_reloj
	ld (0cfa1h),hl		;9e93   ; p1
	call v_marca_reloj		;9e96   ; suma diez al contador; cada vez que llega al tope del circuito, un segundo
	ld hl,(0cfa1h)		;9e99   ; espera_reloj = p1
	ld (0fcc3h),hl		;9e9c   ; espera reloj
	ld a,(0fca3h)		;9e9f   ; si suceso = 0...
	or a			;9ea2
	jp nz,L_9EA9		;9ea3   ; si no, a 0x9EA9
	jp bucle_de_carrera		;9ea6
L_9EA9:
	ld a,(0fca3h)		;9ea9   ; si suceso = 1...
	ld e,a			;9eac
	ld a,001h		;9ead   ; 1: esperando la salida
	cp e			;9eaf
	jp nz,L_9EB6		;9eb0   ; si no, a 0x9EB6
	jp espera_la_salida		;9eb3
L_9EB6:
	ld a,(0fca3h)		;9eb6   ; si suceso = 3...
	ld e,a			;9eb9
	ld a,003h		;9eba   ; 3: ha acabado
	cp e			;9ebc
	jp nz,L_9EC9		;9ebd   ; si no, a 0x9EC9
	ld hl,00001h		;9ec0   ; mirando = 1
	ld (0fc89h),hl		;9ec3   ; mirando
	jp acaba_la_carrera		;9ec6
L_9EC9:
	ld a,(0fca3h)		;9ec9   ; si suceso = 6...
	ld e,a			;9ecc
	ld a,006h		;9ecd   ; 6: moto rota
	cp e			;9ecf
	jp nz,L_9ED9		;9ed0   ; si no, a 0x9ED9
	call motor_parado		;9ed3
	jp L_9EE6		;9ed6
L_9ED9:
	ld a,(0fca3h)		;9ed9   ; si suceso = 4...
	ld e,a			;9edc
	ld a,004h		;9edd   ; 4: abandona
	cp e			;9edf
	jp nz,L_9EE6		;9ee0   ; si no, a 0x9EE6
	jp L_9EE6		;9ee3
L_9EE6:
	ld hl,(0fcc5h)		;9ee6   ; si cuenta <> 0...
	ex de,hl			;9ee9
	ld hl,00000h		;9eea
	xor a			;9eed
	sbc hl,de		;9eee
	jp z,L_9F02		;9ef0   ; si no, a 0x9F02
	ld hl,(0fcc5h)		;9ef3   ; cuenta = cuenta - 1
	ld bc,00001h		;9ef6
	xor a			;9ef9
	sbc hl,bc		;9efa
	ld (0fcc5h),hl		;9efc   ; cuenta
	jp bucle_de_carrera		;9eff
L_9F02:
	ld a,(0fc81h)		;9f02   ; si modo = 2...
	ld e,a			;9f05
	ld a,002h		;9f06   ; 2: practicar
	cp e			;9f08
	jp nz,L_9F0D		;9f09   ; si no, a 0x9F0D
	ret			;9f0c
L_9F0D:
	ld a,(0fc89h)		;9f0d   ; si mirando <> 0...
	ld e,a			;9f10
	ld a,000h		;9f11   ; 0: corre el jugador
	cp e			;9f13
	jp z,L_9F18		;9f14   ; si no, a 0x9F18
	ret			;9f17
L_9F18:
	ld a,(0fca3h)		;9f18   ; si suceso = 4...
	ld e,a			;9f1b
	ld a,004h		;9f1c   ; 4: abandona
	cp e			;9f1e
	jp nz,L_9F2D		;9f1f   ; si no, a 0x9F2D
	ld a,(0fc81h)		;9f22   ; si modo = 1...
	ld e,a			;9f25
	ld a,001h		;9f26   ; 1: entrenamientos
	cp e			;9f28
	jp nz,L_9F2D		;9f29   ; si no, a 0x9F2D
	ret			;9f2c
L_9F2D:
	ld a,(0fca3h)		;9f2d   ; si suceso = 6...
	ld e,a			;9f30
	ld a,006h		;9f31   ; 6: moto rota
	cp e			;9f33
	jp nz,acaba_abandonando		;9f34   ; si no, a acaba_abandonando
	call pierde_una_moto		;9f37   ; una menos, y dice cuantas quedan
acaba_abandonando:
	ld hl,000ffh		;9f3a   ; mejor_tiempo = 255
	ld (0fc7bh),hl		;9f3d   ; mejor tiempo
	ld a,(0fc81h)		;9f40   ; si modo = 1...
	ld e,a			;9f43
	ld a,001h		;9f44   ; 1: entrenamientos
	cp e			;9f46
	jp nz,L_9F4B		;9f47   ; si no, a 0x9F4B
	ret			;9f4a
L_9F4B:
	ld hl,00013h		;9f4b   ; [19 * la_mia + motos] = 0
	ld bc,(0fc8fh)		;9f4e   ; la mia
	call v_multiplica		;9f52   ; 19 * la_mia
	ld bc,(0fc51h)		;9f55   ; motos
	add hl,bc			;9f59
	ex de,hl			;9f5a
	ld a,000h		;9f5b
	ld (de),a			;9f5d
	ld hl,(0fc8fh)		;9f5e   ; p1 = la_mia
	ld (0cfa1h),hl		;9f61   ; p1
	call v_cruza_meta		;9f64   ; apunta que la moto p1 ha pasado por meta y ordena la carrera
	ret			;9f67
pierde_una_moto:		; Una menos, y dice cuantas quedan
	ld hl,(0fc83h)		;9f68   ; motos_quedan = motos_quedan - 1
	ld bc,00001h		;9f6b
	xor a			;9f6e
	sbc hl,bc		;9f6f
	ld (0fc83h),hl		;9f71   ; motos quedan
	ld hl,(0fc83h)		;9f74   ; si motos_quedan = 0...
	ex de,hl			;9f77
	ld hl,00000h		;9f78
	xor a			;9f7b
	sbc hl,de		;9f7c
	jp nz,L_9FA6		;9f7e   ; si no, a 0x9FA6
	ld a,001h		;9f81   ; posicion = columna 4, fila 1
	ld e,a			;9f83
	ld a,004h		;9f84
	ld d,a			;9f86
	ld (0c301h),de		;9f87   ; posicion
	call v_escribe_texto		;9f8b   ; escribe "    SIN MOTOS    "

; ----------------------------------------------------------------------
; DATOS texto_9f8e: Texto: SIN MOTOS
;   0x9f8e..0x9fa0  (18 bytes)
DATA_texto_9f8e:
	defb 020h,020h,020h,020h,053h,049h,04eh,020h,04dh,04fh,054h,04fh,053h,020h,020h,020h,020h,000h	; 9f8e      SIN MOTOS    .

; ======================================================================
; CODIGO 0x9fa0..0x9fc0  (32 bytes)
; ======================================================================


	ld a,000h		;9fa0   ; espera(a=0)
	call v_espera		;9fa2
	ret			;9fa5
L_9FA6:
	ld hl,(0fc83h)		;9fa6   ; si motos_quedan = 1...
	ex de,hl			;9fa9
	ld hl,00001h		;9faa
	xor a			;9fad
	sbc hl,de		;9fae
	jp nz,L_9FD8		;9fb0   ; si no, a 0x9FD8
	ld a,001h		;9fb3   ; posicion = columna 4, fila 1
	ld e,a			;9fb5
	ld a,004h		;9fb6
	ld d,a			;9fb8
	ld (0c301h),de		;9fb9   ; posicion
	call v_escribe_texto		;9fbd   ; escribe " TE QUEDA 1 MOTO "

; ----------------------------------------------------------------------
; DATOS texto_9fc0: Texto: TE QUEDA 1 MOTO
;   0x9fc0..0x9fd2  (18 bytes)
DATA_texto_9fc0:
	defb 020h,054h,045h,020h,051h,055h,045h,044h,041h,020h,031h,020h,04dh,04fh,054h,04fh,020h,000h	; 9fc0   TE QUEDA 1 MOTO .

; ======================================================================
; CODIGO 0x9fd2..0x9fe5  (19 bytes)
; ======================================================================


	ld a,000h		;9fd2   ; espera(a=0)
	call v_espera		;9fd4
	ret			;9fd7
L_9FD8:
	ld a,001h		;9fd8   ; posicion = columna 4, fila 1
	ld e,a			;9fda
	ld a,004h		;9fdb
	ld d,a			;9fdd
	ld (0c301h),de		;9fde   ; posicion
	call v_escribe_texto		;9fe2   ; escribe "TE QUEDAN "

; ----------------------------------------------------------------------
; DATOS texto_9fe5: Texto: TE QUEDAN
;   0x9fe5..0x9ff0  (11 bytes)
DATA_texto_9fe5:
	defb 054h,045h,020h,051h,055h,045h,044h,041h,04eh,020h,000h	; 9fe5  TE QUEDAN .

; ======================================================================
; CODIGO 0x9ff0..0x9ff9  (9 bytes)
; ======================================================================


	ld hl,(0fc83h)		;9ff0   ; escribe_numero(hl=motos_quedan)
	call v_escribe_numero		;9ff3
	call v_escribe_texto		;9ff6   ; escribe " MOTOS"

; ----------------------------------------------------------------------
; DATOS texto_9ff9: Texto: MOTOS
;   0x9ff9..0xa000  (7 bytes)
DATA_texto_9ff9:
	defb 020h,04dh,04fh,054h,04fh,053h,000h	; 9ff9

; ======================================================================
; CODIGO 0xa000..0xa06f  (111 bytes)
; ======================================================================


	ld a,000h		;a000   ; espera(a=0)
	call v_espera		;a002
	ret			;a005
espera_la_salida:		; Con el semaforo: moverse descalifica
	ld hl,(0fc95h)		;a006   ; p1 = [mi_moto + 9].b
	ld bc,00009h		;a009
	add hl,bc			;a00c   ; mi_moto + 9
	ld l,(hl)			;a00d
	ld h,000h		;a00e
	ld (0cfa1h),hl		;a010   ; p1
	ld hl,(0fc95h)		;a013   ; si [mi_moto + 5] + p1 <> 0...
	ld bc,00005h		;a016
	add hl,bc			;a019   ; mi_moto + 5
	ld a,(hl)			;a01a
	ld hl,0cfa1h		;a01b   ; p1
	ld c,(hl)			;a01e
	add a,c			;a01f   ; [mi_moto + 5] + p1
	ld e,a			;a020
	ld a,000h		;a021
	cp e			;a023
	jp z,L_A02A		;a024   ; si no, a 0xA02A
	call descalificado		;a027
L_A02A:
	ld hl,(0fcc5h)		;a02a   ; si cuenta = 0...
	ld a,h			;a02d
	or l			;a02e
	jp nz,L_A035		;a02f   ; si no, a 0xA035
	jp cambia_la_luz		;a032
L_A035:
	ld hl,(0fcc5h)		;a035   ; cuenta = cuenta - 1
	ld bc,00001h		;a038
	xor a			;a03b
	sbc hl,bc		;a03c
	ld (0fcc5h),hl		;a03e   ; cuenta
	jp bucle_de_carrera		;a041
cambia_la_luz:		; De apagado a rojo y a verde, y entonces la salida
	ld hl,(0fca1h)		;a044   ; si luz = 65...
	ex de,hl			;a047
	ld hl,00041h		;a048   ; 65: apagado (negro)
	xor a			;a04b
	sbc hl,de		;a04c
	jp nz,L_A060		;a04e   ; si no, a 0xA060
	ld hl,00014h		;a051   ; cuenta = 20
	ld (0fcc5h),hl		;a054   ; cuenta
	ld hl,00046h		;a057   ; luz = 70
	ld (0fca1h),hl		;a05a   ; luz
	jp bucle_de_carrera		;a05d
L_A060:
	ld hl,00043h		;a060   ; luz = 67
	ld (0fca1h),hl		;a063   ; luz
	ld hl,00000h		;a066   ; suceso = 0
	ld (0fca3h),hl		;a069   ; suceso
	jp bucle_de_carrera		;a06c

; ----------------------------------------------------------------------
; DATOS codigo_suelto_1: Trozo compilado al que no lleva ningun salto: ponia
;   la moto del jugador quieta y en el estado 1
;   0xa06f..0xa0a4  (53 bytes)
DATA_codigo_suelto_1:
	defb 02ah,095h,0fch,0ebh,03eh,001h,012h,02ah,095h,0fch,001h,005h,000h,009h,0ebh,021h	; a06f  *...>..*.......!
	defb 000h,000h,0cdh,05dh,04dh,021h,000h,000h,0cdh,05dh,04dh,021h,000h,000h,0cdh,05dh	; a07f  ...]M!...]M!...]
	defb 04dh,021h,000h,000h,0cdh,05dh,04dh,02ah,095h,0fch,001h,00dh,000h,009h,0ebh,03eh	; a08f  M!...]M*.......>
	defb 006h,012h,0c3h,08ah,09ch	; a09f

; ======================================================================
; CODIGO 0xa0a4..0xa0bb  (23 bytes)
; ======================================================================


acaba_la_carrera:
	ld a,(0fc81h)		;a0a4   ; si modo = 0...
	ld e,a			;a0a7
	ld a,000h		;a0a8   ; 0: la carrera
	cp e			;a0aa
	jp nz,L_A0CD		;a0ab   ; si no, a 0xA0CD
	ld a,001h		;a0ae   ; posicion = columna 4, fila 1
	ld e,a			;a0b0
	ld a,004h		;a0b1
	ld d,a			;a0b3
	ld (0c301h),de		;a0b4   ; posicion
	call v_escribe_texto		;a0b8   ; escribe " FIN DE CARRERA  "

; ----------------------------------------------------------------------
; DATOS texto_a0bb: Texto: FIN DE CARRERA
;   0xa0bb..0xa0cd  (18 bytes)
DATA_texto_a0bb:
	defb 020h,046h,049h,04eh,020h,044h,045h,020h,043h,041h,052h,052h,045h,052h,041h,020h,020h,000h	; a0bb   FIN DE CARRERA  .

; ======================================================================
; CODIGO 0xa0cd..0xa236  (361 bytes)
; ======================================================================


L_A0CD:
	ld hl,(0fcc5h)		;a0cd   ; si cuenta = 0...
	ld a,h			;a0d0
	or l			;a0d1
	jp nz,L_A0DE		;a0d2   ; si no, a 0xA0DE
	ld hl,00000h		;a0d5   ; mirando = 0
	ld (0fc89h),hl		;a0d8   ; mirando
	jp motor_parado		;a0db
L_A0DE:
	ld hl,(0fcc5h)		;a0de   ; cuenta = cuenta - 1
	ld bc,00001h		;a0e1
	xor a			;a0e4
	sbc hl,bc		;a0e5
	ld (0fcc5h),hl		;a0e7   ; cuenta
	jp bucle_de_carrera		;a0ea
siguiente_control:		; El control de paso que viene. Pasado el ultimo, el 0
	ld a,(0fc9bh)		;a0ed   ; control = control + 1
	ld c,001h		;a0f0
	add a,c			;a0f2
	ld (0fc9bh),a		;a0f3   ; control
	ld a,(0fc9bh)		;a0f6   ; si controles < control...
	ld e,a			;a0f9
	ld a,(0fc9dh)		;a0fa   ; controles
	cp e			;a0fd
	jp nc,L_A106		;a0fe   ; si no, a 0xA106
	ld a,000h		;a101   ; control = 0
	ld (0fc9bh),a		;a103   ; control
L_A106:
	ld hl,(0fcc9h)		;a106   ; control_x = ([controles_dir + control + control].b) * 8
	ld bc,(0fc9bh)		;a109   ; control
	add hl,bc			;a10d   ; controles_dir + control
	ld bc,(0fc9bh)		;a10e   ; control
	add hl,bc			;a112   ; controles_dir + control + control
	ld l,(hl)			;a113
	ld h,000h		;a114
	ld bc,00008h		;a116
	call v_multiplica		;a119
	ld (0fcc7h),hl		;a11c   ; control x
	ld hl,(0fcc9h)		;a11f   ; control_y = ([controles_dir + control + control + 1].b) * 16
	ld bc,(0fc9bh)		;a122   ; control
	add hl,bc			;a126   ; controles_dir + control
	ld bc,(0fc9bh)		;a127   ; control
	add hl,bc			;a12b   ; controles_dir + control + control
	ld bc,00001h		;a12c
	add hl,bc			;a12f   ; controles_dir + control + control + 1
	ld l,(hl)			;a130
	ld h,000h		;a131
	ld bc,00010h		;a133
	call v_multiplica		;a136
	ld (0fccbh),hl		;a139   ; control y
	ret			;a13c
mira_control_y_meta:		; A menos de 120 pasos del control, vale. Y si la moto esta en el recuadro de la meta, una vuelta
	ld a,(0fca7h)		;a13d   ; si la_mia = n...
	ld e,a			;a140
	ld a,(0fc8fh)		;a141   ; la mia
	cp e			;a144
	jp nz,L_A17E		;a145   ; si no, a 0xA17E
	ld a,(0fc9bh)		;a148   ; si controles <> control...
	ld e,a			;a14b
	ld a,(0fc9dh)		;a14c   ; controles
	cp e			;a14f
	jp z,L_A17E		;a150   ; si no, a 0xA17E
	ld hl,(0fcb5h)		;a153   ; si y - control_y <= 120...
	ld bc,(0fccbh)		;a156   ; control y
	xor a			;a15a
	sbc hl,bc		;a15b   ; y - control_y
	ex de,hl			;a15d
	ld hl,00078h		;a15e
	xor a			;a161
	sbc hl,de		;a162
	jp c,L_A17E		;a164   ; si no, a 0xA17E
	ld hl,(0fcb3h)		;a167   ; si x - control_x <= 120...
	ld bc,(0fcc7h)		;a16a   ; control x
	xor a			;a16e
	sbc hl,bc		;a16f   ; x - control_x
	ex de,hl			;a171
	ld hl,00078h		;a172
	xor a			;a175
	sbc hl,de		;a176
	jp c,L_A17E		;a178   ; si no, a 0xA17E
	call siguiente_control		;a17b   ; el control de paso que viene
L_A17E:
	ld hl,(0fcb5h)		;a17e   ; si meta_y >= y...
	ex de,hl			;a181
	ld hl,(0fccdh)		;a182   ; meta y
	xor a			;a185
	sbc hl,de		;a186
	jp c,fuera_de_meta		;a188   ; si no, a fuera_de_meta
	ld hl,(0fcb5h)		;a18b   ; si meta_y < y + 32...
	ld bc,00020h		;a18e
	add hl,bc			;a191   ; y + 32
	ex de,hl			;a192
	ld hl,(0fccdh)		;a193   ; meta y
	xor a			;a196
	sbc hl,de		;a197
	jp nc,fuera_de_meta		;a199   ; si no, a fuera_de_meta
	ld hl,(0fcb3h)		;a19c   ; si meta_x < x...
	ex de,hl			;a19f
	ld hl,(0fccfh)		;a1a0   ; meta x
	xor a			;a1a3
	sbc hl,de		;a1a4
	jp nc,fuera_de_meta		;a1a6   ; si no, a fuera_de_meta
	ld hl,(0fccfh)		;a1a9   ; si x < meta_x + 83...
	ld bc,00053h		;a1ac
	add hl,bc			;a1af   ; meta_x + 83
	ex de,hl			;a1b0
	ld hl,(0fcb3h)		;a1b1   ; x
	xor a			;a1b4
	sbc hl,de		;a1b5
	jp nc,fuera_de_meta		;a1b7   ; si no, a fuera_de_meta
	jp en_la_meta		;a1ba
fuera_de_meta:
	ld a,(0fcb1h)		;a1bd   ; vuelta = vuelta & 127
	ld c,07fh		;a1c0   ; 127: quita la marca de estar en la meta
	and c			;a1c2
	ld (0fcb1h),a		;a1c3   ; vuelta
	ret			;a1c6
en_la_meta:		; Solo cuenta al entrar
	ld a,(0fcb1h)		;a1c7   ; si vuelta & 128 <> 0...
	ld c,080h		;a1ca   ; 128: la marca de estar en la meta
	and c			;a1cc   ; vuelta & 128
	ld e,a			;a1cd
	ld a,000h		;a1ce
	cp e			;a1d0
	jp z,pasa_por_meta		;a1d1   ; si no, a pasa_por_meta
	ret			;a1d4
pasa_por_meta:		; La vuelta, el tiempo y el puesto. Si se ha saltado un control, descalificado
	call puesto_en_carrera		;a1d5
	ld a,(0fca7h)		;a1d8   ; si la_mia <> n...
	ld e,a			;a1db
	ld a,(0fc8fh)		;a1dc   ; la mia
	cp e			;a1df
	jp z,L_A1E6		;a1e0   ; si no, a 0xA1E6
	jp una_vuelta_menos		;a1e3
L_A1E6:
	ld a,(0fc81h)		;a1e6   ; si modo <> 2...
	ld e,a			;a1e9
	ld a,002h		;a1ea   ; 2: practicar
	cp e			;a1ec
	jp z,L_A1F3		;a1ed   ; si no, a 0xA1F3
	call siguiente_control		;a1f0   ; el control de paso que viene
L_A1F3:
	ld hl,0000ah		;a1f3   ; espera_reloj = 10
	ld (0fcc3h),hl		;a1f6   ; espera reloj
	ld a,(0fcb1h)		;a1f9   ; si vueltas = vuelta - 1...
	ld c,001h		;a1fc
	sub c			;a1fe
	ld e,a			;a1ff
	ld a,(0fc93h)		;a200   ; vueltas
	cp e			;a203
	jp nz,L_A219		;a204   ; si no, a 0xA219
	ld a,(0fcb1h)		;a207   ; vuelta = vuelta - 1
	ld c,001h		;a20a
	sub c			;a20c
	ld (0fcb1h),a		;a20d   ; vuelta
	ld hl,00000h		;a210   ; espera_reloj = 0
	ld (0fcc3h),hl		;a213   ; espera reloj
	jp reloj_a_cero		;a216
L_A219:
	ld a,(0fca3h)		;a219   ; si suceso = 0...
	or a			;a21c
	jp nz,L_A24A		;a21d   ; si no, a 0xA24A
	call cifras_a_segundos		;a220
	ld hl,(0cfc7h)		;a223   ; p1 = segundos
	ld (0cfa1h),hl		;a226   ; p1
	ld a,001h		;a229   ; posicion = columna 4, fila 1
	ld e,a			;a22b
	ld a,004h		;a22c
	ld d,a			;a22e
	ld (0c301h),de		;a22f   ; posicion
	call v_escribe_texto		;a233   ; escribe "  TIEMPO  "

; ----------------------------------------------------------------------
; DATOS texto_a236: Texto: TIEMPO
;   0xa236..0xa241  (11 bytes)
DATA_texto_a236:
	defb 020h,020h,054h,049h,045h,04dh,050h,04fh,020h,020h,000h	; a236    TIEMPO  .

; ======================================================================
; CODIGO 0xa241..0xa247  (6 bytes)
; ======================================================================


	call escribe_tiempo_p1		;a241
	call v_escribe_texto		;a244   ; escribe "  "

; ----------------------------------------------------------------------
; DATOS texto_a247: 2 espacios, para borrar
;   0xa247..0xa24a  (3 bytes)
DATA_texto_a247:
	defb 020h,020h,000h	; a247

; ======================================================================
; CODIGO 0xa24a..0xa2a8  (94 bytes)
; ======================================================================


L_A24A:
	ld a,(0fc81h)		;a24a   ; si modo = 2...
	ld e,a			;a24d
	ld a,002h		;a24e   ; 2: practicar
	cp e			;a250
	jp nz,L_A257		;a251   ; si no, a 0xA257
	jp apunta_mejor_vuelta		;a254
L_A257:
	ld a,(0fc9bh)		;a257   ; si control <> 0...
	or a			;a25a
	jp z,L_A261		;a25b   ; si no, a 0xA261
	jp descalificado		;a25e
L_A261:
	ld a,(0fc81h)		;a261   ; si modo = 1...
	ld e,a			;a264
	ld a,001h		;a265   ; 1: entrenamientos
	cp e			;a267
	jp nz,L_A26E		;a268   ; si no, a 0xA26E
	jp apunta_mejor_vuelta		;a26b
L_A26E:
	call escribe_puesto		;a26e
una_vuelta_menos:
	ld a,(0fcb1h)		;a271   ; vuelta = vuelta - 1
	ld c,001h		;a274
	sub c			;a276
	ld (0fcb1h),a		;a277   ; vuelta
	ld a,(0fcb1h)		;a27a   ; si vuelta = 0...
	ld e,a			;a27d
	ld a,000h		;a27e
	cp e			;a280
	jp nz,L_A28A		;a281   ; si no, a 0xA28A
	call ha_acabado		;a284
	jp marca_que_esta_en_meta		;a287
L_A28A:
	ld a,(0fc8dh)		;a28a   ; si vuelta < vuelta_en_cabeza...
	ld e,a			;a28d
	ld a,(0fcb1h)		;a28e   ; vuelta
	cp e			;a291
	jp nc,L_A2B6		;a292   ; si no, a 0xA2B6
	ld a,(0fcb1h)		;a295   ; vuelta_en_cabeza = vuelta
	ld (0fc8dh),a		;a298   ; vuelta en cabeza
	ld a,00ah		;a29b   ; posicion = columna 23, fila 10
	ld e,a			;a29d
	ld a,017h		;a29e
	ld d,a			;a2a0
	ld (0c301h),de		;a2a1   ; posicion
	call v_escribe_texto		;a2a5   ; escribe "Lap "

; ----------------------------------------------------------------------
; DATOS texto_a2a8: Texto: Lap
;   0xa2a8..0xa2ad  (5 bytes)
DATA_texto_a2a8:
	defb 04ch,061h,070h,020h,000h	; a2a8

; ======================================================================
; CODIGO 0xa2ad..0xa2fe  (81 bytes)
; ======================================================================


	ld a,(0fc8dh)		;a2ad   ; escribe_byte(a=vuelta_en_cabeza - 1)
	ld c,001h		;a2b0
	sub c			;a2b2   ; vuelta_en_cabeza - 1
	call v_escribe_byte		;a2b3
L_A2B6:
	ld a,(0fca7h)		;a2b6   ; si la_mia <> n...
	ld e,a			;a2b9
	ld a,(0fc8fh)		;a2ba   ; la mia
	cp e			;a2bd
	jp z,apunta_mejor_vuelta		;a2be   ; si no, a apunta_mejor_vuelta
	jp marca_que_esta_en_meta		;a2c1
apunta_mejor_vuelta:
	call cifras_a_segundos		;a2c4
	ld hl,(0fc7bh)		;a2c7   ; si segundos < mejor_tiempo...
	ex de,hl			;a2ca
	ld hl,(0cfc7h)		;a2cb   ; segundos
	xor a			;a2ce
	sbc hl,de		;a2cf
	jp nc,L_A2DA		;a2d1   ; si no, a 0xA2DA
	ld hl,(0cfc7h)		;a2d4   ; mejor_tiempo = segundos
	ld (0fc7bh),hl		;a2d7   ; mejor tiempo
L_A2DA:
	ld hl,(0fc81h)		;a2da   ; si modo = 0...
	ex de,hl			;a2dd
	ld hl,00000h		;a2de   ; 0: la carrera
	xor a			;a2e1
	sbc hl,de		;a2e2
	jp nz,L_A313		;a2e4   ; si no, a 0xA313
	ld a,(0fc8dh)		;a2e7   ; si vuelta_en_cabeza = 1...
	ld e,a			;a2ea
	ld a,001h		;a2eb
	cp e			;a2ed
	jp nz,L_A313		;a2ee   ; si no, a 0xA313
	ld a,001h		;a2f1   ; posicion = columna 4, fila 1
	ld e,a			;a2f3
	ld a,004h		;a2f4
	ld d,a			;a2f6
	ld (0c301h),de		;a2f7   ; posicion
	call v_escribe_texto		;a2fb   ; escribe "  ULTIMA VUELTA  "

; ----------------------------------------------------------------------
; DATOS texto_a2fe: Texto: ULTIMA VUELTA
;   0xa2fe..0xa310  (18 bytes)
DATA_texto_a2fe:
	defb 020h,020h,055h,04ch,054h,049h,04dh,041h,020h,056h,055h,045h,04ch,054h,041h,020h,020h,000h	; a2fe    ULTIMA VUELTA  .

; ======================================================================
; CODIGO 0xa310..0xa34f  (63 bytes)
; ======================================================================


	jp reloj_a_cero		;a310
L_A313:
	ld a,(0fc81h)		;a313   ; si modo <> 1...
	ld e,a			;a316
	ld a,001h		;a317   ; 1: entrenamientos
	cp e			;a319
	jp z,L_A320		;a31a   ; si no, a 0xA320
	jp reloj_a_cero		;a31d
L_A320:
	ld hl,(0fc7bh)		;a320   ; p1 = mejor_tiempo
	ld (0cfa1h),hl		;a323   ; p1
	call v_puesto_por_tiempo		;a326   ; p1 = el tiempo del jugador
	ld hl,(0cfa1h)		;a329   ; si p1 > 8...
	ex de,hl			;a32c
	ld hl,00008h		;a32d
	xor a			;a330
	sbc hl,de		;a331
	jp nc,L_A33C		;a333   ; si no, a 0xA33C
	ld hl,00000h		;a336   ; p1 = 0
	ld (0cfa1h),hl		;a339   ; p1
L_A33C:
	ld hl,(0cfa1h)		;a33c   ; puesto = p1
	ld (0fc7dh),hl		;a33f   ; puesto
	ld a,00fh		;a342   ; posicion = columna 23, fila 15
	ld e,a			;a344
	ld a,017h		;a345
	ld d,a			;a347
	ld (0c301h),de		;a348   ; posicion
	call v_escribe_texto		;a34c   ; escribe "POS "

; ----------------------------------------------------------------------
; DATOS texto_a34f: Texto: POS
;   0xa34f..0xa354  (5 bytes)
DATA_texto_a34f:
	defb 050h,04fh,053h,020h,000h	; a34f

; ======================================================================
; CODIGO 0xa354..0xa3de  (138 bytes)
; ======================================================================


	ld hl,(0fc7dh)		;a354   ; escribe_numero(hl=puesto)
	call v_escribe_numero		;a357
	ld a,(0fc7dh)		;a35a   ; si puesto = 1...
	ld e,a			;a35d
	ld a,001h		;a35e
	cp e			;a360
	jp nz,reloj_a_cero		;a361   ; si no, a reloj_a_cero
	ld hl,00003h		;a364   ; p1 = 3
	ld (0cfa1h),hl		;a367   ; p1
	ld hl,00014h		;a36a   ; espera_del_suceso = 20
	ld (0fca5h),hl		;a36d   ; espera del suceso
	call pon_suceso		;a370   ; solo si es mas grave que el que hay
reloj_a_cero:
	ld hl,(0fc5dh)		;a373   ; [reloj] = 48
	ex de,hl			;a376
	ld a,030h		;a377
	ld (de),a			;a379
	inc de			;a37a   ; [reloj+1] = 48
	ld a,030h		;a37b
	ld (de),a			;a37d
	inc de			;a37e   ; [reloj+1+1] = 58
	ld a,03ah		;a37f
	ld (de),a			;a381
	inc de			;a382   ; [reloj+1+1+1] = 48
	ld a,030h		;a383
	ld (de),a			;a385
	inc de			;a386   ; [reloj+1+1+1+1] = 48
	ld a,030h		;a387
	ld (de),a			;a389
	ld a,(0fca3h)		;a38a   ; si suceso = 0...
	ld e,a			;a38d
	ld a,000h		;a38e   ; 0: todo normal
	cp e			;a390
	jp nz,marca_que_esta_en_meta		;a391   ; si no, a marca_que_esta_en_meta
	ld hl,(0fc73h)		;a394   ; [reloj_en_marcha] = 1
	ex de,hl			;a397
	ld a,001h		;a398
	ld (de),a			;a39a
marca_que_esta_en_meta:
	ld a,(0fcb1h)		;a39b   ; vuelta = vuelta ^ 128
	ld c,080h		;a39e
	xor c			;a3a0
	ld (0fcb1h),a		;a3a1   ; vuelta
	ret			;a3a4
puesto_en_carrera:
	ld hl,(0fca7h)		;a3a5   ; p1 = n
	ld (0cfa1h),hl		;a3a8   ; p1
	ld hl,(0fc89h)		;a3ab   ; p2 = mirando
	ld (0cfa3h),hl		;a3ae   ; p2
	call v_cruza_meta		;a3b1   ; apunta que la moto p1 ha pasado por meta y ordena la carrera
	ld hl,(0cfa1h)		;a3b4   ; puesto = p1
	ld (0fc7dh),hl		;a3b7   ; puesto
	ld a,(0fc81h)		;a3ba   ; si modo <> 0...
	or a			;a3bd
	jp z,L_A3C2		;a3be   ; si no, a 0xA3C2
	ret			;a3c1
L_A3C2:
	ld a,(0fc7dh)		;a3c2   ; si puesto = 255...
	ld e,a			;a3c5
	ld a,0ffh		;a3c6
	cp e			;a3c8
	jp nz,escribe_puesto		;a3c9   ; si no, a escribe_puesto
	ld a,000h		;a3cc   ; puesto = 0
	ld (0fc7dh),a		;a3ce   ; puesto
escribe_puesto:
	ld a,00fh		;a3d1   ; posicion = columna 23, fila 15
	ld e,a			;a3d3
	ld a,017h		;a3d4
	ld d,a			;a3d6
	ld (0c301h),de		;a3d7   ; posicion
	call v_escribe_texto		;a3db   ; escribe "POS "

; ----------------------------------------------------------------------
; DATOS texto_a3de: Texto: POS
;   0xa3de..0xa3e3  (5 bytes)
DATA_texto_a3de:
	defb 050h,04fh,053h,020h,000h	; a3de

; ======================================================================
; CODIGO 0xa3e3..0xa3ec  (9 bytes)
; ======================================================================


	ld hl,(0fc7dh)		;a3e3   ; escribe_numero(hl=puesto)
	call v_escribe_numero		;a3e6
	call v_escribe_texto		;a3e9   ; escribe " "

; ----------------------------------------------------------------------
; DATOS texto_a3ec: 1 espacios, para borrar
;   0xa3ec..0xa3ee  (2 bytes)
DATA_texto_a3ec:
	defb 020h,000h	; a3ec

; ======================================================================
; CODIGO 0xa3ee..0xa3fc  (14 bytes)
; ======================================================================


	ret			;a3ee
descalificado:
	ld a,001h		;a3ef   ; posicion = columna 4, fila 1
	ld e,a			;a3f1
	ld a,004h		;a3f2
	ld d,a			;a3f4
	ld (0c301h),de		;a3f5   ; posicion
	call v_escribe_texto		;a3f9   ; escribe "  DESCALIFICADO  "

; ----------------------------------------------------------------------
; DATOS texto_a3fc: Texto: DESCALIFICADO
;   0xa3fc..0xa40e  (18 bytes)
DATA_texto_a3fc:
	defb 020h,020h,044h,045h,053h,043h,041h,04ch,049h,046h,049h,043h,041h,044h,04fh,020h,020h,000h	; a3fc    DESCALIFICADO  .

; ======================================================================
; CODIGO 0xa40e..0xa623  (533 bytes)
; ======================================================================


	ld hl,00005h		;a40e   ; p1 = 5
	ld (0cfa1h),hl		;a411   ; p1
	ld hl,0001eh		;a414   ; espera_del_suceso = 30
	ld (0fca5h),hl		;a417   ; espera del suceso
	jp pon_suceso		;a41a
ha_acabado:
	ld a,(0fca7h)		;a41d   ; si la_mia = n...
	ld e,a			;a420
	ld a,(0fc8fh)		;a421   ; la mia
	cp e			;a424
	jp nz,si_no_se_ve_acaba		;a425   ; si no, a si_no_se_ve_acaba
	call borra_mensaje		;a428
	ld hl,00003h		;a42b   ; p1 = 3
	ld (0cfa1h),hl		;a42e   ; p1
	ld hl,00014h		;a431   ; espera_del_suceso = 20
	ld (0fca5h),hl		;a434   ; espera del suceso
	call pon_suceso		;a437   ; solo si es mas grave que el que hay
si_no_se_ve_acaba:		; La moto que ha terminado desaparece al salir de la pantalla
	ld hl,(0fcb3h)		;a43a   ; si x + 8 - camara_x > 80...
	ld bc,00008h		;a43d
	add hl,bc			;a440   ; x + 8
	ld bc,(0fc97h)		;a441   ; camara x
	xor a			;a445
	sbc hl,bc		;a446   ; x + 8 - camara_x
	ex de,hl			;a448
	ld hl,00050h		;a449
	xor a			;a44c
	sbc hl,de		;a44d
	jp nc,L_A455		;a44f   ; si no, a 0xA455
	jp L_A46E		;a452
L_A455:
	ld hl,(0fcb5h)		;a455   ; si y + 16 - camara_y <= 160...
	ld bc,00010h		;a458
	add hl,bc			;a45b   ; y + 16
	ld bc,(0fc99h)		;a45c   ; camara y
	xor a			;a460
	sbc hl,bc		;a461   ; y + 16 - camara_y
	ex de,hl			;a463
	ld hl,000a0h		;a464
	xor a			;a467
	sbc hl,de		;a468
	jp c,L_A46E		;a46a   ; si no, a 0xA46E
	ret			;a46d
L_A46E:
	ld hl,(0fca9h)		;a46e   ; [moto] = 254
	ex de,hl			;a471
	ld a,0feh		;a472   ; 254: ha terminado
	ld (de),a			;a474
	ret			;a475
sigue_la_camara:
	ld a,(0fca3h)		;a476   ; si suceso = 3...
	ld e,a			;a479
	ld a,003h		;a47a   ; 3: ha acabado
	cp e			;a47c
	jp nz,L_A481		;a47d   ; si no, a 0xA481
	ret			;a480
L_A481:
	ld a,(0fca3h)		;a481   ; si suceso = 1...
	ld e,a			;a484
	ld a,001h		;a485   ; 1: esperando la salida
	cp e			;a487
	jp nz,L_A48C		;a488   ; si no, a 0xA48C
	ret			;a48b
L_A48C:
	ld hl,(0fc9fh)		;a48c   ; p1 = seguida
	ld (0cfa1h),hl		;a48f   ; p1
	ld hl,(0fc97h)		;a492   ; p2 = camara_x
	ld (0cfa3h),hl		;a495   ; p2
	ld hl,(0fc99h)		;a498   ; p3 = camara_y
	ld (0cfa5h),hl		;a49b   ; p3
	ld hl,(0fca1h)		;a49e   ; p4 = luz
	ld (0cfa7h),hl		;a4a1   ; p4
	ld hl,(0fc8bh)		;a4a4   ; p5 = solo_ver
	ld (0cfa9h),hl		;a4a7   ; p5
	ld a,00ah		;a4aa   ; si tecla(10) = 0...
	call v_tecla_pulsada		;a4ac   ; tecla(10)
	or a			;a4af
	jp nz,L_A4B8		;a4b0   ; si no, a 0xA4B8
	ld a,000h		;a4b3   ; espera(a=0)
	call v_espera		;a4b5
L_A4B8:
	call v_mueve_camara		;a4b8   ; con p5, la mueven las teclas (ver el circuito)
	ld hl,(0cfa3h)		;a4bb   ; camara_x = p2
	ld (0fc97h),hl		;a4be   ; camara x
	ld hl,(0cfa5h)		;a4c1   ; camara_y = p3
	ld (0fc99h),hl		;a4c4   ; camara y
	ret			;a4c7
saca_la_moto:		; De la tabla a las variables
	ld hl,(0fca9h)		;a4c8   ; rumbo = [moto+rumbo].b
	ld bc,0000fh		;a4cb   ; su campo rumbo
	add hl,bc			;a4ce   ; moto+rumbo
	ld l,(hl)			;a4cf
	ld h,000h		;a4d0
	ld (0fcbfh),hl		;a4d2   ; rumbo
	ld hl,(0fca9h)		;a4d5   ; vuelta = [moto+vuelta].b
	ld bc,00011h		;a4d8   ; su campo vuelta
	add hl,bc			;a4db   ; moto+vuelta
	ld l,(hl)			;a4dc
	ld h,000h		;a4dd
	ld (0fcb1h),hl		;a4df   ; vuelta
	call saca_x_y		;a4e2
	ld hl,(0fca9h)		;a4e5   ; gas_x = [moto+gas_x]
	ld bc,00007h		;a4e8   ; su campo gas_x
	add hl,bc			;a4eb   ; moto+gas_x
	ld a,(hl)			;a4ec
	inc hl			;a4ed
	ld h,(hl)			;a4ee
	ld l,a			;a4ef
	ld (0fcb9h),hl		;a4f0   ; gas x
	ld hl,(0fca9h)		;a4f3   ; gas_y = [moto+gas_y]
	ld bc,0000bh		;a4f6   ; su campo gas_y
	add hl,bc			;a4f9   ; moto+gas_y
	ld a,(hl)			;a4fa
	inc hl			;a4fb
	ld h,(hl)			;a4fc
	ld l,a			;a4fd
	ld (0fcbdh),hl		;a4fe   ; gas y
	ld hl,(0fca9h)		;a501   ; vel_x = [moto+vel_x]
	ld bc,00005h		;a504   ; su campo vel_x
	add hl,bc			;a507   ; moto+vel_x
	ld a,(hl)			;a508
	inc hl			;a509
	ld h,(hl)			;a50a
	ld l,a			;a50b
	ld (0fcb7h),hl		;a50c   ; vel x
	ld hl,(0fca9h)		;a50f   ; vel_y = [moto+vel_y]
	ld bc,00009h		;a512   ; su campo vel_y
	add hl,bc			;a515   ; moto+vel_y
	ld a,(hl)			;a516
	inc hl			;a517
	ld h,(hl)			;a518
	ld l,a			;a519
	ld (0fcbbh),hl		;a51a   ; vel y
	ld hl,(0fca9h)		;a51d   ; derrape = [moto+derrape].b
	ld bc,00010h		;a520   ; su campo derrape
	add hl,bc			;a523   ; moto+derrape
	ld l,(hl)			;a524
	ld h,000h		;a525
	ld (0fcc1h),hl		;a527   ; derrape
	ret			;a52a
saca_x_y:
	ld hl,(0fca9h)		;a52b   ; x = [moto+x]
	ld bc,00001h		;a52e   ; su campo x
	add hl,bc			;a531   ; moto+x
	ld a,(hl)			;a532
	inc hl			;a533
	ld h,(hl)			;a534
	ld l,a			;a535
	ld (0fcb3h),hl		;a536   ; x
	ld hl,(0fca9h)		;a539   ; y = [moto+y]
	ld bc,00003h		;a53c   ; su campo y
	add hl,bc			;a53f   ; moto+y
	ld a,(hl)			;a540
	inc hl			;a541
	ld h,(hl)			;a542
	ld l,a			;a543
	ld (0fcb5h),hl		;a544   ; y
	ret			;a547
mandos_del_jugador:
	ld a,(0fcd3h)		;a548   ; pulsa_arriba = (tecla(tecla_arriba) ^ 255) & 8
	call v_tecla_pulsada		;a54b   ; tecla(tecla_arriba)
	ld c,0ffh		;a54e
	xor c			;a550   ; tecla(tecla_arriba) ^ 255
	ld c,008h		;a551
	and c			;a553
	ld (0fcd1h),a		;a554   ; pulsa arriba
	ld a,(0fcd7h)		;a557   ; pulsa_abajo = (tecla(tecla_abajo) ^ 255) & 4
	call v_tecla_pulsada		;a55a   ; tecla(tecla_abajo)
	ld c,0ffh		;a55d
	xor c			;a55f   ; tecla(tecla_abajo) ^ 255
	ld c,004h		;a560
	and c			;a562
	ld (0fcd5h),a		;a563   ; pulsa abajo
	ld a,(0fcdbh)		;a566   ; pulsa_izquierda = (tecla(tecla_izquierda) ^ 255) & 2
	call v_tecla_pulsada		;a569   ; tecla(tecla_izquierda)
	ld c,0ffh		;a56c
	xor c			;a56e   ; tecla(tecla_izquierda) ^ 255
	ld c,002h		;a56f
	and c			;a571
	ld (0fcd9h),a		;a572   ; pulsa izquierda
	ld a,(0fcdfh)		;a575   ; pulsa_derecha = (tecla(tecla_derecha) ^ 255) & 1
	call v_tecla_pulsada		;a578   ; tecla(tecla_derecha)
	ld c,0ffh		;a57b
	xor c			;a57d   ; tecla(tecla_derecha) ^ 255
	ld c,001h		;a57e
	and c			;a580
	ld (0fcddh),a		;a581   ; pulsa derecha
	ld a,(0fce3h)		;a584   ; pulsa_freno = (tecla(tecla_freno) ^ 255) & 16
	call v_tecla_pulsada		;a587   ; tecla(tecla_freno)
	ld c,0ffh		;a58a
	xor c			;a58c   ; tecla(tecla_freno) ^ 255
	ld c,010h		;a58d
	and c			;a58f
	ld (0fce1h),a		;a590   ; pulsa freno
	ld a,(0fcd1h)		;a593   ; mandos = pulsa_arriba | pulsa_abajo | pulsa_derecha | pulsa_izquierda | pulsa_freno
	ld hl,0fcd5h		;a596   ; pulsa abajo
	ld c,(hl)			;a599
	or c			;a59a   ; pulsa_arriba | pulsa_abajo
	ld hl,0fcddh		;a59b   ; pulsa derecha
	ld c,(hl)			;a59e
	or c			;a59f   ; pulsa_arriba | pulsa_abajo | pulsa_derecha
	ld hl,0fcd9h		;a5a0   ; pulsa izquierda
	ld c,(hl)			;a5a3
	or c			;a5a4   ; pulsa_arriba | pulsa_abajo | pulsa_derecha | pulsa_izquierda
	ld hl,0fce1h		;a5a5   ; pulsa freno
	ld c,(hl)			;a5a8
	or c			;a5a9
	ld (0fcafh),a		;a5aa   ; mandos
	jp mueve_la_moto		;a5ad
velocimetro:		; Pasa la velocidad al ruido del motor y escribe los km/h: la mitad de las revoluciones, 220 como mucho
	ld hl,(0fc8bh)		;a5b0   ; si solo_ver <> 0...
	ld a,h			;a5b3
	or l			;a5b4
	jp z,L_A5B9		;a5b5   ; si no, a 0xA5B9
	ret			;a5b8
L_A5B9:
	ld hl,(0fcb3h)		;a5b9   ; mira_x = x
	ld (0cfcfh),hl		;a5bc   ; mira x
	ld hl,(0fcb5h)		;a5bf   ; mira_y = y
	ld (0cfd1h),hl		;a5c2   ; mira y
	call mira_suelo		;a5c5   ; de la ficha que hay en mira_x, mira_y
	ld hl,(0fc65h)		;a5c8   ; [motor + 2].w = suelo
	ld bc,00002h		;a5cb
	add hl,bc			;a5ce   ; motor + 2
	ex de,hl			;a5cf
	ld hl,(0cfbfh)		;a5d0   ; suelo
	call v_guarda_palabra		;a5d3
	ld hl,(0fce5h)		;a5d6   ; [motor + 2+2].w = modulo_x
	call v_guarda_palabra		;a5d9
	ld hl,(0fce7h)		;a5dc   ; [motor + 2+2+2].w = modulo_y
	call v_guarda_palabra		;a5df
	ld hl,(0fc65h)		;a5e2   ; km_h = ([motor + 10]) / 2
	ld bc,0000ah		;a5e5
	add hl,bc			;a5e8   ; motor + 10
	ld a,(hl)			;a5e9
	inc hl			;a5ea
	ld h,(hl)			;a5eb
	ld l,a			;a5ec
	ld bc,00002h		;a5ed
	call v_divide		;a5f0
	ld (0fce9h),hl		;a5f3   ; km h
	ld hl,(0fce9h)		;a5f6   ; si km_h > 220...
	ex de,hl			;a5f9
	ld hl,000dch		;a5fa
	xor a			;a5fd
	sbc hl,de		;a5fe
	jp nc,L_A609		;a600   ; si no, a 0xA609
	ld hl,000dch		;a603   ; km_h = 220
	ld (0fce9h),hl		;a606   ; km h
L_A609:
	ld hl,(0fc53h)		;a609   ; [modo_cifras] = 1
	ex de,hl			;a60c
	ld a,001h		;a60d
	ld (de),a			;a60f
	ld a,013h		;a610   ; posicion = columna 23, fila 19
	ld e,a			;a612
	ld a,017h		;a613
	ld d,a			;a615
	ld (0c301h),de		;a616   ; posicion
	ld a,(0fce9h)		;a61a   ; escribe_byte(a=km_h)
	call v_escribe_byte		;a61d
	call v_escribe_texto		;a620   ; escribe " KH"

; ----------------------------------------------------------------------
; DATOS texto_a623: Texto: KH
;   0xa623..0xa627  (4 bytes)
DATA_texto_a623:
	defb 020h,04bh,048h,000h	; a623

; ======================================================================
; CODIGO 0xa627..0xb06a  (2627 bytes)
; ======================================================================


	ld hl,(0fc53h)		;a627   ; [modo_cifras] = 0
	ex de,hl			;a62a
	ld a,000h		;a62b
	ld (de),a			;a62d
	ret			;a62e
motor_parado:
	ld hl,(0fc65h)		;a62f   ; [motor + 4].w = 0
	ld bc,00004h		;a632
	add hl,bc			;a635   ; motor + 4
	ex de,hl			;a636
	ld hl,00000h		;a637
	call v_guarda_palabra		;a63a
	ld hl,00000h		;a63d   ; [motor + 4+2].w = 0
	call v_guarda_palabra		;a640
	ret			;a643
motor_de_la_moto:		; Los mandos empujan, el roce frena. El tope del jugador es 2.000; el de las demas baja 100 por moto y sube 500 en carrera
	ld a,008h		;a644   ; reparto_gas = 8 + n
	ld hl,0fca7h		;a646   ; n
	ld c,(hl)			;a649
	add a,c			;a64a
	ld (0fcebh),a		;a64b   ; reparto gas
	ld a,(0fc89h)		;a64e   ; reparto_derrape = (mirando + 1) * n + 2
	ld c,001h		;a651
	add a,c			;a653   ; mirando + 1
	ld hl,0fca7h		;a654   ; n
	ld c,(hl)			;a657
	call v_multiplica_8		;a658   ; (mirando + 1) * n
	ld c,002h		;a65b
	add a,c			;a65d
	ld (0fcedh),a		;a65e   ; reparto derrape
	ld hl,(0fca7h)		;a661   ; tope = (n & 15) * 100
	ld bc,0000fh		;a664
	ld a,b			;a667
	and h			;a668
	ld h,a			;a669
	ld a,c			;a66a
	and l			;a66b   ; n & 15
	ld l,a			;a66c
	ld bc,00064h		;a66d
	call v_multiplica		;a670
	ld (0fcefh),hl		;a673   ; tope
	ld hl,0073ah		;a676   ; tope = 1850 - tope
	ld bc,(0fcefh)		;a679   ; tope
	xor a			;a67d
	sbc hl,bc		;a67e
	ld (0fcefh),hl		;a680   ; tope
	ld a,(0fca7h)		;a683   ; si la_mia = n...
	ld e,a			;a686
	ld a,(0fc8fh)		;a687   ; la mia
	cp e			;a68a
	jp nz,L_A6AE		;a68b   ; si no, a 0xA6AE
	ld hl,007d0h		;a68e   ; tope = 2000
	ld (0fcefh),hl		;a691   ; tope
	ld hl,00008h		;a694   ; reparto_gas = 8
	ld (0fcebh),hl		;a697   ; reparto gas
	ld hl,00004h		;a69a   ; reparto_derrape = 4
	ld (0fcedh),hl		;a69d   ; reparto derrape
	ld hl,(0fc89h)		;a6a0   ; si mirando = 0...
	ld a,h			;a6a3
	or l			;a6a4
	jp nz,L_A6AE		;a6a5   ; si no, a 0xA6AE
	ld hl,0000ah		;a6a8   ; reparto_gas = 10
	ld (0fcebh),hl		;a6ab   ; reparto gas
L_A6AE:
	ld a,(0fc89h)		;a6ae   ; si mirando = 0...
	or a			;a6b1
	jp nz,L_A6DB		;a6b2   ; si no, a 0xA6DB
	ld a,(0fca7h)		;a6b5   ; si la_mia <> n...
	ld e,a			;a6b8
	ld a,(0fc8fh)		;a6b9   ; la mia
	cp e			;a6bc
	jp z,L_A6DB		;a6bd   ; si no, a 0xA6DB
	ld hl,(0fcefh)		;a6c0   ; tope = tope + 500
	ld bc,001f4h		;a6c3
	add hl,bc			;a6c6
	ld (0fcefh),hl		;a6c7   ; tope
	ld a,(0fc8fh)		;a6ca   ; si la_mia <> 0...
	or a			;a6cd
	jp z,L_A6DB		;a6ce   ; si no, a 0xA6DB
	ld hl,(0fcefh)		;a6d1   ; tope = tope + 100
	ld bc,00064h		;a6d4
	add hl,bc			;a6d7
	ld (0fcefh),hl		;a6d8   ; tope
L_A6DB:
	call gas_sin_signo		;a6db
	ld hl,(0fcf1h)		;a6de   ; si empuje_x <= 255...
	ex de,hl			;a6e1
	ld hl,000ffh		;a6e2
	xor a			;a6e5
	sbc hl,de		;a6e6
	jp c,L_A6F1		;a6e8   ; si no, a 0xA6F1
	ld hl,00000h		;a6eb   ; gas_x = 0
	ld (0fcb9h),hl		;a6ee   ; gas x
L_A6F1:
	ld hl,(0fcf3h)		;a6f1   ; si empuje_y <= 255...
	ex de,hl			;a6f4
	ld hl,000ffh		;a6f5
	xor a			;a6f8
	sbc hl,de		;a6f9
	jp c,L_A704		;a6fb   ; si no, a 0xA704
	ld hl,00000h		;a6fe   ; gas_y = 0
	ld (0fcbdh),hl		;a701   ; gas y
L_A704:
	ld a,(0fcafh)		;a704   ; si mandos & 15 = 0...
	ld c,00fh		;a707   ; 15: las cuatro direcciones
	and c			;a709   ; mandos & 15
	or a			;a70a
	jp nz,gas_por_ejes		;a70b   ; si no, a gas_por_ejes
	call roza_x		;a70e
	call roza_y		;a711
	jp embrague		;a714
gas_por_ejes:		; Primero arriba y abajo
	ld hl,00000h		;a717   ; roce_x = 0
	ld (0fcf5h),hl		;a71a   ; roce x
	ld hl,00000h		;a71d   ; roce_y = 0
	ld (0fcf7h),hl		;a720   ; roce y
	ld a,(0fcafh)		;a723   ; si mandos & 12 = 0...
	ld c,00ch		;a726   ; 12: arriba y abajo
	and c			;a728
	or a			;a729
	jp nz,L_A733		;a72a   ; si no, a 0xA733
	call roza_y		;a72d
	jp gas_en_x		;a730
L_A733:
	call roza_x		;a733
	ld a,(0fcafh)		;a736   ; si mandos & 3 = 0...
	ld c,003h		;a739   ; 3: izquierda y derecha
	and c			;a73b
	or a			;a73c
	jp nz,L_A743		;a73d   ; si no, a 0xA743
	jp L_A746		;a740
L_A743:
	call roza_y		;a743
L_A746:
	ld a,(0fcafh)		;a746   ; mandos_eje = mandos & 12
	ld c,00ch		;a749   ; 12: arriba y abajo
	and c			;a74b
	ld (0fcf9h),a		;a74c   ; mandos eje
	ld a,(0fcf9h)		;a74f   ; si mandos_eje = 12...
	ld e,a			;a752
	ld a,00ch		;a753   ; 12: arriba y abajo a la vez
	cp e			;a755
	jp nz,L_A75C		;a756   ; si no, a 0xA75C
	jp gas_en_x		;a759
L_A75C:
	ld a,(0fcf9h)		;a75c   ; si mandos_eje = 8...
	ld e,a			;a75f
	ld a,008h		;a760   ; 8: arriba
	cp e			;a762
	jp nz,L_A77F		;a763   ; si no, a 0xA77F
	ld hl,(0fcf3h)		;a766   ; p1 = empuje_y
	ld (0cfa1h),hl		;a769   ; p1
	call cuanto_acelera		;a76c   ; menos cuanto mas cerca del tope
	ld hl,(0fcbdh)		;a76f   ; gas_y = gas_y - acelera
	ld bc,(0fcfbh)		;a772   ; acelera
	xor a			;a776
	sbc hl,bc		;a777
	ld (0fcbdh),hl		;a779   ; gas y
	jp L_A7E0		;a77c
L_A77F:
	ld hl,(0fcf3h)		;a77f   ; p1 = empuje_y
	ld (0cfa1h),hl		;a782   ; p1
	call cuanto_acelera		;a785   ; menos cuanto mas cerca del tope
	ld hl,(0fcbdh)		;a788   ; gas_y = gas_y + acelera
	ld bc,(0fcfbh)		;a78b   ; acelera
	add hl,bc			;a78f
	ld (0fcbdh),hl		;a790   ; gas y
	ld a,(0fcafh)		;a793   ; si mandos & 3 > 0...
	ld c,003h		;a796   ; 3: izquierda y derecha
	and c			;a798
	ld e,a			;a799
	ld a,000h		;a79a
	cp e			;a79c
	jp nc,L_A7A3		;a79d   ; si no, a 0xA7A3
	jp gas_en_x		;a7a0
L_A7A3:
	ld a,(0fca7h)		;a7a3   ; si la_mia = n...
	ld e,a			;a7a6
	ld a,(0fc8fh)		;a7a7   ; la mia
	cp e			;a7aa
	jp nz,L_A7E0		;a7ab   ; si no, a 0xA7E0
	ld a,(0fc89h)		;a7ae   ; si mirando = 0...
	or a			;a7b1
	jp nz,L_A7E0		;a7b2   ; si no, a 0xA7E0
	ld hl,(0fca9h)		;a7b5   ; si [moto+dibujo] - 1 <= 6...
	ld bc,0000dh		;a7b8   ; su campo dibujo
	add hl,bc			;a7bb   ; moto+dibujo
	ld a,(hl)			;a7bc
	ld c,001h		;a7bd
	sub c			;a7bf   ; [moto+dibujo] - 1
	ld e,a			;a7c0
	ld a,006h		;a7c1
	cp e			;a7c3
	jp c,L_A7E0		;a7c4   ; si no, a 0xA7E0
	ld hl,(0fcbdh)		;a7c7   ; si gas_y es 0 o positivo...
	ex de,hl			;a7ca
	ld hl,08000h		;a7cb
	xor a			;a7ce
	sbc hl,de		;a7cf
	jp c,L_A7E0		;a7d1   ; si no, a 0xA7E0
	ld hl,00000h		;a7d4   ; gas_y = 0
	ld (0fcbdh),hl		;a7d7   ; gas y
	call suena_derrape		;a7da
	jp gas_en_x		;a7dd
L_A7E0:
	ld a,(0fca7h)		;a7e0   ; si la_mia = n...
	ld e,a			;a7e3
	ld a,(0fc8fh)		;a7e4   ; la mia
	cp e			;a7e7
	jp nz,gas_en_x		;a7e8   ; si no, a gas_en_x
	ld a,(0fc89h)		;a7eb   ; si mirando = 0...
	or a			;a7ee
	jp nz,gas_en_x		;a7ef   ; si no, a gas_en_x
	ld a,(0fcafh)		;a7f2   ; si mandos & 3 = 0...
	ld c,003h		;a7f5   ; 3: izquierda y derecha
	and c			;a7f7
	ld e,a			;a7f8
	ld a,000h		;a7f9
	cp e			;a7fb
	jp nz,gas_en_x		;a7fc   ; si no, a gas_en_x
	ld hl,(0fca9h)		;a7ff   ; si [moto+dibujo] - 129 <= 6...
	ld bc,0000dh		;a802   ; su campo dibujo
	add hl,bc			;a805   ; moto+dibujo
	ld a,(hl)			;a806
	ld c,081h		;a807
	sub c			;a809   ; [moto+dibujo] - 129
	ld e,a			;a80a
	ld a,006h		;a80b
	cp e			;a80d
	jp c,gas_en_x		;a80e   ; si no, a gas_en_x
	ld hl,(0fcbdh)		;a811   ; si gas_y es negativo...
	ex de,hl			;a814
	ld hl,08000h		;a815
	xor a			;a818
	sbc hl,de		;a819
	jp nc,gas_en_x		;a81b   ; si no, a gas_en_x
	ld hl,00000h		;a81e   ; gas_y = 0
	ld (0fcbdh),hl		;a821   ; gas y
	call suena_derrape		;a824
gas_en_x:		; Y luego izquierda y derecha
	ld a,(0fcafh)		;a827   ; mandos_eje = mandos & 3
	ld c,003h		;a82a   ; 3: izquierda y derecha
	and c			;a82c
	ld (0fcf9h),a		;a82d   ; mandos eje
	ld a,(0fcf9h)		;a830   ; si mandos_eje & 3 = 3...
	ld c,003h		;a833
	and c			;a835   ; mandos_eje & 3
	ld e,a			;a836
	ld a,003h		;a837
	cp e			;a839
	jp nz,L_A840		;a83a   ; si no, a 0xA840
	jp L_A915		;a83d
L_A840:
	ld a,(0fcf9h)		;a840   ; si mandos_eje = 0...
	or a			;a843
	jp nz,L_A84A		;a844   ; si no, a 0xA84A
	jp L_A915		;a847
L_A84A:
	ld a,(0fcf9h)		;a84a   ; si mandos_eje = 1...
	ld e,a			;a84d
	ld a,001h		;a84e   ; 1: derecha
	cp e			;a850
	jp nz,L_A86B		;a851   ; si no, a 0xA86B
	ld hl,(0fcf1h)		;a854   ; p1 = empuje_x
	ld (0cfa1h),hl		;a857   ; p1
	call cuanto_acelera		;a85a   ; menos cuanto mas cerca del tope
	ld hl,(0fcb9h)		;a85d   ; gas_x = gas_x + acelera
	ld bc,(0fcfbh)		;a860   ; acelera
	add hl,bc			;a864
	ld (0fcb9h),hl		;a865   ; gas x
	jp L_A8CE		;a868
L_A86B:
	ld hl,(0fcf1h)		;a86b   ; p1 = empuje_x
	ld (0cfa1h),hl		;a86e   ; p1
	call cuanto_acelera		;a871   ; menos cuanto mas cerca del tope
	ld hl,(0fcb9h)		;a874   ; gas_x = gas_x - acelera
	ld bc,(0fcfbh)		;a877   ; acelera
	xor a			;a87b
	sbc hl,bc		;a87c
	ld (0fcb9h),hl		;a87e   ; gas x
	ld a,(0fcafh)		;a881   ; si mandos & 12 > 0...
	ld c,00ch		;a884   ; 12: arriba y abajo
	and c			;a886
	ld e,a			;a887
	ld a,000h		;a888
	cp e			;a88a
	jp nc,L_A891		;a88b   ; si no, a 0xA891
	jp L_A915		;a88e
L_A891:
	ld a,(0fca7h)		;a891   ; si la_mia = n...
	ld e,a			;a894
	ld a,(0fc8fh)		;a895   ; la mia
	cp e			;a898
	jp nz,L_A8CE		;a899   ; si no, a 0xA8CE
	ld a,(0fc89h)		;a89c   ; si mirando = 0...
	or a			;a89f
	jp nz,L_A8CE		;a8a0   ; si no, a 0xA8CE
	ld hl,(0fca9h)		;a8a3   ; si [moto+dibujo] & 15 > 4...
	ld bc,0000dh		;a8a6   ; su campo dibujo
	add hl,bc			;a8a9   ; moto+dibujo
	ld a,(hl)			;a8aa
	ld c,00fh		;a8ab
	and c			;a8ad   ; [moto+dibujo] & 15
	ld e,a			;a8ae
	ld a,004h		;a8af
	cp e			;a8b1
	jp nc,L_A8CE		;a8b2   ; si no, a 0xA8CE
	ld hl,(0fcb9h)		;a8b5   ; si gas_x es negativo...
	ex de,hl			;a8b8
	ld hl,08000h		;a8b9
	xor a			;a8bc
	sbc hl,de		;a8bd
	jp nc,L_A8CE		;a8bf   ; si no, a 0xA8CE
	ld hl,00000h		;a8c2   ; gas_x = 0
	ld (0fcb9h),hl		;a8c5   ; gas x
	call suena_derrape		;a8c8
	jp L_A915		;a8cb
L_A8CE:
	ld a,(0fca7h)		;a8ce   ; si la_mia = n...
	ld e,a			;a8d1
	ld a,(0fc8fh)		;a8d2   ; la mia
	cp e			;a8d5
	jp nz,L_A915		;a8d6   ; si no, a 0xA915
	ld a,(0fc89h)		;a8d9   ; si mirando = 0...
	or a			;a8dc
	jp nz,L_A915		;a8dd   ; si no, a 0xA915
	ld a,(0fcafh)		;a8e0   ; si mandos & 12 = 0...
	ld c,00ch		;a8e3   ; 12: arriba y abajo
	and c			;a8e5
	ld e,a			;a8e6
	ld a,000h		;a8e7
	cp e			;a8e9
	jp nz,L_A915		;a8ea   ; si no, a 0xA915
	ld hl,(0fca9h)		;a8ed   ; si [moto+dibujo] & 15 <= 3...
	ld bc,0000dh		;a8f0   ; su campo dibujo
	add hl,bc			;a8f3   ; moto+dibujo
	ld a,(hl)			;a8f4
	ld c,00fh		;a8f5
	and c			;a8f7   ; [moto+dibujo] & 15
	ld e,a			;a8f8
	ld a,003h		;a8f9
	cp e			;a8fb
	jp c,L_A915		;a8fc   ; si no, a 0xA915
	ld hl,(0fcb9h)		;a8ff   ; si gas_x es 0 o positivo...
	ex de,hl			;a902
	ld hl,08000h		;a903
	xor a			;a906
	sbc hl,de		;a907
	jp c,L_A915		;a909   ; si no, a 0xA915
	ld hl,00000h		;a90c   ; gas_x = 0
	ld (0fcb9h),hl		;a90f   ; gas x
	call suena_derrape		;a912
L_A915:
	call devuelve_roce		;a915   ; lo que se frena de lado, si no se pasa del tope, empuja hacia donde se manda
	jp embrague		;a918
devuelve_roce:		; Lo que se frena de lado, si no se pasa del tope, empuja hacia donde se manda
	ld hl,(0fcf1h)		;a91b   ; si tope < empuje_x...
	ex de,hl			;a91e
	ld hl,(0fcefh)		;a91f   ; tope
	xor a			;a922
	sbc hl,de		;a923
	jp nc,L_A92B		;a925   ; si no, a 0xA92B
	jp L_A957		;a928
L_A92B:
	ld a,(0fcafh)		;a92b   ; si mandos & 2 = 0...
	ld c,002h		;a92e   ; 2: izquierda
	and c			;a930   ; mandos & 2
	or a			;a931
	jp nz,L_A940		;a932   ; si no, a 0xA940
	ld hl,(0fcb9h)		;a935   ; gas_x = gas_x + roce_y
	ld bc,(0fcf7h)		;a938   ; roce y
	add hl,bc			;a93c
	ld (0fcb9h),hl		;a93d   ; gas x
L_A940:
	ld a,(0fcafh)		;a940   ; si mandos & 1 = 0...
	ld c,001h		;a943   ; 1: derecha
	and c			;a945   ; mandos & 1
	or a			;a946
	jp nz,L_A957		;a947   ; si no, a 0xA957
	ld hl,(0fcb9h)		;a94a   ; gas_x = gas_x - roce_y
	ld bc,(0fcf7h)		;a94d   ; roce y
	xor a			;a951
	sbc hl,bc		;a952
	ld (0fcb9h),hl		;a954   ; gas x
L_A957:
	ld hl,(0fcf3h)		;a957   ; si tope < empuje_y...
	ex de,hl			;a95a
	ld hl,(0fcefh)		;a95b   ; tope
	xor a			;a95e
	sbc hl,de		;a95f
	jp nc,L_A967		;a961   ; si no, a 0xA967
	jp L_A993		;a964
L_A967:
	ld a,(0fcafh)		;a967   ; si mandos & 8 = 0...
	ld c,008h		;a96a   ; 8: arriba
	and c			;a96c   ; mandos & 8
	or a			;a96d
	jp nz,L_A97C		;a96e   ; si no, a 0xA97C
	ld hl,(0fcbdh)		;a971   ; gas_y = gas_y + roce_x
	ld bc,(0fcf5h)		;a974   ; roce x
	add hl,bc			;a978
	ld (0fcbdh),hl		;a979   ; gas y
L_A97C:
	ld a,(0fcafh)		;a97c   ; si mandos & 4 = 0...
	ld c,004h		;a97f   ; 4: abajo
	and c			;a981   ; mandos & 4
	or a			;a982
	jp nz,L_A993		;a983   ; si no, a 0xA993
	ld hl,(0fcbdh)		;a986   ; gas_y = gas_y - roce_x
	ld bc,(0fcf5h)		;a989   ; roce x
	xor a			;a98d
	sbc hl,bc		;a98e
	ld (0fcbdh),hl		;a990   ; gas y
L_A993:
	ret			;a993
cuanto_acelera:		; Menos cuanto mas cerca del tope. Hasta 250, siempre 256
	ld hl,(0cfa1h)		;a994   ; si tope < p1...
	ex de,hl			;a997
	ld hl,(0fcefh)		;a998   ; tope
	xor a			;a99b
	sbc hl,de		;a99c
	jp nc,L_A9AE		;a99e   ; si no, a 0xA9AE
	ld hl,(0fcefh)		;a9a1   ; p1 = tope
	ld (0cfa1h),hl		;a9a4   ; p1
	ld hl,00000h		;a9a7   ; acelera = 0
	ld (0fcfbh),hl		;a9aa   ; acelera
	ret			;a9ad
L_A9AE:
	ld hl,(0cfa1h)		;a9ae   ; si p1 <= 250...
	ex de,hl			;a9b1
	ld hl,000fah		;a9b2
	xor a			;a9b5
	sbc hl,de		;a9b6
	jp c,L_A9C2		;a9b8   ; si no, a 0xA9C2
	ld hl,00100h		;a9bb   ; acelera = 256
	ld (0fcfbh),hl		;a9be   ; acelera
	ret			;a9c1
L_A9C2:
	ld hl,(0fcefh)		;a9c2   ; p2 = tope
	ld (0cfa3h),hl		;a9c5   ; p2
	ld hl,0cfa3h		;a9c8   ; [0xCFA3] = [0xCFA3 + 1]
	ex de,hl			;a9cb
	ld hl,0cfa3h		;a9cc   ; p2
	ld bc,00001h		;a9cf
	add hl,bc			;a9d2   ; 0xCFA3 + 1
	ld a,(hl)			;a9d3
	ld (de),a			;a9d4
	ld hl,0cfa3h		;a9d5   ; [0xCFA3 + 1] = 0
	ld bc,00001h		;a9d8
	add hl,bc			;a9db   ; 0xCFA3 + 1
	ex de,hl			;a9dc
	ld a,000h		;a9dd
	ld (de),a			;a9df
	ld hl,(0fcefh)		;a9e0   ; acelera = ((tope - p1) / p2) / 3
	ld bc,(0cfa1h)		;a9e3   ; p1
	xor a			;a9e7
	sbc hl,bc		;a9e8   ; tope - p1
	ld bc,(0cfa3h)		;a9ea   ; p2
	call v_divide		;a9ee   ; (tope - p1) / p2
	ld bc,00003h		;a9f1
	call v_divide		;a9f4
	ld (0fcfbh),hl		;a9f7   ; acelera
	ld hl,(0fcfbh)		;a9fa   ; si acelera es negativo...
	ex de,hl			;a9fd
	ld hl,08000h		;a9fe
	xor a			;aa01
	sbc hl,de		;aa02
	jp nc,L_AA0D		;aa04   ; si no, a 0xAA0D
	ld hl,00000h		;aa07   ; acelera = 0
	ld (0fcfbh),hl		;aa0a   ; acelera
L_AA0D:
	ret			;aa0d
gas_sin_signo:
	ld hl,(0fcb9h)		;aa0e   ; empuje_x = gas_x
	ld (0fcf1h),hl		;aa11   ; empuje x
	ld hl,(0fcf1h)		;aa14   ; si empuje_x es negativo...
	ex de,hl			;aa17
	ld hl,08000h		;aa18
	xor a			;aa1b
	sbc hl,de		;aa1c
	jp nc,L_AA2E		;aa1e   ; si no, a 0xAA2E
	ld hl,00000h		;aa21   ; empuje_x = 0 - gas_x
	ld bc,(0fcb9h)		;aa24   ; gas x
	xor a			;aa28
	sbc hl,bc		;aa29
	ld (0fcf1h),hl		;aa2b   ; empuje x
L_AA2E:
	ld hl,(0fcbdh)		;aa2e   ; empuje_y = gas_y
	ld (0fcf3h),hl		;aa31   ; empuje y
	ld hl,(0fcf3h)		;aa34   ; si empuje_y es negativo...
	ex de,hl			;aa37
	ld hl,08000h		;aa38
	xor a			;aa3b
	sbc hl,de		;aa3c
	jp nc,L_AA4E		;aa3e   ; si no, a 0xAA4E
	ld hl,00000h		;aa41   ; empuje_y = 0 - gas_y
	ld bc,(0fcbdh)		;aa44   ; gas y
	xor a			;aa48
	sbc hl,bc		;aa49
	ld (0fcf3h),hl		;aa4b   ; empuje y
L_AA4E:
	ret			;aa4e
velocidad_sin_signo:
	ld hl,(0fcb7h)		;aa4f   ; modulo_x = vel_x
	ld (0fce5h),hl		;aa52   ; modulo x
	ld hl,(0fce5h)		;aa55   ; si modulo_x es negativo...
	ex de,hl			;aa58
	ld hl,08000h		;aa59
	xor a			;aa5c
	sbc hl,de		;aa5d
	jp nc,L_AA6F		;aa5f   ; si no, a 0xAA6F
	ld hl,00000h		;aa62   ; modulo_x = 0 - vel_x
	ld bc,(0fcb7h)		;aa65   ; vel x
	xor a			;aa69
	sbc hl,bc		;aa6a
	ld (0fce5h),hl		;aa6c   ; modulo x
L_AA6F:
	ld hl,(0fcbbh)		;aa6f   ; modulo_y = vel_y
	ld (0fce7h),hl		;aa72   ; modulo y
	ld hl,(0fce7h)		;aa75   ; si modulo_y es negativo...
	ex de,hl			;aa78
	ld hl,08000h		;aa79
	xor a			;aa7c
	sbc hl,de		;aa7d
	jp nc,L_AA8F		;aa7f   ; si no, a 0xAA8F
	ld hl,00000h		;aa82   ; modulo_y = 0 - vel_y
	ld bc,(0fcbbh)		;aa85   ; vel y
	xor a			;aa89
	sbc hl,bc		;aa8a
	ld (0fce7h),hl		;aa8c   ; modulo y
L_AA8F:
	ret			;aa8f
roza_x:
	ld hl,(0fcf1h)		;aa90   ; roce_x = empuje_x / reparto_gas
	ld bc,(0fcebh)		;aa93   ; reparto gas
	call v_divide		;aa97
	ld (0fcf5h),hl		;aa9a   ; roce x
	ld hl,(0fcb9h)		;aa9d   ; si gas_x es 0 o positivo...
	ex de,hl			;aaa0
	ld hl,08000h		;aaa1
	xor a			;aaa4
	sbc hl,de		;aaa5
	jp c,L_AAB7		;aaa7   ; si no, a 0xAAB7
	ld hl,(0fcb9h)		;aaaa   ; gas_x = gas_x - roce_x
	ld bc,(0fcf5h)		;aaad   ; roce x
	xor a			;aab1
	sbc hl,bc		;aab2
	ld (0fcb9h),hl		;aab4   ; gas x
L_AAB7:
	ld hl,(0fcb9h)		;aab7   ; si gas_x es negativo...
	ex de,hl			;aaba
	ld hl,08000h		;aabb
	xor a			;aabe
	sbc hl,de		;aabf
	jp nc,L_AACF		;aac1   ; si no, a 0xAACF
	ld hl,(0fcb9h)		;aac4   ; gas_x = gas_x + roce_x
	ld bc,(0fcf5h)		;aac7   ; roce x
	add hl,bc			;aacb
	ld (0fcb9h),hl		;aacc   ; gas x
L_AACF:
	ret			;aacf
roza_y:
	ld hl,(0fcf3h)		;aad0   ; roce_y = empuje_y / reparto_gas
	ld bc,(0fcebh)		;aad3   ; reparto gas
	call v_divide		;aad7
	ld (0fcf7h),hl		;aada   ; roce y
	ld hl,(0fcbdh)		;aadd   ; si gas_y es 0 o positivo...
	ex de,hl			;aae0
	ld hl,08000h		;aae1
	xor a			;aae4
	sbc hl,de		;aae5
	jp c,L_AAF7		;aae7   ; si no, a 0xAAF7
	ld hl,(0fcbdh)		;aaea   ; gas_y = gas_y - roce_y
	ld bc,(0fcf7h)		;aaed   ; roce y
	xor a			;aaf1
	sbc hl,bc		;aaf2
	ld (0fcbdh),hl		;aaf4   ; gas y
L_AAF7:
	ld hl,(0fcbdh)		;aaf7   ; si gas_y es negativo...
	ex de,hl			;aafa
	ld hl,08000h		;aafb
	xor a			;aafe
	sbc hl,de		;aaff
	jp nc,L_AB0F		;ab01   ; si no, a 0xAB0F
	ld hl,(0fcbdh)		;ab04   ; gas_y = gas_y + roce_y
	ld bc,(0fcf7h)		;ab07   ; roce y
	add hl,bc			;ab0b
	ld (0fcbdh),hl		;ab0c   ; gas y
L_AB0F:
	ret			;ab0f
embrague:		; Con el freno/embrague pisado la moto sigue como iba y el gas se acumula; al soltarlo, sale por donde se mande
	ld a,(0fcafh)		;ab10   ; si mandos = 16...
	ld e,a			;ab13
	ld a,010h		;ab14   ; 16: solo el freno/embrague
	cp e			;ab16
	jp nz,L_AB3B		;ab17   ; si no, a 0xAB3B
	ld hl,(0fce5h)		;ab1a   ; si modulo_x + modulo_y <= 512...
	ld bc,(0fce7h)		;ab1d   ; modulo y
	add hl,bc			;ab21   ; modulo_x + modulo_y
	ex de,hl			;ab22
	ld hl,00200h		;ab23
	xor a			;ab26
	sbc hl,de		;ab27
	jp c,L_AB3B		;ab29   ; si no, a 0xAB3B
	ld hl,00000h		;ab2c   ; gas_x = 0
	ld (0fcb9h),hl		;ab2f   ; gas x
	ld hl,00000h		;ab32   ; gas_y = 0
	ld (0fcbdh),hl		;ab35   ; gas y
	jp gas_a_velocidad		;ab38
L_AB3B:
	ld a,(0fcafh)		;ab3b   ; si mandos & 16 = 0...
	ld c,010h		;ab3e   ; 16: freno/embrague
	and c			;ab40   ; mandos & 16
	or a			;ab41
	jp nz,L_AB60		;ab42   ; si no, a 0xAB60
	ld hl,(0fcb9h)		;ab45   ; vel_x = gas_x
	ld (0fcb7h),hl		;ab48   ; vel x
	ld hl,(0fcbdh)		;ab4b   ; vel_y = gas_y
	ld (0fcbbh),hl		;ab4e   ; vel y
	ld hl,(0fcc1h)		;ab51   ; derrape = derrape - 1
	ld bc,00001h		;ab54
	xor a			;ab57
	sbc hl,bc		;ab58
	ld (0fcc1h),hl		;ab5a   ; derrape
	jp suelta_embrague		;ab5d
L_AB60:
	ld hl,(0fcc1h)		;ab60   ; si derrape + 1 <= 4...
	ld bc,00001h		;ab63
	add hl,bc			;ab66
	ex de,hl			;ab67
	ld hl,00004h		;ab68
	xor a			;ab6b
	sbc hl,de		;ab6c
	jp c,L_AB7B		;ab6e   ; si no, a 0xAB7B
	ld hl,(0fcc1h)		;ab71   ; derrape = derrape + 1
	ld bc,00001h		;ab74
	add hl,bc			;ab77
	ld (0fcc1h),hl		;ab78   ; derrape
L_AB7B:
	call velocidad_sin_signo		;ab7b
	ld hl,(0fce5h)		;ab7e   ; si modulo_x + modulo_y <= 255...
	ld bc,(0fce7h)		;ab81   ; modulo y
	add hl,bc			;ab85   ; modulo_x + modulo_y
	ex de,hl			;ab86
	ld hl,000ffh		;ab87
	xor a			;ab8a
	sbc hl,de		;ab8b
	jp c,L_ABBE		;ab8d   ; si no, a 0xABBE
	ld a,(0fcafh)		;ab90   ; si mandos <> 16...
	ld e,a			;ab93
	ld a,010h		;ab94   ; 16: solo el freno/embrague
	cp e			;ab96
	jp z,L_ABBE		;ab97   ; si no, a 0xABBE
	ld a,(0fca7h)		;ab9a   ; si la_mia = n...
	ld e,a			;ab9d
	ld a,(0fc8fh)		;ab9e   ; la mia
	cp e			;aba1
	jp nz,L_ABBE		;aba2   ; si no, a 0xABBE
	ld a,(0fc89h)		;aba5   ; si mirando = 0...
	or a			;aba8
	jp nz,L_ABBE		;aba9   ; si no, a 0xABBE
	ld hl,00000h		;abac   ; vel_x = 0
	ld (0fcb7h),hl		;abaf   ; vel x
	ld hl,00000h		;abb2   ; vel_y = 0
	ld (0fcbbh),hl		;abb5   ; vel y
	call velocidad_sin_signo		;abb8
	jp suena_parada		;abbb
L_ABBE:
	ld a,(0fcafh)		;abbe   ; si mandos <> 16...
	ld e,a			;abc1
	ld a,010h		;abc2   ; 16: solo el freno/embrague
	cp e			;abc4
	jp z,L_ABE8		;abc5   ; si no, a 0xABE8
	ld a,(0fca7h)		;abc8   ; si la_mia <> n...
	ld e,a			;abcb
	ld a,(0fc8fh)		;abcc   ; la mia
	cp e			;abcf
	jp z,L_ABE8		;abd0   ; si no, a 0xABE8
	ld hl,(0fcf1h)		;abd3   ; si empuje_x + empuje_y <= 1800...
	ld bc,(0fcf3h)		;abd6   ; empuje y
	add hl,bc			;abda   ; empuje_x + empuje_y
	ex de,hl			;abdb
	ld hl,00708h		;abdc
	xor a			;abdf
	sbc hl,de		;abe0
	jp c,L_ABE8		;abe2   ; si no, a 0xABE8
	jp gas_a_velocidad		;abe5
L_ABE8:
	ld a,(0fcafh)		;abe8   ; si mandos <> 16...
	ld e,a			;abeb
	ld a,010h		;abec   ; 16: solo el freno/embrague
	cp e			;abee
	jp z,L_AC0F		;abef   ; si no, a 0xAC0F
	ld hl,(0fc89h)		;abf2   ; si mirando <> 0...
	ld a,h			;abf5
	or l			;abf6
	jp z,L_AC0F		;abf7   ; si no, a 0xAC0F
	ld hl,(0fcf1h)		;abfa   ; si empuje_x + empuje_y <= 1800...
	ld bc,(0fcf3h)		;abfd   ; empuje y
	add hl,bc			;ac01   ; empuje_x + empuje_y
	ex de,hl			;ac02
	ld hl,00708h		;ac03
	xor a			;ac06
	sbc hl,de		;ac07
	jp c,L_AC0F		;ac09   ; si no, a 0xAC0F
	jp gas_a_velocidad		;ac0c
L_AC0F:
	call roza_x		;ac0f
	call roza_y		;ac12
	ld a,(0fca7h)		;ac15   ; si seguida = n...
	ld e,a			;ac18
	ld a,(0fc9fh)		;ac19   ; seguida
	cp e			;ac1c
	jp nz,gas_a_velocidad		;ac1d   ; si no, a gas_a_velocidad
	ld a,(0fc89h)		;ac20   ; si mirando = 0...
	or a			;ac23
	jp nz,gas_a_velocidad		;ac24   ; si no, a gas_a_velocidad
	call suena_derrape		;ac27
gas_a_velocidad:
	ld hl,(0fcb9h)		;ac2a   ; vel_x = gas_x
	ld (0fcb7h),hl		;ac2d   ; vel x
	ld hl,(0fcbdh)		;ac30   ; vel_y = gas_y
	ld (0fcbbh),hl		;ac33   ; vel y
	call velocidad_sin_signo		;ac36
	ld hl,(0fce5h)		;ac39   ; si modulo_x + modulo_y <= 255...
	ld bc,(0fce7h)		;ac3c   ; modulo y
	add hl,bc			;ac40   ; modulo_x + modulo_y
	ex de,hl			;ac41
	ld hl,000ffh		;ac42
	xor a			;ac45
	sbc hl,de		;ac46
	jp c,L_AC5A		;ac48   ; si no, a 0xAC5A
	ld hl,00000h		;ac4b   ; vel_x = 0
	ld (0fcb7h),hl		;ac4e   ; vel x
	ld hl,00000h		;ac51   ; vel_y = 0
	ld (0fcbbh),hl		;ac54   ; vel y
	call velocidad_sin_signo		;ac57
L_AC5A:
	ret			;ac5a
suelta_embrague:
	ld hl,(0fcc1h)		;ac5b   ; si derrape es negativo...
	ex de,hl			;ac5e
	ld hl,08000h		;ac5f
	xor a			;ac62
	sbc hl,de		;ac63
	jp nc,L_AC71		;ac65   ; si no, a 0xAC71
	ld hl,00000h		;ac68   ; derrape = 0
	ld (0fcc1h),hl		;ac6b   ; derrape
	jp gas_a_velocidad		;ac6e
L_AC71:
	ld hl,(0fcf3h)		;ac71   ; roce_x = empuje_y / reparto_derrape
	ld bc,(0fcedh)		;ac74   ; reparto derrape
	call v_divide		;ac78
	ld (0fcf5h),hl		;ac7b   ; roce x
	ld hl,(0fcf1h)		;ac7e   ; roce_y = empuje_x / reparto_derrape
	ld bc,(0fcedh)		;ac81   ; reparto derrape
	call v_divide		;ac85
	ld (0fcf7h),hl		;ac88   ; roce y
	call devuelve_roce		;ac8b   ; lo que se frena de lado, si no se pasa del tope, empuja hacia donde se manda
	jp gas_a_velocidad		;ac8e
piensa_la_otra:		; Las otras motos siguen las direcciones escritas en el suelo; a veces, un mando de mas al azar
	ld hl,(0fcb7h)		;ac91   ; p1 = vel_x
	ld (0cfa1h),hl		;ac94   ; p1
	ld hl,(0fcbbh)		;ac97   ; p2 = vel_y
	ld (0cfa3h),hl		;ac9a   ; p2
	call velocidad_a_pasos		;ac9d   ; el byte alto, con signo
	ld hl,(0fcb3h)		;aca0   ; mira_x = x + p1
	ld bc,(0cfa1h)		;aca3   ; p1
	add hl,bc			;aca7
	ld (0cfcfh),hl		;aca8   ; mira x
	ld hl,(0fcb5h)		;acab   ; mira_y = y + p2 + p2
	ld bc,(0cfa3h)		;acae   ; p2
	add hl,bc			;acb2   ; y + p2
	ld bc,(0cfa3h)		;acb3   ; p2
	add hl,bc			;acb7
	ld (0cfd1h),hl		;acb8   ; mira y
	call mira_suelo		;acbb   ; de la ficha que hay en mira_x, mira_y
	ld a,(0cfbfh)		;acbe   ; si suelo = 0...
	or a			;acc1
	jp nz,L_ACC8		;acc2   ; si no, a 0xACC8
	jp suelo_de_debajo		;acc5
L_ACC8:
	call mandos_del_suelo		;acc8   ; los que corresponden a la ficha, si es asfalto
	call v_azar		;accb   ; azar
	ld (0cfa1h),hl		;acce   ; p1
	ld hl,(0cfa1h)		;acd1   ; si p1 <= 1500...
	ex de,hl			;acd4
	ld hl,005dch		;acd5
	xor a			;acd8
	sbc hl,de		;acd9
	jp c,L_ACF8		;acdb   ; si no, a 0xACF8
	ld hl,0cfa1h		;acde   ; mandos = [[p1].b / 64 + mandos_al_azar] | mandos
	ld l,(hl)			;ace1
	ld h,000h		;ace2
	ld bc,00040h		;ace4
	call v_divide		;ace7   ; [p1].b / 64
	ld bc,(0fc57h)		;acea   ; mandos al azar
	add hl,bc			;acee   ; [p1].b / 64 + mandos_al_azar
	ld a,(hl)			;acef
	ld hl,0fcafh		;acf0   ; mandos
	ld c,(hl)			;acf3
	or c			;acf4
	ld (0fcafh),a		;acf5   ; mandos
L_ACF8:
	ld a,(0fcafh)		;acf8   ; si mandos <> 0...
	or a			;acfb
	jp z,suelo_de_debajo		;acfc   ; si no, a suelo_de_debajo
	jp L_ADAF		;acff
suelo_de_debajo:
	ld hl,(0fcb3h)		;ad02   ; mira_x = x
	ld (0cfcfh),hl		;ad05   ; mira x
	ld hl,(0fcb5h)		;ad08   ; mira_y = y
	ld (0cfd1h),hl		;ad0b   ; mira y
	call mira_suelo		;ad0e   ; de la ficha que hay en mira_x, mira_y
	ld a,(0cfbfh)		;ad11   ; si suelo <> 0...
	or a			;ad14
	jp z,suelo_de_al_lado		;ad15   ; si no, a suelo_de_al_lado
	call mandos_del_suelo		;ad18   ; los que corresponden a la ficha, si es asfalto
	ld a,(0fcafh)		;ad1b   ; si mandos <> 0...
	or a			;ad1e
	jp z,suelo_de_al_lado		;ad1f   ; si no, a suelo_de_al_lado
	jp L_ADAF		;ad22
suelo_de_al_lado:		; Si no hay asfalto debajo, busca en las cuatro fichas vecinas
	ld hl,(0cfa5h)		;ad25   ; p3 = p3 + 1
	ld bc,00001h		;ad28
	add hl,bc			;ad2b
	ld (0cfa5h),hl		;ad2c   ; p3
	ld a,001h		;ad2f   ; mandos = 1
	ld (0fcafh),a		;ad31   ; mandos
	call mira_suelo_p3		;ad34   ; 1 a 10 es asfalto (y 17 a 26, asfalto donde hay que frenar); lo demas da 0
	ld a,(0cfbfh)		;ad37   ; si suelo <> 0...
	or a			;ad3a
	jp z,L_AD41		;ad3b   ; si no, a 0xAD41
	jp L_ADAF		;ad3e
L_AD41:
	ld hl,(0cfa5h)		;ad41   ; p3 = p3 - 2
	ld bc,00002h		;ad44
	xor a			;ad47
	sbc hl,bc		;ad48
	ld (0cfa5h),hl		;ad4a   ; p3
	ld a,002h		;ad4d   ; mandos = 2
	ld (0fcafh),a		;ad4f   ; mandos
	call mira_suelo_p3		;ad52   ; 1 a 10 es asfalto (y 17 a 26, asfalto donde hay que frenar); lo demas da 0
	ld a,(0cfbfh)		;ad55   ; si suelo <> 0...
	or a			;ad58
	jp z,L_AD5F		;ad59   ; si no, a 0xAD5F
	jp L_ADAF		;ad5c
L_AD5F:
	ld hl,(0cfa5h)		;ad5f   ; p3 = p3 + 1 + ancho
	ld bc,00001h		;ad62
	add hl,bc			;ad65
	ld bc,(0fcfdh)		;ad66   ; ancho
	add hl,bc			;ad6a
	ld (0cfa5h),hl		;ad6b   ; p3
	ld a,004h		;ad6e   ; mandos = 4
	ld (0fcafh),a		;ad70   ; mandos
	call mira_suelo_p3		;ad73   ; 1 a 10 es asfalto (y 17 a 26, asfalto donde hay que frenar); lo demas da 0
	ld a,(0cfbfh)		;ad76   ; si suelo <> 0...
	or a			;ad79
	jp z,L_AD80		;ad7a   ; si no, a 0xAD80
	jp L_ADAF		;ad7d
L_AD80:
	ld hl,(0cfa5h)		;ad80   ; p3 = p3 - ancho - ancho
	ld bc,(0fcfdh)		;ad83   ; ancho
	xor a			;ad87
	sbc hl,bc		;ad88   ; p3 - ancho
	ld bc,(0fcfdh)		;ad8a   ; ancho
	xor a			;ad8e
	sbc hl,bc		;ad8f
	ld (0cfa5h),hl		;ad91   ; p3
	ld a,008h		;ad94   ; mandos = 8
	ld (0fcafh),a		;ad96   ; mandos
	call mira_suelo_p3		;ad99   ; 1 a 10 es asfalto (y 17 a 26, asfalto donde hay que frenar); lo demas da 0
	ld a,(0cfbfh)		;ad9c   ; si suelo <> 0...
	or a			;ad9f
	jp z,L_ADA6		;ada0   ; si no, a 0xADA6
	jp L_ADAF		;ada3
L_ADA6:
	ld a,(0fcbfh)		;ada6   ; mandos = rumbo
	ld (0fcafh),a		;ada9   ; mandos
	jp mueve_la_moto		;adac
L_ADAF:
	ld a,(0fcafh)		;adaf   ; rumbo = mandos
	ld (0fcbfh),a		;adb2   ; rumbo
	call mandos_del_suelo		;adb5   ; los que corresponden a la ficha, si es asfalto
	ld a,(0fcafh)		;adb8   ; mandos = mandos | rumbo
	ld hl,0fcbfh		;adbb   ; rumbo
	ld c,(hl)			;adbe
	or c			;adbf
	ld (0fcafh),a		;adc0   ; mandos
	ld a,(0fcafh)		;adc3   ; rumbo = mandos
	ld (0fcbfh),a		;adc6   ; rumbo
mueve_la_moto:		; Da el paso y, si choca con otra, prueba alrededor
	call motor_de_la_moto		;adc9   ; los mandos empujan, el roce frena
	ld hl,(0fcb7h)		;adcc   ; p1 = vel_x
	ld (0cfa1h),hl		;adcf   ; p1
	ld hl,(0fcbbh)		;add2   ; p2 = vel_y
	ld (0cfa3h),hl		;add5   ; p2
	ld hl,(0cfa1h)		;add8   ; p4 = p1
	ld (0cfa7h),hl		;addb   ; p4
	ld hl,(0cfa3h)		;adde   ; p5 = p2
	ld (0cfa9h),hl		;ade1   ; p5
	call velocidad_a_pasos		;ade4   ; el byte alto, con signo
	ld hl,(0cfa1h)		;ade7   ; paso_x = p1
	ld (0fcffh),hl		;adea   ; paso x
	call v_mitad_p1		;aded   ; p1 / 2, con signo
	ld hl,(0cfa1h)		;adf0   ; hueco_x = p1
	ld (0fd01h),hl		;adf3   ; hueco x
	ld hl,(0cfa3h)		;adf6   ; paso_y = p2
	ld (0fd03h),hl		;adf9   ; paso y
	ld hl,(0fcb3h)		;adfc   ; p1 = x + paso_x
	ld bc,(0fcffh)		;adff   ; paso x
	add hl,bc			;ae03
	ld (0cfa1h),hl		;ae04   ; p1
	ld hl,(0fcb5h)		;ae07   ; p2 = y + paso_y + paso_y
	ld bc,(0fd03h)		;ae0a   ; paso y
	add hl,bc			;ae0e   ; y + paso_y
	ld bc,(0fd03h)		;ae0f   ; paso y
	add hl,bc			;ae13
	ld (0cfa3h),hl		;ae14   ; p2
	call hay_choque		;ae17
	ld a,(0cfa5h)		;ae1a   ; si p3 = 255...
	ld e,a			;ae1d
	ld a,0ffh		;ae1e
	cp e			;ae20
	jp nz,L_AE27		;ae21   ; si no, a 0xAE27
	jp queda_ahi		;ae24
L_AE27:
	ld hl,(0fd01h)		;ae27   ; si hueco_x es negativo...
	ex de,hl			;ae2a
	ld hl,08000h		;ae2b
	xor a			;ae2e
	sbc hl,de		;ae2f
	jp nc,L_AE41		;ae31   ; si no, a 0xAE41
	ld hl,00000h		;ae34   ; hueco_x = 0 - hueco_x
	ld bc,(0fd01h)		;ae37   ; hueco x
	xor a			;ae3b
	sbc hl,bc		;ae3c
	ld (0fd01h),hl		;ae3e   ; hueco x
L_AE41:
	ld hl,(0fd03h)		;ae41   ; si paso_y es negativo...
	ex de,hl			;ae44
	ld hl,08000h		;ae45
	xor a			;ae48
	sbc hl,de		;ae49
	jp nc,L_AE5B		;ae4b   ; si no, a 0xAE5B
	ld hl,00000h		;ae4e   ; paso_y = 0 - paso_y
	ld bc,(0fd03h)		;ae51   ; paso y
	xor a			;ae55
	sbc hl,bc		;ae56
	ld (0fd03h),hl		;ae58   ; paso y
L_AE5B:
	ld hl,(0fd03h)		;ae5b   ; si paso_y = 0...
	ex de,hl			;ae5e
	ld hl,00000h		;ae5f
	xor a			;ae62
	sbc hl,de		;ae63
	jp nz,L_AE6E		;ae65   ; si no, a 0xAE6E
	ld hl,00001h		;ae68   ; paso_y = 1
	ld (0fd03h),hl		;ae6b   ; paso y
L_AE6E:
	ld hl,(0fd01h)		;ae6e   ; si hueco_x = 0...
	ex de,hl			;ae71
	ld hl,00000h		;ae72
	xor a			;ae75
	sbc hl,de		;ae76
	jp nz,prueba_alrededor		;ae78   ; si no, a prueba_alrededor
	ld hl,00001h		;ae7b   ; hueco_x = 1
	ld (0fd01h),hl		;ae7e   ; hueco x
prueba_alrededor:		; A la derecha, a la izquierda, abajo y arriba; luego, mas cerca
	ld hl,(0cfa1h)		;ae81   ; p1 = p1 + hueco_x
	ld bc,(0fd01h)		;ae84   ; hueco x
	add hl,bc			;ae88
	ld (0cfa1h),hl		;ae89   ; p1
	call hay_choque		;ae8c
	ld a,(0cfa5h)		;ae8f   ; si p3 = 255...
	ld e,a			;ae92
	ld a,0ffh		;ae93
	cp e			;ae95
	jp nz,L_AE9C		;ae96   ; si no, a 0xAE9C
	jp queda_ahi		;ae99
L_AE9C:
	ld hl,(0cfa1h)		;ae9c   ; p1 = p1 - hueco_x - hueco_x
	ld bc,(0fd01h)		;ae9f   ; hueco x
	xor a			;aea3
	sbc hl,bc		;aea4   ; p1 - hueco_x
	ld bc,(0fd01h)		;aea6   ; hueco x
	xor a			;aeaa
	sbc hl,bc		;aeab
	ld (0cfa1h),hl		;aead   ; p1
	call hay_choque		;aeb0
	ld a,(0cfa5h)		;aeb3   ; si p3 = 255...
	ld e,a			;aeb6
	ld a,0ffh		;aeb7
	cp e			;aeb9
	jp nz,L_AEC0		;aeba   ; si no, a 0xAEC0
	jp queda_ahi		;aebd
L_AEC0:
	ld hl,(0cfa1h)		;aec0   ; p1 = p1 + hueco_x
	ld bc,(0fd01h)		;aec3   ; hueco x
	add hl,bc			;aec7
	ld (0cfa1h),hl		;aec8   ; p1
	ld hl,(0cfa3h)		;aecb   ; p2 = p2 + paso_y
	ld bc,(0fd03h)		;aece   ; paso y
	add hl,bc			;aed2
	ld (0cfa3h),hl		;aed3   ; p2
	call hay_choque		;aed6
	ld a,(0cfa5h)		;aed9   ; si p3 = 255...
	ld e,a			;aedc
	ld a,0ffh		;aedd
	cp e			;aedf
	jp nz,L_AEE6		;aee0   ; si no, a 0xAEE6
	jp queda_ahi		;aee3
L_AEE6:
	ld hl,(0cfa3h)		;aee6   ; p2 = p2 - paso_y - paso_y
	ld bc,(0fd03h)		;aee9   ; paso y
	xor a			;aeed
	sbc hl,bc		;aeee   ; p2 - paso_y
	ld bc,(0fd03h)		;aef0   ; paso y
	xor a			;aef4
	sbc hl,bc		;aef5
	ld (0cfa3h),hl		;aef7   ; p2
	call hay_choque		;aefa
	ld a,(0cfa5h)		;aefd   ; si p3 = 255...
	ld e,a			;af00
	ld a,0ffh		;af01
	cp e			;af03
	jp nz,L_AF0A		;af04   ; si no, a 0xAF0A
	jp queda_ahi		;af07
L_AF0A:
	ld hl,(0cfa3h)		;af0a   ; p2 = p2 + paso_y
	ld bc,(0fd03h)		;af0d   ; paso y
	add hl,bc			;af11
	ld (0cfa3h),hl		;af12   ; p2
	ld hl,(0fd03h)		;af15   ; si paso_y <= 2...
	ex de,hl			;af18
	ld hl,00002h		;af19
	xor a			;af1c
	sbc hl,de		;af1d
	jp c,L_AF34		;af1f   ; si no, a 0xAF34
	ld hl,(0fd01h)		;af22   ; paso_y = hueco_x | 3
	ld bc,00003h		;af25
	ld a,b			;af28
	or h			;af29
	ld h,a			;af2a
	ld a,c			;af2b
	or l			;af2c
	ld l,a			;af2d
	ld (0fd03h),hl		;af2e   ; paso y
	jp prueba_alrededor		;af31
L_AF34:
	ld a,(0fd01h)		;af34   ; si hueco_x <= 2...
	ld e,a			;af37
	ld a,002h		;af38
	cp e			;af3a
	jp c,L_AF50		;af3b   ; si no, a 0xAF50
	ld hl,(0fd03h)		;af3e   ; hueco_x = paso_y | 3
	ld bc,00003h		;af41
	ld a,b			;af44
	or h			;af45
	ld h,a			;af46
	ld a,c			;af47
	or l			;af48
	ld l,a			;af49
	ld (0fd01h),hl		;af4a   ; hueco x
	jp prueba_alrededor		;af4d
L_AF50:
	ld hl,(0fce5h)		;af50   ; si modulo_x + modulo_y <= 1000...
	ld bc,(0fce7h)		;af53   ; modulo y
	add hl,bc			;af57   ; modulo_x + modulo_y
	ex de,hl			;af58
	ld hl,003e8h		;af59
	xor a			;af5c
	sbc hl,de		;af5d
	jp c,no_cabe		;af5f   ; si no, a no_cabe
	jp saca_la_moto		;af62
no_cabe:		; Chocando a mas de 1.000. Si la otra va detras en la tabla, o no se ve, se enciman; si no, al suelo
	ld a,(0cfa5h)		;af65   ; si n < p3...
	ld e,a			;af68
	ld a,(0fca7h)		;af69   ; n
	cp e			;af6c
	jp nc,L_AF73		;af6d   ; si no, a 0xAF73
	jp queda_ahi		;af70
L_AF73:
	ld hl,(0cfa1h)		;af73   ; si p1 + 8 - camara_x > 80...
	ld bc,00008h		;af76
	add hl,bc			;af79   ; p1 + 8
	ld bc,(0fc97h)		;af7a   ; camara x
	xor a			;af7e
	sbc hl,bc		;af7f   ; p1 + 8 - camara_x
	ex de,hl			;af81
	ld hl,00050h		;af82
	xor a			;af85
	sbc hl,de		;af86
	jp nc,L_AF8E		;af88   ; si no, a 0xAF8E
	jp queda_ahi		;af8b
L_AF8E:
	ld hl,(0cfa3h)		;af8e   ; si p2 + 16 - camara_y > 160...
	ld bc,00010h		;af91
	add hl,bc			;af94   ; p2 + 16
	ld bc,(0fc99h)		;af95   ; camara y
	xor a			;af99
	sbc hl,bc		;af9a   ; p2 + 16 - camara_y
	ex de,hl			;af9c
	ld hl,000a0h		;af9d
	xor a			;afa0
	sbc hl,de		;afa1
	jp nc,L_AFA9		;afa3   ; si no, a 0xAFA9
	jp queda_ahi		;afa6
L_AFA9:
	call v_azar		;afa9   ; si azar() <= 6000...
	ex de,hl			;afac
	ld hl,01770h		;afad
	xor a			;afb0
	sbc hl,de		;afb1
	jp c,al_suelo		;afb3   ; si no, a al_suelo
	jp caen_las_dos		;afb6
al_suelo:
	ld hl,(0fca9h)		;afb9   ; [moto] = 9
	ex de,hl			;afbc
	ld a,009h		;afbd   ; 9: al suelo
	ld (de),a			;afbf
	ld hl,00000h		;afc0   ; vel_x = 0
	ld (0fcb7h),hl		;afc3   ; vel x
	ld hl,00000h		;afc6   ; vel_y = 0
	ld (0fcbbh),hl		;afc9   ; vel y
	ld hl,00000h		;afcc   ; gas_x = 0
	ld (0fcb9h),hl		;afcf   ; gas x
	ld hl,00000h		;afd2   ; gas_y = 0
	ld (0fcbdh),hl		;afd5   ; gas y
	call suena_caida		;afd8
	ld a,(0fca7h)		;afdb   ; si la_mia = n...
	ld e,a			;afde
	ld a,(0fc8fh)		;afdf   ; la mia
	cp e			;afe2
	jp nz,L_AFE9		;afe3   ; si no, a 0xAFE9
	call velocidad_sin_signo		;afe6
L_AFE9:
	jp saca_x_y		;afe9
hay_choque:
	ld hl,(0fca7h)		;afec   ; p3 = n
	ld (0cfa5h),hl		;afef   ; p3
	ld hl,(0fc89h)		;aff2   ; p_mirando = mirando
	ld (0cfbbh),hl		;aff5   ; p mirando
	call v_mira_choques		;aff8   ; si la moto p3 estaria encima de otra en p1, p2
	ret			;affb
queda_ahi:
	ld hl,(0cfa1h)		;affc   ; x = p1
	ld (0fcb3h),hl		;afff   ; x
	ld hl,(0cfa3h)		;b002   ; y = p2
	ld (0fcb5h),hl		;b005   ; y
	ret			;b008
mira_suelo:		; De la ficha que hay en mira_x, mira_y
	call ficha_de_un_punto		;b009
mira_suelo_p3:		; 1 a 10 es asfalto (y 17 a 26, asfalto donde hay que frenar); lo demas da 0
	ld hl,(0cfa5h)		;b00c   ; ficha = [p3].b
	ld l,(hl)			;b00f
	ld h,000h		;b010
	ld (0fd05h),hl		;b012   ; ficha
	ld hl,(0fd05h)		;b015   ; suelo = [ficha + suelos].b
	ld bc,(0fc5fh)		;b018   ; suelos
	add hl,bc			;b01c   ; ficha + suelos
	ld l,(hl)			;b01d
	ld h,000h		;b01e
	ld (0cfbfh),hl		;b020   ; suelo
	ld a,(0cfbfh)		;b023   ; si suelo & 15 - 1 > 9...
	ld c,00fh		;b026
	and c			;b028   ; suelo & 15
	ld c,001h		;b029
	sub c			;b02b   ; suelo & 15 - 1
	ld e,a			;b02c
	ld a,009h		;b02d
	cp e			;b02f
	jp nc,L_B038		;b030   ; si no, a 0xB038
	ld a,000h		;b033   ; suelo = 0
	ld (0cfbfh),a		;b035   ; suelo
L_B038:
	ret			;b038
ficha_de_un_punto:
	ld hl,(0cfd1h)		;b039   ; p3 = ((mira_y + 8) / 16) * ancho
	ld bc,00008h		;b03c
	add hl,bc			;b03f   ; mira_y + 8
	ld bc,00010h		;b040
	call v_divide		;b043   ; (mira_y + 8) / 16
	ld bc,(0fcfdh)		;b046   ; ancho
	call v_multiplica		;b04a
	ld (0cfa5h),hl		;b04d   ; p3
	ld hl,(0cfcfh)		;b050   ; p3 = (mira_x + 4) / 8 + p3 + 0xE5A9
	ld bc,00004h		;b053
	add hl,bc			;b056   ; mira_x + 4
	ld bc,00008h		;b057
	call v_divide		;b05a   ; (mira_x + 4) / 8
	ld bc,(0cfa5h)		;b05d   ; p3
	add hl,bc			;b061   ; (mira_x + 4) / 8 + p3
	ld bc,0e5a9h		;b062
	add hl,bc			;b065
	ld (0cfa5h),hl		;b066   ; p3
	ret			;b069

; ----------------------------------------------------------------------
; DATOS codigo_suelto_2: Trozo compilado al que no lleva ningun salto
;   0xb06a..0xb09f  (53 bytes)
DATA_codigo_suelto_2:
	defb 02ah,0cfh,0cfh,0ebh,021h,000h,080h,0afh,0edh,052h,0d2h,084h,0b0h,021h,000h,000h	; b06a  *...!....R...!..
	defb 0edh,04bh,0cfh,0cfh,0afh,0edh,042h,022h,0cfh,0cfh,02ah,0d1h,0cfh,0ebh,021h,000h	; b07a  .K....B"..*...!.
	defb 080h,0afh,0edh,052h,0d2h,09eh,0b0h,021h,000h,000h,0edh,04bh,0d1h,0cfh,0afh,0edh	; b08a  ...R...!...K....
	defb 042h,022h,0d1h,0cfh,0c9h	; b09a

; ======================================================================
; CODIGO 0xb09f..0xb621  (1410 bytes)
; ======================================================================


velocidad_a_pasos:		; El byte alto, con signo
	ld hl,0cfa1h		;b09f   ; [0xCFA1] = [0xCFA1 + 1]
	ex de,hl			;b0a2
	ld hl,0cfa1h		;b0a3   ; p1
	ld bc,00001h		;b0a6
	add hl,bc			;b0a9   ; 0xCFA1 + 1
	ld a,(hl)			;b0aa
	ld (de),a			;b0ab
	ld hl,0cfa1h		;b0ac   ; [0xCFA1 + 1] = 0
	ld bc,00001h		;b0af
	add hl,bc			;b0b2   ; 0xCFA1 + 1
	ex de,hl			;b0b3
	ld a,000h		;b0b4
	ld (de),a			;b0b6
	ld hl,(0cfa1h)		;b0b7   ; si p1 > 127...
	ex de,hl			;b0ba
	ld hl,0007fh		;b0bb
	xor a			;b0be
	sbc hl,de		;b0bf
	jp nc,L_B0CE		;b0c1   ; si no, a 0xB0CE
	ld hl,(0cfa1h)		;b0c4   ; p1 = p1 + 0xFF01
	ld bc,0ff01h		;b0c7
	add hl,bc			;b0ca
	ld (0cfa1h),hl		;b0cb   ; p1
L_B0CE:
	ld hl,0cfa3h		;b0ce   ; [0xCFA3] = [0xCFA3 + 1]
	ex de,hl			;b0d1
	ld hl,0cfa3h		;b0d2   ; p2
	ld bc,00001h		;b0d5
	add hl,bc			;b0d8   ; 0xCFA3 + 1
	ld a,(hl)			;b0d9
	ld (de),a			;b0da
	ld hl,0cfa3h		;b0db   ; [0xCFA3 + 1] = 0
	ld bc,00001h		;b0de
	add hl,bc			;b0e1   ; 0xCFA3 + 1
	ex de,hl			;b0e2
	ld a,000h		;b0e3
	ld (de),a			;b0e5
	ld hl,(0cfa3h)		;b0e6   ; si p2 > 127...
	ex de,hl			;b0e9
	ld hl,0007fh		;b0ea
	xor a			;b0ed
	sbc hl,de		;b0ee
	jp nc,L_B0FD		;b0f0   ; si no, a 0xB0FD
	ld hl,(0cfa3h)		;b0f3   ; p2 = p2 + 0xFF01
	ld bc,0ff01h		;b0f6
	add hl,bc			;b0f9
	ld (0cfa3h),hl		;b0fa   ; p2
L_B0FD:
	ret			;b0fd
mandos_del_suelo:		; Los que corresponden a la ficha, si es asfalto
	ld hl,(0fc5fh)		;b0fe   ; p1 = [suelos + ficha].b
	ld bc,(0fd05h)		;b101   ; ficha
	add hl,bc			;b105   ; suelos + ficha
	ld l,(hl)			;b106
	ld h,000h		;b107
	ld (0cfa1h),hl		;b109   ; p1
	ld hl,(0cfa1h)		;b10c   ; si p1 & 15 > 10...
	ld bc,0000fh		;b10f
	ld a,b			;b112
	and h			;b113
	ld h,a			;b114
	ld a,c			;b115
	and l			;b116   ; p1 & 15
	ld l,a			;b117
	ex de,hl			;b118
	ld hl,0000ah		;b119
	xor a			;b11c
	sbc hl,de		;b11d
	jp nc,L_B128		;b11f   ; si no, a 0xB128
	ld hl,00000h		;b122   ; p1 = 0
	ld (0cfa1h),hl		;b125   ; p1
L_B128:
	ld a,(0cfa1h)		;b128   ; mandos = p1
	ld (0fcafh),a		;b12b   ; mandos
	ret			;b12e
pisa_el_suelo:		; Hierba, y se frena; una valla o una bala de paja, y se cae
	ld hl,(0fcb3h)		;b12f   ; mira_x = x
	ld (0cfcfh),hl		;b132   ; mira x
	ld hl,(0fcb5h)		;b135   ; mira_y = y
	ld (0cfd1h),hl		;b138   ; mira y
	call ficha_de_un_punto		;b13b
	ld hl,(0cfa5h)		;b13e   ; ficha = [p3].b
	ld l,(hl)			;b141
	ld h,000h		;b142
	ld (0fd05h),hl		;b144   ; ficha
	ld hl,(0fd05h)		;b147   ; p1 = [ficha + suelos].b
	ld bc,(0fc5fh)		;b14a   ; suelos
	add hl,bc			;b14e   ; ficha + suelos
	ld l,(hl)			;b14f
	ld h,000h		;b150
	ld (0cfa1h),hl		;b152   ; p1
	ld hl,(0cfa1h)		;b155   ; si p1 & 15 <= 10...
	ld bc,0000fh		;b158
	ld a,b			;b15b
	and h			;b15c
	ld h,a			;b15d
	ld a,c			;b15e
	and l			;b15f   ; p1 & 15
	ld l,a			;b160
	ex de,hl			;b161
	ld hl,0000ah		;b162
	xor a			;b165
	sbc hl,de		;b166
	jp c,L_B16C		;b168   ; si no, a 0xB16C
	ret			;b16b
L_B16C:
	ld hl,(0cfa1h)		;b16c   ; si p1 = 13...
	ex de,hl			;b16f
	ld hl,0000dh		;b170
	xor a			;b173
	sbc hl,de		;b174
	jp nz,L_B17C		;b176   ; si no, a 0xB17C
	jp hierba		;b179
L_B17C:
	call saca_x_y		;b17c
	ld hl,(0cfa1h)		;b17f   ; si p1 = 11...
	ex de,hl			;b182
	ld hl,0000bh		;b183
	xor a			;b186
	sbc hl,de		;b187
	jp nz,L_B18F		;b189   ; si no, a 0xB18F
	jp cae_o_para		;b18c
L_B18F:
	jp choca_con_algo		;b18f
caen_las_dos:		; Una de cada once veces, tira tambien a la otra
	ld hl,(0cfa5h)		;b192   ; [p3 * 19 + motos] = 9
	ld bc,00013h		;b195
	call v_multiplica		;b198   ; p3 * 19
	ld bc,(0fc51h)		;b19b   ; motos
	add hl,bc			;b19f   ; p3 * 19 + motos
	ex de,hl			;b1a0
	ld a,009h		;b1a1
	ld (de),a			;b1a3
choca_con_algo:		; Por encima de 1.200, la moto queda rota
	ld hl,(0fcf1h)		;b1a4   ; si empuje_x + empuje_y > 1200...
	ld bc,(0fcf3h)		;b1a7   ; empuje y
	add hl,bc			;b1ab   ; empuje_x + empuje_y
	ex de,hl			;b1ac
	ld hl,004b0h		;b1ad
	xor a			;b1b0
	sbc hl,de		;b1b1
	jp nc,cae_o_para		;b1b3   ; si no, a cae_o_para
	ld hl,(0fca9h)		;b1b6   ; [moto] = 2
	ex de,hl			;b1b9
	ld a,002h		;b1ba   ; 2: explota
	ld (de),a			;b1bc
	ld hl,(0fca7h)		;b1bd   ; p1 = n
	ld (0cfa1h),hl		;b1c0   ; p1
	call rota_la_mia		;b1c3
	jp suena_explosion		;b1c6
cae_o_para:		; Por encima de 600, se cae; si no, se para
	ld hl,(0fcf1h)		;b1c9   ; si empuje_x + empuje_y > 600...
	ld bc,(0fcf3h)		;b1cc   ; empuje y
	add hl,bc			;b1d0   ; empuje_x + empuje_y
	ex de,hl			;b1d1
	ld hl,00258h		;b1d2
	xor a			;b1d5
	sbc hl,de		;b1d6
	jp nc,L_B20B		;b1d8   ; si no, a 0xB20B
	ld hl,(0fca9h)		;b1db   ; [moto] = 9
	ex de,hl			;b1de
	ld a,009h		;b1df   ; 9: al suelo
	ld (de),a			;b1e1
	ld hl,00000h		;b1e2   ; gas_x = 0
	ld (0fcb9h),hl		;b1e5   ; gas x
	ld hl,00000h		;b1e8   ; vel_x = 0
	ld (0fcb7h),hl		;b1eb   ; vel x
	ld hl,00000h		;b1ee   ; gas_y = 0
	ld (0fcbdh),hl		;b1f1   ; gas y
	ld hl,00000h		;b1f4   ; vel_y = 0
	ld (0fcbbh),hl		;b1f7   ; vel y
	ld a,(0fca7h)		;b1fa   ; si la_mia = n...
	ld e,a			;b1fd
	ld a,(0fc8fh)		;b1fe   ; la mia
	cp e			;b201
	jp nz,L_B20B		;b202   ; si no, a 0xB20B
	call velocidad_sin_signo		;b205
	jp suena_caida		;b208
L_B20B:
	ld hl,00000h		;b20b   ; vel_x = 0
	ld (0fcb7h),hl		;b20e   ; vel x
	ld hl,00000h		;b211   ; vel_y = 0
	ld (0fcbbh),hl		;b214   ; vel y
	ld hl,00000h		;b217   ; gas_x = 0
	ld (0fcb9h),hl		;b21a   ; gas x
	ld hl,00000h		;b21d   ; gas_y = 0
	ld (0fcbdh),hl		;b220   ; gas y
	jp saca_x_y		;b223
rota_la_mia:
	ld a,(0cfa1h)		;b226   ; si la_mia = p1...
	ld e,a			;b229
	ld a,(0fc8fh)		;b22a   ; la mia
	cp e			;b22d
	jp nz,L_B240		;b22e   ; si no, a 0xB240
	ld hl,00006h		;b231   ; p1 = 6
	ld (0cfa1h),hl		;b234   ; p1
	ld hl,0000ch		;b237   ; espera_del_suceso = 12
	ld (0fca5h),hl		;b23a   ; espera del suceso
	jp pon_suceso		;b23d
L_B240:
	ret			;b240
hierba:
	ld hl,(0fcf1h)		;b241   ; si empuje_x + empuje_y > 500...
	ld bc,(0fcf3h)		;b244   ; empuje y
	add hl,bc			;b248   ; empuje_x + empuje_y
	ex de,hl			;b249
	ld hl,001f4h		;b24a
	xor a			;b24d
	sbc hl,de		;b24e
	jp nc,L_B25A		;b250   ; si no, a 0xB25A
	call roza_x		;b253
	call roza_y		;b256
	ret			;b259
L_B25A:
	ret			;b25a
suena_caida:
	ld hl,00001h		;b25b   ; p1 = 1
	ld (0cfa1h),hl		;b25e   ; p1
	ld hl,(0fc69h)		;b261   ; p2 = efecto_caida
	ld (0cfa3h),hl		;b264   ; p2
	jp suena_y_calla_motor		;b267
suena_explosion:
	ld hl,00002h		;b26a   ; p1 = 2
	ld (0cfa1h),hl		;b26d   ; p1
	ld hl,(0fc6bh)		;b270   ; p2 = efecto_rota
	ld (0cfa3h),hl		;b273   ; p2
	jp suena_y_calla_motor		;b276
suena_parada:
	ld hl,00001h		;b279   ; p1 = 1
	ld (0cfa1h),hl		;b27c   ; p1
	ld hl,(0fc6fh)		;b27f   ; p2 = efecto_parada
	ld (0cfa3h),hl		;b282   ; p2
	jp suena_y_calla_motor		;b285
suena_derrape:
	ld hl,00003h		;b288   ; p1 = 3
	ld (0cfa1h),hl		;b28b   ; p1
	ld hl,(0fc6dh)		;b28e   ; p2 = efecto_derrape
	ld (0cfa3h),hl		;b291   ; p2
	jp suena_ya		;b294
suena_y_calla_motor:
	ld a,(0fca7h)		;b297   ; si la_mia = n...
	ld e,a			;b29a
	ld a,(0fc8fh)		;b29b   ; la mia
	cp e			;b29e
	jp nz,suena_ya		;b29f   ; si no, a suena_ya
	call motor_parado		;b2a2
suena_ya:
	call v_efecto		;b2a5   ; p1 = lo que dura cada paso, p2 = los datos
	ret			;b2a8
mueve_caida:		; La explosion (estados 2 a 8) o la moto en el suelo (9 a 15), que luego sigue
	ld a,(0fca7h)		;b2a9   ; si la_mia = n...
	ld e,a			;b2ac
	ld a,(0fc8fh)		;b2ad   ; la mia
	cp e			;b2b0
	jp nz,L_B2C4		;b2b1   ; si no, a 0xB2C4
	ld hl,(0fcadh)		;b2b4   ; si estado <> 1...
	ex de,hl			;b2b7
	ld hl,00001h		;b2b8   ; 1: corriendo
	xor a			;b2bb
	sbc hl,de		;b2bc
	jp z,L_B2C4		;b2be   ; si no, a 0xB2C4
	call v_calla_motor		;b2c1   ; el canal C, a cero
L_B2C4:
	ld hl,(0fcadh)		;b2c4   ; si estado = 8...
	ex de,hl			;b2c7
	ld hl,00008h		;b2c8   ; 8: se acabo la explosion
	xor a			;b2cb
	sbc hl,de		;b2cc
	jp nz,L_B2D4		;b2ce   ; si no, a 0xB2D4
	jp rota		;b2d1
L_B2D4:
	ld hl,(0fca9h)		;b2d4   ; [moto] = estado + 1
	ex de,hl			;b2d7
	ld a,(0fcadh)		;b2d8   ; estado
	ld c,001h		;b2db
	add a,c			;b2dd
	ld (de),a			;b2de
	ld hl,(0fcadh)		;b2df   ; si estado > 15...
	ex de,hl			;b2e2
	ld hl,0000fh		;b2e3   ; 15: ya se levanta
	xor a			;b2e6
	sbc hl,de		;b2e7
	jp nc,L_B2FF		;b2e9   ; si no, a 0xB2FF
	ld hl,(0fca9h)		;b2ec   ; [moto] = 1
	ex de,hl			;b2ef
	ld a,001h		;b2f0   ; 1: vuelve a correr
	ld (de),a			;b2f2
	ld a,(0fca7h)		;b2f3   ; si la_mia <> n...
	ld e,a			;b2f6
	ld a,(0fc8fh)		;b2f7   ; la mia
	cp e			;b2fa
	jp z,L_B2FF		;b2fb   ; si no, a 0xB2FF
	ret			;b2fe
L_B2FF:
	ld a,(0fc89h)		;b2ff   ; si mirando <> 0...
	or a			;b302
	jp z,L_B307		;b303   ; si no, a 0xB307
	ret			;b306
L_B307:
	ld hl,(0fca9h)		;b307   ; si [moto+dibujo] > 127...
	ld bc,0000dh		;b30a   ; su campo dibujo
	add hl,bc			;b30d   ; moto+dibujo
	ld a,(hl)			;b30e
	ld e,a			;b30f
	ld a,07fh		;b310
	cp e			;b312
	jp nc,L_B322		;b313   ; si no, a 0xB322
	ld hl,(0fca9h)		;b316   ; [moto+dibujo] = 132
	ld bc,0000dh		;b319   ; su campo dibujo
	add hl,bc			;b31c   ; moto+dibujo
	ex de,hl			;b31d
	ld a,084h		;b31e
	ld (de),a			;b320
	ret			;b321
L_B322:
	ld hl,(0fca9h)		;b322   ; [moto+dibujo] = 6
	ld bc,0000dh		;b325   ; su campo dibujo
	add hl,bc			;b328   ; moto+dibujo
	ex de,hl			;b329
	ld a,006h		;b32a
	ld (de),a			;b32c
	ret			;b32d
rota:
	ld hl,(0fcb3h)		;b32e   ; si x + 8 - camara_x > 80...
	ld bc,00008h		;b331
	add hl,bc			;b334   ; x + 8
	ld bc,(0fc97h)		;b335   ; camara x
	xor a			;b339
	sbc hl,bc		;b33a   ; x + 8 - camara_x
	ex de,hl			;b33c
	ld hl,00050h		;b33d
	xor a			;b340
	sbc hl,de		;b341
	jp nc,L_B349		;b343   ; si no, a 0xB349
	jp L_B362		;b346
L_B349:
	ld hl,(0fcb5h)		;b349   ; si y + 16 - camara_y <= 160...
	ld bc,00010h		;b34c
	add hl,bc			;b34f   ; y + 16
	ld bc,(0fc99h)		;b350   ; camara y
	xor a			;b354
	sbc hl,bc		;b355   ; y + 16 - camara_y
	ex de,hl			;b357
	ld hl,000a0h		;b358
	xor a			;b35b
	sbc hl,de		;b35c
	jp c,L_B362		;b35e   ; si no, a 0xB362
	ret			;b361
L_B362:
	ld hl,(0fca9h)		;b362   ; [moto] = 0
	ex de,hl			;b365
	ld a,000h		;b366   ; 0: la quita
	ld (de),a			;b368
	ret			;b369
datos_del_circuito:
	ld hl,(0fc79h)		;b36a   ; datos_circuito = [circuito + circuito + circuitos]
	ld bc,(0fc79h)		;b36d   ; circuito
	add hl,bc			;b371   ; circuito + circuito
	ld bc,(0fc55h)		;b372   ; circuitos
	add hl,bc			;b376   ; circuito + circuito + circuitos
	ld a,(hl)			;b377
	inc hl			;b378
	ld h,(hl)			;b379
	ld l,a			;b37a
	ld (0fd07h),hl		;b37b   ; datos circuito
	ld hl,(0fd07h)		;b37e   ; mapa_circuito = [datos_circuito]
	ld a,(hl)			;b381
	inc hl			;b382
	ld h,(hl)			;b383
	ld l,a			;b384
	ld (0fd09h),hl		;b385   ; mapa circuito
	ld hl,(0fd09h)		;b388   ; alto = [mapa_circuito].b
	ld l,(hl)			;b38b
	ld h,000h		;b38c
	ld (0fd0bh),hl		;b38e   ; alto
	ld hl,(0fd09h)		;b391   ; ancho = [mapa_circuito + 1].b
	ld bc,00001h		;b394
	add hl,bc			;b397   ; mapa_circuito + 1
	ld l,(hl)			;b398
	ld h,000h		;b399
	ld (0fcfdh),hl		;b39b   ; ancho
	ld hl,(0fd09h)		;b39e   ; salida_en_mapa = [mapa_circuito + 2]
	ld bc,00002h		;b3a1
	add hl,bc			;b3a4   ; mapa_circuito + 2
	ld a,(hl)			;b3a5
	inc hl			;b3a6
	ld h,(hl)			;b3a7
	ld l,a			;b3a8
	ld (0fd0dh),hl		;b3a9   ; salida en mapa
	ld hl,(0fd09h)		;b3ac   ; correccion_y = ([mapa_circuito + 4].b) * 16
	ld bc,00004h		;b3af
	add hl,bc			;b3b2   ; mapa_circuito + 4
	ld l,(hl)			;b3b3
	ld h,000h		;b3b4
	ld bc,00010h		;b3b6
	call v_multiplica		;b3b9
	ld (0fd0fh),hl		;b3bc   ; correccion y
	ld hl,(0fd07h)		;b3bf   ; vueltas = [datos_circuito + 4].b
	ld bc,00004h		;b3c2
	add hl,bc			;b3c5   ; datos_circuito + 4
	ld l,(hl)			;b3c6
	ld h,000h		;b3c7
	ld (0fc93h),hl		;b3c9   ; vueltas
	ld hl,(0fd0dh)		;b3cc   ; salida_y = (salida_en_mapa / ancho) * 16 - correccion_y + 24
	ld bc,(0fcfdh)		;b3cf   ; ancho
	call v_divide		;b3d3   ; salida_en_mapa / ancho
	ld bc,00010h		;b3d6
	call v_multiplica		;b3d9   ; (salida_en_mapa / ancho) * 16
	ld bc,(0fd0fh)		;b3dc   ; correccion y
	xor a			;b3e0
	sbc hl,bc		;b3e1   ; (salida_en_mapa / ancho) * 16 - correccion_y
	ld bc,00018h		;b3e3
	add hl,bc			;b3e6
	ld (0fc87h),hl		;b3e7   ; salida y
	ld hl,0c316h		;b3ea   ; salida_x = [resto].b * 8 + 32
	ld l,(hl)			;b3ed
	ld h,000h		;b3ee
	ld bc,00008h		;b3f0
	call v_multiplica		;b3f3   ; [resto].b * 8
	ld bc,00020h		;b3f6
	add hl,bc			;b3f9
	ld (0fc85h),hl		;b3fa   ; salida x
	ld hl,(0fd09h)		;b3fd   ; controles = [mapa_circuito - 4].b
	ld bc,00004h		;b400
	xor a			;b403
	sbc hl,bc		;b404   ; mapa_circuito - 4
	ld l,(hl)			;b406
	ld h,000h		;b407
	ld (0fc9dh),hl		;b409   ; controles
	ld hl,(0fc9dh)		;b40c   ; control = controles
	ld (0fc9bh),hl		;b40f   ; control
	ld hl,(0fd09h)		;b412   ; controles_dir = mapa_circuito - 4 - controles - controles
	ld bc,00004h		;b415
	xor a			;b418
	sbc hl,bc		;b419   ; mapa_circuito - 4
	ld bc,(0fc9dh)		;b41b   ; controles
	xor a			;b41f
	sbc hl,bc		;b420   ; mapa_circuito - 4 - controles
	ld bc,(0fc9dh)		;b422   ; controles
	xor a			;b426
	sbc hl,bc		;b427
	ld (0fcc9h),hl		;b429   ; controles dir
	ld hl,(0fc85h)		;b42c   ; meta_x = salida_x - 32
	ld bc,00020h		;b42f
	xor a			;b432
	sbc hl,bc		;b433
	ld (0fccfh),hl		;b435   ; meta x
	ld hl,(0fc87h)		;b438   ; meta_y = salida_y - 8
	ld bc,00008h		;b43b
	xor a			;b43e
	sbc hl,bc		;b43f
	ld (0fccdh),hl		;b441   ; meta y
ficha_de_la_moto:		; La del jugador, quieta en la salida y con todas las vueltas
	ld hl,(0fc51h)		;b444   ; [motos] = 1
	ex de,hl			;b447
	ld a,001h		;b448
	ld (de),a			;b44a
	ld hl,(0fc51h)		;b44b   ; [motos + 1].w = salida_x
	ld bc,00001h		;b44e
	add hl,bc			;b451   ; motos + 1
	ex de,hl			;b452
	ld hl,(0fc85h)		;b453   ; salida x
	call v_guarda_palabra		;b456
	ld hl,(0fc87h)		;b459   ; [motos + 1+2].w = salida_y
	call v_guarda_palabra		;b45c
	ld hl,00000h		;b45f   ; [motos + 1+2+2].w = 0
	call v_guarda_palabra		;b462
	ld hl,00000h		;b465   ; [motos + 1+2+2+2].w = 0
	call v_guarda_palabra		;b468
	ld hl,00000h		;b46b   ; [motos + 1+2+2+2+2].w = 0
	call v_guarda_palabra		;b46e
	ld hl,00000h		;b471   ; [motos + 1+2+2+2+2+2].w = 0
	call v_guarda_palabra		;b474
	ld hl,(0fc51h)		;b477   ; [motos + 13] = 4
	ld bc,0000dh		;b47a
	add hl,bc			;b47d   ; motos + 13
	ex de,hl			;b47e
	ld a,004h		;b47f
	ld (de),a			;b481
	inc de			;b482   ; [motos + 13+1] = 15
	ld a,00fh		;b483
	ld (de),a			;b485
	inc de			;b486   ; [motos + 13+1+1] = 0
	ld a,000h		;b487
	ld (de),a			;b489
	inc de			;b48a   ; [motos + 13+1+1+1] = 0
	ld a,000h		;b48b
	ld (de),a			;b48d
	inc de			;b48e   ; [motos + 13+1+1+1+1] = vueltas + 1
	ld a,(0fc93h)		;b48f   ; vueltas
	ld c,001h		;b492
	add a,c			;b494
	ld (de),a			;b495
	inc de			;b496   ; [motos + 13+1+1+1+1+1] = 0
	ld a,000h		;b497
	ld (de),a			;b499
	inc de			;b49a   ; [motos + 13+1+1+1+1+1+1] = 255
	ld a,0ffh		;b49b
	ld (de),a			;b49d
	ret			;b49e
menu_1:		; El principal
	call v_borra_pantalla		;b49f   ; blanco sobre negro, sin sprites y con los 768 caracteres en su sitio
menu_1_otra_vez:
	call v_menu_principal		;b4a2   ; el menu de entrada
	ld a,(0cfa1h)		;b4a5   ; si p1 = 0...
	ld e,a			;b4a8
	ld a,000h		;b4a9
	cp e			;b4ab
	jp nz,L_B4C1		;b4ac   ; si no, a 0xB4C1
	ld hl,00000h		;b4af   ; circuito = 0
	ld (0fc79h),hl		;b4b2   ; circuito
	ld hl,00005h		;b4b5   ; motos_quedan = 5
	ld (0fc83h),hl		;b4b8   ; motos quedan
	call v_puntos_a_cero		;b4bb   ; los doce corredores
	jp saca_teclas		;b4be
L_B4C1:
	ld a,(0cfa1h)		;b4c1   ; si p1 = 2...
	ld e,a			;b4c4
	ld a,002h		;b4c5
	cp e			;b4c7
	jp nz,saca_teclas		;b4c8   ; si no, a saca_teclas
	ld hl,(0cfa5h)		;b4cb   ; circuito = p3
	ld (0fc79h),hl		;b4ce   ; circuito
	ld hl,(0cfa7h)		;b4d1   ; motos_quedan = p4
	ld (0fc83h),hl		;b4d4   ; motos quedan
saca_teclas:
	ld hl,(0fc5bh)		;b4d7   ; p2 = teclas
	ld (0cfa3h),hl		;b4da   ; p2
	ld hl,(0cfa3h)		;b4dd   ; tecla_arriba = [p2].b
	ld l,(hl)			;b4e0
	ld h,000h		;b4e1
	ld (0fcd3h),hl		;b4e3   ; tecla arriba
	ld hl,(0cfa3h)		;b4e6   ; tecla_abajo = [p2 + 1].b
	ld bc,00001h		;b4e9
	add hl,bc			;b4ec   ; p2 + 1
	ld l,(hl)			;b4ed
	ld h,000h		;b4ee
	ld (0fcd7h),hl		;b4f0   ; tecla abajo
	ld hl,(0cfa3h)		;b4f3   ; tecla_izquierda = [p2 + 2].b
	ld bc,00002h		;b4f6
	add hl,bc			;b4f9   ; p2 + 2
	ld l,(hl)			;b4fa
	ld h,000h		;b4fb
	ld (0fcdbh),hl		;b4fd   ; tecla izquierda
	ld hl,(0cfa3h)		;b500   ; tecla_derecha = [p2 + 3].b
	ld bc,00003h		;b503
	add hl,bc			;b506   ; p2 + 3
	ld l,(hl)			;b507
	ld h,000h		;b508
	ld (0fcdfh),hl		;b50a   ; tecla derecha
	ld hl,(0cfa3h)		;b50d   ; tecla_freno = [p2 + 4].b
	ld bc,00004h		;b510
	add hl,bc			;b513   ; p2 + 4
	ld l,(hl)			;b514
	ld h,000h		;b515
	ld (0fce3h),hl		;b517   ; tecla freno
	ld hl,(0cfa3h)		;b51a   ; tecla_pausa = [p2 + 5].b
	ld bc,00005h		;b51d
	add hl,bc			;b520   ; p2 + 5
	ld l,(hl)			;b521
	ld h,000h		;b522
	ld (0fcabh),hl		;b524   ; tecla pausa
	ld hl,(0cfa3h)		;b527   ; tecla_abandonar = [p2 + 6].b
	ld bc,00006h		;b52a
	add hl,bc			;b52d   ; p2 + 6
	ld l,(hl)			;b52e
	ld h,000h		;b52f
	ld (0fc91h),hl		;b531   ; tecla abandonar
menu_2:		; El de la competicion
	call datos_del_circuito		;b534
	ld hl,00000h		;b537   ; circuito_montado = 0
	ld (0fd11h),hl		;b53a   ; circuito montado
	ld a,(0cfa1h)		;b53d   ; si p1 = 254...
	ld e,a			;b540
	ld a,0feh		;b541   ; 254: nadie ha tocado nada
	cp e			;b543
	jp nz,menu_2_otra_vez		;b544   ; si no, a menu_2_otra_vez
	call demostracion		;b547
	jp menu_1		;b54a
menu_2_otra_vez:
	ld hl,04e05h		;b54d   ; [0x4E05] = 1
	ex de,hl			;b550
	ld a,001h		;b551
	ld (de),a			;b553
	call v_menu_competicion		;b554   ; entre carrera y carrera
	call datos_del_circuito		;b557
	ld a,(0cfa1h)		;b55a   ; si p1 = 1...
	ld e,a			;b55d
	ld a,001h		;b55e
	cp e			;b560
	jp nz,elige_entrenamientos		;b561   ; si no, a elige_entrenamientos
	ld hl,00002h		;b564   ; modo = 2
	ld (0fc81h),hl		;b567   ; modo
	ld hl,(0fc51h)		;b56a   ; [motos] = 1
	ex de,hl			;b56d
	ld a,001h		;b56e
	ld (de),a			;b570
	call monta_si_falta		;b571   ; el circuito solo se monta una vez
	call tanda		;b574   ; entrenamientos, carrera, practica o demostracion, segun modo, mirando y solo_ver
	jp decorado_y_menu_2		;b577
elige_entrenamientos:
	ld a,(0cfa1h)		;b57a   ; si p1 = 2...
	ld e,a			;b57d
	ld a,002h		;b57e
	cp e			;b580
	jp nz,elige_clasificacion		;b581   ; si no, a elige_clasificacion
	jp monta_si_falta		;b584
elige_clasificacion:
	ld a,(0cfa1h)		;b587   ; si p1 = 3...
	ld e,a			;b58a
	ld a,003h		;b58b
	cp e			;b58d
	jp nz,elige_ver_circuito		;b58e   ; si no, a elige_ver_circuito
	ld hl,(0fc83h)		;b591   ; p3 = motos_quedan
	ld (0cfa5h),hl		;b594   ; p3
	ld hl,(0fc79h)		;b597   ; p4 = circuito
	ld (0cfa7h),hl		;b59a   ; p4
	call v_clasificacion_mundial		;b59d   ; la del campeonato: los cuatro primeros y, si el jugador va detras, su puesto
	call v_borra_pantalla		;b5a0   ; blanco sobre negro, sin sprites y con los 768 caracteres en su sitio
	jp decorado_y_menu_2		;b5a3
elige_ver_circuito:
	ld a,(0cfa1h)		;b5a6   ; si p1 = 4...
	ld e,a			;b5a9
	ld a,004h		;b5aa
	cp e			;b5ac
	jp nz,elige_demostracion		;b5ad   ; si no, a elige_demostracion
	call ver_circuito		;b5b0
	jp decorado_y_menu_2		;b5b3
elige_demostracion:
	ld a,(0cfa1h)		;b5b6   ; si p1 = 5...
	ld e,a			;b5b9
	ld a,005h		;b5ba
	cp e			;b5bc
	jp nz,L_B5C6		;b5bd   ; si no, a 0xB5C6
	call demostracion_y_menu		;b5c0
	jp menu_2_otra_vez		;b5c3
L_B5C6:
	jp menu_1_otra_vez		;b5c6
demostracion_y_menu:
	call demostracion		;b5c9
	jp decorado_menu		;b5cc
demostracion:
	ld hl,(0fd11h)		;b5cf   ; i = circuito_montado
	ld (0cfcdh),hl		;b5d2   ; i
	ld hl,00001h		;b5d5   ; mirando = 1
	ld (0fc89h),hl		;b5d8   ; mirando
	ld hl,00001h		;b5db   ; p_mirando = 1
	ld (0cfbbh),hl		;b5de   ; p mirando
	call monta_si_falta		;b5e1   ; el circuito solo se monta una vez
	ld hl,(0cfcdh)		;b5e4   ; circuito_montado = i
	ld (0fd11h),hl		;b5e7   ; circuito montado
	ld hl,(0fc85h)		;b5ea   ; p_salida_x = salida_x
	ld (0cfb7h),hl		;b5ed   ; p salida x
	ld hl,(0fc87h)		;b5f0   ; p_salida_y = salida_y
	ld (0cfb9h),hl		;b5f3   ; p salida y
	ld hl,00000h		;b5f6   ; modo = 0
	ld (0fc81h),hl		;b5f9   ; modo
	call v_tiempos_rivales		;b5fc   ; un tiempo para cada corredor: el que va mejor en el campeonato, sale delante
	call v_parrilla		;b5ff   ; ordena, coloca las motos y las ensena
	ld hl,(0cfa1h)		;b602   ; puesto = p1
	ld (0fc7dh),hl		;b605   ; puesto
	jp tanda		;b608
decorado_menu:
	ld hl,00009h		;b60b   ; p1 = 9
	ld (0cfa1h),hl		;b60e   ; p1
	call v_pinta_decorado		;b611   ; el decorado que diga p1
	ld a,016h		;b614   ; posicion = columna 0, fila 22
	ld e,a			;b616
	ld a,000h		;b617
	ld d,a			;b619
	ld (0c301h),de		;b61a   ; posicion
	call v_escribe_texto		;b61e   ; escribe "? DINAMIC SOFT. 1988"

; ----------------------------------------------------------------------
; DATOS texto_b621: Texto: ? DINAMIC SOFT. 1988
;   0xb621..0xb636  (21 bytes)
DATA_texto_b621:
	defb 03fh,020h,044h,049h,04eh,041h,04dh,049h,043h,020h,053h,04fh,046h,054h,02eh,020h,031h,039h,038h,038h,000h	; b621  ? DINAMIC SOFT. 1988.

; ======================================================================
; CODIGO 0xb636..0xb7cf  (409 bytes)
; ======================================================================


	ret			;b636
decorado_y_menu_2:
	call decorado_menu		;b637
	jp menu_2_otra_vez		;b63a
ver_circuito:
	ld hl,00000h		;b63d   ; circuito_montado = 0
	ld (0fd11h),hl		;b640   ; circuito montado
	ld hl,00001h		;b643   ; solo_ver = 1
	ld (0fc8bh),hl		;b646   ; solo ver
	ld hl,00000h		;b649   ; suceso = 0
	ld (0fca3h),hl		;b64c   ; suceso
	call monta_si_falta		;b64f   ; el circuito solo se monta una vez
	jp tanda		;b652
monta_si_falta:		; El circuito solo se monta una vez
	ld hl,(0fd11h)		;b655   ; si circuito_montado <> 0...
	ld a,h			;b658
	or l			;b659
	jp z,L_B65E		;b65a   ; si no, a 0xB65E
	ret			;b65d
L_B65E:
	ld hl,0e5a9h		;b65e   ; p1 = 0xE5A9
	ld (0cfa1h),hl		;b661   ; p1
	ld hl,0d009h		;b664   ; p2 = 0xD009
	ld (0cfa3h),hl		;b667   ; p2
	ld hl,(0fcfdh)		;b66a   ; p3 = ancho
	ld (0cfa5h),hl		;b66d   ; p3
	ld hl,(0fd0bh)		;b670   ; p4 = alto
	ld (0cfa7h),hl		;b673   ; p4
	ld hl,00004h		;b676   ; p5 = 4
	ld (0cfa9h),hl		;b679   ; p5
	ld hl,00003h		;b67c   ; p6 = 3
	ld (0cfabh),hl		;b67f   ; p6
	ld hl,(0fc85h)		;b682   ; p_x = salida_x
	ld (0cfc3h),hl		;b685   ; p x
	ld hl,(0fc87h)		;b688   ; p_y = salida_y
	ld (0cfc5h),hl		;b68b   ; p y
	call v_prepara_pista		;b68e   ; p1 mapa, p2 fichas, p3 ancho y p4 alto del mapa, p_x y p_y la salida
	ld hl,00001h		;b691   ; circuito_montado = 1
	ld (0fd11h),hl		;b694   ; circuito montado
	ld hl,(0fc79h)		;b697   ; p1 = circuito
	ld (0cfa1h),hl		;b69a   ; p1
	call v_monta_circuito		;b69d   ; p1 = el circuito
	ld hl,(0fc87h)		;b6a0   ; mira_y = salida_y - 72
	ld bc,00048h		;b6a3
	xor a			;b6a6
	sbc hl,bc		;b6a7
	ld (0cfd1h),hl		;b6a9   ; mira y
	ld hl,(0fc85h)		;b6ac   ; mira_x = salida_x - 8 - 8
	ld bc,00008h		;b6af
	xor a			;b6b2
	sbc hl,bc		;b6b3   ; salida_x - 8
	ld bc,00008h		;b6b5
	xor a			;b6b8
	sbc hl,bc		;b6b9
	ld (0cfcfh),hl		;b6bb   ; mira x
	call ficha_de_un_punto		;b6be
	ld hl,(0cfa5h)		;b6c1   ; [p3] = 17
	ex de,hl			;b6c4
	ld a,011h		;b6c5
	ld (de),a			;b6c7
	ld hl,(0cfa5h)		;b6c8   ; p3 = p3 + 7
	ld bc,00007h		;b6cb
	add hl,bc			;b6ce
	ld (0cfa5h),hl		;b6cf   ; p3
	ld hl,(0cfa5h)		;b6d2   ; [p3] = 16
	ex de,hl			;b6d5
	ld a,010h		;b6d6
	ld (de),a			;b6d8
	ld hl,(0fc89h)		;b6d9   ; si mirando <> 0...
	ex de,hl			;b6dc
	ld hl,00000h		;b6dd   ; 0: corre el jugador
	xor a			;b6e0
	sbc hl,de		;b6e1
	jp z,L_B6EE		;b6e3   ; si no, a 0xB6EE
	ld a,0c8h		;b6e6   ; espera(a=200)
	call v_espera		;b6e8
	jp L_B6F3		;b6eb
L_B6EE:
	ld a,000h		;b6ee   ; espera(a=0)
	call v_espera		;b6f0
L_B6F3:
	call v_borra_pantalla		;b6f3   ; blanco sobre negro, sin sprites y con los 768 caracteres en su sitio
	ret			;b6f6
segundos_a_cifras:
	ld hl,(0cfa1h)		;b6f7   ; p2 = p1 / 60
	ld bc,0003ch		;b6fa
	call v_divide		;b6fd
	ld (0cfa3h),hl		;b700   ; p2
	ld hl,0c316h		;b703   ; p3 = [resto].b
	ld l,(hl)			;b706
	ld h,000h		;b707
	ld (0cfa5h),hl		;b709   ; p3
	ld hl,(0cfa3h)		;b70c   ; decena_min = p2 / 10 + 48
	ld bc,0000ah		;b70f
	call v_divide		;b712   ; p2 / 10
	ld bc,00030h		;b715
	add hl,bc			;b718
	ld (0fd13h),hl		;b719   ; decena min
	ld hl,0c316h		;b71c   ; unidad_min = [resto].b + 48
	ld l,(hl)			;b71f
	ld h,000h		;b720
	ld bc,00030h		;b722
	add hl,bc			;b725
	ld (0fd15h),hl		;b726   ; unidad min
	ld hl,(0cfa5h)		;b729   ; decena_seg = p3 / 10 + 48
	ld bc,0000ah		;b72c
	call v_divide		;b72f   ; p3 / 10
	ld bc,00030h		;b732
	add hl,bc			;b735
	ld (0fd17h),hl		;b736   ; decena seg
	ld hl,0c316h		;b739   ; unidad_seg = [resto].b + 48
	ld l,(hl)			;b73c
	ld h,000h		;b73d
	ld bc,00030h		;b73f
	add hl,bc			;b742
	ld (0fd19h),hl		;b743   ; unidad seg
	ret			;b746
cifras_a_segundos:
	ld hl,(0fc5dh)		;b747   ; p1 = reloj
	ld (0cfa1h),hl		;b74a   ; p1
	ld hl,(0cfa1h)		;b74d   ; p2 = ([p1].b - 48) * 10
	ld l,(hl)			;b750
	ld h,000h		;b751
	ld bc,00030h		;b753
	xor a			;b756
	sbc hl,bc		;b757   ; [p1].b - 48
	ld bc,0000ah		;b759
	call v_multiplica		;b75c
	ld (0cfa3h),hl		;b75f   ; p2
	ld hl,(0cfa1h)		;b762   ; p3 = [p1 + 1].b - 48
	ld bc,00001h		;b765
	add hl,bc			;b768   ; p1 + 1
	ld l,(hl)			;b769
	ld h,000h		;b76a
	ld bc,00030h		;b76c
	xor a			;b76f
	sbc hl,bc		;b770
	ld (0cfa5h),hl		;b772   ; p3
	ld hl,(0cfa1h)		;b775   ; p4 = ([p1 + 3].b - 48) * 10
	ld bc,00003h		;b778
	add hl,bc			;b77b   ; p1 + 3
	ld l,(hl)			;b77c
	ld h,000h		;b77d
	ld bc,00030h		;b77f
	xor a			;b782
	sbc hl,bc		;b783   ; [p1 + 3].b - 48
	ld bc,0000ah		;b785
	call v_multiplica		;b788
	ld (0cfa7h),hl		;b78b   ; p4
	ld hl,(0cfa1h)		;b78e   ; p5 = [p1 + 4].b - 48
	ld bc,00004h		;b791
	add hl,bc			;b794   ; p1 + 4
	ld l,(hl)			;b795
	ld h,000h		;b796
	ld bc,00030h		;b798
	xor a			;b79b
	sbc hl,bc		;b79c
	ld (0cfa9h),hl		;b79e   ; p5
	ld hl,(0cfa3h)		;b7a1   ; segundos = (p2 + p3) * 60 + p4 + p5
	ld bc,(0cfa5h)		;b7a4   ; p3
	add hl,bc			;b7a8   ; p2 + p3
	ld bc,0003ch		;b7a9
	call v_multiplica		;b7ac   ; (p2 + p3) * 60
	ld bc,(0cfa7h)		;b7af   ; p4
	add hl,bc			;b7b3   ; (p2 + p3) * 60 + p4
	ld bc,(0cfa9h)		;b7b4   ; p5
	add hl,bc			;b7b8
	ld (0cfc7h),hl		;b7b9   ; segundos
	ret			;b7bc
escribe_tiempo_p1:
	call segundos_a_cifras		;b7bd
	ld a,(0fd13h)		;b7c0   ; escribe_letra(a=decena_min)
	call v_escribe_letra		;b7c3
	ld a,(0fd15h)		;b7c6   ; escribe_letra(a=unidad_min)
	call v_escribe_letra		;b7c9
	call v_escribe_texto		;b7cc   ; escribe ":"

; ----------------------------------------------------------------------
; DATOS texto_b7cf: Texto: :
;   0xb7cf..0xb7d1  (2 bytes)
DATA_texto_b7cf:
	defb 03ah,000h	; b7cf

; ======================================================================
; CODIGO 0xb7d1..0xb817  (70 bytes)
; ======================================================================


	ld a,(0fd17h)		;b7d1   ; escribe_letra(a=decena_seg)
	call v_escribe_letra		;b7d4
	ld a,(0fd19h)		;b7d7   ; escribe_letra(a=unidad_seg)
	call v_escribe_letra		;b7da
	ret			;b7dd
pon_suceso:		; Solo si es mas grave que el que hay
	ld a,(0cfa1h)		;b7de   ; si suceso < p1...
	ld e,a			;b7e1
	ld a,(0fca3h)		;b7e2   ; suceso
	cp e			;b7e5
	jp nc,L_B7F5		;b7e6   ; si no, a 0xB7F5
	ld hl,(0cfa1h)		;b7e9   ; suceso = p1
	ld (0fca3h),hl		;b7ec   ; suceso
	ld hl,(0fca5h)		;b7ef   ; cuenta = espera_del_suceso
	ld (0fcc5h),hl		;b7f2   ; cuenta
L_B7F5:
	ld hl,(0fc73h)		;b7f5   ; [reloj_en_marcha] = 0
	ex de,hl			;b7f8
	ld a,000h		;b7f9
	ld (de),a			;b7fb
	ret			;b7fc
escribe_tecla:
	ld hl,(0cfa1h)		;b7fd   ; escribe_letra(a=[p1 + letras_teclado], hl=p1 + letras_teclado, bc=letras_teclado)
	ld bc,(0fc59h)		;b800   ; letras teclado
	add hl,bc			;b804   ; p1 + letras_teclado
	ld a,(hl)			;b805
	call v_escribe_letra		;b806
	ret			;b809
borra_mensaje:
	ld a,001h		;b80a   ; posicion = columna 4, fila 1
	ld e,a			;b80c
	ld a,004h		;b80d
	ld d,a			;b80f
	ld (0c301h),de		;b810   ; posicion
	call v_escribe_texto		;b814   ; escribe "                 "

; ----------------------------------------------------------------------
; DATOS texto_b817: 17 espacios, para borrar
;   0xb817..0xb829  (18 bytes)
DATA_texto_b817:
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,000h	; b817                   .

; ======================================================================
; CODIGO 0xb829..0xb82a  (1 bytes)
; ======================================================================


	ret			;b829

; ----------------------------------------------------------------------
; DATOS resto_1: Un salto a 0x4D42 y relleno
;   0xb82a..0xb839  (15 bytes)
DATA_resto_1:
	defb 0c3h,042h,04dh	; b82a
	defb 0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; b82d  ............

; ----------------------------------------------------------------------
; DATOS sin_escribir_3: Relleno de memoria sin usar
;   0xb839..0xbf66  (1837 bytes)
DATA_sin_escribir_3:
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; b839  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; b849  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; b859  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; b869  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; b879  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; b889  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; b899  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; b8a9  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; b8b9  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; b8c9  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; b8d9  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; b8e9  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; b8f9  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; b909  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; b919  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; b929  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; b939  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; b949  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; b959  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; b969  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; b979  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,020h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; b989  ..... ..........
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; b999  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; b9a9  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0bfh,0ffh,000h,000h,000h	; b9b9  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; b9c9  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; b9d9  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; b9e9  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; b9f9  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; ba09  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; ba19  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; ba29  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; ba39  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; ba49  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; ba59  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; ba69  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; ba79  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; ba89  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; ba99  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; baa9  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bab9  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bac9  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bad9  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bae9  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; baf9  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bb09  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bb19  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bb29  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bb39  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bb49  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bb59  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bb69  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bb79  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bb89  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bb99  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bba9  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0efh,0ffh,000h,000h,000h	; bbb9  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bbc9  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bbd9  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bbe9  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bbf9  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bc09  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bc19  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bc29  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bc39  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bc49  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bc59  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bc69  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bc79  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bc89  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bc99  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bca9  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bcb9  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bcc9  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bcd9  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bce9  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bcf9  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bd09  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bd19  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bd29  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bd39  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bd49  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bd59  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bd69  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bd79  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bd89  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bd99  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bda9  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0bfh,0ffh,000h,000h,000h	; bdb9  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bdc9  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bdd9  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bde9  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bdf9  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; be09  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; be19  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; be29  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; be39  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; be49  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; be59  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; be69  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; be79  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; be89  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; be99  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bea9  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; beb9  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bec9  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bed9  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bee9  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bef9  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bf09  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bf19  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bf29  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bf39  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; bf49  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; bf59  .............

; ----------------------------------------------------------------------
; DATOS enlace_desarrollo: Un programa que recibe datos de otro ordenador por
;   los puertos 0 a 3 y vuelca registros. Lo llama el arranque de 0xCD60, que
;   el juego no usa
;   0xbf66..0xc0c3  (349 bytes)
DATA_enlace_desarrollo:
	defb 000h,000h,0c3h,0c8h,0bfh,0c3h,0afh,0bfh,0c3h,09dh,0bfh,016h,040h,0dbh,002h,0aah	; bf66  ............@...
	defb 00fh,038h,01ch,0dbh,000h,05fh,07ah,0d3h,002h,0eeh,081h,057h,07bh,0d6h,0b4h,0cah	; bf76  .8..._z....W{...
	defb 029h,0c0h,03dh,0cah,0aeh,0c0h,03dh,0cah,0bdh,0c0h,0feh,005h,0cah,09dh,0c0h,07ah	; bf86  ).=...=........z
	defb 032h,072h,0bfh,032h,0efh,0bfh,0c9h,021h,09ah,0c0h,0d1h,0afh,0edh,052h,028h,0f7h	; bf96  2r.2...!.....R(.
	defb 021h,071h,0bfh,022h,001h,000h,0ebh,0fbh,0e9h,0f5h,03eh,0ffh,0d3h,001h,0d3h,001h	; bfa6  !q."......>.....
	defb 00ch,0d3h,003h,0d3h,002h,03eh,03fh,0d3h,003h,03ch,032h,072h,0bfh,032h,0efh,0bfh	; bfb6  .....>?..<2r.2..
	defb 0f1h,0c9h,0cdh,0afh,0bfh,0f3h,022h,03fh,0c1h,0edh,073h,043h,0c1h,0e1h,022h,041h	; bfc6  ......"?..sC.."A
	defb 0c1h,031h,03fh,0c1h,0d5h,0c5h,0d9h,0e5h,0d5h,0c5h,0ddh,0e5h,0fdh,0e5h,0f5h,0edh	; bfd6  .1?.............
	defb 057h,067h,0edh,05fh,06fh,0e5h,008h,0f5h,016h,040h,0cdh,006h,0c1h,07bh,0feh,0b4h	; bfe6  Wg._o....@...{..
	defb 028h,02ch,0feh,0bah,0cah,060h,0c0h,0feh,0b8h,0cah,04ah,0c0h,0feh,0b9h,0cah,055h	; bff6  (,...`....J....U
	defb 0c0h,0feh,0b6h,0cah,0b7h,0c0h,0feh,0b5h,020h,0e0h,0cdh,006h,0c1h,063h,0cdh,006h	; c006  ........ ....c..
	defb 0c1h,06bh,022h,098h,0c0h,021h,000h,0cdh,022h,096h,0c0h,0c3h,076h,0c0h,0cdh,02fh	; c016  .k"..!.."...v../
	defb 0c0h,018h,0c7h,0cdh,02fh,0c0h,0c3h,095h,0bfh,0cdh,006h,0c1h,063h,0cdh,006h,0c1h	; c026  ..../.......c...
	defb 06bh,0cdh,006h,0c1h,043h,0cdh,006h,0c1h,04bh,0cdh,006h,0c1h,073h,023h,00bh,078h	; c036  k...C...K...s#.x
	defb 0b1h,020h,0f6h,0c9h,021h,02bh,0c1h,001h,01ah,000h,0cdh,0d3h,0c0h,018h,09bh,021h	; c046  . ..!+.........!
	defb 02bh,0c1h,001h,01ah,000h,0cdh,03fh,0c0h,018h,090h,0cdh,006h,0c1h,06bh,0cdh,006h	; c056  +.....?......k..
	defb 0c1h,063h,022h,096h,0c0h,0cdh,006h,0c1h,06bh,0cdh,006h,0c1h,063h,022h,098h,0c0h	; c066  .c".....k...c"..
	defb 07ah,032h,0efh,0bfh,032h,072h,0bfh,0f1h,008h,0e1h,07ch,0edh,047h,07dh,0edh,04fh	; c076  z2..2r....|.G}.O
	defb 0f1h,0fdh,0e1h,0ddh,0e1h,0c1h,0d1h,0e1h,0d9h,0c1h,0d1h,0e1h,0edh,07bh,043h,0c1h	; c086  .............{C.
	defb 0c3h,006h,008h,000h,0c3h,0cbh,0bfh,0cdh,0e4h,0c0h,07dh,0cdh,016h,0c1h,07ch,0cdh	; c096  ..........}...|.
	defb 016h,0c1h,0cdh,0f6h,0c0h,0c3h,095h,0bfh,0cdh,006h,0c1h,063h,0cdh,006h,0c1h,06bh	; c0a6  ...........c...k
	defb 0e9h,0cdh,0c3h,0c0h,0c3h,0f0h,0bfh,0cdh,0c3h,0c0h,0c3h,095h,0bfh	; c0b6  .............

; ----------------------------------------------------------------------
; DATOS enlace_desarrollo_2: Las rutinas de mandar y recibir un byte
;   0xc0c3..0xc125  (98 bytes)
DATA_enlace_desarrollo_2:
	defb 0cdh,006h,0c1h,063h,0cdh,006h,0c1h,06bh,0cdh,006h,0c1h,043h,0cdh,006h,0c1h,04bh	; c0c3  ...c...k...C...K
	defb 0cdh,0e4h,0c0h,07eh,0cdh,016h,0c1h,023h,00bh,078h,0b1h,020h,0f6h,0cdh,0f6h,0c0h	; c0d3  ...~...#.x. ....
	defb 0c9h,0dbh,002h,0aah,00fh,038h,0fah,03eh,0ffh,0d3h,001h,03ch,0d3h,001h,07ah,0eeh	; c0e3  .....8.>...<..z.
	defb 041h,057h,0c9h,03eh,0ffh,0d3h,001h,0d3h,001h,00dh,07ah,0eeh,040h,0d3h,002h,0eeh	; c0f3  AW.>......z.@...
	defb 080h,057h,0c9h,0dbh,002h,0aah,00fh,038h,0fah,0dbh,000h,05fh,07ah,0d3h,002h,0eeh	; c103  .W.....8..._z...
	defb 081h,057h,0c9h,0d3h,000h,07ah,0d3h,002h,0eeh,081h,057h,0dbh,002h,0aah,00fh,030h	; c113  .W...z....W....0
	defb 0fah,0c9h	; c123

; ----------------------------------------------------------------------
; DATOS version_vieja: Trozos de una version anterior del juego: la clave,
;   elegir mando, PRACTICAR... con las llamadas a otras direcciones. No los
;   usa nadie
;   0xc125..0xc300  (475 bytes)
DATA_version_vieja:
	defb 0c3h,026h,042h,0c0h,072h,0c0h,044h,000h,01fh,000h,044h,002h,092h,0deh,08bh,0f3h	; c125  .&B.r.D...D.....
	defb 0c0h,0f0h,0aeh,0f3h,0c8h,0fch,09bh,000h,097h,032h,0f6h,0f7h,097h,032h,0a9h,081h	; c135  .........2...2..
	defb 062h,0cdh,029h,0cbh,018h,0f7h,0f5h,0cdh,06ch,07dh,0f1h,01fh,01fh,01fh,01fh,0e6h	; c145  b.).....l}......
	defb 00fh,0a9h,04fh,0c9h,0a7h,0c8h,021h,018h,0c3h,085h,06fh,07eh,0d6h,030h,0feh,00ah	; c155  ..O...!...o~.0..
	defb 0d8h,0d6h,007h,0c9h,022h,001h,0c3h,0cdh,029h,0cbh,024h,024h,024h,022h,001h,0c3h	; c165  ...."...).$$$"..
	defb 0c3h,013h,0cbh,0feh,030h,038h,00ah,0feh,05bh,030h,006h,0feh,041h,0d0h,0feh,03ah	; c175  ....08..[0..A..:
	defb 0d8h,03eh,02ch,0c9h,0ddh,021h,000h,040h,03ah,09dh,08eh,0ddh,077h,000h,0ddh,023h	; c185  .>,..!.@:...w..#
	defb 03ah,0a5h,0cfh,0ddh,077h,000h,0ddh,023h,0afh,0cdh,031h,07eh,0ddh,077h,006h,0feh	; c195  :...w..#..1~.w..
	defb 005h,030h,00bh,0ddh,0cbh,0feh,0deh,006h,004h,0cdh,019h,07eh,018h,00fh,006h,003h	; c1a5  .0.........~....
	defb 0cdh,019h,07eh,0ddh,023h,03ah,010h,094h,0ddh,077h,000h,0ddh,023h,021h,000h,040h	; c1b5  ..~.#:...w..#!.@
	defb 0cdh,00dh,07eh,0ddh,077h,000h,021h,000h,040h,011h,05ch,074h,006h,00bh,0cdh,0f3h	; c1c5  ..~.w.!.@.\t....
	defb 07dh,023h,013h,010h,0f9h,0c9h,07eh,0cdh,000h,07eh,013h,01ah,0a7h,0c8h,07eh,01fh	; c1d5  }#....~..~....~.
	defb 01fh,01fh,01fh,0e5h,0e6h,00fh,04fh,01ah,021h,007h,04eh,085h,06fh,071h,0e1h,0c9h	; c1e5  ......O.!.N.oq..
	defb 006h,00ah,00eh,00ah,07eh,023h,0cdh,063h,07dh,010h,0f9h,0c9h,021h,050h,089h,07eh	; c1f5  ....~#.c}...!P.~
	defb 023h,0ddh,077h,000h,0ddh,023h,0cdh,045h,07eh,0ddh,077h,000h,0ddh,023h,010h,0efh	; c205  #.w..#.E~.w..#..
	defb 0c9h,03ah,044h,07eh,0e5h,0d5h,021h,05bh,089h,01eh,00bh,0beh,028h,005h,02bh,01dh	; c215  .:D~..![....(.+.
	defb 0f2h,038h,07eh,07bh,0d1h,0e1h,0c9h,000h,0e5h,0cdh,04ch,07eh,07eh,0e1h,0c9h,087h	; c225  .8~{......L~~...
	defb 087h,087h,087h,021h,010h,094h,085h,06fh,03eh,000h,08ch,067h,0c9h,0ddh,021h,007h	; c235  ...!...o>..g..!.
	defb 04eh,021h,010h,094h,011h,010h,000h,006h,00ch,07eh,0ddh,077h,000h,0ddh,023h,019h	; c245  N!.......~.w..#.
	defb 010h,0f7h,0ddh,021h,050h,089h,016h,00ch,01eh,000h,0cdh,083h,07eh,0ddh,077h,000h	; c255  ...!P.......~.w.
	defb 0ddh,023h,015h,020h,0f3h,0c9h,021h,012h,04eh,006h,00ch,00eh,0ffh,07eh,03ch,028h	; c265  .#. ..!.N....~<(
	defb 007h,03dh,0bbh,038h,003h,05fh,048h,00dh,02bh,010h,0f2h,021h,007h,04eh,009h,036h	; c275  .=.8._H.+..!.N.6
	defb 0ffh,079h,0c9h,016h,03bh,01eh,034h,03ah,04ah,074h,0a7h,028h,004h,016h,033h,01eh	; c285  .y..;.4:Jt.(..3.
	defb 03bh,021h,00dh,007h,07ah,0cdh,081h,07dh,054h,045h,043h,04ch,041h,044h,04fh,000h	; c295  ;!..z..}TECLADO.
	defb 021h,010h,004h,07bh,0cdh,081h,07dh,04ah,04fh,059h,053h,054h,049h,043h,04bh,000h	; c2a5  !..{..}JOYSTICK.
	defb 0c9h,021h,010h,094h,011h,010h,000h,006h,00ch,036h,000h,019h,010h,0fbh,0c9h,0afh	; c2b5  .!.......6......
	defb 032h,044h,07eh,03eh,02eh,032h,0b2h,05bh,03eh,00bh,0cdh,0aeh,092h,021h,004h,010h	; c2c5  2D~>.2.[>....!..
	defb 03eh,031h,0cdh,081h,07dh,050h,052h,041h,043h,054h,049h,043h,041h,052h,000h,021h	; c2d5  >1..}PRACTICAR.!
	defb 007h,00dh,03eh,032h,0cdh,081h,07dh,045h,04eh,054h,052h,045h,04eh,041h,04dh,049h	; c2e5  ..>2..}ENTRENAMI
	defb 045h,04eh,054h,04fh,053h,000h,021h,008h,011h,0cdh,0a5h	; c2f5  ENTOS.!....

; ----------------------------------------------------------------------
; DATOS letra_y_sitio: El color con que se escribe (0xF1, blanco sobre negro),
;   la fila y la columna
;   0xc300..0xc303  (3 bytes)
DATA_letra_y_sitio:
	defb 0f1h	; c300
	defb 000h,000h	; c301

; ----------------------------------------------------------------------
; DATOS filas_teclado: Las nueve filas del teclado y los dos mandos, 0 pulsado
;   0xc303..0xc30e  (11 bytes)
DATA_filas_teclado:
	defb 0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c303  ...........

; ----------------------------------------------------------------------
; DATOS tecla_y_letra: El numero de la ultima tecla y su letra
;   0xc30e..0xc310  (2 bytes)
DATA_tecla_y_letra:
	defb 027h,052h	; c30e

; ----------------------------------------------------------------------
; DATOS contador: Sube con cada interrupcion
;   0xc310..0xc313  (3 bytes)
DATA_contador:
	defb 000h,000h,000h	; c310

; ----------------------------------------------------------------------
; DATOS semilla: La del azar
;   0xc313..0xc315  (2 bytes)
DATA_semilla:
	defw 00000h	; c313

; ----------------------------------------------------------------------
; DATOS se_paso: 0xFF si la multiplicacion no cabe
;   0xc315..0xc316  (1 bytes)
DATA_se_paso:
	defb 000h	; c315

; ----------------------------------------------------------------------
; DATOS resto_division
;   0xc316..0xc318  (2 bytes)
DATA_resto_division:
	defw 00000h	; c316

; ----------------------------------------------------------------------
; DATOS letras_tecleadas: Lo que se teclea
;   0xc318..0xc340  (40 bytes)
DATA_letras_tecleadas:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c318  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c328  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c338  ........

; ----------------------------------------------------------------------
; DATOS letra_doble: 1: letras de doble alto
;   0xc340..0xc341  (1 bytes)
DATA_letra_doble:
	defb 000h	; c340

; ----------------------------------------------------------------------
; DATOS formato_numeros: Bits 0 y 1, que poner en los ceros de delante; bit 2,
;   solo dos cifras
;   0xc341..0xc342  (1 bytes)
DATA_formato_numeros:
	defb 000h	; c341

; ----------------------------------------------------------------------
; DATOS cuenta_del_reloj: En marcha, contador y tope
;   0xc342..0xc345  (3 bytes)
DATA_cuenta_del_reloj:
	defb 000h,000h,000h	; c342

; ----------------------------------------------------------------------
; DATOS tabulador
;   0xc345..0xc346  (1 bytes)
DATA_tabulador:
	defb 00ah	; c345

; ----------------------------------------------------------------------
; DATOS var_editor: Variables de la biblioteca
;   0xc346..0xc355  (15 bytes)
DATA_var_editor:
	defb 000h,000h,0c7h,000h,04fh,000h,0c7h,000h,04fh,020h,000h,000h,000h,000h,0ffh	; c346  ....O...O .....

; ----------------------------------------------------------------------
; DATOS repeticion: Lo que tarda en repetirse una tecla
;   0xc355..0xc35b  (6 bytes)
DATA_repeticion:
	defb 01eh,0ffh,002h,000h,000h,000h	; c355

; ----------------------------------------------------------------------
; DATOS registros_vdp: Los ocho registros: SCREEN 2, sprites de 16 x 16 y
;   todas las interrupciones
;   0xc35b..0xc363  (8 bytes)
DATA_registros_vdp:
	defb 002h,0e2h,006h,0ffh,003h,036h,007h,001h	; c35b  .....6..

; ----------------------------------------------------------------------
; DATOS sin_uso_c363: Dos bytes que no se leen
;   0xc363..0xc365  (2 bytes)
DATA_sin_uso_c363:
	defb 0bfh,01bh	; c363

; ----------------------------------------------------------------------
; DATOS letra_de_cada_tecla: Ocho por fila: la letra, o un numero menor de 32
;   0xc365..0xc3ad  (72 bytes)
DATA_letra_de_cada_tecla:
	defb 030h,031h,032h,033h,034h,035h,036h,037h	; c365  01234567
	defb 038h,039h,02dh,03dh,05ch,028h,029h,03ah	; c36d  89-=\():
	defb 02ch,03bh,02ch,026h,02fh,040h,041h,042h	; c375  ,;,&/@AB
	defb 043h,044h,045h,046h,047h,048h,049h,04ah	; c37d  CDEFGHIJ
	defb 04bh,04ch,04dh,04eh,04fh,050h,051h,052h	; c385  KLMNOPQR
	defb 053h,054h,055h,056h,057h,058h,059h,05ah	; c38d  STUVWXYZ
	defb 001h,002h,003h,004h,006h,031h,032h,033h	; c395  .....123
	defb 034h,035h,000h,009h,00ah,010h,00bh,00dh	; c39d  45......
	defb 020h,014h,015h,016h,010h,002h,001h,009h	; c3a5   .......

; ----------------------------------------------------------------------
; DATOS busca_ram: Ranura, subranura y pagina que se van probando
;   0xc3ad..0xc3b3  (6 bytes)
DATA_busca_ram:
	defb 000h,000h,000h,000h,000h,000h	; c3ad

; ----------------------------------------------------------------------
; DATOS texto_sin_ram: Insuficiente RAM!
;   0xc3b3..0xc3c6  (19 bytes)
DATA_texto_sin_ram:
	defb 00dh,049h,06eh,073h,075h,066h,069h,063h,069h,065h,06eh,074h,065h,020h,052h,041h,04dh,021h,0ffh	; c3b3  .Insuficiente RAM!.

; ----------------------------------------------------------------------
; DATOS pinta_puntos_vieja: Otra version de 0xC415. Solo lleva a ella el salto
;   0x4D39, que no usa nadie
;   0xc3c6..0xc415  (79 bytes)
DATA_pinta_puntos_vieja:
	defb 02ah,0a1h,0cfh,03ah,0a9h,0cfh,04fh,03ah,0abh,0cfh,047h,0cbh,004h,0cbh,004h,0cbh	; c3c6  *..:..O:..G.....
	defb 004h,07dh,0d6h,008h,06fh,0e6h,007h,0b4h,057h,0cbh,03dh,0cbh,03dh,0cbh,03dh,07dh	; c3d6  .}..o...W.=.=.=}
	defb 0f6h,040h,05fh,0c5h,062h,06bh,07ch,0f3h,0d3h,099h,07dh,0d3h,099h,0fbh,03eh,000h	; c3e6  .@_.bk|...}...>.
	defb 0d3h,098h,024h,07ch,0e6h,007h,020h,00ch,02ch,07ch,0d6h,008h,067h,0f3h,0d3h,099h	; c3f6  ..$|.. .,|..g...
	defb 07dh,0d3h,099h,0fbh,00dh,020h,0e7h,07ah,0c6h,008h,057h,0c1h,010h,0d5h,0c9h	; c406  }.... .z..W....

; ======================================================================
; CODIGO 0xc415..0xc4d9  (196 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; LA BIBLIOTECA
; Pantalla, teclado, numeros, texto y sonido. Usa los puertos del MSX a pelo: solo pide a la BIOS que ponga RAM en
; la pagina 1. Los colores son los del Spectrum, traducidos.
; ----------------------------------------------------------------------
pinta_puntos:		; p1 = linea y columna (en medios caracteres), p2 = de donde, p5 lineas, p6 bytes de ancho
	ld hl,(0cfa1h)		;c415   ; donde
	srl h		;c418   ; la columna, en caracteres
	ld de,(0cfa3h)		;c41a   ; de donde
	ld a,(0cfa9h)		;c41e   ; las lineas
	ld c,a			;c421
	ld a,(0cfabh)		;c422   ; los bytes de ancho
	ld b,a			;c425
	push de			;c426
	ld a,b			;c427
	exx			;c428   ; a los otros registros
	pop bc			;c429
	ld d,000h		;c42a   ; lo que hay entre una linea y otra
	ld e,a			;c42c
	exx			;c42d
	rlc h		;c42e   ; fila x 8
	rlc h		;c430
	rlc h		;c432   ; fila por ocho
	ld a,l			;c434   ; la linea dentro de la fila
	and 007h		;c435   ; las tres lineas bajas
	or h			;c437
	ld d,a			;c438   ; lo que avanza una fila
	srl l		;c439   ; la columna x 8
	srl l		;c43b
	srl l		;c43d
	ld a,l			;c43f   ; la columna
	or 040h		;c440   ; bit 6: para escribir
	ld e,a			;c442
L_C443:
	push bc			;c443   ; otra columna de bytes
	exx			;c444
	ld h,b			;c445   ; su primer byte
	ld l,c			;c446
	inc bc			;c447   ; el siguiente, para luego
	exx			;c448
	ld h,d			;c449   ; la direccion en el VDP
	ld l,e			;c44a
	ld a,h			;c44b
	di			;c44c
	out (099h),a		;c44d   ; parte baja
	ld a,l			;c44f
	out (099h),a		;c450   ; y alta
	ei			;c452
L_C453:
	exx			;c453   ; de arriba abajo
	ld a,(hl)			;c454   ; un byte
	out (098h),a		;c455   ; al VDP
	add hl,de			;c457   ; la linea siguiente
	exx			;c458
	inc h			;c459   ; el VDP avanza solo...
	ld a,h			;c45a
	and 007h		;c45b   ; cambia de caracter?
	jr nz,L_C46B		;c45d   ; hasta acabar el caracter
	inc l			;c45f   ; el caracter de debajo
	ld a,h			;c460
	sub 008h		;c461   ; ocho lineas atras
	ld h,a			;c463
	di			;c464   ; y otra vez la direccion
	out (099h),a		;c465   ; la direccion otra vez
	ld a,l			;c467
	out (099h),a		;c468   ; y su parte alta
	ei			;c46a
L_C46B:
	dec c			;c46b   ; quedan lineas
	jr nz,L_C453		;c46c
	ld a,d			;c46e   ; la columna de la derecha
	add a,008h		;c46f   ; otra columna
	ld d,a			;c471
	pop bc			;c472
	djnz L_C443		;c473
	ret			;c475
pinta_colores:		; p1 = donde, HL = los atributos, B filas y C columnas
	push hl			;c476
	push bc			;c477
	ld a,(0cfa2h)		;c478   ; la columna
	sla a		;c47b   ; x 8
	sla a		;c47d
	and 0f8h		;c47f   ; sin las tres lineas bajas
	ld d,a			;c481
	and a			;c482
	ld a,(0cfa1h)		;c483   ; la linea
	srl a		;c486   ; la fila
	srl a		;c488
	srl a		;c48a   ; entre ocho
	ld hl,00000h		;c48c   ; x 256
	jr z,L_C498		;c48f
L_C491:
	ld bc,00100h		;c491   ; 256 bytes por fila de caracteres
	add hl,bc			;c494
	dec a			;c495
	jr nz,L_C491		;c496
L_C498:
	ld c,d			;c498   ; mas la columna
	ld b,000h		;c499
	add hl,bc			;c49b   ; la columna
	ld bc,02000h		;c49c   ; la tabla de colores
	add hl,bc			;c49f   ; en la tabla
	ex de,hl			;c4a0
	ld ix,0c4d9h		;c4a1   ; de atributo a color
	pop bc			;c4a5
	pop hl			;c4a6
L_C4A7:
	ld a,c			;c4a7   ; las columnas
	push bc			;c4a8
	ld b,a			;c4a9
	push de			;c4aa
L_C4AB:
	push bc			;c4ab   ; un caracter
	ld a,(hl)			;c4ac   ; el atributo
	res 6,a		;c4ad   ; sin brillo
	ld (0c4b4h),a		;c4af   ; al indice del ld de 0xC4B2
	ld a,(ix+000h)		;c4b2   ; el color del MSX
	ld bc,00008h		;c4b5   ; sus ocho lineas
	push hl			;c4b8
	push de			;c4b9
	ld h,d			;c4ba
	ld l,e			;c4bb
	call llena_vram		;c4bc   ; a la tabla de colores
	pop de			;c4bf
	pop hl			;c4c0
	inc hl			;c4c1   ; el atributo siguiente
	inc de			;c4c2   ; y el caracter de la derecha
	inc de			;c4c3
	inc de			;c4c4
	inc de			;c4c5
	inc de			;c4c6
	inc de			;c4c7
	inc de			;c4c8
	inc de			;c4c9
	pop bc			;c4ca
	djnz L_C4AB		;c4cb
	pop de			;c4cd   ; la fila de debajo
	push hl			;c4ce
	ld hl,00100h		;c4cf   ; la fila de caracteres
	add hl,de			;c4d2
	ex de,hl			;c4d3
	pop hl			;c4d4
	pop bc			;c4d5
	djnz L_C4A7		;c4d6
	ret			;c4d8

; ----------------------------------------------------------------------
; DATOS colores_del_msx: De los 64 atributos del Spectrum sin brillo (y otra
;   vez con el) al color del MSX. La segunda mitad no se usa: 0xC4AD quita el
;   brillo
;   0xc4d9..0xc559  (128 bytes)
DATA_colores_del_msx:
	defb 011h,041h,081h,0d1h,021h,071h,0a1h,0e1h,014h,044h,084h,0d4h,024h,074h,0a4h,0e4h	; c4d9  .A..!q...D..$t..
	defb 018h,048h,088h,0d8h,028h,078h,0a8h,0e8h,01dh,04dh,08dh,0ddh,02dh,07dh,0adh,0edh	; c4e9  .H..(x...M..-}..
	defb 012h,042h,082h,0d2h,022h,072h,0a2h,0e2h,017h,047h,087h,0d7h,027h,077h,0a7h,0e7h	; c4f9  .B.."r...G..'w..
	defb 01ah,04ah,08ah,0dah,02ah,07ah,0aah,0eah,01eh,04eh,08eh,0deh,02eh,07eh,0aeh,0eeh	; c509  .J..*z...N...~..
	defb 011h,051h,091h,0d1h,031h,071h,0b1h,0f1h,015h,055h,095h,0d5h,035h,075h,0b5h,0f5h	; c519  .Q..1q...U..5u..
	defb 019h,059h,099h,0d9h,039h,079h,0b9h,0f9h,01dh,05dh,09dh,0ddh,03dh,07dh,0bdh,0fdh	; c529  .Y..9y...]..=}..
	defb 013h,053h,093h,0d3h,033h,073h,0b3h,0f3h,017h,057h,097h,0d7h,037h,077h,0b7h,0f7h	; c539  .S..3s...W..7w..
	defb 01bh,05bh,09bh,0dbh,03bh,07bh,0bbh,0fbh,01fh,05fh,09fh,0dfh,03fh,07fh,0bfh,0ffh	; c549  .[..;{..._..?...

; ======================================================================
; CODIGO 0xc559..0xc580  (39 bytes)
; ======================================================================


copia_a_vram:		; BC bytes de HL a la VRAM DE
	ld a,e			;c559   ; la direccion
	di			;c55a
	out (099h),a		;c55b   ; parte baja
	ld a,d			;c55d
	or 040h		;c55e
	out (099h),a		;c560   ; y alta
	ei			;c562
L_C563:
	ld a,(hl)			;c563   ; los bytes
	out (098h),a		;c564   ; al VDP
	inc hl			;c566
	dec bc			;c567
	ld a,b			;c568
	or c			;c569   ; quedan?
	jr nz,L_C563		;c56a
	ret			;c56c
apunta_vram:		; Prepara el VDP para escribir en p2
	ld hl,(0cfa3h)		;c56d   ; p2
	ld a,l			;c570
	di			;c571
	out (099h),a		;c572   ; parte baja
	ld a,h			;c574
	or 040h		;c575
	out (099h),a		;c577   ; y alta
	ei			;c579
byte_a_vram:		; p1, al VDP
	ld a,(0cfa1h)		;c57a   ; p1
	out (098h),a		;c57d   ; al VDP
	ret			;c57f

; ----------------------------------------------------------------------
; DATOS lee_vram_p2: Leer de la VRAM p2 a p1. No lo usa nadie
;   0xc580..0xc591  (17 bytes)
DATA_lee_vram_p2:
	defb 02ah,0a3h,0cfh,07dh,0f3h,0d3h,099h,07ch,0d3h,099h,0fbh,0dbh,098h,032h,0a1h,0cfh	; c580  *..}...|.....2..
	defb 0c9h	; c590

; ======================================================================
; CODIGO 0xc591..0xc7e8  (599 bytes)
; ======================================================================


arranque_maquina:		; RAM en la pagina 1, el VDP, los sprites y la interrupcion
	di			;c591
	in a,(099h)		;c592   ; apaga el aviso del VDP
	pop hl			;c594   ; la vuelta
	ld sp,0fdfdh		;c595   ; la pila, bajo la tabla de interrupciones
	push hl			;c598
	ld b,001h		;c599   ; la ranura de la pagina 1
	call ranura_de_pagina		;c59b   ; la que hay puesta
	ld (0c3adh),a		;c59e   ; la guarda
	ld a,040h		;c5a1   ; la pagina de 0x4000
	ld (0c3b1h),a		;c5a3
	call busca_ram_en		;c5a6   ; busca RAM en ella
	jp c,L_C67F		;c5a9   ; no hay
	ld a,(0c3b2h)		;c5ac   ; la ranura que vale
	ld (0c3aeh),a		;c5af
	ld hl,0c310h		;c5b2   ; el contador
	ld bc,00005h		;c5b5   ; seis bytes
	call borra_memoria		;c5b8   ; y la semilla, a cero
	call registros_del_vdp		;c5bb   ; los registros del VDP
	ld hl,05670h		;c5be   ; los nueve sprites de la moto
	ld de,03800h		;c5c1   ; patrones de los sprites
	ld bc,00120h		;c5c4   ; nueve por 32
	call copia_a_vram		;c5c7   ; a la VRAM
	ld b,009h		;c5ca   ; y nueve mas, de abajo arriba, desde el segundo. El noveno sale de lo que hay detras y no se usa
	ld hl,05690h		;c5cc   ; el segundo dibujo
	ld de,03920h		;c5cf   ; en el sitio 9
L_C5D2:
	push bc			;c5d2
	push hl			;c5d3
	push de			;c5d4
	ld bc,00007h		;c5d5   ; la ultima linea...
	add hl,bc			;c5d8
	ex de,hl			;c5d9   ; del cuarto de arriba a la izquierda
	inc bc			;c5da
	add hl,bc			;c5db
	ex de,hl			;c5dc
	ld b,008h		;c5dd   ; va al de abajo
	call escribir_en_vram		;c5df   ; ahi
L_C5E2:
	ld a,(hl)			;c5e2   ; hacia atras
	out (098h),a		;c5e3   ; al VDP
	dec hl			;c5e5
	djnz L_C5E2		;c5e6
	ld bc,00010h		;c5e8   ; y el de abajo, arriba
	add hl,bc			;c5eb
	pop de			;c5ec
	push de			;c5ed
	call escribir_en_vram		;c5ee   ; en su sitio
	ld b,008h		;c5f1
L_C5F3:
	ld a,(hl)			;c5f3   ; hacia atras
	out (098h),a		;c5f4   ; al VDP
	dec hl			;c5f6
	djnz L_C5F3		;c5f7
	ld bc,00010h		;c5f9   ; el cuarto siguiente
	add hl,bc			;c5fc
	ld bc,00018h		;c5fd   ; lo mismo con la mitad derecha
	pop de			;c600
	push de			;c601
	ex de,hl			;c602
	add hl,bc			;c603
	ex de,hl			;c604
	call escribir_en_vram		;c605   ; en su sitio
	ld b,008h		;c608
L_C60A:
	ld a,(hl)			;c60a
	out (098h),a		;c60b   ; al VDP
	dec hl			;c60d
	djnz L_C60A		;c60e
	ld bc,00010h		;c610   ; y el ultimo cuarto
	add hl,bc			;c613
	pop de			;c614
	push de			;c615
	ex de,hl			;c616
	add hl,bc			;c617
	ex de,hl			;c618
	call escribir_en_vram		;c619   ; en su sitio
	ld b,008h		;c61c
L_C61E:
	ld a,(hl)			;c61e
	out (098h),a		;c61f   ; al VDP
	dec hl			;c621
	djnz L_C61E		;c622
	pop de			;c624   ; el dibujo siguiente
	pop hl			;c625
	ld bc,00020h		;c626   ; 32 bytes por dibujo
	add hl,bc			;c629
	ex de,hl			;c62a
	add hl,bc			;c62b
	ex de,hl			;c62c
	pop bc			;c62d
	djnz L_C5D2		;c62e
	ld hl,08e43h		;c630   ; la moto en el suelo, sin la mascara
	ld de,03a00h		;c633   ; el sprite 16
	call escribir_en_vram		;c636   ; el patron 64
	ld b,002h		;c639   ; dos columnas
L_C63B:
	push hl			;c63b
	push bc			;c63c
	ld b,010h		;c63d   ; dieciseis lineas
L_C63F:
	ld a,(hl)			;c63f
	out (098h),a		;c640   ; al VDP
	ld de,00004h		;c642   ; cuatro bytes por linea
	add hl,de			;c645   ; a la linea de debajo
	djnz L_C63F		;c646
	pop bc			;c648
	pop hl			;c649
	inc hl			;c64a
	djnz L_C63B		;c64b
	ld hl,0fe00h		;c64d   ; la tabla de IM 2
	ld bc,000fdh		;c650   ; 257 veces 0xFD
L_C653:
	ld (hl),c			;c653   ; 0xFD
	inc hl			;c654
	djnz L_C653		;c655
	ld (hl),c			;c657
	ld a,0c3h		;c658   ; un jp...
	ld (0fdfdh),a		;c65a
	ld hl,interrupcion		;c65d   ; ...a la interrupcion, en 0xFDFD
	ld (0fdfeh),hl		;c660
	ld a,0feh		;c663   ; la tabla esta en 0xFE00
	ld i,a		;c665
	im 2		;c667   ; a partir de aqui, IM 2
	call sube_primer_trozo		;c669   ; solo la primera vez: sube los datos
	ld hl,borra_pantalla		;c66c   ; las siguientes...
	ld (0c66ah),hl		;c66f   ; ...borra la pantalla en su lugar
	ei			;c672
	ret			;c673
escribir_en_vram:		; Prepara el VDP para escribir en DE
	ld a,e			;c674
	di			;c675
	out (099h),a		;c676   ; parte baja
	ld a,d			;c678
	or 040h		;c679
	out (099h),a		;c67b   ; y alta
	ei			;c67d
	ret			;c67e
L_C67F:
	ld hl,0c3b3h		;c67f   ; no hay RAM: lo escribe
L_C682:
	ld a,(hl)			;c682
	cp 0ffh		;c683   ; el final
	jr z,L_C68D		;c685
	call 000a2h		;c687   ; BIOS CHPUT - Displays one character | letra a letra, con la BIOS
	inc hl			;c68a
	jr L_C682		;c68b
L_C68D:
	ld a,0ffh		;c68d   ; un buen rato
	call espera		;c68f   ; 255 tandas
	rst 0			;c692   ; y reinicia
ranura_de_pagina:		; A = la ranura de la pagina B, como la quiere la BIOS
	in a,(0a8h)		;c693   ; las cuatro ranuras
	inc b			;c695
	push bc			;c696
L_C697:
	dec b			;c697   ; dos bits por pagina
	jr z,L_C69E		;c698
	rrca			;c69a
	rrca			;c69b   ; la pagina siguiente
	jr L_C697		;c69c
L_C69E:
	and 003h		;c69e   ; la primaria
	ld e,a			;c6a0
	ld d,000h		;c6a1
	ld hl,0fcc1h		;c6a3   ; tiene subranuras?
	add hl,de			;c6a6   ; 0xFCC1 mas la ranura
	ld e,a			;c6a7
	ld a,(hl)			;c6a8
	and 080h		;c6a9   ; el bit 7 lo dice
	or e			;c6ab
	ld e,a			;c6ac
	inc hl			;c6ad
	inc hl			;c6ae
	inc hl			;c6af
	inc hl			;c6b0
	ld a,(hl)			;c6b1   ; la secundaria
	pop bc			;c6b2
L_C6B3:
	dec b			;c6b3   ; dos bits por pagina
	jr z,L_C6BA		;c6b4
	rrca			;c6b6
	rrca			;c6b7
	jr L_C6B3		;c6b8
L_C6BA:
	rlca			;c6ba
	rlca			;c6bb
	and 00ch		;c6bc   ; a los bits 2 y 3
	or e			;c6be   ; junta las dos
	ret			;c6bf
busca_ram_en:		; Prueba las ranuras en la pagina de 0xC3B1. Carry si no hay
	xor a			;c6c0   ; desde la 0
L_C6C1:
	ld (0c3afh),a		;c6c1
	ld e,a			;c6c4
	ld d,000h		;c6c5
	ld hl,0fcc1h		;c6c7   ; derrape
	add hl,de			;c6ca   ; 0xFCC1 mas la ranura
	bit 7,(hl)		;c6cb   ; con subranuras?
	jr nz,L_C6ED		;c6cd
	ld a,(0c3b1h)		;c6cf   ; la pagina
	ld h,a			;c6d2
	ld a,(0c3afh)		;c6d3   ; y la ranura
	ld (0c3b2h),a		;c6d6
	call 00024h		;c6d9   ; BIOS ENASLT - Switches to specified slot and page definitively | la pone
	call hay_ram		;c6dc   ; hay RAM?
	jr nz,L_C6E3		;c6df
	xor a			;c6e1
	ret			;c6e2
L_C6E3:
	ld a,(0c3afh)		;c6e3   ; la siguiente
	inc a			;c6e6
	cp 004h		;c6e7   ; cuatro
	jr c,L_C6C1		;c6e9
	scf			;c6eb   ; ninguna
	ret			;c6ec
L_C6ED:
	xor a			;c6ed   ; desde la subranura 0
L_C6EE:
	ld (0c3b0h),a		;c6ee   ; la que se prueba
	rlca			;c6f1
	rlca			;c6f2
	and 00ch		;c6f3
	set 7,a		;c6f5   ; bit 7: con subranura
	ld e,a			;c6f7
	ld a,(0c3afh)		;c6f8
	or e			;c6fb   ; con su primaria
	ld e,a			;c6fc
	ld a,(0c3b1h)		;c6fd
	ld h,a			;c700
	ld a,e			;c701
	ld (0c3b2h),a		;c702
	call 00024h		;c705   ; BIOS ENASLT - Switches to specified slot and page definitively | la pone
	call hay_ram		;c708   ; hay RAM?
	jr nz,L_C70F		;c70b
	xor a			;c70d
	ret			;c70e
L_C70F:
	ld a,(0c3b0h)		;c70f   ; la siguiente
	inc a			;c712
	cp 004h		;c713   ; cuatro
	jr c,L_C6EE		;c715
	jr L_C6E3		;c717
hay_ram:		; Z si 16 bytes se pueden cambiar. Los deja como estaban
	ld a,(0c3b1h)		;c719
	ld h,a			;c71c   ; el principio de la pagina
	ld l,000h		;c71d
	ld b,010h		;c71f   ; dieciseis bytes
L_C721:
	ld a,(hl)			;c721
	cpl			;c722   ; al reves
	ld (hl),a			;c723   ; lo cambia
	cp (hl)			;c724   ; se ha quedado?
	ret nz			;c725
	cpl			;c726   ; como estaba
	ld (hl),a			;c727   ; y lo devuelve
	inc hl			;c728
	djnz L_C721		;c729
	ret			;c72b
interrupcion:		; Cincuenta veces por segundo: contador, teclado y sonido
	di			;c72c
	push af			;c72d
	in a,(099h)		;c72e   ; la causa
	and a			;c730
	jp p,L_C751		;c731   ; no es del VDP: nada
	push bc			;c734
	push hl			;c735
	push de			;c736
	push ix		;c737
	push iy		;c739
	call nada_mas		;c73b   ; (no hace nada)
	call cuenta_pasos		;c73e   ; el contador
	call teclado_en_interrupcion		;c741   ; el teclado
	call ruido_motor		;c744   ; el motor
	call nada_mas		;c747   ; los efectos. 0xCC7E cambia el 0xC753 por 0xCCC5
	pop iy		;c74a
	pop ix		;c74c
	pop de			;c74e
	pop hl			;c74f
	pop bc			;c750
L_C751:
	pop af			;c751
	ei			;c752
nada_mas:		; Vuelve
	ret			;c753
cuenta_pasos:
	ld hl,(0c310h)		;c754   ; el contador
	inc hl			;c757
	ld (0c310h),hl		;c758   ; pasos
	ld hl,(0c313h)		;c75b   ; y la semilla del azar
	inc hl			;c75e
	ld (0c313h),hl		;c75f   ; semilla
	ret			;c762
borra_pantalla:		; Blanco sobre negro, sin sprites y con los 768 caracteres en su sitio
	call apaga_pantalla		;c763   ; apaga la pantalla
	ld hl,02000h		;c766   ; la tabla de colores
	ld bc,01800h		;c769   ; 32 x 24 caracteres
	ld a,0f1h		;c76c   ; blanco sobre negro
	ld (0c300h),a		;c76e   ; y asi se escribira
	call llena_vram		;c771   ; la pinta
	ld h,l			;c774   ; HL a cero
	ld (0c301h),hl		;c775   ; escribe desde arriba
	ld b,018h		;c778   ; B = 24: 6.144 bytes
	call llena_vram		;c77a   ; los dibujos, en blanco
	ld hl,01b00h		;c77d   ; los 32 sprites
	ld bc,00080h		;c780   ; cuatro bytes por sprite
	xor a			;c783
	call llena_vram		;c784   ; fuera
	ld hl,01800h		;c787   ; la tabla de nombres
	ld bc,00300h		;c78a   ; tres tercios
	xor a			;c78d
	call nombres_en_orden		;c78e   ; 0, 1, 2...
enciende_pantalla:
	ld hl,0c35ch		;c791   ; el registro 1
	set 6,(hl)		;c794   ; el bit de ver la pantalla
L_C796:
	ld b,(hl)			;c796   ; el registro 1
	ld c,001h		;c797
registro_vdp:		; B en el registro C
	ld a,b			;c799
	out (099h),a		;c79a   ; el valor
	ld a,c			;c79c
	or 080h		;c79d   ; bit 7: es un registro
	out (099h),a		;c79f
	ret			;c7a1
apaga_pantalla:
	ld hl,0c35ch		;c7a2   ; el registro 1
	res 6,(hl)		;c7a5   ; sin ver la pantalla
	jr L_C796		;c7a7
registros_del_vdp:		; Los ocho, del 7 al 0
	ld hl,0c362h		;c7a9   ; desde el ultimo
	ld c,007h		;c7ac
L_C7AE:
	ld b,(hl)			;c7ae
	call registro_vdp		;c7af   ; lo escribe
	dec hl			;c7b2
	dec c			;c7b3
	jp p,L_C7AE		;c7b4
	ret			;c7b7
llena_vram:		; BC veces A desde la VRAM HL
	ld e,a			;c7b8
	ld a,l			;c7b9
	di			;c7ba   ; la direccion
	out (099h),a		;c7bb   ; parte baja
	ld a,h			;c7bd
	or 040h		;c7be
	out (099h),a		;c7c0   ; y alta
	ei			;c7c2
L_C7C3:
	ld a,e			;c7c3   ; el byte
	out (098h),a		;c7c4   ; al VDP
	dec bc			;c7c6
	ld a,b			;c7c7
	or c			;c7c8
	jr nz,L_C7C3		;c7c9
	ret			;c7cb
nombres_en_orden:		; BC numeros seguidos desde A, en la VRAM HL
	ld e,a			;c7cc
	ld a,l			;c7cd   ; la direccion
	out (099h),a		;c7ce   ; parte baja
	ld a,h			;c7d0
	or 040h		;c7d1
	out (099h),a		;c7d3   ; y alta
L_C7D5:
	ld a,e			;c7d5   ; el numero
	out (098h),a		;c7d6   ; al VDP
	inc e			;c7d8   ; y el siguiente
	dec bc			;c7d9
	ld a,b			;c7da
	or c			;c7db
	jr nz,L_C7D5		;c7dc
	ret			;c7de
borra_memoria:		; BC + 1 bytes a cero desde HL
	ld (hl),000h		;c7df   ; el primero, y los demas se copian de el
	push hl			;c7e1
	pop de			;c7e2
	inc de			;c7e3
	dec bc			;c7e4
	ldir		;c7e5
	ret			;c7e7

; ----------------------------------------------------------------------
; DATOS suelto_c7e8: Volver los sprites a 8 x 8 y poner los colores de tinta y
;   papel por separado. No lo usa nadie
;   0xc7e8..0xc807  (31 bytes)
DATA_suelto_c7e8:
	defb 032h,062h,0c3h,047h,00eh,007h,018h,0a9h,047h,03ah,000h,0c3h,0e6h,0f0h,018h,00ah	; c7e8  2b.G....G:......
	defb 007h,007h,007h,007h,047h,03ah,000h,0c3h,0e6h,00fh,0b0h,032h,000h,0c3h,0c9h	; c7f8  ....G:.....2...

; ======================================================================
; CODIGO 0xc807..0xc905  (254 bytes)
; ======================================================================


lee_teclado:		; Sin que la interrupcion moleste
	di			;c807
	call lee_filas		;c808   ; las lee
	ei			;c80b
	ret			;c80c
lee_filas:		; Las nueve filas del teclado y los dos mandos
	ld hl,0c303h		;c80d   ; donde se guardan
	ld c,000h		;c810
L_C812:
	in a,(0aah)		;c812   ; el registro que elige la fila
	and 0f0h		;c814   ; sin tocar los otros bits
	add a,c			;c816
	out (0aah),a		;c817   ; la fila C
	in a,(0a9h)		;c819   ; sus ocho teclas
	ld (hl),a			;c81b   ; la guarda
	inc hl			;c81c
	inc c			;c81d
	ld a,c			;c81e
	cp 009h		;c81f   ; nueve
	jr c,L_C812		;c821
	ld bc,0af03h		;c823   ; mando del puerto 1
	call lee_mando		;c826   ; sus botones y su palanca
	ld bc,0df4ch		;c829   ; y el del puerto 2
lee_mando:		; Los seis bits de un mando, con los dos altos a 1
	ld a,00fh		;c82c   ; registro 15 del PSG
	out (0a0h),a		;c82e   ; elige el 15
	in a,(0a2h)		;c830
	and b			;c832   ; el puerto
	or c			;c833
	out (0a1h),a		;c834   ; que mando
	ld a,00eh		;c836   ; registro 14
	out (0a0h),a		;c838   ; elige el 14
	in a,(0a2h)		;c83a   ; la palanca y los botones
	or 0c0h		;c83c   ; los bits que sobran
	ld (hl),a			;c83e   ; lo guarda
	inc hl			;c83f
	ret			;c840
teclado_en_interrupcion:		; Lee el teclado y lleva la cuenta de la repeticion
	call lee_filas		;c841   ; todas las filas
	ld a,(0c30fh)		;c844   ; la letra de antes
	ld e,a			;c847
	push de			;c848
	call que_tecla		;c849   ; que hay ahora
	pop de			;c84c
	and a			;c84d
	jp L_C851		;c84e
L_C851:
	cp 0ffh		;c851   ; nada
	jr z,L_C85D		;c853
	cp e			;c855   ; la misma de antes?
	jr z,L_C871		;c856
L_C858:
	xor a			;c858   ; aun no se repite
	ld (0c356h),a		;c859   ; no hay tecla nueva
	ret			;c85c
L_C85D:
	xor a			;c85d   ; ninguna pulsada
	ld (0c359h),a		;c85e
	ld a,(0c355h)		;c861   ; la primera espera
	ld c,a			;c864
	ld a,(0c358h)		;c865
	inc a			;c868
	cp c			;c869
	jr c,L_C86D		;c86a
	ld a,c			;c86c
L_C86D:
	ld (0c358h),a		;c86d   ; lo que falta para repetir
	ret			;c870
L_C871:
	ld a,(0c359h)		;c871   ; se esta repitiendo?
	and a			;c874
	jr nz,L_C88B		;c875
	ld a,(0c358h)		;c877   ; le falta
	dec a			;c87a
	ld (0c358h),a		;c87b
	ret nz			;c87e
	inc a			;c87f   ; empieza a repetirse
	ld (0c359h),a		;c880   ; ya se repite
	ld a,(0c355h)		;c883   ; repeticion
	ld (0c358h),a		;c886
	jr L_C893		;c889
L_C88B:
	ld a,(0c35ah)		;c88b   ; la segunda espera
	dec a			;c88e
	ld (0c35ah),a		;c88f
	ret nz			;c892
L_C893:
	ld a,(0c357h)		;c893   ; otra vez
	ld (0c35ah),a		;c896   ; la espera corta
	jr L_C858		;c899
que_tecla:		; La primera tecla pulsada y su letra. 0xFF si no hay
	ld hl,0c303h		;c89b   ; las filas
	ld b,00bh		;c89e   ; once
L_C8A0:
	ld a,(hl)			;c8a0   ; alguna pulsada?
	cp 0ffh		;c8a1   ; ninguna en esta fila
	jr nz,L_C8AD		;c8a3
	inc hl			;c8a5
	djnz L_C8A0		;c8a6
	ld (0c30eh),a		;c8a8   ; tecla y letra
	jr L_C8C5		;c8ab
L_C8AD:
	ld c,0ffh		;c8ad   ; que bit
L_C8AF:
	inc c			;c8af
	rrca			;c8b0   ; el que este a cero
	jr c,L_C8AF		;c8b1
	ld a,00bh		;c8b3   ; la fila
	sub b			;c8b5
	rlca			;c8b6   ; x 8
	rlca			;c8b7
	rlca			;c8b8
	add a,c			;c8b9   ; mas el bit
	ld (0c30eh),a		;c8ba   ; el numero de tecla
	ld e,a			;c8bd
	ld d,000h		;c8be
	ld hl,0c365h		;c8c0   ; su letra
	add hl,de			;c8c3   ; en la tabla
	ld a,(hl)			;c8c4
L_C8C5:
	ld (0c30fh),a		;c8c5   ; la guarda
	ret			;c8c8
mira_tecla:		; Z si la tecla A esta pulsada
	ld l,a			;c8c9
	srl l		;c8ca   ; la fila: A / 8
	srl l		;c8cc
	srl l		;c8ce   ; entre ocho
	ld bc,0c303h		;c8d0   ; las filas leidas
	ld h,000h		;c8d3
	add hl,bc			;c8d5   ; en las filas leidas
	and 007h		;c8d6   ; el bit
	rlca			;c8d8
	rlca			;c8d9
	rlca			;c8da
	or 046h		;c8db   ; monta un bit n,(hl)...
	ld (0c8e1h),a		;c8dd   ; ...en la instruccion de abajo
	bit 0,(hl)		;c8e0   ; el bit lo pone 0xC8DD
	ret			;c8e2
tecla_pulsada:		; A y HL = 0 si esta pulsada; 0xFF si no
	call mira_tecla		;c8e3   ; la mira
	ld h,000h		;c8e6
	ld a,h			;c8e8
	jr z,L_C8EC		;c8e9
	dec a			;c8eb
L_C8EC:
	ld l,a			;c8ec
	ret			;c8ed
azar:		; HL y A al azar: la semilla mas R, por 105
	push de			;c8ee
	ld hl,(0c313h)		;c8ef   ; la semilla, que sube con cada interrupcion
	ld a,r		;c8f2   ; el contador de refresco del Z80
	add a,l			;c8f4
	ld l,a			;c8f5
	ld d,h			;c8f6   ; x 1
	ld e,l			;c8f7
	add hl,hl			;c8f8   ; x 4
	add hl,hl			;c8f9   ; x 2
	add hl,de			;c8fa   ; x 5
	add hl,hl			;c8fb   ; x 40
	add hl,hl			;c8fc
	add hl,hl			;c8fd   ; x 32
	add hl,de			;c8fe   ; x 41
	ld (0c313h),hl		;c8ff   ; para la proxima
	ld a,l			;c902
	pop de			;c903
	ret			;c904

; ----------------------------------------------------------------------
; DATOS azar_entre_p1_p2: La entrada con p1 y p2. No la usa nadie
;   0xc905..0xc90c  (7 bytes)
DATA_azar_entre_p1_p2:
	defb 0edh,05bh,0a1h,0cfh,02ah,0a3h,0cfh	; c905

; ======================================================================
; CODIGO 0xc90c..0xc93a  (46 bytes)
; ======================================================================


azar_entre:		; Un numero al azar entre DE y HL
	push de			;c90c
	xor a			;c90d
	sbc hl,de		;c90e   ; los que hay
	push hl			;c910
	pop bc			;c911
	ld hl,0ffffh		;c912   ; 65535 entre ellos
	call divide		;c915   ; cociente
	push hl			;c918
	call azar		;c919   ; un numero
	push hl			;c91c
	ld bc,(0c316h)		;c91d   ; resto
	and a			;c921
	add hl,bc			;c922   ; redondea
	pop hl			;c923
	jr nc,L_C929		;c924
	and a			;c926
	sbc hl,bc		;c927   ; sin redondear
L_C929:
	pop bc			;c929
	call divide		;c92a   ; cuantas veces cabe
	pop de			;c92d
	add hl,de			;c92e   ; mas el primero
	ld (0cfa1h),hl		;c92f   ; p1
	ret			;c932
guarda_palabra:		; HL en la direccion DE, y DE + 2
	ex de,hl			;c933
	ld (hl),e			;c934
	inc hl			;c935
	ld (hl),d			;c936   ; los dos bytes
	inc hl			;c937
	ex de,hl			;c938
	ret			;c939

; ----------------------------------------------------------------------
; DATOS lee_numero: Leer un numero del teclado, decimal o hexadecimal, y la
;   entrada de leer un texto. No las usa nadie
;   0xc93a..0xc9a3  (105 bytes)
DATA_lee_numero:
	defb 00eh,005h,03eh,030h,032h,0beh,0c9h,03eh,03ah,032h,0ebh,0c9h,0cdh,0a3h,0c9h,03eh	; c93a  ..>02..>:2.....>
	defb 020h,032h,0beh,0c9h,03eh,07fh,032h,0ebh,0c9h,0cdh,092h,0c9h,011h,000h,000h,037h	; c94a   2..>.2........7
	defb 028h,034h,001h,018h,0c3h,00ah,003h,0feh,00dh,028h,027h,0d6h,030h,038h,023h,0feh	; c95a  (4.......('.08#.
	defb 00ah,03fh,038h,01eh,0cbh,023h,0cbh,012h,038h,018h,06bh,062h,0cbh,023h,0cbh,012h	; c96a  .?8..#..8.kb.#..
	defb 038h,010h,0cbh,023h,0cbh,012h,038h,00ah,019h,038h,007h,05fh,016h,000h,019h,0ebh	; c97a  8..#..8..8._....
	defb 030h,0d3h,038h,002h,07ah,0a7h,0ebh,0c9h,0c8h,021h,018h,0c3h,041h,07eh,0feh,020h	; c98a  0.8.z....!..A~. 
	defb 0c0h,023h,010h,0f9h,0c9h,03ah,0a1h,0cfh,04fh	; c99a  .#...:..O

; ======================================================================
; CODIGO 0xc9a3..0xca66  (195 bytes)
; ======================================================================


lee_texto:		; Lee hasta C letras en 0xC318, con RETURN y borrar. C sale con las que hay
	ld b,c			;c9a3
	inc b			;c9a4
	ld a,0ffh		;c9a5
	ld (0c356h),a		;c9a7   ; aun no hay tecla nueva
	ld hl,0c318h		;c9aa   ; donde se guardan
L_C9AD:
	call cursor		;c9ad   ; el cursor
L_C9B0:
	ld a,(0c356h)		;c9b0   ; una tecla?
	and a			;c9b3
	jr nz,L_C9AD		;c9b4
	dec a			;c9b6
	ld (0c356h),a		;c9b7   ; la da por leida
	ld a,(0c30fh)		;c9ba   ; la letra
	cp 020h		;c9bd   ; de 32 en adelante, se escribe
	jr nc,L_C9EA		;c9bf
	cp 010h		;c9c1   ; 16: borrar
	jr z,L_C9D7		;c9c3
	cp 00dh		;c9c5   ; 13: RETURN
	jr nz,L_C9AD		;c9c7
	ld (hl),a			;c9c9   ; cierra el texto
	ld a,020h		;c9ca   ; borra el cursor
	call escribe_letra		;c9cc   ; un espacio
	call chasquido		;c9cf   ; un chasquido
	ld a,c			;c9d2   ; las escritas
	dec b			;c9d3
	sub b			;c9d4
	ld c,a			;c9d5
	ret			;c9d6
L_C9D7:
	ld a,b			;c9d7   ; queda algo que borrar?
	dec a			;c9d8
	cp c			;c9d9   ; hay alguna escrita?
	jr nc,L_C9FC		;c9da
	dec hl			;c9dc   ; una menos
	inc b			;c9dd
	ld a,020h		;c9de   ; borra el cursor
	call escribe_letra		;c9e0   ; lo escribe
	ld a,008h		;c9e3   ; y atras
	call escribe_letra		;c9e5   ; lo escribe
	jr L_C9F3		;c9e8
L_C9EA:
	cp 07fh		;c9ea   ; no es una letra
	jr nc,L_C9AD		;c9ec
	dec b			;c9ee   ; caben mas?
	jr z,L_C9FB		;c9ef
	ld (hl),a			;c9f1   ; la guarda
	inc hl			;c9f2
L_C9F3:
	call escribe_letra		;c9f3   ; la escribe
	call chasquido		;c9f6   ; un chasquido
	jr L_C9B0		;c9f9
L_C9FB:
	inc b			;c9fb   ; no caben
L_C9FC:
	ld a,(0c354h)		;c9fc   ; pita si se ha pedido
	and a			;c9ff
	ld a,007h		;ca00
	call nz,escribe_letra		;ca02   ; o calla
	jr L_C9B0		;ca05
cursor:		; Un cuadro que parpadea
	ld a,(0c310h)		;ca07   ; el contador
	and 008h		;ca0a   ; cada ocho interrupciones
	ld a,020h		;ca0c   ; hueco
	jr nz,L_CA12		;ca0e
	ld a,040h		;ca10   ; o la @, que es un cuadro
L_CA12:
	call escribe_letra		;ca12   ; lo escribe
	ld a,008h		;ca15   ; y vuelve atras
	jp escribe_letra		;ca17
multiplica:		; HL = HL x BC. 0xC315 dice si se ha pasado
	push de			;ca1a
	ex de,hl			;ca1b
	ld a,b			;ca1c
	ld b,010h		;ca1d
	ld hl,00000h		;ca1f   ; dieciseis bits
L_CA22:
	add hl,hl			;ca22   ; el doble
	rl c		;ca23   ; el multiplicador, por BC...
	rla			;ca25   ; ...y A
	jr nc,L_CA29		;ca26   ; si toca, suma
	add hl,de			;ca28
L_CA29:
	djnz L_CA22		;ca29
	pop de			;ca2b
apunta_si_se_pasa:
	ld a,0ffh		;ca2c   ; se ha pasado
	jr c,L_CA31		;ca2e
	inc a			;ca30
L_CA31:
	ld (0c315h),a		;ca31   ; se paso
	ret			;ca34
multiplica_8:		; A = A x C
	ld l,a			;ca35
	xor a			;ca36   ; desde cero
	ld b,008h		;ca37   ; ocho bits
L_CA39:
	add a,a			;ca39   ; el doble
	jr c,apunta_si_se_pasa		;ca3a
	rl c		;ca3c   ; si toca, suma
	jr nc,L_CA43		;ca3e
	add a,l			;ca40
	jr c,apunta_si_se_pasa		;ca41
L_CA43:
	djnz L_CA39		;ca43
	ret			;ca45
divide:		; HL = HL / BC; el resto, en 0xC316
	push de			;ca46
	ld de,00000h		;ca47   ; el cociente
	ex de,hl			;ca4a
	ld a,010h		;ca4b   ; dieciseis bits
L_CA4D:
	rl e		;ca4d   ; un bit al resto
	rl d		;ca4f
	adc hl,hl		;ca51   ; al resto
	sbc hl,bc		;ca53   ; cabe?
	jr nc,L_CA58		;ca55
	add hl,bc			;ca57   ; no: lo deja como estaba
L_CA58:
	ccf			;ca58   ; el bit del cociente
	dec a			;ca59
	jr nz,L_CA4D		;ca5a
	rl e		;ca5c
	rl d		;ca5e   ; el ultimo bit
	ld (0c316h),hl		;ca60   ; el resto
	ex de,hl			;ca63
	pop de			;ca64
	ret			;ca65

; ----------------------------------------------------------------------
; DATOS divide_8: Division de ocho bits. No la usa nadie
;   0xca66..0xca7b  (21 bytes)
DATA_divide_8:
	defb 06fh,0afh,006h,008h,0cbh,015h,08fh,099h,030h,001h,081h,03fh,010h,0f6h,0cbh,015h	; ca66  o.......0..?....
	defb 032h,016h,0c3h,07dh,0c9h	; ca76

; ======================================================================
; CODIGO 0xca7b..0xcb23  (168 bytes)
; ======================================================================


espera:		; A tandas de mil vueltas. Con A = 0, hasta que se pulse una tecla
	or a			;ca7b
	jr z,espera_tecla		;ca7c
espera_tandas:		; A tandas de mil vueltas
	ld b,a			;ca7e
L_CA7F:
	ld hl,003e8h		;ca7f   ; mil vueltas
L_CA82:
	dec hl			;ca82
	ld a,h			;ca83
	or l			;ca84   ; mil
	jr nz,L_CA82		;ca85
	djnz L_CA7F		;ca87
	ret			;ca89
espera_tecla:		; Espera a que no haya ninguna y luego a que se pulse una. A = su letra
	call tecla_ahora		;ca8a   ; mientras haya una pulsada
	cp 0ffh		;ca8d   ; ninguna?
	jr nz,espera_tecla		;ca8f
L_CA91:
	call tecla_ahora		;ca91   ; mientras no haya ninguna
	cp 0ffh		;ca94   ; ninguna?
	jr z,L_CA91		;ca96
	ret			;ca98
tecla_ahora:		; La que este pulsada, tras una espera corta
	ld a,001h		;ca99   ; mil vueltas
	call espera_tandas		;ca9b
	call lee_teclado		;ca9e   ; las filas
	jp que_tecla		;caa1
relleno_de_ceros:		; E = lo que se escribe en los ceros de delante: 0, nada o un espacio
	ld a,(0c341h)		;caa4   ; formato numeros
	ld c,a			;caa7
	and 003h		;caa8
	ld e,030h		;caaa   ; un 0
	cp 001h		;caac
	ret z			;caae
	ld e,0ffh		;caaf   ; nada
	ret c			;cab1
	ld e,020h		;cab2   ; un espacio
	ret			;cab4
si_negativo:		; HL sin signo, y escribe un -
	bit 7,c		;cab5   ; con signo?
	ret z			;cab7
	bit 7,h		;cab8   ; negativo?
	ret z			;caba
	ld a,h			;cabb
	cpl			;cabc
	ld h,a			;cabd   ; el complemento
	jr L_CAC6		;cabe
si_negativo_8:		; Lo mismo con un byte
	bit 7,c		;cac0   ; con signo?
	ret z			;cac2
	bit 7,l		;cac3   ; negativo?
	ret z			;cac5
L_CAC6:
	ld a,l			;cac6
	neg		;cac7   ; sin signo
	ld l,a			;cac9
	ld a,02dh		;caca   ; el menos
	jp escribe_letra		;cacc
escribe_byte:		; El numero A, con dos o tres cifras
	ld l,a			;cacf
	ld h,000h		;cad0
	call relleno_de_ceros		;cad2   ; que hacer con los ceros
	call si_negativo_8		;cad5   ; y con el signo
	jr L_CAEC		;cad8   ; desde las centenas
escribe_numero:		; El numero HL, con cinco cifras
	call relleno_de_ceros		;cada   ; que hacer con los ceros
	call si_negativo		;cadd   ; y con el signo
	ld bc,0d8f0h		;cae0   ; -10.000
	call escribe_cifra		;cae3   ; la escribe
escribe_4_cifras:		; Desde los millares
	ld bc,0fc18h		;cae6   ; -1.000
	call escribe_cifra		;cae9   ; la escribe
L_CAEC:
	ld a,(0c341h)		;caec   ; aqui entran los de un byte. Solo dos cifras?
	and 004h		;caef   ; el bit 2
	jr nz,L_CAF9		;caf1
	ld bc,0ff9ch		;caf3   ; -100
	call escribe_cifra		;caf6   ; la escribe
L_CAF9:
	ld bc,0fff6h		;caf9   ; -10
	call escribe_cifra		;cafc   ; la escribe
	ld a,l			;caff   ; las unidades
	jr L_CB0C		;cb00
escribe_cifra:		; Cuantas veces cabe -BC en HL
	xor a			;cb02
L_CB03:
	add hl,bc			;cb03   ; resta hasta pasarse
	inc a			;cb04
	jr c,L_CB03		;cb05
	sbc hl,bc		;cb07   ; devuelve la ultima
	dec a			;cb09
	jr z,L_CB0E		;cb0a   ; un cero: puede ser de los de delante
L_CB0C:
	ld e,030h		;cb0c   ; desde aqui, ceros de verdad
L_CB0E:
	add a,e			;cb0e
	ret m			;cb0f   ; nada que escribir
	jp escribe_letra		;cb10
escribe_texto:		; El texto que va detras del call, hasta un cero
	pop hl			;cb13   ; la vuelta apunta al texto
L_CB14:
	ld a,(hl)			;cb14   ; una letra
	inc hl			;cb15
	and a			;cb16
	jr z,L_CB1E		;cb17
	call escribe_letra		;cb19   ; la escribe
	jr L_CB14		;cb1c
L_CB1E:
	jp (hl)			;cb1e   ; sigue detras de el
pitido:
	ld a,007h		;cb1f   ; el 7
	jr $+8		;cb21

; ----------------------------------------------------------------------
; DATOS salto_de_linea: Escribir un 13 o un 9. No los usa nadie
;   0xcb23..0xcb29  (6 bytes)
DATA_salto_de_linea:
	defb 03eh,00dh,018h,002h,03eh,009h	; cb23

; ======================================================================
; CODIGO 0xcb29..0xcd45  (540 bytes)
; ======================================================================


escribe_letra:		; La letra A; el ; sale en azul
	cp 03bh		;cb29   ; el ; es la marca del jugador
	jr nz,escribe_sin_mirar		;cb2b
	ld a,(0c300h)		;cb2d   ; guarda el color
	push af			;cb30
	ld a,041h		;cb31   ; azul oscuro sobre negro
	ld (0c300h),a		;cb33   ; letra y sitio
	ld a,03bh		;cb36   ; la marca
	call escribe_sin_mirar		;cb38   ; y la escribe
	pop af			;cb3b
	ld (0c300h),a		;cb3c   ; letra y sitio
	ret			;cb3f
escribe_sin_mirar:		; 7 pita, 8 vuelve atras, 9 tabula y 13 baja de linea.
	push bc			;cb40
	push de			;cb41
	push hl			;cb42
	push af			;cb43
	cp 007h		;cb44   ; un pitido
	jp z,pita		;cb46
	ld hl,(0c301h)		;cb49   ; donde
	cp 00dh		;cb4c   ; salto de linea
	jp z,L_CC05		;cb4e
	cp 009h		;cb51   ; tabulador
	jr z,L_CB6B		;cb53
	cp 008h		;cb55   ; atras
	jr nz,L_CB77		;cb57
	ld a,h			;cb59
	and a			;cb5a
	jr z,L_CB61		;cb5b
	dec h			;cb5d   ; una columna
	jp L_CC0E		;cb5e
L_CB61:
	ld h,01fh		;cb61   ; al final de la fila anterior
	ld a,l			;cb63
	and a			;cb64
	jr z,L_CB68		;cb65
	dec l			;cb67
L_CB68:
	jp L_CC0E		;cb68
L_CB6B:
	ld a,(0c345h)		;cb6b   ; lo que salta
	add a,h			;cb6e
	cp 020h		;cb6f   ; cabe?
	jp nc,L_CC05		;cb71
	ld h,a			;cb74
	jr L_CB68		;cb75
L_CB77:
	cp 020h		;cb77   ; el espacio
	jr z,L_CB87		;cb79
	cp 061h		;cb7b   ; minusculas...
	jr c,L_CB85		;cb7d
	cp 07bh		;cb7f   ; hasta la z
	jr nc,L_CB85		;cb81
	res 5,a		;cb83   ; ...a mayusculas
L_CB85:
	sub 00bh		;cb85   ; las letras empiezan en el +
L_CB87:
	ld l,a			;cb87   ; ocho bytes por letra
	ld h,000h		;cb88
	add hl,hl			;cb8a
	add hl,hl			;cb8b
	add hl,hl			;cb8c   ; por ocho
	ld de,lccdbh		;cb8d   ; la letra del juego
	add hl,de			;cb90
	ex de,hl			;cb91
	ld a,(0c302h)		;cb92   ; la columna x 8
	rlca			;cb95
	rlca			;cb96
	rlca			;cb97
	ld l,a			;cb98   ; HL = donde va
	di			;cb99   ; la direccion en el VDP
	out (099h),a		;cb9a   ; parte baja
	ld a,(0c301h)		;cb9c   ; posicion
	or 040h		;cb9f
	ld h,a			;cba1
	out (099h),a		;cba2   ; y alta
	ei			;cba4
	ld a,(0c340h)		;cba5   ; letra doble?
	ld c,a			;cba8
	ld b,008h		;cba9   ; ocho lineas
L_CBAB:
	ld a,(de)			;cbab   ; una
	out (098h),a		;cbac   ; al VDP
	bit 0,c		;cbae   ; doble: cada linea, dos veces
	jr z,L_CBB5		;cbb0
	out (098h),a		;cbb2   ; repetida
	dec b			;cbb4
L_CBB5:
	inc de			;cbb5
	djnz L_CBAB		;cbb6
	bit 0,c		;cbb8
	jr z,L_CBD0		;cbba
	ld a,l			;cbbc   ; y sigue en el caracter de debajo
	di			;cbbd
	out (099h),a		;cbbe   ; parte baja
	ld a,h			;cbc0
	inc a			;cbc1
	out (099h),a		;cbc2   ; la fila de debajo
	ei			;cbc4
	ld b,004h		;cbc5   ; las otras cuatro
L_CBC7:
	ld a,(de)			;cbc7
	out (098h),a		;cbc8   ; dos veces
	and a			;cbca
	out (098h),a		;cbcb
	inc de			;cbcd
	djnz L_CBC7		;cbce
L_CBD0:
	ld a,l			;cbd0   ; el color
	di			;cbd1
	out (099h),a		;cbd2   ; parte baja
	ld a,h			;cbd4
	add a,020h		;cbd5   ; en la tabla de colores
	out (099h),a		;cbd7   ; y alta
	ei			;cbd9
	ld b,008h		;cbda   ; ocho lineas
	ld a,(0c300h)		;cbdc   ; letra y sitio
L_CBDF:
	out (098h),a		;cbdf   ; al VDP
	and a			;cbe1
	djnz L_CBDF		;cbe2
	bit 0,c		;cbe4
	jr z,L_CBFC		;cbe6
	ld a,l			;cbe8   ; y el del caracter de debajo
	di			;cbe9
	out (099h),a		;cbea   ; parte baja
	ld a,h			;cbec
	add a,021h		;cbed
	out (099h),a		;cbef   ; la fila de debajo
	ei			;cbf1
	ld b,008h		;cbf2
	ld a,(0c300h)		;cbf4   ; letra y sitio
L_CBF7:
	out (098h),a		;cbf7   ; al VDP
	and a			;cbf9
	djnz L_CBF7		;cbfa
L_CBFC:
	ld hl,(0c301h)		;cbfc   ; la columna siguiente
	inc h			;cbff
	ld a,h			;cc00
	cp 020h		;cc01   ; cabe?
	jr c,L_CC0E		;cc03
L_CC05:
	ld h,000h		;cc05   ; al principio de la fila de abajo
	inc l			;cc07
	ld a,l			;cc08
	cp 019h		;cc09   ; 25 filas
	jr c,L_CC0E		;cc0b
	ld l,h			;cc0d
L_CC0E:
	ld (0c301h),hl		;cc0e   ; lo guarda
L_CC11:
	pop af			;cc11
	pop hl			;cc12
	pop de			;cc13
	pop bc			;cc14
	ret			;cc15
pita:
	call tono_de_pitido		;cc16   ; lo toca
	jr L_CC11		;cc19
chasquido:		; Un tono corto al teclear
	push bc			;cc1b
	push de			;cc1c
	push hl			;cc1d
	push af			;cc1e
	ld de,0001eh		;cc1f   ; tono y espera
	ld l,001h		;cc22   ; muy corto
	call toca_tono		;cc24   ; lo toca
	pop af			;cc27
	pop hl			;cc28
	pop de			;cc29
	pop bc			;cc2a
	ret			;cc2b
tono_de_pitido:
	ld de,0005ah		;cc2c   ; tono 90
	ld l,006h		;cc2f   ; seis tandas
toca_tono:		; E = tono, L = lo que dura
	di			;cc31
	ld c,0b8h		;cc32   ; solo el canal A
	ld a,007h		;cc34
	call registro_psg		;cc36   ; al PSG
	call calla_todo		;cc39   ; calla los tres
	xor a			;cc3c   ; parte baja del tono
	ld c,e			;cc3d
	call registro_psg		;cc3e
	ld a,001h		;cc41   ; y la alta
	ld c,d			;cc43
	call registro_psg		;cc44
	ld a,008h		;cc47   ; el volumen
	ld c,00ah		;cc49   ; volumen 10
	call registro_psg		;cc4b
	ld a,l			;cc4e   ; lo que dura
	call espera_tandas		;cc4f
	call calla_todo		;cc52   ; y calla
	ei			;cc55
	ret			;cc56
calla_todo:		; Los tres volumenes a cero
	ld a,008h		;cc57   ; canal A
	call volumen_a_cero		;cc59
	ld a,009h		;cc5c   ; canal B
	call volumen_a_cero		;cc5e
	ld a,00ah		;cc61   ; canal C
volumen_a_cero:
	ld c,000h		;cc63   ; volumen 0
	jp registro_psg		;cc65
prepara_sonido:		; Los tres canales parados y los efectos en la interrupcion
	di			;cc68
	xor a			;cc69
	ld (0cc95h),a		;cc6a   ; el canal que toca
	ld (0cd45h),a		;cc6d   ; los tres, parados
	ld (0cd4eh),a		;cc70   ; el B
	ld (0cd57h),a		;cc73   ; el C
	ld a,0b8h		;cc76   ; el mezclador
	ld (0ccfah),a		;cc78   ; solo tonos
	ld hl,efectos_en_marcha		;cc7b   ; los efectos...
	ld (0c748h),hl		;cc7e   ; ...al call de 0xC747
	ld a,007h		;cc81
	ld c,0b8h		;cc83
	call registro_psg		;cc85   ; al PSG
	ld a,006h		;cc88   ; el ruido, lo mas grave
	ld c,01fh		;cc8a
	call registro_psg		;cc8c   ; al PSG
	call calla_todo		;cc8f   ; y calla
	ei			;cc92
	ret			;cc93
lanza_efecto:		; p1 = lo que dura cada paso, p2 = los datos. Alterna los canales A y B
	ld a,000h		;cc94   ; el canal, escrito por 0xCCA8
	cp 001h		;cc96
	ld iy,0cd45h		;cc98   ; canal A
	jr c,L_CCA2		;cc9c
	ld iy,0cd4eh		;cc9e   ; o canal B
L_CCA2:
	inc a			;cca2   ; el otro, para la proxima
	cp 002h		;cca3
	jr c,L_CCA8		;cca5
	xor a			;cca7
L_CCA8:
	ld (0cc95h),a		;cca8   ; de los dos primeros
	ld hl,(0cfa3h)		;ccab   ; los datos
	di			;ccae
	ld (iy+000h),001h		;ccaf   ; en marcha
	ld (iy+001h),000h		;ccb3   ; sin esperar
	ld (iy+002h),l		;ccb7   ; desde aqui
	ld (iy+003h),h		;ccba
	ld a,(0cfa1h)		;ccbd   ; interrupciones por paso
	ld (iy+008h),a		;ccc0   ; en su canal
	ei			;ccc3
	ret			;ccc4
efectos_en_marcha:		; En cada interrupcion, los tres canales
	ld iy,0cd45h		;ccc5   ; el canal A
	ld b,003h		;ccc9   ; tres
L_CCCB:
	push bc			;cccb
	ld a,(iy+000h)		;cccc   ; parado
	or a			;cccf
	jr z,L_CD36		;ccd0
	ld a,(iy+001h)		;ccd2   ; todavia dura el paso?
	or a			;ccd5
	jr z,L_CCDD		;ccd6
	dec (iy+001h)		;ccd8   ; una interrupcion menos
L_CCDB:
	jr L_CD36		;ccdb
L_CCDD:
	ld a,(iy+008h)		;ccdd   ; la duracion
	ld (iy+001h),a		;cce0   ; la espera
	ld l,(iy+002h)		;cce3   ; por donde va
	ld h,(iy+003h)		;cce6
	ld a,(hl)			;cce9   ; el paso
	cp 0ffh		;ccea   ; 0xFF: se acabo
	jr nz,L_CCF6		;ccec
	ld (iy+000h),000h		;ccee   ; canal parado
	ld c,000h		;ccf2   ; volumen 0
	jr L_CD30		;ccf4
L_CCF6:
	ld d,a			;ccf6
	bit 2,d		;ccf7   ; bit 2: tono; si no, ruido
	ld a,0b8h		;ccf9   ; el mezclador, escrito por 0xCD06
	jr z,L_CD02		;ccfb
	and (iy+006h)		;ccfd   ; abre el tono
	jr L_CD05		;cd00
L_CD02:
	or (iy+007h)		;cd02   ; lo cierra
L_CD05:
	ld c,a			;cd05
	ld (0ccfah),a		;cd06   ; para la proxima
	ld a,007h		;cd09
	call registro_psg		;cd0b   ; al PSG
	inc hl			;cd0e
	ld c,(hl)			;cd0f   ; el tono, parte baja
	inc hl			;cd10
	ld (iy+002h),l		;cd11   ; el siguiente
	ld (iy+003h),h		;cd14   ; para la proxima
	ld a,(iy+004h)		;cd17   ; el registro del tono
	push af			;cd1a
	call registro_psg		;cd1b   ; al PSG
	ld a,d			;cd1e   ; la parte alta
	and 003h		;cd1f   ; dos bits
	ld c,a			;cd21
	pop af			;cd22
	inc a			;cd23
	call registro_psg		;cd24   ; el registro siguiente
	ld c,d			;cd27   ; el volumen, en los cuatro bits de arriba
	srl c		;cd28
	srl c		;cd2a
	srl c		;cd2c
	srl c		;cd2e   ; los cuatro bits altos, abajo
L_CD30:
	ld a,(iy+005h)		;cd30   ; su registro
	call registro_psg		;cd33   ; al PSG
L_CD36:
	ld de,00009h		;cd36   ; el canal siguiente
	add iy,de		;cd39   ; nueve bytes por canal
	pop bc			;cd3b
	djnz L_CCCB		;cd3c
	ret			;cd3e
registro_psg:		; C en el registro A del PSG
	out (0a0h),a		;cd3f   ; que registro
	ld a,c			;cd41
	out (0a1h),a		;cd42   ; y que valor
	ret			;cd44

; ----------------------------------------------------------------------
; DATOS canales: Tres de nueve bytes: en marcha, espera, datos, registros de
;   tono y volumen, mezclador e interrupciones por paso
;   0xcd45..0xcd60  (27 bytes)
DATA_canales:
	defb 000h,000h,000h,000h,000h,008h,0b0h,008h,000h	; cd45  .........
	defb 000h,000h,000h,000h,002h,009h,0a8h,010h,000h	; cd4e  .........
	defb 000h,000h,000h,000h,004h,00ah,098h,020h,000h	; cd57  ....... .

; ----------------------------------------------------------------------
; DATOS arranque_de_desarrollo: Arranque con un menu de teclas que habla con
;   otro ordenador (0xC3C8 y 0xBFC8). No lleva a el ningun salto del juego
;   0xcd60..0xcddb  (123 bytes)
DATA_arranque_de_desarrollo:
	defb 0cdh,091h,0c5h,0cdh,068h,0cch,0f3h,0cdh,00dh,0c8h,03eh,027h,0cdh,0e3h,0c8h,028h	; cd60  ....h.....>'...(
	defb 012h,03eh,025h,0cdh,0e3h,0c8h,0cah,089h,0cdh,03eh,01ch,0cdh,0e3h,0c8h,0cah,086h	; cd70  .>%......>......
	defb 0cdh,018h,0e4h,0cdh,09bh,0cdh,0c3h,058h,098h,021h,053h,0c7h,022h,03ch,0c7h,0c3h	; cd80  .......X.!S."<..
	defb 0c8h,0bfh,0cdh,08ah,0cah,0cdh,09bh,0cdh,0c3h,0c8h,0bfh,03eh,0ffh,0d3h,001h,0d3h	; cd90  ...........>....
	defb 001h,0d3h,003h,03eh,03fh,0d3h,003h,03eh,0ffh,0d3h,002h,016h,000h,0f3h,0cdh,0cch	; cda0  ...>?..>........
	defb 0cdh,06bh,0cdh,0cch,0cdh,063h,022h,087h,0cdh,0cdh,0cch,0cdh,04bh,0cdh,0cch,0cdh	; cdb0  .k...c".....K...
	defb 043h,0cdh,0cch,0cdh,073h,023h,00bh,078h,0b1h,020h,0f6h,0c9h,01eh,020h,0dbh,002h	; cdc0  C...s#.x. ... ..
	defb 0aah,0a3h,028h,0fah,07ah,0abh,057h,0dbh,000h,05fh,0c9h	; cdd0  ..(.z.W.._.

; ----------------------------------------------------------------------
; DATOS letra: La letra: del + a la Z, ocho bytes cada una. El ? es el signo
;   de copyright, el < la N con tilde, el = los segundos, el > los minutos y
;   el ; un casco
;   0xcddb..0xcf5b  (384 bytes)
DATA_letra:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cddb  ........
	defb 000h,000h,03ch,034h,034h,03ch,000h,000h	; cde3  ..<44<..
	defb 000h,000h,000h,03ch,03ch,000h,000h,000h	; cdeb  ...<<...
	defb 000h,000h,000h,000h,000h,000h,020h,000h	; cdf3  ...... .
	defb 000h,002h,004h,008h,010h,020h,040h,000h	; cdfb  ..... @.
	defb 000h,03ch,062h,052h,04ah,046h,03ch,000h	; ce03  .<bRJF<.
	defb 000h,030h,050h,010h,010h,010h,038h,000h	; ce0b  .0P...8.
	defb 000h,03ch,042h,002h,03ch,040h,07eh,000h	; ce13  .<B.<@~.
	defb 000h,07ch,002h,01ch,002h,002h,07ch,000h	; ce1b  .|....|.
	defb 000h,022h,022h,062h,07eh,002h,002h,000h	; ce23  .""b~...
	defb 000h,07eh,040h,07ch,002h,042h,03ch,000h	; ce2b  .~@|.B<.
	defb 000h,03eh,040h,07ch,042h,042h,03ch,000h	; ce33  .>@|BB<.
	defb 000h,07eh,004h,008h,010h,020h,040h,000h	; ce3b  .~... @.
	defb 000h,03ch,042h,034h,042h,042h,03ch,000h	; ce43  .<B4BB<.
	defb 000h,03ch,042h,042h,03eh,002h,07ch,000h	; ce4b  .<BB>.|.
	defb 000h,000h,010h,000h,000h,010h,000h,000h	; ce53  ........
	defb 000h,03ch,072h,07ah,07ah,07eh,03ch,000h	; ce5b  .<rzz~<.
	defb 000h,05ah,06ah,052h,04ah,046h,042h,000h	; ce63  .ZjRJFB.
	defb 000h,024h,024h,000h,000h,000h,000h,000h	; ce6b  .$$.....
	defb 000h,020h,020h,000h,000h,000h,000h,000h	; ce73  .  .....
	defb 000h,03ch,062h,04eh,04eh,062h,03ch,000h	; ce7b  .<bNNb<.
	defb 000h,018h,024h,066h,066h,024h,018h,000h	; ce83  ..$ff$..
	defb 000h,038h,028h,044h,05ch,082h,082h,000h	; ce8b  .8(D\...
	defb 000h,07ch,042h,044h,042h,042h,05ch,000h	; ce93  .|BDBB\.
	defb 000h,03ch,042h,040h,040h,042h,03ch,000h	; ce9b  .<B@@B<.
	defb 000h,070h,048h,044h,042h,042h,05ch,000h	; cea3  .pHDBB\.
	defb 000h,07eh,040h,05ch,040h,040h,07eh,000h	; ceab  .~@\@@~.
	defb 000h,07eh,040h,058h,040h,040h,040h,000h	; ceb3  .~@X@@@.
	defb 000h,03ch,042h,040h,046h,042h,03ah,000h	; cebb  .<B@FB:.
	defb 000h,042h,042h,05eh,042h,042h,042h,000h	; cec3  .BB^BBB.
	defb 000h,07ch,010h,010h,010h,010h,07ch,000h	; cecb  .|....|.
	defb 000h,002h,002h,002h,042h,042h,03ch,000h	; ced3  ....BB<.
	defb 000h,044h,048h,058h,064h,042h,042h,000h	; cedb  .DHXdBB.
	defb 000h,040h,040h,040h,040h,040h,07eh,000h	; cee3  .@@@@@~.
	defb 000h,042h,066h,05ah,042h,042h,042h,000h	; ceeb  .BfZBBB.
	defb 000h,042h,062h,052h,04ah,046h,042h,000h	; cef3  .BbRJFB.
	defb 000h,03ch,042h,042h,042h,042h,03ch,000h	; cefb  .<BBBB<.
	defb 000h,078h,044h,042h,042h,07ch,040h,000h	; cf03  .xDBB|@.
	defb 000h,03ch,042h,042h,04ah,044h,07ah,000h	; cf0b  .<BBJDz.
	defb 000h,07ch,042h,044h,048h,044h,042h,000h	; cf13  .|BDHDB.
	defb 000h,03ch,042h,038h,004h,042h,03eh,000h	; cf1b  .<B8.B>.
	defb 000h,07ch,010h,010h,010h,010h,010h,000h	; cf23  .|......
	defb 000h,042h,042h,042h,042h,042h,03eh,000h	; cf2b  .BBBBB>.
	defb 000h,042h,042h,024h,024h,018h,018h,000h	; cf33  .BB$$...
	defb 000h,042h,042h,042h,05ah,066h,042h,000h	; cf3b  .BBBZfB.
	defb 000h,042h,024h,018h,018h,024h,042h,000h	; cf43  .B$..$B.
	defb 000h,041h,022h,014h,008h,008h,008h,000h	; cf4b  .A".....
	defb 000h,07eh,004h,008h,010h,020h,07eh,000h	; cf53  .~... ~.

; ======================================================================
; CODIGO 0xcf5b..0xcf84  (41 bytes)
; ======================================================================


borra_linea:		; Un byte a cero en la linea HL, en direccion del Spectrum
	push hl			;cf5b
	push bc			;cf5c
	call direccion_vdp		;cf5d   ; donde esta
	ld bc,00001h		;cf60   ; un byte
	xor a			;cf63
	call llena_vram		;cf64   ; lo borra
	pop bc			;cf67
	pop hl			;cf68
	ret			;cf69
direccion_vdp:		; De la direccion de pantalla del Spectrum a la del MSX
	ld b,000h		;cf6a
	sla l		;cf6c   ; la fila, de L a H
	rl b		;cf6e
	sla l		;cf70
	rl b		;cf72
	sla l		;cf74
	rl b		;cf76   ; tres veces: la fila
	ld a,h			;cf78   ; las tres lineas bajas
	push af			;cf79
	and 007h		;cf7a
	or l			;cf7c   ; con la columna
	ld l,a			;cf7d
	pop af			;cf7e
	and 018h		;cf7f   ; y el tercio
	or b			;cf81
	ld h,a			;cf82
	ret			;cf83

; ----------------------------------------------------------------------
; DATOS numeros_viejos: El principio de otra rutina de escribir numeros. No
;   lleva a ella ningun salto
;   0xcf84..0xcfa1  (29 bytes)
DATA_numeros_viejos:
	defb 021h,0d3h,0d3h,078h,0cdh,0a1h,0cfh,079h,0cdh,0a1h,0cfh,07ah,0cdh,0a1h,0cfh,07bh	; cf84  !..x...y...z...{
	defb 0cdh,0a1h,0cfh,03eh,030h,021h,0d3h,0d3h,0beh,0c0h,036h,020h,0c9h	; cf94  ...>0!....6 .

; ----------------------------------------------------------------------
; DATOS datos_de_paso: Por aqui se pasan los datos el compilado y el
;   ensamblador (p1 a p6 y los demas). En la cinta queda el resto de esa
;   rutina vieja, que se pisa enseguida
;   0xcfa1..0xd009  (104 bytes)
DATA_datos_de_paso:
	defb 006h,02fh,004h,0d6h,00ah,030h,0fbh,0c6h,03ah,070h,023h,077h,023h,023h,0c9h,021h	; cfa1  ./...0..:p#w##.!
	defb 000h,000h,078h,006h,011h,018h,007h,030h,001h,019h,0cbh,01ch,0cbh,01dh,01fh,0cbh	; cfb1  ..x....0........
	defb 019h,010h,0f4h,047h,0c9h,021h,000h,000h,078h,006h,010h,0cbh,011h,017h,0cbh,015h	; cfc1  ...G.!..x.......
	defb 0cbh,014h,038h,00dh,0edh,052h,030h,001h,019h,03fh,0cbh,011h,017h,010h,0efh,047h	; cfd1  ..8..R0..?.....G
	defb 0c9h,0b7h,0edh,052h,018h,0f4h,00eh,009h,0cdh,005h,000h,00eh,008h,0cdh,005h,000h	; cfe1  ...R............
	defb 0c3h,070h,0d0h,021h,00bh,0d4h,006h,008h,0cdh,001h,0d0h,0cdh,079h,0d0h,006h,003h	; cff1  .p.!........y...
	defb 07eh,023h,0cdh,07bh,0d0h,010h,0f9h,0c9h	; d001  ~#.{....

; ----------------------------------------------------------------------
; DATOS fichas_0_3: Donde empiezan las fichas (32 bytes cada una). Las cuatro
;   primeras no salen en ningun mapa
;   0xd009..0xd089  (128 bytes)
DATA_fichas_0_3:
	defb 0c3h,0bfh	; d009
	defb 0b9h,0edh	; d00b
	defb 0c7h,03fh	; d00d
	defb 060h,003h	; d00f
	defb 0cfh,0f1h	; d011
	defb 0bfh,0f8h	; d013
	defb 0bfh,0f9h	; d015
	defb 0b0h,009h	; d017
	defb 044h,000h	; d019
	defb 0cfh,071h	; d01b
	defb 085h,0c9h	; d01d
	defb 06ah,020h	; d01f
	defb 090h,00ch	; d021
	defb 0cdh,091h	; d023
	defb 0feh,076h	; d025
	defb 0c7h,0c3h	; d027
	defb 0b3h,087h	; d029
	defb 0c7h,067h	; d02b
	defb 0f1h,08dh	; d02d
	defb 0ech,093h	; d02f
	defb 0d4h,022h	; d031
	defb 04ah,09bh	; d033
	defb 083h,027h	; d035
	defb 0c8h,0f3h	; d037
	defb 09ch,024h	; d039
	defb 0e1h,098h	; d03b
	defb 074h,022h	; d03d
	defb 0fah,069h	; d03f
	defb 0d0h,073h	; d041
	defb 0ech,0bfh	; d043
	defb 0ffh,0f6h	; d045
	defb 0bfh,0fbh	; d047
	defb 0efh,03fh	; d049
	defb 0fch,01bh	; d04b
	defb 0cdh,09fh	; d04d
	defb 006h,033h	; d04f
	defb 065h,0e1h	; d051
	defb 09fh,0d9h	; d053
	defb 0fch,067h	; d055
	defb 0fah,079h	; d057
	defb 0dbh,050h	; d059
	defb 0fch,0edh	; d05b
	defb 0f3h,0f3h	; d05d
	defb 0c1h,0cfh	; d05f
	defb 0d9h,0a7h	; d061
	defb 0e2h,0b3h	; d063
	defb 0dfh,0c5h	; d065
	defb 0fdh,0ffh	; d067
	defb 0ffh,000h	; d069
	defb 0dbh,0a0h	; d06b
	defb 0fdh,044h	; d06d
	defb 0feh,0d0h	; d06f
	defb 0fdh,060h	; d071
	defb 0dbh,0d0h	; d073
	defb 0ffh,040h	; d075
	defb 07dh,0d0h	; d077
	defb 0fbh,020h	; d079
	defb 0dfh,0c0h	; d07b
	defb 0f7h,010h	; d07d
	defb 0fch,0c0h	; d07f
	defb 06fh,048h	; d081
	defb 0fdh,010h	; d083
	defb 0b6h,0c4h	; d085
	defb 0ffh,010h	; d087

; ----------------------------------------------------------------------
; DATOS suelos: Que hay en cada ficha: 0 nada; 1 a 10 asfalto, con los mandos
;   que siguen las otras motos; 17 a 26 igual, pero frenando; 11 a 13, fuera
;   de la pista. Ocupa el sitio de las fichas 4 a 9
;   0xd089..0xd149  (192 bytes)
DATA_suelos:
	defb 00bh,00bh,00bh,00dh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00ch,00ch,00bh	; d089  ................
	defb 00ch,00ch,008h,008h,008h,008h,008h,008h,008h,008h,008h,009h,001h,005h,018h,019h	; d099  ................
	defb 011h,015h,00ch,00ch,008h,008h,008h,00ah,009h,00ah,009h,00ah,009h,008h,008h,008h	; d0a9  ................
	defb 008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d0b9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00dh,00dh	; d0c9  ................
	defb 00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh	; d0d9  ................
	defb 00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh	; d0e9  ................
	defb 00dh,00dh,00dh,00dh,00dh,00dh,00dh,00ch,00ch,00bh,00bh,00bh,00bh,00bh,00bh,00bh	; d0f9  ................
	defb 00bh,00bh,00bh,00ch,00ch,00ch,00ch,00ch,00ch,00bh,00bh,00bh,00bh,00bh,00bh,00bh	; d109  ................
	defb 00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,004h,006h,002h,00ah,014h,016h	; d119  ................
	defb 012h,01ah,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,000h,00ch,00ch,00ch	; d129  ................
	defb 00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d139  ................

; ----------------------------------------------------------------------
; DATOS fichas: Dibujos de 16 x 16, linea a linea
;   0xd149..0xd349  (512 bytes)
DATA_fichas:
	defb 000h,000h	; d149
	defb 000h,000h	; d14b
	defb 000h,000h	; d14d
	defb 000h,000h	; d14f
	defb 000h,000h	; d151
	defb 000h,000h	; d153
	defb 000h,000h	; d155
	defb 00dh,00dh	; d157
	defb 00dh,00dh	; d159
	defb 00dh,00dh	; d15b
	defb 00dh,00dh	; d15d
	defb 00dh,00dh	; d15f
	defb 00dh,00dh	; d161
	defb 00dh,00dh	; d163
	defb 00dh,00dh	; d165
	defb 00dh,00dh	; d167
	defb 00dh,00dh	; d169
	defb 00dh,00dh	; d16b
	defb 00dh,00dh	; d16d
	defb 00dh,00dh	; d16f
	defb 00dh,00dh	; d171
	defb 00dh,00dh	; d173
	defb 00dh,00dh	; d175
	defb 00dh,00dh	; d177
	defb 00dh,00dh	; d179
	defb 00dh,00dh	; d17b
	defb 00dh,00dh	; d17d
	defb 00dh,00ch	; d17f
	defb 00ch,00ch	; d181
	defb 00bh,00bh	; d183
	defb 00bh,00bh	; d185
	defb 00bh,00bh	; d187
	defb 051h,044h	; d189
	defb 0c3h,026h	; d18b
	defb 059h,014h	; d18d
	defb 008h,060h	; d18f
	defb 0d2h,0b2h	; d191
	defb 0bah,030h	; d193
	defb 010h,0c9h	; d195
	defb 062h,004h	; d197
	defb 02dh,08ch	; d199
	defb 008h,064h	; d19b
	defb 051h,061h	; d19d
	defb 0e8h,00bh	; d19f
	defb 007h,011h	; d1a1
	defb 02ah,0b8h	; d1a3
	defb 004h,010h	; d1a5
	defb 090h,042h	; d1a7
	defb 032h,064h	; d1a9
	defb 0b0h,028h	; d1ab
	defb 03bh,045h	; d1ad
	defb 0b2h,02bh	; d1af
	defb 030h,0d2h	; d1b1
	defb 0b2h,0a0h	; d1b3
	defb 038h,016h	; d1b5
	defb 0b1h,0a4h	; d1b7
	defb 031h,011h	; d1b9
	defb 0b0h,038h	; d1bb
	defb 038h,093h	; d1bd
	defb 0b1h,0cah	; d1bf
	defb 030h,0cdh	; d1c1
	defb 0b2h,00ch	; d1c3
	defb 038h,013h	; d1c5
	defb 0b0h,0a0h	; d1c7
	defb 001h,00eh	; d1c9
	defb 006h,08ch	; d1cb
	defb 056h,01eh	; d1cd
	defb 0e9h,0cch	; d1cf
	defb 006h,0ceh	; d1d1
	defb 02ah,00ch	; d1d3
	defb 044h,01eh	; d1d5
	defb 0c9h,08ch	; d1d7
	defb 05dh,08eh	; d1d9
	defb 028h,08ch	; d1db
	defb 014h,01eh	; d1dd
	defb 0a0h,08ch	; d1df
	defb 035h,00eh	; d1e1
	defb 0d0h,08ch	; d1e3
	defb 0c4h,01eh	; d1e5
	defb 00ah,00ch	; d1e7
	defb 043h,02dh	; d1e9
	defb 0b4h,019h	; d1eb
	defb 0c1h,088h	; d1ed
	defb 00eh,032h	; d1ef
	defb 061h,0a1h	; d1f1
	defb 093h,059h	; d1f3
	defb 058h,067h	; d1f5
	defb 0c2h,039h	; d1f7
	defb 08bh,050h	; d1f9
	defb 00ch,08dh	; d1fb
	defb 053h,003h	; d1fd
	defb 081h,04eh	; d1ff
	defb 0d9h,0a4h	; d201
	defb 062h,0b2h	; d203
	defb 0d5h,044h	; d205
	defb 06ch,0abh	; d207
	defb 03fh,0ffh	; d209
	defb 020h,001h	; d20b
	defb 007h,0f8h	; d20d
	defb 0fch,049h	; d20f
	defb 0e0h,028h	; d211
	defb 05ch,049h	; d213
	defb 002h,0f8h	; d215
	defb 026h,0f9h	; d217
	defb 026h,0f8h	; d219
	defb 002h,0f9h	; d21b
	defb 0fch,048h	; d21d
	defb 0e0h,029h	; d21f
	defb 05ch,048h	; d221
	defb 007h,0f9h	; d223
	defb 020h,000h	; d225
	defb 03fh,0ffh	; d227
	defb 0ffh,0fch	; d229
	defb 080h,004h	; d22b
	defb 01fh,0e0h	; d22d
	defb 092h,03fh	; d22f
	defb 014h,007h	; d231
	defb 092h,03ah	; d233
	defb 01fh,040h	; d235
	defb 09fh,064h	; d237
	defb 01fh,064h	; d239
	defb 09fh,040h	; d23b
	defb 012h,03fh	; d23d
	defb 094h,007h	; d23f
	defb 012h,03ah	; d241
	defb 09fh,0e0h	; d243
	defb 000h,004h	; d245
	defb 0ffh,0fch	; d247
	defb 000h,000h	; d249
	defb 000h,000h	; d24b
	defb 000h,000h	; d24d
	defb 000h,000h	; d24f
	defb 000h,000h	; d251
	defb 000h,000h	; d253
	defb 000h,010h	; d255
	defb 000h,011h	; d257
	defb 000h,031h	; d259
	defb 010h,031h	; d25b
	defb 038h,073h	; d25d
	defb 038h,073h	; d25f
	defb 03ch,0f6h	; d261
	defb 037h,0b4h	; d263
	defb 033h,0b4h	; d265
	defb 033h,030h	; d267
	defb 000h,000h	; d269
	defb 000h,000h	; d26b
	defb 000h,000h	; d26d
	defb 000h,070h	; d26f
	defb 000h,0f8h	; d271
	defb 0c1h,08ch	; d273
	defb 0c1h,08ch	; d275
	defb 0e3h,000h	; d277
	defb 023h,000h	; d279
	defb 033h,038h	; d27b
	defb 033h,00ch	; d27d
	defb 0fbh,00ch	; d27f
	defb 019h,08ch	; d281
	defb 009h,098h	; d283
	defb 00ch,0f8h	; d285
	defb 000h,030h	; d287
	defb 000h,000h	; d289
	defb 000h,000h	; d28b
	defb 000h,000h	; d28d
	defb 0c0h,000h	; d28f
	defb 0c3h,03ch	; d291
	defb 0e3h,03fh	; d293
	defb 0e3h,031h	; d295
	defb 0f3h,030h	; d297
	defb 0d3h,030h	; d299
	defb 0dbh,030h	; d29b
	defb 0cbh,03fh	; d29d
	defb 0cfh,030h	; d29f
	defb 0c7h,030h	; d2a1
	defb 0c7h,030h	; d2a3
	defb 0c3h,030h	; d2a5
	defb 0c3h,03fh	; d2a7
	defb 000h,000h	; d2a9
	defb 000h,000h	; d2ab
	defb 000h,000h	; d2ad
	defb 000h,000h	; d2af
	defb 000h,000h	; d2b1
	defb 0c0h,000h	; d2b3
	defb 0cch,000h	; d2b5
	defb 00fh,000h	; d2b7
	defb 003h,0c0h	; d2b9
	defb 003h,060h	; d2bb
	defb 003h,000h	; d2bd
	defb 003h,008h	; d2bf
	defb 003h,00ch	; d2c1
	defb 003h,00ch	; d2c3
	defb 003h,00ch	; d2c5
	defb 0c3h,00ch	; d2c7
	defb 031h,030h	; d2c9
	defb 031h,030h	; d2cb
	defb 030h,030h	; d2cd
	defb 030h,030h	; d2cf
	defb 030h,030h	; d2d1
	defb 010h,030h	; d2d3
	defb 000h,031h	; d2d5
	defb 000h,031h	; d2d7
	defb 000h,033h	; d2d9
	defb 000h,012h	; d2db
	defb 000h,006h	; d2dd
	defb 000h,000h	; d2df
	defb 000h,000h	; d2e1
	defb 000h,000h	; d2e3
	defb 000h,000h	; d2e5
	defb 000h,000h	; d2e7
	defb 000h,000h	; d2e9
	defb 060h,000h	; d2eb
	defb 060h,0fch	; d2ed
	defb 0f0h,0ceh	; d2ef
	defb 090h,0c3h	; d2f1
	defb 098h,0c3h	; d2f3
	defb 098h,0c2h	; d2f5
	defb 0f8h,0c6h	; d2f7
	defb 00ch,0fch	; d2f9
	defb 00ch,0cch	; d2fb
	defb 004h,0c6h	; d2fd
	defb 006h,0c6h	; d2ff
	defb 000h,0c3h	; d301
	defb 000h,003h	; d303
	defb 000h,000h	; d305
	defb 000h,000h	; d307
	defb 000h,000h	; d309
	defb 000h,000h	; d30b
	defb 03fh,0cch	; d30d
	defb 030h,00ch	; d30f
	defb 030h,00ch	; d311
	defb 030h,00ch	; d313
	defb 030h,00ch	; d315
	defb 030h,00ch	; d317
	defb 03fh,00ch	; d319
	defb 030h,00ch	; d31b
	defb 030h,00fh	; d31d
	defb 030h,00fh	; d31f
	defb 03fh,0c0h	; d321
	defb 038h,000h	; d323
	defb 000h,000h	; d325
	defb 000h,000h	; d327
	defb 000h,00ch	; d329
	defb 000h,00ch	; d32b
	defb 00ch,00ch	; d32d
	defb 00ch,00ch	; d32f
	defb 00ch,00ch	; d331
	defb 00ch,008h	; d333
	defb 00ch,000h	; d335
	defb 00ch,0c0h	; d337
	defb 00fh,0c0h	; d339
	defb 0cfh,000h	; d33b
	defb 0c0h,000h	; d33d
	defb 000h,000h	; d33f
	defb 000h,000h	; d341
	defb 000h,000h	; d343
	defb 000h,000h	; d345
	defb 000h,000h	; d347

; ----------------------------------------------------------------------
; DATOS ficha_1a: La que se pinta con los numeros 0x1A a 0x21
;   0xd349..0xd369  (32 bytes)
DATA_ficha_1a:
	defb 000h,000h	; d349
	defb 000h,000h	; d34b
	defb 000h,000h	; d34d
	defb 000h,000h	; d34f
	defb 000h,000h	; d351
	defb 000h,000h	; d353
	defb 000h,000h	; d355
	defb 000h,000h	; d357
	defb 000h,000h	; d359
	defb 000h,000h	; d35b
	defb 000h,000h	; d35d
	defb 000h,000h	; d35f
	defb 000h,000h	; d361
	defb 000h,000h	; d363
	defb 000h,000h	; d365
	defb 000h,000h	; d367

; ----------------------------------------------------------------------
; DATOS luz_semaforo: 32 lineas de dos bytes de dibujo y dos de mascara. Ocupa
;   el sitio de fichas que no se pintan
;   0xd369..0xd3eb  (130 bytes)
DATA_luz_semaforo:
	defb 020h,004h	; d369
	defb 000h,000h,0ffh,0ffh	; d36b
	defb 000h,000h,0ffh,0ffh	; d36f
	defb 000h,000h,0ffh,0ffh	; d373
	defb 000h,000h,0ffh,0ffh	; d377
	defb 000h,000h,0ffh,0ffh	; d37b
	defb 000h,000h,0e0h,007h	; d37f
	defb 017h,0e8h,0c0h,003h	; d383
	defb 028h,014h,080h,001h	; d387
	defb 0ffh,0ffh,000h,000h	; d38b
	defb 0ffh,0ffh,000h,000h	; d38f
	defb 0ffh,0ffh,000h,000h	; d393
	defb 0fch,03fh,000h,000h	; d397
	defb 0f0h,00fh,000h,000h	; d39b
	defb 0e0h,007h,000h,000h	; d39f
	defb 0c0h,003h,000h,000h	; d3a3
	defb 0c0h,003h,000h,000h	; d3a7
	defb 080h,001h,000h,000h	; d3ab
	defb 080h,001h,000h,000h	; d3af
	defb 0c0h,003h,000h,000h	; d3b3
	defb 0c0h,003h,000h,000h	; d3b7
	defb 0e0h,007h,000h,000h	; d3bb
	defb 0f0h,00fh,000h,000h	; d3bf
	defb 0fch,03fh,000h,000h	; d3c3
	defb 0ffh,0ffh,000h,000h	; d3c7
	defb 000h,000h,000h,001h	; d3cb
	defb 055h,054h,000h,001h	; d3cf
	defb 02ah,0a8h,080h,003h	; d3d3
	defb 000h,000h,0c0h,007h	; d3d7
	defb 01fh,0f0h,0c0h,007h	; d3db
	defb 015h,050h,0c0h,007h	; d3df
	defb 00ah,0a0h,0e0h,00fh	; d3e3
	defb 000h,000h,0f0h,01fh	; d3e7

; ----------------------------------------------------------------------
; DATOS puente: Un trozo del puente de la salida: 16 lineas de un byte de
;   dibujo y otro de mascara
;   0xd3eb..0xd40d  (34 bytes)
DATA_puente:
	defb 010h,002h	; d3eb
	defb 000h,0ffh	; d3ed
	defb 000h,0ffh	; d3ef
	defb 000h,000h	; d3f1
	defb 0ffh,000h	; d3f3
	defb 0ffh,000h	; d3f5
	defb 0aah,055h	; d3f7
	defb 060h,018h	; d3f9
	defb 018h,086h	; d3fb
	defb 006h,061h	; d3fd
	defb 081h,038h	; d3ff
	defb 0ffh,000h	; d401
	defb 0ffh,000h	; d403
	defb 0aah,000h	; d405
	defb 000h,000h	; d407
	defb 000h,0ffh	; d409
	defb 000h,0ffh	; d40b

; ----------------------------------------------------------------------
; DATOS fichas_sin_dibujo: Lo que queda de las fichas 0x20 y 0x21, que se
;   pintan con la 0x1A
;   0xd40d..0xd449  (60 bytes)
DATA_fichas_sin_dibujo:
	defb 000h,000h	; d40d
	defb 000h,000h	; d40f
	defb 000h,000h	; d411
	defb 000h,000h	; d413
	defb 000h,000h	; d415
	defb 000h,000h	; d417
	defb 000h,000h	; d419
	defb 000h,000h	; d41b
	defb 000h,000h	; d41d
	defb 000h,000h	; d41f
	defb 000h,000h	; d421
	defb 000h,000h	; d423
	defb 000h,000h	; d425
	defb 000h,000h	; d427
	defb 000h,000h	; d429
	defb 000h,000h	; d42b
	defb 000h,000h	; d42d
	defb 000h,000h	; d42f
	defb 000h,000h	; d431
	defb 000h,000h	; d433
	defb 000h,000h	; d435
	defb 000h,000h	; d437
	defb 000h,000h	; d439
	defb 000h,000h	; d43b
	defb 000h,000h	; d43d
	defb 000h,000h	; d43f
	defb 000h,000h	; d441
	defb 000h,000h	; d443
	defb 000h,000h	; d445
	defb 000h,000h	; d447

; ----------------------------------------------------------------------
; DATOS fichas_2: Mas fichas
;   0xd449..0xe009  (3008 bytes)
DATA_fichas_2:
	defb 0c0h,00ch	; d449
	defb 0c0h,00ch	; d44b
	defb 0c0h,00ch	; d44d
	defb 0c0h,00ch	; d44f
	defb 0c3h,00ch	; d451
	defb 0cch,0cch	; d453
	defb 0c0h,0cch	; d455
	defb 0c3h,0cch	; d457
	defb 0cch,0cch	; d459
	defb 0cch,0cch	; d45b
	defb 0cch,0cch	; d45d
	defb 0c3h,03ch	; d45f
	defb 0c0h,00ch	; d461
	defb 0c0h,00ch	; d463
	defb 0c0h,00ch	; d465
	defb 0ffh,0ffh	; d467
	defb 000h,0ffh	; d469
	defb 030h,0ffh	; d46b
	defb 030h,0ffh	; d46d
	defb 030h,0ffh	; d46f
	defb 030h,0ffh	; d471
	defb 030h,0ffh	; d473
	defb 030h,0ffh	; d475
	defb 030h,0ffh	; d477
	defb 030h,0ffh	; d479
	defb 030h,0ffh	; d47b
	defb 030h,0ffh	; d47d
	defb 030h,0ffh	; d47f
	defb 000h,0ffh	; d481
	defb 000h,0ffh	; d483
	defb 000h,0ffh	; d485
	defb 000h,0ffh	; d487
	defb 055h,000h	; d489
	defb 0aah,000h	; d48b
	defb 055h,000h	; d48d
	defb 0aah,000h	; d48f
	defb 055h,000h	; d491
	defb 0aah,000h	; d493
	defb 055h,000h	; d495
	defb 0aah,000h	; d497
	defb 000h,055h	; d499
	defb 000h,0aah	; d49b
	defb 000h,055h	; d49d
	defb 000h,0aah	; d49f
	defb 000h,055h	; d4a1
	defb 000h,0aah	; d4a3
	defb 000h,055h	; d4a5
	defb 000h,0aah	; d4a7
	defb 000h,000h	; d4a9
	defb 000h,000h	; d4ab
	defb 000h,000h	; d4ad
	defb 000h,000h	; d4af
	defb 000h,000h	; d4b1
	defb 000h,000h	; d4b3
	defb 000h,000h	; d4b5
	defb 000h,000h	; d4b7
	defb 00fh,0f0h	; d4b9
	defb 00ch,030h	; d4bb
	defb 00ch,030h	; d4bd
	defb 000h,000h	; d4bf
	defb 000h,000h	; d4c1
	defb 000h,000h	; d4c3
	defb 000h,000h	; d4c5
	defb 000h,000h	; d4c7
	defb 055h,055h	; d4c9
	defb 0aah,0aah	; d4cb
	defb 000h,000h	; d4cd
	defb 0ffh,0ffh	; d4cf
	defb 000h,000h	; d4d1
	defb 000h,000h	; d4d3
	defb 000h,000h	; d4d5
	defb 000h,000h	; d4d7
	defb 00fh,0f0h	; d4d9
	defb 00ch,030h	; d4db
	defb 00ch,030h	; d4dd
	defb 000h,000h	; d4df
	defb 000h,000h	; d4e1
	defb 000h,000h	; d4e3
	defb 000h,000h	; d4e5
	defb 000h,000h	; d4e7
	defb 030h,0fch	; d4e9
	defb 030h,0fch	; d4eb
	defb 030h,0fch	; d4ed
	defb 030h,0fch	; d4ef
	defb 030h,0fch	; d4f1
	defb 030h,0fch	; d4f3
	defb 030h,0ffh	; d4f5
	defb 030h,0ffh	; d4f7
	defb 000h,0ffh	; d4f9
	defb 000h,0ffh	; d4fb
	defb 000h,0ffh	; d4fd
	defb 000h,0ffh	; d4ff
	defb 000h,0fch	; d501
	defb 000h,0fch	; d503
	defb 000h,0fch	; d505
	defb 000h,0fch	; d507
	defb 03fh,00ch	; d509
	defb 03fh,00ch	; d50b
	defb 03fh,00ch	; d50d
	defb 03fh,00ch	; d50f
	defb 03fh,00ch	; d511
	defb 03fh,00ch	; d513
	defb 0ffh,00ch	; d515
	defb 0ffh,00ch	; d517
	defb 0ffh,000h	; d519
	defb 0ffh,000h	; d51b
	defb 0ffh,000h	; d51d
	defb 0ffh,000h	; d51f
	defb 03fh,000h	; d521
	defb 03fh,000h	; d523
	defb 03fh,000h	; d525
	defb 03fh,000h	; d527
	defb 000h,0ffh	; d529
	defb 000h,03fh	; d52b
	defb 000h,00fh	; d52d
	defb 000h,003h	; d52f
	defb 000h,000h	; d531
	defb 000h,000h	; d533
	defb 000h,000h	; d535
	defb 0c0h,000h	; d537
	defb 0f0h,000h	; d539
	defb 0fch,000h	; d53b
	defb 0ffh,000h	; d53d
	defb 0ffh,0c0h	; d53f
	defb 0ffh,0f0h	; d541
	defb 03fh,0fch	; d543
	defb 00fh,0ffh	; d545
	defb 003h,0ffh	; d547
	defb 0ffh,000h	; d549
	defb 0fch,000h	; d54b
	defb 0f0h,000h	; d54d
	defb 0c0h,000h	; d54f
	defb 000h,000h	; d551
	defb 000h,000h	; d553
	defb 000h,000h	; d555
	defb 000h,003h	; d557
	defb 000h,00fh	; d559
	defb 000h,03fh	; d55b
	defb 000h,0ffh	; d55d
	defb 003h,0ffh	; d55f
	defb 00fh,0ffh	; d561
	defb 03fh,0fch	; d563
	defb 0ffh,0f0h	; d565
	defb 0ffh,0c0h	; d567
	defb 0ffh,030h	; d569
	defb 0ffh,030h	; d56b
	defb 0ffh,030h	; d56d
	defb 0ffh,030h	; d56f
	defb 03fh,000h	; d571
	defb 03fh,000h	; d573
	defb 03fh,000h	; d575
	defb 03fh,000h	; d577
	defb 03fh,030h	; d579
	defb 03fh,030h	; d57b
	defb 03fh,030h	; d57d
	defb 03fh,030h	; d57f
	defb 03fh,000h	; d581
	defb 03fh,000h	; d583
	defb 0ffh,000h	; d585
	defb 0ffh,000h	; d587
	defb 00ch,0ffh	; d589
	defb 00ch,0ffh	; d58b
	defb 00ch,0ffh	; d58d
	defb 00ch,0ffh	; d58f
	defb 000h,0fch	; d591
	defb 000h,0fch	; d593
	defb 000h,0fch	; d595
	defb 000h,0fch	; d597
	defb 00ch,0fch	; d599
	defb 00ch,0fch	; d59b
	defb 00ch,0fch	; d59d
	defb 00ch,0fch	; d59f
	defb 000h,0fch	; d5a1
	defb 000h,0fch	; d5a3
	defb 000h,0ffh	; d5a5
	defb 000h,0ffh	; d5a7
	defb 000h,000h	; d5a9
	defb 03fh,0fch	; d5ab
	defb 000h,000h	; d5ad
	defb 03fh,0fch	; d5af
	defb 000h,000h	; d5b1
	defb 03fh,0fch	; d5b3
	defb 03fh,0fch	; d5b5
	defb 03fh,0fch	; d5b7
	defb 038h,00ch	; d5b9
	defb 03eh,00ch	; d5bb
	defb 03fh,08ch	; d5bd
	defb 03fh,0cch	; d5bf
	defb 03fh,08ch	; d5c1
	defb 03eh,00ch	; d5c3
	defb 038h,00ch	; d5c5
	defb 03fh,0fch	; d5c7
	defb 030h,00ch	; d5c9
	defb 03fh,09ch	; d5cb
	defb 03fh,03ch	; d5cd
	defb 03fh,09ch	; d5cf
	defb 030h,00ch	; d5d1
	defb 03fh,0fch	; d5d3
	defb 031h,07ch	; d5d5
	defb 035h,07ch	; d5d7
	defb 030h,0fch	; d5d9
	defb 03fh,0fch	; d5db
	defb 030h,03ch	; d5dd
	defb 03fh,07ch	; d5df
	defb 03fh,07ch	; d5e1
	defb 03fh,0fch	; d5e3
	defb 030h,00ch	; d5e5
	defb 03fh,0fch	; d5e7
	defb 030h,00ch	; d5e9
	defb 037h,07ch	; d5eb
	defb 030h,07ch	; d5ed
	defb 03fh,0fch	; d5ef
	defb 030h,07ch	; d5f1
	defb 037h,07ch	; d5f3
	defb 030h,07ch	; d5f5
	defb 03fh,0fch	; d5f7
	defb 030h,03ch	; d5f9
	defb 03fh,07ch	; d5fb
	defb 03fh,07ch	; d5fd
	defb 03fh,0fch	; d5ff
	defb 030h,07ch	; d601
	defb 037h,07ch	; d603
	defb 030h,07ch	; d605
	defb 030h,07ch	; d607
	defb 03fh,0fch	; d609
	defb 038h,00ch	; d60b
	defb 03eh,00ch	; d60d
	defb 03fh,08ch	; d60f
	defb 03fh,0cch	; d611
	defb 03fh,08ch	; d613
	defb 03eh,00ch	; d615
	defb 038h,00ch	; d617
	defb 03fh,0fch	; d619
	defb 03fh,0fch	; d61b
	defb 03fh,0fch	; d61d
	defb 000h,000h	; d61f
	defb 03fh,0fch	; d621
	defb 000h,000h	; d623
	defb 03fh,0fch	; d625
	defb 000h,000h	; d627
	defb 0f3h,07eh	; d629
	defb 0f0h,0e8h	; d62b
	defb 0f0h,032h	; d62d
	defb 0f0h,007h	; d62f
	defb 0f0h,002h	; d631
	defb 0f0h,006h	; d633
	defb 0f0h,0c2h	; d635
	defb 0f0h,0f7h	; d637
	defb 090h,0fah	; d639
	defb 090h,0fch	; d63b
	defb 090h,0ffh	; d63d
	defb 090h,0ffh	; d63f
	defb 090h,0fch	; d641
	defb 090h,0fch	; d643
	defb 090h,0fch	; d645
	defb 090h,0fch	; d647
	defb 07eh,0cfh	; d649
	defb 017h,00fh	; d64b
	defb 04ch,00fh	; d64d
	defb 0e0h,00fh	; d64f
	defb 040h,00fh	; d651
	defb 060h,00fh	; d653
	defb 043h,00fh	; d655
	defb 0efh,00fh	; d657
	defb 05fh,009h	; d659
	defb 03fh,009h	; d65b
	defb 0ffh,009h	; d65d
	defb 0ffh,009h	; d65f
	defb 03fh,009h	; d661
	defb 03fh,009h	; d663
	defb 03fh,009h	; d665
	defb 03fh,009h	; d667
	defb 000h,001h	; d669
	defb 000h,001h	; d66b
	defb 000h,000h	; d66d
	defb 000h,000h	; d66f
	defb 000h,000h	; d671
	defb 000h,000h	; d673
	defb 000h,000h	; d675
	defb 000h,000h	; d677
	defb 000h,000h	; d679
	defb 000h,000h	; d67b
	defb 000h,000h	; d67d
	defb 000h,000h	; d67f
	defb 000h,000h	; d681
	defb 000h,000h	; d683
	defb 000h,000h	; d685
	defb 000h,000h	; d687
	defb 080h,000h	; d689
	defb 080h,000h	; d68b
	defb 000h,000h	; d68d
	defb 000h,000h	; d68f
	defb 000h,000h	; d691
	defb 000h,000h	; d693
	defb 000h,000h	; d695
	defb 000h,000h	; d697
	defb 000h,000h	; d699
	defb 000h,000h	; d69b
	defb 000h,000h	; d69d
	defb 000h,000h	; d69f
	defb 000h,000h	; d6a1
	defb 000h,000h	; d6a3
	defb 000h,000h	; d6a5
	defb 000h,000h	; d6a7
	defb 000h,007h	; d6a9
	defb 000h,003h	; d6ab
	defb 000h,003h	; d6ad
	defb 000h,002h	; d6af
	defb 000h,002h	; d6b1
	defb 000h,001h	; d6b3
	defb 000h,001h	; d6b5
	defb 000h,001h	; d6b7
	defb 000h,001h	; d6b9
	defb 000h,001h	; d6bb
	defb 000h,001h	; d6bd
	defb 000h,000h	; d6bf
	defb 000h,000h	; d6c1
	defb 000h,000h	; d6c3
	defb 000h,000h	; d6c5
	defb 000h,000h	; d6c7
	defb 0e0h,000h	; d6c9
	defb 0c0h,000h	; d6cb
	defb 0c0h,000h	; d6cd
	defb 040h,000h	; d6cf
	defb 040h,000h	; d6d1
	defb 080h,000h	; d6d3
	defb 080h,000h	; d6d5
	defb 080h,000h	; d6d7
	defb 080h,000h	; d6d9
	defb 080h,000h	; d6db
	defb 080h,000h	; d6dd
	defb 000h,000h	; d6df
	defb 000h,000h	; d6e1
	defb 000h,000h	; d6e3
	defb 000h,000h	; d6e5
	defb 000h,000h	; d6e7
	defb 003h,0e0h	; d6e9
	defb 000h,01fh	; d6eb
	defb 000h,000h	; d6ed
	defb 000h,000h	; d6ef
	defb 000h,000h	; d6f1
	defb 000h,000h	; d6f3
	defb 000h,000h	; d6f5
	defb 000h,000h	; d6f7
	defb 000h,000h	; d6f9
	defb 000h,000h	; d6fb
	defb 000h,000h	; d6fd
	defb 000h,000h	; d6ff
	defb 000h,000h	; d701
	defb 000h,000h	; d703
	defb 000h,000h	; d705
	defb 000h,000h	; d707
	defb 007h,0c0h	; d709
	defb 0f8h,000h	; d70b
	defb 000h,000h	; d70d
	defb 000h,000h	; d70f
	defb 000h,000h	; d711
	defb 000h,000h	; d713
	defb 000h,000h	; d715
	defb 000h,000h	; d717
	defb 000h,000h	; d719
	defb 000h,000h	; d71b
	defb 000h,000h	; d71d
	defb 000h,000h	; d71f
	defb 000h,000h	; d721
	defb 000h,000h	; d723
	defb 000h,000h	; d725
	defb 000h,000h	; d727
	defb 000h,000h	; d729
	defb 000h,000h	; d72b
	defb 000h,000h	; d72d
	defb 000h,000h	; d72f
	defb 000h,000h	; d731
	defb 000h,000h	; d733
	defb 000h,000h	; d735
	defb 000h,000h	; d737
	defb 000h,000h	; d739
	defb 000h,000h	; d73b
	defb 080h,000h	; d73d
	defb 0c0h,000h	; d73f
	defb 020h,000h	; d741
	defb 010h,000h	; d743
	defb 008h,000h	; d745
	defb 004h,000h	; d747
	defb 000h,000h	; d749
	defb 000h,000h	; d74b
	defb 000h,000h	; d74d
	defb 000h,000h	; d74f
	defb 000h,000h	; d751
	defb 000h,000h	; d753
	defb 000h,000h	; d755
	defb 000h,000h	; d757
	defb 000h,000h	; d759
	defb 000h,000h	; d75b
	defb 000h,001h	; d75d
	defb 000h,003h	; d75f
	defb 000h,004h	; d761
	defb 000h,008h	; d763
	defb 000h,010h	; d765
	defb 000h,020h	; d767
	defb 01ch,001h	; d769
	defb 003h,000h	; d76b
	defb 000h,0e0h	; d76d
	defb 000h,018h	; d76f
	defb 000h,004h	; d771
	defb 000h,002h	; d773
	defb 000h,001h	; d775
	defb 000h,000h	; d777
	defb 000h,000h	; d779
	defb 000h,000h	; d77b
	defb 000h,000h	; d77d
	defb 000h,000h	; d77f
	defb 000h,000h	; d781
	defb 000h,000h	; d783
	defb 000h,000h	; d785
	defb 000h,000h	; d787
	defb 080h,078h	; d789
	defb 000h,0c0h	; d78b
	defb 007h,000h	; d78d
	defb 018h,000h	; d78f
	defb 020h,000h	; d791
	defb 040h,000h	; d793
	defb 080h,000h	; d795
	defb 000h,000h	; d797
	defb 000h,000h	; d799
	defb 000h,000h	; d79b
	defb 000h,000h	; d79d
	defb 000h,000h	; d79f
	defb 000h,000h	; d7a1
	defb 000h,000h	; d7a3
	defb 000h,000h	; d7a5
	defb 000h,000h	; d7a7
	defb 000h,000h	; d7a9
	defb 000h,000h	; d7ab
	defb 000h,000h	; d7ad
	defb 000h,000h	; d7af
	defb 000h,000h	; d7b1
	defb 000h,000h	; d7b3
	defb 000h,000h	; d7b5
	defb 000h,000h	; d7b7
	defb 000h,000h	; d7b9
	defb 080h,000h	; d7bb
	defb 040h,000h	; d7bd
	defb 020h,000h	; d7bf
	defb 018h,000h	; d7c1
	defb 007h,000h	; d7c3
	defb 000h,0c0h	; d7c5
	defb 080h,038h	; d7c7
	defb 000h,000h	; d7c9
	defb 000h,000h	; d7cb
	defb 000h,000h	; d7cd
	defb 000h,000h	; d7cf
	defb 000h,000h	; d7d1
	defb 000h,000h	; d7d3
	defb 000h,000h	; d7d5
	defb 000h,000h	; d7d7
	defb 000h,000h	; d7d9
	defb 000h,001h	; d7db
	defb 000h,002h	; d7dd
	defb 000h,004h	; d7df
	defb 000h,018h	; d7e1
	defb 000h,0e0h	; d7e3
	defb 003h,000h	; d7e5
	defb 01ch,001h	; d7e7
	defb 041h,0bbh	; d7e9
	defb 020h,0feh	; d7eb
	defb 010h,06fh	; d7ed
	defb 008h,03bh	; d7ef
	defb 004h,05fh	; d7f1
	defb 003h,0edh	; d7f3
	defb 001h,0f7h	; d7f5
	defb 000h,0fah	; d7f7
	defb 000h,07dh	; d7f9
	defb 000h,03eh	; d7fb
	defb 000h,01fh	; d7fd
	defb 000h,00fh	; d7ff
	defb 000h,006h	; d801
	defb 000h,003h	; d803
	defb 000h,001h	; d805
	defb 000h,000h	; d807
	defb 0ddh,082h	; d809
	defb 07fh,004h	; d80b
	defb 0f6h,008h	; d80d
	defb 0fch,010h	; d80f
	defb 0fah,020h	; d811
	defb 0b7h,0c0h	; d813
	defb 0efh,080h	; d815
	defb 05fh,000h	; d817
	defb 0beh,000h	; d819
	defb 07ch,000h	; d81b
	defb 0f8h,000h	; d81d
	defb 0f0h,000h	; d81f
	defb 060h,000h	; d821
	defb 0c0h,000h	; d823
	defb 080h,000h	; d825
	defb 000h,000h	; d827
	defb 00fh,07eh	; d829
	defb 010h,0dbh	; d82b
	defb 0ffh,007h	; d82d
	defb 00fh,0e0h	; d82f
	defb 001h,0c0h	; d831
	defb 000h,038h	; d833
	defb 000h,007h	; d835
	defb 000h,000h	; d837
	defb 000h,000h	; d839
	defb 000h,000h	; d83b
	defb 000h,000h	; d83d
	defb 000h,000h	; d83f
	defb 000h,000h	; d841
	defb 000h,000h	; d843
	defb 000h,000h	; d845
	defb 000h,000h	; d847
	defb 07eh,0f0h	; d849
	defb 0dbh,008h	; d84b
	defb 0e0h,0ffh	; d84d
	defb 007h,0f0h	; d84f
	defb 003h,080h	; d851
	defb 01ch,000h	; d853
	defb 0e0h,000h	; d855
	defb 000h,000h	; d857
	defb 000h,000h	; d859
	defb 000h,000h	; d85b
	defb 000h,000h	; d85d
	defb 000h,000h	; d85f
	defb 000h,000h	; d861
	defb 000h,000h	; d863
	defb 000h,000h	; d865
	defb 000h,000h	; d867
	defb 000h,087h	; d869
	defb 000h,082h	; d86b
	defb 000h,043h	; d86d
	defb 000h,041h	; d86f
	defb 000h,021h	; d871
	defb 000h,021h	; d873
	defb 000h,024h	; d875
	defb 000h,01ch	; d877
	defb 000h,01eh	; d879
	defb 000h,01eh	; d87b
	defb 000h,00fh	; d87d
	defb 000h,00fh	; d87f
	defb 000h,00fh	; d881
	defb 000h,007h	; d883
	defb 000h,007h	; d885
	defb 000h,007h	; d887
	defb 0e1h,000h	; d889
	defb 041h,000h	; d88b
	defb 0c2h,000h	; d88d
	defb 082h,000h	; d88f
	defb 084h,000h	; d891
	defb 084h,000h	; d893
	defb 024h,000h	; d895
	defb 038h,000h	; d897
	defb 078h,000h	; d899
	defb 078h,000h	; d89b
	defb 0f0h,000h	; d89d
	defb 0f0h,000h	; d89f
	defb 0f0h,000h	; d8a1
	defb 0e0h,000h	; d8a3
	defb 0e0h,000h	; d8a5
	defb 0e0h,000h	; d8a7
	defb 0c1h,07fh	; d8a9
	defb 020h,0fbh	; d8ab
	defb 010h,06fh	; d8ad
	defb 008h,03fh	; d8af
	defb 004h,09eh	; d8b1
	defb 003h,0cfh	; d8b3
	defb 001h,0e7h	; d8b5
	defb 000h,0f2h	; d8b7
	defb 000h,079h	; d8b9
	defb 000h,03ch	; d8bb
	defb 000h,01eh	; d8bd
	defb 000h,00fh	; d8bf
	defb 000h,006h	; d8c1
	defb 000h,002h	; d8c3
	defb 000h,001h	; d8c5
	defb 000h,000h	; d8c7
	defb 0feh,083h	; d8c9
	defb 0dfh,004h	; d8cb
	defb 0f6h,008h	; d8cd
	defb 0fch,010h	; d8cf
	defb 079h,020h	; d8d1
	defb 0f3h,0c0h	; d8d3
	defb 0e7h,080h	; d8d5
	defb 04fh,000h	; d8d7
	defb 09eh,000h	; d8d9
	defb 03ch,000h	; d8db
	defb 078h,000h	; d8dd
	defb 0f0h,000h	; d8df
	defb 060h,000h	; d8e1
	defb 040h,000h	; d8e3
	defb 080h,000h	; d8e5
	defb 000h,000h	; d8e7
	defb 041h,0dfh	; d8e9
	defb 020h,0fdh	; d8eb
	defb 010h,07fh	; d8ed
	defb 008h,037h	; d8ef
	defb 004h,05fh	; d8f1
	defb 002h,0efh	; d8f3
	defb 001h,0f6h	; d8f5
	defb 000h,0fbh	; d8f7
	defb 000h,07dh	; d8f9
	defb 000h,038h	; d8fb
	defb 000h,030h	; d8fd
	defb 000h,010h	; d8ff
	defb 000h,008h	; d901
	defb 000h,004h	; d903
	defb 000h,004h	; d905
	defb 000h,002h	; d907
	defb 0fbh,082h	; d909
	defb 0bfh,004h	; d90b
	defb 0feh,008h	; d90d
	defb 0ech,010h	; d90f
	defb 0fah,020h	; d911
	defb 0f7h,040h	; d913
	defb 06fh,080h	; d915
	defb 0dfh,000h	; d917
	defb 0beh,000h	; d919
	defb 01ch,000h	; d91b
	defb 00ch,000h	; d91d
	defb 008h,000h	; d91f
	defb 010h,000h	; d921
	defb 020h,000h	; d923
	defb 020h,000h	; d925
	defb 040h,000h	; d927
	defb 0efh,07fh	; d929
	defb 03dh,0fdh	; d92b
	defb 00fh,0dfh	; d92d
	defb 003h,0ffh	; d92f
	defb 004h,0efh	; d931
	defb 08fh,03dh	; d933
	defb 06fh,0cfh	; d935
	defb 01fh,0e6h	; d937
	defb 007h,0f1h	; d939
	defb 001h,0e0h	; d93b
	defb 000h,060h	; d93d
	defb 000h,010h	; d93f
	defb 000h,00ch	; d941
	defb 000h,002h	; d943
	defb 000h,001h	; d945
	defb 000h,000h	; d947
	defb 0fdh,0f7h	; d949
	defb 0dfh,0dch	; d94b
	defb 0ffh,0f0h	; d94d
	defb 07eh,0c0h	; d94f
	defb 0efh,020h	; d951
	defb 0bch,0f1h	; d953
	defb 0f3h,0f6h	; d955
	defb 067h,0f8h	; d957
	defb 08fh,0e0h	; d959
	defb 007h,080h	; d95b
	defb 006h,000h	; d95d
	defb 008h,000h	; d95f
	defb 030h,000h	; d961
	defb 040h,000h	; d963
	defb 080h,000h	; d965
	defb 000h,000h	; d967
	defb 000h,000h	; d969
	defb 080h,000h	; d96b
	defb 040h,000h	; d96d
	defb 030h,000h	; d96f
	defb 008h,000h	; d971
	defb 006h,000h	; d973
	defb 007h,080h	; d975
	defb 08fh,0e0h	; d977
	defb 0e7h,0f8h	; d979
	defb 073h,0f6h	; d97b
	defb 0fch,0f1h	; d97d
	defb 0f7h,020h	; d97f
	defb 0beh,0c0h	; d981
	defb 0ffh,0f0h	; d983
	defb 0deh,0fch	; d985
	defb 0fbh,0efh	; d987
	defb 000h,000h	; d989
	defb 000h,001h	; d98b
	defb 000h,002h	; d98d
	defb 000h,00ch	; d98f
	defb 000h,010h	; d991
	defb 000h,060h	; d993
	defb 001h,0e0h	; d995
	defb 007h,0f1h	; d997
	defb 01fh,0e7h	; d999
	defb 06fh,0cfh	; d99b
	defb 08fh,03eh	; d99d
	defb 004h,0f7h	; d99f
	defb 003h,0ffh	; d9a1
	defb 00fh,0dfh	; d9a3
	defb 03eh,0fdh	; d9a5
	defb 0f7h,0efh	; d9a7
	defb 000h,000h	; d9a9
	defb 000h,000h	; d9ab
	defb 0e0h,000h	; d9ad
	defb 01ch,000h	; d9af
	defb 003h,000h	; d9b1
	defb 000h,0c0h	; d9b3
	defb 0e0h,070h	; d9b5
	defb 07ch,0f8h	; d9b7
	defb 0fbh,07eh	; d9b9
	defb 0dfh,09fh	; d9bb
	defb 0ffh,06fh	; d9bd
	defb 077h,0f7h	; d9bf
	defb 0ffh,0fah	; d9c1
	defb 0ffh,07ch	; d9c3
	defb 0dfh,0f6h	; d9c5
	defb 0fdh,0ffh	; d9c7
	defb 000h,000h	; d9c9
	defb 000h,000h	; d9cb
	defb 000h,007h	; d9cd
	defb 000h,038h	; d9cf
	defb 000h,0c0h	; d9d1
	defb 003h,000h	; d9d3
	defb 00eh,007h	; d9d5
	defb 01fh,03eh	; d9d7
	defb 07eh,0dfh	; d9d9
	defb 0f9h,0fbh	; d9db
	defb 0f6h,0ffh	; d9dd
	defb 0efh,0eeh	; d9df
	defb 05fh,0ffh	; d9e1
	defb 03eh,0ffh	; d9e3
	defb 06fh,0fbh	; d9e5
	defb 0ffh,0bfh	; d9e7
	defb 0ffh,0edh	; d9e9
	defb 0eeh,0ffh	; d9eb
	defb 0ffh,0bfh	; d9ed
	defb 0ffh,0ffh	; d9ef
	defb 03dh,0ffh	; d9f1
	defb 00fh,0dbh	; d9f3
	defb 003h,0ffh	; d9f5
	defb 0c0h,0ffh	; d9f7
	defb 030h,03bh	; d9f9
	defb 00dh,0cfh	; d9fb
	defb 003h,0f3h	; d9fd
	defb 000h,0fch	; d9ff
	defb 000h,038h	; da01
	defb 000h,008h	; da03
	defb 000h,004h	; da05
	defb 000h,001h	; da07
	defb 0b7h,0ffh	; da09
	defb 0ffh,077h	; da0b
	defb 0fdh,0ffh	; da0d
	defb 0ffh,0ffh	; da0f
	defb 0ffh,0bch	; da11
	defb 0dbh,0f0h	; da13
	defb 0ffh,0c0h	; da15
	defb 0ffh,003h	; da17
	defb 0dch,00ch	; da19
	defb 0f3h,0b0h	; da1b
	defb 0cfh,0c0h	; da1d
	defb 03fh,000h	; da1f
	defb 01ch,000h	; da21
	defb 010h,000h	; da23
	defb 020h,000h	; da25
	defb 080h,000h	; da27
	defb 082h,000h	; da29
	defb 0c1h,000h	; da2b
	defb 0e0h,080h	; da2d
	defb 0d0h,080h	; da2f
	defb 0fbh,0c0h	; da31
	defb 07dh,0e0h	; da33
	defb 0fdh,0e0h	; da35
	defb 0feh,0f0h	; da37
	defb 0eeh,0f0h	; da39
	defb 0fdh,078h	; da3b
	defb 0ffh,078h	; da3d
	defb 07fh,038h	; da3f
	defb 0ffh,0a4h	; da41
	defb 0f7h,084h	; da43
	defb 0ffh,084h	; da45
	defb 0ffh,0c2h	; da47
	defb 000h,041h	; da49
	defb 000h,083h	; da4b
	defb 001h,007h	; da4d
	defb 001h,00bh	; da4f
	defb 003h,0dfh	; da51
	defb 007h,0beh	; da53
	defb 007h,0bfh	; da55
	defb 00fh,07fh	; da57
	defb 00fh,077h	; da59
	defb 01eh,0bfh	; da5b
	defb 01eh,0ffh	; da5d
	defb 01ch,0feh	; da5f
	defb 025h,0ffh	; da61
	defb 021h,0efh	; da63
	defb 021h,0ffh	; da65
	defb 043h,0ffh	; da67
	defb 082h,000h	; da69
	defb 0c1h,000h	; da6b
	defb 060h,080h	; da6d
	defb 0f0h,040h	; da6f
	defb 0f8h,020h	; da71
	defb 0bch,070h	; da73
	defb 0feh,0f8h	; da75
	defb 0ffh,07ch	; da77
	defb 0fdh,0beh	; da79
	defb 0eeh,0dfh	; da7b
	defb 0ffh,0efh	; da7d
	defb 0ffh,0f7h	; da7f
	defb 07dh,0fah	; da81
	defb 0dfh,0fch	; da83
	defb 0ffh,0deh	; da85
	defb 0ffh,0deh	; da87
	defb 000h,041h	; da89
	defb 000h,083h	; da8b
	defb 001h,007h	; da8d
	defb 002h,00fh	; da8f
	defb 004h,01dh	; da91
	defb 00eh,02fh	; da93
	defb 01fh,07fh	; da95
	defb 03eh,0fdh	; da97
	defb 07dh,0ffh	; da99
	defb 0fbh,0efh	; da9b
	defb 0f7h,07fh	; da9d
	defb 0efh,0f7h	; da9f
	defb 05fh,0ffh	; daa1
	defb 03eh,0ffh	; daa3
	defb 07fh,0fbh	; daa5
	defb 0efh,0ffh	; daa7
	defb 005h,0ffh	; daa9
	defb 003h,0bbh	; daab
	defb 083h,0ffh	; daad
	defb 041h,0ffh	; daaf
	defb 04dh,0ffh	; dab1
	defb 03eh,0ffh	; dab3
	defb 01eh,0dfh	; dab5
	defb 01fh,07dh	; dab7
	defb 00fh,07fh	; dab9
	defb 00fh,0bfh	; dabb
	defb 007h,0bfh	; dabd
	defb 006h,01bh	; dabf
	defb 002h,01fh	; dac1
	defb 003h,00fh	; dac3
	defb 001h,00fh	; dac5
	defb 001h,086h	; dac7
	defb 0ffh,0a0h	; dac9
	defb 0ddh,0c0h	; dacb
	defb 0ffh,0c1h	; dacd
	defb 0efh,082h	; dacf
	defb 0ffh,0b2h	; dad1
	defb 0ffh,07ch	; dad3
	defb 0fbh,078h	; dad5
	defb 0beh,0f8h	; dad7
	defb 0feh,0f0h	; dad9
	defb 0fdh,0f0h	; dadb
	defb 0fdh,0e0h	; dadd
	defb 0d8h,060h	; dadf
	defb 0f8h,040h	; dae1
	defb 0f0h,0c0h	; dae3
	defb 0f0h,080h	; dae5
	defb 061h,080h	; dae7
	defb 0e0h,07eh	; dae9
	defb 0fch,07fh	; daeb
	defb 0efh,08fh	; daed
	defb 0ffh,0e3h	; daef
	defb 0ffh,0f9h	; daf1
	defb 0dfh,0feh	; daf3
	defb 0ffh,07bh	; daf5
	defb 0ffh,0ffh	; daf7
	defb 0fbh,0dfh	; daf9
	defb 0ffh,0ffh	; dafb
	defb 0bfh,0feh	; dafd
	defb 0f7h,0bfh	; daff
	defb 0ffh,0ffh	; db01
	defb 0ffh,0ffh	; db03
	defb 0f7h,0fdh	; db05
	defb 0ffh,0ffh	; db07
	defb 07eh,007h	; db09
	defb 0feh,03fh	; db0b
	defb 0f1h,0feh	; db0d
	defb 0c7h,0dfh	; db0f
	defb 09fh,0ffh	; db11
	defb 06eh,0ffh	; db13
	defb 0ffh,0ffh	; db15
	defb 0ffh,0fbh	; db17
	defb 0ffh,0dfh	; db19
	defb 0dfh,0ffh	; db1b
	defb 0fdh,0ffh	; db1d
	defb 07bh,0edh	; db1f
	defb 0ffh,07fh	; db21
	defb 0ffh,0ffh	; db23
	defb 0fbh,0ffh	; db25
	defb 0bfh,0f7h	; db27
	defb 0ffh,0bfh	; db29
	defb 0ffh,0ffh	; db2b
	defb 0ffh,07fh	; db2d
	defb 0efh,0fdh	; db2f
	defb 07fh,0ffh	; db31
	defb 0fdh,0efh	; db33
	defb 0ffh,0ffh	; db35
	defb 0efh,0fbh	; db37
	defb 0ffh,0ffh	; db39
	defb 0dbh,0bfh	; db3b
	defb 07fh,0ffh	; db3d
	defb 09eh,0efh	; db3f
	defb 0c7h,0ffh	; db41
	defb 0f1h,0fbh	; db43
	defb 0feh,03fh	; db45
	defb 07eh,007h	; db47
	defb 0ffh,0ffh	; db49
	defb 0ffh,0fdh	; db4b
	defb 0feh,0ffh	; db4d
	defb 0ffh,0f7h	; db4f
	defb 0bfh,0ffh	; db51
	defb 0ffh,0bfh	; db53
	defb 0fbh,0feh	; db55
	defb 0ffh,0ffh	; db57
	defb 0ffh,0efh	; db59
	defb 0dfh,0fdh	; db5b
	defb 0feh,0ffh	; db5d
	defb 0ffh,0deh	; db5f
	defb 0ffh,0f9h	; db61
	defb 0bfh,087h	; db63
	defb 0f8h,07fh	; db65
	defb 0c0h,0feh	; db67
	defb 0ffh,0f7h	; db69
	defb 0ffh,0ffh	; db6b
	defb 0efh,0bfh	; db6d
	defb 0ffh,0feh	; db6f
	defb 0ffh,0efh	; db71
	defb 0fbh,0ffh	; db73
	defb 07fh,0ffh	; db75
	defb 0ffh,0ffh	; db77
	defb 0bfh,0fdh	; db79
	defb 0ffh,0bfh	; db7b
	defb 007h,0ffh	; db7d
	defb 000h,00fh	; db7f
	defb 000h,070h	; db81
	defb 0feh,07fh	; db83
	defb 001h,0ffh	; db85
	defb 000h,001h	; db87
	defb 0efh,0ffh	; db89
	defb 0ffh,0ffh	; db8b
	defb 0ffh,077h	; db8d
	defb 07fh,0ffh	; db8f
	defb 0ffh,0ffh	; db91
	defb 0ffh,0ffh	; db93
	defb 0fbh,0deh	; db95
	defb 0ffh,0ffh	; db97
	defb 0bfh,0bdh	; db99
	defb 0ffh,0ffh	; db9b
	defb 0ffh,0e0h	; db9d
	defb 0f0h,000h	; db9f
	defb 00eh,000h	; dba1
	defb 0feh,07fh	; dba3
	defb 0ffh,080h	; dba5
	defb 080h,000h	; dba7
	defb 0ffh,0ffh	; dba9
	defb 0deh,0ffh	; dbab
	defb 0ffh,0fdh	; dbad
	defb 0ffh,0dfh	; dbaf
	defb 0f7h,0feh	; dbb1
	defb 0fdh,0ffh	; dbb3
	defb 07fh,0ffh	; dbb5
	defb 0ffh,0bdh	; dbb7
	defb 0fbh,0ffh	; dbb9
	defb 0ffh,0ffh	; dbbb
	defb 000h,000h	; dbbd
	defb 000h,0ffh	; dbbf
	defb 000h,0ffh	; dbc1
	defb 0ffh,0ffh	; dbc3
	defb 000h,000h	; dbc5
	defb 000h,000h	; dbc7
	defb 0efh,0ffh	; dbc9
	defb 0feh,0dfh	; dbcb
	defb 0ffh,0fah	; dbcd
	defb 0bfh,0ffh	; dbcf
	defb 0feh,0efh	; dbd1
	defb 0ffh,0ffh	; dbd3
	defb 0ffh,0fdh	; dbd5
	defb 077h,0dfh	; dbd7
	defb 0ffh,07dh	; dbd9
	defb 0ffh,0ffh	; dbdb
	defb 000h,000h	; dbdd
	defb 0ffh,000h	; dbdf
	defb 0ffh,000h	; dbe1
	defb 0ffh,0ffh	; dbe3
	defb 000h,000h	; dbe5
	defb 000h,000h	; dbe7
	defb 0ffh,0ffh	; dbe9
	defb 0dfh,0efh	; dbeb
	defb 0bfh,07fh	; dbed
	defb 0ffh,0fdh	; dbef
	defb 0efh,0ffh	; dbf1
	defb 0ffh,0ffh	; dbf3
	defb 0ffh,0ffh	; dbf5
	defb 0ffh,0dfh	; dbf7
	defb 0edh,0feh	; dbf9
	defb 0ffh,0ffh	; dbfb
	defb 07eh,0ffh	; dbfd
	defb 03fh,0fbh	; dbff
	defb 01fh,0ffh	; dc01
	defb 00dh,0ffh	; dc03
	defb 007h,0feh	; dc05
	defb 083h,0feh	; dc07
	defb 0ffh,0bfh	; dc09
	defb 0ffh,0ffh	; dc0b
	defb 0feh,0fdh	; dc0d
	defb 0bfh,0ffh	; dc0f
	defb 0ffh,0f7h	; dc11
	defb 0ffh,0ffh	; dc13
	defb 0ffh,0ffh	; dc15
	defb 0fbh,0ffh	; dc17
	defb 07fh,0b7h	; dc19
	defb 0ffh,0ffh	; dc1b
	defb 0ffh,07eh	; dc1d
	defb 0dfh,0fch	; dc1f
	defb 0ffh,0f8h	; dc21
	defb 0ffh,0b0h	; dc23
	defb 07fh,0e0h	; dc25
	defb 0fbh,0c1h	; dc27
	defb 0fbh,0ffh	; dc29
	defb 0bfh,0feh	; dc2b
	defb 0ffh,0dfh	; dc2d
	defb 0ffh,0ffh	; dc2f
	defb 0ffh,0ffh	; dc31
	defb 0beh,0efh	; dc33
	defb 0ffh,0fdh	; dc35
	defb 0fbh,0ffh	; dc37
	defb 0ffh,0ffh	; dc39
	defb 07fh,07fh	; dc3b
	defb 0f7h,0feh	; dc3d
	defb 0bfh,0efh	; dc3f
	defb 03fh,0ffh	; dc41
	defb 0c1h,0fbh	; dc43
	defb 0fch,007h	; dc45
	defb 0fch,000h	; dc47
	defb 0ffh,0dfh	; dc49
	defb 07fh,0fdh	; dc4b
	defb 0fbh,0ffh	; dc4d
	defb 0ffh,0ffh	; dc4f
	defb 0ffh,0ffh	; dc51
	defb 0f7h,07dh	; dc53
	defb 0bfh,0ffh	; dc55
	defb 0ffh,0dfh	; dc57
	defb 0ffh,0ffh	; dc59
	defb 0feh,0feh	; dc5b
	defb 07fh,0efh	; dc5d
	defb 0f7h,0fdh	; dc5f
	defb 0ffh,0fch	; dc61
	defb 0dfh,083h	; dc63
	defb 0e0h,03fh	; dc65
	defb 000h,03fh	; dc67
	defb 0ffh,0f0h	; dc69
	defb 003h,0ffh	; dc6b
	defb 003h,0ffh	; dc6d
	defb 000h,01fh	; dc6f
	defb 0ffh,0e0h	; dc71
	defb 0dfh,0deh	; dc73
	defb 0feh,0fdh	; dc75
	defb 0ffh,0ffh	; dc77
	defb 07fh,0fdh	; dc79
	defb 0f7h,0dfh	; dc7b
	defb 0ffh,0ffh	; dc7d
	defb 0fdh,0ffh	; dc7f
	defb 0dfh,0feh	; dc81
	defb 0fbh,0efh	; dc83
	defb 0ffh,0ffh	; dc85
	defb 0ffh,0fbh	; dc87
	defb 00fh,0ffh	; dc89
	defb 0ffh,0c0h	; dc8b
	defb 0ffh,0c0h	; dc8d
	defb 0f8h,000h	; dc8f
	defb 007h,0ffh	; dc91
	defb 07bh,0fbh	; dc93
	defb 0bfh,07fh	; dc95
	defb 0ffh,0ffh	; dc97
	defb 0bfh,0feh	; dc99
	defb 0fbh,0efh	; dc9b
	defb 0ffh,0bfh	; dc9d
	defb 0ffh,0ffh	; dc9f
	defb 07fh,0bbh	; dca1
	defb 0f7h,0ffh	; dca3
	defb 0ffh,0ffh	; dca5
	defb 0dfh,0f7h	; dca7
	defb 0ffh,0ffh	; dca9
	defb 0ffh,000h	; dcab
	defb 0ffh,000h	; dcad
	defb 000h,000h	; dcaf
	defb 0ffh,0ffh	; dcb1
	defb 0bfh,0bfh	; dcb3
	defb 0fdh,0fdh	; dcb5
	defb 0efh,0efh	; dcb7
	defb 0ffh,0ffh	; dcb9
	defb 0ffh,0ffh	; dcbb
	defb 0bfh,0feh	; dcbd
	defb 0fdh,0efh	; dcbf
	defb 0ffh,0ffh	; dcc1
	defb 0dfh,0ffh	; dcc3
	defb 0ffh,0ffh	; dcc5
	defb 0ffh,0dfh	; dcc7
	defb 0f7h,0fdh	; dcc9
	defb 000h,0ffh	; dccb
	defb 000h,0ffh	; dccd
	defb 000h,000h	; dccf
	defb 0ffh,0ffh	; dcd1
	defb 0fdh,0efh	; dcd3
	defb 07fh,0ffh	; dcd5
	defb 0ffh,0ffh	; dcd7
	defb 0ffh,0bfh	; dcd9
	defb 0dfh,0eeh	; dcdb
	defb 0ffh,0ffh	; dcdd
	defb 0f6h,0ffh	; dcdf
	defb 0ffh,0fbh	; dce1
	defb 0dfh,0ffh	; dce3
	defb 0feh,0ffh	; dce5
	defb 0ffh,0ffh	; dce7
	defb 0dfh,0c2h	; dce9
	defb 0fdh,0c2h	; dceb
	defb 0ffh,0c2h	; dced
	defb 0f7h,0c2h	; dcef
	defb 0ffh,0e3h	; dcf1
	defb 0ffh,0efh	; dcf3
	defb 07fh,06fh	; dcf5
	defb 0ffh,0efh	; dcf7
	defb 0ffh,0efh	; dcf9
	defb 0ffh,06fh	; dcfb
	defb 0f7h,0efh	; dcfd
	defb 0ffh,0c1h	; dcff
	defb 0bfh,0e1h	; dd01
	defb 0ffh,0e1h	; dd03
	defb 0feh,0e1h	; dd05
	defb 0dfh,0e1h	; dd07
	defb 043h,0fbh	; dd09
	defb 043h,0bfh	; dd0b
	defb 043h,0ffh	; dd0d
	defb 043h,0eeh	; dd0f
	defb 0c7h,0ffh	; dd11
	defb 0f7h,0ffh	; dd13
	defb 0f6h,0feh	; dd15
	defb 0f7h,0ffh	; dd17
	defb 0f7h,0ffh	; dd19
	defb 0f6h,0ffh	; dd1b
	defb 0f7h,0efh	; dd1d
	defb 083h,0ffh	; dd1f
	defb 087h,0fdh	; dd21
	defb 087h,0ffh	; dd23
	defb 087h,07fh	; dd25
	defb 087h,0fbh	; dd27
	defb 0ffh,0efh	; dd29
	defb 0dfh,0afh	; dd2b
	defb 0fdh,0efh	; dd2d
	defb 0ffh,0efh	; dd2f
	defb 0efh,0efh	; dd31
	defb 0ffh,0efh	; dd33
	defb 0fdh,0efh	; dd35
	defb 0ffh,0efh	; dd37
	defb 0ffh,0e1h	; dd39
	defb 07bh,0e1h	; dd3b
	defb 0ffh,0e1h	; dd3d
	defb 0ffh,061h	; dd3f
	defb 0ffh,0e1h	; dd41
	defb 0efh,0e1h	; dd43
	defb 0feh,0e1h	; dd45
	defb 0ffh,0e1h	; dd47
	defb 0f7h,0efh	; dd49
	defb 0f5h,0ffh	; dd4b
	defb 0f7h,0ffh	; dd4d
	defb 0f7h,0ffh	; dd4f
	defb 0f5h,0f5h	; dd51
	defb 0f7h,0ffh	; dd53
	defb 0f7h,0bfh	; dd55
	defb 0f7h,0ffh	; dd57
	defb 087h,0f7h	; dd59
	defb 087h,0feh	; dd5b
	defb 087h,0ffh	; dd5d
	defb 086h,0dfh	; dd5f
	defb 087h,0ffh	; dd61
	defb 085h,0f7h	; dd63
	defb 087h,07fh	; dd65
	defb 087h,0ffh	; dd67
	defb 0bfh,0ffh	; dd69
	defb 0dfh,07fh	; dd6b
	defb 09fh,0fbh	; dd6d
	defb 01eh,0f7h	; dd6f
	defb 00fh,0ffh	; dd71
	defb 00bh,0ffh	; dd73
	defb 00fh,0fbh	; dd75
	defb 00fh,0bfh	; dd77
	defb 00fh,0fdh	; dd79
	defb 00dh,0efh	; dd7b
	defb 007h,0ffh	; dd7d
	defb 087h,0ffh	; dd7f
	defb 087h,06fh	; dd81
	defb 097h,0feh	; dd83
	defb 0f5h,0fbh	; dd85
	defb 0f5h,0fbh	; dd87
	defb 0ffh,0fdh	; dd89
	defb 0feh,0fbh	; dd8b
	defb 0dfh,0f9h	; dd8d
	defb 0efh,0f8h	; dd8f
	defb 0ffh,0f0h	; dd91
	defb 0ffh,0d0h	; dd93
	defb 0ffh,0f0h	; dd95
	defb 0fdh,0f0h	; dd97
	defb 0bfh,0f0h	; dd99
	defb 0ffh,0f0h	; dd9b
	defb 0f7h,0e0h	; dd9d
	defb 0ffh,0e1h	; dd9f
	defb 0feh,0e1h	; dda1
	defb 0ffh,0e9h	; dda3
	defb 0dfh,0efh	; dda5
	defb 0ffh,0efh	; dda7
	defb 0ffh,0ffh	; dda9
	defb 0feh,0fdh	; ddab
	defb 0ffh,0ffh	; ddad
	defb 0efh,0efh	; ddaf
	defb 0fbh,0ffh	; ddb1
	defb 0ffh,0fbh	; ddb3
	defb 0ffh,0ffh	; ddb5
	defb 0ffh,07fh	; ddb7
	defb 0ffh,0ffh	; ddb9
	defb 0ffh,0ffh	; ddbb
	defb 07dh,0fbh	; ddbd
	defb 07fh,0ffh	; ddbf
	defb 06fh,0bfh	; ddc1
	defb 0bfh,0ffh	; ddc3
	defb 0bfh,0ffh	; ddc5
	defb 0bfh,0efh	; ddc7
	defb 0ffh,0f7h	; ddc9
	defb 0bfh,07fh	; ddcb
	defb 0ffh,0fdh	; ddcd
	defb 0f7h,0f7h	; ddcf
	defb 0ffh,0dfh	; ddd1
	defb 0dfh,0ffh	; ddd3
	defb 0ffh,0ffh	; ddd5
	defb 0feh,0ffh	; ddd7
	defb 0ffh,0f7h	; ddd9
	defb 0ffh,0dfh	; dddb
	defb 0dfh,0feh	; dddd
	defb 0ffh,0feh	; dddf
	defb 0fdh,0f6h	; dde1
	defb 0ffh,0fdh	; dde3
	defb 0ffh,0fdh	; dde5
	defb 0ffh,0fdh	; dde7
	defb 0fbh,0ffh	; dde9
	defb 0ffh,0efh	; ddeb
	defb 0bfh,0ffh	; dded
	defb 0ffh,0fbh	; ddef
	defb 0fbh,0ffh	; ddf1
	defb 0ffh,0ffh	; ddf3
	defb 0ffh,0beh	; ddf5
	defb 0ffh,0f7h	; ddf7
	defb 0efh,0ffh	; ddf9
	defb 0ffh,0ffh	; ddfb
	defb 0feh,0ffh	; ddfd
	defb 07fh,0ddh	; ddff
	defb 03fh,0ffh	; de01
	defb 01fh,0ffh	; de03
	defb 00fh,0ffh	; de05
	defb 007h,0ffh	; de07
	defb 0ffh,0dfh	; de09
	defb 0f7h,0ffh	; de0b
	defb 0ffh,0fdh	; de0d
	defb 0dfh,0ffh	; de0f
	defb 0ffh,0dfh	; de11
	defb 0ffh,0ffh	; de13
	defb 07dh,0ffh	; de15
	defb 0efh,0ffh	; de17
	defb 0ffh,0f7h	; de19
	defb 0ffh,0ffh	; de1b
	defb 0ffh,07fh	; de1d
	defb 0bbh,0feh	; de1f
	defb 0ffh,0fch	; de21
	defb 0ffh,078h	; de23
	defb 0f7h,0f0h	; de25
	defb 0ffh,0e0h	; de27
	defb 0ffh,0bfh	; de29
	defb 0fbh,0ffh	; de2b
	defb 0bfh,0fbh	; de2d
	defb 0feh,0ffh	; de2f
	defb 0efh,0deh	; de31
	defb 0ffh,0ffh	; de33
	defb 07fh,0ffh	; de35
	defb 0ffh,0fdh	; de37
	defb 0ddh,0efh	; de39
	defb 0ffh,0ffh	; de3b
	defb 0ffh,0ffh	; de3d
	defb 07fh,07dh	; de3f
	defb 0ffh,0efh	; de41
	defb 0fbh,0ffh	; de43
	defb 0dfh,0ffh	; de45
	defb 0ffh,0efh	; de47
	defb 0feh,0feh	; de49
	defb 07fh,0ffh	; de4b
	defb 0ffh,0ffh	; de4d
	defb 0f7h,0dah	; de4f
	defb 0ffh,0efh	; de51
	defb 0dbh,0ffh	; de53
	defb 0ffh,07eh	; de55
	defb 0b7h,0edh	; de57
	defb 03dh,077h	; de59
	defb 048h,0fch	; de5b
	defb 022h,0aah	; de5d
	defb 001h,011h	; de5f
	defb 024h,028h	; de61
	defb 080h,080h	; de63
	defb 000h,000h	; de65
	defb 000h,000h	; de67
	defb 0feh,0e0h	; de69
	defb 0dfh,090h	; de6b
	defb 0ffh,0e2h	; de6d
	defb 0fch,0c8h	; de6f
	defb 07fh,0b4h	; de71
	defb 0ffh,0e9h	; de73
	defb 0feh,0fah	; de75
	defb 0ffh,0bfh	; de77
	defb 0efh,0fdh	; de79
	defb 0ffh,0ffh	; de7b
	defb 07fh,0ffh	; de7d
	defb 0ffh,0dfh	; de7f
	defb 0fbh,0fdh	; de81
	defb 0bfh,0ffh	; de83
	defb 0ffh,0ffh	; de85
	defb 0ffh,0ffh	; de87
	defb 003h,0ffh	; de89
	defb 004h,0f7h	; de8b
	defb 023h,0ffh	; de8d
	defb 08bh,0bdh	; de8f
	defb 015h,0ffh	; de91
	defb 04fh,0ffh	; de93
	defb 07fh,0ffh	; de95
	defb 0fch,0ffh	; de97
	defb 0dfh,0bdh	; de99
	defb 0ffh,0ffh	; de9b
	defb 07dh,0ffh	; de9d
	defb 0ffh,0ffh	; de9f
	defb 0ffh,0fbh	; dea1
	defb 0bfh,0beh	; dea3
	defb 0feh,0ffh	; dea5
	defb 0efh,0efh	; dea7
	defb 07fh,0ffh	; dea9
	defb 0feh,0fbh	; deab
	defb 0efh,0ffh	; dead
	defb 000h,07fh	; deaf
	defb 000h,0dfh	; deb1
	defb 001h,0fdh	; deb3
	defb 002h,0efh	; deb5
	defb 007h,0ffh	; deb7
	defb 00fh,0deh	; deb9
	defb 01fh,0ffh	; debb
	defb 037h,07fh	; debd
	defb 03fh,0f7h	; debf
	defb 07bh,0ffh	; dec1
	defb 07fh,0ffh	; dec3
	defb 0dfh,07dh	; dec5
	defb 0ffh,0ffh	; dec7
	defb 009h,0ffh	; dec9
	defb 003h,07bh	; decb
	defb 021h,0ffh	; decd
	defb 00bh,0bfh	; decf
	defb 002h,0fdh	; ded1
	defb 015h,0dfh	; ded3
	defb 000h,0ffh	; ded5
	defb 009h,0bbh	; ded7
	defb 002h,0fdh	; ded9
	defb 001h,0ffh	; dedb
	defb 024h,0efh	; dedd
	defb 001h,0bfh	; dedf
	defb 002h,0fdh	; dee1
	defb 009h,0bfh	; dee3
	defb 020h,0efh	; dee5
	defb 00bh,0bbh	; dee7
	defb 000h,000h	; dee9
	defb 0bfh,0ffh	; deeb
	defb 03bh,033h	; deed
	defb 0b2h,094h	; deef
	defb 031h,02ah	; def1
	defb 0b2h,094h	; def3
	defb 039h,02ah	; def5
	defb 0b2h,094h	; def7
	defb 031h,02ah	; def9
	defb 0b2h,094h	; defb
	defb 039h,02ah	; defd
	defb 0b2h,094h	; deff
	defb 031h,02ah	; df01
	defb 0b2h,094h	; df03
	defb 039h,02ah	; df05
	defb 039h,02ah	; df07
	defb 000h,000h	; df09
	defb 0ffh,0fch	; df0b
	defb 0cch,0deh	; df0d
	defb 0a9h,04ch	; df0f
	defb 052h,0aeh	; df11
	defb 0a9h,04ch	; df13
	defb 052h,09eh	; df15
	defb 0a9h,04ch	; df17
	defb 052h,0aeh	; df19
	defb 0a9h,04ch	; df1b
	defb 052h,09eh	; df1d
	defb 0a9h,04ch	; df1f
	defb 052h,0aeh	; df21
	defb 0a9h,04ch	; df23
	defb 052h,09eh	; df25
	defb 000h,00ch	; df27
	defb 000h,000h	; df29
	defb 0ffh,0ffh	; df2b
	defb 033h,033h	; df2d
	defb 0a9h,04ah	; df2f
	defb 052h,0a5h	; df31
	defb 0a9h,04ah	; df33
	defb 052h,0a5h	; df35
	defb 0a9h,04ah	; df37
	defb 052h,0a5h	; df39
	defb 0a9h,04ah	; df3b
	defb 052h,0a5h	; df3d
	defb 0a9h,04ah	; df3f
	defb 052h,0a5h	; df41
	defb 0a9h,04ah	; df43
	defb 052h,0a5h	; df45
	defb 000h,000h	; df47
	defb 001h,0ffh	; df49
	defb 0b0h,06eh	; df4b
	defb 0fch,07dh	; df4d
	defb 00eh,02ah	; df4f
	defb 006h,038h	; df51
	defb 006h,030h	; df53
	defb 006h,022h	; df55
	defb 00eh,00fh	; df57
	defb 0fch,054h	; df59
	defb 0b0h,018h	; df5b
	defb 000h,008h	; df5d
	defb 0f0h,018h	; df5f
	defb 0fch,014h	; df61
	defb 03fh,00dh	; df63
	defb 00fh,0c3h	; df65
	defb 003h,0f0h	; df67
	defb 0ffh,080h	; df69
	defb 076h,00dh	; df6b
	defb 0beh,03fh	; df6d
	defb 054h,070h	; df6f
	defb 01ch,060h	; df71
	defb 00ch,060h	; df73
	defb 044h,060h	; df75
	defb 0f0h,070h	; df77
	defb 02ah,03fh	; df79
	defb 018h,00dh	; df7b
	defb 010h,000h	; df7d
	defb 018h,00fh	; df7f
	defb 028h,03fh	; df81
	defb 0b0h,0fch	; df83
	defb 0c3h,0f0h	; df85
	defb 00fh,0c0h	; df87
	defb 000h,07fh	; df89
	defb 058h,037h	; df8b
	defb 0feh,01fh	; df8d
	defb 087h,01fh	; df8f
	defb 023h,01bh	; df91
	defb 003h,01fh	; df93
	defb 0c3h,01fh	; df95
	defb 0f1h,016h	; df97
	defb 039h,03fh	; df99
	defb 018h,03fh	; df9b
	defb 018h,07bh	; df9d
	defb 018h,0ffh	; df9f
	defb 038h,03fh	; dfa1
	defb 0f0h,00fh	; dfa3
	defb 040h,003h	; dfa5
	defb 000h,000h	; dfa7
	defb 0feh,000h	; dfa9
	defb 0ech,01ah	; dfab
	defb 0f8h,07fh	; dfad
	defb 0f8h,0e1h	; dfaf
	defb 0d8h,0c4h	; dfb1
	defb 0f8h,0c0h	; dfb3
	defb 0f8h,0c3h	; dfb5
	defb 068h,08fh	; dfb7
	defb 0fch,09ch	; dfb9
	defb 0fch,018h	; dfbb
	defb 0deh,018h	; dfbd
	defb 0ffh,018h	; dfbf
	defb 0fch,01ch	; dfc1
	defb 0f0h,00fh	; dfc3
	defb 0c0h,002h	; dfc5
	defb 000h,000h	; dfc7
	defb 0f4h,0e3h	; dfc9
	defb 0b8h,02dh	; dfcb
	defb 0d1h,083h	; dfcd
	defb 0ech,070h	; dfcf
	defb 0c5h,086h	; dfd1
	defb 05ah,0c9h	; dfd3
	defb 0e6h,01ah	; dfd5
	defb 0fch,043h	; dfd7
	defb 0eah,0d1h	; dfd9
	defb 0b8h,030h	; dfdb
	defb 0fch,0cah	; dfdd
	defb 0ffh,081h	; dfdf
	defb 0ffh,09bh	; dfe1
	defb 0ffh,0c6h	; dfe3
	defb 0beh,0ebh	; dfe5
	defb 0ffh,0feh	; dfe7
	defb 0c7h,02fh	; dfe9
	defb 0b4h,01dh	; dfeb
	defb 0c1h,08bh	; dfed
	defb 00eh,037h	; dfef
	defb 061h,0a3h	; dff1
	defb 093h,05ah	; dff3
	defb 058h,067h	; dff5
	defb 0c2h,03fh	; dff7
	defb 08bh,057h	; dff9
	defb 00ch,01dh	; dffb
	defb 053h,03fh	; dffd
	defb 081h,0ffh	; dfff
	defb 0d9h,0ffh	; e001
	defb 063h,0ffh	; e003
	defb 0d7h,07dh	; e005
	defb 07fh,0ffh	; e007

; ----------------------------------------------------------------------
; DATOS fichas_128: Las de numero 0x80 en adelante
;   0xe009..0xe309  (768 bytes)
DATA_fichas_128:
	defb 0ffh,0ffh	; e009
	defb 0feh,00fh	; e00b
	defb 0d8h,003h	; e00d
	defb 0f0h,001h	; e00f
	defb 0cdh,081h	; e011
	defb 0bfh,0e0h	; e013
	defb 0b8h,0e0h	; e015
	defb 070h,070h	; e017
	defb 063h,030h	; e019
	defb 023h,020h	; e01b
	defb 060h,030h	; e01d
	defb 070h,071h	; e01f
	defb 0b8h,0e1h	; e021
	defb 0bfh,0e2h	; e023
	defb 04dh,087h	; e025
	defb 0f0h,01fh	; e027
	defb 0ffh,0ffh	; e029
	defb 0feh,00fh	; e02b
	defb 0e8h,003h	; e02d
	defb 0f0h,001h	; e02f
	defb 0cah,081h	; e031
	defb 0b0h,060h	; e033
	defb 0a0h,020h	; e035
	defb 045h,010h	; e037
	defb 008h,080h	; e039
	defb 040h,010h	; e03b
	defb 008h,080h	; e03d
	defb 045h,011h	; e03f
	defb 0a0h,021h	; e041
	defb 0b0h,063h	; e043
	defb 0cah,087h	; e045
	defb 070h,01bh	; e047
	defb 0ffh,0ffh	; e049
	defb 0bch,07fh	; e04b
	defb 0e8h,01bh	; e04d
	defb 0b3h,00eh	; e04f
	defb 0e5h,087h	; e051
	defb 05eh,043h	; e053
	defb 0ach,061h	; e055
	defb 07ch,0b0h	; e057
	defb 0b3h,0c8h	; e059
	defb 0cbh,0cch	; e05b
	defb 0efh,038h	; e05d
	defb 0b5h,031h	; e05f
	defb 0fah,0e3h	; e061
	defb 0ech,0ceh	; e063
	defb 0ffh,03fh	; e065
	defb 0ffh,0efh	; e067
	defb 0b7h,0ddh	; e069
	defb 078h,001h	; e06b
	defb 0e0h,000h	; e06d
	defb 080h,000h	; e06f
	defb 055h,050h	; e071
	defb 06eh,0a8h	; e073
	defb 076h,0f8h	; e075
	defb 07eh,0e8h	; e077
	defb 077h,0f0h	; e079
	defb 066h,0d9h	; e07b
	defb 073h,0d9h	; e07d
	defb 076h,0cah	; e07f
	defb 081h,007h	; e081
	defb 0ffh,0ffh	; e083
	defb 0f7h,0fdh	; e085
	defb 0f7h,0fdh	; e087
	defb 0deh,037h	; e089
	defb 0b0h,00fh	; e08b
	defb 0c0h,005h	; e08d
	defb 0cah,003h	; e08f
	defb 09dh,003h	; e091
	defb 0bah,083h	; e093
	defb 0b4h,085h	; e095
	defb 0bah,087h	; e097
	defb 0cdh,01fh	; e099
	defb 070h,0fbh	; e09b
	defb 0efh,0ffh	; e09d
	defb 0ffh,07fh	; e09f
	defb 0fbh,0fdh	; e0a1
	defb 0ffh,0ffh	; e0a3
	defb 0bfh,0f7h	; e0a5
	defb 0fdh,0ffh	; e0a7
	defb 0ffh,0dfh	; e0a9
	defb 0dch,00dh	; e0ab
	defb 0f0h,003h	; e0ad
	defb 04bh,001h	; e0af
	defb 0d0h,0a1h	; e0b1
	defb 0ach,040h	; e0b3
	defb 093h,060h	; e0b5
	defb 02ah,0a0h	; e0b7
	defb 097h,011h	; e0b9
	defb 0bah,0a1h	; e0bb
	defb 09fh,053h	; e0bd
	defb 0cfh,0c7h	; e0bf
	defb 0e6h,08dh	; e0c1
	defb 0e8h,03fh	; e0c3
	defb 0bfh,0feh	; e0c5
	defb 0fbh,0efh	; e0c7
	defb 000h,000h	; e0c9
	defb 07fh,0ffh	; e0cb
	defb 047h,0c7h	; e0cd
	defb 043h,087h	; e0cf
	defb 041h,007h	; e0d1
	defb 040h,007h	; e0d3
	defb 040h,006h	; e0d5
	defb 040h,005h	; e0d7
	defb 040h,004h	; e0d9
	defb 044h,045h	; e0db
	defb 046h,0c4h	; e0dd
	defb 047h,0c4h	; e0df
	defb 047h,0c6h	; e0e1
	defb 047h,0c7h	; e0e3
	defb 07fh,0ffh	; e0e5
	defb 000h,000h	; e0e7
	defb 000h,000h	; e0e9
	defb 0ffh,0ffh	; e0eb
	defb 0ffh,0c3h	; e0ed
	defb 0ffh,0c3h	; e0ef
	defb 0ffh,0c3h	; e0f1
	defb 023h,0c2h	; e0f3
	defb 085h,0c0h	; e0f5
	defb 002h,0c0h	; e0f7
	defb 030h,0c1h	; e0f9
	defb 07ah,0c3h	; e0fb
	defb 030h,0c1h	; e0fd
	defb 084h,0c0h	; e0ff
	defb 011h,0c0h	; e101
	defb 003h,0c2h	; e103
	defb 0ffh,0ffh	; e105
	defb 000h,000h	; e107
	defb 000h,000h	; e109
	defb 0ffh,0ffh	; e10b
	defb 0fch,030h	; e10d
	defb 0fch,030h	; e10f
	defb 0ffh,0f0h	; e111
	defb 01ch,030h	; e113
	defb 00ch,030h	; e115
	defb 00ch,030h	; e117
	defb 08ch,030h	; e119
	defb 0cch,030h	; e11b
	defb 08ch,030h	; e11d
	defb 00ch,030h	; e11f
	defb 00ch,030h	; e121
	defb 01ch,030h	; e123
	defb 0ffh,0ffh	; e125
	defb 000h,000h	; e127
	defb 000h,000h	; e129
	defb 07fh,0feh	; e12b
	defb 040h,002h	; e12d
	defb 040h,002h	; e12f
	defb 040h,0c2h	; e131
	defb 043h,0c2h	; e133
	defb 040h,0c2h	; e135
	defb 040h,0c2h	; e137
	defb 040h,0c2h	; e139
	defb 040h,0c2h	; e13b
	defb 040h,0c2h	; e13d
	defb 040h,0c2h	; e13f
	defb 040h,002h	; e141
	defb 040h,002h	; e143
	defb 07fh,0feh	; e145
	defb 000h,000h	; e147
	defb 000h,000h	; e149
	defb 07fh,0ffh	; e14b
	defb 07fh,0c0h	; e14d
	defb 07eh,000h	; e14f
	defb 078h,00fh	; e151
	defb 073h,030h	; e153
	defb 060h,0f0h	; e155
	defb 060h,026h	; e157
	defb 060h,02bh	; e159
	defb 060h,079h	; e15b
	defb 070h,0c6h	; e15d
	defb 078h,080h	; e15f
	defb 07eh,000h	; e161
	defb 07fh,0c0h	; e163
	defb 07fh,0ffh	; e165
	defb 000h,000h	; e167
	defb 000h,000h	; e169
	defb 0ffh,0feh	; e16b
	defb 003h,0feh	; e16d
	defb 000h,07eh	; e16f
	defb 000h,01eh	; e171
	defb 000h,08eh	; e173
	defb 000h,086h	; e175
	defb 033h,086h	; e177
	defb 0eeh,086h	; e179
	defb 044h,0c6h	; e17b
	defb 043h,00eh	; e17d
	defb 000h,01eh	; e17f
	defb 000h,07eh	; e181
	defb 003h,0feh	; e183
	defb 0ffh,0feh	; e185
	defb 000h,000h	; e187
	defb 0ffh,0ffh	; e189
	defb 080h,000h	; e18b
	defb 080h,000h	; e18d
	defb 0bfh,0cch	; e18f
	defb 0bch,0cch	; e191
	defb 0b0h,00fh	; e193
	defb 0b0h,00fh	; e195
	defb 0b8h,00fh	; e197
	defb 0bfh,0cfh	; e199
	defb 081h,0cfh	; e19b
	defb 080h,0cfh	; e19d
	defb 0b3h,0cch	; e19f
	defb 0bfh,0cch	; e1a1
	defb 080h,000h	; e1a3
	defb 080h,000h	; e1a5
	defb 0ffh,0ffh	; e1a7
	defb 0ffh,0ffh	; e1a9
	defb 000h,001h	; e1ab
	defb 000h,001h	; e1ad
	defb 0f3h,0fdh	; e1af
	defb 0f3h,0fdh	; e1b1
	defb 0c3h,00dh	; e1b3
	defb 003h,001h	; e1b5
	defb 003h,001h	; e1b7
	defb 003h,0c1h	; e1b9
	defb 0c3h,0c1h	; e1bb
	defb 0c3h,001h	; e1bd
	defb 0f3h,001h	; e1bf
	defb 0f3h,001h	; e1c1
	defb 000h,001h	; e1c3
	defb 000h,001h	; e1c5
	defb 0ffh,0ffh	; e1c7
	defb 0ffh,0ffh	; e1c9
	defb 080h,000h	; e1cb
	defb 095h,057h	; e1cd
	defb 0aah,08ah	; e1cf
	defb 095h,035h	; e1d1
	defb 0aah,0bfh	; e1d3
	defb 095h,049h	; e1d5
	defb 0aah,04bh	; e1d7
	defb 095h,059h	; e1d9
	defb 0aah,059h	; e1db
	defb 095h,07fh	; e1dd
	defb 0aah,0b0h	; e1df
	defb 095h,05ch	; e1e1
	defb 0aah,0abh	; e1e3
	defb 080h,000h	; e1e5
	defb 0ffh,0ffh	; e1e7
	defb 0ffh,0ffh	; e1e9
	defb 000h,001h	; e1eb
	defb 0f0h,001h	; e1ed
	defb 0ach,001h	; e1ef
	defb 056h,001h	; e1f1
	defb 0feh,001h	; e1f3
	defb 025h,001h	; e1f5
	defb 02dh,001h	; e1f7
	defb 065h,001h	; e1f9
	defb 055h,001h	; e1fb
	defb 0feh,001h	; e1fd
	defb 00ch,001h	; e1ff
	defb 018h,001h	; e201
	defb 0e0h,001h	; e203
	defb 000h,001h	; e205
	defb 000h,001h	; e207
	defb 0ffh,0ffh	; e209
	defb 0fbh,0efh	; e20b
	defb 0bfh,077h	; e20d
	defb 0f7h,0ffh	; e20f
	defb 0ffh,0fch	; e211
	defb 0ffh,0b9h	; e213
	defb 0deh,0f5h	; e215
	defb 0f8h,04eh	; e217
	defb 0e0h,03fh	; e219
	defb 0cch,0b1h	; e21b
	defb 072h,0c3h	; e21d
	defb 0f8h,083h	; e21f
	defb 0d3h,0a6h	; e221
	defb 0ffh,08eh	; e223
	defb 0f5h,055h	; e225
	defb 063h,0fdh	; e227
	defb 07fh,0ffh	; e229
	defb 0f7h,03dh	; e22b
	defb 0f0h,01fh	; e22d
	defb 02ch,01fh	; e22f
	defb 02eh,00bh	; e231
	defb 007h,081h	; e233
	defb 0a9h,0e1h	; e235
	defb 030h,078h	; e237
	defb 071h,09eh	; e239
	defb 0ebh,0c8h	; e23b
	defb 0e1h,063h	; e23d
	defb 0bah,02dh	; e23f
	defb 031h,03fh	; e241
	defb 01ch,017h	; e243
	defb 03eh,063h	; e245
	defb 078h,083h	; e247
	defb 0ceh,02eh	; e249
	defb 0fch,00bh	; e24b
	defb 0fah,07fh	; e24d
	defb 0eah,030h	; e24f
	defb 0fch,0fah	; e251
	defb 0bbh,0f8h	; e253
	defb 0ffh,0ceh	; e255
	defb 0dfh,004h	; e257
	defb 0fch,00dh	; e259
	defb 0feh,0cch	; e25b
	defb 0ffh,01fh	; e25d
	defb 0ffh,05fh	; e25f
	defb 0efh,0ffh	; e261
	defb 0feh,0feh	; e263
	defb 0dfh,0efh	; e265
	defb 0fbh,0ffh	; e267
	defb 0c7h,0b7h	; e269
	defb 083h,0ceh	; e26b
	defb 063h,0ffh	; e26d
	defb 087h,0f3h	; e26f
	defb 06eh,0c3h	; e271
	defb 0bbh,087h	; e273
	defb 016h,063h	; e275
	defb 039h,08bh	; e277
	defb 061h,0efh	; e279
	defb 0c1h,09fh	; e27b
	defb 0b8h,0fdh	; e27d
	defb 0c7h,0feh	; e27f
	defb 0feh,0ffh	; e281
	defb 0fch,0f7h	; e283
	defb 0ffh,0efh	; e285
	defb 0ffh,0ffh	; e287
	defb 0f2h,0ffh	; e289
	defb 0ech,01dh	; e28b
	defb 0c7h,0e0h	; e28d
	defb 0a7h,039h	; e28f
	defb 09eh,0d3h	; e291
	defb 0cch,013h	; e293
	defb 0c1h,09dh	; e295
	defb 0a8h,0d1h	; e297
	defb 006h,032h	; e299
	defb 022h,000h	; e29b
	defb 0f5h,068h	; e29d
	defb 0e0h,0a0h	; e29f
	defb 0c1h,0c3h	; e2a1
	defb 0ech,0e9h	; e2a3
	defb 071h,0f3h	; e2a5
	defb 0ffh,0fch	; e2a7
	defb 0efh,07fh	; e2a9
	defb 0fdh,0e0h	; e2ab
	defb 000h,01eh	; e2ad
	defb 01ch,0c6h	; e2af
	defb 06bh,05bh	; e2b1
	defb 008h,047h	; e2b3
	defb 039h,053h	; e2b5
	defb 07bh,058h	; e2b7
	defb 022h,022h	; e2b9
	defb 000h,000h	; e2bb
	defb 075h,015h	; e2bd
	defb 022h,0deh	; e2bf
	defb 04dh,02ch	; e2c1
	defb 081h,0fdh	; e2c3
	defb 063h,0dfh	; e2c5
	defb 0ffh,0fdh	; e2c7
	defb 017h,06fh	; e2c9
	defb 0eeh,039h	; e2cb
	defb 06ch,011h	; e2cd
	defb 06dh,0a6h	; e2cf
	defb 0e2h,071h	; e2d1
	defb 0a3h,0c7h	; e2d3
	defb 000h,083h	; e2d5
	defb 099h,05bh	; e2d7
	defb 050h,0e7h	; e2d9
	defb 09ch,0b9h	; e2db
	defb 070h,020h	; e2dd
	defb 0f3h,0adh	; e2df
	defb 069h,0f3h	; e2e1
	defb 060h,09fh	; e2e3
	defb 0e6h,0efh	; e2e5
	defb 0f9h,0feh	; e2e7
	defb 0feh,03dh	; e2e9
	defb 0bdh,0cfh	; e2eb
	defb 0fdh,0e5h	; e2ed
	defb 0f8h,0f3h	; e2ef
	defb 0d1h,039h	; e2f1
	defb 0e0h,0d5h	; e2f3
	defb 08dh,068h	; e2f5
	defb 0c1h,0c4h	; e2f7
	defb 0e2h,0f1h	; e2f9
	defb 0d4h,0d9h	; e2fb
	defb 0ffh,0f0h	; e2fd
	defb 0feh,0e1h	; e2ff
	defb 0ffh,065h	; e301
	defb 077h,0cch	; e303
	defb 0ffh,0e1h	; e305
	defb 0dfh,07bh	; e307

; ----------------------------------------------------------------------
; DATOS circuito_imola: Los datos de Imola, en el sitio de las fichas 0x98 a
;   0xA1
;   0xe309..0xe449  (320 bytes)
DATA_circuito_imola:
	defb 001h,007h,031h,05bh,002h,003h,006h,007h,064h,039h,0a1h,00ch,010h,017h,08ch,00bh	; e309  ..1[....d9......
	defb 08dh,003h,00eh,08ch,00ch,00fh,08bh,004h,003h,089h,004h,022h,039h,0b6h,00dh,011h	; e319  ..........."9...
	defb 094h,007h,007h,022h,021h,020h,0abh,015h,030h,031h,096h,004h,012h,004h,001h,08ah	; e329  ..."! ..01......
	defb 003h,002h,023h,0abh,018h,033h,025h,020h,0abh,001h,030h,026h,0a9h,007h,023h,030h	; e339  ..#..3% ..0&..#0
	defb 0b4h,005h,031h,012h,095h,002h,013h,003h,089h,005h,006h,010h,000h,088h,003h,005h	; e349  ..1.............
	defb 013h,003h,006h,010h,0ffh,0b2h,006h,047h,0b2h,006h,039h,0b2h,002h,03ch,0b2h,002h	; e359  .......G..9..<..
	defb 038h,096h,003h,080h,06eh,005h,05bh,01ah,038h,0a2h,002h,003h,05eh,01ah,046h,068h	; e369  8...n.[.8...^.Fh
	defb 01ah,002h,046h,00ah,080h,006h,001h,0bfh,002h,080h,07ch,004h,0ffh,008h,043h,023h	; e379  ..F.......|...C#
	defb 003h,017h,007h,038h,031h,015h,000h,023h,03bh,032h,001h,02dh,001h,017h,003h,023h	; e389  ...81..#;2.-...#
	defb 035h,017h,003h,023h,037h,017h,001h,00eh,073h,00dh,02eh,013h,080h,042h,001h,00bh	; e399  5..#7...s....B..
	defb 086h,012h,028h,013h,073h,008h,049h,008h,0abh,008h,080h,01dh,001h,026h,01eh,027h	; e3a9  ..(.s.I......&.'
	defb 004h,030h,00bh,00dh,019h,036h,007h,01ah,00bh,008h,02eh,013h,003h,001h,00fh,015h	; e3b9  .0...6..........
	defb 029h,008h,028h,008h,012h,036h,03ah,008h,054h,001h,02ch,036h,022h,039h,002h,006h	; e3c9  ).(..6:.T.,6"9..
	defb 009h,008h,01ah,038h,039h,018h,000h,008h,002h,00ah,03ah,008h,002h,036h,002h,038h	; e3d9  ...89.....:..6.8
	defb 004h,021h,000h,036h,037h,017h,001h,009h,014h,009h,080h,08fh,001h,00ah,000h,001h	; e3e9  .!.67...........
	defb 00dh,008h,025h,001h,0bfh,029h,0dch,01ch,001h,031h,047h,00dh,071h,036h,06bh,015h	; e3f9  ..%..)...1G.q6k.
	defb 009h,036h,030h,036h,03ah,00fh,023h,00eh,016h,008h,05bh,009h,041h,008h,048h,036h	; e409  .606:.#...[.A.H6
	defb 029h,009h,038h,02dh,001h,036h,038h,017h,001h,036h,00dh,023h,02bh,036h,016h,015h	; e419  ).8-.68..6.#+6..
	defb 024h,00ah,06ah,00ch,08ch,00dh,021h,013h,054h,00ah,05ah,00eh,00bh,013h,080h,092h	; e429  $.j...!.T.Z.....
	defb 001h,039h,041h,015h,033h,014h,074h,036h,03ah,017h,001h,006h,080h,099h,001h,0ffh	; e439  .9A.3.t6:.......

; ----------------------------------------------------------------------
; DATOS fichas_3: Las fichas 0xA2 a 0xAC
;   0xe449..0xe5a9  (352 bytes)
DATA_fichas_3:
	defb 000h,000h	; e449
	defb 07fh,0ffh	; e44b
	defb 07fh,0ffh	; e44d
	defb 07fh,0feh	; e44f
	defb 07fh,0feh	; e451
	defb 071h,0c6h	; e453
	defb 07ch,082h	; e455
	defb 060h,092h	; e457
	defb 040h,010h	; e459
	defb 04ch,010h	; e45b
	defb 040h,082h	; e45d
	defb 062h,0c2h	; e45f
	defb 07fh,0f2h	; e461
	defb 07fh,0c4h	; e463
	defb 07fh,0ffh	; e465
	defb 000h,000h	; e467
	defb 000h,000h	; e469
	defb 0ffh,0ffh	; e46b
	defb 03fh,0ffh	; e46d
	defb 05fh,0ffh	; e46f
	defb 07fh,0ffh	; e471
	defb 071h,0feh	; e473
	defb 07ch,0f9h	; e475
	defb 060h,0e6h	; e477
	defb 000h,09bh	; e479
	defb 004h,0e3h	; e47b
	defb 040h,0f8h	; e47d
	defb 062h,0feh	; e47f
	defb 07fh,0ffh	; e481
	defb 0ffh,0ffh	; e483
	defb 0ffh,0ffh	; e485
	defb 000h,000h	; e487
	defb 000h,000h	; e489
	defb 0ffh,0feh	; e48b
	defb 0ffh,0feh	; e48d
	defb 0e7h,0feh	; e48f
	defb 099h,0feh	; e491
	defb 066h,07eh	; e493
	defb 09dh,09eh	; e495
	defb 06eh,066h	; e497
	defb 0f9h,098h	; e499
	defb 06bh,0a6h	; e49b
	defb 028h,01eh	; e49d
	defb 066h,07eh	; e49f
	defb 099h,0feh	; e4a1
	defb 0e7h,0feh	; e4a3
	defb 0ffh,0feh	; e4a5
	defb 000h,000h	; e4a7
	defb 0c0h,007h	; e4a9
	defb 000h,001h	; e4ab
	defb 000h,001h	; e4ad
	defb 028h,000h	; e4af
	defb 01ch,001h	; e4b1
	defb 000h,0a8h	; e4b3
	defb 014h,055h	; e4b5
	defb 02ch,08ch	; e4b7
	defb 014h,045h	; e4b9
	defb 02ch,0a8h	; e4bb
	defb 014h,051h	; e4bd
	defb 02ch,0b0h	; e4bf
	defb 03ch,0f1h	; e4c1
	defb 000h,000h	; e4c3
	defb 000h,001h	; e4c5
	defb 0c0h,007h	; e4c7
	defb 000h,000h	; e4c9
	defb 000h,000h	; e4cb
	defb 01fh,0d5h	; e4cd
	defb 02fh,0ffh	; e4cf
	defb 01fh,0ffh	; e4d1
	defb 02fh,0ffh	; e4d3
	defb 018h,04ah	; e4d5
	defb 029h,0cah	; e4d7
	defb 019h,0c2h	; e4d9
	defb 028h,04ah	; e4db
	defb 01fh,0ffh	; e4dd
	defb 02fh,0ffh	; e4df
	defb 01fh,0ffh	; e4e1
	defb 02fh,0eah	; e4e3
	defb 000h,000h	; e4e5
	defb 000h,000h	; e4e7
	defb 000h,000h	; e4e9
	defb 000h,000h	; e4eb
	defb 055h,000h	; e4ed
	defb 0aah,000h	; e4ef
	defb 0fdh,03fh	; e4f1
	defb 0ffh,0ffh	; e4f3
	defb 014h,089h	; e4f5
	defb 050h,0a9h	; e4f7
	defb 010h,089h	; e4f9
	defb 056h,099h	; e4fb
	defb 0ffh,0ffh	; e4fd
	defb 0feh,03fh	; e4ff
	defb 055h,000h	; e501
	defb 0aah,000h	; e503
	defb 000h,000h	; e505
	defb 000h,000h	; e507
	defb 000h,001h	; e509
	defb 000h,001h	; e50b
	defb 003h,0f9h	; e50d
	defb 0ffh,0f9h	; e50f
	defb 0ffh,0f9h	; e511
	defb 0ffh,0f9h	; e513
	defb 08dh,039h	; e515
	defb 024h,039h	; e517
	defb 024h,039h	; e519
	defb 08ch,0b9h	; e51b
	defb 0ffh,0f9h	; e51d
	defb 0ffh,0f9h	; e51f
	defb 0ffh,0f9h	; e521
	defb 003h,0f9h	; e523
	defb 000h,001h	; e525
	defb 000h,001h	; e527
	defb 000h,000h	; e529
	defb 07fh,0feh	; e52b
	defb 07fh,0feh	; e52d
	defb 055h,0feh	; e52f
	defb 06ah,086h	; e531
	defb 075h,006h	; e533
	defb 07ah,006h	; e535
	defb 07ch,046h	; e537
	defb 078h,006h	; e539
	defb 070h,006h	; e53b
	defb 060h,0c6h	; e53d
	defb 041h,0c6h	; e53f
	defb 07fh,0feh	; e541
	defb 07fh,0feh	; e543
	defb 07fh,0feh	; e545
	defb 000h,000h	; e547
	defb 000h,000h	; e549
	defb 0aah,0aah	; e54b
	defb 055h,055h	; e54d
	defb 0aah,0aah	; e54f
	defb 055h,055h	; e551
	defb 0ach,0eeh	; e553
	defb 055h,0bdh	; e555
	defb 0bch,0ach	; e557
	defb 035h,0edh	; e559
	defb 0bch,0ceh	; e55b
	defb 041h,0c1h	; e55d
	defb 0aah,0eah	; e55f
	defb 055h,015h	; e561
	defb 0aah,0aah	; e563
	defb 055h,055h	; e565
	defb 000h,000h	; e567
	defb 000h,000h	; e569
	defb 0aah,0abh	; e56b
	defb 055h,055h	; e56d
	defb 0ceh,0ebh	; e56f
	defb 0ddh,0d5h	; e571
	defb 02ch,007h	; e573
	defb 0ddh,0cbh	; e575
	defb 0cch,0dfh	; e577
	defb 0ddh,0dbh	; e579
	defb 0ceh,0cfh	; e57b
	defb 011h,011h	; e57d
	defb 0aah,0abh	; e57f
	defb 055h,055h	; e581
	defb 0aah,0abh	; e583
	defb 055h,055h	; e585
	defb 000h,000h	; e587
	defb 002h,040h	; e589
	defb 031h,08ch	; e58b
	defb 000h,09dh	; e58d
	defb 00dh,008h	; e58f
	defb 034h,0a4h	; e591
	defb 02ah,008h	; e593
	defb 010h,003h	; e595
	defb 004h,090h	; e597
	defb 042h,004h	; e599
	defb 008h,0b2h	; e59b
	defb 027h,00ah	; e59d
	defb 00bh,008h	; e59f
	defb 021h,041h	; e5a1
	defb 000h,002h	; e5a3
	defb 016h,018h	; e5a5
	defb 08eh,088h	; e5a7
