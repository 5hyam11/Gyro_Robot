#ifndef GYRO_BUMPSENSOR_H
#define GYRO_BUMPSENSOR_H

#include <ES_Configure.h>
#include <stdint.h>
#include "ES_Framework.h"

typedef enum {
    BUMP_FRONT_LEFT  = 0,
    BUMP_FRONT_RIGHT = 1,
    BUMP_REAR_LEFT   = 2,
    BUMP_REAR_RIGHT  = 3
} BumpSensor_t;

uint8_t  InitBumpService(uint8_t Priority);
uint8_t  PostBumpService(ES_Event ThisEvent);
ES_Event RunBumpService(ES_Event ThisEvent);
uint8_t  BumpService_IsPressed(BumpSensor_t bumpSensor);

#endif