/*
 * _6_LED.asm
 *
 *  Created: 24.6.2025 ?. 15:29:17
 *   Author: Hristo
 */ 

  .include "m328pbdef.inc"

  .def value_low = r28;
  .def value_high = r29;
  .def temp = r27

 led_init:
	ldi temp, 0b00111111
	out DDRB, temp
	ldi temp, 0b00000000
	out PORTB, temp
	ret

led_main:
	ldi temp, 0b00000000

	check_20:
		mov value_low, low_byte
		mov value_high, high_byte
		
		subi value_low, low(20)
		sbci value_high, high(20)

		brlo skip1
		ldi temp, 0b00000001		;TURN ON LED2
	skip1:

	check_200:
		mov value_low, low_byte
		mov value_high, high_byte
		
		subi value_low, low(200)
		sbci value_high, high(200)

		brlo skip2
		ldi temp, 0b00000010		;TURN ON LED3
	skip2:

	check_400:
		mov value_low, low_byte
		mov value_high, high_byte
		
		subi value_low, low(400)
		sbci value_high, high(400)

		brlo skip3
		ldi temp, 0b00000100		;TURN ON LED4
	skip3:

	check_600:
		mov value_low, low_byte
		mov value_high, high_byte
		
		subi value_low, low(600)
		sbci value_high, high(600)

		brlo skip4
		ldi temp, 0b00001000		;TURN ON LED5
	skip4:

	check_800:
		mov value_low, low_byte
		mov value_high, high_byte
		
		subi value_low, low(800)
		sbci value_high, high(800)

		brlo skip5
		ldi temp, 0b00010000		;TURN ON LED6
	skip5:

	check_1000:
		mov value_low, low_byte
		mov value_high, high_byte
		
		subi value_low, low(1000)
		sbci value_high, high(1000)

		brlo skip6
		ldi temp, 0b00100000		;TURN ON LED6
	skip6:

	display_led:
		out PORTB, temp
		ret