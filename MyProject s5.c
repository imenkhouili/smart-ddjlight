// ================= LCD =================
sbit LCD_RS at RD0_bit;
sbit LCD_EN at RD1_bit;
sbit LCD_D4 at RD4_bit;
sbit LCD_D5 at RD5_bit;
sbit LCD_D6 at RD6_bit;
sbit LCD_D7 at RD7_bit;

sbit LCD_RS_Direction at TRISD0_bit;
sbit LCD_EN_Direction at TRISD1_bit;
sbit LCD_D4_Direction at TRISD4_bit;
sbit LCD_D5_Direction at TRISD5_bit;
sbit LCD_D6_Direction at TRISD6_bit;
sbit LCD_D7_Direction at TRISD7_bit;

// ================= SORTIES =================
#define LED1 RC0_bit
#define LED2 RC1_bit
#define LED3 RC2_bit
#define MOTEUR RC3_bit
#define LED4 RC4_bit
#define BUZZER RC5_bit

// ================= VARIABLES =================
unsigned char mode = 0;
unsigned char old_mode = 255;
unsigned int CS, CL;
unsigned int i;

// ================= INTERRUPTION =================
void interrupt() {

    if(INTF_bit) { mode = 1; INTF_bit = 0; }

    if(RBIF_bit) {
        PORTB;

        if(RB4_bit == 0) mode = 2;
        if(RB5_bit == 0) mode = 0;

        if(RB7_bit == 0) {
            mode = 0;
            TMR0 = 0;
        }

        RBIF_bit = 0;
    }
}

// ================= MAIN =================
void main() {

    ADCON1 = 0x06;
    ADC_Init();

    TRISA = 0xFF;
    TRISB = 0xFF;
    TRISC = 0x00;
    TRISD = 0x00;

    PORTC = 0;

    // TIMER0 compteur RA4
    OPTION_REG = 0b00100000;
    TMR0 = 0;

    GIE_bit = 1;
    INTE_bit = 1;
    RBIE_bit = 1;

    PORTB;

    Lcd_Init();
    Lcd_Cmd(_LCD_CLEAR);

    while(1) {

        // ================= PAUSE TP5 =================
        if(TMR0 >= 3) {

            LED1=0; LED2=0; LED3=0; LED4=0;
            BUZZER=0;
            MOTEUR=0;

            Lcd_Cmd(_LCD_CLEAR);
            Lcd_Out(1,1,"Pause...");

            Delay_ms(5000);

            TMR0 = 0;
            old_mode = 255;
            Lcd_Cmd(_LCD_CLEAR);
        }

        // ================= CAPTEURS =================
        CS = ADC_Read(0);
        CL = ADC_Read(1);

        // ================= LCD MODE =================
        if(mode != old_mode) {

            Lcd_Cmd(_LCD_CLEAR);

            if(mode == 0) Lcd_Out(1,1,"CHILL Mode");
            if(mode == 1) Lcd_Out(1,1,"PARTY Mode");
            if(mode == 2) Lcd_Out(1,1,"DJ Mode");

            old_mode = mode;
        }

        // ================= CHILL =================
        if(mode == 0) {

            LED1=1; LED2=0; LED3=0; LED4=0; Delay_ms(200);
            LED1=0; LED2=1; LED3=0; LED4=0; Delay_ms(200);
            LED1=0; LED2=0; LED3=1; LED4=0; Delay_ms(200);
            LED1=0; LED2=0; LED3=0; LED4=1; Delay_ms(200);
        }

        // ================= PARTY =================
        else if(mode == 1) {

            // ETAT 1
            LED1=1; LED2=0; LED3=1; LED4=0;
            BUZZER=1; Delay_ms(100); BUZZER=0;

            if(CL < 700) MOTEUR=1; else MOTEUR=0;

            if(CS >= 500) Delay_ms(250);
            else Delay_ms(400);

            // ETAT 2
            LED1=0; LED2=1; LED3=0; LED4=1;
            BUZZER=1; Delay_ms(100); BUZZER=0;

            if(CL < 700) MOTEUR=1; else MOTEUR=0;

            if(CS >= 500) Delay_ms(250);
            else Delay_ms(400);
        }

        // ================= DJ =================
        else if(mode == 2) {

            // PHASE RAPIDE (4s)
            if(CS >= 500) {

                for(i=0;i<40;i++) {

                    LED1=1; LED2=1; LED3=1; LED4=1;

                    BUZZER=1; Delay_ms(50);
                    BUZZER=0; Delay_ms(50);

                    if(CL < 700) MOTEUR=1;
                    else MOTEUR=0;
                }
            }
            else {

                for(i=0;i<16;i++) {

                    LED1=1; LED2=1; LED3=1; LED4=1;

                    BUZZER=1; Delay_ms(50);
                    BUZZER=0; Delay_ms(200);

                    if(CL < 700) MOTEUR=1;
                    else MOTEUR=0;
                }
            }

            // DROP 1s
            LED1=1; LED2=1; LED3=1; LED4=1;
            BUZZER=1;

            if(CL < 700) MOTEUR=1;

            Delay_ms(1000);

            BUZZER=0;
            MOTEUR=0;
        }
    }
}