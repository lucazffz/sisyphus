# TODO:
# - debug app using gdb
# - create VS Code config for easy setup

VITIS := $(XILINX_VITIS)/bin/vitis
XSDB := $(XILINX_VITIS)/bin/xsdb
CROSS ?= $(XILINX_VITIS)/gnu/aarch32/lin/gcc-arm-none-eabi/bin/arm-none-eabi

CC := $(CROSS)-gcc
CXX := $(CROSS)-g++
AS := $(CROSS)-as
LD := $(CROSS)-gcc
OBJCOPY := $(CROSS)-objcopy
GDB := $(CROSS)-gdb

XSA ?= sisyphus.xsa
CPU := ps7_cortexa9_0
DOMAIN := standalone_domain

BUILD_DIR := build
SRC_DIR := src
STAMP_DIR := $(BUILD_DIR)/.stamp

PLATFORM := platform
PLATFORM_DIR := $(BUILD_DIR)/$(PLATFORM)/export/$(PLATFORM)
PLATFORM_SCRIPT := vitis_platform.py
PLATFORM_BUILD_STAMP := $(STAMP_DIR)/platform_built
PLATFORM_CREATE_STAMP := $(STAMP_DIR)/platform_created

SIS_ENV := SIS_XSA=$(abspath $(XSA)) \
	SIS_PLATFORM=$(PLATFORM) \
	SIS_PLATFORM_DIR=$(PLATFORM_DIR) \
	SIS_CPU=$(CPU) \
	SIS_DOMAIN=$(DOMAIN) \
	SIS_TARGET=$(TARGET) \
	SIS_LOG=$(LOG)

RUN_SCRIPT := run.tcl

BSP_DIR := $(PLATFORM_DIR)/sw/$(DOMAIN)
BSP_INC := $(BSP_DIR)/include
BSP_LIB := $(BSP_DIR)/lib
HW_ARTIFACTS_LIB := $(BSP_DIR)/hw_artifacts

SRCS := $(wildcard $(SRC_DIR)/*.c)
OBJS := $(patsubst $(SRC_DIR)/%.c,$(BUILD_DIR)/%.o,$(SRCS))
LSCRIPT := $(SRC_DIR)/lscript.ld
TARGET := $(BUILD_DIR)/app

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

LOG := [Sisyphus]

.PHONY: all clean run create-platform
.DEFAULT: all

all: $(BUILD_DIR) $(TARGET).elf

run: $(PLATFORM_BUILD_STAMP)
	$(SIS_ENV) $(XSDB) $(RUN_SCRIPT) run

gdb: $(TARGET).elf
	@echo " $(LOG) Launching XSDB background server..."
	$(SIS_ENV) $(XSDB) $(RUN_SCRIPT) debug & \
	sleep 2; \
	$(GDB) -ex "target remote localhost:1234" $(TARGET).elf

create-platform:
	rm -f $(PLATFORM_CREATE_STAMP)
	$(MAKE) $(PLATFORM_CREATE_STAMP)

build-platform:
	rm -f $(PLATFORM_BUILD_STAMP)
	$(MAKE) $(PLATFORM_BUILD_STAMP)

clean:
	rm -rf $(BUILD_DIR)

$(STAMP_DIR): | $(BUILD_DIR)
	mkdir $@

$(BUILD_DIR):
	mkdir -p $@

$(BUILD_DIR)/%.o: $(SRC_DIR)/%.c $(PLATFORM_BUILD_STAMP)
	$(CC) $(CFLAGS) -c $< -o $@

$(TARGET).elf: $(OBJS) $(PLATFORM_BUILD_STAMP)
	$(LD) $(OBJS) $(LDFLAGS) -o $@
	arm-none-eabi-size $@

$(PLATFORM_CREATE_STAMP): | $(BUILD_DIR) $(STAMP_DIR)
	rm -rf $(BUILD_DIR)/$(PLATFORM)
	@echo "$(LOG) Create platform '$(PLATFORM)' in workspace '$(BUILD_DIR)' from '$(abspath $(XSA))'"
	$(SIS_ENV) $(VITIS) -s $(PLATFORM_SCRIPT) create && touch $@

$(PLATFORM_BUILD_STAMP): $(XSA) $(PLATFORM_CREATE_STAMP)
	@echo "$(LOG) Build platform '$(PLATFORM)' in workspace '$(BUILD_DIR)'"
	$(SIS_ENV) $(VITIS) -s $(PLATFORM_SCRIPT) build && touch $@
