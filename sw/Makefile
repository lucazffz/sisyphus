include ../.env

ifeq ($(XILINX_VITIS),)
msg := Could not find 'XLINIX_VITIS' on path. \
	   Run 'source path/to/vitis/settings64.sh'
$(error $(msg))
endif

# === VARIABLES ===============================================================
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

SRC_DIR := src
BUILD_DIR := build
STAMP_DIR := $(BUILD_DIR)/.stamps
SCRIPTS_DIR := scripts
RUN_SCRIPT  := $(SCRIPTS_DIR)/run.tcl

PLATFORM := $(NAME)_base
PLATFORM_WORKSPACE := $(BUILD_DIR)/$(PLATFORM)
PLATFORM_DIR := $(PLATFORM_WORKSPACE)/$(PLATFORM)/export/$(PLATFORM)
PLATFORM_CREATE_SCRIPT := $(SCRIPTS_DIR)/create_platform.py
PLATFORM_BUILD_SCRIPT  := $(SCRIPTS_DIR)/build_platform.py
PLATFORM_BUILD_STAMP := $(STAMP_DIR)/platform_built
PLATFORM_CREATE_STAMP := $(STAMP_DIR)/platform_created

BSP_DIR := $(PLATFORM_DIR)/sw/$(DOMAIN)
BSP_INC := $(BSP_DIR)/include
BSP_LIB := $(BSP_DIR)/lib

# TODO: allow for nested source directories
SRCS := $(wildcard $(SRC_DIR)/*.c)
OBJS := $(patsubst $(SRC_DIR)/%.c,$(BUILD_DIR)/%.o,$(SRCS))
LSCRIPT := $(SRC_DIR)/lscript.ld
CCJSON := $(BUILD_DIR)/compile_commands.json

CPU_FLAGS := -mcpu=cortex-a9 -mfpu=vfpv3 -mfloat-abi=hard

CFLAGS := $(CPU_FLAGS) \
          -Wall -O2 -g \
          -I$(BSP_INC) \

# FIX: don't hardcode linkage of XIL libraries 
LDFLAGS := $(CPU_FLAGS) \
           -specs=$(BSP_DIR)/Xilinx.spec \
           -T$(LSCRIPT) \
           -L$(BSP_LIB) \
           -Wl,-u,_vector_table \
           -Wl,--start-group -lxilstandalone -lxiltimer -lxilffs -lxil -lgcc -lc -Wl,--end-group \
           -Wl,--gc-sections \

FSBL:= $(PLATFORM_DIR)/sw/boot/fsbl.elf
BIT := $(PLATFORM_DIR)/hw/sdt/$(NAME).bit
ELF := $(BUILD_DIR)/$(NAME).elf
BIF := $(BUILD_DIR)/boot.bif
BOOTBIN := $(BUILD_DIR)/BOOT.BIN

XSA_PATH ?= ../$(NAME).xsa

define BIF_CONTENT
the_ROM_image:
{
    [bootloader] $(FSBL)
    $(BIT)
    $(ELF)
}
endef

LOG := [$(NAME)]

# === PHONY TARGETS ===========================================================
.PHONY: all run elf platform compile-commands bootimage help check-vitis-version \
		clean clean-elf clean-platform clean-compile-commands clean-bootimage
.DEFAULT_GOAL := all

all: $(BOOTBIN) $(CCJSON)
elf: $(ELF)
platform: $(PLATFORM_BUILD_STAMP)
compile-commands: $(CCJSON)
bootimage: $(BOOTBIN)
run: $(ELF)
	$(XSDB) $(RUN_SCRIPT) $(PLATFORM_WORKSPACE) $(ELF)

clean: ;rm -rf $(BUILD_DIR)
clean-elf: ;rm -f $(ELF)
clean-platform: ;rm -f $(PLATFORM_CREATE_STAMP) $(PLATFORM_BUILD_STAMP)
clean-compile-commands: ;rm -f $(CCJSON)
clean-bootimage: ;rm -f $(BOOTBIN)

help:
	@printf "Usage: make [target]\n\n"
	@printf "  all                     Build BOOT.BIN and compile_commands.json (default)\n"
	@printf "  check-vitis-version     Ensure that Vitis is the correct version\n"
	@printf "  elf                     Build ELF binary only\n"
	@printf "  platform                Build Vitis platform\n"
	@printf "  bootimage               Build BOOT.BIN from existing ELF\n"
	@printf "  compile-commands        Generate compile_commands.json for LSP\n\n"
	@printf "  clean                   Remove entire build directory\n"
	@printf "  clean-elf               Remove ELF binary\n"
	@printf "  clean-platform          Remove platform build stamps (force rebuild)\n"
	@printf "  clean-bootimage         Remove BOOT.BIN\n"
	@printf "  clean-compile-commands  Remove compile_commands.json\n"

check-vitis-version:
	@echo "$(LOG) Checking the version of Vitis"
	@VITIS_VERSION=$$($(XILINX_VITIS)/bin/vitis --version 2>&1 | grep -oP '(?<=v)\d+\.\d+'); \
	if [ "$$VITIS_VERSION" != "$(VITIS_REQUIRED)" ]; then \
		echo "$(LOG) ERROR: Vitis $(VITIS_REQUIRED) required, found $$VITIS_VERSION"; \
		exit 1; \
	fi; \
	echo "$(LOG) Success, got required version $(VITIS_REQUIRED)"

# TODO: implement debugger target using GDB
# gdb: $(TARGET).elf
# 	@echo " $(LOG) Launching XSDB background server..."
# 	$(SIS_ENV) $(XSDB) $(RUN_SCRIPT ) detarget & \
# runsleep 2; \
# 	$(GDB) -ex "target remote localhost:1234" $(TARGET).elf

# === TARGETS =================================================================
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
	@echo "$(LOG) Creating bootimage at '$(BOOTBIN)'"
	$(BOOTGEN) -image $(BIF) -arch zynq -o $(BOOTBIN) -w on

$(BIF): $(ELF)
	@echo "$(LOG) Creating.bif at '$(BIF)'"
	$(file > $@, $(BIF_CONTENT))

$(STAMP_DIR): | $(BUILD_DIR)
	mkdir $@

$(BUILD_DIR):
	mkdir -p $@

$(BUILD_DIR)/%.o: $(SRC_DIR)/%.c $(PLATFORM_BUILD_STAMP)
	@echo "$(LOG) Compiling $(SRCS)"
	$(CC) $(CFLAGS) -c $< -o $@

$(ELF): $(OBJS) $(PLATFORM_BUILD_STAMP)
	@echo "$(LOG) Linking $(OBJS) into $@"
	$(LD) $(OBJS) $(LDFLAGS) -o $@

$(PLATFORM_CREATE_STAMP): | $(BUILD_DIR) $(STAMP_DIR)
	@rm -rf $(BUILD_DIR)/$(PLATFORM)
	@echo "$(LOG) Creating platform '$(PLATFORM)' from '$(XSA_PATH)'"
	$(VITIS) -s $(PLATFORM_CREATE_SCRIPT) $(XSA_PATH) $(PLATFORM_WORKSPACE) && touch $@

$(PLATFORM_BUILD_STAMP): $(PLATFORM_CREATE_STAMP)
	@echo "$(LOG) Building platform '$(PLATFORM)'"
	$(VITIS) -s $(PLATFORM_BUILD_SCRIPT) $(PLATFORM_WORKSPACE) && touch $@
