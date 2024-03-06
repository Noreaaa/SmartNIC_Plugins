# SPDX-License-Identifier: Apache-2.0
# X-SPDX-Copyright-Text: (c) Copyright 2021 Xilinx, Inc.

# Constants that can/should be updated for a specific kernel build
VPP := $(XILINX_VITIS)/bin/v++
VIVADO := $(XILINX_VIVADO)/bin/vivado
XILINX_PDK ?= ../..
CONFIG_OPTS := ./vitis_opts.ini
USER_POST_SYSLINK_TCL := ./user_post_syslink.tcl
MODE := hw
PLUGIN_NAME := uninet

# p4 sources
P4 := src/p4/uninet.p4

# rfc781demo kernel
RFC781DEMO_XO := $(PLUGIN_NAME).xo

# targets
XOS := $(RFC781DEMO_XO)
XCLBIN ?= $(PLUGIN_NAME).xclbin

VPP_COMMON_OPTS := -s -t $(MODE) --platform $(XPFM_FILE) --config $(CONFIG_OPTS)
NUMDEVICES := 1

.PHONY: xclbin all clean

xclbin:  $(XCLBIN)

all: clean xclbin

clean:
	-$(RM) $(XCLBIN) $(XOS)

#P4 IP targets
$(RFC781DEMO_XO) : $(P4)
ifndef XPFM_FILE
	$(error XPFM_FILE is not set. Please set it to the path to your xpfm file in the platform release directory.)
else
	$(VPP) -c --platform $(XPFM_FILE) -k $(basename $@) $< -o $@
endif

# XCLBIN target
$(XCLBIN): $(XOS)
ifndef XPFM_FILE
	$(error XPFM_FILE is not set. Please set it to the path to your xpfm file in the platform release directory.)
else
	mkdir -p build
	cp -f $+ build/
	cp -f $(CONFIG_OPTS) build/
	cp -f $(USER_POST_SYSLINK_TCL) build/
	cd build && $(VPP) $(VPP_COMMON_OPTS) -l -o $(abspath $@) $+
endif
