set root [file normalize [file dirname [info script]]]
cd $root
read_verilog [glob aes*.v]
read_xdc core.xdc
synth_design -mode out_of_context -part xc7z020clg400-1 -top aes512
opt_design
place_design
route_design
report_utilization -file reports/core50/utilization.rpt
report_timing_summary -report_unconstrained -file reports/core50/timing.rpt
report_route_status -file reports/core50/route.rpt
exit
