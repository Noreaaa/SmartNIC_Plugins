set root [file normalize [file dirname [info script]]]
open_checkpoint [lindex $argv 0]
set f [open [lindex $argv 1] w]
puts $f "net,pins,setup_slack_ns,group"
foreach n [lsort [get_nets -hier -filter {FLAT_PIN_COUNT >= 100 && TYPE == SIGNAL}]] {
 set p [get_timing_paths -quiet -through $n -delay_type max -max_paths 1]
 if {[llength $p]} {puts $f "$n,[get_property FLAT_PIN_COUNT $n],[get_property SLACK $p],[get_property GROUP $p]"}
}
close $f
exit
