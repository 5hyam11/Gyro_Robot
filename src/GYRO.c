#include <xc.h>
#include "BOARD.h"
#include "IO_Ports.h"
#include <stdio.h>
#include "BOARD.h"
#include "ES_Configure.h"
#include "ES_Framework.h"
#include "GYRO.h"

int main(void) {
    BOARD_Init();


    printf("\r\n\r\n=== GYRO ZEPPELI ===\r\n");

    if (!Drive_Init()) {
        printf("FATAL: Drive_Init failed\r\n");
        while (1);
    }

//    Drive_SetMecanum(1000, 0, 0);
//    for (unsigned int start = _CP0_GET_COUNT(); _CP0_GET_COUNT() - start < 40000000;);
//    Drive_SetMecanum(-1000, 0, 0);
//    for (unsigned int start = _CP0_GET_COUNT(); _CP0_GET_COUNT() - start < 40000000;);
//
//    Drive_SetMecanum(0, 1000, 0);
//    for (unsigned int start = _CP0_GET_COUNT(); _CP0_GET_COUNT() - start < 40000000;);
//    Drive_SetMecanum(0, -1000, 0);
//    for (unsigned int start = _CP0_GET_COUNT(); _CP0_GET_COUNT() - start < 40000000;);
//
//    Drive_SetMecanum(0, 0, 1000);
//    for (unsigned int start = _CP0_GET_COUNT(); _CP0_GET_COUNT() - start < 40000000;);
//    Drive_SetMecanum(0, 0, -1000);
//    for (unsigned int start = _CP0_GET_COUNT(); _CP0_GET_COUNT() - start < 40000000;);
//    Drive_SetMecanum(0, 0, 0);
    
//     Drive_SetLoader(300);
//     for (unsigned int start = _CP0_GET_COUNT(); _CP0_GET_COUNT() - start < 160000000;);
// //    Drive_SetLoader(0);

//     while (1);
   //Drive_SetMecanum(0,0,1000);


   printf("Drive: OK\r\n");

   if (ES_Initialize() != Success) {
       printf("FATAL: ES_Initialize failed\r\n");
       while (1);
   }
   printf("Framework: OK. Running...\r\n");



    ES_Run(); /* never returns */

    printf("DONE");
    return 0;

}

