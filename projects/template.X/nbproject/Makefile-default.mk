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
SOURCEFILES_QUOTED_IF_SPACED=../../ece118-library/src/serial.c ../../ece118-library/src/BOARD.c ../../ece118-library/src/AD.c ../../src/main.c /Users/shyam/ece118-robot/ece118-library/src/TapeService.c

# Object Files Quoted if spaced
OBJECTFILES_QUOTED_IF_SPACED=${OBJECTDIR}/_ext/2091811436/serial.o ${OBJECTDIR}/_ext/2091811436/BOARD.o ${OBJECTDIR}/_ext/2091811436/AD.o ${OBJECTDIR}/_ext/1445274692/main.o ${OBJECTDIR}/_ext/935134272/TapeService.o
POSSIBLE_DEPFILES=${OBJECTDIR}/_ext/2091811436/serial.o.d ${OBJECTDIR}/_ext/2091811436/BOARD.o.d ${OBJECTDIR}/_ext/2091811436/AD.o.d ${OBJECTDIR}/_ext/1445274692/main.o.d ${OBJECTDIR}/_ext/935134272/TapeService.o.d

# Object Files
OBJECTFILES=${OBJECTDIR}/_ext/2091811436/serial.o ${OBJECTDIR}/_ext/2091811436/BOARD.o ${OBJECTDIR}/_ext/2091811436/AD.o ${OBJECTDIR}/_ext/1445274692/main.o ${OBJECTDIR}/_ext/935134272/TapeService.o

# Source Files
SOURCEFILES=../../ece118-library/src/serial.c ../../ece118-library/src/BOARD.c ../../ece118-library/src/AD.c ../../src/main.c /Users/shyam/ece118-robot/ece118-library/src/TapeService.c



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
${OBJECTDIR}/_ext/2091811436/serial.o: ../../ece118-library/src/serial.c  .generated_files/flags/default/b77bca1a9c8ac44329b17e4000a6a5a042afee30 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/serial.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/serial.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -Werror -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/serial.o.d" -o ${OBJECTDIR}/_ext/2091811436/serial.o ../../ece118-library/src/serial.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/BOARD.o: ../../ece118-library/src/BOARD.c  .generated_files/flags/default/ee20c6dc09b96a1dcdd390435e09260b3d8882cf .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/BOARD.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/BOARD.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -Werror -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/BOARD.o.d" -o ${OBJECTDIR}/_ext/2091811436/BOARD.o ../../ece118-library/src/BOARD.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/AD.o: ../../ece118-library/src/AD.c  .generated_files/flags/default/ef1abc63b73e2a90eb79352a41469b713c0442ad .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/AD.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/AD.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -Werror -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/AD.o.d" -o ${OBJECTDIR}/_ext/2091811436/AD.o ../../ece118-library/src/AD.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/main.o: ../../src/main.c  .generated_files/flags/default/92a89191e5aacde6abb0c52987c5d39a32910426 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/main.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/main.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -Werror -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/main.o.d" -o ${OBJECTDIR}/_ext/1445274692/main.o ../../src/main.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/935134272/TapeService.o: /Users/shyam/ece118-robot/ece118-library/src/TapeService.c  .generated_files/flags/default/52fefcff17ad35577f28f5290942f87de40d56e3 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/935134272" 
	@${RM} ${OBJECTDIR}/_ext/935134272/TapeService.o.d 
	@${RM} ${OBJECTDIR}/_ext/935134272/TapeService.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_SIMULATOR=1  -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -Werror -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/935134272/TapeService.o.d" -o ${OBJECTDIR}/_ext/935134272/TapeService.o /Users/shyam/ece118-robot/ece118-library/src/TapeService.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
else
${OBJECTDIR}/_ext/2091811436/serial.o: ../../ece118-library/src/serial.c  .generated_files/flags/default/9916d91ea8c9f0bcfc127c0f934a70c5c5217f6a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/serial.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/serial.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -Werror -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/serial.o.d" -o ${OBJECTDIR}/_ext/2091811436/serial.o ../../ece118-library/src/serial.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/BOARD.o: ../../ece118-library/src/BOARD.c  .generated_files/flags/default/1a2e07e0355f96fb33f267e53e7f147242f9513b .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/BOARD.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/BOARD.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -Werror -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/BOARD.o.d" -o ${OBJECTDIR}/_ext/2091811436/BOARD.o ../../ece118-library/src/BOARD.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2091811436/AD.o: ../../ece118-library/src/AD.c  .generated_files/flags/default/186f2d4aeaf9e36855ba3247f3c7c14ebdd5d8be .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2091811436" 
	@${RM} ${OBJECTDIR}/_ext/2091811436/AD.o.d 
	@${RM} ${OBJECTDIR}/_ext/2091811436/AD.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -Werror -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/2091811436/AD.o.d" -o ${OBJECTDIR}/_ext/2091811436/AD.o ../../ece118-library/src/AD.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1445274692/main.o: ../../src/main.c  .generated_files/flags/default/79c9b228fedb3c832d0b578b575446ce2d2cd5e7 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1445274692" 
	@${RM} ${OBJECTDIR}/_ext/1445274692/main.o.d 
	@${RM} ${OBJECTDIR}/_ext/1445274692/main.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -Werror -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/1445274692/main.o.d" -o ${OBJECTDIR}/_ext/1445274692/main.o ../../src/main.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/935134272/TapeService.o: /Users/shyam/ece118-robot/ece118-library/src/TapeService.c  .generated_files/flags/default/8d4c929508ca4bbbab82cdfe8269fbb41bac3891 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/935134272" 
	@${RM} ${OBJECTDIR}/_ext/935134272/TapeService.o.d 
	@${RM} ${OBJECTDIR}/_ext/935134272/TapeService.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../../ece118-library/include" -Werror -Wall -MP -MMD -MF "${OBJECTDIR}/_ext/935134272/TapeService.o.d" -o ${OBJECTDIR}/_ext/935134272/TapeService.o /Users/shyam/ece118-robot/ece118-library/src/TapeService.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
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
