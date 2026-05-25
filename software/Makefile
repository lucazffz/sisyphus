VITIS := $(XILINX_VITIS)/bin/vitis
XSDB := $(XILINX_VITIS)/bin/xsdb
BOOTGEN := $(XILINX_VITIS)/bin/bootgen
CROSS ?= $(XILINX_VITIS)/gnu/aarch32/lin/gcc-arm-none-eabi/bin/arm-none-eabi

CC := $(CROSS)-gcc
CXX := $(CROSS)-g++
AS := $(CROSS)-as
LD := $(CROSS)-gcc
OBJCOPY := $(CROSS)-objcopy
GDB := $(CROSS)-gdb
SIZE := $(CROSS)-size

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

RUN_SCRIPT := run.tcl

BSP_DIR := $(PLATFORM_DIR)/sw/$(DOMAIN)
BSP_INC := $(BSP_DIR)/include
BSP_LIB := $(BSP_DIR)/lib
HW_ARTIFACTS_LIB := $(BSP_DIR)/hw_artifacts

# FIX: allow for nested source directories
SRCS := $(wildcard $(SRC_DIR)/*.c)
OBJS := $(patsubst $(SRC_DIR)/%.c,$(BUILD_DIR)/%.o,$(SRCS))
LSCRIPT := $(SRC_DIR)/lscript.ld
TARGET := $(BUILD_DIR)/app
CCJSON := $(BUILD_DIR)/compile_commands.json

CPU_FLAGS := -mcpu=cortex-a9 -mfpu=vfpv3 -mfloat-abi=hard

CFLAGS := $(CPU_FLAGS) \
          -Wall -O2 -g \
          -I$(BSP_INC) \
		  -I$(HW_ARTIFACTS_LIB) \

LDFLAGS := $(CPU_FLAGS) \
           -T$(LSCRIPT) \
           -L$(BSP_LIB) \
           -L$(HW_ARTIFACTS_LIB) \
           -Wl,--start-group -lxil -lgcc -lc -Wl,--end-group \
           -Wl,--gc-sections \

LOG := [Sisyphus]

SIS_ENV := SIS_XSA=$(abspath $(XSA)) \
	SIS_PLATFORM=$(PLATFORM) \
	SIS_PLATFORM_DIR=$(PLATFORM_DIR) \
	SIS_CPU=$(CPU) \
	SIS_DOMAIN=$(DOMAIN) \
	SIS_TARGET=$(TARGET) \
	SIS_LOG=$(LOG)

FSBL:= $(PLATFORM_DIR)/sw/boot/fsbl.elf
# TODO: dont hardcode sisyphus
BIT := $(PLATFORM_DIR)/hw/sdt/sisyphus.bit
ELF := $(TARGET).elf
BIF := $(BUILD_DIR)/boot.bif
BOOTBIN := $(BUILD_DIR)/BOOT.BIN

define BIF_CONTENT
the_ROM_image:
{
    [bootloader] $(FSBL)
    $(BIT)
    $(ELF)
}
endef

.PHONY: all clean run create-platform compile-commands
.DEFAULT_GOAL := all

all: $(BOOTBIN) $(CCJSON)
elf: $(TARGET).elf
create-platform: $(PLATFORM_CREATE_STAMP)
build-platform: $(PLATFORM_BUILD_STAMP)
compile-commands: $(CCJSON)
bootimage: $(BOOTBIN)

clean: ;rm -rf $(BUILD_DIR)
clean-elf: ;rm -f $(TARGET).elf
clean-create-platform: ;rm -f $(PLATFORM_CREATE_STAMP)
clean-build-platform: ;rm -f $(PLATFORM_BUILD_STAMP)
clean-compile-commands: ;rm -f $(CCJSON)
clean-bootimage: ;rm -f $(BOOTBIN)

run: $(TARGET).elf
	$(SIS_ENV) $(XSDB) $(RUN_SCRIPT) run

# TODO: implement debugger target using GDB
# gdb: $(TARGET).elf
# 	@echo " $(LOG) Launching XSDB background server..."
# 	$(SIS_ENV) $(XSDB) $(RUN_SCRIPT) debug & \
# 	sleep 2; \
# 	$(GDB) -ex "target remote localhost:1234" $(TARGET).elf

$(CCJSON): $(SRCS) $(PLATFORM_BUILD_STAMP)
	@echo "$(LOG) Generating $@"
	@( \
		printf '['; \
		for src in $(abspath $(SRCS)); do \
			obj="$(abspath $(BUILD_DIR))/$$(basename $${src%.c}).o"; \
			printf '%s\n' "$$sep"; \
			printf '  {\n'; \
			printf '    "directory": "%s",\n' "$(abspath .)"; \
			printf '    "command": "%s -c %s -o %s",\n' "$(CC) $(CFLAGS)" "$$src" "$$obj"; \
			printf '    "file": "%s"\n' "$$src"; \
			printf '  }'; \
			sep=','; \
		done; \
		printf '\n]\n' \
	) > $@

$(BOOTBIN): $(BIF)
	@echo "$(LOG) Create bootimage at '$(BOOTBIN)'"
	$(BOOTGEN) -image $(BIF) -arch zynq -o $(BOOTBIN) -w on

$(BIF): $(TARGET).elf
	@echo "$(LOG) Create .bif at '$(BIF)'"
	$(file > $@, $(BIF_CONTENT))

$(STAMP_DIR): | $(BUILD_DIR)
	mkdir $@

$(BUILD_DIR):
	mkdir -p $@

$(BUILD_DIR)/%.o: $(SRC_DIR)/%.c $(PLATFORM_BUILD_STAMP)
	$(CC) $(CFLAGS) -c $< -o $@

$(TARGET).elf: $(OBJS) $(PLATFORM_BUILD_STAMP)
	$(LD) $(OBJS) $(LDFLAGS) -o $@
	$(SIZE) $@

$(PLATFORM_CREATE_STAMP): | $(BUILD_DIR) $(STAMP_DIR)
	@rm -rf $(BUILD_DIR)/$(PLATFORM)
	@echo "$(LOG) Create platform '$(PLATFORM)' in workspace '$(BUILD_DIR)' from '$(abspath $(XSA))'"
	$(SIS_ENV) $(VITIS) -s $(PLATFORM_SCRIPT) create && touch $@

$(PLATFORM_BUILD_STAMP): $(XSA) $(PLATFORM_CREATE_STAMP)
	@echo "$(LOG) Build platform '$(PLATFORM)' in workspace '$(BUILD_DIR)'"
	$(SIS_ENV) $(VITIS) -s $(PLATFORM_SCRIPT) build && touch $@
