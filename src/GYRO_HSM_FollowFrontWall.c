/*
 * File: FollowLineSubHSM.c
 *
 * Stub. Fill in when implementing wall-follow / side-line tracking.
 */

#include "ES_Configure.h"
#include "ES_Framework.h"
#include "BOARD.h"
#include "GYRO_HSM.h"

typedef enum {
    InitPSubState,
    SubFirstState,
} FollowLineSubHSMState_t;

static const char *StateNames[] = {
    "InitPSubState",
    "SubFirstState",
};

static FollowLineSubHSMState_t CurrentState = InitPSubState;

uint8_t InitSHSMFollowFrontWall(void) {
    ES_Event returnEvent;
    CurrentState = InitPSubState;
    returnEvent = RunSHSM_FollowTopWall(INIT_EVENT);
    if (returnEvent.EventType == ES_NO_EVENT) {
        return TRUE;
    }
    return FALSE;
}

ES_Event RunSHSM_FollowFrontWall(ES_Event ThisEvent) {
    uint8_t makeTransition = FALSE;
    FollowLineSubHSMState_t nextState;

    ES_Tattle();

    switch (CurrentState) {
    case InitPSubState:
        if (ThisEvent.EventType == ES_INIT) {
            nextState = SubFirstState;
            makeTransition = TRUE;
            ThisEvent.EventType = ES_NO_EVENT;
        }
        break;

    case SubFirstState:
        break;

    default:
        break;
    }

    if (makeTransition == TRUE) {
        RunSHSM_FollowTopWall(EXIT_EVENT);
        CurrentState = nextState;
        RunSHSM_FollowTopWall(ENTRY_EVENT);
    }

    ES_Tail();
    return ThisEvent;
}