# Dedicated PYNQ-Z2 in boot-default state. No PS reset, DDR or flash writes.
proc rd {a} {return [expr {[mrd -value $a]+0}]}
proc wr {a v} {mwr $a $v; if {[rd $a]!=$v} {error "Readback mismatch at $a"}}
targets -set -filter {name == "ARM Cortex-A9 MPCore #0"}
set io [rd 0xF8000108]
if {$io!=0x1a008 && $io!=0x18008} {error "Unexpected PLL state"}
if {([rd 0xF800025C]&16)!=0 || [rd 0xF8000120]!=0x1f000400} {error "Unexpected PS clock state"}
set state [rd 0xF8000240]
set sh [rd 0xF8000900]
if {$state!=0x01F33F0F && $state!=0x01F33F0E} {error "Unexpected reset state"}
if {$sh!=0 && $sh!=15} {error "Unexpected shifter state"}
mwr 0xF8000008 0xDF0D
set rc [catch {
    wr 0xF8000240 [expr {$state|1}]
    if {$io==0x1a008} {
        wr 0xF8000108 0x18008
        wr 0xF8000118 0x1902C0
        wr 0xF8000108 0x18018
        wr 0xF8000108 0x18019
        wr 0xF8000108 0x18018
        after 10
        if {([rd 0xF800010C]&4)==0} {error "IO PLL did not lock"}
        wr 0xF8000108 0x18008
    }
    wr 0xF8000170 0x00100C00
    wr 0xF8000900 0xA
} msg]
mwr 0xF8000004 0x767B
if {$rc} {error $msg}
targets -set -filter {name == "xc7z020"}
fpga -file aes512.bit
targets -set -filter {name == "ARM Cortex-A9 MPCore #0"}
mwr 0xF8000008 0xDF0D
set rc [catch {
    wr 0xF8000900 0xF
    wr 0xF8000240 [expr {$state&~1}]
} msg]
mwr 0xF8000004 0x767B
if {$rc} {error $msg}
foreach a {0xF8000108 0xF8000118 0xF800010C 0xF8000170 0xF8000900 0xF8000240} {puts [mrd $a]}
