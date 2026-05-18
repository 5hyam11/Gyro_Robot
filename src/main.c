#include <xc.h>
#include "BOARD.h"
#include "Drive.h"
#include <stdio.h>

static void delay_ms(uint32_t ms)
{
    uint32_t i;
    for (i = 0; i < ms * 8000; i++) {
        ;
    }
}

int main(void)
{
    BOARD_Init();

    if (!Drive_Init()) {
        printf("Drive_Init FAILED\r\n");
        while (1) ;
    }

    printf("\r\n=== Drive test (one cycle) ===\r\n");

    printf("FORWARD\r\n");
    Drive_Forward(1000);
    delay_ms(2000);

    Drive_Stop();
    delay_ms(500);

    printf("BACKWARD\r\n");
    Drive_Backward(1000);
    delay_ms(2000);

    Drive_Stop();
    delay_ms(500);

    printf("LEFT\r\n");
    Drive_Left(1000);
    delay_ms(2000);

    Drive_Stop();
    delay_ms(500);

    printf("RIGHT\r\n");
    Drive_Right(1000);
    delay_ms(2000);

    Drive_Stop();
    printf("DONE\r\n");

    while (1) ;
    return 0;
}