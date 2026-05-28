#include <ES_Configure.h>
#include <stdint.h>

#include "BOARD.h"
#include "ES_Framework.h"
#include "GYRO.h"
#include <stdio.h>

#define NUMBER_OF_TAPESENSORS 8
#define TAPE_SAMPLE_PERIOD 20

#define TAPE_HIGH 1
#define TAPE_LOW 0

//#define DEBUG_TAPE_SENSORS

static uint8_t MyPriority;

static uint8_t stateBits[NUMBER_OF_TAPESENSORS];

uint8_t InitTapeService(uint8_t Priority) {
    MyPriority = Priority;

    IO_PortsSetPortInputs(PORTX, TapeSensorPinBitmask);

    uint16_t sensorBits = IO_PortsReadPort(PORTX) & TapeSensorPinBitmask;
    for (uint8_t i = 0; i < NUMBER_OF_TAPESENSORS; i++) stateBits[i] = sensorBits & TapeSensorPins[i] ? 1 : 0;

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

uint8_t TapeService_IsOnTape(TapeSensor_t tapeSensor) {
    return stateBits[tapeSensor] == TAPE_HIGH;
}

static void SampleAllSensors(void) {
    uint16_t sensorBits = IO_PortsReadPort(PORTX) & TapeSensorPinBitmask;
    for (uint16_t i = 0; i < NUMBER_OF_TAPESENSORS; i++) {
        uint8_t newBit = sensorBits & TapeSensorPins[i] ? 1 : 0;
        
#ifdef DEBUG_TAPE_SENSORS
        printf("%d ", newBit);
#endif

        if (newBit != stateBits[i])
            PostHSM((ES_Event) {
                newBit == TAPE_HIGH ? TAPE_DETECTED : TAPE_LOST, i
            });
        stateBits[i] = newBit;
    }

#ifdef DEBUG_TAPE_SENSORS
    printf("\n");
    fflush(stdout);
#endif
}