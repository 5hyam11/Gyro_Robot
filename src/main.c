#include <xc.h>
#include <stdio.h>
#include "BOARD.h"
#include "Drive.h"

#define TAPE_ACTIVE_LEVEL  1
#define DRIVE_SPEED        1000

int main(void)
{
    uint8_t prev_on_tape = 2;   /* impossible value, forces first print */

    BOARD_Init();

    /* RB2 (PORTV03) as digital input */
    TRISBbits.TRISB2 = 1;
    AD1PCFGbits.PCFG2 = 1;     /* digital, not analog */

    printf("\r\n\r\n");
    printf("===========================================\r\n");
    printf(" Tape-stop bot:  forward unless tape seen\r\n");
    printf(" Sensor: PORTV03 (RB2)\r\n");
    printf("===========================================\r\n");

    if (!Drive_Init()) {
        printf("FATAL: Drive_Init failed\r\n");
        while (1) ;
    }
    Drive_Stop();
    printf("Drive: OK.  Running.\r\n");

    while (1) {
        uint8_t raw = PORTBbits.RB2;
        uint8_t on_tape = (raw == TAPE_ACTIVE_LEVEL) ? 1 : 0;

        if (on_tape) {
            Drive_Stop();
        } else {
            Drive_SetMecanum(DRIVE_SPEED, 0, 0);
        }

        /* Print only on state change so serial doesn't flood */
        if (on_tape != prev_on_tape) {
            printf(on_tape ? "STOP   (tape)\r\n" : "DRIVE  (clear)\r\n");
            prev_on_tape = on_tape;
        }
    }

    return 0;
}