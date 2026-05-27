#include <ES_Configure.h>
#include <stdint.h>

#include "BOARD.h"
#include "ES_Framework.h"
#include "GYRO.h"
#include "IO_Ports.h"
#include <stdio.h>

#define NUMBER_OF_TAPESENSORS 8
#define TAPE_SAMPLE_PERIOD 20

static uint8_t MyPriority;

static uint8_t state[NUMBER_OF_TAPESENSORS];

uint8_t InitTapeService(uint8_t Priority) {
    MyPriority = Priority;

    IO_PortsSetPortInputs(PORTX, PIN3 | PIN4 | PIN5 | PIN6 | PIN8 | PIN10 | PIN11 | PIN12);

    for (uint8_t i = 0; i < NUMBER_OF_TAPESENSORS; i++) state[i] = ReadSensorRaw(i);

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
    return state[(uint8_t) which];
}

uint8_t TapeService_AnyOnTape(void) {
    uint8_t i;
    for (i = 0; i < NUMBER_OF_TAPESENSORS; ++i) {
        if (state[i]) return 1;
    }
    return 0;
}

static uint8_t ReadSensorRaw(TapeSensorIndex_t which) {
    switch (which) {
        case TAPE_BL: return PORTX03_BIT;
        case TAPE_B: return PORTX04_BIT;
        case TAPE_BR: return PORTX05_BIT;
        case TAPE_R: return PORTX06_BIT;
        case TAPE_FR: return PORTX08_BIT;
        case TAPE_F: return PORTX10_BIT;
        case TAPE_FL: return PORTX11_BIT;
        case TAPE_L: return PORTX12_BIT;
    }
}

static void SampleAllSensors(void) {
    for (uint16_t i = 0; i < NUMBER_OF_TAPESENSORS; i++) {
        uint8_t newState = ReadSensorRaw(i);
        printf("%d ", newState);

        if (newState != state[i])
            PostHSM((ES_Event) {
                state[i] ? TAPE_DETECTED : TAPE_LOST, i
            });
        state[i] = newState;
    }

    printf("\n");
    fflush(stdout);
}