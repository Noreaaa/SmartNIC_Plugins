############################################################
## This file is generated automatically by Vitis HLS.
## Please DO NOT edit it.
## Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
############################################################
open_project pkt_fwd.prj
set_top pkt_fwd
add_files ../pkt_fwd.cpp -cflags "-I../. -D__SMARTNIC_PKT_FWD_DEBUG__=1 -DTEST_PKT_NUM=6"
add_files -tb test.cpp -cflags "-I../. -D__SMARTNIC_PKT_FWD_DEBUG__=1 -Wno-unknown-pragmas" -csimflags "-Wno-unknown-pragmas"
add_files -tb test_nop.bin -cflags "-I../. -D__SMARTNIC_PKT_FWD_DEBUG__=1 -Wno-unknown-pragmas" -csimflags "-Wno-unknown-pragmas"
add_files -tb test_drop.bin -cflags "-I../. -D__SMARTNIC_PKT_FWD_DEBUG__=1 -Wno-unknown-pragmas" -csimflags "-Wno-unknown-pragmas"
open_solution "sol1" -flow_target vivado
set_part {xcvu23p-vsva1365-2LV-e}
create_clock -period 2.5 -name default
source "./pkt_fwd.prj/sol1/directives.tcl"
csim_design
csynth_design
cosim_design
export_design -format ip_catalog
