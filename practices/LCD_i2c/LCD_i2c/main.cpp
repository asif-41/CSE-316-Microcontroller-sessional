/*
 * LCD_i2c.cpp
 *
 * Created: 7/19/2021 5:55:58 AM
 * Author : Kamal
 */ 

#define F_CPU 1000000L
#include <avr/io.h>
#include "i2c.h"
#include "LCD_I2C.h"
#include <util/delay.h>

int main(void)
{
	i2c_init();
	i2c_start();
	i2c_write(0x70);
	lcd_init();
	
    /* Replace with your application code */
    while (1) 
    {
		lcd_cmd(0x80);
		lcd_msg("hehe");
		lcd_cmd(0xC3);
		lcd_msg("i2c");
    }
}

