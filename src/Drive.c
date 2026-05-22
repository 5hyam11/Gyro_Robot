#include <xc.h>
#include "BOARD.h"
#include "pwm.h"
#include "IO_Ports.h"
#include "Drive.h"

/* PWM pins */
#define PWM_FL  PWM_PORTY12
#define PWM_FR  PWM_PORTY04
#define PWM_BL  PWM_PORTZ06
#define PWM_BR  PWM_PORTY10

/* Direction pins */
#define FL_IN1_TRIS   PORTZ03_TRIS
#define FL_IN1_LAT    PORTZ03_LAT
#define FL_IN2_TRIS   PORTZ04_TRIS
#define FL_IN2_LAT    PORTZ04_LAT

#define FR_IN1_TRIS   PORTY05_TRIS
#define FR_IN1_LAT    PORTY05_LAT
#define FR_IN2_TRIS   PORTY06_TRIS
#define FR_IN2_LAT    PORTY06_LAT

#define BL_IN1_TRIS   PORTZ08_TRIS
#define BL_IN1_LAT    PORTZ08_LAT
#define BL_IN2_TRIS   PORTZ10_TRIS
#define BL_IN2_LAT    PORTZ10_LAT

#define BR_IN1_TRIS   PORTY07_TRIS
#define BR_IN1_LAT    PORTY07_LAT
#define BR_IN2_TRIS   PORTY08_TRIS
#define BR_IN2_LAT    PORTY08_LAT

typedef enum {
    MOTOR_FL = 0,
    MOTOR_FR = 1,
    MOTOR_BL = 2,
    MOTOR_BR = 3
} Motor_t;
// Drive speed min is 650
// Drive speed max is 1000
static void SetMotor(Motor_t which, int16_t signed_speed)
{
    uint16_t mag;
    uint8_t  forward;

    if (signed_speed > 0) {
        forward = 1;
        mag = (uint16_t)signed_speed;
    } else if (signed_speed < 0) {
        forward = 0;
        mag = (uint16_t)(-signed_speed);
    } else {
        forward = 0;
        mag = 0;
    }

    if (mag > DRIVE_MAX_SPEED) mag = DRIVE_MAX_SPEED;

    switch (which) {
        case MOTOR_FL:
            FL_IN1_LAT = (signed_speed != 0) ?  forward : 0;
            FL_IN2_LAT = (signed_speed != 0) ? !forward : 0;
            PWM_SetDutyCycle(PWM_FL, mag);
            break;
        case MOTOR_FR:
            FR_IN1_LAT = (signed_speed != 0) ?  forward : 0;
            FR_IN2_LAT = (signed_speed != 0) ? !forward : 0;
            PWM_SetDutyCycle(PWM_FR, mag);
            break;
        case MOTOR_BL:
            BL_IN1_LAT = (signed_speed != 0) ?  forward : 0;
            BL_IN2_LAT = (signed_speed != 0) ? !forward : 0;
            PWM_SetDutyCycle(PWM_BL, mag);
            break;
        case MOTOR_BR:
            BR_IN1_LAT = (signed_speed != 0) ?  forward : 0;
            BR_IN2_LAT = (signed_speed != 0) ? !forward : 0;
            PWM_SetDutyCycle(PWM_BR, mag);
            break;
    }
}

uint8_t Drive_Init(void)
{
    /* All direction pins as outputs */
    FL_IN1_TRIS = 0;  FL_IN2_TRIS = 0;
    FR_IN1_TRIS = 0;  FR_IN2_TRIS = 0;
    BL_IN1_TRIS = 0;  BL_IN2_TRIS = 0;
    BR_IN1_TRIS = 0;  BR_IN2_TRIS = 0;

    FL_IN1_LAT = 0;  FL_IN2_LAT = 0;
    FR_IN1_LAT = 0;  FR_IN2_LAT = 0;
    BL_IN1_LAT = 0;  BL_IN2_LAT = 0;
    BR_IN1_LAT = 0;  BR_IN2_LAT = 0;

    if (PWM_Init() != SUCCESS) return 0;
    if (PWM_AddPins(PWM_FL | PWM_FR | PWM_BL | PWM_BR) != SUCCESS) return 0;
    PWM_SetFrequency(PWM_5KHZ);

    PWM_SetDutyCycle(PWM_FL, 1000);
    PWM_SetDutyCycle(PWM_FR, 1000);
    PWM_SetDutyCycle(PWM_BL, 1000);
    PWM_SetDutyCycle(PWM_BR, 1000);

    return 1;
}

void Drive_Stop(void)
{
    SetMotor(MOTOR_FL, 0);
    SetMotor(MOTOR_FR, 0);
    SetMotor(MOTOR_BL, 0);
    SetMotor(MOTOR_BR, 0);
}

void Drive_Forward(uint16_t speed)
{
    SetMotor(MOTOR_FL,  (int16_t)speed);
    SetMotor(MOTOR_FR,  (int16_t)speed);
    SetMotor(MOTOR_BL,  (int16_t)speed);
    SetMotor(MOTOR_BR,  (int16_t)speed);
}

void Drive_Backward(uint16_t speed)
{
    SetMotor(MOTOR_FL, -(int16_t)speed);
    SetMotor(MOTOR_FR, -(int16_t)speed);
    SetMotor(MOTOR_BL, -(int16_t)speed);
    SetMotor(MOTOR_BR, -(int16_t)speed);
}

void Drive_Left(uint16_t speed)
{
    SetMotor(MOTOR_FL, -(int16_t)speed);
    SetMotor(MOTOR_FR,  (int16_t)speed);
    SetMotor(MOTOR_BL,  (int16_t)speed);
    SetMotor(MOTOR_BR, -(int16_t)speed);
}

void Drive_Right(uint16_t speed)
{
    SetMotor(MOTOR_FL,  (int16_t)speed);
    SetMotor(MOTOR_FR, -(int16_t)speed);
    SetMotor(MOTOR_BL, -(int16_t)speed);
    SetMotor(MOTOR_BR,  (int16_t)speed);
}


void Drive_SetMecanum(int16_t y, int16_t x, int16_t spin)
{
    int16_t fl = y + x + spin;
    int16_t fr = y - x - spin;
    int16_t bl = y - x + spin;
    int16_t br = y + x - spin;
    
    int16_t maxMag = DRIVE_MAX_SPEED;
    int16_t absFL = (fl < 0) ? -fl : fl;
    int16_t absFR = (fr < 0) ? -fr : fr;
    int16_t absBL = (bl < 0) ? -bl : bl;
    int16_t absBR = (br < 0) ? -br : br;
  
    int16_t peak = absFL;
    if (absFR > peak) peak = absFR;
    if (absBL > peak) peak = absBL;
    if (absBR > peak) peak = absBR;

    if (peak > maxMag) {

        fl = (int16_t)(((int32_t)fl * maxMag) / peak);
        fr = (int16_t)(((int32_t)fr * maxMag) / peak);
        bl = (int16_t)(((int32_t)bl * maxMag) / peak);
        br = (int16_t)(((int32_t)br * maxMag) / peak);
    }

    SetMotor(MOTOR_FL, fl);
    SetMotor(MOTOR_FR, fr);
    SetMotor(MOTOR_BL, bl);
    SetMotor(MOTOR_BR, br);
}