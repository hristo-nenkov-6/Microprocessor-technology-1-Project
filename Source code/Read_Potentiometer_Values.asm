;
; AssemblerApplication1.asm
;
; Created: 23.6.2025 г. 12:44:07
; Author : Hristo
;

.include "m328pbdef.inc"

;Setup
.def temp = r18;
.def low_byte = r16;
.def high_byte = r17;


;Main program for reading potentimeter values
adc_init:
	ldi temp, (1 << REFS0)
    sts ADMUX, temp
	;Configuring the ADC to use 5V as a refference value

	ldi temp, (1 << ADEN) | (1 << ADPS2) | (1 << ADPS1)
	sts ADCSRA, temp
	;Enable ADC hardware (1 << ADEN)
	;Slow down the ADC clock to acceptable rate (1 << ADPS2 | 1 << ADPS1)
	;ADCSRA = ADC Control and Status register

	ret

adc_read:
	lds temp, ADCSRA
	ori temp, (1 << ADSC)
	sts ADCSRA, temp
	;Basically starts the ADC readings
	;ADSC starts a single ADC read
	
	call adc_wait

	ret

adc_wait:
	lds temp, ADCSRA
	sbrc temp, ADSC
	rjmp adc_wait
	;sbrc = Skip If Bit in Register is Clear
	;This loop is waiting until the ADSC becomes 0 (reading is over) 

	lds low_byte, ADCL
	lds high_byte, ADCH
	;loads 0-7 bits in r16
	;loads 8-9 bits in r17
	;the result is 10-bit, and our registers are 8-bit

	ret