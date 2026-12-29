# XSDB 392 bit USER1 monitor. Default read-only.
cd [file dirname [file normalize [info script]]]
connect
after 700
if {[llength [regexp -all -inline {xc7z020} [jtag targets]]]!=1} {error "Expected one XC7Z020"}
targets -set -filter {name == "xc7z020"}
if {[lsearch -exact $argv program]>=0} {fpga -file aes512.bit}
after 1000
jtag targets -set -filter {name == "xc7z020"}
set seq [jtag sequence]
$seq irshift -state IDLE -integer 6 2
$seq drshift -state IDLE -capture -tdi 0 392
$seq state IDLE
puts "ms,loss,rise125,falls,rises,matched,cleared,starts,finished,failed,mismatch,sent,received,flags"
set t0 [clock milliseconds]
for {set i 0} {$i<600} {incr i} {
    if {$i==3} {after 15000}
    set raw [string trim [$seq run -hex]]
    set hex [join [lreverse [regexp -all -inline {..} $raw]] ""]
    if {[string length $hex]!=98 || [string tolower [string range $hex 0 3]] ne "d175"} {error "Bad USER1: $hex"}
    set row [list [expr {[clock milliseconds]-$t0}]]
    set pos 4
    foreach width {8 8 8 8 8 8 8 8 8 8 6 6 2} {
        lappend row [scan [string range $hex $pos [expr {$pos+$width-1}]] %x]
        incr pos $width
    }
    puts [join $row ,]
    after 25
}
exit
