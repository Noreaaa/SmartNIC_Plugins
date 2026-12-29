set root [file normalize [file dirname [info script]]]
cd $root
read_verilog [glob *.v]
read_xdc board.xdc
synth_design -top board -part xc7z020clg400-1 -keep_equivalent_registers
opt_design
place_design
set hot [get_nets -hier -filter {FLAT_PIN_COUNT > 500 && TYPE == SIGNAL}]
if {[llength $hot]} {
    phys_opt_design -force_replication_on_nets $hot
}
phys_opt_design -directive AggressiveExplore
route_design
if {[get_property SLACK [get_timing_paths -delay_type max]] < 0} {phys_opt_design -directive AggressiveExplore}
write_checkpoint -force routed.dcp
report_high_fanout_nets -max_nets 30 -file after.rpt
report_timing -max_paths 20 -file paths.rpt
set f [open resets.txt w]
foreach n [get_nets -hier -filter {NAME =~ *rst* && TYPE == SIGNAL}] {
    puts $f "[get_property FLAT_PIN_COUNT $n] $n"
}
close $f
report_timing_summary -report_unconstrained -file timing.rpt
report_utilization -file utilization.rpt
report_route_status -file route.rpt
if {[get_property SLACK [get_timing_paths -delay_type max]] < 0 || [get_property SLACK [get_timing_paths -delay_type min]] < 0} {error "Timing failed"}
report_power -file power.rpt
report_clocks -file clocks.rpt
write_bitstream -force aes512.bit
exit
