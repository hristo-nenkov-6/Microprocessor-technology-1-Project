/*
 * AsmFile1.asm
 *
 *  Created: 23.6.2025 ?. 15:44:38
 *   Author: Hristo
 */ 

.include "m328pbdef.inc"

.include "Display_4_Digits.asm"
.include "Read_Potentiometer_Values.asm"
.include "6_LED.asm"

.org 0x0000
    rjmp reset

reset:
    rcall adc_init
    rcall display_init
	rcall led_init

main_loop:
    rcall adc_read
    rcall display_number
	rcall led_main
    rjmp main_loop