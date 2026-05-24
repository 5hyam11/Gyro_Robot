#include <xc.h>
#include <stdio.h>
#include "BOARD.h"
#include "Drive.h"


#define SPEED 1000
int main(void)
{
    BOARD_Init();

    printf("\r\nDrive forward\r\n");

    if (!Drive_Init()) {
        printf("Drive_Init failed\r\n");
        while (1) ;
    }

    /* y = forward, x = 0, spin = 0 */
    Drive_SetMecanum(SPEED, 0, 0);
    for(int i = 0; i < 10000; i++){
        printf("%d",i);
        
    }
    printf("Drive Stop\n");
    Drive_Stop();
    Drive_SetMecanum(-SPEED, 0, 0);
    for(int i = 0; i < 10000; i++){
        printf("%d",i);
        
    }
    printf("Drive Stop\n");
    Drive_Stop();
    
    
    Drive_SetMecanum(0, SPEED, 0);
    for(int i = 0; i < 10000; i++){
        printf("%d",i);
        
    }
    printf("Drive Stop\n");
    Drive_Stop();
    
    Drive_SetMecanum(0, -SPEED, 0);
    for(int i = 0; i < 10000; i++){
        printf("%d",i);
        
    }
    printf("Drive Stop\n");
    Drive_Stop();
   
    return 0;
}
