VIVADO := $(XILINX_VIVADO)/bin/vivado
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
OS := standalone

BUILD_DIR := build
SW_DIR := sw
HW_DIR := hw
FPGA_DIR := $(HW_DIR)/fpga
STAMP_DIR := $(BUILD_DIR)/.stamp
SCRIPTS_DIR := scripts

VIVADO_PROJECT := sisyphus
VIVADO_PROJECT_DIR := $(BUILD_DIR)/vivado-project
# VIVADO_LOG_DIR := $(BUILD_DIR)/vivado-log
# VIVADO_JOU_DIR := $(BUILD_DIR)/vivado-jou
VIVADO_PROJECT_SCRIPT  := $(SCRIPTS_DIR)/create_vivado_project.tcl
VIVADO_BITSTREAM_SCRIPT := $(SCRIPTS_DIR)/build_vivado_bitstream.tcl
VIVADO_BITSTREAM_XSA    := $(BUILD_DIR)/$(VIVADO_PROJECT).xsa
BOARD_PART := digilentinc.com:zedboard:part0:1.1
PART_NUMBER := xc7z020clg484-1

PLATFORM := sisyphus_base
PLATFORM_DIR := $(BUILD_DIR)/$(PLATFORM)/export/$(PLATFORM)
PLATFORM_SCRIPT := $(SCRIPTS_DIR)/generate_platform.py
PLATFORM_BUILD_STAMP := $(STAMP_DIR)/platform_built
PLATFORM_CREATE_STAMP := $(STAMP_DIR)/platform_created

TARGET_SCRIPT := $(SCRIPTS_DIR)/target.tcl

BSP_DIR := $(PLATFORM_DIR)/sw/$(DOMAIN)
BSP_INC := $(BSP_DIR)/include
BSP_LIB := $(BSP_DIR)/lib
HW_ARTIFACTS_LIB := $(BSP_DIR)/hw_artifacts

# FIX: allow for nested source directories
SRCS := $(wildcard $(SW_DIR)/src/*.c)
OBJS := $(patsubst $(SW_DIR)/src/%.c,$(BUILD_DIR)/%.o,$(SRCS))
LSCRIPT := $(SW_DIR)/src/lscript.ld
EXEC := $(BUILD_DIR)/app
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

FSBL:= $(PLATFORM_DIR)/sw/boot/fsbl.elf
# TODO: dont hardcode sisyphus
BIT := $(PLATFORM_DIR)/hw/sdt/sisyphus.bit
ELF := $(BUILD_DIR)/sisyphus.elf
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

LOG := [Sisyphus]

SIS_ENV := SIS_XSA=$(abspath $(XSA)) \
	SIS_PLATFORM=$(PLATFORM) \
	SIS_PLATFORM_DIR=$(PLATFORM_DIR) \
	SIS_CPU=$(CPU) \
	SIS_DOMAIN=$(DOMAIN) \
	SIS_HW_DIR=$(HW_DIR) \
	SIS_SW_DIR=$(SW_DIR) \
	SIS_FPGA_DIR=$(FPGA_DIR) \
	SIS_OS_NAME=$(OS) \
	SIS_BUILD_DIR=$(BUILD_DIR) \
	SIS_VIVADO_PROJECT=$(VIVADO_PROJECT) \
	SIS_VIVADO_PROJECT_DIR=$(VIVADO_PROJECT_DIR) \
	SIS_BOARD_PART=$(BOARD_PART) \
	SIS_PART_NUMBER=$(PART_NUMBER) \
	SIS_ELF=$(ELF) \
	SIS_LOG=$(LOG)

.PHONY: all clean run create-platform compile-commands vivado-bitstream
.DEFAULT_GOAL := all

all: $(BOOTBIN) $(CCJSON)
elf: $(ELF)
platform: $(PLATFORM_BUILD_STAMP)
vivado-project: $(VIVADO_PROJECT_DIR)
vivado-bitstream: $(VIVADO_BITSTREAM_XSA)
compile-commands: $(CCJSON)
bootimage: $(BOOTBIN)

clean: ;rm -rf $(BUILD_DIR)
clean-elf: ;rm -f $(ELF)
clean-platform: ;rm -f $(PLATFORM_CREATE_STAMP) $(PLATFORM_BUILD_STAMP)
clean-compile-commands: ;rm -f $(CCJSON)
clean-vivado-project: ;rm -rf $(VIVADO_PROJECT_DIR)
clean-vivado-bitstream: ;rm -rf $(BUILD_DIR)/synth $(BUILD_DIR)/impl $(BUILD_DIR)/bit $(VIVADO_BITSTREAM_XSA)
clean-bootimage: ;rm -f $(BOOTBIN)

run: $(ELF)
	$(SIS_ENV) $(XSDB) $(TARGET_SCRIPT) target run

# TODO: implement debugger target using GDB
# gdb: $(TARGET).elf
# 	@echo " $(LOG) Launching XSDB background server..."
# 	$(SIS_ENV) $(XSDB) $(TARGET_SCRIPT) detarget & \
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

$(BIF): $(ELF)
	@echo "$(LOG) Create .bif at '$(BIF)'"
	$(file > $@, $(BIF_CONTENT))

$(STAMP_DIR): | $(BUILD_DIR)
	mkdir $@

$(BUILD_DIR):
	mkdir -p $@

$(BUILD_DIR)/%.o: $(SW_DIR)/src/%.c $(PLATFORM_BUILD_STAMP)
	$(CC) $(CFLAGS) -c $< -o $@

$(ELF): $(OBJS) $(PLATFORM_BUILD_STAMP)
	$(LD) $(OBJS) $(LDFLAGS) -o $@
	$(SIZE) $@

$(PLATFORM_CREATE_STAMP): | $(BUILD_DIR) $(STAMP_DIR)
	@rm -rf $(BUILD_DIR)/$(PLATFORM)
	@echo "$(LOG) Create platform '$(PLATFORM)' in workspace '$(BUILD_DIR)' from '$(abspath $(XSA))'"
	$(SIS_ENV) $(VITIS) -s $(PLATFORM_SCRIPT) create && touch $@

$(PLATFORM_BUILD_STAMP): $(XSA) $(PLATFORM_CREATE_STAMP)
	@echo "$(LOG) Build platform '$(PLATFORM)' in workspace '$(BUILD_DIR)'"
	$(SIS_ENV) $(VITIS) -s $(PLATFORM_SCRIPT) build && touch $@

$(VIVADO_PROJECT_DIR): $(BUILD_DIR)
	$(SIS_ENV) $(VIVADO) -mode batch -script $(VIVADO_PROJECT_SCRIPT) -log $(BUILD_DIR)/vivado.log -journal $(BUILD_DIR)/vivado.jou

$(VIVADO_BITSTREAM_XSA): $(BUILD_DIR)
	$(SIS_ENV) $(VIVADO) -mode batch -script $(VIVADO_BITSTREAM_SCRIPT) -log $(BUILD_DIR)/vivado-bitstream.log -journal $(BUILD_DIR)/vivado-bitstream.jou
