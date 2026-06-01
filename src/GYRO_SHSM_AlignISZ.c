#include <stdio.h>

#include "BOARD.h"
#include "ES_Configure.h"
#include "ES_Framework.h"
#include "GYRO.h"
#include "IO_Ports.h"
#include "RC_Servo.h"

#define BLDC_TOP RC_PORTW07
#define BLDC_BOTTOM RC_PORTW08

#define INIT_SPEED 1000
#define SHOOT_SPEED 1250

#define INIT_LOADER IO_PortsSetPortOutputs(PORTW, PIN3)
#define DRIVE_LOADER IO_PortsSetPortBits(PORTW, PIN3)
#define STOP_LOADER IO_PortsClearPortBits(PORTW, PIN3)

typedef enum {
    InitPState,
    MoveOutCorner,
    TurnTowardsBeacon,
    Shoot,
    Strafe,
    Done,

} SHSM_State_t;

static const char* StateNames[] = {
    "InitPSubState",      //
    "MoveOutCorner",      //
    "TurnTowardsBeacon",  //
    "Shoot",              //
    "Strafe",             //
    "Done"                //
};

static SHSM_State_t CurrentState = InitPState;
static int LeftMS = 0;  // the amount of time spent drifting left
static uint32_t StartLeftTime = 0;
static int OBJS_Cleared = 0;

ES_Event RunSHSM_AlignISZ(ES_Event ThisEvent) {
    uint8_t makeTransition = FALSE;
    SHSM_State_t nextState = CurrentState;

    ES_Tattle();
    switch (CurrentState) {
        case InitPState:
            if (ThisEvent.EventType != ES_EXIT) {
                // init rc servo pins and the bldc
                (void)RC_Init();
                (void)RC_AddPins(BLDC_BOTTOM | BLDC_TOP);
                (void)RC_SetPulseTime(BLDC_BOTTOM, INIT_SPEED);
                (void)RC_SetPulseTime(BLDC_TOP, INIT_SPEED);
                // for (unsigned int start = _CP0_GET_COUNT(); _CP0_GET_COUNT() - start < 80000000;);
                INIT_LOADER;  // init loader pin
                STOP_LOADER;
                // clearing objects?
                OBJS_Cleared = 0;
                TRANSITION_TO(MoveOutCorner, ES_NO_EVENT);
            }
            break;

        case MoveOutCorner:
            switch (ThisEvent.EventType) {
                case ES_ENTRY:
                    Drive_SetMecanum(1000, 1000, 0);
                    ES_Timer_InitTimer(MAIN_TIMER, 1600);
                    ThisEvent.EventType = ES_NO_EVENT;
                    break;

                case ES_TIMEOUT:
                    if (ThisEvent.EventParam != MAIN_TIMER) break;
                    TRANSITION_TO(TurnTowardsBeacon, ES_NO_EVENT);
                    break;
            }
            break;

        case TurnTowardsBeacon:
            switch (ThisEvent.EventType) {
                case ES_ENTRY:
                    Drive_SetMecanum(0, 0, -1000);
                    ThisEvent.EventType = ES_NO_EVENT;
                    break;

                case BEACON_DETECTED:
                    Drive_SetMecanum(0, 0, ThisEvent.EventParam == BeaconOnRight ? 800 : -800);
                    break;

                case BEACON_LOST:
                    Drive_SetMecanum(0, 0, ThisEvent.EventParam == BeaconOnRight ? 1000 : 1000);
                    break;

                case BEACON_CROSSED:
                    TRANSITION_TO(Shoot, ES_NO_EVENT);
                    break;
            }
            break;
        case Shoot:
            /* steps for shooting (30 second period)
             * 1. init pins
             * 2. arm bldc motors at 1ms pulse after 500ms
             * 3. ramp bldc motors a 1250us for 500 ms
             **/
            switch (ThisEvent.EventType) {
                case ES_ENTRY:
                    // init rc servo speed
                    RC_SetPulseTime(BLDC_BOTTOM, SHOOT_SPEED);
                    RC_SetPulseTime(BLDC_TOP, SHOOT_SPEED);
                    // begin timers
                    ES_Timer_InitTimer(MAIN_TIMER, 500);         // ramping timer
                    ES_Timer_InitTimer(SHOOTING_PERIOD, 30000);  // period we shoot over
                    break;
                case ES_TIMEOUT:
                    switch (ThisEvent.EventParam) {
                        case MAIN_TIMER:  // loader on period
                            DRIVE_LOADER;
                            ES_Timer_InitTimer(SECOND_TIMER, 25);
                            ThisEvent.EventType = ES_NO_EVENT;
                            break;
                        case SECOND_TIMER:  // loader off period
                            // begin feeding ping pong balls
                            STOP_LOADER;
                            ES_Timer_InitTimer(MAIN_TIMER, 1000);
                            ThisEvent.EventType = ES_NO_EVENT;
                            break;
                        case SHOOTING_PERIOD:
                            // done shooting
                            TRANSITION_TO(Done, ES_NO_EVENT);
                            break;
                    }
                    break;
                case ES_EXIT:
                    RC_SetPulseTime(BLDC_BOTTOM, INIT_SPEED);
                    RC_SetPulseTime(BLDC_TOP, INIT_SPEED);
                    STOP_LOADER;
                    RC_End();
                    break;
            }
            break;

        case Done:

            if (ThisEvent.EventType == ES_ENTRY) PostHSM((ES_Event){ SHSM_DONE, 0 });

            // ThisEvent.EventType != ES_EXIT ? SHSM_DONE : ES_NO_EVENT;
            ThisEvent.EventType = ES_NO_EVENT;
            break;
    }

    if (makeTransition == TRUE) {
        ES_Timer_StopTimer(MAIN_TIMER);
        Drive_Stop();
        RunSHSM_AlignISZ(EXIT_EVENT);
        CurrentState = nextState;
        RunSHSM_AlignISZ(ENTRY_EVENT);
    }

    ES_Tail();  // trace call stack end
    return ThisEvent;
}

/*******************************************************************************
 * PRIVATE FUNCTIONS                                                           *
 ******************************************************************************/
