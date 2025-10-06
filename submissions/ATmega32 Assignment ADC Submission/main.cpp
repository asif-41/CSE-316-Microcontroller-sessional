/*
 * offline.cpp
 *
 * Created: 5/28/2021 12:09:55 PM
 * Author : Kamal
 */ 

#define F_CPU 1000000

#define D4 eS_PORTD4
#define D5 eS_PORTD5
#define D6 eS_PORTD6
#define D7 eS_PORTD7
#define RS eS_PORTC6
#define EN eS_PORTC7

#include <avr/io.h>
#include <util/delay.h>
#include <avr/interrupt.h>
#include "lcd.h"


void show(float data){
	
	char dataString[15] = "Voltage: 0.00";
	
	dataString[9] = ( (int) data ) + '0';
	dataString[11] = ( ( (int) (data * 10) ) % 10 ) + '0';
	dataString[12] = ( ( (int) (data * 100) ) % 10 ) + '0';
		
	Lcd4_Set_Cursor(1, 1);
	Lcd4_Write_String(dataString);
	_delay_ms(50);
}

int main(void)
{
	float stepSize = 4 / (pow(2, 10));
	
	DDRC = 0xFF;
	DDRD = 0xFF;
	
	Lcd4_Init();
	
	ADMUX = 0b00000001;
	ADCSRA = 0b10000000;
	
    /* Replace with your application code */
    while (1) 
    {	
		ADCSRA |= ( 1 << ADSC );	
		while( ADCSRA & ( 1 << ADSC ) ) {
			
		}
		
		int data;
		int result;
		
		data = ADCL;
		result = data;
		
		data = ADCH;
		result |= ( data & (0b00000011) ) << 8;
		
		show( (float) (result * stepSize) );
    }
}

