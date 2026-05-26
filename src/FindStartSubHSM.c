/*
 * File: FindStartSubHSM.c
 *
 * Design:
 * - SpinInPlace: CCW spin, polls beacon or waits for stub timer.
 * - Backup: Reverses for 800ms to clear space.
 * - FrontCorrection: Delegates to FindFrontEdgeSubHSM for final alignment.
 */

#include "FindStartSubHSM.h"
#include "AutoRobotHSM.h"
#include "BOARD.h"
#include "Drive.h"
#include "ES_Configure.h"
#include "ES_Framework.h"
#include "FindFrontEdgeSubHSM.h"

// Speed and Timing Constants
#define SPIN_SPEED 700
#define BACK_SPEED 700

#define BEACON_STUB_TIMER 3
#define BEACON_STUB_MS 2000 /* Temporary fake beacon delay */

#define BACKUP_TIMER 4
#define BACKUP_DURATION_MS 800 /* Duration to back away from beacon */

#define FAKE_BEACON

typedef enum {
  InitPSubState,
  SpinInPlace,
  Backup,
  FrontCorrection,
} FindStartSubHSMState_t;

static const char *StateNames[] = {
    "InitPSubState",
    "SpinInPlace",
    "Backup",
    "FrontCorrection",
};

static FindStartSubHSMState_t CurrentState = InitPSubState;

/**
 * @Function InitFindStartSubHSM(void)
 * @return TRUE if successful, FALSE otherwise
 * @brief Initializes the sub-state machine */
uint8_t InitFindStartSubHSM(void) {
  ES_Event returnEvent;
  CurrentState = InitPSubState;

  returnEvent = RunFindStartSubHSM(INIT_EVENT);
  return (returnEvent.EventType == ES_NO_EVENT) ? TRUE : FALSE;
}

/**
 * @Function RunFindStartSubHSM(ES_Event ThisEvent)
 * @param ThisEvent - The event to be processed
 * @return ES_Event - Unhandled events or ES_NO_EVENT */
ES_Event RunFindStartSubHSM(ES_Event ThisEvent) {
  uint8_t makeTransition = FALSE;
  FindStartSubHSMState_t nextState;

  ES_Tattle();

  switch (CurrentState) {

  case InitPSubState:
    if (ThisEvent.EventType == ES_INIT) {
      nextState = SpinInPlace;
      makeTransition = TRUE;
      ThisEvent.EventType = ES_NO_EVENT;
    }
    break;

  // First Entry Event. Determines Functionality of spinning
  case SpinInPlace:
    // start driving the mecanum wheels in a spin direction
    if (ThisEvent.EventType == ES_ENTRY) {
      Drive_SetMecanum(0, 0, SPIN_SPEED);
      ES_Timer_InitTimer(BEACON_STUB_TIMER, BEACON_STUB_MS);
      ThisEvent.EventType = ES_NO_EVENT;
    } else if (ThisEvent.EventType == ES_TIMEOUT &&
               ThisEvent.EventParam == BEACON_STUB_TIMER) {
      // Within this event, check the beacon presence
      // we can begin to backup after beacon is detected
      // Check Beacon Prototype. For now we use define for beacon found sine code not present
      #ifdef FAKE_BEACON
      // ThisEvent.EventType = BEACON_FOUND;
      #elif 
      // ThisEvent.EventType = ES_NO_EVENT;
      #endif
    } else if (ThisEvent.EventType == BEACON_FOUND) {
      // begin backing up when we detect beacon
      nextState = Backup;
      makeTransition = TRUE;
      ThisEvent.EventType = ES_NO_EVENT;
    } else if (ThisEvent.EventType == ES_EXIT) {
      ES_Timer_StopTimer(BEACON_STUB_TIMER);
      Drive_Stop();
      ThisEvent.EventType = ES_NO_EVENT;
    }
    break;

  case Backup:
    if (ThisEvent.EventType == ES_ENTRY) {
      ES_Timer_InitTimer(BACKUP_TIMER, BACKUP_DURATION_MS);
      Drive_SetMecanum(-BACK_SPEED, 0, 0);
      ThisEvent.EventType = ES_NO_EVENT;
    } else if (ThisEvent.EventType == ES_TIMEOUT &&
               ThisEvent.EventParam == BACKUP_TIMER) {
      nextState = FrontCorrection;
      makeTransition = TRUE;
      ThisEvent.EventType = ES_NO_EVENT;
    } else if (ThisEvent.EventType == ES_EXIT) {
      ES_Timer_StopTimer(BACKUP_TIMER);
      Drive_Stop();
      ThisEvent.EventType = ES_NO_EVENT;
    }
    break;

  case FrontCorrection:
    // Pass events down to the lower-level alignment HSM
    ThisEvent = RunFindFrontEdgeSubHSM(ThisEvent);

    if (ThisEvent.EventType == FRONT_CORRECTION_DONE) {
      // Post completion back to parent HSM
      ES_Event returnEvent = {FIND_START_DONE, 0};
      PostAutoRobotHSM(returnEvent);

      // Sub-HSM is complete, consume event
      ThisEvent.EventType = ES_NO_EVENT;
    }
    break;

  default:
    break;
  }

  // Execute transition cleanly if flagged
  if (makeTransition) {
    // Execute Exit actions of current state safely without recursion
    RunFindStartSubHSM(EXIT_EVENT);
    CurrentState = nextState;
    // Execute Entry actions of next state
    RunFindStartSubHSM(ENTRY_EVENT);
  }

  ES_Tail();
  return ThisEvent;
}