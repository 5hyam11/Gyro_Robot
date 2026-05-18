#ifndef Drive_H
#define Drive_H

#include "ES_Configure.h"

/*
 * Mecanum drive control.
 *
 * Pin map (matches Drive.c):
 *   FL  PWM=Y12  IN1=X03  IN2=X04
 *   FR  PWM=Y10  IN1=X05  IN2=X06
 *   BL  PWM=Z06  IN1=Z03  IN2=Z04
 *   BR  PWM=X11  IN1=Z05  IN2=Z07
 *
 * Speed range: 0 to DRIVE_MAX_SPEED (1000).
 *   0    = stopped
 *   500  = 50% PWM duty cycle
 *   1000 = full speed
 */

#define DRIVE_MAX_SPEED 1000

/* Call once at startup. Returns 1 on success, 0 on failure. */
uint8_t Drive_Init(void);

/* Stop all 4 motors. */
void Drive_Stop(void);

/* All 4 wheels spin forward. */
void Drive_Forward(uint16_t speed);

/* All 4 wheels spin reverse. */
void Drive_Backward(uint16_t speed);

/* Strafe left (slide sideways without rotating). */
void Drive_Left(uint16_t speed);

/* Strafe right (slide sideways without rotating). */
void Drive_Right(uint16_t speed);

#endif