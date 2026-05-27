#ifndef GYRO_HSM_H
#define GYRO_HSM_H

#include "ES_Configure.h"
#include "ES_Events.h"
#include <xc.h>
#include <stdint.h>

#define TRANSITION_TO(targetState, eventType) \
    do { \
        nextState = (targetState); \
        makeTransition = TRUE; \
        ThisEvent.EventType = (eventType); \
    } while(0)


///////////////////////////
// HSM Service functions //
///////////////////////////

uint8_t  InitHSM(uint8_t Priority);
uint8_t  PostHSM(ES_Event ThisEvent);
ES_Event RunHSM(ES_Event ThisEvent);

///////////////////
// Locate Beacon //
///////////////////

uint8_t  InitSHSM_FindBeacon(void);
ES_Event RunSHSM_LocateBeacon(ES_Event ThisEvent);

//////////////////////
// Align Front Wall //
//////////////////////

uint8_t  InitSHSM_AlignFrontWall(void);
ES_Event RunSHSM_AlignFrontWall(ES_Event ThisEvent);

////////////////////
// Align Top Wall //
////////////////////



/////////////////////
// Follow Top Wall //
/////////////////////

uint8_t  InitSHSM_FollowTopWall(void);
ES_Event RunSHSM_FollowTopWall(ES_Event ThisEvent);

uint8_t  InitFollowAvoidObjectSubHSM(void);
ES_Event RunFollowAvoidObjectSubHSM(ES_Event ThisEvent);

////////////////////////
// Launch Steel Balls //
////////////////////////




// 







#endif /* AUTOROBOTHSM_H */