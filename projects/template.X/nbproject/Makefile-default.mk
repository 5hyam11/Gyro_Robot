#
# Generated Makefile - do not edit!
#
# Edit the Makefile in the project folder instead (../Makefile). Each target
# has a -pre and a -post target defined where you can add customized code.
#
# This makefile implements configuration specific macros and targets.


# Include project Makefile
ifeq "${IGNORE_LOCAL}" "TRUE"
# do not include local makefile. User is passing all local related variables already
else
include Makefile
# Include makefile containing local settings
ifeq "$(wildcard nbproject/Makefile-local-default.mk)" "nbproject/Makefile-local-default.mk"
include nbproject/Makefile-local-default.mk
endif
endif

# Environment
MKDIR=mkdir -p
RM=rm -f 
MV=mv 
CP=cp 

# Macros
CND_CONF=default
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
IMAGE_TYPE=debug
OUTPUT_SUFFIX=elf
DEBUGGABLE_SUFFIX=elf
FINAL_IMAGE=${DISTDIR}/template.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}
else
IMAGE_TYPE=production
OUTPUT_SUFFIX=hex
DEBUGGABLE_SUFFIX=elf
FINAL_IMAGE=${DISTDIR}/template.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}
endif

ifeq ($(COMPARE_BUILD), true)
COMPARISON_BUILD=-mafrlcsj
else
COMPARISON_BUILD=
endif

# Object Directory
OBJECTDIR=build/${CND_CONF}/${IMAGE_TYPE}

# Distribution Directory
DISTDIR=dist/${CND_CONF}/${IMAGE_TYPE}

# Source Files Quoted if spaced
<<<<<<< HEAD
SOURCEFILES_QUOTED_IF_SPACED=../../src/GYRO_HSM.c ../../src/GYRO_HSM_LocateBeacon.c ../../src/GYRO_HSM_FollowFrontWall.c ../../src/GYRO_HSM_AlignFrontWall.c ../../ece118-library/src/AD.c ../../ece118-library/src/BOARD.c ../../ece118-library/src/ES_CheckEvents.c ../../ece118-library/src/ES_Framework.c ../../ece118-library/src/ES_KeyboardInput.c ../../ece118-library/src/ES_PostList.c ../../ece118-library/src/ES_Queue.c ../../ece118-library/src/ES_TattleTale.c ../../ece118-library/src/ES_Timers.c ../../ece118-library/src/IO_Ports.c ../../ece118-library/src/LED.c ../../ece118-library/src/pwm.c ../../ece118-library/src/RC_Servo.c ../../ece118-library/src/serial.c ../../ece118-library/src/timers.c ../../src/GYRO_Drive.c ../../src/GYRO_TapeService.c ../../src/GYRO_EventChecker.c ../../src/GYRO.c ../../src/GYRO_SHSM_FollowTopWall.c

# Object Files Quoted if spaced
OBJECTFILES_QUOTED_IF_SPACED=${OBJECTDIR}/_ext/1445274692/GYRO_HSM.o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_LocateBeacon.o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowFrontWall.o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_AlignFrontWall.o ${OBJECTDIR}/_ext/2091811436/AD.o ${OBJECTDIR}/_ext/2091811436/BOARD.o ${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o ${OBJECTDIR}/_ext/2091811436/ES_Framework.o ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o ${OBJECTDIR}/_ext/2091811436/ES_PostList.o ${OBJECTDIR}/_ext/2091811436/ES_Queue.o ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o ${OBJECTDIR}/_ext/2091811436/ES_Timers.o ${OBJECTDIR}/_ext/2091811436/IO_Ports.o ${OBJECTDIR}/_ext/2091811436/LED.o ${OBJECTDIR}/_ext/2091811436/pwm.o ${OBJECTDIR}/_ext/2091811436/RC_Servo.o ${OBJECTDIR}/_ext/2091811436/serial.o ${OBJECTDIR}/_ext/2091811436/timers.o ${OBJECTDIR}/_ext/1445274692/GYRO_Drive.o ${OBJECTDIR}/_ext/1445274692/GYRO_TapeService.o ${OBJECTDIR}/_ext/1445274692/GYRO_EventChecker.o ${OBJECTDIR}/_ext/1445274692/GYRO.o ${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_FollowTopWall.o
POSSIBLE_DEPFILES=${OBJECTDIR}/_ext/1445274692/GYRO_HSM.o.d ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_LocateBeacon.o.d ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowFrontWall.o.d ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_AlignFrontWall.o.d ${OBJECTDIR}/_ext/2091811436/AD.o.d ${OBJECTDIR}/_ext/2091811436/BOARD.o.d ${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o.d ${OBJECTDIR}/_ext/2091811436/ES_Framework.o.d ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o.d ${OBJECTDIR}/_ext/2091811436/ES_PostList.o.d ${OBJECTDIR}/_ext/2091811436/ES_Queue.o.d ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o.d ${OBJECTDIR}/_ext/2091811436/ES_Timers.o.d ${OBJECTDIR}/_ext/2091811436/IO_Ports.o.d ${OBJECTDIR}/_ext/2091811436/LED.o.d ${OBJECTDIR}/_ext/2091811436/pwm.o.d ${OBJECTDIR}/_ext/2091811436/RC_Servo.o.d ${OBJECTDIR}/_ext/2091811436/serial.o.d ${OBJECTDIR}/_ext/2091811436/timers.o.d ${OBJECTDIR}/_ext/1445274692/GYRO_Drive.o.d ${OBJECTDIR}/_ext/1445274692/GYRO_TapeService.o.d ${OBJECTDIR}/_ext/1445274692/GYRO_EventChecker.o.d ${OBJECTDIR}/_ext/1445274692/GYRO.o.d ${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_FollowTopWall.o.d

# Object Files
OBJECTFILES=${OBJECTDIR}/_ext/1445274692/GYRO_HSM.o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_LocateBeacon.o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowFrontWall.o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_AlignFrontWall.o ${OBJECTDIR}/_ext/2091811436/AD.o ${OBJECTDIR}/_ext/2091811436/BOARD.o ${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o ${OBJECTDIR}/_ext/2091811436/ES_Framework.o ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o ${OBJECTDIR}/_ext/2091811436/ES_PostList.o ${OBJECTDIR}/_ext/2091811436/ES_Queue.o ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o ${OBJECTDIR}/_ext/2091811436/ES_Timers.o ${OBJECTDIR}/_ext/2091811436/IO_Ports.o ${OBJECTDIR}/_ext/2091811436/LED.o ${OBJECTDIR}/_ext/2091811436/pwm.o ${OBJECTDIR}/_ext/2091811436/RC_Servo.o ${OBJECTDIR}/_ext/2091811436/serial.o ${OBJECTDIR}/_ext/2091811436/timers.o ${OBJECTDIR}/_ext/1445274692/GYRO_Drive.o ${OBJECTDIR}/_ext/1445274692/GYRO_TapeService.o ${OBJECTDIR}/_ext/1445274692/GYRO_EventChecker.o ${OBJECTDIR}/_ext/1445274692/GYRO.o ${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_FollowTopWall.o

# Source Files
SOURCEFILES=../../src/GYRO_HSM.c ../../src/GYRO_HSM_LocateBeacon.c ../../src/GYRO_HSM_FollowFrontWall.c ../../src/GYRO_HSM_AlignFrontWall.c ../../ece118-library/src/AD.c ../../ece118-library/src/BOARD.c ../../ece118-library/src/ES_CheckEvents.c ../../ece118-library/src/ES_Framework.c ../../ece118-library/src/ES_KeyboardInput.c ../../ece118-library/src/ES_PostList.c ../../ece118-library/src/ES_Queue.c ../../ece118-library/src/ES_TattleTale.c ../../ece118-library/src/ES_Timers.c ../../ece118-library/src/IO_Ports.c ../../ece118-library/src/LED.c ../../ece118-library/src/pwm.c ../../ece118-library/src/RC_Servo.c ../../ece118-library/src/serial.c ../../ece118-library/src/timers.c ../../src/GYRO_Drive.c ../../src/GYRO_TapeService.c ../../src/GYRO_EventChecker.c ../../src/GYRO.c ../../src/GYRO_SHSM_FollowTopWall.c
=======
SOURCEFILES_QUOTED_IF_SPACED=../../src/GYRO_HSM.c ../../src/GYRO_HSM_LocateBeacon.c ../../src/GYRO_HSM_FollowTopWall.c ../../src/GYRO_HSM_FollowFrontWall.c ../../src/GYRO_HSM_AlignFrontWall.c ../../src/GYRO_Drive.c ../../src/GYRO_TapeService.c ../../src/GYRO_EventChecker.c ../../src/GYRO.c ../../../ECE118/src/AD.c ../../../ECE118/src/BOARD.c ../../../ECE118/src/ES_CheckEvents.c ../../../ECE118/src/ES_Framework.c ../../../ECE118/src/ES_KeyboardInput.c ../../../ECE118/src/ES_PostList.c ../../../ECE118/src/ES_Queue.c ../../../ECE118/src/ES_TattleTale.c ../../../ECE118/src/ES_Timers.c ../../../ECE118/src/IO_Ports.c ../../../ECE118/src/LED.c ../../../ECE118/src/pwm.c ../../../ECE118/src/RC_Servo.c ../../../ECE118/src/roach.c ../../../ECE118/src/serial.c ../../../ECE118/src/timers.c

# Object Files Quoted if spaced
OBJECTFILES_QUOTED_IF_SPACED=${OBJECTDIR}/_ext/1445274692/GYRO_HSM.o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_LocateBeacon.o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowTopWall.o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowFrontWall.o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_AlignFrontWall.o ${OBJECTDIR}/_ext/1445274692/GYRO_Drive.o ${OBJECTDIR}/_ext/1445274692/GYRO_TapeService.o ${OBJECTDIR}/_ext/1445274692/GYRO_EventChecker.o ${OBJECTDIR}/_ext/1445274692/GYRO.o ${OBJECTDIR}/_ext/351055307/AD.o ${OBJECTDIR}/_ext/351055307/BOARD.o ${OBJECTDIR}/_ext/351055307/ES_CheckEvents.o ${OBJECTDIR}/_ext/351055307/ES_Framework.o ${OBJECTDIR}/_ext/351055307/ES_KeyboardInput.o ${OBJECTDIR}/_ext/351055307/ES_PostList.o ${OBJECTDIR}/_ext/351055307/ES_Queue.o ${OBJECTDIR}/_ext/351055307/ES_TattleTale.o ${OBJECTDIR}/_ext/351055307/ES_Timers.o ${OBJECTDIR}/_ext/351055307/IO_Ports.o ${OBJECTDIR}/_ext/351055307/LED.o ${OBJECTDIR}/_ext/351055307/pwm.o ${OBJECTDIR}/_ext/351055307/RC_Servo.o ${OBJECTDIR}/_ext/351055307/roach.o ${OBJECTDIR}/_ext/351055307/serial.o ${OBJECTDIR}/_ext/351055307/timers.o
POSSIBLE_DEPFILES=${OBJECTDIR}/_ext/1445274692/GYRO_HSM.o.d ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_LocateBeacon.o.d ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowTopWall.o.d ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowFrontWall.o.d ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_AlignFrontWall.o.d ${OBJECTDIR}/_ext/1445274692/GYRO_Drive.o.d ${OBJECTDIR}/_ext/1445274692/GYRO_TapeService.o.d ${OBJECTDIR}/_ext/1445274692/GYRO_EventChecker.o.d ${OBJECTDIR}/_ext/1445274692/GYRO.o.d ${OBJECTDIR}/_ext/351055307/AD.o.d ${OBJECTDIR}/_ext/351055307/BOARD.o.d ${OBJECTDIR}/_ext/351055307/ES_CheckEvents.o.d ${OBJECTDIR}/_ext/351055307/ES_Framework.o.d ${OBJECTDIR}/_ext/351055307/ES_KeyboardInput.o.d ${OBJECTDIR}/_ext/351055307/ES_PostList.o.d ${OBJECTDIR}/_ext/351055307/ES_Queue.o.d ${OBJECTDIR}/_ext/351055307/ES_TattleTale.o.d ${OBJECTDIR}/_ext/351055307/ES_Timers.o.d ${OBJECTDIR}/_ext/351055307/IO_Ports.o.d ${OBJECTDIR}/_ext/351055307/LED.o.d ${OBJECTDIR}/_ext/351055307/pwm.o.d ${OBJECTDIR}/_ext/351055307/RC_Servo.o.d ${OBJECTDIR}/_ext/351055307/roach.o.d ${OBJECTDIR}/_ext/351055307/serial.o.d ${OBJECTDIR}/_ext/351055307/timers.o.d

# Object Files
OBJECTFILES=${OBJECTDIR}/_ext/1445274692/GYRO_HSM.o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_LocateBeacon.o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowTopWall.o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowFrontWall.o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_AlignFrontWall.o ${OBJECTDIR}/_ext/1445274692/GYRO_Drive.o ${OBJECTDIR}/_ext/1445274692/GYRO_TapeService.o ${OBJECTDIR}/_ext/1445274692/GYRO_EventChecker.o ${OBJECTDIR}/_ext/1445274692/GYRO.o ${OBJECTDIR}/_ext/351055307/AD.o ${OBJECTDIR}/_ext/351055307/BOARD.o ${OBJECTDIR}/_ext/351055307/ES_CheckEvents.o ${OBJECTDIR}/_ext/351055307/ES_Framework.o ${OBJECTDIR}/_ext/351055307/ES_KeyboardInput.o ${OBJECTDIR}/_ext/351055307/ES_PostList.o ${OBJECTDIR}/_ext/351055307/ES_Queue.o ${OBJECTDIR}/_ext/351055307/ES_TattleTale.o ${OBJECTDIR}/_ext/351055307/ES_Timers.o ${OBJECTDIR}/_ext/351055307/IO_Ports.o ${OBJECTDIR}/_ext/351055307/LED.o ${OBJECTDIR}/_ext/351055307/pwm.o ${OBJECTDIR}/_ext/351055307/RC_Servo.o ${OBJECTDIR}/_ext/351055307/roach.o ${OBJECTDIR}/_ext/351055307/serial.o ${OBJECTDIR}/_ext/351055307/timers.o

# Source Files
SOURCEFILES=../../src/GYRO_HSM.c ../../src/GYRO_HSM_LocateBeacon.c ../../src/GYRO_HSM_FollowTopWall.c ../../src/GYRO_HSM_FollowFrontWall.c ../../src/GYRO_HSM_AlignFrontWall.c ../../src/GYRO_Drive.c ../../src/GYRO_TapeService.c ../../src/GYRO_EventChecker.c ../../src/GYRO.c ../../../ECE118/src/AD.c ../../../ECE118/src/BOARD.c ../../../ECE118/src/ES_CheckEvents.c ../../../ECE118/src/ES_Framework.c ../../../ECE118/src/ES_KeyboardInput.c ../../../ECE118/src/ES_PostList.c ../../../ECE118/src/ES_Queue.c ../../../ECE118/src/ES_TattleTale.c ../../../ECE118/src/ES_Timers.c ../../../ECE118/src/IO_Ports.c ../../../ECE118/src/LED.c ../../../ECE118/src/pwm.c ../../../ECE118/src/RC_Servo.c ../../../ECE118/src/roach.c ../../../ECE118/src/serial.c ../../../ECE118/src/timers.c
>>>>>>> c771913 (tape_digital)



CFLAGS=
ASFLAGS=
LDLIBSOPTIONS=

############# Tool locations ##########################################
# If you copy a project from one host to another, the path where the  #
# compiler is installed may be different.                             #
# If you open this project with MPLAB X in the new host, this         #
# makefile will be regenerated and the paths will be corrected.       #
#######################################################################
# fixDeps replaces a bunch of sed/cat/printf statements that slow down the build
FIXDEPS=fixDeps

.build-conf:  ${BUILD_SUBPROJECTS}
ifneq ($(INFORMATION_MESSAGE), )
	@echo $(INFORMATION_MESSAGE)
endif
	${MAKE}  -f nbproject/Makefile-default.mk ${DISTDIR}/template.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}

MP_PROCESSOR_OPTION=32MX320F128H
MP_LINKER_FILE_OPTION=,--script="../../../ECE118/bootloader320.ld"
# ------------------------------------------------------------------------------------
# Rules for buildStep: assemble
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
else
endif

# ------------------------------------------------------------------------------------
# Rules for buildStep: assembleWithPreprocess
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
else
endif

# ------------------------------------------------------------------------------------
# Rules for buildStep: compile
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
${OBJECTDIR}/_ext/1445274692/GYRO_HSM.o: ../../src/GYRO_HSM.c  .generated_files/flags/default/b53854589109b20b994893abaeb6550f3375d333 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_HSM.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM.o ../../src/GYRO_HSM.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_HSM_LocateBeacon.o: ../../src/GYRO_HSM_LocateBeacon.c  .generated_files/flags/default/a322e0da0fb144144c7f3a018572bb3506c2aaeb .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_LocateBeacon.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_LocateBeacon.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_HSM_LocateBeacon.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_LocateBeacon.o ../../src/GYRO_HSM_LocateBeacon.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
<<<<<<< HEAD
${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowFrontWall.o: ../../src/GYRO_HSM_FollowFrontWall.c  .generated_files/flags/default/2829f5d653d2d1409e8badc950c40efbc6ba8621 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
=======
${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowTopWall.o: ../../src/GYRO_HSM_FollowTopWall.c  .generated_files/flags/default/f4df21f82c4348283acf29ea59226248ae95fa73 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowTopWall.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowTopWall.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowTopWall.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowTopWall.o ../../src/GYRO_HSM_FollowTopWall.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowFrontWall.o: ../../src/GYRO_HSM_FollowFrontWall.c  .generated_files/flags/default/3e0551a0fda1882bd5c20d239b8bd2e4a79b2d36 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
>>>>>>> c771913 (tape_digital)
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowFrontWall.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowFrontWall.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowFrontWall.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowFrontWall.o ../../src/GYRO_HSM_FollowFrontWall.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_HSM_AlignFrontWall.o: ../../src/GYRO_HSM_AlignFrontWall.c  .generated_files/flags/default/16735d0c88179a6c9bc1c13b80c697b6dcad349b .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_AlignFrontWall.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_AlignFrontWall.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_HSM_AlignFrontWall.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_AlignFrontWall.o ../../src/GYRO_HSM_AlignFrontWall.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_Drive.o: ../../src/GYRO_Drive.c  .generated_files/flags/default/aabc253606e6d34ec099003bcffb8dc1173f1d19 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_Drive.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_Drive.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_Drive.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_Drive.o ../../src/GYRO_Drive.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_TapeService.o: ../../src/GYRO_TapeService.c  .generated_files/flags/default/fb6c30e215c5005f56dc2c5c3a1bcf0b0188f2fe .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_TapeService.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_TapeService.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_TapeService.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_TapeService.o ../../src/GYRO_TapeService.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_EventChecker.o: ../../src/GYRO_EventChecker.c  .generated_files/flags/default/28400fd82731294646be8439aae43cc092e5f40f .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_EventChecker.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_EventChecker.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_EventChecker.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_EventChecker.o ../../src/GYRO_EventChecker.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO.o: ../../src/GYRO.c  .generated_files/flags/default/56c664f0418dc92e07bf6c04fb7f9bfaaf37cdb .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO.o ../../src/GYRO.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/351055307/AD.o: ../../../ECE118/src/AD.c  .generated_files/flags/default/d20c3ccb83890d72be64196106e376c7ce04d2e0 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/351055307" 
	@${RM} ${OBJECTDIR}/_ext/351055307/AD.o.d 
	@${RM} ${OBJECTDIR}/_ext/351055307/AD.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/351055307/AD.o.d" -o ${OBJECTDIR}/_ext/351055307/AD.o ../../../ECE118/src/AD.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/351055307/BOARD.o: ../../../ECE118/src/BOARD.c  .generated_files/flags/default/3c15a079c4d7cf12330dbaaa9d0cddc84dd3fcc6 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/351055307" 
	@${RM} ${OBJECTDIR}/_ext/351055307/BOARD.o.d 
	@${RM} ${OBJECTDIR}/_ext/351055307/BOARD.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/351055307/BOARD.o.d" -o ${OBJECTDIR}/_ext/351055307/BOARD.o ../../../ECE118/src/BOARD.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/351055307/ES_CheckEvents.o: ../../../ECE118/src/ES_CheckEvents.c  .generated_files/flags/default/1a3184f38c5ac451a4ec74233ce5a4214a46cdbc .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/351055307" 
	@${RM} ${OBJECTDIR}/_ext/351055307/ES_CheckEvents.o.d 
	@${RM} ${OBJECTDIR}/_ext/351055307/ES_CheckEvents.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/351055307/ES_CheckEvents.o.d" -o ${OBJECTDIR}/_ext/351055307/ES_CheckEvents.o ../../../ECE118/src/ES_CheckEvents.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/351055307/ES_Framework.o: ../../../ECE118/src/ES_Framework.c  .generated_files/flags/default/a5ae3a196fc6a000c9333cfd2b42404e95d4666b .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/351055307" 
	@${RM} ${OBJECTDIR}/_ext/351055307/ES_Framework.o.d 
	@${RM} ${OBJECTDIR}/_ext/351055307/ES_Framework.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/351055307/ES_Framework.o.d" -o ${OBJECTDIR}/_ext/351055307/ES_Framework.o ../../../ECE118/src/ES_Framework.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/351055307/ES_KeyboardInput.o: ../../../ECE118/src/ES_KeyboardInput.c  .generated_files/flags/default/af1e4f5d9f52fce16641c0f265a99b1c225323c0 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/351055307" 
	@${RM} ${OBJECTDIR}/_ext/351055307/ES_KeyboardInput.o.d 
	@${RM} ${OBJECTDIR}/_ext/351055307/ES_KeyboardInput.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/351055307/ES_KeyboardInput.o.d" -o ${OBJECTDIR}/_ext/351055307/ES_KeyboardInput.o ../../../ECE118/src/ES_KeyboardInput.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/351055307/ES_PostList.o: ../../../ECE118/src/ES_PostList.c  .generated_files/flags/default/677d0eb7821b88fa93e921922923ccb633fc4ce6 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/351055307" 
	@${RM} ${OBJECTDIR}/_ext/351055307/ES_PostList.o.d 
	@${RM} ${OBJECTDIR}/_ext/351055307/ES_PostList.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/351055307/ES_PostList.o.d" -o ${OBJECTDIR}/_ext/351055307/ES_PostList.o ../../../ECE118/src/ES_PostList.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/351055307/ES_Queue.o: ../../../ECE118/src/ES_Queue.c  .generated_files/flags/default/26aca1f1114433143b53bf523ea116f267aa4ef8 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/351055307" 
	@${RM} ${OBJECTDIR}/_ext/351055307/ES_Queue.o.d 
	@${RM} ${OBJECTDIR}/_ext/351055307/ES_Queue.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/351055307/ES_Queue.o.d" -o ${OBJECTDIR}/_ext/351055307/ES_Queue.o ../../../ECE118/src/ES_Queue.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/351055307/ES_TattleTale.o: ../../../ECE118/src/ES_TattleTale.c  .generated_files/flags/default/c4ba95a1959420caffdb48997e66a571a6f06c73 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/351055307" 
	@${RM} ${OBJECTDIR}/_ext/351055307/ES_TattleTale.o.d 
	@${RM} ${OBJECTDIR}/_ext/351055307/ES_TattleTale.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/351055307/ES_TattleTale.o.d" -o ${OBJECTDIR}/_ext/351055307/ES_TattleTale.o ../../../ECE118/src/ES_TattleTale.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/351055307/ES_Timers.o: ../../../ECE118/src/ES_Timers.c  .generated_files/flags/default/520244287d946895a426cb2de5faeb1974c749a3 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/351055307" 
	@${RM} ${OBJECTDIR}/_ext/351055307/ES_Timers.o.d 
	@${RM} ${OBJECTDIR}/_ext/351055307/ES_Timers.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/351055307/ES_Timers.o.d" -o ${OBJECTDIR}/_ext/351055307/ES_Timers.o ../../../ECE118/src/ES_Timers.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/351055307/IO_Ports.o: ../../../ECE118/src/IO_Ports.c  .generated_files/flags/default/c70797f39d9bb4b580d4dd73862eabed69ccc1b1 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/351055307" 
	@${RM} ${OBJECTDIR}/_ext/351055307/IO_Ports.o.d 
	@${RM} ${OBJECTDIR}/_ext/351055307/IO_Ports.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/351055307/IO_Ports.o.d" -o ${OBJECTDIR}/_ext/351055307/IO_Ports.o ../../../ECE118/src/IO_Ports.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/351055307/LED.o: ../../../ECE118/src/LED.c  .generated_files/flags/default/cd55c628d2e1dbfe27a75496e79e414ddafdf3e .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/351055307" 
	@${RM} ${OBJECTDIR}/_ext/351055307/LED.o.d 
	@${RM} ${OBJECTDIR}/_ext/351055307/LED.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/351055307/LED.o.d" -o ${OBJECTDIR}/_ext/351055307/LED.o ../../../ECE118/src/LED.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/351055307/pwm.o: ../../../ECE118/src/pwm.c  .generated_files/flags/default/9dfe36a84a3fb98c755933e5276dc7441f6109c8 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/351055307" 
	@${RM} ${OBJECTDIR}/_ext/351055307/pwm.o.d 
	@${RM} ${OBJECTDIR}/_ext/351055307/pwm.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/351055307/pwm.o.d" -o ${OBJECTDIR}/_ext/351055307/pwm.o ../../../ECE118/src/pwm.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/351055307/RC_Servo.o: ../../../ECE118/src/RC_Servo.c  .generated_files/flags/default/76fc1a6ffd5e8c5c3f713d3a0d1375d8a265e042 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/351055307" 
	@${RM} ${OBJECTDIR}/_ext/351055307/RC_Servo.o.d 
	@${RM} ${OBJECTDIR}/_ext/351055307/RC_Servo.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/351055307/RC_Servo.o.d" -o ${OBJECTDIR}/_ext/351055307/RC_Servo.o ../../../ECE118/src/RC_Servo.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/351055307/roach.o: ../../../ECE118/src/roach.c  .generated_files/flags/default/30be618d246bf82995596b7789b282aa1ebfe889 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/351055307" 
	@${RM} ${OBJECTDIR}/_ext/351055307/roach.o.d 
	@${RM} ${OBJECTDIR}/_ext/351055307/roach.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/351055307/roach.o.d" -o ${OBJECTDIR}/_ext/351055307/roach.o ../../../ECE118/src/roach.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/351055307/serial.o: ../../../ECE118/src/serial.c  .generated_files/flags/default/8c4141c36339fa927bfc9e9ed2477c10c7cd9493 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/351055307" 
	@${RM} ${OBJECTDIR}/_ext/351055307/serial.o.d 
	@${RM} ${OBJECTDIR}/_ext/351055307/serial.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/351055307/serial.o.d" -o ${OBJECTDIR}/_ext/351055307/serial.o ../../../ECE118/src/serial.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/351055307/timers.o: ../../../ECE118/src/timers.c  .generated_files/flags/default/d0d325d80c413a13ed2849df0e1bc2e999893e77 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/351055307" 
	@${RM} ${OBJECTDIR}/_ext/351055307/timers.o.d 
	@${RM} ${OBJECTDIR}/_ext/351055307/timers.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/351055307/timers.o.d" -o ${OBJECTDIR}/_ext/351055307/timers.o ../../../ECE118/src/timers.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_FollowTopWall.o: ../../src/GYRO_SHSM_FollowTopWall.c  .generated_files/flags/default/608ff2eb7482cac2d7c06729e79c9102171df308 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_FollowTopWall.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_FollowTopWall.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_FollowTopWall.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_FollowTopWall.o ../../src/GYRO_SHSM_FollowTopWall.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
else
${OBJECTDIR}/_ext/1445274692/GYRO_HSM.o: ../../src/GYRO_HSM.c  .generated_files/flags/default/783e20914526fd8204ff8089ea984f2a3e0964a8 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_HSM.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM.o ../../src/GYRO_HSM.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_HSM_LocateBeacon.o: ../../src/GYRO_HSM_LocateBeacon.c  .generated_files/flags/default/c391903ef6a9a300ba30c1306efbe7ee22a8c6d2 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_LocateBeacon.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_LocateBeacon.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_HSM_LocateBeacon.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_LocateBeacon.o ../../src/GYRO_HSM_LocateBeacon.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
<<<<<<< HEAD
${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowFrontWall.o: ../../src/GYRO_HSM_FollowFrontWall.c  .generated_files/flags/default/adc0632447b89c883d6252a26b49c1c791a86fba .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
=======
${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowTopWall.o: ../../src/GYRO_HSM_FollowTopWall.c  .generated_files/flags/default/e76313c92e487bac8463dd2c4eb889d13dc86108 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowTopWall.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowTopWall.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowTopWall.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowTopWall.o ../../src/GYRO_HSM_FollowTopWall.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowFrontWall.o: ../../src/GYRO_HSM_FollowFrontWall.c  .generated_files/flags/default/29cdb17f3368305b563b5208bc16108ef2b42021 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
>>>>>>> c771913 (tape_digital)
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowFrontWall.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowFrontWall.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowFrontWall.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_FollowFrontWall.o ../../src/GYRO_HSM_FollowFrontWall.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_HSM_AlignFrontWall.o: ../../src/GYRO_HSM_AlignFrontWall.c  .generated_files/flags/default/4d0e491eddfe8a15cb198d66e0d4d6f84aa1f1f .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_AlignFrontWall.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_AlignFrontWall.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_HSM_AlignFrontWall.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_HSM_AlignFrontWall.o ../../src/GYRO_HSM_AlignFrontWall.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_Drive.o: ../../src/GYRO_Drive.c  .generated_files/flags/default/ace8e5bcde943e54c2d2813f656d76c708b2d394 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_Drive.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_Drive.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_Drive.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_Drive.o ../../src/GYRO_Drive.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_TapeService.o: ../../src/GYRO_TapeService.c  .generated_files/flags/default/6db150315a68555f45126e6f5031dd499120fc9 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_TapeService.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_TapeService.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_TapeService.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_TapeService.o ../../src/GYRO_TapeService.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_EventChecker.o: ../../src/GYRO_EventChecker.c  .generated_files/flags/default/abcf8410ea46a29fe5616e468f6d5c27fe5e9e0b .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_EventChecker.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_EventChecker.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_EventChecker.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_EventChecker.o ../../src/GYRO_EventChecker.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO.o: ../../src/GYRO.c  .generated_files/flags/default/dcea5eed64665bc6aad7c106cfda15bd69d8ba5d .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO.o ../../src/GYRO.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/351055307/AD.o: ../../../ECE118/src/AD.c  .generated_files/flags/default/b9b366b1d01f420838c26a5229b2aee71ab6d6e5 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/351055307" 
	@${RM} ${OBJECTDIR}/_ext/351055307/AD.o.d 
	@${RM} ${OBJECTDIR}/_ext/351055307/AD.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/351055307/AD.o.d" -o ${OBJECTDIR}/_ext/351055307/AD.o ../../../ECE118/src/AD.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/351055307/BOARD.o: ../../../ECE118/src/BOARD.c  .generated_files/flags/default/66dc02d764b8282d2f6d515a5773e8dc2937d859 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/351055307" 
	@${RM} ${OBJECTDIR}/_ext/351055307/BOARD.o.d 
	@${RM} ${OBJECTDIR}/_ext/351055307/BOARD.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/351055307/BOARD.o.d" -o ${OBJECTDIR}/_ext/351055307/BOARD.o ../../../ECE118/src/BOARD.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/351055307/ES_CheckEvents.o: ../../../ECE118/src/ES_CheckEvents.c  .generated_files/flags/default/ee4c85d85c70cb16b41d312d90e999d7dde65753 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/351055307" 
	@${RM} ${OBJECTDIR}/_ext/351055307/ES_CheckEvents.o.d 
	@${RM} ${OBJECTDIR}/_ext/351055307/ES_CheckEvents.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/351055307/ES_CheckEvents.o.d" -o ${OBJECTDIR}/_ext/351055307/ES_CheckEvents.o ../../../ECE118/src/ES_CheckEvents.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/351055307/ES_Framework.o: ../../../ECE118/src/ES_Framework.c  .generated_files/flags/default/6b8b4eef682dfacf9eecbbd485bc2e140d9f40f .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/351055307" 
	@${RM} ${OBJECTDIR}/_ext/351055307/ES_Framework.o.d 
	@${RM} ${OBJECTDIR}/_ext/351055307/ES_Framework.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/351055307/ES_Framework.o.d" -o ${OBJECTDIR}/_ext/351055307/ES_Framework.o ../../../ECE118/src/ES_Framework.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/351055307/ES_KeyboardInput.o: ../../../ECE118/src/ES_KeyboardInput.c  .generated_files/flags/default/78bc8f79b0f055fe0756f7da8774be874187adef .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/351055307" 
	@${RM} ${OBJECTDIR}/_ext/351055307/ES_KeyboardInput.o.d 
	@${RM} ${OBJECTDIR}/_ext/351055307/ES_KeyboardInput.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/351055307/ES_KeyboardInput.o.d" -o ${OBJECTDIR}/_ext/351055307/ES_KeyboardInput.o ../../../ECE118/src/ES_KeyboardInput.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/351055307/ES_PostList.o: ../../../ECE118/src/ES_PostList.c  .generated_files/flags/default/26e3003f93bf72f0f9d125efdc051df49994b9da .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/351055307" 
	@${RM} ${OBJECTDIR}/_ext/351055307/ES_PostList.o.d 
	@${RM} ${OBJECTDIR}/_ext/351055307/ES_PostList.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/351055307/ES_PostList.o.d" -o ${OBJECTDIR}/_ext/351055307/ES_PostList.o ../../../ECE118/src/ES_PostList.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/351055307/ES_Queue.o: ../../../ECE118/src/ES_Queue.c  .generated_files/flags/default/c6583c85074a8fa17b9cd8e4a9a4b88453b0809e .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/351055307" 
	@${RM} ${OBJECTDIR}/_ext/351055307/ES_Queue.o.d 
	@${RM} ${OBJECTDIR}/_ext/351055307/ES_Queue.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/351055307/ES_Queue.o.d" -o ${OBJECTDIR}/_ext/351055307/ES_Queue.o ../../../ECE118/src/ES_Queue.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/351055307/ES_TattleTale.o: ../../../ECE118/src/ES_TattleTale.c  .generated_files/flags/default/248b5f01744e6f6db75263333621c812fc60daf5 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/351055307" 
	@${RM} ${OBJECTDIR}/_ext/351055307/ES_TattleTale.o.d 
	@${RM} ${OBJECTDIR}/_ext/351055307/ES_TattleTale.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/351055307/ES_TattleTale.o.d" -o ${OBJECTDIR}/_ext/351055307/ES_TattleTale.o ../../../ECE118/src/ES_TattleTale.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/351055307/ES_Timers.o: ../../../ECE118/src/ES_Timers.c  .generated_files/flags/default/6168ec59cd073871f20c52ba7d29e2f89c3c8439 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/351055307" 
	@${RM} ${OBJECTDIR}/_ext/351055307/ES_Timers.o.d 
	@${RM} ${OBJECTDIR}/_ext/351055307/ES_Timers.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/351055307/ES_Timers.o.d" -o ${OBJECTDIR}/_ext/351055307/ES_Timers.o ../../../ECE118/src/ES_Timers.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/351055307/IO_Ports.o: ../../../ECE118/src/IO_Ports.c  .generated_files/flags/default/858a5d6a9b3177627fda959bb1613c09ec2aae5 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/351055307" 
	@${RM} ${OBJECTDIR}/_ext/351055307/IO_Ports.o.d 
	@${RM} ${OBJECTDIR}/_ext/351055307/IO_Ports.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/351055307/IO_Ports.o.d" -o ${OBJECTDIR}/_ext/351055307/IO_Ports.o ../../../ECE118/src/IO_Ports.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/351055307/LED.o: ../../../ECE118/src/LED.c  .generated_files/flags/default/96ce96bf583553c1d460b15dec44dddc45777d4b .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/351055307" 
	@${RM} ${OBJECTDIR}/_ext/351055307/LED.o.d 
	@${RM} ${OBJECTDIR}/_ext/351055307/LED.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/351055307/LED.o.d" -o ${OBJECTDIR}/_ext/351055307/LED.o ../../../ECE118/src/LED.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/351055307/pwm.o: ../../../ECE118/src/pwm.c  .generated_files/flags/default/3472cf5c09837f34d7f099e91633098a9c09a630 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/351055307" 
	@${RM} ${OBJECTDIR}/_ext/351055307/pwm.o.d 
	@${RM} ${OBJECTDIR}/_ext/351055307/pwm.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/351055307/pwm.o.d" -o ${OBJECTDIR}/_ext/351055307/pwm.o ../../../ECE118/src/pwm.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/351055307/RC_Servo.o: ../../../ECE118/src/RC_Servo.c  .generated_files/flags/default/7d2b22d7a4bf50062cab52d4b2bf23dd40b2f633 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/351055307" 
	@${RM} ${OBJECTDIR}/_ext/351055307/RC_Servo.o.d 
	@${RM} ${OBJECTDIR}/_ext/351055307/RC_Servo.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/351055307/RC_Servo.o.d" -o ${OBJECTDIR}/_ext/351055307/RC_Servo.o ../../../ECE118/src/RC_Servo.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/351055307/roach.o: ../../../ECE118/src/roach.c  .generated_files/flags/default/f22b549bb726f52a7c2163ee6bb6269f8937ef8c .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/351055307" 
	@${RM} ${OBJECTDIR}/_ext/351055307/roach.o.d 
	@${RM} ${OBJECTDIR}/_ext/351055307/roach.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/351055307/roach.o.d" -o ${OBJECTDIR}/_ext/351055307/roach.o ../../../ECE118/src/roach.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/351055307/serial.o: ../../../ECE118/src/serial.c  .generated_files/flags/default/a4e98b5696dca2956e97a5bcfcdeaf2251e8dc6 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/351055307" 
	@${RM} ${OBJECTDIR}/_ext/351055307/serial.o.d 
	@${RM} ${OBJECTDIR}/_ext/351055307/serial.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/351055307/serial.o.d" -o ${OBJECTDIR}/_ext/351055307/serial.o ../../../ECE118/src/serial.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/351055307/timers.o: ../../../ECE118/src/timers.c  .generated_files/flags/default/30a79977466db014e8e5c136db076280ade9eefc .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/351055307" 
	@${RM} ${OBJECTDIR}/_ext/351055307/timers.o.d 
	@${RM} ${OBJECTDIR}/_ext/351055307/timers.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../src" -I"../../include" -I"../../ece118-library" -I"../../../ECE118/src" -I"../../../ECE118/include" -MP -MMD -MF "${OBJECTDIR}/_ext/351055307/timers.o.d" -o ${OBJECTDIR}/_ext/351055307/timers.o ../../../ECE118/src/timers.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_FollowTopWall.o: ../../src/GYRO_SHSM_FollowTopWall.c  .generated_files/flags/default/2506a237dbeeb11a6ae2971cdc9292866ea1fa82 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_FollowTopWall.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_FollowTopWall.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../src" -I"../../include" -I"../../ece118-library/src" -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_FollowTopWall.o.d" -o ${OBJECTDIR}/_ext/1445274692/GYRO_SHSM_FollowTopWall.o ../../src/GYRO_SHSM_FollowTopWall.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
endif

# ------------------------------------------------------------------------------------
# Rules for buildStep: compileCPP
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
else
endif

# ------------------------------------------------------------------------------------
# Rules for buildStep: link
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
${DISTDIR}/template.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}: ${OBJECTFILES}  nbproject/Makefile-${CND_CONF}.mk    ../../../ECE118/bootloader320.ld
	@${MKDIR} ${DISTDIR} 
	${MP_CC} $(MP_EXTRA_LD_PRE) -g -mdebugger -D__MPLAB_DEBUGGER_SIMULATOR=1 -mprocessor=$(MP_PROCESSOR_OPTION)  -o ${DISTDIR}/template.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX} ${OBJECTFILES_QUOTED_IF_SPACED}          -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)      -Wl,--defsym=__MPLAB_BUILD=1$(MP_EXTRA_LD_POST)$(MP_LINKER_FILE_OPTION),--defsym=__MPLAB_DEBUG=1,--defsym=__DEBUG=1,-D=__DEBUG_D,--defsym=__MPLAB_DEBUGGER_SIMULATOR=1,--defsym=_min_heap_size=0,--gc-sections,--no-code-in-dinit,--no-dinit-in-serial-mem,-Map="${DISTDIR}/${PROJECTNAME}.${IMAGE_TYPE}.map",--memorysummary,${DISTDIR}/memoryfile.xml -mdfp="${DFP_DIR}"
	
else
${DISTDIR}/template.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}: ${OBJECTFILES}  nbproject/Makefile-${CND_CONF}.mk   ../../../ECE118/bootloader320.ld
	@${MKDIR} ${DISTDIR} 
	${MP_CC} $(MP_EXTRA_LD_PRE)  -mprocessor=$(MP_PROCESSOR_OPTION)  -o ${DISTDIR}/template.X.${IMAGE_TYPE}.${DEBUGGABLE_SUFFIX} ${OBJECTFILES_QUOTED_IF_SPACED}          -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -Wl,--defsym=__MPLAB_BUILD=1$(MP_EXTRA_LD_POST)$(MP_LINKER_FILE_OPTION),--defsym=_min_heap_size=0,--gc-sections,--no-code-in-dinit,--no-dinit-in-serial-mem,-Map="${DISTDIR}/${PROJECTNAME}.${IMAGE_TYPE}.map",--memorysummary,${DISTDIR}/memoryfile.xml -mdfp="${DFP_DIR}"
	${MP_CC_DIR}/xc32-bin2hex ${DISTDIR}/template.X.${IMAGE_TYPE}.${DEBUGGABLE_SUFFIX} 
endif


# Subprojects
.build-subprojects:


# Subprojects
.clean-subprojects:

# Clean Targets
.clean-conf: ${CLEAN_SUBPROJECTS}
	${RM} -r ${OBJECTDIR}
	${RM} -r ${DISTDIR}

# Enable dependency checking
.dep.inc: .depcheck-impl

DEPFILES=$(wildcard ${POSSIBLE_DEPFILES})
ifneq (${DEPFILES},)
include ${DEPFILES}
endif
