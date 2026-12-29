set root [file dirname [file normalize [info script]]]
file mkdir $root/build
cd $root/build
foreach dir {send rec} {
    set name vxlan_ctr_$dir
    open_project -reset $name
    set_top $name
    add_files $root/hls/$name.cpp
    open_solution -reset sol -flow_target vitis
    set part xcvu23p-vsva1365-2LV-e
    if {[info exists ::env(HLS_PART)]} {set part $::env(HLS_PART)}
    set_part $part
    create_clock -period 4
    csynth_design
    close_project
}
exit
