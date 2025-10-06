/*
 * nema 17 motor.cpp
 *
 * Created: 7/17/2021 2:25:49 PM
 * Author : Kamal
 */ 

#define F_CPU 1000000L
#include <avr/io.h>
#include <util/delay.h>
#include <avr/interrupt.h>

volatile int dir = 0;

void rotate90(){

	for(int i=0; i<50; i++){
		PORTC |= (1 << 1);
		_delay_ms(50);
		PORTC &= ~(1 << 1);
		_delay_ms(50);
	}	
}

ISR(INT2_vect){

	//set direction pin
	if(dir == 0) PORTC |= (1 << 0);
	else PORTC &= ~(1 << 0);	

	dir = 1-dir;	
	
	//rotate
	rotate90();
	_delay_ms(50);
	GIFR |= (1 << INTF2);
}

int main(void)
{
	DDRC |= (1 << 0) | (1 << 1);
	DDRD |= (1 << 7);

	//JTAG
	MCUCSR |= (1 << JTD);
	MCUCSR |= (1 << JTD);	

	//working
	PORTD |= (1 << 7);

	//INT2
	GICR |= (1 << INT2);
	MCUCSR |= (1 << ISC2);

	sei();

    /* Replace with your application code */
    while (1) 
    {
    }
}

