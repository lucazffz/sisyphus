include ../../.env

ifeq ($(XILINX_VIVADO),)
msg := Could not find 'XLINIX_VIVADO' on path. \
	   Run 'source path/to/vivado/settings64.sh'
$(error $(msg))
endif

# === VARIABLES ===============================================================
VIVADO := $(XILINX_VIVADO)/bin/vivado
SCRIPTS_DIR := scripts
BUILD_DIR := build

LOG := [$(NAME)]

# === PHONY TARGETS ===========================================================
.PHONY: edit clean clean-edit help check-vivado-version
.DEFAULT_GOAL := edit

edit:
	$(VIVADO) -mode batch -script $(SCRIPTS_DIR)/edit.tcl -notrace

clean: ;rm -rf $(BUILD_DIR)
clean-edit: ;rm -rf $(BUILD_DIR)/_edit_project

help:
	@printf "Usage: make [target]\n\n"
	@printf "  edit                     Open block design in Vivado (default)\n"
	@printf "  check-vivado-version     Ensure that Vivado is the correct version\n\n"
	@printf "  clean                    Remove entire build directory\n"
	@printf "  clean-edit               Remove Vivado edit project\n"

check-vivado-version:
	@echo "$(LOG) Checking the version of Vivado"
	@VIVADO_VERSION=$$($(XILINX_VIVADO)/bin/vivado -version 2>&1 | grep -oP '(?<=v)\d+\.\d+'); \
	if [ "$$VIVADO_VERSION" != "$(VIVADO_REQUIRED)" ]; then \
		echo "$(LOG) ERROR: Vivado $(VIVADO_REQUIRED) required, found $$VIVADO_VERSION"; \
		exit 1; \
	fi; \
	echo "$(LOG) Success, got required version $(VIVADO_REQUIRED)"
