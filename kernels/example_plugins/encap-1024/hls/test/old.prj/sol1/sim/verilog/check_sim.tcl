# ==============================================================
# Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2021.1 (64-bit)
# Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
# ==============================================================
proc sc_sim_check {ret err logfile} {
	if {$::AESL_AUTOSIM::gDebug == 1} {
		puts stdout "[debug_prompt arg check_sim.tcl] start...";
	}
    set errfile "err.log"
    if {[file exists $errfile] && [file size $errfile] != 0} {
        set fl [open $errfile r]
        while {[gets $fl line] >= 0} {
            if {[string first "AESL_mErrNo = " $line] == 0} {
                set mismatch_num [string range $line [string length "AESL_mErrNo = "] end]
                if {$mismatch_num != 0} {
                    ::AP::printMsg ERR COSIM 403 COSIM_403_986 ${mismatch_num}
                    break
                }
            }
        }
    }
    if {$ret || $err != ""} {
        if { [lindex $::errorCode 0] eq "CHILDSTATUS"} {
            set status [lindex $::errorCode 2]
            if {$status != ""} {
                ::AP::printMsg ERR COSIM 404 COSIM_404_987 $status
            } else {
                ::AP::printMsg ERR COSIM 405 COSIM_405_988
            }
        } else {
            ::AP::printMsg ERR COSIM 405 COSIM_405_989
        }
    }
    if {[file exists $logfile]} {
        set cmdret [catch {eval exec "grep \"Error:\" $logfile"} err]
        file delete -force $logfile
        if {$cmdret == 0} {
            ::AP::printMsg ERR COSIM 405 COSIM_405_990
        }
    }
	if {$::AESL_AUTOSIM::gDebug == 1} {
		puts stdout "[debug_prompt arg check_sim.tcl] finish...";
	}
}

proc rtl_sim_check {} {
	if {$::AESL_AUTOSIM::gDebug == 1} {
		puts stdout "[debug_prompt arg check_sim.tcl] start...";
	}
    set errfile "err.log"
    if {[file exists $errfile] && [file size $errfile] != 0} {
        set fl [open $errfile r]
        set unmatch_num 0
        while {[gets $fl line] >= 0} {
            if {[string first "unmatched" $line] != -1} {
                set unmatch_num [expr $unmatch_num + 1]
            }
        }
        if {$unmatch_num != 0} {
            ::AP::printMsg ERR COSIM 406 COSIM_406_991 ${unmatch_num}
        }
    }
    if {[file exists ".aesl_error"]} {
        set errfl [open ".aesl_error" r]
        gets $errfl line
        if {$line != 0} {
            ::AP::printMsg ERR COSIM 407 COSIM_407_992 $line
        }
    }
    if {[file exists ".exit.err"]} {
        ::AP::printMsg ERR COSIM 405 COSIM_405_993
    }
	if {$::AESL_AUTOSIM::gDebug == 1} {
		puts stdout "[debug_prompt arg check_sim.tcl] finish...";
	}
}

proc check_tvin_file {} {
	if {$::AESL_AUTOSIM::gDebug == 1} {
		puts stdout "[debug_prompt arg check_sim.tcl] start...";
	}
    set rtlfilelist {
         "c.pkt_fwd.autotvin_inStrm_V_data_V.dat"
         "c.pkt_fwd.autotvin_inStrm_V_keep_V.dat"
         "c.pkt_fwd.autotvin_inStrm_V_strb_V.dat"
         "c.pkt_fwd.autotvin_inStrm_V_last_V.dat"
         "c.pkt_fwd.autotvin_outStrm_V_data_V.dat"
         "c.pkt_fwd.autotvin_outStrm_V_keep_V.dat"
         "c.pkt_fwd.autotvin_outStrm_V_strb_V.dat"
         "c.pkt_fwd.autotvin_outStrm_V_last_V.dat"
         "c.pkt_fwd.autotvout_latch_0.dat"
         "c.pkt_fwd.autotvout_latch_1.dat"
         "c.pkt_fwd.autotvout_latch_2.dat"
         "c.pkt_fwd.autotvout_latch_3.dat"
         "c.pkt_fwd.autotvout_latch_4.dat"
         "c.pkt_fwd.autotvout_latch_5.dat"
         "c.pkt_fwd.autotvout_latch_6.dat"
         "c.pkt_fwd.autotvout_latch_7.dat"
         "c.pkt_fwd.autotvout_latch_8.dat"
         "c.pkt_fwd.autotvout_latch_9.dat"
         "c.pkt_fwd.autotvout_latch_10.dat"
         "c.pkt_fwd.autotvout_latch_11.dat"
         "c.pkt_fwd.autotvout_latch_12.dat"
         "c.pkt_fwd.autotvout_latch_13.dat"
         "c.pkt_fwd.autotvout_latch_14.dat"
         "c.pkt_fwd.autotvout_latch_15.dat"
         "c.pkt_fwd.autotvout_outStrm_V_data_V.dat"
         "c.pkt_fwd.autotvout_outStrm_V_keep_V.dat"
         "c.pkt_fwd.autotvout_outStrm_V_strb_V.dat"
         "c.pkt_fwd.autotvout_outStrm_V_last_V.dat"
    }
    foreach rtlfile $rtlfilelist {
        if {[file isfile $rtlfile]} {
        } else {
            ::AP::printMsg ERR COSIM 320 COSIM_320_994
            return 1
        }
        set ret [catch {eval exec "grep /runtime $rtlfile"} err]
        if { $ret } {
            ::AP::printMsg ERR COSIM 320 COSIM_320_995
            return 1
        }
    }
	if {$::AESL_AUTOSIM::gDebug == 1} {
		puts stdout "[debug_prompt arg check_sim.tcl] finish...";
	}
    return 0
}

proc check_tvout_file {} {
	if {$::AESL_AUTOSIM::gDebug == 1} {
		puts stdout "[debug_prompt arg check_sim.tcl] start...";
	}
    set rtlfilelist {
         "rtl.pkt_fwd.autotvout_latch_0.dat"
         "rtl.pkt_fwd.autotvout_latch_1.dat"
         "rtl.pkt_fwd.autotvout_latch_2.dat"
         "rtl.pkt_fwd.autotvout_latch_3.dat"
         "rtl.pkt_fwd.autotvout_latch_4.dat"
         "rtl.pkt_fwd.autotvout_latch_5.dat"
         "rtl.pkt_fwd.autotvout_latch_6.dat"
         "rtl.pkt_fwd.autotvout_latch_7.dat"
         "rtl.pkt_fwd.autotvout_latch_8.dat"
         "rtl.pkt_fwd.autotvout_latch_9.dat"
         "rtl.pkt_fwd.autotvout_latch_10.dat"
         "rtl.pkt_fwd.autotvout_latch_11.dat"
         "rtl.pkt_fwd.autotvout_latch_12.dat"
         "rtl.pkt_fwd.autotvout_latch_13.dat"
         "rtl.pkt_fwd.autotvout_latch_14.dat"
         "rtl.pkt_fwd.autotvout_latch_15.dat"
         "rtl.pkt_fwd.autotvout_outStrm_V_data_V.dat"
         "rtl.pkt_fwd.autotvout_outStrm_V_keep_V.dat"
         "rtl.pkt_fwd.autotvout_outStrm_V_strb_V.dat"
         "rtl.pkt_fwd.autotvout_outStrm_V_last_V.dat"
    }
    foreach rtlfile $rtlfilelist {
        if {[file isfile $rtlfile]} {
        } else {
            ::AP::printMsg ERR COSIM 303 COSIM_303_996
            return 1
        }
        set ret [catch {eval exec "grep /runtime $rtlfile"} err]
        if { $ret } {
            ::AP::printMsg ERR COSIM 303 COSIM_303_997
            return 1
        }
    }
	if {$::AESL_AUTOSIM::gDebug == 1} {
		puts stdout "[debug_prompt arg check_sim.tcl] finish...";
	}
    return 0
}
