#ifndef GYRO_TAPESERVICE_H
#define GYRO_TAPESERVICE_H

#include <Board.h>
#include "ES_Configure.h"
#include "IO_Ports.h"
#include "ES_Events.h"
#include <stdint.h>

#define NUMBER_OF_TAPESENSORS 10


typedef enum {
    TAPE_FRONT_LEFT = 0,
    TAPE_FRONT = 1,
    TAPE_FRONT_RIGHT = 2,
    TAPE_LEFT = 4,
    TAPE_REAR_LEFT = 5,
    TAPE_RIGHT = 6,
    TAPE_REAR_RIGHT = 7,
    TAPE_REAR = 8,
} TapeSensorIndex_t;

/*
    Initialize the tape service. Called once by the framework.
*/
uint8_t InitTapeService(uint8_t Priority);

/*
        Post an event to this service's queue.
*/
uint8_t PostTapeService(ES_Event ThisEvent);

/*
        Service run function. Called by framework whenever an event is posted to this service. 
 */
ES_Event RunTapeService(ES_Event ThisEvent);

/*
        Returns TRUE if sensor `which` is currently reporting tape.
 */
uint8_t TapeService_IsOnTape(TapeSensorIndex_t which);

/*
     Returns a 10-bit bitmask of all sensors currently on tape. 
     Bit N corresponds to TapeSensorIndex_t value N.
 */
uint16_t TapeService_GetMask(void);

/*
    Returns TRUE if ANY sensor is currently on tape.
*/
uint8_t TapeService_AnyOnTape(void);

#endif