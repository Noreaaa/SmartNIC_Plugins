# SPDX-License-Identifier: Apache-2.0
# X-SPDX-Copyright-Text: (c) Copyright 2021 Xilinx, Inc.

VPP = $(XILINX_VITIS)/bin/v++
VIVADO = $(XILINX_VIVADO)/bin/vivado
XILINX_PDK ?= ../..
CONFIG_OPTS := ./vitis_opts.ini
MODE := hw
VPP_COMMON_OPTS := -s -t $(MODE) --platform $(XPFM_FILE) --config $(CONFIG_OPTS)
NUMDEVICES := 1
PLUGIN_NAME := ctr_send

XOS := $(PLUGIN_NAME).xo
XCLBIN := $(PLUGIN_NAME).xclbin

.PHONY: xclbin all clean 

xclbin: $(XCLBIN)

all: $(XCLBIN)
	echo "All Complete"

$(XCLBIN): $(XOS)
ifndef XPFM_FILE
	$(error XPFM_FILE is not set. Please set it to the path to your xpfm file in the platform release directory.)
else
	mkdir -p build
	cp -f $+ build/
	cp -f $(CONFIG_OPTS) build/
	cd build && $(VPP) $(VPP_COMMON_OPTS) -l -o $(abspath $@) $+
endif

%.xo: ./hls/%.cpp
	$(VPP) -c --platform $(XPFM_FILE) -k $(basename $@) $< -o $@ 


clean:
	rm -rf _x v++_* ${OS} *.o.* *.xo* $(XCLBIN) $(XCLBIN).* *.log Map_Report.csv .Xil build
