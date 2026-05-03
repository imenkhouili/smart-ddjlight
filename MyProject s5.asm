
_interrupt:
	MOVWF      R15+0
	SWAPF      STATUS+0, 0
	CLRF       STATUS+0
	MOVWF      ___saveSTATUS+0
	MOVF       PCLATH+0, 0
	MOVWF      ___savePCLATH+0
	CLRF       PCLATH+0

;MyProject s5.c,31 :: 		void interrupt() {
;MyProject s5.c,33 :: 		if(INTF_bit) { mode = 1; INTF_bit = 0; }
	BTFSS      INTF_bit+0, BitPos(INTF_bit+0)
	GOTO       L_interrupt0
	MOVLW      1
	MOVWF      _mode+0
	BCF        INTF_bit+0, BitPos(INTF_bit+0)
L_interrupt0:
;MyProject s5.c,35 :: 		if(RBIF_bit) {
	BTFSS      RBIF_bit+0, BitPos(RBIF_bit+0)
	GOTO       L_interrupt1
;MyProject s5.c,38 :: 		if(RB4_bit == 0) mode = 2;
	BTFSC      RB4_bit+0, BitPos(RB4_bit+0)
	GOTO       L_interrupt2
	MOVLW      2
	MOVWF      _mode+0
L_interrupt2:
;MyProject s5.c,39 :: 		if(RB5_bit == 0) mode = 0;
	BTFSC      RB5_bit+0, BitPos(RB5_bit+0)
	GOTO       L_interrupt3
	CLRF       _mode+0
L_interrupt3:
;MyProject s5.c,41 :: 		if(RB7_bit == 0) {
	BTFSC      RB7_bit+0, BitPos(RB7_bit+0)
	GOTO       L_interrupt4
;MyProject s5.c,42 :: 		mode = 0;
	CLRF       _mode+0
;MyProject s5.c,43 :: 		TMR0 = 0;
	CLRF       TMR0+0
;MyProject s5.c,44 :: 		}
L_interrupt4:
;MyProject s5.c,46 :: 		RBIF_bit = 0;
	BCF        RBIF_bit+0, BitPos(RBIF_bit+0)
;MyProject s5.c,47 :: 		}
L_interrupt1:
;MyProject s5.c,48 :: 		}
L_end_interrupt:
L__interrupt55:
	MOVF       ___savePCLATH+0, 0
	MOVWF      PCLATH+0
	SWAPF      ___saveSTATUS+0, 0
	MOVWF      STATUS+0
	SWAPF      R15+0, 1
	SWAPF      R15+0, 0
	RETFIE
; end of _interrupt

_main:

;MyProject s5.c,51 :: 		void main() {
;MyProject s5.c,53 :: 		ADCON1 = 0x06;
	MOVLW      6
	MOVWF      ADCON1+0
;MyProject s5.c,54 :: 		ADC_Init();
	CALL       _ADC_Init+0
;MyProject s5.c,56 :: 		TRISA = 0xFF;
	MOVLW      255
	MOVWF      TRISA+0
;MyProject s5.c,57 :: 		TRISB = 0xFF;
	MOVLW      255
	MOVWF      TRISB+0
;MyProject s5.c,58 :: 		TRISC = 0x00;
	CLRF       TRISC+0
;MyProject s5.c,59 :: 		TRISD = 0x00;
	CLRF       TRISD+0
;MyProject s5.c,61 :: 		PORTC = 0;
	CLRF       PORTC+0
;MyProject s5.c,64 :: 		OPTION_REG = 0b00100000;
	MOVLW      32
	MOVWF      OPTION_REG+0
;MyProject s5.c,65 :: 		TMR0 = 0;
	CLRF       TMR0+0
;MyProject s5.c,67 :: 		GIE_bit = 1;
	BSF        GIE_bit+0, BitPos(GIE_bit+0)
;MyProject s5.c,68 :: 		INTE_bit = 1;
	BSF        INTE_bit+0, BitPos(INTE_bit+0)
;MyProject s5.c,69 :: 		RBIE_bit = 1;
	BSF        RBIE_bit+0, BitPos(RBIE_bit+0)
;MyProject s5.c,73 :: 		Lcd_Init();
	CALL       _Lcd_Init+0
;MyProject s5.c,74 :: 		Lcd_Cmd(_LCD_CLEAR);
	MOVLW      1
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;MyProject s5.c,76 :: 		while(1) {
L_main5:
;MyProject s5.c,79 :: 		if(TMR0 >= 3) {
	MOVLW      3
	SUBWF      TMR0+0, 0
	BTFSS      STATUS+0, 0
	GOTO       L_main7
;MyProject s5.c,81 :: 		LED1=0; LED2=0; LED3=0; LED4=0;
	BCF        RC0_bit+0, BitPos(RC0_bit+0)
	BCF        RC1_bit+0, BitPos(RC1_bit+0)
	BCF        RC2_bit+0, BitPos(RC2_bit+0)
	BCF        RC4_bit+0, BitPos(RC4_bit+0)
;MyProject s5.c,82 :: 		BUZZER=0;
	BCF        RC5_bit+0, BitPos(RC5_bit+0)
;MyProject s5.c,83 :: 		MOTEUR=0;
	BCF        RC3_bit+0, BitPos(RC3_bit+0)
;MyProject s5.c,85 :: 		Lcd_Cmd(_LCD_CLEAR);
	MOVLW      1
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;MyProject s5.c,86 :: 		Lcd_Out(1,1,"Pause...");
	MOVLW      1
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      1
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      ?lstr1_MyProject_32s5+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;MyProject s5.c,88 :: 		Delay_ms(5000);
	MOVLW      51
	MOVWF      R11+0
	MOVLW      187
	MOVWF      R12+0
	MOVLW      223
	MOVWF      R13+0
L_main8:
	DECFSZ     R13+0, 1
	GOTO       L_main8
	DECFSZ     R12+0, 1
	GOTO       L_main8
	DECFSZ     R11+0, 1
	GOTO       L_main8
	NOP
	NOP
;MyProject s5.c,90 :: 		TMR0 = 0;
	CLRF       TMR0+0
;MyProject s5.c,91 :: 		old_mode = 255;
	MOVLW      255
	MOVWF      _old_mode+0
;MyProject s5.c,92 :: 		Lcd_Cmd(_LCD_CLEAR);
	MOVLW      1
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;MyProject s5.c,93 :: 		}
L_main7:
;MyProject s5.c,96 :: 		CS = ADC_Read(0);
	CLRF       FARG_ADC_Read_channel+0
	CALL       _ADC_Read+0
	MOVF       R0+0, 0
	MOVWF      _CS+0
	MOVF       R0+1, 0
	MOVWF      _CS+1
;MyProject s5.c,97 :: 		CL = ADC_Read(1);
	MOVLW      1
	MOVWF      FARG_ADC_Read_channel+0
	CALL       _ADC_Read+0
	MOVF       R0+0, 0
	MOVWF      _CL+0
	MOVF       R0+1, 0
	MOVWF      _CL+1
;MyProject s5.c,100 :: 		if(mode != old_mode) {
	MOVF       _mode+0, 0
	XORWF      _old_mode+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_main9
;MyProject s5.c,102 :: 		Lcd_Cmd(_LCD_CLEAR);
	MOVLW      1
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;MyProject s5.c,104 :: 		if(mode == 0) Lcd_Out(1,1,"CHILL Mode");
	MOVF       _mode+0, 0
	XORLW      0
	BTFSS      STATUS+0, 2
	GOTO       L_main10
	MOVLW      1
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      1
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      ?lstr2_MyProject_32s5+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
L_main10:
;MyProject s5.c,105 :: 		if(mode == 1) Lcd_Out(1,1,"PARTY Mode");
	MOVF       _mode+0, 0
	XORLW      1
	BTFSS      STATUS+0, 2
	GOTO       L_main11
	MOVLW      1
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      1
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      ?lstr3_MyProject_32s5+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
L_main11:
;MyProject s5.c,106 :: 		if(mode == 2) Lcd_Out(1,1,"DJ Mode");
	MOVF       _mode+0, 0
	XORLW      2
	BTFSS      STATUS+0, 2
	GOTO       L_main12
	MOVLW      1
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      1
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      ?lstr4_MyProject_32s5+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
L_main12:
;MyProject s5.c,108 :: 		old_mode = mode;
	MOVF       _mode+0, 0
	MOVWF      _old_mode+0
;MyProject s5.c,109 :: 		}
L_main9:
;MyProject s5.c,112 :: 		if(mode == 0) {
	MOVF       _mode+0, 0
	XORLW      0
	BTFSS      STATUS+0, 2
	GOTO       L_main13
;MyProject s5.c,114 :: 		LED1=1; LED2=0; LED3=0; LED4=0; Delay_ms(200);
	BSF        RC0_bit+0, BitPos(RC0_bit+0)
	BCF        RC1_bit+0, BitPos(RC1_bit+0)
	BCF        RC2_bit+0, BitPos(RC2_bit+0)
	BCF        RC4_bit+0, BitPos(RC4_bit+0)
	MOVLW      3
	MOVWF      R11+0
	MOVLW      8
	MOVWF      R12+0
	MOVLW      119
	MOVWF      R13+0
L_main14:
	DECFSZ     R13+0, 1
	GOTO       L_main14
	DECFSZ     R12+0, 1
	GOTO       L_main14
	DECFSZ     R11+0, 1
	GOTO       L_main14
;MyProject s5.c,115 :: 		LED1=0; LED2=1; LED3=0; LED4=0; Delay_ms(200);
	BCF        RC0_bit+0, BitPos(RC0_bit+0)
	BSF        RC1_bit+0, BitPos(RC1_bit+0)
	BCF        RC2_bit+0, BitPos(RC2_bit+0)
	BCF        RC4_bit+0, BitPos(RC4_bit+0)
	MOVLW      3
	MOVWF      R11+0
	MOVLW      8
	MOVWF      R12+0
	MOVLW      119
	MOVWF      R13+0
L_main15:
	DECFSZ     R13+0, 1
	GOTO       L_main15
	DECFSZ     R12+0, 1
	GOTO       L_main15
	DECFSZ     R11+0, 1
	GOTO       L_main15
;MyProject s5.c,116 :: 		LED1=0; LED2=0; LED3=1; LED4=0; Delay_ms(200);
	BCF        RC0_bit+0, BitPos(RC0_bit+0)
	BCF        RC1_bit+0, BitPos(RC1_bit+0)
	BSF        RC2_bit+0, BitPos(RC2_bit+0)
	BCF        RC4_bit+0, BitPos(RC4_bit+0)
	MOVLW      3
	MOVWF      R11+0
	MOVLW      8
	MOVWF      R12+0
	MOVLW      119
	MOVWF      R13+0
L_main16:
	DECFSZ     R13+0, 1
	GOTO       L_main16
	DECFSZ     R12+0, 1
	GOTO       L_main16
	DECFSZ     R11+0, 1
	GOTO       L_main16
;MyProject s5.c,117 :: 		LED1=0; LED2=0; LED3=0; LED4=1; Delay_ms(200);
	BCF        RC0_bit+0, BitPos(RC0_bit+0)
	BCF        RC1_bit+0, BitPos(RC1_bit+0)
	BCF        RC2_bit+0, BitPos(RC2_bit+0)
	BSF        RC4_bit+0, BitPos(RC4_bit+0)
	MOVLW      3
	MOVWF      R11+0
	MOVLW      8
	MOVWF      R12+0
	MOVLW      119
	MOVWF      R13+0
L_main17:
	DECFSZ     R13+0, 1
	GOTO       L_main17
	DECFSZ     R12+0, 1
	GOTO       L_main17
	DECFSZ     R11+0, 1
	GOTO       L_main17
;MyProject s5.c,118 :: 		}
	GOTO       L_main18
L_main13:
;MyProject s5.c,121 :: 		else if(mode == 1) {
	MOVF       _mode+0, 0
	XORLW      1
	BTFSS      STATUS+0, 2
	GOTO       L_main19
;MyProject s5.c,124 :: 		LED1=1; LED2=0; LED3=1; LED4=0;
	BSF        RC0_bit+0, BitPos(RC0_bit+0)
	BCF        RC1_bit+0, BitPos(RC1_bit+0)
	BSF        RC2_bit+0, BitPos(RC2_bit+0)
	BCF        RC4_bit+0, BitPos(RC4_bit+0)
;MyProject s5.c,125 :: 		BUZZER=1; Delay_ms(100); BUZZER=0;
	BSF        RC5_bit+0, BitPos(RC5_bit+0)
	MOVLW      2
	MOVWF      R11+0
	MOVLW      4
	MOVWF      R12+0
	MOVLW      186
	MOVWF      R13+0
L_main20:
	DECFSZ     R13+0, 1
	GOTO       L_main20
	DECFSZ     R12+0, 1
	GOTO       L_main20
	DECFSZ     R11+0, 1
	GOTO       L_main20
	NOP
	BCF        RC5_bit+0, BitPos(RC5_bit+0)
;MyProject s5.c,127 :: 		if(CL < 700) MOTEUR=1; else MOTEUR=0;
	MOVLW      2
	SUBWF      _CL+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main57
	MOVLW      188
	SUBWF      _CL+0, 0
L__main57:
	BTFSC      STATUS+0, 0
	GOTO       L_main21
	BSF        RC3_bit+0, BitPos(RC3_bit+0)
	GOTO       L_main22
L_main21:
	BCF        RC3_bit+0, BitPos(RC3_bit+0)
L_main22:
;MyProject s5.c,129 :: 		if(CS >= 500) Delay_ms(250);
	MOVLW      1
	SUBWF      _CS+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main58
	MOVLW      244
	SUBWF      _CS+0, 0
L__main58:
	BTFSS      STATUS+0, 0
	GOTO       L_main23
	MOVLW      3
	MOVWF      R11+0
	MOVLW      138
	MOVWF      R12+0
	MOVLW      85
	MOVWF      R13+0
L_main24:
	DECFSZ     R13+0, 1
	GOTO       L_main24
	DECFSZ     R12+0, 1
	GOTO       L_main24
	DECFSZ     R11+0, 1
	GOTO       L_main24
	NOP
	NOP
	GOTO       L_main25
L_main23:
;MyProject s5.c,130 :: 		else Delay_ms(400);
	MOVLW      5
	MOVWF      R11+0
	MOVLW      15
	MOVWF      R12+0
	MOVLW      241
	MOVWF      R13+0
L_main26:
	DECFSZ     R13+0, 1
	GOTO       L_main26
	DECFSZ     R12+0, 1
	GOTO       L_main26
	DECFSZ     R11+0, 1
	GOTO       L_main26
L_main25:
;MyProject s5.c,133 :: 		LED1=0; LED2=1; LED3=0; LED4=1;
	BCF        RC0_bit+0, BitPos(RC0_bit+0)
	BSF        RC1_bit+0, BitPos(RC1_bit+0)
	BCF        RC2_bit+0, BitPos(RC2_bit+0)
	BSF        RC4_bit+0, BitPos(RC4_bit+0)
;MyProject s5.c,134 :: 		BUZZER=1; Delay_ms(100); BUZZER=0;
	BSF        RC5_bit+0, BitPos(RC5_bit+0)
	MOVLW      2
	MOVWF      R11+0
	MOVLW      4
	MOVWF      R12+0
	MOVLW      186
	MOVWF      R13+0
L_main27:
	DECFSZ     R13+0, 1
	GOTO       L_main27
	DECFSZ     R12+0, 1
	GOTO       L_main27
	DECFSZ     R11+0, 1
	GOTO       L_main27
	NOP
	BCF        RC5_bit+0, BitPos(RC5_bit+0)
;MyProject s5.c,136 :: 		if(CL < 700) MOTEUR=1; else MOTEUR=0;
	MOVLW      2
	SUBWF      _CL+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main59
	MOVLW      188
	SUBWF      _CL+0, 0
L__main59:
	BTFSC      STATUS+0, 0
	GOTO       L_main28
	BSF        RC3_bit+0, BitPos(RC3_bit+0)
	GOTO       L_main29
L_main28:
	BCF        RC3_bit+0, BitPos(RC3_bit+0)
L_main29:
;MyProject s5.c,138 :: 		if(CS >= 500) Delay_ms(250);
	MOVLW      1
	SUBWF      _CS+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main60
	MOVLW      244
	SUBWF      _CS+0, 0
L__main60:
	BTFSS      STATUS+0, 0
	GOTO       L_main30
	MOVLW      3
	MOVWF      R11+0
	MOVLW      138
	MOVWF      R12+0
	MOVLW      85
	MOVWF      R13+0
L_main31:
	DECFSZ     R13+0, 1
	GOTO       L_main31
	DECFSZ     R12+0, 1
	GOTO       L_main31
	DECFSZ     R11+0, 1
	GOTO       L_main31
	NOP
	NOP
	GOTO       L_main32
L_main30:
;MyProject s5.c,139 :: 		else Delay_ms(400);
	MOVLW      5
	MOVWF      R11+0
	MOVLW      15
	MOVWF      R12+0
	MOVLW      241
	MOVWF      R13+0
L_main33:
	DECFSZ     R13+0, 1
	GOTO       L_main33
	DECFSZ     R12+0, 1
	GOTO       L_main33
	DECFSZ     R11+0, 1
	GOTO       L_main33
L_main32:
;MyProject s5.c,140 :: 		}
	GOTO       L_main34
L_main19:
;MyProject s5.c,143 :: 		else if(mode == 2) {
	MOVF       _mode+0, 0
	XORLW      2
	BTFSS      STATUS+0, 2
	GOTO       L_main35
;MyProject s5.c,146 :: 		if(CS >= 500) {
	MOVLW      1
	SUBWF      _CS+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main61
	MOVLW      244
	SUBWF      _CS+0, 0
L__main61:
	BTFSS      STATUS+0, 0
	GOTO       L_main36
;MyProject s5.c,148 :: 		for(i=0;i<40;i++) {
	CLRF       _i+0
	CLRF       _i+1
L_main37:
	MOVLW      0
	SUBWF      _i+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main62
	MOVLW      40
	SUBWF      _i+0, 0
L__main62:
	BTFSC      STATUS+0, 0
	GOTO       L_main38
;MyProject s5.c,150 :: 		LED1=1; LED2=1; LED3=1; LED4=1;
	BSF        RC0_bit+0, BitPos(RC0_bit+0)
	BSF        RC1_bit+0, BitPos(RC1_bit+0)
	BSF        RC2_bit+0, BitPos(RC2_bit+0)
	BSF        RC4_bit+0, BitPos(RC4_bit+0)
;MyProject s5.c,152 :: 		BUZZER=1; Delay_ms(50);
	BSF        RC5_bit+0, BitPos(RC5_bit+0)
	MOVLW      130
	MOVWF      R12+0
	MOVLW      221
	MOVWF      R13+0
L_main40:
	DECFSZ     R13+0, 1
	GOTO       L_main40
	DECFSZ     R12+0, 1
	GOTO       L_main40
	NOP
	NOP
;MyProject s5.c,153 :: 		BUZZER=0; Delay_ms(50);
	BCF        RC5_bit+0, BitPos(RC5_bit+0)
	MOVLW      130
	MOVWF      R12+0
	MOVLW      221
	MOVWF      R13+0
L_main41:
	DECFSZ     R13+0, 1
	GOTO       L_main41
	DECFSZ     R12+0, 1
	GOTO       L_main41
	NOP
	NOP
;MyProject s5.c,155 :: 		if(CL < 700) MOTEUR=1;
	MOVLW      2
	SUBWF      _CL+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main63
	MOVLW      188
	SUBWF      _CL+0, 0
L__main63:
	BTFSC      STATUS+0, 0
	GOTO       L_main42
	BSF        RC3_bit+0, BitPos(RC3_bit+0)
	GOTO       L_main43
L_main42:
;MyProject s5.c,156 :: 		else MOTEUR=0;
	BCF        RC3_bit+0, BitPos(RC3_bit+0)
L_main43:
;MyProject s5.c,148 :: 		for(i=0;i<40;i++) {
	INCF       _i+0, 1
	BTFSC      STATUS+0, 2
	INCF       _i+1, 1
;MyProject s5.c,157 :: 		}
	GOTO       L_main37
L_main38:
;MyProject s5.c,158 :: 		}
	GOTO       L_main44
L_main36:
;MyProject s5.c,161 :: 		for(i=0;i<16;i++) {
	CLRF       _i+0
	CLRF       _i+1
L_main45:
	MOVLW      0
	SUBWF      _i+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main64
	MOVLW      16
	SUBWF      _i+0, 0
L__main64:
	BTFSC      STATUS+0, 0
	GOTO       L_main46
;MyProject s5.c,163 :: 		LED1=1; LED2=1; LED3=1; LED4=1;
	BSF        RC0_bit+0, BitPos(RC0_bit+0)
	BSF        RC1_bit+0, BitPos(RC1_bit+0)
	BSF        RC2_bit+0, BitPos(RC2_bit+0)
	BSF        RC4_bit+0, BitPos(RC4_bit+0)
;MyProject s5.c,165 :: 		BUZZER=1; Delay_ms(50);
	BSF        RC5_bit+0, BitPos(RC5_bit+0)
	MOVLW      130
	MOVWF      R12+0
	MOVLW      221
	MOVWF      R13+0
L_main48:
	DECFSZ     R13+0, 1
	GOTO       L_main48
	DECFSZ     R12+0, 1
	GOTO       L_main48
	NOP
	NOP
;MyProject s5.c,166 :: 		BUZZER=0; Delay_ms(200);
	BCF        RC5_bit+0, BitPos(RC5_bit+0)
	MOVLW      3
	MOVWF      R11+0
	MOVLW      8
	MOVWF      R12+0
	MOVLW      119
	MOVWF      R13+0
L_main49:
	DECFSZ     R13+0, 1
	GOTO       L_main49
	DECFSZ     R12+0, 1
	GOTO       L_main49
	DECFSZ     R11+0, 1
	GOTO       L_main49
;MyProject s5.c,168 :: 		if(CL < 700) MOTEUR=1;
	MOVLW      2
	SUBWF      _CL+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main65
	MOVLW      188
	SUBWF      _CL+0, 0
L__main65:
	BTFSC      STATUS+0, 0
	GOTO       L_main50
	BSF        RC3_bit+0, BitPos(RC3_bit+0)
	GOTO       L_main51
L_main50:
;MyProject s5.c,169 :: 		else MOTEUR=0;
	BCF        RC3_bit+0, BitPos(RC3_bit+0)
L_main51:
;MyProject s5.c,161 :: 		for(i=0;i<16;i++) {
	INCF       _i+0, 1
	BTFSC      STATUS+0, 2
	INCF       _i+1, 1
;MyProject s5.c,170 :: 		}
	GOTO       L_main45
L_main46:
;MyProject s5.c,171 :: 		}
L_main44:
;MyProject s5.c,174 :: 		LED1=1; LED2=1; LED3=1; LED4=1;
	BSF        RC0_bit+0, BitPos(RC0_bit+0)
	BSF        RC1_bit+0, BitPos(RC1_bit+0)
	BSF        RC2_bit+0, BitPos(RC2_bit+0)
	BSF        RC4_bit+0, BitPos(RC4_bit+0)
;MyProject s5.c,175 :: 		BUZZER=1;
	BSF        RC5_bit+0, BitPos(RC5_bit+0)
;MyProject s5.c,177 :: 		if(CL < 700) MOTEUR=1;
	MOVLW      2
	SUBWF      _CL+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main66
	MOVLW      188
	SUBWF      _CL+0, 0
L__main66:
	BTFSC      STATUS+0, 0
	GOTO       L_main52
	BSF        RC3_bit+0, BitPos(RC3_bit+0)
L_main52:
;MyProject s5.c,179 :: 		Delay_ms(1000);
	MOVLW      11
	MOVWF      R11+0
	MOVLW      38
	MOVWF      R12+0
	MOVLW      93
	MOVWF      R13+0
L_main53:
	DECFSZ     R13+0, 1
	GOTO       L_main53
	DECFSZ     R12+0, 1
	GOTO       L_main53
	DECFSZ     R11+0, 1
	GOTO       L_main53
	NOP
	NOP
;MyProject s5.c,181 :: 		BUZZER=0;
	BCF        RC5_bit+0, BitPos(RC5_bit+0)
;MyProject s5.c,182 :: 		MOTEUR=0;
	BCF        RC3_bit+0, BitPos(RC3_bit+0)
;MyProject s5.c,183 :: 		}
L_main35:
L_main34:
L_main18:
;MyProject s5.c,184 :: 		}
	GOTO       L_main5
;MyProject s5.c,185 :: 		}
L_end_main:
	GOTO       $+0
; end of _main
