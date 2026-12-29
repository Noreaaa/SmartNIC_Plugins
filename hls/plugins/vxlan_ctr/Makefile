# SPDX-License-Identifier: Apache-2.0
VPP ?= v++
XCLBIN ?= build/vxlan_ctr.raw.xclbin
XOS := build/vxlan_ctr_send.xo build/vxlan_ctr_rec.xo
.PHONY: all check-platform csim synth
all: $(XCLBIN)

check-platform:
	@test -n "$(XPFM_FILE)" || (echo "Set XPFM_FILE to the SN1000 platform"; exit 1)

build/%.xo: hls/%.cpp hls/combined.hpp ../ctr_unified/hls/aes.hpp | check-platform
	mkdir -p build
	$(VPP) -c -t hw --platform $(XPFM_FILE) -k $* $< -o $@

$(XCLBIN): $(XOS) vitis_opts.ini | check-platform
	mkdir -p $(@D)
	$(VPP) -l -t hw --platform $(XPFM_FILE) --config vitis_opts.ini -o $@ $(XOS)

csim:
	vitis-run --mode hls --tcl csim.tcl

synth:
	vitis-run --mode hls --tcl synth.tcl
