#include "GYRO_EventChecker.h"
#include <stdint.h>
#include "BOARD.h"
#include "ES_Configure.h"
#include "ES_Framework.h"
#include "GYRO.h"                  
#include "GYRO_HSM.h"              

#define TAPE_COUNT 8

uint8_t CheckTapeSensors(void) {
    static uint16_t lastMask    = 0;
    static uint8_t  initialized = 0;

    uint16_t now = TapeService_GetMask();
    uint8_t  eventPosted = FALSE;

    if (!initialized) {
        lastMask = now;
        initialized = 1;
        return FALSE;
    }

    if (now != lastMask) {
        uint16_t diff = now ^ lastMask;
        uint8_t  i;

        for (i = 0; i < TAPE_COUNT; i++) {
            if (diff & (1u << i)) {
                ES_Event ev;
                ev.EventType  = (now & (1u << i)) ? TAPE_DETECTED : TAPE_LOST;
                ev.EventParam = i;
                PostHSM(ev);
                eventPosted = TRUE;
            }
        }

        if ((lastMask == 0) != (now == 0)) {
            ES_Event ev;
            ev.EventType  = (now != 0) ? TAPE_ANY : TAPE_NONE;
            ev.EventParam = now;
            PostHSM(ev);
            eventPosted = TRUE;
        }

        lastMask = now;
    }

    return eventPosted;
}
uint8_t SampleBeaconSensors(void) {
    return 0;
}