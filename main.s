;==============================================================================
; PIC18F4550 - 7-SEGMENT DISPLAY COUNTER
;==============================================================================

;------------------------------------------------------------------------------
; CONFIGURATION BITS
;------------------------------------------------------------------------------
; CONFIG1L
CONFIG  PLLDIV = 1            ; PLL Prescaler Selection bits (No prescale)
CONFIG  CPUDIV = OSC1_PLL2    ; System Clock Postscaler Selection bits
CONFIG  USBDIV = 1            ; USB Clock Selection bit

; CONFIG1H
CONFIG  FOSC = INTOSC_HS      ; Oscillator Selection bits
CONFIG  FCMEN = OFF           ; Fail-Safe Clock Monitor Enable bit
CONFIG  IESO = OFF            ; Internal/External Oscillator Switchover bit

; CONFIG2L
CONFIG  PWRT = OFF            ; Power-up Timer Enable bit
CONFIG  BOR = ON              ; Brown-out Reset Enable bits
CONFIG  BORV = 3              ; Brown-out Reset Voltage bits
CONFIG  VREGEN = OFF          ; USB Voltage Regulator Enable bit

; CONFIG2H
CONFIG  WDT = OFF             ; Watchdog Timer Enable bit
CONFIG  WDTPS = 32768         ; Watchdog Timer Postscale Select bits

; CONFIG3H
CONFIG  CCP2MX = ON           ; CCP2 MUX bit
CONFIG  PBADEN = ON           ; PORTB A/D Enable bit
CONFIG  LPT1OSC = OFF         ; Low-Power Timer 1 Oscillator Enable bit
CONFIG  MCLRE = OFF           ; MCLR Pin Enable bit

; CONFIG4L
CONFIG  STVREN = ON           ; Stack Full/Underflow Reset Enable bit
CONFIG  LVP = OFF             ; Single-Supply ICSP Enable bit
CONFIG  ICPRT = OFF           ; Dedicated In-Circuit Debug/Programming Port bit
CONFIG  XINST = OFF           ; Extended Instruction Set Enable bit

; CONFIG5L
CONFIG  CP0 = OFF             ; Code Protection bit Block 0
CONFIG  CP1 = OFF             ; Code Protection bit Block 1
CONFIG  CP2 = OFF             ; Code Protection bit Block 2
CONFIG  CP3 = OFF             ; Code Protection bit Block 3

; CONFIG5H
CONFIG  CPB = OFF             ; Boot Block Code Protection bit
CONFIG  CPD = OFF             ; Data EEPROM Code Protection bit

; CONFIG6L
CONFIG  WRT0 = OFF            ; Write Protection bit Block 0
CONFIG  WRT1 = OFF            ; Write Protection bit Block 1
CONFIG  WRT2 = OFF            ; Write Protection bit Block 2
CONFIG  WRT3 = OFF            ; Write Protection bit Block 3

; CONFIG6H
CONFIG  WRTC = OFF            ; Configuration Register Write Protection bit
CONFIG  WRTB = OFF            ; Boot Block Write Protection bit
CONFIG  WRTD = OFF            ; Data EEPROM Write Protection bit

; CONFIG7L
CONFIG  EBTR0 = OFF           ; Table Read Protection bit Block 0
CONFIG  EBTR1 = OFF           ; Table Read Protection bit Block 1
CONFIG  EBTR2 = OFF           ; Table Read Protection bit Block 2
CONFIG  EBTR3 = OFF           ; Table Read Protection bit Block 3

; CONFIG7H
CONFIG  EBTRB = OFF           ; Boot Block Table Read Protection bit

;------------------------------------------------------------------------------
; INCLUDES
;------------------------------------------------------------------------------
#include <xc.inc>

;------------------------------------------------------------------------------
; CONSTANTS
;------------------------------------------------------------------------------
; 7-Segment Display patterns (check your actual hardware connection)
DISP_0     EQU     07Eh
DISP_1     EQU     00Ch
DISP_2     EQU     0B6h
DISP_3     EQU     09Eh
DISP_4     EQU     0CCh
DISP_5     EQU     0DAh
DISP_6     EQU     0FAh
DISP_7     EQU     08Eh
DISP_8     EQU     0FEh
DISP_9     EQU     0DEh

; Display control registers (change to TRISB/LATB for real circuit)
TRIS_DISP  EQU     TRISB
LAT_DISP   EQU     LATB

;------------------------------------------------------------------------------
; VARIABLES
;------------------------------------------------------------------------------
PSECT udata_acs
counter_1: DS  1      ; 1 byte for counter_1
counter_2: DS  1      ; 1 byte for counter_2
counter_3: DS  1      ; 1 byte for counter_3

;------------------------------------------------------------------------------
; RESET VECTOR
;------------------------------------------------------------------------------
PSECT resetVec, class=CODE, reloc=2, abs
ORG     0000h
    goto    MAIN

;------------------------------------------------------------------------------
; MAIN PROGRAM
;------------------------------------------------------------------------------
PSECT code, class=CODE, reloc=2

MAIN:
    call    SET_UP_PIC
    
LOOP:
    ; Show 0 in display
    banksel LAT_DISP
    movlw   DISP_0
    movwf   LAT_DISP, 0    ; Access bank
    call    DELAY
    
    ; Show 1 in display
    banksel LAT_DISP
    movlw   DISP_1
    movwf   LAT_DISP, 0    ; Access bank
    call    DELAY
    
    ; Show 2 in display
    banksel LAT_DISP
    movlw   DISP_2
    movwf   LAT_DISP, 0    ; Access bank
    call    DELAY
    
    ; Show 3 in display
    banksel LAT_DISP
    movlw   DISP_3
    movwf   LAT_DISP, 0    ; Access bank
    call    DELAY
    
    ; Show 4 in display
    banksel LAT_DISP
    movlw   DISP_4
    movwf   LAT_DISP, 0    ; Access bank
    call    DELAY
    
    ; Show 5 in display
    banksel LAT_DISP
    movlw   DISP_5
    movwf   LAT_DISP, 0    ; Access bank
    call    DELAY
    
    ; Show 6 in display
    banksel LAT_DISP
    movlw   DISP_6
    movwf   LAT_DISP, 0    ; Access bank
    call    DELAY
    
    ; Show 7 in display
    banksel LAT_DISP
    movlw   DISP_7
    movwf   LAT_DISP, 0    ; Access bank
    call    DELAY
    
    ; Show 8 in display
    banksel LAT_DISP
    movlw   DISP_8
    movwf   LAT_DISP, 0    ; Access bank
    call    DELAY
    
    ; Show 9 in display
    banksel LAT_DISP
    movlw   DISP_9
    movwf   LAT_DISP, 0    ; Access bank
    call    DELAY
    
    goto    LOOP

;------------------------------------------------------------------------------
; INITIALIZATION SUBROUTINE
;------------------------------------------------------------------------------
SET_UP_PIC:
    banksel TRIS_DISP
    movlw   01h            ; Bits [7:1] are outputs, bit 0 is input
    movwf   TRIS_DISP, 0   ; Access bank
    return

;------------------------------------------------------------------------------
; DELAY SUBROUTINE
;------------------------------------------------------------------------------
DELAY:
    movlw   0FFh
    movwf   counter_1, 0   ; Access bank
    
DELAY_LOOP_1:
    movlw   0FFh
    movwf   counter_2, 0   ; Access bank
    
DELAY_LOOP_2:
    movlw   012h
    movwf   counter_3, 0   ; Access bank
    
DELAY_LOOP_3:
    decfsz  counter_3, 1, 0   ; Access bank, result in WREG
    goto    DELAY_LOOP_3
    
    decfsz  counter_2, 1, 0   ; Access bank, result in WREG
    goto    DELAY_LOOP_2
    
    decfsz  counter_1, 1, 0   ; Access bank, result in WREG
    goto    DELAY_LOOP_1
    
    return

;------------------------------------------------------------------------------
; END OF PROGRAM
;------------------------------------------------------------------------------
END