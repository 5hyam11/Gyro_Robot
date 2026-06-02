#ifndef GYRO_SHOOTBALL_H
#define GYRO_SHOOTBALL_H

#include "ES_Configure.h"
#include "ES_Framework.h"

/* Timers dedicated to the shoot-ball FSM (wired to PostShootBall in ES_Configure.h) */
#define SHOOT_MAIN_TIMER 8
#define SHOOT_SECOND_TIMER 9
#define SHOOT_PERIOD_TIMER 10

uint8_t InitShootBall(uint8_t Priority);
uint8_t PostShootBall(ES_Event ThisEvent);
ES_Event RunShootBall(ES_Event ThisEvent);

#endif /* GYRO_SHOOTBALL_H */
