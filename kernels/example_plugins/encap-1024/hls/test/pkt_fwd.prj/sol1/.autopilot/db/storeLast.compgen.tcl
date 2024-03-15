# This script segment is generated automatically by AutoPilot

# clear list
if {${::AESL::PGuard_autoexp_gen}} {
    cg_default_interface_gen_dc_begin
    cg_default_interface_gen_bundle_begin
    AESL_LIB_XILADAPTER::native_axis_begin
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 34 \
    name dup3Strm3 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dup3Strm3 \
    op interface \
    ports { dup3Strm3_dout { I 513 vector } dup3Strm3_empty_n { I 1 bit } dup3Strm3_read { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 35 \
    name latch_0 \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_latch_0 \
    op interface \
    ports { latch_0 { O 32 vector } latch_0_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 36 \
    name latch_1 \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_latch_1 \
    op interface \
    ports { latch_1 { O 32 vector } latch_1_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 37 \
    name latch_2 \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_latch_2 \
    op interface \
    ports { latch_2 { O 32 vector } latch_2_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 38 \
    name latch_3 \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_latch_3 \
    op interface \
    ports { latch_3 { O 32 vector } latch_3_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 39 \
    name latch_4 \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_latch_4 \
    op interface \
    ports { latch_4 { O 32 vector } latch_4_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 40 \
    name latch_5 \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_latch_5 \
    op interface \
    ports { latch_5 { O 32 vector } latch_5_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 41 \
    name latch_6 \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_latch_6 \
    op interface \
    ports { latch_6 { O 32 vector } latch_6_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 42 \
    name latch_7 \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_latch_7 \
    op interface \
    ports { latch_7 { O 32 vector } latch_7_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 43 \
    name latch_8 \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_latch_8 \
    op interface \
    ports { latch_8 { O 32 vector } latch_8_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 44 \
    name latch_9 \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_latch_9 \
    op interface \
    ports { latch_9 { O 32 vector } latch_9_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 45 \
    name latch_10 \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_latch_10 \
    op interface \
    ports { latch_10 { O 32 vector } latch_10_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 46 \
    name latch_11 \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_latch_11 \
    op interface \
    ports { latch_11 { O 32 vector } latch_11_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 47 \
    name latch_12 \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_latch_12 \
    op interface \
    ports { latch_12 { O 32 vector } latch_12_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 48 \
    name latch_13 \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_latch_13 \
    op interface \
    ports { latch_13 { O 32 vector } latch_13_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 49 \
    name latch_14 \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_latch_14 \
    op interface \
    ports { latch_14 { O 32 vector } latch_14_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 50 \
    name latch_15 \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_latch_15 \
    op interface \
    ports { latch_15 { O 32 vector } latch_15_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id -1 \
    name ap_ctrl \
    type ap_ctrl \
    reset_level 1 \
    sync_rst true \
    corename ap_ctrl \
    op interface \
    ports { ap_start { I 1 bit } ap_ready { O 1 bit } ap_done { O 1 bit } ap_idle { O 1 bit } ap_continue { I 1 bit } } \
} "
}


# Adapter definition:
set PortName ap_clk
set DataWd 1 
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc cg_default_interface_gen_clock] == "cg_default_interface_gen_clock"} {
eval "cg_default_interface_gen_clock { \
    id -2 \
    name ${PortName} \
    reset_level 1 \
    sync_rst true \
    corename apif_ap_clk \
    data_wd ${DataWd} \
    op interface \
}"
} else {
puts "@W \[IMPL-113\] Cannot find bus interface model in the library. Ignored generation of bus interface for '${PortName}'"
}
}


# Adapter definition:
set PortName ap_rst
set DataWd 1 
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc cg_default_interface_gen_reset] == "cg_default_interface_gen_reset"} {
eval "cg_default_interface_gen_reset { \
    id -3 \
    name ${PortName} \
    reset_level 1 \
    sync_rst true \
    corename apif_ap_rst \
    data_wd ${DataWd} \
    op interface \
}"
} else {
puts "@W \[IMPL-114\] Cannot find bus interface model in the library. Ignored generation of bus interface for '${PortName}'"
}
}



# merge
if {${::AESL::PGuard_autoexp_gen}} {
    cg_default_interface_gen_dc_end
    cg_default_interface_gen_bundle_end
    AESL_LIB_XILADAPTER::native_axis_end
}


# flow_control definition:
set InstName pkt_fwd_flow_control_loop_pipe_U
set CompName pkt_fwd_flow_control_loop_pipe
set name flow_control_loop_pipe
if {${::AESL::PGuard_autocg_gen} && ${::AESL::PGuard_autocg_ipmgen}} {
if {[info proc ::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control] == "::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control"} {
eval "::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control { \
    name ${name} \
    prefix pkt_fwd_ \
}"
} else {
puts "@W \[IMPL-107\] Cannot find ::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control, check your platform lib"
}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $CompName BINDTYPE interface TYPE internal_upc_flow_control INSTNAME $InstName
}


