/*
 * counter.cpp
 *
 * Created: 5/27/2021 7:00:24 PM
 * Author : Kamal
 */ 

#define F_CPU 1000000

#include <avr/io.h>
#include <util/delay.h>

int main(void)
{
	
	DDRA = 0b00000000;
	DDRC = 0b11000011;

	int x = 0;
	int dir = 1;

    /* Replace with your application code */
    while (1) 
    {
		int inp = PINA;
		inp = inp & (0b00000001);
		
		if(inp == 1){
			
			x = (x + 16 + dir) % 16;
			
			int v = 0;
			int temp = x;
			int b;
			
			b = temp % 2;
			v |= b;
			temp /= 2;
			
			b = temp % 2;
			v |= b << 1;
			temp /= 2;
			
			b = temp % 2;
			v |= b << 6;
			temp /= 2;
			
			b = temp % 2;
			v |= b << 7;
			temp /= 2;
			
			PORTC = v;
			_delay_ms(500);			
		}  
		
		
		inp = PINA;
		inp = (inp & (0b10000000)) >> 7;
		
		if(inp == 1) {
			if(dir == -1) dir = 1;
			else dir = -1;
			
			_delay_ms(500);
		}
    }
}

