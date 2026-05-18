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
SOURCEFILES_QUOTED_IF_SPACED=../../src/main.c ../../src/TapeService.c /Users/shyam/ece118-robot/src/Drive.c ../../ece118-library/src/AD.c ../../ece118-library/src/BOARD.c ../../ece118-library/src/ES_CheckEvents.c ../../ece118-library/src/ES_Framework.c ../../ece118-library/src/ES_KeyboardInput.c ../../ece118-library/src/ES_PostList.c ../../ece118-library/src/ES_Queue.c ../../ece118-library/src/ES_TattleTale.c ../../ece118-library/src/ES_Timers.c ../../ece118-library/src/IO_Ports.c ../../ece118-library/src/LED.c ../../ece118-library/src/pwm.c ../../ece118-library/src/RC_Servo.c ../../ece118-library/src/roach.c ../../ece118-library/src/serial.c ../../ece118-library/src/timers.c ../../src/TemplateEventChecker.c

# Object Files Quoted if spaced
OBJECTFILES_QUOTED_IF_SPACED=${OBJECTDIR}/_ext/1445274692/main.o ${OBJECTDIR}/_ext/1445274692/TapeService.o ${OBJECTDIR}/_ext/1070949608/Drive.o ${OBJECTDIR}/_ext/2091811436/AD.o ${OBJECTDIR}/_ext/2091811436/BOARD.o ${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o ${OBJECTDIR}/_ext/2091811436/ES_Framework.o ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o ${OBJECTDIR}/_ext/2091811436/ES_PostList.o ${OBJECTDIR}/_ext/2091811436/ES_Queue.o ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o ${OBJECTDIR}/_ext/2091811436/ES_Timers.o ${OBJECTDIR}/_ext/2091811436/IO_Ports.o ${OBJECTDIR}/_ext/2091811436/LED.o ${OBJECTDIR}/_ext/2091811436/pwm.o ${OBJECTDIR}/_ext/2091811436/RC_Servo.o ${OBJECTDIR}/_ext/2091811436/roach.o ${OBJECTDIR}/_ext/2091811436/serial.o ${OBJECTDIR}/_ext/2091811436/timers.o ${OBJECTDIR}/_ext/1445274692/TemplateEventChecker.o
POSSIBLE_DEPFILES=${OBJECTDIR}/_ext/1445274692/main.o.d ${OBJECTDIR}/_ext/1445274692/TapeService.o.d ${OBJECTDIR}/_ext/1070949608/Drive.o.d ${OBJECTDIR}/_ext/2091811436/AD.o.d ${OBJECTDIR}/_ext/2091811436/BOARD.o.d ${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o.d ${OBJECTDIR}/_ext/2091811436/ES_Framework.o.d ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o.d ${OBJECTDIR}/_ext/2091811436/ES_PostList.o.d ${OBJECTDIR}/_ext/2091811436/ES_Queue.o.d ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o.d ${OBJECTDIR}/_ext/2091811436/ES_Timers.o.d ${OBJECTDIR}/_ext/2091811436/IO_Ports.o.d ${OBJECTDIR}/_ext/2091811436/LED.o.d ${OBJECTDIR}/_ext/2091811436/pwm.o.d ${OBJECTDIR}/_ext/2091811436/RC_Servo.o.d ${OBJECTDIR}/_ext/2091811436/roach.o.d ${OBJECTDIR}/_ext/2091811436/serial.o.d ${OBJECTDIR}/_ext/2091811436/timers.o.d ${OBJECTDIR}/_ext/1445274692/TemplateEventChecker.o.d

# Object Files
OBJECTFILES=${OBJECTDIR}/_ext/1445274692/main.o ${OBJECTDIR}/_ext/1445274692/TapeService.o ${OBJECTDIR}/_ext/1070949608/Drive.o ${OBJECTDIR}/_ext/2091811436/AD.o ${OBJECTDIR}/_ext/2091811436/BOARD.o ${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o ${OBJECTDIR}/_ext/2091811436/ES_Framework.o ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o ${OBJECTDIR}/_ext/2091811436/ES_PostList.o ${OBJECTDIR}/_ext/2091811436/ES_Queue.o ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o ${OBJECTDIR}/_ext/2091811436/ES_Timers.o ${OBJECTDIR}/_ext/2091811436/IO_Ports.o ${OBJECTDIR}/_ext/2091811436/LED.o ${OBJECTDIR}/_ext/2091811436/pwm.o ${OBJECTDIR}/_ext/2091811436/RC_Servo.o ${OBJECTDIR}/_ext/2091811436/roach.o ${OBJECTDIR}/_ext/2091811436/serial.o ${OBJECTDIR}/_ext/2091811436/timers.o ${OBJECTDIR}/_ext/1445274692/TemplateEventChecker.o

# Source Files
SOURCEFILES=../../src/main.c ../../src/TapeService.c /Users/shyam/ece118-robot/src/Drive.c ../../ece118-library/src/AD.c ../../ece118-library/src/BOARD.c ../../ece118-library/src/ES_CheckEvents.c ../../ece118-library/src/ES_Framework.c ../../ece118-library/src/ES_KeyboardInput.c ../../ece118-library/src/ES_PostList.c ../../ece118-library/src/ES_Queue.c ../../ece118-library/src/ES_TattleTale.c ../../ece118-library/src/ES_Timers.c ../../ece118-library/src/IO_Ports.c ../../ece118-library/src/LED.c ../../ece118-library/src/pwm.c ../../ece118-library/src/RC_Servo.c ../../ece118-library/src/roach.c ../../ece118-library/src/serial.c ../../ece118-library/src/timers.c ../../src/TemplateEventChecker.c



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
MP_LINKER_FILE_OPTION=,--script="../../ece118-library/bootloader/bootloader320.ld"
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
${OBJECTDIR}/_ext/1445274692/main.o: ../../src/main.c  .generated_files/flags/default/4a8a6182db5a9e3938b26d8066d09c5b24da4388 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/main.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/main.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/main.o.d" -o ${OBJECTDIR}/_ext/1445274692/main.o ../../src/main.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/TapeService.o: ../../src/TapeService.c  .generated_files/flags/default/232c15648fc3035b197b1ea457e56fe5af5347e8 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/TapeService.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/TapeService.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/TapeService.o.d" -o ${OBJECTDIR}/_ext/1445274692/TapeService.o ../../src/TapeService.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1070949608/Drive.o: /Users/shyam/ece118-robot/src/Drive.c  .generated_files/flags/default/2b8c94c21ffedebc05163aef27d04f749b7e50ea .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1070949608" 
	@${RM} ${OBJECTDIR}/_ext/1070949608/Drive.o.d 
	@${RM} ${OBJECTDIR}/_ext/1070949608/Drive.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1070949608/Drive.o.d" -o ${OBJECTDIR}/_ext/1070949608/Drive.o /Users/shyam/ece118-robot/src/Drive.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/AD.o: ../../ece118-library/src/AD.c  .generated_files/flags/default/665c5c4ebe7b93a8d162b6cb168f5141a3f8f778 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/AD.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/AD.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/AD.o.d" -o ${OBJECTDIR}/_ext/2091811436/AD.o ../../ece118-library/src/AD.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/BOARD.o: ../../ece118-library/src/BOARD.c  .generated_files/flags/default/a2d611e4c1ba123177adb6e560259c55bec13bb9 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/BOARD.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/BOARD.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/BOARD.o.d" -o ${OBJECTDIR}/_ext/2091811436/BOARD.o ../../ece118-library/src/BOARD.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o: ../../ece118-library/src/ES_CheckEvents.c  .generated_files/flags/default/b5bae1a4280b7c72e117c2d26feceed5332fbc4c .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o ../../ece118-library/src/ES_CheckEvents.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_Framework.o: ../../ece118-library/src/ES_Framework.c  .generated_files/flags/default/7f17ff8f2e4e8bba74c09e45f41d696d51a9a794 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Framework.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Framework.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_Framework.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_Framework.o ../../ece118-library/src/ES_Framework.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o: ../../ece118-library/src/ES_KeyboardInput.c  .generated_files/flags/default/a32b66c55377cf94a38c9a49b293bd480adfe0e0 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o ../../ece118-library/src/ES_KeyboardInput.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_PostList.o: ../../ece118-library/src/ES_PostList.c  .generated_files/flags/default/834e3abebd14c8cc05015c85a9c38b6ed03def7f .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_PostList.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_PostList.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_PostList.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_PostList.o ../../ece118-library/src/ES_PostList.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_Queue.o: ../../ece118-library/src/ES_Queue.c  .generated_files/flags/default/5f4b410c6b52b1c583df4985bf1e2b4c458fcaad .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Queue.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Queue.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_Queue.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_Queue.o ../../ece118-library/src/ES_Queue.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o: ../../ece118-library/src/ES_TattleTale.c  .generated_files/flags/default/909fa7d9d9217cb8cf7a66ad548e322fed5cefa9 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o ../../ece118-library/src/ES_TattleTale.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_Timers.o: ../../ece118-library/src/ES_Timers.c  .generated_files/flags/default/6819de4ad6f5a3f9c676d0959468005a9011c2e4 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Timers.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Timers.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_Timers.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_Timers.o ../../ece118-library/src/ES_Timers.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/IO_Ports.o: ../../ece118-library/src/IO_Ports.c  .generated_files/flags/default/1ed7a6d33b1058b8d9a4063457df838033d32176 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/IO_Ports.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/IO_Ports.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/IO_Ports.o.d" -o ${OBJECTDIR}/_ext/2091811436/IO_Ports.o ../../ece118-library/src/IO_Ports.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/LED.o: ../../ece118-library/src/LED.c  .generated_files/flags/default/a87f536108a0f6870fb726b71157a3fda7ad942a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/LED.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/LED.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/LED.o.d" -o ${OBJECTDIR}/_ext/2091811436/LED.o ../../ece118-library/src/LED.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/pwm.o: ../../ece118-library/src/pwm.c  .generated_files/flags/default/68a2f96729fc6c3d8f26eaafebb8a983c5e1213d .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/pwm.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/pwm.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/pwm.o.d" -o ${OBJECTDIR}/_ext/2091811436/pwm.o ../../ece118-library/src/pwm.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/RC_Servo.o: ../../ece118-library/src/RC_Servo.c  .generated_files/flags/default/12fbe0286cb6b0665b927e8b36bad996fe62617a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/RC_Servo.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/RC_Servo.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/RC_Servo.o.d" -o ${OBJECTDIR}/_ext/2091811436/RC_Servo.o ../../ece118-library/src/RC_Servo.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/roach.o: ../../ece118-library/src/roach.c  .generated_files/flags/default/67a4eba18ce9c02f6cda7c9f96672a2ca6848a3 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/roach.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/roach.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/roach.o.d" -o ${OBJECTDIR}/_ext/2091811436/roach.o ../../ece118-library/src/roach.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/serial.o: ../../ece118-library/src/serial.c  .generated_files/flags/default/cfc40de74c75aa21789e5c684e1b08f9993d8e26 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/serial.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/serial.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/serial.o.d" -o ${OBJECTDIR}/_ext/2091811436/serial.o ../../ece118-library/src/serial.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/timers.o: ../../ece118-library/src/timers.c  .generated_files/flags/default/f7a3e0870e1ff56d6e96dc81579e63192d26e919 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/timers.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/timers.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/timers.o.d" -o ${OBJECTDIR}/_ext/2091811436/timers.o ../../ece118-library/src/timers.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/TemplateEventChecker.o: ../../src/TemplateEventChecker.c  .generated_files/flags/default/2c69eab0d7e46c7ac1d6f0fbd4d555775443a466 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/TemplateEventChecker.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/TemplateEventChecker.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/TemplateEventChecker.o.d" -o ${OBJECTDIR}/_ext/1445274692/TemplateEventChecker.o ../../src/TemplateEventChecker.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
else
${OBJECTDIR}/_ext/1445274692/main.o: ../../src/main.c  .generated_files/flags/default/1a030c2daeee8e321eecf2e5d17b2db00ae37198 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/main.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/main.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/main.o.d" -o ${OBJECTDIR}/_ext/1445274692/main.o ../../src/main.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/TapeService.o: ../../src/TapeService.c  .generated_files/flags/default/79dcb7aaf30408a6d0d8667a9676382ecfea45fe .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/TapeService.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/TapeService.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/TapeService.o.d" -o ${OBJECTDIR}/_ext/1445274692/TapeService.o ../../src/TapeService.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1070949608/Drive.o: /Users/shyam/ece118-robot/src/Drive.c  .generated_files/flags/default/e51f76f0dafb0837ba3f83ac15e0f591e41c3f31 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1070949608" 
	@${RM} ${OBJECTDIR}/_ext/1070949608/Drive.o.d 
	@${RM} ${OBJECTDIR}/_ext/1070949608/Drive.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1070949608/Drive.o.d" -o ${OBJECTDIR}/_ext/1070949608/Drive.o /Users/shyam/ece118-robot/src/Drive.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/AD.o: ../../ece118-library/src/AD.c  .generated_files/flags/default/983f989276de2e47bd277644fd955b20106209e4 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/AD.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/AD.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/AD.o.d" -o ${OBJECTDIR}/_ext/2091811436/AD.o ../../ece118-library/src/AD.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/BOARD.o: ../../ece118-library/src/BOARD.c  .generated_files/flags/default/a93d235699d0d5ebb0d932b86d60c24833667d39 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/BOARD.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/BOARD.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/BOARD.o.d" -o ${OBJECTDIR}/_ext/2091811436/BOARD.o ../../ece118-library/src/BOARD.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o: ../../ece118-library/src/ES_CheckEvents.c  .generated_files/flags/default/836b15561249c45764ba903d5dc920dc67c531ad .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_CheckEvents.o ../../ece118-library/src/ES_CheckEvents.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_Framework.o: ../../ece118-library/src/ES_Framework.c  .generated_files/flags/default/6f97a6b5a9859502db5fb013b0f608e65b1d002 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Framework.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Framework.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_Framework.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_Framework.o ../../ece118-library/src/ES_Framework.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o: ../../ece118-library/src/ES_KeyboardInput.c  .generated_files/flags/default/e48126f6b17eebc1ae89a8fb4e454faf1980a89c .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_KeyboardInput.o ../../ece118-library/src/ES_KeyboardInput.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_PostList.o: ../../ece118-library/src/ES_PostList.c  .generated_files/flags/default/5f9a7ff4205e06757ec21d1d07a98a4e76b01874 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_PostList.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_PostList.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_PostList.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_PostList.o ../../ece118-library/src/ES_PostList.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_Queue.o: ../../ece118-library/src/ES_Queue.c  .generated_files/flags/default/64a426577c208ff1fb5a33bd16f03e0911910cc1 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Queue.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Queue.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_Queue.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_Queue.o ../../ece118-library/src/ES_Queue.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o: ../../ece118-library/src/ES_TattleTale.c  .generated_files/flags/default/61f05be1eaeded0c4f6edce320a63c129d113d09 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_TattleTale.o ../../ece118-library/src/ES_TattleTale.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/ES_Timers.o: ../../ece118-library/src/ES_Timers.c  .generated_files/flags/default/c2a616a8a1a735012f80c025e5aab528abf43219 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Timers.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/ES_Timers.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/ES_Timers.o.d" -o ${OBJECTDIR}/_ext/2091811436/ES_Timers.o ../../ece118-library/src/ES_Timers.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/IO_Ports.o: ../../ece118-library/src/IO_Ports.c  .generated_files/flags/default/dcc27c575236ef5e0c3fd08b37fb7f80ba3a7b0 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/IO_Ports.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/IO_Ports.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/IO_Ports.o.d" -o ${OBJECTDIR}/_ext/2091811436/IO_Ports.o ../../ece118-library/src/IO_Ports.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/LED.o: ../../ece118-library/src/LED.c  .generated_files/flags/default/f646e6b7d9a4fc83c46fd16e4f4b5f9f5f625d37 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/LED.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/LED.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/LED.o.d" -o ${OBJECTDIR}/_ext/2091811436/LED.o ../../ece118-library/src/LED.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/pwm.o: ../../ece118-library/src/pwm.c  .generated_files/flags/default/1b23def4afbbd3c3737dd292f1577fd818840eae .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/pwm.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/pwm.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/pwm.o.d" -o ${OBJECTDIR}/_ext/2091811436/pwm.o ../../ece118-library/src/pwm.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/RC_Servo.o: ../../ece118-library/src/RC_Servo.c  .generated_files/flags/default/444ad37a293b22758b0a89bd46e40570ce5be00d .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/RC_Servo.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/RC_Servo.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/RC_Servo.o.d" -o ${OBJECTDIR}/_ext/2091811436/RC_Servo.o ../../ece118-library/src/RC_Servo.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/roach.o: ../../ece118-library/src/roach.c  .generated_files/flags/default/c8e9e2325c6e5380c2b1fefcfd8b8ef4096c0dcc .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/roach.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/roach.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/roach.o.d" -o ${OBJECTDIR}/_ext/2091811436/roach.o ../../ece118-library/src/roach.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/serial.o: ../../ece118-library/src/serial.c  .generated_files/flags/default/17eec895ad030066a5c71af071b81e1def60fcae .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/serial.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/serial.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/serial.o.d" -o ${OBJECTDIR}/_ext/2091811436/serial.o ../../ece118-library/src/serial.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/timers.o: ../../ece118-library/src/timers.c  .generated_files/flags/default/f483c767685c6361f476054b613b5c54c56a834a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/timers.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/timers.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/timers.o.d" -o ${OBJECTDIR}/_ext/2091811436/timers.o ../../ece118-library/src/timers.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/TemplateEventChecker.o: ../../src/TemplateEventChecker.c  .generated_files/flags/default/329d39b1f4141db345620d02231b3f1be3d3d144 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/TemplateEventChecker.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/TemplateEventChecker.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -I"../../include" -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/TemplateEventChecker.o.d" -o ${OBJECTDIR}/_ext/1445274692/TemplateEventChecker.o ../../src/TemplateEventChecker.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
endif

# ------------------------------------------------------------------------------------
# Rules for buildStep: compileCPP
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
else
endif

# ------------------------------------------------------------------------------------
# Rules for buildStep: link
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
${DISTDIR}/template.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}: ${OBJECTFILES}  nbproject/Makefile-${CND_CONF}.mk    ../../ece118-library/bootloader/bootloader320.ld
	@${MKDIR} ${DISTDIR} 
	${MP_CC} $(MP_EXTRA_LD_PRE) -g -mdebugger -D__MPLAB_DEBUGGER_SIMULATOR=1 -mprocessor=$(MP_PROCESSOR_OPTION)  -o ${DISTDIR}/template.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX} ${OBJECTFILES_QUOTED_IF_SPACED}          -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)      -Wl,--defsym=__MPLAB_BUILD=1$(MP_EXTRA_LD_POST)$(MP_LINKER_FILE_OPTION),--defsym=__MPLAB_DEBUG=1,--defsym=__DEBUG=1,-D=__DEBUG_D,--defsym=__MPLAB_DEBUGGER_SIMULATOR=1,--defsym=_min_heap_size=0,--gc-sections,--no-code-in-dinit,--no-dinit-in-serial-mem,-Map="${DISTDIR}/${PROJECTNAME}.${IMAGE_TYPE}.map",--memorysummary,${DISTDIR}/memoryfile.xml -mdfp="${DFP_DIR}"
	
else
${DISTDIR}/template.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}: ${OBJECTFILES}  nbproject/Makefile-${CND_CONF}.mk   ../../ece118-library/bootloader/bootloader320.ld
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
