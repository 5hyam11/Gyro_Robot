#include <xc.h>
#include "BOARD.h"
#include <stdio.h>

#define TAPE_ACTIVE_LEVEL 1   
int main(void)
{
    uint32_t i;
    uint8_t raw;
    uint8_t is_on_tape;
 
    BOARD_Init();
    TRISBbits.TRISB2 = 1;
    AD1PCFGbits.PCFG2 = 1;   
 
    printf("\r\n\r\n=== Tape Sensor Test ===\r\n");
    printf("0 = on white surface, 1 = on black tape\r\n\r\n");
 
    while (1) {
        raw = PORTBbits.RB2;
        is_on_tape = (raw == TAPE_ACTIVE_LEVEL) ? 1 : 0;
 
        printf("On tape: %d\r\n", is_on_tape);
 
        // delay so terminal isn't spammed
        for (i = 0; i < 1000000; i++) {
            ;
        }
    }
 
    return 0;
}