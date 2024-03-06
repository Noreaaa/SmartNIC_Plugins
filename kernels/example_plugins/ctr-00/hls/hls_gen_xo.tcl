# SPDX-License-Identifier: Apache-2.0
# X-SPDX-Copyright-Text: (c) Copyright 2021 Xilinx, Inc.

set WORKDIR [file dirname [file normalize [info script]]]
cd $WORKDIR
set KERNEL "pkt_fwd"
set XOFILE "$WORKDIR/../pkt_fwd.xo"

set PROJ "xo.prj"
set SOLN "sol1"
set CLKP 250MHz
set XPART xcvu23p-vsva1365-2LV-e

open_project -reset $PROJ
add_files "pkt_fwd.cpp" -cflags "-I $WORKDIR"

set_top $KERNEL
open_solution -reset $SOLN -flow_target vitis

enable_beta_device xcv*
set_part $XPART
create_clock -period $CLKP -name default

csynth_design
export_design -flow syn -rtl verilog -format xo

exec cp "$PROJ/$SOLN/impl/export.xo" $XOFILE
puts "INFO: generated $XOFILE with kernel top $KERNEL"

exit
