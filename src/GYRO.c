#include <xc.h>
#include "BOARD.h"
#include "IO_Ports.h"
#include <stdio.h>
#include "BOARD.h"
#include "ES_Configure.h"
#include "ES_Framework.h"
#include "GYRO.h"

#define TEST_DRIVING

void TestDriving() {
    printf("Starting Driving test");
    for (int j = 0; j < 10; j++) {
        for (int i = 0; i <= 300000; i++) asm("nop");
        printf(".");
    }
    printf("\n");
    
    uint16_t speed = 800;


    printf("Driving Foward.");
    Drive_SetMecanum(speed, 0, 0);
    for (int i = 0; i <= 3000000; i++) asm("nop");
    printf("...\n");
    Drive_Stop();
    for (int i = 0; i <= 500000; i++) asm("nop");

    printf("Driving Back.");
    Drive_SetMecanum(-speed, 0, 0);
    for (int i = 0; i <= 3000000; i++) asm("nop");
    printf("...\n");
    Drive_Stop();
    for (int i = 0; i <= 500000; i++) asm("nop");

    printf("Driving Right.");
    Drive_SetMecanum(0, -speed, 0);
    for (int i = 0; i <= 3000000; i++) asm("nop");
    printf("...\n");
    Drive_Stop();
    for (int i = 0; i <= 500000; i++) asm("nop");

    printf("Driving Left.");
    Drive_SetMecanum(0, speed, 0);
    for (int i = 0; i <= 3000000; i++) asm("nop");
    printf("...\n");
    Drive_Stop();
    for (int i = 0; i <= 500000; i++) asm("nop");

    printf("Turning Clockwise.");
    Drive_SetMecanum(0, 0, speed);
    for (int i = 0; i <= 3000000; i++) asm("nop");
    printf("...\n");
    Drive_Stop();
    for (int i = 0; i <= 500000; i++) asm("nop");

    printf("Driving Counter Clockwise.");
    Drive_SetMecanum(0, 0, -speed);
    for (int i = 0; i <= 3000000; i++) asm("nop");
    printf("...\n");
    Drive_Stop();
    for (int i = 0; i <= 500000; i++) asm("nop");


}

int main(void) {
    BOARD_Init();


    printf("\r\n\r\n=== GYRO ZEPPELI ===\r\n");

    if (!Drive_Init()) {
        printf("FATAL: Drive_Init failed\r\n");
        while (1);
    }



    printf("Drive: OK\r\n");

    if (ES_Initialize() != Success) {
        printf("FATAL: ES_Initialize failed\r\n");
        while (1);
    }
    printf("Framework: OK. Running...\r\n");

#ifdef TEST_DRIVING
    TestDriving();
    printf("DONE");
    return 0;
#endif



    ES_Run(); /* never returns */

    printf("DONE");
    return 0;

}

