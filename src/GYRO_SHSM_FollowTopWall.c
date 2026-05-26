/*
 * File: TemplateSubHSM.c
 * Author: J. Edward Carryer
 * Modified: Gabriel H Elkaim
 *
 * Template file to set up a Heirarchical State Machine to work with the Events
 * and Services Framework (ES_Framework) on the Uno32 for the CMPE-118/L class.
 * Note that this file will need to be modified to fit your exact needs, and
 * most of the names will have to be changed to match your code.
 *
 * There is for a substate machine. Make sure it has a unique name
 *
 * This is provided as an example and a good place to start.
 *
 * History
 * When           Who     What/Why
 * -------------- ---     --------
 * 09/13/13 15:17 ghe      added tattletail functionality and recursive calls
 * 01/15/12 11:12 jec      revisions for Gen2 framework
 * 11/07/11 11:26 jec      made the queue static
 * 10/30/11 17:59 jec      fixed references to CurrentEvent in RunTemplateSM()
 * 10/23/11 18:20 jec      began conversion from SMTemplate.c (02/20/07 rev)
 */

/*******************************************************************************
 * MODULE #INCLUDE                                                             *
 ******************************************************************************/

#include "GYRO_SHSM_FollowTopWall.h"

#include <stdio.h>

#include "BOARD.h"
#include "ES_Configure.h"
#include "ES_Events.h"
#include "ES_Framework.h"
#include "GYRO.h"

// extra services and other modules
#include "GYRO_TapeService.h"

/*******************************************************************************
 * MODULE #DEFINES                                                             *
 ******************************************************************************/

#define K_TRANS 0.4f
#define K_ROT 0.3f

#define TRANSITION_TO(targetState, eventType) \
  do {                                        \
    nextState = (targetState);                \
    makeTransition = TRUE;                    \
    ThisEvent.EventType = (eventType);        \
  } while (0)

typedef enum {
  InitPSubState,
  // line following and adjustments
  followLine,  // default following state
  RecoverCW,   // recover clockwise
  RecoverCCW,  // recover counterclockwise
  // object avoidance and recovery
  AvoidDown,     // go around object
  AvoidForward,  // go above object
  AboidBack,     // go back to line

} TopWallAlignState_t;

static const char* StateNames[] = {
  "InitPSubState",  //
  "followLine",     //
  "RecoverCW",      //
  "RecoverCCW",     //
};
/*******************************************************************************
 * PRIVATE FUNCTIONS
 *******************************************************************************/

/*******************************************************************************
 * PRIVATE FUNCTION PROTOTYPES                                                 *
 ******************************************************************************/
/* Prototypes for private functions for this machine. They should be functions
   relevant to the behavior of this state machine */

/*******************************************************************************
 * PRIVATE MODULE VARIABLES        *
 ******************************************************************************/
/* You will need MyPriority and the state variable; you may need others as well.
 * The type of state variable should match that of enum in header file. */

static TopWallAlignState_t CurrentState =
    InitPSubState;  // <- change name to match ENUM
static uint8_t MyPriority;

/*******************************************************************************
 * PUBLIC FUNCTIONS                                                            *
 ******************************************************************************/

/**
 * @Function InitTemplateSubHSM(uint8_t Priority)
 * @param Priority - internal variable to track which event queue to use
 * @return TRUE or FALSE
 * @brief This will get called by the framework at the beginning of the code
 *        execution. It will post an ES_INIT event to the appropriate event
 *        queue, which will be handled inside RunTemplateFSM function. Remember
 *        to rename this to something appropriate.
 *        Returns TRUE if successful, FALSE otherwise
 * @author J. Edward Carryer, 2011.10.23 19:25 */
uint8_t InitSHSM_FollowTopWall(void) {
  ES_Event returnEvent;

  CurrentState = InitPSubState;
  returnEvent = RunSHSM_FollowTopWall(INIT_EVENT);
  if (returnEvent.EventType == ES_NO_EVENT) {
    return TRUE;
  }
  return FALSE;
}

/**
 * @Function RunFollowTopWallSubHSM(ES_Event ThisEvent)
 * @param ThisEvent - the event (type and param) to be responded.
 * @return Event - return event (type and param), in general should be
 * ES_NO_EVENT
 * @brief  implements the logic for the follow top wall substatemachine. ensures
 * proper functionality and line following by bouncing between the front right
 * and right sensor. in the event we encounter an object, we process the object
 * as a series of sub states, slide -Y, slide +X, slide -Y until over the edge
 * tape, continue driving into follow line
 * @note
 */
ES_Event RunSHSM_FollowTopWall(ES_Event ThisEvent) {
  uint8_t makeTransition = FALSE;  // use to flag transition
  TopWallAlignState_t nextState;   // <- change type to correct enum

  ES_Tattle();  // trace call stack

  switch (CurrentState) {
    case InitPSubState:  // If current state is initial Psedudo State
      if (ThisEvent.EventType == ES_INIT)  // only respond to ES_Init
      {
        // Transition logic from Initial Pseudo-State
        // Attempt to enter the first active state (SearchingForLine)
        TRANSITION_TO(followLine, ES_NO_EVENT);
      }
      break;
    case followLine:
      /**
       * State for searching for the target line handes transition to correction
       * states and following line
       */
      // state entered
      if (ThisEvent.EventType == ES_ENTRY) {
        Drive_SetMecanum(0, 1000, 0);
        ThisEvent.EventType = ES_NO_EVENT;
      }
      // process a tape detected event
      else if (ThisEvent.EventType == TAPE_DETECTED) {
        TapeSensorIndex_t tapeValue = ThisEvent.EventParam;
        if (tapeValue == (TAPE_FRONT_RIGHT)) {
          // do a counterclockwise rotation
          TRANSITION_TO(RecoverCCW, ES_NO_EVENT);
        }
        if (tapeValue == (TAPE_RIGHT)) {
          // do a clockwise rotation
          TRANSITION_TO(RecoverCW, ES_NO_EVENT);
        }
      }
      // state exit
      else if (ThisEvent.EventType == ES_EXIT) {
        // reset motor speeds
        Drive_SetMecanum(0, 0, 0);
        ThisEvent.EventType = ES_NO_EVENT;
      }
      break;

    case RecoverCW:
      if (ThisEvent.EventType == ES_ENTRY) {
        // init timer for holding the turn (optional)
        // start turning
        Drive_SetMecanum(0, 1000, 600);
        ThisEvent.EventType = ES_NO_EVENT;
      } else if (ThisEvent.EventType == TAPE_LOST) {  // do check for timer
        // end the timer event (if needed)
        // stop the turn
        TRANSITION_TO(followLine, ES_NO_EVENT);
      } else if (ThisEvent.EventType == ES_EXIT) {
        Drive_SetMecanum(0, 0, 0);
        ThisEvent.EventType = ES_NO_EVENT;
      }
      break;

    case RecoverCCW:
      if (ThisEvent.EventType == ES_ENTRY) {
        // init timer for holding the turn (optional)
        // start turning
        Drive_SetMecanum(0, 1000, -600);
        ThisEvent.EventType = ES_NO_EVENT;
      } else if (ThisEvent.EventType == TAPE_LOST) {
        // Check specifically if the loss occurred on the front right sensor
        if (ThisEvent.EventParam == TAPE_FRONT_RIGHT) {
          // Action: Stop the turn and transition to followLine state
          TRANSITION_TO(followLine, ES_NO_EVENT);
        }
      } else if (ThisEvent.EventType == ES_EXIT) {
        Drive_SetMecanum(0, 0, 0);
        ThisEvent.EventType = ES_NO_EVENT;
      }
      break;

    default:  // all unhandled states fall into here
      break;
  }  // end switch on Current State

  if (makeTransition ==
      TRUE) {  // making a state transition, send EXIT and ENTRY
    // 1. Exit current state
    RunSHSM_FollowTopWall(EXIT_EVENT);
    // 2. Change state
    CurrentState = nextState;
    // 3. Enter new state
    RunSHSM_FollowTopWall(ENTRY_EVENT);
  }

  ES_Tail();  // trace call stack end
  return ThisEvent;
}

/*******************************************************************************
 * PRIVATE FUNCTIONS                                                           *
 ******************************************************************************/
