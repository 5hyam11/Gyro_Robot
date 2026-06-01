# ece118_robot

robot code for GYRO ZEPPELI WYRIIII

# GYRO Project — Pin Definitions Reference

---

## Motor Drive Pins (`GYRO_Drive.c`)

### PWM Output Pins

| Define        | Port   | Pin | Description                                                    |
|---------------|--------|-----|----------------------------------------------------------------|
| `PWM_FL`      | PORT Y | 12  | Front-Left motor PWM signal                                    |
| `PWM_FR`      | PORT Y | 04  | Front-Right motor PWM signal                                   |
| `PWM_BL`      | PORT Z | 06  | Back-Left motor PWM signal                                     |
| `PWM_BR`      | PORT Y | 10  | Back-Right motor PWM signal                                    |
| `PWM_LOADER`  | PORT X | 11  | Loader mechanism PWM signal ⚠️ shares pin with `TAPE_FL_PIN`  |

### Direction Control Pins — Front-Left Motor (FL)

| Define       | Port   | Pin | Description                         |
|--------------|--------|-----|-------------------------------------|
| `FL_IN1_TRIS` / `FL_IN1_LAT` | PORT Z | 04  | Front-Left motor direction input 1 |
| `FL_IN2_TRIS` / `FL_IN2_LAT` | PORT Z | 03  | Front-Left motor direction input 2 |

### Direction Control Pins — Front-Right Motor (FR)

| Define       | Port   | Pin | Description                          |
|--------------|--------|-----|--------------------------------------|
| `FR_IN1_TRIS` / `FR_IN1_LAT` | PORT Y | 06  | Front-Right motor direction input 1 |
| `FR_IN2_TRIS` / `FR_IN2_LAT` | PORT Y | 05  | Front-Right motor direction input 2 |

### Direction Control Pins — Back-Left Motor (BL)

| Define       | Port   | Pin | Description                         |
|--------------|--------|-----|-------------------------------------|
| `BL_IN1_TRIS` / `BL_IN1_LAT` | PORT Z | 08  | Back-Left motor direction input 1  |
| `BL_IN2_TRIS` / `BL_IN2_LAT` | PORT Z | 07  | Back-Left motor direction input 2  |

### Direction Control Pins — Back-Right Motor (BR)

| Define       | Port   | Pin | Description                          |
|--------------|--------|-----|--------------------------------------|
| `BR_IN1_TRIS` / `BR_IN1_LAT` | PORT Y | 08  | Back-Right motor direction input 1  |
| `BR_IN2_TRIS` / `BR_IN2_LAT` | PORT Y | 07  | Back-Right motor direction input 2  |

---

## IR Beacon Sensor Pins (`GYRO_EventChecker.c`)

ADC pins sampled at ~8 kHz to detect a 1 kHz IR beacon via DFT magnitude.

| Define        | Port   | Pin | Sensor Index | Description                         |
|---------------|--------|-----|--------------|-------------------------------------|
| `AD_PORTV3`   | PORT V | 03  | `IR_Right` (index 0) | Right-side IR beacon receiver  |
| `AD_PORTV4`   | PORT V | 04  | `IR_Left`  (index 1) | Left-side IR beacon receiver   |
| `AD_PORTV5`   | PORT V | 05  | (unused / reserved)  | IR sensor channel 3            |
| `AD_PORTV6`   | PORT V | 06  | (unused / reserved)  | IR sensor channel 4            |

> `AD_PORTV3` and `AD_PORTV4` are actively processed in the DFT magnitude calculation. `AD_PORTV5` and `AD_PORTV6` are registered with the ADC but not currently consumed by the beacon algorithm (`scales[2]` and `scales[3]` are both `0`).

---

## Tape Sensor Pins (`GYRO_TapeService.c` / `GYRO_TapeService.h`)

8 reflectance sensors read as a bitmask from PORT X. Positions are named relative to the robot's facing direction.

| Sensor Index | Enum (`TapeSensor_t`) | Pin Define (`TapeSensorPin_t`) | Port   | Pin | Description                        |
|--------------|-----------------------|-------------------------------|--------|-----|------------------------------------|
| 0            | `TAPE_BL`             | `TAPE_BL_PIN`                 | PORT X | 03  | Tape sensor — Back-Left            |
| 1            | `TAPE_B`              | `TAPE_B_PIN`                  | PORT X | 04  | Tape sensor — Back (center)        |
| 2            | `TAPE_BR`             | `TAPE_BR_PIN`                 | PORT X | 05  | Tape sensor — Back-Right           |
| 3            | `TAPE_R`              | `TAPE_R_PIN`                  | PORT X | 06  | Tape sensor — Right (center)       |
| 4            | `TAPE_FR`             | `TAPE_FR_PIN`                 | PORT X | 08  | Tape sensor — Front-Right          |
| 5            | `TAPE_F`              | `TAPE_F_PIN`                  | PORT X | 10  | Tape sensor — Front (center)       |
| 6            | `TAPE_FL`             | `TAPE_FL_PIN`                 | PORT X | 11  | Tape sensor — Front-Left           |
| 7            | `TAPE_L`              | `TAPE_L_PIN`                  | PORT X | 12  | Tape sensor — Left (center)        |

---

## Bump Sensor Pins (`GYRO_TapeService.c` / `GYRO_TapeService.h`)

4 bump sensors with 5-sample debounce. Read as a bitmask from PORT W. Positions match the robot's corner layout.

| Sensor Index | Enum (`BumpSensor_t`) | Pin Define (`BumpSensorPin_t`) | Port   | Pin | Description                        |
|--------------|-----------------------|-------------------------------|--------|-----|------------------------------------|
| 0            | `BUMP_BL`             | `BUMP_BL_PIN`                 | PORT W | 05  | Bump sensor — Back-Left corner     |
| 1            | `BUMP_BR`             | `BUMP_BR_PIN`                 | PORT W | 06  | Bump sensor — Back-Right corner    |
| 2            | `BUMP_FR`             | `BUMP_FR_PIN`                 | PORT W | 07  | Bump sensor — Front-Right corner   |
| 3            | `BUMP_FL`             | `BUMP_FL_PIN`                 | PORT W | 08  | Bump sensor — Front-Left corner    |

---

## Full Pin Summary

| Define / Symbol  | Port   | Pin | Direction   | Functionality                                               |
|------------------|--------|-----|-------------|-------------------------------------------------------------|
| `PWM_FL`         | PORT Y | 12  | Output      | Front-Left motor PWM                                        |
| `PWM_FR`         | PORT Y | 04  | Output      | Front-Right motor PWM                                       |
| `PWM_BL`         | PORT Z | 06  | Output      | Back-Left motor PWM                                         |
| `PWM_BR`         | PORT Y | 10  | Output      | Back-Right motor PWM                                        |
| `PWM_LOADER`     | PORT X | 11  | Output      | Loader mechanism PWM ⚠️ shares pin with `TAPE_FL_PIN`      |
| `FL_IN1`         | PORT Z | 04  | Output      | Front-Left motor direction IN1                              |
| `FL_IN2`         | PORT Z | 03  | Output      | Front-Left motor direction IN2                              |
| `FR_IN1`         | PORT Y | 06  | Output      | Front-Right motor direction IN1                             |
| `FR_IN2`         | PORT Y | 05  | Output      | Front-Right motor direction IN2                             |
| `BL_IN1`         | PORT Z | 08  | Output      | Back-Left motor direction IN1                               |
| `BL_IN2`         | PORT Z | 07  | Output      | Back-Left motor direction IN2                               |
| `BR_IN1`         | PORT Y | 08  | Output      | Back-Right motor direction IN1                              |
| `BR_IN2`         | PORT Y | 07  | Output      | Back-Right motor direction IN2                              |
| `AD_PORTV3`      | PORT V | 03  | Input (ADC) | IR beacon receiver — Right side                             |
| `AD_PORTV4`      | PORT V | 04  | Input (ADC) | IR beacon receiver — Left side                              |
| `AD_PORTV5`      | PORT V | 05  | Input (ADC) | IR channel 3 (reserved)                                     |
| `AD_PORTV6`      | PORT V | 06  | Input (ADC) | IR channel 4 (reserved)                                     |
| `TAPE_BL_PIN`    | PORT X | 03  | Input       | Tape sensor — Back-Left                                     |
| `TAPE_B_PIN`     | PORT X | 04  | Input       | Tape sensor — Back (center)                                 |
| `TAPE_BR_PIN`    | PORT X | 05  | Input       | Tape sensor — Back-Right                                    |
| `TAPE_R_PIN`     | PORT X | 06  | Input       | Tape sensor — Right (center)                                |
| `TAPE_FR_PIN`    | PORT X | 08  | Input       | Tape sensor — Front-Right                                   |
| `TAPE_F_PIN`     | PORT X | 10  | Input       | Tape sensor — Front (center)                                |
| `TAPE_FL_PIN`    | PORT X | 11  | Input       | Tape sensor — Front-Left ⚠️ shares pin with `PWM_LOADER`   |
| `TAPE_L_PIN`     | PORT X | 12  | Input       | Tape sensor — Left (center)                                 |
| `BUMP_BL_PIN`    | PORT W | 05  | Input       | Bump sensor — Back-Left corner                              |
| `BUMP_BR_PIN`    | PORT W | 06  | Input       | Bump sensor — Back-Right corner                             |
| `BUMP_FR_PIN`    | PORT W | 07  | Input       | Bump sensor — Front-Right corner                            |
| `BUMP_FL_PIN`    | PORT W | 08  | Input       | Bump sensor — Front-Left corner                             |