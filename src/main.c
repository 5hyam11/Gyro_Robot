#include <xc.h>
#include <stdio.h>
#include "BOARD.h"
#include "Drive.h"

int main(void)
{
    BOARD_Init();

    printf("\r\nDrive forward\r\n");

    if (!Drive_Init()) {
        printf("Drive_Init failed\r\n");
        while (1) ;
    }

    /* y = forward, x = 0, spin = 0 */
    Drive_SetMecanum(100, 0, 0);
    Drive_Forward(100);
    while (1) {
        ;  /* spin forever, motors keep running */
    }
    return 0;
}