BUILD:= build

XSA ?= sisyphus.xsa
CPU := ps7_cortexa9_0

PLATFORM := platform
PLATFORM_XPFM := ${BUILD}/${PLATFORM}/export/${PLATFORM}/${PLATFORM}.xpfm
PLATFORM_SCRIPT := vitis_platform.py

VITIS := vitis
LOG := [Sisyphus]

ENV := SIS_XSA=$(abspath $(XSA)) \
	SIS_PLATFORM=$(PLATFORM) \
	SIS_BUILD=$(abspath $(BUILD)) \
	SIS_CPU=$(CPU) \
	SIS_OUTPUT=${OUTPUT}

${PLATFORM_XPFM}: ${XSA} | ${BUILD}/${PLATFORM}
	@echo "${LOG} Build platform '${PLATFORM}' in workspace '${BUILD}'"
	@$(ENV) $(VITIS) -s $(PLATFORM_SCRIPT) build

${BUILD}/${PLATFORM}: | ${BUILD}
	@echo "${LOG} Create platform '${PLATFORM}' in workspace '${BUILD}' from '$(abspath ${XSA})'"
	@$(ENV) $(VITIS) -s $(PLATFORM_SCRIPT) create

	
# TODO:
# - build app
# - run app using hardware manager
# - debug app using gdb
# - create VS Code config for easy setup
# - automate vivado xsa generation
	

# $(PLATFORM_STAMP): $(XSA)
# 	$(ENV) TARGET=platform $(VITIS) -s $(SCRIPT)
# 	touch $@

# $(APP_STAMP): $(PLATFORM_STAMP) $(wildcard $(SRC_DIR)/*.c) $(wildcard $(SRC_DIR)/.h)
# 	$(ENV) TARGET=app $(VITIS) -s $(SCRIPT)
# 	touch $@
		
clean:
	rm -rf $(BUILD)

${BUILD}:
	mkdir ${BUILD}

# regen:
# 	rm -f $(WORKSPACE_STAMP) $(APP_STAMP)
# 	$(MAKE) all
