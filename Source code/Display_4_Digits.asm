/*
 * Display_4_Digits.asm
 *
 *  Created: 23.6.2025 ?. 14:56:38
 *   Author: Hristo
 */ 

 .include "m328pbdef.inc"

;Registers
;.def low_byte   = r16	;ADC low
;.def high_byte  = r17	;ADC high
;.def temp		= r18	;General purpose register

.def zero_register = r26
.def temp_low = r28
.def temp_high = r29

.def digit0		= r19	;1000s
.def digit1		= r20	;100s
.def digit2		= r21	;10s
.def digit3		= r22	;1s

.def segment_value= r23		; Value pointed to the display table
.def value_low = r24		; low byte of value during conversion
.def value_high = r25		; high byte of value during conversion
 

;Segment table
.org 0x0100
digit_table:
    .db 192, 249, 164, 176, 153, 146, 130, 248, 128, 144

;Display ports
display_init:
	ldi zero_register, 0x00
    ldi temp, 0xFF
    out DDRD, temp         ;Turn on all Pins on Port D
    ldi temp, 0b00011110
    out DDRC, temp         ;Turn on PC1, PC2, PC3, PC4
    ret

;Convert and display ADC Value
display_number:
	clr digit0
    clr digit1
    clr digit2
    clr digit3

    mov value_low, low_byte
    mov value_high, high_byte

	mov temp_low, value_low
	mov temp_high, value_high

;//=========================================

digit1000:
	subi value_low, low(1000)
	sbci value_high, high(1000)
	;check if desired number is over 1000

	brcs digit100_before
	;if the carry_flag is on, call the digit100 func

	inc digit0
	mov temp_low, value_low
	mov temp_high, value_high

	rjmp digit1000

;//=========================================
digit100_before:
	mov value_low, temp_low
	mov value_high, temp_high
digit100:
	subi value_low, low(100)
	sbci value_high, high(100)
	;check if desired number is over 100

	brcs digit10_before
	;if the carry_flag is on, call the digit10 func

	inc digit1
	mov temp_low, value_low
	mov temp_high, value_high

	rjmp digit100

;//=========================================
digit10_before:
	mov value_low, temp_low
	mov value_high, temp_high
digit10:
	subi value_low, low(10)
	sbci value_high, high(10)
	;check if desired number is over 10

	brcs digit1_func_before
	;if the carry_flag is on, call the digit1 func

	inc digit2
	mov temp_low, value_low
	mov temp_high, value_high

	rjmp digit10

;//=========================================
digit1_func_before:
	mov value_low, temp_low
	mov value_high, temp_high
digit1_func:
	mov digit3, value_low

	;refresh display once
	rcall refresh_display


;Refresh display
refresh_display:
	;Digit 0 (1000s)
	ldi temp, 0b11111101	;turn PC1 high
	out PORTC, temp

	mov temp, digit0		 ;Moves the 1000s value
	rcall segout             ; convert DEC -> BIN
    rcall short_delay        ; wait ~1ms

	ldi temp, 0b11111111
    out PORTC, temp

	;//================================================//

	;Digit 1 (100s)
	ldi temp, 0b11111011	;turn PC2 high
	out PORTC, temp

	mov temp, digit1		 ;Moves the 100s value
	rcall segout             ; convert DEC -> BIN
    rcall short_delay        ; wait ~1ms

	ldi temp, 0b11111111
    out PORTC, temp

	;//================================================//

	;Digit 2 (10s)
	ldi temp, 0b11110111	;turn PC3 high
	out PORTC, temp

	mov temp, digit2		 ;Moves the 10s value
	rcall segout             ; convert DEC -> BIN
    rcall short_delay        ; wait ~1ms

	ldi temp, 0b11111111
    out PORTC, temp

	;//================================================//

	;Digit 3 (1s)
	ldi temp, 0b11101111	;turn PC4 high
	out PORTC, temp

	mov temp, digit3		 ;Moves the 1s value
	rcall segout             ; convert DEC -> BIN
    rcall short_delay        ; wait ~1ms

	ldi temp, 0b11111111
    out PORTC, temp

;Display number to the 7-seg display
segout:
    ldi r30, low(digit_table * 2)   
	; Load low byte of table address (FLASH word addr ? 2)
    ldi r31, high(digit_table * 2)  
	; Load high byte of table address

    add r30, temp     ; Add digit index (in temp = r18) to ZL
    adc r31, zero_register      ; r1 is always zero — used instead of __zero_reg__

    lpm temp, Z       ; Load pattern into r16
    out PORTD, temp   ; Output to segment port

    ret

;Delay between updates
short_delay:
	ldi temp, 100
delay_loop:
	dec temp
	brne delay_loop
	ret

