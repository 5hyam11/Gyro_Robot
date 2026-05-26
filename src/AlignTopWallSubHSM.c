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

#include "AlignTopWallSubHSM.h"

#include <stdio.h>

#include "BOARD.h"
#include "Drive.h"
#include "ES_Configure.h"
#include "ES_Events.h"
#include "ES_Framework.h"
#include "TemplateSubHSM.h"

// extra services and other modules
#include "TapeService.h"

/*******************************************************************************
 * MODULE #DEFINES                                                             *
 ******************************************************************************/

#define K_TRANS 0.4f
#define K_ROT 0.3f

typedef enum {
  InitPSubState,
  SearchingForLine,
  Aligning,
  AlignedHold
} TopWallAlignState_t;

static const char* StateNames[] = {
  "InitPSubState",     //
  "SearchingForLine",  //
  "Aligning",          //
  "AlignedHold"        //
};
/*******************************************************************************
 * PRIVATE FUNCTIONS
 *******************************************************************************/
static void PerformAlignmentCalculations(ES_Event TapeSensor) {
    int targetX = BaseSpeed.x;
    int targetY = BaseSpeed.y;
    int targetOmega = 0;

    if (right && !left) {
        targetVx += K_TRANS;
    } else if (left && !right) {
        targetVx -= K_TRANS;
    }

    if (center) {
        if (right && !left) {
            targetOmega = (TargetArray == ARRAY_FRONT) ? -K_ROT : K_ROT;
        } else if (left && !right) {
            targetOmega = (TargetArray == ARRAY_FRONT) ? K_ROT : -K_ROT;
        }
    }

    Drive_SetMecanum(targetVx, targetVy, targetOmega);
}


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
uint8_t InitTemplateSubHSM(void) {
  ES_Event returnEvent;

  CurrentState = InitPSubState;
  returnEvent = RunAlignTopWallSubHSM(INIT_EVENT);
  if (returnEvent.EventType == ES_NO_EVENT) {
    return TRUE;
  }
  return FALSE;
}

/**
 * @Function RunAlignTopWallSubHSM(ES_Event ThisEvent)
 * @param ThisEvent - the event (type and param) to be responded.
 * @return Event - return event (type and param), in general should be
 * ES_NO_EVENT
 * @brief This function is where you implement the whole of the heirarchical
 * state machine, as this is called any time a new event is passed to the event
 *        queue. This function will be called recursively to implement the
 * correct order for a state transition to be: exit current state -> enter next
 * state using the ES_EXIT and ES_ENTRY events.
 * @note Remember to rename to something appropriate.
 *       The lower level state machines are run first, to see if the event is
 * dealt with there rather than at the current level. ES_EXIT and ES_ENTRY
 * events are not consumed as these need to pass pack to the higher level state
 * machine.
 * @author J. Edward Carryer, 2011.10.23 19:25
 * @author Gabriel H Elkaim, 2011.10.23 19:25 */
ES_Event RunAlignTopWallSubHSM(ES_Event ThisEvent) {
  uint8_t makeTransition = FALSE;  // use to flag transition
  TopWallAlignState_t nextState;   // <- change type to correct enum

  ES_Tattle();  // trace call stack

  switch (CurrentState) {
    case InitPSubState:  // If current state is initial Psedudo State
      if (ThisEvent.EventType == ES_INIT)  // only respond to ES_Init
      {
        // Transition logic from Initial Pseudo-State
        // Attempt to enter the first active state (SearchingForLine)
        nextState = SearchingForLine;
        makeTransition = TRUE;
        ThisEvent.EventType =
            ES_NO_EVENT;  // Consume event after initiating transition
      }
      break;

    case SearchingForLine:  // State for searching for the target line
                            // Handle events relevant to searching (e.g.,
                            // EVENT_START_SEARCH)
      if (ThisEvent.EventType == ES_ENTRY) {
        DriveMecanumChassis(BaseSpeed.vx, BaseSpeed.vy, 0.0f);
      }

      if (ThisEvent.EventType == TAPE_DETECTED) {
        printf("Event [TAPE_DETECTED] triggered by sensor: ");
        PrintSensorName((TapeSensorIndex_t)ThisEvent.EventParam);
        printf("\n");

        nextState = Aligning;
        makeTransition = TRUE;
        ThisEvent.EventType = ES_NO_EVENT;
      }
      break;
      break;

    case Aligning:  // State for actively aligning
      // Handle events relevant to alignment (e.g., EVENT_ALIGNMENT_COMPLETE)
      if (ThisEvent.EventType == ES_ALIGNMENT_COMPLETE) {
        // Successfully aligned, transition to holding state
        nextState = AlignedHold;
        makeTransition = TRUE;
        ThisEvent.EventType = ES_NO_EVENT;
      }
      // In a real implementation, 'Do' logic would run here if no transition
      // occurs
      break;

    case AlignedHold:  // State for holding position
      // Handle events that might trigger exit from hold (e.g.,
      // EVENT_USER_ABORT)
      if (ThisEvent.EventType == ES_USER_ABORT) {
        // Abort sequence, maybe go back to searching
        nextState = InitPSubState;
        makeTransition = TRUE;
        ThisEvent.EventType = ES_NO_EVENT;
      }
      // Default: Stay in this state until an exit condition is met
      break;

    default:  // all unhandled states fall into here
      break;
  }  // end switch on Current State

  if (makeTransition ==
      TRUE) {  // making a state transition, send EXIT and ENTRY
    // 1. Exit current state
    RunAlignTopWallSubHSM(EXIT_EVENT);  // <- rename to your own Run function
    // 2. Change state
    CurrentState = nextState;
    // 3. Enter new state
    RunAlignTopWallSubHSM(ENTRY_EVENT);  // <- rename to your own Run function
  }

  ES_Tail();  // trace call stack end
  return ThisEvent;
}

/*******************************************************************************
 * PRIVATE FUNCTIONS                                                           *
 ******************************************************************************/
