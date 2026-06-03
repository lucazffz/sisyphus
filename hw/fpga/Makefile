include ../../.env

ifeq ($(XILINX_VIVADO),)
msg := Could not find 'XLINIX_VIVADO' on path. \
Run 'source path/to/your/vivado/installation/settings64.sh'
$(error $(msg))
endif

VIVADO_VERSION := $(shell $(XILINX_VIVADO)/bin/vivado -version 2>&1 | grep -oP '(?<=v)\d+\.\d+')

ifneq ($(VIVADO_REQUIRED), $(VIVADO_VERSION))
msg := Vivado $(VIVADO_REQUIRED) required, found $(VIVADO_VERSION)
$(error $(msg))
endif

# === VARIABLES ===============================================================
VIVADO := $(XILINX_VIVADO)/bin/vivado
SCRIPTS_DIR := scripts
BUILD_DIR := build

# === PHONY TARGETS ===========================================================
.PHONY: edit clean clean-edit help
.DEFAULT_GOAL := edit

edit:
	$(VIVADO) -mode batch -script $(SCRIPTS_DIR)/edit.tcl -notrace

clean: ;rm -rf $(BUILD_DIR)
clean-edit: ;rm -rf $(BUILD_DIR)/_edit_project

help:
	@printf "Usage: make [target]\n\n"
	@printf "Build targets:\n"
	@printf "  edit                 Open block design in Vivado (default)\n"
	@printf "\nClean targets:\n"
	@printf "  clean                Remove entire build directory\n"
	@printf "  clean-edit           Remove Vivado edit project\n"
