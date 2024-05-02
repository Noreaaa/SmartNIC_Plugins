# This script segment is generated automatically by AutoPilot

set id 4
set name wrapper_mux_164_128_1_1
set corename simcore_mux
set op mux
set stage_num 1
set din0_width 128
set din0_signed 0
set din1_width 128
set din1_signed 0
set din2_width 128
set din2_signed 0
set din3_width 128
set din3_signed 0
set din4_width 128
set din4_signed 0
set din5_width 128
set din5_signed 0
set din6_width 128
set din6_signed 0
set din7_width 128
set din7_signed 0
set din8_width 128
set din8_signed 0
set din9_width 128
set din9_signed 0
set din10_width 128
set din10_signed 0
set din11_width 128
set din11_signed 0
set din12_width 128
set din12_signed 0
set din13_width 128
set din13_signed 0
set din14_width 128
set din14_signed 0
set din15_width 128
set din15_signed 0
set din16_width 4
set din16_signed 0
set dout_width 128
if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $name BINDTYPE {op} TYPE {mux} IMPL {auto} LATENCY 0 ALLOW_PRAGMA 1
}


set op mux
set corename Multiplexer
if {${::AESL::PGuard_autocg_gen} && ${::AESL::PGuard_autocg_ipmgen}} {
if {[info proc ::AESL_LIB_VIRTEX::xil_gen_pipemux] == "::AESL_LIB_VIRTEX::xil_gen_pipemux"} {
eval "::AESL_LIB_VIRTEX::xil_gen_pipemux { \
    id ${id} \
    name ${name} \
    corename ${corename} \
    op ${op} \
    reset_level 1 \
    sync_rst true \
    stage_num ${stage_num} \
    din0_width ${din0_width} \
    din0_signed ${din0_signed} \
    din1_width ${din1_width} \
    din1_signed ${din1_signed} \
    din2_width ${din2_width} \
    din2_signed ${din2_signed} \
    din3_width ${din3_width} \
    din3_signed ${din3_signed} \
    din4_width ${din4_width} \
    din4_signed ${din4_signed} \
    din5_width ${din5_width} \
    din5_signed ${din5_signed} \
    din6_width ${din6_width} \
    din6_signed ${din6_signed} \
    din7_width ${din7_width} \
    din7_signed ${din7_signed} \
    din8_width ${din8_width} \
    din8_signed ${din8_signed} \
    din9_width ${din9_width} \
    din9_signed ${din9_signed} \
    din10_width ${din10_width} \
    din10_signed ${din10_signed} \
    din11_width ${din11_width} \
    din11_signed ${din11_signed} \
    din12_width ${din12_width} \
    din12_signed ${din12_signed} \
    din13_width ${din13_width} \
    din13_signed ${din13_signed} \
    din14_width ${din14_width} \
    din14_signed ${din14_signed} \
    din15_width ${din15_width} \
    din15_signed ${din15_signed} \
    din16_width ${din16_width} \
    din16_signed ${din16_signed} \
    dout_width ${dout_width} \
}"
} else {
puts "@W \[IMPL-101\] Cannot find ::AESL_LIB_VIRTEX::xil_gen_pipemux, check your platform lib"
}
}


# Memory (RAM/ROM)  definition:
set ID 6
set hasByteEnable 0
set MemName wrapper_process_r_cipher_0_0
set CoreName ap_simcore_mem
set PortList { 1 1 }
set DataWd 16
set AddrRange 256
set AddrWd 8
set impl_style distributed
set TrueReset 0
set IsROM 1
set ROMData { "0000000000000000" "0000001100000010" "0000011000000100" "0000010100000110" "0000110000001000" "0000111100001010" "0000101000001100" "0000100100001110" "0001100000010000" "0001101100010010" "0001111000010100" "0001110100010110" "0001010000011000" "0001011100011010" "0001001000011100" "0001000100011110" "0011000000100000" "0011001100100010" "0011011000100100" "0011010100100110" "0011110000101000" "0011111100101010" "0011101000101100" "0011100100101110" "0010100000110000" "0010101100110010" "0010111000110100" "0010110100110110" "0010010000111000" "0010011100111010" "0010001000111100" "0010000100111110" "0110000001000000" "0110001101000010" "0110011001000100" "0110010101000110" "0110110001001000" "0110111101001010" "0110101001001100" "0110100101001110" "0111100001010000" "0111101101010010" "0111111001010100" "0111110101010110" "0111010001011000" "0111011101011010" "0111001001011100" "0111000101011110" "0101000001100000" "0101001101100010" "0101011001100100" "0101010101100110" "0101110001101000" "0101111101101010" "0101101001101100" "0101100101101110" "0100100001110000" "0100101101110010" "0100111001110100" "0100110101110110" "0100010001111000" "0100011101111010" "0100001001111100" "0100000101111110" "1100000010000000" "1100001110000010" "1100011010000100" "1100010110000110" "1100110010001000" "1100111110001010" "1100101010001100" "1100100110001110" "1101100010010000" "1101101110010010" "1101111010010100" "1101110110010110" "1101010010011000" "1101011110011010" "1101001010011100" "1101000110011110" "1111000010100000" "1111001110100010" "1111011010100100" "1111010110100110" "1111110010101000" "1111111110101010" "1111101010101100" "1111100110101110" "1110100010110000" "1110101110110010" "1110111010110100" "1110110110110110" "1110010010111000" "1110011110111010" "1110001010111100" "1110000110111110" "1010000011000000" "1010001111000010" "1010011011000100" "1010010111000110" "1010110011001000" "1010111111001010" "1010101011001100" "1010100111001110" "1011100011010000" "1011101111010010" "1011111011010100" "1011110111010110" "1011010011011000" "1011011111011010" "1011001011011100" "1011000111011110" "1001000011100000" "1001001111100010" "1001011011100100" "1001010111100110" "1001110011101000" "1001111111101010" "1001101011101100" "1001100111101110" "1000100011110000" "1000101111110010" "1000111011110100" "1000110111110110" "1000010011111000" "1000011111111010" "1000001011111100" "1000000111111110" "1001101100011011" "1001100000011001" "1001110100011111" "1001111000011101" "1001011100010011" "1001010000010001" "1001000100010111" "1001001000010101" "1000001100001011" "1000000000001001" "1000010100001111" "1000011000001101" "1000111100000011" "1000110000000001" "1000100100000111" "1000101000000101" "1010101100111011" "1010100000111001" "1010110100111111" "1010111000111101" "1010011100110011" "1010010000110001" "1010000100110111" "1010001000110101" "1011001100101011" "1011000000101001" "1011010100101111" "1011011000101101" "1011111100100011" "1011110000100001" "1011100100100111" "1011101000100101" "1111101101011011" "1111100001011001" "1111110101011111" "1111111001011101" "1111011101010011" "1111010001010001" "1111000101010111" "1111001001010101" "1110001101001011" "1110000001001001" "1110010101001111" "1110011001001101" "1110111101000011" "1110110001000001" "1110100101000111" "1110101001000101" "1100101101111011" "1100100001111001" "1100110101111111" "1100111001111101" "1100011101110011" "1100010001110001" "1100000101110111" "1100001001110101" "1101001101101011" "1101000001101001" "1101010101101111" "1101011001101101" "1101111101100011" "1101110001100001" "1101100101100111" "1101101001100101" "0101101110011011" "0101100010011001" "0101110110011111" "0101111010011101" "0101011110010011" "0101010010010001" "0101000110010111" "0101001010010101" "0100001110001011" "0100000010001001" "0100010110001111" "0100011010001101" "0100111110000011" "0100110010000001" "0100100110000111" "0100101010000101" "0110101110111011" "0110100010111001" "0110110110111111" "0110111010111101" "0110011110110011" "0110010010110001" "0110000110110111" "0110001010110101" "0111001110101011" "0111000010101001" "0111010110101111" "0111011010101101" "0111111110100011" "0111110010100001" "0111100110100111" "0111101010100101" "0011101111011011" "0011100011011001" "0011110111011111" "0011111011011101" "0011011111010011" "0011010011010001" "0011000111010111" "0011001011010101" "0010001111001011" "0010000011001001" "0010010111001111" "0010011011001101" "0010111111000011" "0010110011000001" "0010100111000111" "0010101011000101" "0000101111111011" "0000100011111001" "0000110111111111" "0000111011111101" "0000011111110011" "0000010011110001" "0000000111110111" "0000001011110101" "0001001111101011" "0001000011101001" "0001010111101111" "0001011011101101" "0001111111100011" "0001110011100001" "0001100111100111" "0001101011100101" }
set HasInitializer 1
set Initializer $ROMData
set NumOfStage 2
set DelayBudget 0.641
set ClkPeriod 2.5
if {${::AESL::PGuard_simmodel_gen}} {
if {[info proc ap_gen_simcore_mem] == "ap_gen_simcore_mem"} {
    eval "ap_gen_simcore_mem { \
    id ${ID} \
    name ${MemName} \
    corename ${CoreName}  \
    op mem  \
    hasByteEnable ${hasByteEnable} \
    reset_level 1 \
    sync_rst true \
    stage_num ${NumOfStage}  \
    port_num 2 \
    port_list \{${PortList}\} \
    data_wd ${DataWd} \
    addr_wd ${AddrWd} \
    addr_range ${AddrRange} \
    style ${impl_style} \
    true_reset ${TrueReset} \
    delay_budget ${DelayBudget} \
    clk_period ${ClkPeriod} \
    HasInitializer ${HasInitializer} \
    rom_data \{${ROMData}\} \
 } "
} else {
    puts "@W \[IMPL-102\] Cannot find ap_gen_simcore_mem, check your platform lib"
}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $MemName BINDTYPE {storage} TYPE {rom_np} IMPL {lutram} LATENCY 2 ALLOW_PRAGMA 1
}


set CoreName ROM_nP_LUTRAM
if {${::AESL::PGuard_autocg_gen} && ${::AESL::PGuard_autocg_ipmgen}} {
if {[info proc ::AESL_LIB_VIRTEX::xil_gen_ROM] == "::AESL_LIB_VIRTEX::xil_gen_ROM"} {
    eval "::AESL_LIB_VIRTEX::xil_gen_ROM { \
    id ${ID} \
    name ${MemName} \
    corename ${CoreName}  \
    op mem  \
    hasByteEnable ${hasByteEnable} \
    reset_level 1 \
    sync_rst true \
    stage_num ${NumOfStage}  \
    port_num 2 \
    port_list \{${PortList}\} \
    data_wd ${DataWd} \
    addr_wd ${AddrWd} \
    addr_range ${AddrRange} \
    style ${impl_style} \
    true_reset ${TrueReset} \
    delay_budget ${DelayBudget} \
    clk_period ${ClkPeriod} \
    HasInitializer ${HasInitializer} \
    rom_data \{${ROMData}\} \
 } "
  } else {
    puts "@W \[IMPL-104\] Cannot find ::AESL_LIB_VIRTEX::xil_gen_ROM, check your platform lib"
  }
}


# clear list
if {${::AESL::PGuard_autoexp_gen}} {
    cg_default_interface_gen_dc_begin
    cg_default_interface_gen_bundle_begin
    AESL_LIB_XILADAPTER::native_axis_begin
}

# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 19 \
    name cipher_0_1 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename cipher_0_1 \
    op interface \
    ports { cipher_0_1_address0 { O 8 vector } cipher_0_1_ce0 { O 1 bit } cipher_0_1_q0 { I 8 vector } cipher_0_1_address1 { O 8 vector } cipher_0_1_ce1 { O 1 bit } cipher_0_1_q1 { I 8 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'cipher_0_1'"
}
}


# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 7 \
    name p_read \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read \
    op interface \
    ports { p_read { I 128 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 8 \
    name p_read1 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read1 \
    op interface \
    ports { p_read1 { I 128 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 9 \
    name p_read2 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read2 \
    op interface \
    ports { p_read2 { I 128 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 10 \
    name p_read3 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read3 \
    op interface \
    ports { p_read3 { I 128 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 11 \
    name p_read4 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read4 \
    op interface \
    ports { p_read4 { I 128 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 12 \
    name p_read5 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read5 \
    op interface \
    ports { p_read5 { I 128 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 13 \
    name p_read6 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read6 \
    op interface \
    ports { p_read6 { I 128 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 14 \
    name p_read7 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read7 \
    op interface \
    ports { p_read7 { I 128 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 15 \
    name p_read8 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read8 \
    op interface \
    ports { p_read8 { I 128 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 16 \
    name p_read9 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read9 \
    op interface \
    ports { p_read9 { I 128 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 17 \
    name p_read10 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read10 \
    op interface \
    ports { p_read10 { I 128 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 18 \
    name plaintext \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_plaintext \
    op interface \
    ports { plaintext { I 128 vector } } \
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
    ports { ap_start { I 1 bit } ap_ready { O 1 bit } ap_done { O 1 bit } ap_idle { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id -2 \
    name ap_return \
    type ap_return \
    reset_level 1 \
    sync_rst true \
    corename ap_return \
    op interface \
    ports { ap_return { O 128 vector } } \
} "
}


# Adapter definition:
set PortName ap_clk
set DataWd 1 
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc cg_default_interface_gen_clock] == "cg_default_interface_gen_clock"} {
eval "cg_default_interface_gen_clock { \
    id -3 \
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
    id -4 \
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
set InstName wrapper_flow_control_loop_pipe_sequential_init_U
set CompName wrapper_flow_control_loop_pipe_sequential_init
set name flow_control_loop_pipe_sequential_init
if {${::AESL::PGuard_autocg_gen} && ${::AESL::PGuard_autocg_ipmgen}} {
if {[info proc ::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control] == "::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control"} {
eval "::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control { \
    name ${name} \
    prefix wrapper_ \
}"
} else {
puts "@W \[IMPL-107\] Cannot find ::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control, check your platform lib"
}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $CompName BINDTYPE interface TYPE internal_upc_flow_control INSTNAME $InstName
}


