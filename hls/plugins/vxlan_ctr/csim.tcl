set root [file dirname [file normalize [info script]]]
file mkdir $root/build
cd $root/build
open_project -reset sim
set_top vxlan_ctr_send
add_files $root/test/tb.cpp
add_files -tb $root/test/frames.txt
open_solution -reset sol -flow_target vivado
set_part xc7z020clg400-1
create_clock -period 10
csim_design
exit
