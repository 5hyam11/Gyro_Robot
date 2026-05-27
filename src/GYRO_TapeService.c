#include <ES_Configure.h>
#include <stdint.h>

#include "BOARD.h"
#include "ES_Framework.h"
#include "GYRO.h"
#include <stdio.h>

#define NUMBER_OF_TAPESENSORS 8
#define TAPE_SAMPLE_PERIOD 20
//#define DEBUG_TAPE_SENSORS

static uint8_t MyPriority;

static uint8_t state[NUMBER_OF_TAPESENSORS];
static uint16_t tapeBitsMask = TAPE_FL | TAPE_F | TAPE_FR | TAPE_R | TAPE_BR | TAPE_B | TAPE_BL | TAPE_L;

uint8_t InitTapeService(uint8_t Priority) {
    MyPriority = Priority;

    IO_PortsSetPortInputs(PORTX, tapeBitsMask);

    uint16_t sensorBits = IO_PortsReadPort(PORTX) & tapeBitsMask;
    for (uint8_t i = 0; i < NUMBER_OF_TAPESENSORS; i++) state[i] = sensorBits & TapeSensorIndexVals[i] ? 1 : 0;

    ES_Timer_InitTimer(TAPE_SAMPLE_TIMER, TAPE_SAMPLE_PERIOD);

    return ES_PostToService(MyPriority, EVENT_INIT);
}

uint8_t PostTapeService(ES_Event ThisEvent) {
    return ES_PostToService(MyPriority, ThisEvent);
}

ES_Event RunTapeService(ES_Event ThisEvent) {
    if (ThisEvent.EventType != ES_TIMEOUT || ThisEvent.EventParam != TAPE_SAMPLE_TIMER)
        return EVENT_NO_EVENT;

    ES_Timer_InitTimer(TAPE_SAMPLE_TIMER, TAPE_SAMPLE_PERIOD);
    SampleAllSensors();

    return EVENT_NO_EVENT;
}

uint8_t TapeService_IsOnTape(TapeSensorIndex_t which) {
    switch (which) {
        case TAPE_FL: return state[0] == TAPE_HIGH;
        case TAPE_F: return state[1] == TAPE_HIGH;
        case TAPE_FR: return state[2] == TAPE_HIGH;
        case TAPE_R: return state[3] == TAPE_HIGH;
        case TAPE_BR: return state[4] == TAPE_HIGH;
        case TAPE_B: return state[5] == TAPE_HIGH;
        case TAPE_BL: return state[6] == TAPE_HIGH;
        case TAPE_L: return state[7] == TAPE_HIGH;
    }
    return 0;
}

uint8_t TapeService_AnyOnTape(void) {
    uint8_t i;
    for (i = 0; i < NUMBER_OF_TAPESENSORS; ++i) {
        if (state[i]) return 1;
    }
    return 0;
}

static void SampleAllSensors(void) {
    uint16_t sensorBits = IO_PortsReadPort(PORTX) & tapeBitsMask;
    for (uint16_t i = 0; i < NUMBER_OF_TAPESENSORS; i++) {
        uint8_t newState = sensorBits & TapeSensorIndexVals[i] ? 1 : 0;
        
#ifdef DEBUG_TAPE_SENSORS
        printf("%d ", newState);
#endif

        if (newState != state[i])
            PostHSM((ES_Event) {
                newState == TAPE_HIGH ? TAPE_DETECTED : TAPE_LOST, TapeSensorIndexVals[i]
            });
        state[i] = newState;
    }

#ifdef DEBUG_TAPE_SENSORS
    printf("\n");
    fflush(stdout);
#endif
}