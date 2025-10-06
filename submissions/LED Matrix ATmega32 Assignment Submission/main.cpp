/*
 * offline.cpp
 *
 * Created: 5/27/2021 8:40:19 PM
 * Author : Kamal
 */ 

#define F_CPU 1000000

#include <avr/io.h>
#include <util/delay.h>
#include <avr/interrupt.h>


volatile uint8_t mode = -1;
int data[] = {	
	0b10000001,
	0b10000001,
	0b11110011,
	0b11100111,
	0b11001111,
	0b10011111,
	0b10000001,
	0b10000001
};

ISR(INT1_vect){
	
	if(mode == -1) mode = 0;
	else mode== 0 ? mode = 1 : mode = 0;
}

void print(){
	for(int i=0; i<8; i++){
		PORTC = 1 << i;
		PORTB = data[i];
		_delay_ms(1);
	}
}

void edit(){
	
	for(int i=0; i<8; i++){
		int x = data[i];
		int b = x % 2;
		x = x >> 1;
		x |= (b << 7);
		data[i] = x;
	}
}

int main(void)
{
	DDRD = 0b00000000;
	DDRB = 0b11111111;
	DDRC = 0b11111111;
	
	
	PORTD = (1 << 3);
	GICR = (1 << INT1);
	MCUCR |= (1 << ISC10) | (1 << ISC11);
	sei();
	
	
    /* Replace with your application code */
    while (1) 
    {		
		
		if(mode == 1) edit();
		
		for(int i=0; i<50; i++) 
			print();
    }
}

