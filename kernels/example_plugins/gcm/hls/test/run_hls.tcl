# SPDX-License-Identifier: Apache-2.0
# X-SPDX-Copyright-Text: (c) Copyright 2021 Xilinx, Inc.

set WORKDIR [file dirname [file normalize [info script]]]
cd $WORKDIR
set KERNEL "wrapper"
#set KERNEL "auth_test"

source settings.tcl

set PROJ "pkt_fwd.prj"
set SOLN "sol1"
set CLKP 2.5
set XPART xcvu23p-vsva1365-2LV-e

open_project -reset $PROJ

# for testing Csim & Cosim
# add_files "../wrapper.cpp" -cflags "-I../ -I../include/hw/ -D__SMARTNIC_PKT_FWD_DEBUG__=1 -DTEST_PKT_NUM=5"
# add_files -tb "../main.cpp" -cflags "-I../ -I../include/hw/ -D__SMARTNIC_PKT_FWD_DEBUG__=1 -DTEST_PKT_NUM=5"
add_files -tb "test.cpp test_nop.bin test_drop.bin" -cflags "-I../ -I../include/hw/ -D__SMARTNIC_PKT_FWD_DEBUG__=1"
add_files "../gcm_unified_send.cpp" -cflags "-I../ -I../include/hw/ -D__SMARTNIC_PKT_FWD_DEBUG__=1 -DTEST_PKT_NUM=5"

set_top $KERNEL

open_solution -reset $SOLN

enable_beta_device xcvu*
set_part $XPART
create_clock -period $CLKP

if {$CSIM == 1} {
  csim_design
}

if {$COSIM == 1} {
  csynth_design
  cosim_design
}

if {$CSYN == 1} {
  csynth_design
}
exit
