# Run from ps100 with -tclargs routed.dcp or another matching checkpoint.
open_checkpoint [lindex $argv 0]
report_power -file power.rpt
report_clocks -file clocks.rpt
exit
