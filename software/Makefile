# TODO:
# - debug app using gdb
# - create VS Code config for easy setup

CC := arm-none-eabi-gcc
CXX := arm-none-eabi-g++
AS := arm-none-eabi-as
LD := arm-none-eabi-gcc
OBJCOPY := arm-none-eabi-objcopy
GDB := arm-none-eabi-gdb

XSA ?= sisyphus.xsa
CPU := ps7_cortexa9_0
DOMAIN := standalone_domain

BUILD_DIR := build
SRC_DIR := src

PLATFORM := platform
PLATFORM_DIR := ${BUILD_DIR}/${PLATFORM}/export/${PLATFORM}
PLATFORM_XPFM := ${PLATFORM_DIR}/${PLATFORM}.xpfm
PLATFORM_BUILD_STAMP := $(PLATFORM_DIR)/.built_stamp

PLATFORM_SCRIPT := vitis_platform.py
RUN_SCRIPT := run.tcl

BSP_DIR      := $(PLATFORM_DIR)/sw/${DOMAIN}
BSP_INC      := $(BSP_DIR)/include
BSP_LIB      := $(BSP_DIR)/lib
HW_ARTIFACTS_LIB := $(BSP_DIR)/hw_artifacts

LSCRIPT      := $(SRC_DIR)/lscript.ld

SRCS := $(wildcard $(SRC_DIR)/*.c)
OBJS := $(patsubst $(SRC_DIR)/%.c,$(BUILD_DIR)/%.o,$(SRCS))
TARGET := ${BUILD_DIR}/app

CPU_FLAGS := -mcpu=cortex-a9 -mfpu=vfpv3 -mfloat-abi=hard

CFLAGS := $(CPU_FLAGS) \
          -Wall -O2 -g \
          -I$(BSP_INC) \
		  -I$(HW_ARTIFACTS_LIB)

LDFLAGS := $(CPU_FLAGS) \
           -T$(LSCRIPT) \
           -L$(BSP_LIB) \
           -L$(HW_ARTIFACTS_LIB) \
           -Wl,--start-group -lxil -lgcc -lc -Wl,--end-group \
           -Wl,--gc-sections

VITIS := vitis
XSDB := xsdb

LOG := [Sisyphus]

ENV := SIS_XSA=$(abspath $(XSA)) \
	SIS_PLATFORM=$(PLATFORM) \
	SIS_PLATFORM_DIR=$(PLATFORM_DIR) \
	SIS_CPU=$(CPU) \
	SIS_DOMAIN=$(DOMAIN) \
	SIS_TARGET=$(TARGET) \
	SIS_LOG=$(LOG)

.PHONY: all clean run create-platform

all: $(BUILD_DIR) $(TARGET).elf

run: $(PLATFORM_BUILT_STAMP)
	$(ENV) $(XSDB) $(RUN_SCRIPT) run

gdb: $(TARGET).elf
	@echo " $(LOG) Launching XSDB background server..."
	$(ENV) $(XSDB) $(RUN_SCRIPT) debug & \
	sleep 2; \
	$(GDB) -ex "target remote localhost:1234" $(TARGET).elf

create-platform:
	$(MAKE) -B $(PLATFORM_XPFM)

clean:
	rm -rf $(BUILD_DIR)

${BUILD_DIR}:
	mkdir -p $@

$(BUILD_DIR)/%.o: $(SRC_DIR)/%.c ${PLATFORM_BUILT_STAMP}
	$(CC) $(CFLAGS) -c $< -o $@

$(TARGET).elf: $(OBJS) $(PLATFORM_BUILT_STAMP)
	$(LD) $(OBJS) $(LDFLAGS) -o $@
	arm-none-eabi-size $@

${PLATFORM_XPFM}: | ${BUILD_DIR}
	rm -rf $(BUILD_DIR)/$(PLATFORM)
	@echo "${LOG} Create platform '${PLATFORM}' in workspace '${BUILD_DIR}' from '$(abspath ${XSA})'"
	@$(ENV) $(VITIS) -s $(PLATFORM_SCRIPT) create

# BUG: target wont be called if previous invocation of create-platform
${PLATFORM_BUILT_STAMP}: | ${PLATFORM_XPFM}
	echo "ehlllo"
	touch $@
	@echo "${LOG} Build platform '${PLATFORM}' in workspace '${BUILD_DIR}'"
	@$(ENV) $(VITIS) -s $(PLATFORM_SCRIPT) build

# ${PLATFORM_DIR}: | ${BUILD_DIR}
# 	rm -rf $(BUILD_DIR)/$(PLATFORM)
# 	@echo "${LOG} Create platform '${PLATFORM}' in workspace '${BUILD_DIR}' from '$(abspath ${XSA})'"
# 	@$(ENV) $(VITIS) -s $(PLATFORM_SCRIPT) create
