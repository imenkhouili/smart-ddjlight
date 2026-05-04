#include "lcd_cfg.h"
#define LED1   RC0_bit
#define LED2   RC1_bit
#define LED3   RC2_bit
#define MOTEUR RC3_bit
#define LED4   RC4_bit
#define BUZZER RC5_bit

unsigned char mode     = 0;
unsigned char old_mode = 255;
unsigned char chill_i  = 0;
unsigned char dj_t     = 0;
unsigned int  CS, CL;

void interrupt() {
    if(INTF_bit) {
        mode  = 1;
        PORTC = 0;
        dj_t  = 0;
        INTF_bit = 0;
    }
    if(RBIF_bit) {
        unsigned char pb = PORTB;
        if((pb & 0x10) == 0) { mode=2; PORTC=0; dj_t=0; }
        if((pb & 0x20) == 0) { mode=0; PORTC=0; }
        if((pb & 0x80) == 0) { mode=0; PORTC=0; TMR0=0; }
        RBIF_bit = 0;
    }
}

unsigned char safe_delay(unsigned int ms, unsigned char em) {
    unsigned int i;
    for(i = 0; i < ms/10; i++) {
        if(mode != em) return 0;
        Delay_ms(10);
    }
    return 1;
}

void update_lcd() {
    if(mode != old_mode) {
        Lcd_Cmd(_LCD_CLEAR);
        Lcd_Cmd(_LCD_CURSOR_OFF);
        if(mode == 0)      Lcd_Out(1,1,"CHILL Mode ");
        else if(mode == 1) Lcd_Out(1,1,"PARTY Mode ");
        else if(mode == 2) Lcd_Out(1,1,"DJ Mode    ");
        old_mode = mode;
    }
}

void check_pause() {
    if(TMR0 >= 3) {
        PORTC = 0;
        Lcd_Cmd(_LCD_CLEAR);
        Lcd_Cmd(_LCD_CURSOR_OFF);
        Lcd_Out(1,1,"Pause...   ");
        TMR0 = 0;
        Delay_ms(5000);
        old_mode = 255;  // forcer rafraichissement LCD apres pause
    }
}

void main() {
    ADCON1 = 0x06;
    TRISA  = 0xFF;
    TRISB  = 0xFF;
    TRISC  = 0x00;
    TRISD  = 0x00;
    PORTC  = 0;
    PORTD  = 0;
    PORTB  = 0xFF;
    OPTION_REG = 0b00101000;
    OPTION_REG.F7 = 0;
    TMR0 = 0;
    INTCON.GIE  = 1;
    INTCON.INTE = 1;
    INTCON.RBIE = 1;
    INTCON.T0IE = 0;
    INTF_bit    = 0;
    RBIF_bit    = 0;
    TMR0IF_bit  = 0;
    ADC_Init();
    Lcd_Init();
    Lcd_Cmd(_LCD_CLEAR);
    Lcd_Cmd(_LCD_CURSOR_OFF);
    Lcd_Out(1,1,"CHILL Mode ");

    while(1) {
        check_pause();
        update_lcd();  // ? affiche seulement si mode change

        CS = ADC_Read(0);
        CL = ADC_Read(1);

        if(mode == 0) {
            switch(chill_i % 4) {
                case 0: PORTC=0b00000001; break;
                case 1: PORTC=0b00000010; break;
                case 2: PORTC=0b00000100; break;
                case 3: PORTC=0b00010000; break;
            }
            chill_i++;
            safe_delay(200, 0);
        }
        else if(mode == 1) {
            PORTC = 0b00000101;
            if(CL < 700) MOTEUR=1; else MOTEUR=0;
            BUZZER = 1;
            if(!safe_delay(100, 1)) { PORTC=0; continue; }
            BUZZER = 0;
            if(CS >= 500) { if(!safe_delay(150, 1)) { PORTC=0; continue; } }
            else          { if(!safe_delay(300, 1)) { PORTC=0; continue; } }
            PORTC = 0b00010010;
            if(CL < 700) MOTEUR=1; else MOTEUR=0;
            BUZZER = 1;
            if(!safe_delay(100, 1)) { PORTC=0; continue; }
            BUZZER = 0;
            if(CS >= 500) { if(!safe_delay(150, 1)) { PORTC=0; continue; } }
            else          { if(!safe_delay(300, 1)) { PORTC=0; continue; } }
        }
        else if(mode == 2) {
            if(dj_t < 40) {
                PORTC = 0b00010111;
                if(CL < 700) MOTEUR=1; else MOTEUR=0;
                BUZZER = 1;
                if(!safe_delay(50, 2))  { PORTC=0; continue; }
                BUZZER = 0;
                PORTC = 0;
                if(CL < 700) MOTEUR=1; else MOTEUR=0;
                if(CS >= 500) { if(!safe_delay(50,  2)) { PORTC=0; continue; } }
                else          { if(!safe_delay(200, 2)) { PORTC=0; continue; } }
                dj_t++;
            }
            else {
                PORTC = 0b00110111;
                if(CL < 700) MOTEUR=1; else MOTEUR=0;
                if(!safe_delay(1000, 2)) { PORTC=0; continue; }
                PORTC = 0;
                dj_t  = 0;
            }
        }
    }
}