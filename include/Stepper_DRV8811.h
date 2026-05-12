#ifndef Stepper_H
#define Stepper_H

#include <BOARD.h>

/*******************************************************************************
 * DRIVE MODE — must select DRV8811_DRIVE                                      *
 ******************************************************************************/

#define DRV8811_DRIVE


/* Compile-time guard: ensure only DRV8811_DRIVE is active */
#if defined FULL_STEP_DRIVE || defined HALF_STEP_DRIVE || defined WAVE_DRIVE
#error "Remove FULL_STEP_DRIVE / HALF_STEP_DRIVE / WAVE_DRIVE — use DRV8811_DRIVE"
#endif

/*******************************************************************************
 * DRV8811 PIN MAPPING                                                         *
 * Change these three lines to match your physical wiring to J1 on the        *
 * DRV8811 module.                                                             *
 ******************************************************************************/

/* STEP pulse output — DRV8811 J1 pin 3 */
#define TRIS_DRV_STEP   TRISEbits.TRISE4   /* PORTZ_03 */
#define DRV_STEP        LATEbits.LATE4

/* DIR output — DRV8811 J1 pin 4 */
#define TRIS_DRV_DIR    TRISFbits.TRISF1   /* PORTZ_04 */
#define DRV_DIR         LATFbits.LATF1

/* ENABLE output — DRV8811 J1 pin 5 (active HIGH to enable drive) */
#define TRIS_DRV_ENABLE TRISEbits.TRISE3   /* PORTZ_05 */
#define DRV_ENABLE      LATEbits.LATE3

/*******************************************************************************
 * PUBLIC #DEFINES                                                             *
 ******************************************************************************/

#define FORWARD 1
#define REVERSE 0

/*******************************************************************************
 * PUBLIC FUNCTION PROTOTYPES  (identical to original Stepper.h)              *
 ******************************************************************************/

/**
 * @Function: Stepper_Init(void)
 * @return SUCCESS or ERROR
 * @brief Initialises the DRV8811 drive module. Configures STEP, DIR, ENABLE
 *        GPIO pins and TIMER3 interrupt. Defaults to 100 Hz step rate.
 */
int8_t Stepper_Init(void);

/**
 * @Function Stepper_SetRate(uint16_t rate)
 * @param rate  pulses/second sent to the STEP pin (= microsteps/second).
 *              0 is a special case (0.5 Hz). Max is 20 000.
 * @return SUCCESS or ERROR
 * @brief Adjusts TIMER3 period to produce the requested STEP pulse rate.
 */
int8_t Stepper_SetRate(uint16_t rate);

/**
 * @Function Stepper_GetRate(void)
 * @return current step rate in pulses/second
 */
uint16_t Stepper_GetRate(void);

/**
 * @Function Stepper_SetSteps(uint8_t direction, int32_t steps)
 * @param direction  FORWARD or REVERSE
 * @param steps      number of step pulses to queue
 * @return SUCCESS or ERROR
 * @brief Loads direction and step count without starting motion.
 */
int8_t Stepper_SetSteps(uint8_t direction, int32_t steps);

/**
 * @Function Stepper_InitSteps(uint8_t direction, int32_t steps)
 * @param direction  FORWARD or REVERSE
 * @param steps      number of step pulses
 * @return SUCCESS or ERROR
 * @brief Loads direction and step count and immediately starts stepping.
 */
int8_t Stepper_InitSteps(uint8_t direction, int32_t steps);

/**
 * @Function Stepper_StartSteps(void)
 * @return SUCCESS or ERROR
 * @brief Begins generating STEP pulses using the previously loaded count.
 */
int8_t Stepper_StartSteps(void);

/**
 * @Function Stepper_StopsSteps(void)   (name kept from original)
 * @return SUCCESS or ERROR
 * @brief Halts STEP pulse generation and de-energises the coils.
 */
int8_t Stepper_StopsSteps(void);

/**
 * @Function Stepper_GetRemainingSteps(void)
 * @return number of step pulses remaining
 */
int32_t Stepper_GetRemainingSteps(void);

/**
 * @Function Stepper_GetDirection(void)
 * @return FORWARD or REVERSE
 */
int8_t Stepper_GetDirection(void);

/**
 * @Function Stepper_IsStepping(void)
 * @return TRUE if currently generating STEP pulses, FALSE otherwise
 */
int8_t Stepper_IsStepping(void);

/**
 * @Function Stepper_End(void)
 * @return SUCCESS or ERROR
 * @brief Shuts down the module (timer, interrupt, GPIO). Re-init with
 *        Stepper_Init() to restart.
 */
int8_t Stepper_End(void);

#endif /* Stepper_H */
