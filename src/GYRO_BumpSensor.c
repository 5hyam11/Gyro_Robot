#include <ES_Configure.h>
#include <stdint.h>
#include "BOARD.h"
#include "ES_Framework.h"
#include "IO_Ports.h"
#include "GYRO_BumpSensor.h"
#include <stdio.h>

#define NUMBER_OF_BUMPSENSORS 4
#define BUMP_SAMPLE_PERIOD   2
#define BUMP_DEBOUNCE_COUNT  5
#define BUMP_HIGH 1
#define BUMP_LOW  0
//#define DEBUG_BUMP_SENSORS

#define BUMP_PORT PORTY      
static const uint16_t BumpSensorPins[] = { PIN5, PIN6, PIN7, PIN8 };
#define BumpSensorPinBitmask (PIN5 | PIN6 | PIN7 | PIN8)

static uint8_t MyPriority;
static uint8_t stateBits[NUMBER_OF_BUMPSENSORS];
static uint8_t candidateBits[NUMBER_OF_BUMPSENSORS];
static uint8_t debounceCount[NUMBER_OF_BUMPSENSORS];

static void SampleAllBumps(void);

uint8_t InitBumpService(uint8_t Priority) {
    MyPriority = Priority;
    
    IO_PortsSetPortInputs(BUMP_PORT, BumpSensorPinBitmask);
    
    uint16_t sensorBits = IO_PortsReadPort(BUMP_PORT) & BumpSensorPinBitmask;
    for (uint8_t i = 0; i < NUMBER_OF_BUMPSENSORS; i++) {
        uint8_t bit = sensorBits & BumpSensorPins[i] ? 1 : 0;
        stateBits[i]     = bit;
        candidateBits[i] = bit;
        debounceCount[i] = BUMP_DEBOUNCE_COUNT;
    }
    ES_Timer_InitTimer(BUMP_SAMPLE_TIMER, BUMP_SAMPLE_PERIOD);
    return ES_PostToService(MyPriority, EVENT_INIT);
}

uint8_t PostBumpService(ES_Event ThisEvent) {
    return ES_PostToService(MyPriority, ThisEvent);
}

ES_Event RunBumpService(ES_Event ThisEvent) {
    if (ThisEvent.EventType != ES_TIMEOUT || ThisEvent.EventParam != BUMP_SAMPLE_TIMER)
        return EVENT_NO_EVENT;
    ES_Timer_InitTimer(BUMP_SAMPLE_TIMER, BUMP_SAMPLE_PERIOD);
    SampleAllBumps();
    return EVENT_NO_EVENT;
}

uint8_t BumpService_IsPressed(BumpSensor_t bumpSensor) {
    return stateBits[bumpSensor] == BUMP_HIGH;
}

static void SampleAllBumps(void) {
    uint16_t sensorBits = IO_PortsReadPort(BUMP_PORT) & BumpSensorPinBitmask;
    for (uint16_t i = 0; i < NUMBER_OF_BUMPSENSORS; i++) {
        uint8_t newBit = sensorBits & BumpSensorPins[i] ? 1 : 0;
        
        
#ifdef DEBUG_BUMP_SENSORS
        printf("%d ", newBit);
#endif
        
        
        if (newBit == candidateBits[i]) {
            if (debounceCount[i] < BUMP_DEBOUNCE_COUNT) debounceCount[i]++;
        } else {
            candidateBits[i] = newBit;
            debounceCount[i] = 1;
        }
        if (debounceCount[i] >= BUMP_DEBOUNCE_COUNT && candidateBits[i] != stateBits[i]) {
            stateBits[i] = candidateBits[i];
            PostHSM((ES_Event) {
                candidateBits[i] == BUMP_HIGH ? BUMP_PRESSED : BUMP_LOST, i
            });
        }
    }
    
    
#ifdef DEBUG_BUMP_SENSORS
    printf("\n");
    fflush(stdout);
#endif
}