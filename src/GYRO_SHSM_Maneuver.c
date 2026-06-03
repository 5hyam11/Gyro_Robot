#include <stdio.h>

#include "BOARD.h"
#include "ES_Configure.h"
#include "ES_Framework.h"
#include "GYRO.h"

/**
 * @enum SHSM_State_t
 * @brief States for the Sub-HSM Maneuver machine
 *
 * The states represent different phases of the robot's maneuvering behavior:
 * - InitPState: Initial state for preparing the maneuver
 * - BehindOBJLeft: Maneuvering to the left of an object
 * - BehindOBJReverse: Reversing while behind an object
 * - LeftOBJ: Moving left past an object
 * - BehindOBJRight: Maneuvering to the right of an object
 * - DriftRight: Drifting to the right
 * - CrabRight: Crabbing movement to the right
 * - Done: Final state indicating completion of the maneuver
 */
typedef enum {
    InitPState,
    //    BehindOBJFoward,
    BehindOBJReverse,
    BehindOBJLeft,
    LeftOBJ,
    BehindOBJRight,
    DriftRight,
    CrabRight,
    Done,

} SHSM_State_t;

/**
 * @brief State names for debugging and logging purposes
 */
static const char* StateNames[] = { "InitPSubState",
                                    //    "BehindOBJFoward",
                                    "BehindOBJReverse",
                                    "BehindOBJLeft",
                                    "LeftOBJ",
                                    "BehindOBJRight",
                                    "DriftRight",
                                    "CrabRight",
                                    "Done" };

/**
 * @brief Current state of the Sub-HSM Maneuver machine
 */
static SHSM_State_t CurrentState = InitPState;

/**
 * @brief Time spent drifting left (in milliseconds)
 */
static int LeftMS = 0;  // the amount of time spent drifting left

/**
 * @brief Timestamp when drifting left started
 */
static uint32_t StartLeftTime = 0;

/**
 * @brief Counter for objects cleared during maneuvering
 */
static int OBJS_Cleared = 0;

/**
 * @brief Main function for the Sub-HSM Maneuver machine
 *
 * This function handles events and transitions between states in the maneuvering sub-state machine.
 * It implements the logic for navigating around objects and completing the maneuver.
 *
 * @param ThisEvent The event that triggered the state machine transition
 * @return The event to be processed next
 */
ES_Event RunSHSM_Maneuver(ES_Event ThisEvent) {
    printf(
        "Maneuver %s: %s %d\n",
        StateNames[CurrentState],
        EventNames[ThisEvent.EventType],
        ThisEvent.EventParam
    );

    uint8_t makeTransition = FALSE;
    SHSM_State_t nextState;

    ES_Tattle();
    switch (CurrentState) {
        case InitPState:
            if (ThisEvent.EventType != ES_EXIT) {
                // Reset object counter and transition to initial maneuver state
                OBJS_Cleared = 0;
                TRANSITION_TO(BehindOBJLeft, ES_NO_EVENT);
            }
            break;

        case BehindOBJLeft:
            switch (ThisEvent.EventType) {
                case ES_ENTRY:
                    // Start moving left to navigate around the object
                    Drive_SetMecanum(-100, 1000, 0);
                    StartLeftTime = ES_Timer_GetTime();
                    break;

                case ES_EXIT:
                    // Track the time spent drifting left
                    LeftMS += ES_Timer_GetTime() - StartLeftTime;
                    break;

                case BUMP_LOST:
                    switch (ThisEvent.EventParam) {
                        case BUMP_BR:
                        case BUMP_BL:
                            // If bump sensors are no longer pressed, transition to reverse state
                            if (!BumpService_IsPressed(BUMP_BR) && !BumpService_IsPressed(BUMP_BL))
                                TRANSITION_TO(BehindOBJReverse, ES_NO_EVENT);
                            break;
                    }
                    break;
            }
            break;

        case BehindOBJReverse:
            switch (ThisEvent.EventType) {
                case ES_ENTRY:
                    // Reverse to move away from the object
                    Drive_SetMecanum(-1000, 0, 0);
                    ES_Timer_InitTimer(MAIN_TIMER, 800);
                    ThisEvent.EventType = ES_NO_EVENT;
                    break;

                case ES_TIMEOUT:
                    if (ThisEvent.EventParam != MAIN_TIMER) break;
                    // After reversing for 800ms, transition to left object state
                    TRANSITION_TO(LeftOBJ, ES_NO_EVENT);
                    break;

                case BUMP_PRESSED:
                    switch (ThisEvent.EventParam) {
                        case BUMP_BR:
                        case BUMP_BL:
                            // If bump sensors are pressed, transition back to left maneuver state
                            TRANSITION_TO(BehindOBJLeft, ES_NO_EVENT);
                            break;
                    }
                    break;
            }
            break;

        case LeftOBJ:
            switch (ThisEvent.EventType) {
                case ES_ENTRY:
                    // Increment object counter and move left past the object
                    OBJS_Cleared++;
                    Drive_SetMecanum(-1000, -100, 50);
                    ES_Timer_InitTimer(MAIN_TIMER, 800);
                    ThisEvent.EventType = ES_NO_EVENT;
                    break;

                case ES_TIMEOUT:
                    if (ThisEvent.EventParam == MAIN_TIMER)
                        // After 800ms, transition to drift right state
                        TRANSITION_TO(DriftRight, ES_NO_EVENT);
                    break;

                case BUMP_PRESSED:
                    switch (ThisEvent.EventParam) {
                        case BUMP_FL:
                            // If front left bump is pressed, transition based on object count
                            if (OBJS_Cleared == 1)
                                TRANSITION_TO(BehindOBJLeft, ES_NO_EVENT);
                            else
                                TRANSITION_TO(BehindOBJRight, ES_NO_EVENT);
                            break;
                        case BUMP_FR:
                            // If front right bump is pressed, transition to right maneuver state
                            TRANSITION_TO(BehindOBJRight, ES_NO_EVENT);
                            break;
                    }

                    break;
            }
            break;

        case BehindOBJRight:
            switch (ThisEvent.EventType) {
                case ES_ENTRY:
                    // Move right to navigate around the object
                    Drive_SetMecanum(-100, -650, 0);
                    // Calculate time to drift right based on previous left drift time
                    uint32_t RightMS = LeftMS > 500 ? LeftMS - 500 : 0;
                    RightMS = (RightMS * 2) / 3;
                    if (RightMS == 0)
                        // If no time to drift right, transition to drift right state immediately
                        TRANSITION_TO(DriftRight, ES_NO_EVENT);
                    else
                        // Otherwise, set a timer for the calculated drift time
                        ES_Timer_InitTimer(
                            MAIN_TIMER, RightMS
                        );  // go left the amount of time drifted right - 500 ms before checking for
                            // tape
                    break;

                case ES_TIMEOUT:
                    if (ThisEvent.EventParam != MAIN_TIMER) break;
                    // After drifting right for the calculated time, transition to drift right state
                    TRANSITION_TO(DriftRight, ES_NO_EVENT);
                    break;
            }
            break;

        case DriftRight:
            switch (ThisEvent.EventType) {
                case ES_ENTRY:
                    // Drift right to align with the tape
                    Drive_SetMecanum(100, -1000, 0);
                    ThisEvent.EventType = ES_NO_EVENT;
                    break;
                case TAPE_DETECTED:
                    // If tape is detected on the right, transition to crab right state
                    if (ThisEvent.EventParam == TAPE_BR) TRANSITION_TO(CrabRight, ES_NO_EVENT);
                    break;
            }
            break;

        case CrabRight:
            switch (ThisEvent.EventType) {
                case ES_ENTRY:
                    // Crab move right to follow the tape
                    Drive_SetMecanum(0, -800, 0);
                    ThisEvent.EventType = ES_NO_EVENT;
                    break;
                case TAPE_LOST:
                    // If tape is lost on the right, transition to done state
                    if (ThisEvent.EventParam == TAPE_R) {
                        TRANSITION_TO(Done, ES_NO_EVENT);
                    }
                    break;
            }
            break;

        case Done:
            switch (ThisEvent.EventType) {
                case ES_ENTRY:
                    // Post the done event to the parent HSM
                    PostHSM((ES_Event){ SHSM_DONE, 0 });
                    break;

                case ES_EXIT:
                    ThisEvent.EventType = ES_NO_EVENT;
                    break;

                case ES_INIT:
                    // Transition back to initial state on initialization
                    TRANSITION_TO(InitPState, ES_NO_EVENT);
                    break;

                default:
                    ThisEvent.EventType = SHSM_DONE;
                    break;
            }
            break;
    }

    if (makeTransition == TRUE) {
        // Stop the timer and drive system when transitioning states
        ES_Timer_StopTimer(MAIN_TIMER);
        Drive_Stop();
        RunSHSM_Maneuver(EXIT_EVENT);
        CurrentState = nextState;
        RunSHSM_Maneuver(ENTRY_EVENT);
    }

    ES_Tail();  // trace call stack end
    return ThisEvent;
}