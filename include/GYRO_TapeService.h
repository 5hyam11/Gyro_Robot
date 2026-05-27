#ifndef GYRO_TAPESERVICE_H
#define GYRO_TAPESERVICE_H

#include <ES_Configure.h>
#include <stdint.h>
#include "ES_Framework.h"
#include "GYRO.h"

typedef enum {
    TAPE_FL, TAPE_F, TAPE_FR, TAPE_R, TAPE_BR, TAPE_B, TAPE_BL, TAPE_L 
} TapeSensorIndex_t;

uint8_t InitTapeService(uint8_t Priority);

uint8_t PostTapeService(ES_Event ThisEvent);

ES_Event RunTapeService(ES_Event ThisEvent);

uint8_t TapeService_IsOnTape(TapeSensorIndex_t which);

uint8_t TapeService_AnyOnTape(void);

static uint8_t ReadSensorRaw(TapeSensorIndex_t which);

static void SampleAllSensors(void);

#endif