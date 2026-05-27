#ifndef GYRO_TAPESERVICE_H
#define GYRO_TAPESERVICE_H

#include <ES_Configure.h>
#include <stdint.h>
#include "ES_Framework.h"
#include "IO_Ports.h"
#include "GYRO.h"

typedef enum {
    TAPE_BL = PIN3,
    TAPE_B = PIN4,
    TAPE_BR = PIN5,
    TAPE_R = PIN6,
    TAPE_FR = PIN8,
    TAPE_F = PIN10,
    TAPE_FL = PIN11,
    TAPE_L = PIN12
} TapeSensorIndex_t;

#define TAPE_HIGH 0

static const TapeSensorIndex_t TapeSensorIndexVals[] = {TAPE_FL, TAPE_F, TAPE_FR, TAPE_R, TAPE_BR, TAPE_B, TAPE_BL, TAPE_L};

uint8_t InitTapeService(uint8_t Priority);

uint8_t PostTapeService(ES_Event ThisEvent);

ES_Event RunTapeService(ES_Event ThisEvent);

uint8_t TapeService_IsOnTape(TapeSensorIndex_t which);

uint8_t TapeService_AnyOnTape(void);

static void SampleAllSensors(void);

#endif