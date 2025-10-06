/*
 * Demo.cpp
 *
 * Created: 4/6/2021 11:08:42 AM
 * Author : Kamal
 */

#define F_CPU 1000000

#include <avr/io.h>
#include <util/delay.h>

int plug(int c, int d){
	
	int ret = 0;
	
	int a;
	
	a = 0;
	a = c % 2;
	c = c >> 1;
	
	if(a) ret = ret | 0b00000001;
	
	a = 0;
	a = c % 2;
	c = c >> 1;
	
	if(a) ret = ret | 0b00000010;
	
	a = 0;
	a = c % 2;
	c = c >> 1;
	
	if(a) ret = ret | 0b01000000;
	
	a = 0;
	a = c % 2;
	c = c >> 1;
	
	if(a) ret = ret | 0b10000000;
	
	if(d==1) ret = ret | 0b00010000;
	
	return ret;
	
}

int main(void)
{
    /* Replace with your application code */
	
	/*
	Suppose you have 4 LEDs connected to Pin 0, 1, 6, and 7 of Port C. Implement a 4 bit counter using these 4 LEDs. You have 2 push-buttons X & Y. 
	When X is pressed, update the value of the counter. When Y is pressed, toggle the direction of counting (UP/DOWN) and complement the value of the counter. 
	Connect X & Y as an active low switch to Port A. You have another LED connected to Pin 4 of Port C. Keep it ON during UP counting and OFF during DOWN counting.
	*/
	
	DDRA = 0b00000000;
	DDRC = 0b11010011;
	
	unsigned int d = 1;
	unsigned int c = 0;
	
	c = 1 << 4;
	PORTC = c;
	
    while (1) 
    {
		
		unsigned char in = PINC;
		
		if(in & 0b00000100){
			c = (c+d) % 16;
			
			PORTC = plug(c,d);
			_delay_ms(500);
		}
		else if(in & 0b00001000){
			
			c = c ^ 0b00001111;
			
			if(d == 1) {
				d = -1;
			}
			else {
				d = 1;
			}
			PORTC = plug(c,d);
			
			_delay_ms(500);
		}
		
    }
}

