XSA ?= my_design.xsa
PLATFORM := platform
APP := app
WORKSPACE := workspace_tmp
SRC_DIR := src
CPU := ps7_cortexa9_0

VITIS := vitis
SCRIPT := build.py

ENV := XSA=$(abspath $(XSA)) \
	PLATFORM=$(PLATFORM) \
	APP=$(APP) \
	WORKSPACE=$(abspath $(WORKSPACE)) \
	SRC_DIR=$(abspath $(SRC_DIR)) \
	CPU=$(CPU)

PLATFORM_STAMP := $(WORKSPACE)/.platform_built
APP_STAMP := $(WORKSPACE)/.app_built

.PHONY: all clean regen

all: $(APP_STAMP)

$(PLATFORM_STAMP): $(XSA)
	$(ENV) TARGET=platform $(VITIS) -s $(SCRIPT)
	touch $@

$(APP_STAMP): $(PLATFORM_STAMP) $(wildcard $(SRC_DIR)/*.c) $(wildcard $(SRC_DIR)/.h)
	$(ENV) TARGET=app $(VITIS) -s $(SCRIPT)
	touch $@
		
clean:
	rm -rf $(WORKSPACE)

regen:
	rm -f $(WORKSPACE_STAMP) $(APP_STAMP)
	$(MAKE) all
