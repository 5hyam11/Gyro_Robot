/*
 * File: AutoRobotHSM.c
 *
 * Top-level HSM. Only FindStart is fully wired for now; everything after
 * is stubbed so you can flesh it out.
 *
 *   InitPState
 *      | ES_INIT
 *      v
 *   FindStart                  (runs FindStartSubHSM)
 *      | FIND_START_DONE
 *      v
 *   FindFrontEdge ... FindGoal  (stubs)
 */

#include "GYRO_HSM.h"

#include "BOARD.h"
#include "ES_Configure.h"
#include "ES_Framework.h"

typedef enum {
    InitPState,
    LocateBeacon,
    AlignFrontWall,
    FollowLine,
    FollowAvoidObject,
    FindBackEdge,
    FindGoal,
    InISZ,
} HSM_State_t;

static const char *StateNames[] = {
    "InitPState",         //
    "LocateBeacon",       //
    "AlignFrontWall",     //
    "FollowLine",         //
    "FollowAvoidObject",  //
    "FindBackEdge",       //
    "FindGoal",           //
    "InISZ",              //
};

static HSM_State_t CurrentState = InitPState;
static uint8_t MyPriority;

uint8_t InitHSM(uint8_t Priority) {
    MyPriority = Priority;
    CurrentState = InitPState;
    if (ES_PostToService(MyPriority, INIT_EVENT) == TRUE) {
        return TRUE;
    }
    return FALSE;
}

uint8_t PostHSM(ES_Event ThisEvent) {
    return ES_PostToService(MyPriority, ThisEvent);
}

ES_Event RunHSM(ES_Event ThisEvent) {
    uint8_t makeTransition = FALSE;
    HSM_State_t nextState;

    ES_Tattle();

    switch (CurrentState) {
        case InitPState:
            if (ThisEvent.EventType == ES_INIT) {
                TRANSITION_TO(LocateBeacon, ES_NO_EVENT);
            }
            break;

        case LocateBeacon:
            ThisEvent = RunSHSM_LocateBeacon(ThisEvent);

            switch (ThisEvent.EventType) {
                case LOCATE_BEACON_DONE:
                    printf("Transitioning to AlignFrontWall!\n");
                    fflush(stdout);

                    TRANSITION_TO(AlignFrontWall, ES_NO_EVENT);
                    break;
                default:
                    break;
            }
            break;

        case AlignFrontWall:
            ThisEvent = RunSHSM_AlignFrontWall(ThisEvent);

            switch (ThisEvent.EventType) {
                default:
                    break;
            }
            break;
        default:
            break;
    }

    if (makeTransition == TRUE) {
        RunHSM(EXIT_EVENT);
        CurrentState = nextState;
        RunHSM(ENTRY_EVENT);
    }

    ES_Tail();
    return ThisEvent;
}