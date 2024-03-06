
################################################################
# This is a generated script based on design: pfm_dynamic
#
# Though there are limitations about the generated script,
# the main purpose of this utility is to make learning
# IP Integrator Tcl commands easier.
################################################################

namespace eval _tcl {
proc get_script_folder {} {
   set script_path [file normalize [info script]]
   set script_folder [file dirname $script_path]
   return $script_folder
}
}
variable script_folder
set script_folder [_tcl::get_script_folder]

################################################################
# Check if script is running in correct Vivado version.
################################################################
set scripts_vivado_version 2021.1
set current_vivado_version [version -short]

if { [string first $scripts_vivado_version $current_vivado_version] == -1 } {
   puts ""
   catch {common::send_gid_msg -ssname BD::TCL -id 2041 -severity "ERROR" "This script was generated using Vivado <$scripts_vivado_version> and is being run in <$current_vivado_version> of Vivado. Please run the script in Vivado <$scripts_vivado_version> then open the design in Vivado <$current_vivado_version>. Upgrade the design by running \"Tools => Report => Report IP Status...\", then run write_bd_tcl to create an updated script."}

   return 1
}

################################################################
# START
################################################################

# To test this script, run the following commands from Vivado Tcl console:
# source pfm_dynamic_script.tcl

# If there is no project opened, this script will create a
# project, but make sure you do not have an existing project
# <./myproj/project_1.xpr> in the current working folder.

set list_projs [get_projects -quiet]
if { $list_projs eq "" } {
   create_project project_1 myproj -part xcu26-vsva1365-2LV-e
   set_property BOARD_PART xilinx.com:au26z:part0:1.0 [current_project]
}


# CHANGE DESIGN NAME HERE
variable design_name
set design_name pfm_dynamic

# If you do not already have an existing IP Integrator design open,
# you can create a design using the following command:
#    create_bd_design $design_name

# Creating design if needed
set errMsg ""
set nRet 0

set cur_design [current_bd_design -quiet]
set list_cells [get_bd_cells -quiet]

if { ${design_name} eq "" } {
   # USE CASES:
   #    1) Design_name not set

   set errMsg "Please set the variable <design_name> to a non-empty value."
   set nRet 1

} elseif { ${cur_design} ne "" && ${list_cells} eq "" } {
   # USE CASES:
   #    2): Current design opened AND is empty AND names same.
   #    3): Current design opened AND is empty AND names diff; design_name NOT in project.
   #    4): Current design opened AND is empty AND names diff; design_name exists in project.

   if { $cur_design ne $design_name } {
      common::send_gid_msg -ssname BD::TCL -id 2001 -severity "INFO" "Changing value of <design_name> from <$design_name> to <$cur_design> since current design is empty."
      set design_name [get_property NAME $cur_design]
   }
   common::send_gid_msg -ssname BD::TCL -id 2002 -severity "INFO" "Constructing design in IPI design <$cur_design>..."

} elseif { ${cur_design} ne "" && $list_cells ne "" && $cur_design eq $design_name } {
   # USE CASES:
   #    5) Current design opened AND has components AND same names.

   set errMsg "Design <$design_name> already exists in your project, please set the variable <design_name> to another value."
   set nRet 1
} elseif { [get_files -quiet ${design_name}.bd] ne "" } {
   # USE CASES: 
   #    6) Current opened design, has components, but diff names, design_name exists in project.
   #    7) No opened design, design_name exists in project.

   set errMsg "Design <$design_name> already exists in your project, please set the variable <design_name> to another value."
   set nRet 2

} else {
   # USE CASES:
   #    8) No opened design, design_name not in project.
   #    9) Current opened design, has components, but diff names, design_name not in project.

   common::send_gid_msg -ssname BD::TCL -id 2003 -severity "INFO" "Currently there is no design <$design_name> in project, so creating one..."

   create_bd_design -bdsource Vitis $design_name

   common::send_gid_msg -ssname BD::TCL -id 2004 -severity "INFO" "Making design <$design_name> as current_bd_design."
   current_bd_design $design_name

}

common::send_gid_msg -ssname BD::TCL -id 2005 -severity "INFO" "Currently the variable <design_name> is equal to \"$design_name\"."

if { $nRet != 0 } {
   catch {common::send_gid_msg -ssname BD::TCL -id 2006 -severity "ERROR" $errMsg}
   return $nRet
}

##################################################################
# DESIGN PROCs
##################################################################



# Procedure to create entire design; Provide argument to make
# procedure reusable. If parentCell is "", will use root.
proc create_root_design { parentCell } {

  variable script_folder
  variable design_name

  if { $parentCell eq "" } {
     set parentCell [get_bd_cells /]
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj


  # Create interface ports
  set m0_bscan [ create_bd_intf_port -mode Slave -vlnv xilinx.com:interface:bscan_rtl:1.0 m0_bscan ]

  set mae2p_dcm [ create_bd_intf_port -mode Master -vlnv xilinx:interface:dcm_rtl:1.0 -portmaps { \
   dcm_af { physical_name mae2p_dcm_dcm_af direction I } \
   dcm_mdata { physical_name mae2p_dcm_dcm_mdata direction O left 15 right 0 } \
   dcm_meop { physical_name mae2p_dcm_dcm_meop direction O } \
   dcm_msop { physical_name mae2p_dcm_dcm_msop direction O } \
   dcm_mtype { physical_name mae2p_dcm_dcm_mtype direction O left 3 right 0 } \
   dcm_vld { physical_name mae2p_dcm_dcm_vld direction O } \
   } \
  mae2p_dcm ]
  set_property HDL_ATTRIBUTE.LOCKED {true} [get_bd_intf_ports mae2p_dcm]

  set mae2p_icsb [ create_bd_intf_port -mode Slave -vlnv xilinx:interface:icsb_rtl:1.0 -portmaps { \
   icsb_af { physical_name mae2p_icsb_icsb_af direction O left 0 right 0 } \
   icsb_chan { physical_name mae2p_icsb_icsb_chan direction I left 0 right 0 } \
   icsb_data { physical_name mae2p_icsb_icsb_data direction I left 1023 right 0 } \
   icsb_eop { physical_name mae2p_icsb_icsb_eop direction I } \
   icsb_eop_mty { physical_name mae2p_icsb_icsb_eop_mty direction I left 6 right 0 } \
   icsb_err { physical_name mae2p_icsb_icsb_err direction I left 1 right 0 } \
   icsb_sop { physical_name mae2p_icsb_icsb_sop direction I } \
   icsb_vld { physical_name mae2p_icsb_icsb_vld direction I } \
   } \
  mae2p_icsb ]
  set_property HDL_ATTRIBUTE.LOCKED {true} [get_bd_intf_ports mae2p_icsb]

  set p2mae_icsb [ create_bd_intf_port -mode Master -vlnv xilinx:interface:icsb_rtl:1.0 -portmaps { \
   icsb_af { physical_name p2mae_icsb_icsb_af direction I left 0 right 0 } \
   icsb_chan { physical_name p2mae_icsb_icsb_chan direction O left 0 right 0 } \
   icsb_data { physical_name p2mae_icsb_icsb_data direction O left 1023 right 0 } \
   icsb_eop { physical_name p2mae_icsb_icsb_eop direction O } \
   icsb_eop_mty { physical_name p2mae_icsb_icsb_eop_mty direction O left 6 right 0 } \
   icsb_err { physical_name p2mae_icsb_icsb_err direction O left 1 right 0 } \
   icsb_sop { physical_name p2mae_icsb_icsb_sop direction O } \
   icsb_vld { physical_name p2mae_icsb_icsb_vld direction O } \
   } \
  p2mae_icsb ]
  set_property HDL_ATTRIBUTE.LOCKED {true} [get_bd_intf_ports p2mae_icsb]

  set p2mae_rd_notify [ create_bd_intf_port -mode Slave -vlnv xilinx:interface:notify_rtl:1.0 p2mae_rd_notify ]

  set p2mae_wr_notify [ create_bd_intf_port -mode Master -vlnv xilinx:interface:notify_rtl:1.0 -portmaps { \
   notify_msg { physical_name p2mae_wr_notify_notify_msg direction O left 19 right 0 } \
   notify_vld { physical_name p2mae_wr_notify_notify_vld direction O } \
   } \
  p2mae_wr_notify ]
  set_property HDL_ATTRIBUTE.LOCKED {true} [get_bd_intf_ports p2mae_wr_notify]

  set p2vnr_icsb [ create_bd_intf_port -mode Master -vlnv xilinx:interface:icsb_rtl:1.0 -portmaps { \
   icsb_af { physical_name p2vnr_icsb_icsb_af direction I left 1 right 0 } \
   icsb_chan { physical_name p2vnr_icsb_icsb_chan direction O left 0 right 0 } \
   icsb_data { physical_name p2vnr_icsb_icsb_data direction O left 511 right 0 } \
   icsb_eop { physical_name p2vnr_icsb_icsb_eop direction O } \
   icsb_eop_mty { physical_name p2vnr_icsb_icsb_eop_mty direction O left 5 right 0 } \
   icsb_err { physical_name p2vnr_icsb_icsb_err direction O left 1 right 0 } \
   icsb_sop { physical_name p2vnr_icsb_icsb_sop direction O } \
   icsb_vld { physical_name p2vnr_icsb_icsb_vld direction O } \
   } \
  p2vnr_icsb ]
  set_property HDL_ATTRIBUTE.LOCKED {true} [get_bd_intf_ports p2vnr_icsb]

  set p2vnr_rd_notify [ create_bd_intf_port -mode Slave -vlnv xilinx:interface:notify_rtl:1.0 -portmaps { \
   notify_msg { physical_name p2vnr_rd_notify_notify_msg direction I left 5 right 0 } \
   notify_vld { physical_name p2vnr_rd_notify_notify_vld direction I } \
   } \
  p2vnr_rd_notify ]
  set_property HDL_ATTRIBUTE.LOCKED {true} [get_bd_intf_ports p2vnr_rd_notify]

  set p2vnr_wr_notify [ create_bd_intf_port -mode Master -vlnv xilinx:interface:notify_rtl:1.0 p2vnr_wr_notify ]

  set p2vnt_icsb [ create_bd_intf_port -mode Master -vlnv xilinx:interface:icsb_rtl:1.0 -portmaps { \
   icsb_af { physical_name p2vnt_icsb_icsb_af direction I left 0 right 0 } \
   icsb_chan { physical_name p2vnt_icsb_icsb_chan direction O left 0 right 0 } \
   icsb_data { physical_name p2vnt_icsb_icsb_data direction O left 511 right 0 } \
   icsb_eop { physical_name p2vnt_icsb_icsb_eop direction O } \
   icsb_eop_mty { physical_name p2vnt_icsb_icsb_eop_mty direction O left 5 right 0 } \
   icsb_err { physical_name p2vnt_icsb_icsb_err direction O left 1 right 0 } \
   icsb_sop { physical_name p2vnt_icsb_icsb_sop direction O } \
   icsb_vld { physical_name p2vnt_icsb_icsb_vld direction O } \
   } \
  p2vnt_icsb ]
  set_property HDL_ATTRIBUTE.LOCKED {true} [get_bd_intf_ports p2vnt_icsb]

  set p2vnt_rd_notify [ create_bd_intf_port -mode Slave -vlnv xilinx:interface:notify_rtl:1.0 -portmaps { \
   notify_msg { physical_name p2vnt_rd_notify_notify_msg direction I left 5 right 0 } \
   notify_vld { physical_name p2vnt_rd_notify_notify_vld direction I } \
   } \
  p2vnt_rd_notify ]
  set_property HDL_ATTRIBUTE.LOCKED {true} [get_bd_intf_ports p2vnt_rd_notify]

  set p2vnt_wr_notify [ create_bd_intf_port -mode Master -vlnv xilinx:interface:notify_rtl:1.0 -portmaps { \
   notify_msg { physical_name p2vnt_wr_notify_notify_msg direction O left 19 right 0 } \
   notify_vld { physical_name p2vnt_wr_notify_notify_vld direction O } \
   } \
  p2vnt_wr_notify ]
  set_property HDL_ATTRIBUTE.LOCKED {true} [get_bd_intf_ports p2vnt_wr_notify]

  set plugin_cfg_axil [ create_bd_intf_port -mode Slave -vlnv xilinx.com:interface:aximm_rtl:1.0 -portmaps { \
   ARADDR { physical_name plugin_cfg_axil_araddr direction I left 31 right 0 } \
   ARPROT { physical_name plugin_cfg_axil_arprot direction I left 2 right 0 } \
   ARREADY { physical_name plugin_cfg_axil_arready direction O left 0 right 0 } \
   ARVALID { physical_name plugin_cfg_axil_arvalid direction I left 0 right 0 } \
   AWADDR { physical_name plugin_cfg_axil_awaddr direction I left 31 right 0 } \
   AWPROT { physical_name plugin_cfg_axil_awprot direction I left 2 right 0 } \
   AWREADY { physical_name plugin_cfg_axil_awready direction O left 0 right 0 } \
   AWVALID { physical_name plugin_cfg_axil_awvalid direction I left 0 right 0 } \
   BREADY { physical_name plugin_cfg_axil_bready direction I left 0 right 0 } \
   BRESP { physical_name plugin_cfg_axil_bresp direction O left 1 right 0 } \
   BVALID { physical_name plugin_cfg_axil_bvalid direction O left 0 right 0 } \
   RDATA { physical_name plugin_cfg_axil_rdata direction O left 31 right 0 } \
   RREADY { physical_name plugin_cfg_axil_rready direction I left 0 right 0 } \
   RRESP { physical_name plugin_cfg_axil_rresp direction O left 1 right 0 } \
   RVALID { physical_name plugin_cfg_axil_rvalid direction O left 0 right 0 } \
   WDATA { physical_name plugin_cfg_axil_wdata direction I left 31 right 0 } \
   WREADY { physical_name plugin_cfg_axil_wready direction O left 0 right 0 } \
   WSTRB { physical_name plugin_cfg_axil_wstrb direction I left 3 right 0 } \
   WVALID { physical_name plugin_cfg_axil_wvalid direction I left 0 right 0 } \
   } \
  plugin_cfg_axil ]
  set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.ARUSER_WIDTH {0} \
   CONFIG.AWUSER_WIDTH {0} \
   CONFIG.BUSER_WIDTH {0} \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.FREQ_HZ {50000000} \
   CONFIG.HAS_BRESP {1} \
   CONFIG.HAS_BURST {0} \
   CONFIG.HAS_CACHE {0} \
   CONFIG.HAS_LOCK {0} \
   CONFIG.HAS_PROT {1} \
   CONFIG.HAS_QOS {0} \
   CONFIG.HAS_REGION {0} \
   CONFIG.HAS_RRESP {1} \
   CONFIG.HAS_WSTRB {1} \
   CONFIG.ID_WIDTH {0} \
   CONFIG.INSERT_VIP {0} \
   CONFIG.MAX_BURST_LENGTH {1} \
   CONFIG.NUM_READ_OUTSTANDING {1} \
   CONFIG.NUM_READ_THREADS {1} \
   CONFIG.NUM_WRITE_OUTSTANDING {1} \
   CONFIG.NUM_WRITE_THREADS {1} \
   CONFIG.PROTOCOL {AXI4LITE} \
   CONFIG.READ_WRITE_MODE {READ_WRITE} \
   CONFIG.RUSER_BITS_PER_BYTE {0} \
   CONFIG.RUSER_WIDTH {0} \
   CONFIG.SUPPORTS_NARROW_BURST {0} \
   CONFIG.WUSER_BITS_PER_BYTE {0} \
   CONFIG.WUSER_WIDTH {0} \
   ] $plugin_cfg_axil
  set_property HDL_ATTRIBUTE.LOCKED {true} [get_bd_intf_ports plugin_cfg_axil]
  set_property APERTURES {{0xFF00_0000 4G}} [get_bd_intf_ports plugin_cfg_axil]

  set shell_ddr_M00_AXI [ create_bd_intf_port -mode Master -vlnv xilinx.com:interface:aximm_rtl:1.0 -portmaps { \
   ARADDR { physical_name shell_ddr_M00_AXI_araddr direction O left 31 right 0 } \
   ARBURST { physical_name shell_ddr_M00_AXI_arburst direction O left 1 right 0 } \
   ARCACHE { physical_name shell_ddr_M00_AXI_arcache direction O left 3 right 0 } \
   ARLEN { physical_name shell_ddr_M00_AXI_arlen direction O left 7 right 0 } \
   ARLOCK { physical_name shell_ddr_M00_AXI_arlock direction O left 0 right 0 } \
   ARPROT { physical_name shell_ddr_M00_AXI_arprot direction O left 2 right 0 } \
   ARQOS { physical_name shell_ddr_M00_AXI_arqos direction O left 3 right 0 } \
   ARREADY { physical_name shell_ddr_M00_AXI_arready direction I } \
   ARREGION { physical_name shell_ddr_M00_AXI_arregion direction O left 3 right 0 } \
   ARSIZE { physical_name shell_ddr_M00_AXI_arsize direction O left 2 right 0 } \
   ARVALID { physical_name shell_ddr_M00_AXI_arvalid direction O } \
   AWADDR { physical_name shell_ddr_M00_AXI_awaddr direction O left 31 right 0 } \
   AWBURST { physical_name shell_ddr_M00_AXI_awburst direction O left 1 right 0 } \
   AWCACHE { physical_name shell_ddr_M00_AXI_awcache direction O left 3 right 0 } \
   AWLEN { physical_name shell_ddr_M00_AXI_awlen direction O left 7 right 0 } \
   AWLOCK { physical_name shell_ddr_M00_AXI_awlock direction O left 0 right 0 } \
   AWPROT { physical_name shell_ddr_M00_AXI_awprot direction O left 2 right 0 } \
   AWQOS { physical_name shell_ddr_M00_AXI_awqos direction O left 3 right 0 } \
   AWREADY { physical_name shell_ddr_M00_AXI_awready direction I } \
   AWREGION { physical_name shell_ddr_M00_AXI_awregion direction O left 3 right 0 } \
   AWSIZE { physical_name shell_ddr_M00_AXI_awsize direction O left 2 right 0 } \
   AWVALID { physical_name shell_ddr_M00_AXI_awvalid direction O } \
   BREADY { physical_name shell_ddr_M00_AXI_bready direction O } \
   BRESP { physical_name shell_ddr_M00_AXI_bresp direction I left 1 right 0 } \
   BVALID { physical_name shell_ddr_M00_AXI_bvalid direction I } \
   RDATA { physical_name shell_ddr_M00_AXI_rdata direction I left 511 right 0 } \
   RLAST { physical_name shell_ddr_M00_AXI_rlast direction I } \
   RREADY { physical_name shell_ddr_M00_AXI_rready direction O } \
   RRESP { physical_name shell_ddr_M00_AXI_rresp direction I left 1 right 0 } \
   RVALID { physical_name shell_ddr_M00_AXI_rvalid direction I } \
   WDATA { physical_name shell_ddr_M00_AXI_wdata direction O left 511 right 0 } \
   WLAST { physical_name shell_ddr_M00_AXI_wlast direction O } \
   WREADY { physical_name shell_ddr_M00_AXI_wready direction I } \
   WSTRB { physical_name shell_ddr_M00_AXI_wstrb direction O left 63 right 0 } \
   WVALID { physical_name shell_ddr_M00_AXI_wvalid direction O } \
   } \
  shell_ddr_M00_AXI ]
  set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {512} \
   CONFIG.FREQ_HZ {300000000} \
   CONFIG.HAS_BRESP {1} \
   CONFIG.HAS_BURST {1} \
   CONFIG.HAS_CACHE {1} \
   CONFIG.HAS_LOCK {1} \
   CONFIG.HAS_PROT {1} \
   CONFIG.HAS_QOS {1} \
   CONFIG.HAS_REGION {1} \
   CONFIG.HAS_RRESP {1} \
   CONFIG.HAS_WSTRB {1} \
   CONFIG.INSERT_VIP {0} \
   CONFIG.NUM_READ_OUTSTANDING {2} \
   CONFIG.NUM_WRITE_OUTSTANDING {2} \
   CONFIG.PROTOCOL {AXI4} \
   CONFIG.READ_WRITE_MODE {READ_WRITE} \
   ] $shell_ddr_M00_AXI
  set_property HDL_ATTRIBUTE.LOCKED {true} [get_bd_intf_ports shell_ddr_M00_AXI]

  set vnr2p_dcm [ create_bd_intf_port -mode Master -vlnv xilinx:interface:dcm_rtl:1.0 -portmaps { \
   dcm_af { physical_name vnr2p_dcm_dcm_af direction I } \
   dcm_mdata { physical_name vnr2p_dcm_dcm_mdata direction O left 15 right 0 } \
   dcm_meop { physical_name vnr2p_dcm_dcm_meop direction O } \
   dcm_msop { physical_name vnr2p_dcm_dcm_msop direction O } \
   dcm_mtype { physical_name vnr2p_dcm_dcm_mtype direction O left 3 right 0 } \
   dcm_vld { physical_name vnr2p_dcm_dcm_vld direction O } \
   } \
  vnr2p_dcm ]
  set_property HDL_ATTRIBUTE.LOCKED {true} [get_bd_intf_ports vnr2p_dcm]

  set vnr2p_icsb [ create_bd_intf_port -mode Slave -vlnv xilinx:interface:icsb_rtl:1.0 -portmaps { \
   icsb_af { physical_name vnr2p_icsb_icsb_af direction O left 0 right 0 } \
   icsb_chan { physical_name vnr2p_icsb_icsb_chan direction I left 0 right 0 } \
   icsb_data { physical_name vnr2p_icsb_icsb_data direction I left 511 right 0 } \
   icsb_eop { physical_name vnr2p_icsb_icsb_eop direction I } \
   icsb_eop_mty { physical_name vnr2p_icsb_icsb_eop_mty direction I left 5 right 0 } \
   icsb_err { physical_name vnr2p_icsb_icsb_err direction I left 1 right 0 } \
   icsb_sop { physical_name vnr2p_icsb_icsb_sop direction I } \
   icsb_vld { physical_name vnr2p_icsb_icsb_vld direction I } \
   } \
  vnr2p_icsb ]
  set_property HDL_ATTRIBUTE.LOCKED {true} [get_bd_intf_ports vnr2p_icsb]

  set vnt2p_dcm [ create_bd_intf_port -mode Master -vlnv xilinx:interface:dcm_rtl:1.0 -portmaps { \
   dcm_af { physical_name vnt2p_dcm_dcm_af direction I } \
   dcm_mdata { physical_name vnt2p_dcm_dcm_mdata direction O left 15 right 0 } \
   dcm_meop { physical_name vnt2p_dcm_dcm_meop direction O } \
   dcm_msop { physical_name vnt2p_dcm_dcm_msop direction O } \
   dcm_mtype { physical_name vnt2p_dcm_dcm_mtype direction O left 3 right 0 } \
   dcm_vld { physical_name vnt2p_dcm_dcm_vld direction O } \
   } \
  vnt2p_dcm ]
  set_property HDL_ATTRIBUTE.LOCKED {true} [get_bd_intf_ports vnt2p_dcm]

  set vnt2p_icsb [ create_bd_intf_port -mode Slave -vlnv xilinx:interface:icsb_rtl:1.0 -portmaps { \
   icsb_af { physical_name vnt2p_icsb_icsb_af direction O left 0 right 0 } \
   icsb_chan { physical_name vnt2p_icsb_icsb_chan direction I left 0 right 0 } \
   icsb_data { physical_name vnt2p_icsb_icsb_data direction I left 511 right 0 } \
   icsb_eop { physical_name vnt2p_icsb_icsb_eop direction I } \
   icsb_eop_mty { physical_name vnt2p_icsb_icsb_eop_mty direction I left 5 right 0 } \
   icsb_err { physical_name vnt2p_icsb_icsb_err direction I left 1 right 0 } \
   icsb_sop { physical_name vnt2p_icsb_icsb_sop direction I } \
   icsb_vld { physical_name vnt2p_icsb_icsb_vld direction I } \
   } \
  vnt2p_icsb ]
  set_property HDL_ATTRIBUTE.LOCKED {true} [get_bd_intf_ports vnt2p_icsb]


  # Create ports
  set axil_clk_locked [ create_bd_port -dir I axil_clk_locked ]
  set clkwiz_kernel_clk_out1 [ create_bd_port -dir I -type clk -freq_hz 250000000 clkwiz_kernel_clk_out1 ]
  set ddr0_clk [ create_bd_port -dir I -type clk -freq_hz 300000000 ddr0_clk ]
  set_property -dict [ list \
   CONFIG.ASSOCIATED_BUSIF {shell_ddr_M00_AXI} \
 ] $ddr0_clk
  set ddr0_resetn [ create_bd_port -dir I -type rst ddr0_resetn ]
  set plugin_axil_aclk [ create_bd_port -dir I -type clk -freq_hz 50000000 plugin_axil_aclk ]
  set_property -dict [ list \
   CONFIG.ASSOCIATED_BUSIF {plugin_cfg_axil} \
 ] $plugin_axil_aclk
  set plugin_clk_locked [ create_bd_port -dir I plugin_clk_locked ]
  set plugin_fw_intr [ create_bd_port -dir O plugin_fw_intr ]
  set reset_kernel_pr [ create_bd_port -dir I -type rst reset_kernel_pr ]
  set shell_ddr_reverse_fw_intr [ create_bd_port -dir O shell_ddr_reverse_fw_intr ]
  set slice_clk [ create_bd_port -dir I -type clk -freq_hz 250000000.0 slice_clk ]
  set_property -dict [ list \
   CONFIG.ASSOCIATED_RESET {slice_clk_locked} \
 ] $slice_clk
  set slice_clk_locked [ create_bd_port -dir I -type rst slice_clk_locked ]
  set softhub_rst_n [ create_bd_port -dir I -type rst softhub_rst_n ]

  # Create instance: axi_clock_converter_0, and set properties
  set axi_clock_converter_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_clock_converter:2.1 axi_clock_converter_0 ]
  set_property -dict [ list \
   CONFIG.DATA_WIDTH {512} \
 ] $axi_clock_converter_0

  # Create instance: axi_interconnect_0, and set properties
  set axi_interconnect_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_interconnect:2.1 axi_interconnect_0 ]
  set_property -dict [ list \
   CONFIG.M01_HAS_REGSLICE {1} \
   CONFIG.M02_HAS_REGSLICE {1} \
   CONFIG.NUM_MI {3} \
   CONFIG.NUM_SI {1} \
 ] $axi_interconnect_0

  # Create instance: axi_vip_2, and set properties
  set axi_vip_2 [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_vip:1.1 axi_vip_2 ]
  set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.INTERFACE_MODE {SLAVE} \
   CONFIG.PROTOCOL {AXI4LITE} \
   CONFIG.READ_WRITE_MODE {READ_WRITE} \
 ] $axi_vip_2

  # Create instance: axil_intc, and set properties
  set axil_intc [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_interconnect:2.1 axil_intc ]
  set_property -dict [ list \
   CONFIG.NUM_MI {9} \
 ] $axil_intc

  # Create instance: aximm_master_0, and set properties
  set aximm_master_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:aximm_master:1.0 aximm_master_0 ]
  set_property -dict [ list \
   CONFIG.C_ARADDR_WIDTH {32} \
   CONFIG.C_ARLEN_WIDTH {8} \
   CONFIG.C_ARUSER_WIDTH {1} \
   CONFIG.C_AWADDR_WIDTH {32} \
   CONFIG.C_HAS_ARID {0} \
   CONFIG.C_HAS_ARUSER {0} \
   CONFIG.C_HAS_AWID {0} \
   CONFIG.C_HAS_AWUSER {0} \
   CONFIG.C_HAS_BID {0} \
   CONFIG.C_HAS_RID {0} \
   CONFIG.C_HAS_RUSER {0} \
   CONFIG.C_HAS_WID {0} \
   CONFIG.C_HAS_WUSER {0} \
   CONFIG.C_RDATA_WIDTH {512} \
   CONFIG.C_WDATA_WIDTH {512} \
 ] $aximm_master_0

  # Create instance: debug_hub, and set properties
  set debug_hub [ create_bd_cell -type ip -vlnv xilinx.com:ip:debug_bridge:3.0 debug_hub ]
  set_property -dict [ list \
   CONFIG.C_DESIGN_TYPE {1} \
 ] $debug_hub

  # Create instance: dummy_ila, and set properties
  set dummy_ila [ create_bd_cell -type ip -vlnv xilinx.com:ip:ila:6.2 dummy_ila ]
  set_property -dict [ list \
   CONFIG.C_ENABLE_ILA_AXI_MON {false} \
   CONFIG.C_MONITOR_TYPE {Native} \
   CONFIG.C_NUM_OF_PROBES {1} \
 ] $dummy_ila

  # Create instance: mae2p, and set properties
  set mae2p [ create_bd_cell -type ip -vlnv xilinx.com:user:softhub_egress:1.0 mae2p ]
  set_property -dict [ list \
   CONFIG.C_CREDIT_UNITS {1024} \
   CONFIG.C_EN {true} \
   CONFIG.C_FIFO_DEPTH {256} \
   CONFIG.C_SLICE_DATA_W {1024} \
 ] $mae2p

  # Create instance: memory_subsystem, and set properties
  set memory_subsystem [ create_bd_cell -type ip -vlnv xilinx.com:ip:sdx_memory_subsystem:1.0 memory_subsystem ]
  set_property -dict [ list \
   CONFIG.ADVANCED_PROPERTIES {resource_access_constraints { S00_AXI {PLRAM_MEM00 M00_AXI_MEM00} }\
resource_map_replication { S00_AXI {} } plram_specifications { { SIZE 128K\
AXI_DATA_WIDTH 512 SLR_ASSIGNMENT SLR0 } } __temp_dsa_info {\
excluded_board_components { xilinx.com:au26z:ddr4_c0:1.0\
xilinx.com:au26z:ddr4_c1:1.0} axi_passthrough { xilinx.com:au26z:ddr4_c0:1.0 {\
offset 0xC0000000 range 1G slr SLR0 } } } minimal_initial_configuration true}\
   CONFIG.NUM_CLKS {1} \
   CONFIG.NUM_SI {1} \
 ] $memory_subsystem

  # Create instance: p2mae, and set properties
  set p2mae [ create_bd_cell -type ip -vlnv xilinx.com:user:softhub_ingress:1.0 p2mae ]
  set_property -dict [ list \
   CONFIG.C_EN {true} \
   CONFIG.C_FIFO_DEPTH {256} \
   CONFIG.C_ICSB_ROUTE {false} \
   CONFIG.C_SLICE_DATA_W {1024} \
 ] $p2mae

  # Create instance: p2vnr, and set properties
  set p2vnr [ create_bd_cell -type ip -vlnv xilinx.com:user:softhub_ingress:1.0 p2vnr ]
  set_property -dict [ list \
   CONFIG.C_EN {true} \
   CONFIG.C_FIFO_DEPTH {256} \
   CONFIG.C_ICSB_ROUTE {true} \
 ] $p2vnr

  # Create instance: p2vnt, and set properties
  set p2vnt [ create_bd_cell -type ip -vlnv xilinx.com:user:softhub_ingress:1.0 p2vnt ]
  set_property -dict [ list \
   CONFIG.C_EN {false} \
   CONFIG.C_FIFO_DEPTH {256} \
   CONFIG.C_ICSB_ROUTE {false} \
 ] $p2vnt

  # Create instance: plugin_firewall, and set properties
  set plugin_firewall [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_firewall:1.1 plugin_firewall ]

  # Create instance: psreset_gate_pr_axil, and set properties
  set psreset_gate_pr_axil [ create_bd_cell -type ip -vlnv xilinx.com:ip:proc_sys_reset:5.0 psreset_gate_pr_axil ]
  set_property -dict [ list \
   CONFIG.C_AUX_RESET_HIGH {0} \
   CONFIG.C_AUX_RST_WIDTH {1} \
   CONFIG.C_EXT_RST_WIDTH {1} \
 ] $psreset_gate_pr_axil

  # Create instance: psreset_gate_pr_kernel, and set properties
  set psreset_gate_pr_kernel [ create_bd_cell -type ip -vlnv xilinx.com:ip:proc_sys_reset:5.0 psreset_gate_pr_kernel ]
  set_property -dict [ list \
   CONFIG.C_AUX_RESET_HIGH {0} \
   CONFIG.C_AUX_RST_WIDTH {1} \
   CONFIG.C_EXT_RST_WIDTH {1} \
 ] $psreset_gate_pr_kernel

  # Create instance: psreset_gate_pr_shell_ddr, and set properties
  set psreset_gate_pr_shell_ddr [ create_bd_cell -type ip -vlnv xilinx.com:ip:proc_sys_reset:5.0 psreset_gate_pr_shell_ddr ]
  set_property -dict [ list \
   CONFIG.C_AUX_RESET_HIGH {0} \
   CONFIG.C_AUX_RST_WIDTH {1} \
   CONFIG.C_EXT_RST_WIDTH {1} \
 ] $psreset_gate_pr_shell_ddr

  # Create instance: psreset_gate_pr_softhub, and set properties
  set psreset_gate_pr_softhub [ create_bd_cell -type ip -vlnv xilinx.com:ip:proc_sys_reset:5.0 psreset_gate_pr_softhub ]
  set_property -dict [ list \
   CONFIG.C_AUX_RESET_HIGH {0} \
   CONFIG.C_AUX_RST_WIDTH {1} \
   CONFIG.C_EXT_RST_WIDTH {1} \
 ] $psreset_gate_pr_softhub

  # Create instance: shell_ddr_firewall_reg, and set properties
  set shell_ddr_firewall_reg [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_register_slice:2.1 shell_ddr_firewall_reg ]

  # Create instance: shell_ddr_reverse_firewall, and set properties
  set shell_ddr_reverse_firewall [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_firewall:1.1 shell_ddr_reverse_firewall ]
  set_property -dict [ list \
   CONFIG.FIREWALL_MODE {SI_SIDE} \
 ] $shell_ddr_reverse_firewall

  # Create instance: uninet_rx, and set properties
  set uninet_rx [ create_bd_cell -type ip -vlnv xilinx.com:user:uninet:1.0 uninet_rx ]

  # Create instance: uninet_tx, and set properties
  set uninet_tx [ create_bd_cell -type ip -vlnv xilinx.com:user:uninet:1.0 uninet_tx ]

  # Create instance: util_reduced_logic_0, and set properties
  set util_reduced_logic_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:util_reduced_logic:2.0 util_reduced_logic_0 ]
  set_property -dict [ list \
   CONFIG.C_OPERATION {or} \
   CONFIG.C_SIZE {3} \
   CONFIG.LOGO_FILE {data/sym_orgate.png} \
 ] $util_reduced_logic_0

  # Create instance: util_reduced_logic_1, and set properties
  set util_reduced_logic_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:util_reduced_logic:2.0 util_reduced_logic_1 ]
  set_property -dict [ list \
   CONFIG.C_OPERATION {or} \
   CONFIG.C_SIZE {3} \
   CONFIG.LOGO_FILE {data/sym_orgate.png} \
 ] $util_reduced_logic_1

  # Create instance: vnr2p, and set properties
  set vnr2p [ create_bd_cell -type ip -vlnv xilinx.com:user:softhub_egress:1.0 vnr2p ]
  set_property -dict [ list \
   CONFIG.C_CREDIT_UNITS {512} \
   CONFIG.C_EN {false} \
   CONFIG.C_FIFO_DEPTH {256} \
   CONFIG.C_SLICE_DATA_W {512} \
 ] $vnr2p

  # Create instance: vnt2p, and set properties
  set vnt2p [ create_bd_cell -type ip -vlnv xilinx.com:user:softhub_egress:1.0 vnt2p ]
  set_property -dict [ list \
   CONFIG.C_CREDIT_UNITS {1024} \
   CONFIG.C_EN {true} \
   CONFIG.C_FIFO_DEPTH {256} \
 ] $vnt2p

  # Create instance: xlconcat_0, and set properties
  set xlconcat_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlconcat:2.1 xlconcat_0 ]
  set_property -dict [ list \
   CONFIG.NUM_PORTS {3} \
 ] $xlconcat_0

  # Create instance: xlconcat_1, and set properties
  set xlconcat_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlconcat:2.1 xlconcat_1 ]
  set_property -dict [ list \
   CONFIG.NUM_PORTS {3} \
 ] $xlconcat_1

  # Create interface connections
  connect_bd_intf_net -intf_net axi_clock_converter_0_M_AXI [get_bd_intf_pins axi_clock_converter_0/M_AXI] [get_bd_intf_pins shell_ddr_reverse_firewall/S_AXI]
  connect_bd_intf_net -intf_net axi_firewall_0_M_AXI [get_bd_intf_pins axi_interconnect_0/S00_AXI] [get_bd_intf_pins plugin_firewall/M_AXI]
  connect_bd_intf_net -intf_net axi_interconnect_0_M00_AXI [get_bd_intf_pins axi_interconnect_0/M00_AXI] [get_bd_intf_pins axi_vip_2/S_AXI]
  connect_bd_intf_net -intf_net axi_interconnect_0_M01_AXI [get_bd_intf_pins axi_interconnect_0/M01_AXI] [get_bd_intf_pins uninet_tx/s_axi]
  connect_bd_intf_net -intf_net axi_interconnect_0_M02_AXI [get_bd_intf_pins axi_interconnect_0/M02_AXI] [get_bd_intf_pins uninet_rx/s_axi]
  connect_bd_intf_net -intf_net axi_register_slice_0_M_AXI [get_bd_intf_ports shell_ddr_M00_AXI] [get_bd_intf_pins shell_ddr_firewall_reg/M_AXI]
  connect_bd_intf_net -intf_net axil_intc_M00_AXI [get_bd_intf_pins axil_intc/M00_AXI] [get_bd_intf_pins mae2p/axil]
  connect_bd_intf_net -intf_net axil_intc_M01_AXI [get_bd_intf_pins axil_intc/M01_AXI] [get_bd_intf_pins vnt2p/axil]
  connect_bd_intf_net -intf_net axil_intc_M02_AXI [get_bd_intf_pins axil_intc/M02_AXI] [get_bd_intf_pins p2mae/axil]
  connect_bd_intf_net -intf_net axil_intc_M03_AXI [get_bd_intf_pins axil_intc/M03_AXI] [get_bd_intf_pins p2vnr/axil]
  connect_bd_intf_net -intf_net axil_intc_M04_AXI [get_bd_intf_pins axil_intc/M04_AXI] [get_bd_intf_pins shell_ddr_reverse_firewall/S_AXI_CTL]
  connect_bd_intf_net -intf_net axil_intc_M05_AXI [get_bd_intf_pins axil_intc/M05_AXI] [get_bd_intf_pins plugin_firewall/S_AXI_CTL]
  connect_bd_intf_net -intf_net axil_intc_M06_AXI [get_bd_intf_pins axil_intc/M06_AXI] [get_bd_intf_pins plugin_firewall/S_AXI]
  connect_bd_intf_net -intf_net axil_intc_M07_AXI [get_bd_intf_pins axil_intc/M07_AXI] [get_bd_intf_pins p2vnt/axil]
  connect_bd_intf_net -intf_net axil_intc_M08_AXI [get_bd_intf_pins axil_intc/M08_AXI] [get_bd_intf_pins vnr2p/axil]
  connect_bd_intf_net -intf_net aximm_master_0_M_AXIMM [get_bd_intf_pins aximm_master_0/M_AXIMM] [get_bd_intf_pins memory_subsystem/S00_AXI]
  connect_bd_intf_net -intf_net bscan [get_bd_intf_ports m0_bscan] [get_bd_intf_pins debug_hub/S_BSCAN]
  connect_bd_intf_net -intf_net mae2p_dcm1 [get_bd_intf_ports mae2p_dcm] [get_bd_intf_pins mae2p/dcm]
  connect_bd_intf_net -intf_net mae2p_icsb_1 [get_bd_intf_ports mae2p_icsb] [get_bd_intf_pins mae2p/icsb]
  connect_bd_intf_net -intf_net mae2p_kernel0 [get_bd_intf_pins mae2p/kernel0] [get_bd_intf_pins uninet_rx/s_axis]
  connect_bd_intf_net -intf_net memory_subsystem_M00_AXI [get_bd_intf_pins axi_clock_converter_0/S_AXI] [get_bd_intf_pins memory_subsystem/M00_AXI]
  connect_bd_intf_net -intf_net mgmt_cfg_axil_1 [get_bd_intf_ports plugin_cfg_axil] [get_bd_intf_pins axil_intc/S00_AXI]
  connect_bd_intf_net -intf_net p2mae_icsb1 [get_bd_intf_ports p2mae_icsb] [get_bd_intf_pins p2mae/icsb]
  connect_bd_intf_net -intf_net p2mae_rd_notify_1 [get_bd_intf_ports p2mae_rd_notify] [get_bd_intf_pins p2mae/rd_notify]
  connect_bd_intf_net -intf_net p2mae_wr_notify1 [get_bd_intf_ports p2mae_wr_notify] [get_bd_intf_pins p2mae/wr_notify]
  connect_bd_intf_net -intf_net p2vnr_icsb1 [get_bd_intf_ports p2vnr_icsb] [get_bd_intf_pins p2vnr/icsb]
  connect_bd_intf_net -intf_net p2vnr_rd_notify_1 [get_bd_intf_ports p2vnr_rd_notify] [get_bd_intf_pins p2vnr/rd_notify]
  connect_bd_intf_net -intf_net p2vnr_wr_notify1 [get_bd_intf_ports p2vnr_wr_notify] [get_bd_intf_pins p2vnr/wr_notify]
  connect_bd_intf_net -intf_net p2vnt_icsb1 [get_bd_intf_ports p2vnt_icsb] [get_bd_intf_pins p2vnt/icsb]
  connect_bd_intf_net -intf_net p2vnt_rd_notify_1 [get_bd_intf_ports p2vnt_rd_notify] [get_bd_intf_pins p2vnt/rd_notify]
  connect_bd_intf_net -intf_net p2vnt_wr_notify1 [get_bd_intf_ports p2vnt_wr_notify] [get_bd_intf_pins p2vnt/wr_notify]
  connect_bd_intf_net -intf_net shell_ddr_reverse_firewall_M_AXI [get_bd_intf_pins shell_ddr_firewall_reg/S_AXI] [get_bd_intf_pins shell_ddr_reverse_firewall/M_AXI]
  connect_bd_intf_net -intf_net uninet_rx_m_axis [get_bd_intf_pins p2vnr/kernel0] [get_bd_intf_pins uninet_rx/m_axis]
  connect_bd_intf_net -intf_net uninet_tx_m_axis [get_bd_intf_pins p2mae/kernel0] [get_bd_intf_pins uninet_tx/m_axis]
  connect_bd_intf_net -intf_net vnr2p_dcm1 [get_bd_intf_ports vnr2p_dcm] [get_bd_intf_pins vnr2p/dcm]
  connect_bd_intf_net -intf_net vnr2p_icsb_1 [get_bd_intf_ports vnr2p_icsb] [get_bd_intf_pins vnr2p/icsb]
  connect_bd_intf_net -intf_net vnt2p_dcm1 [get_bd_intf_ports vnt2p_dcm] [get_bd_intf_pins vnt2p/dcm]
  connect_bd_intf_net -intf_net vnt2p_icsb_1 [get_bd_intf_ports vnt2p_icsb] [get_bd_intf_pins vnt2p/icsb]
  connect_bd_intf_net -intf_net vnt2p_kernel0 [get_bd_intf_pins uninet_tx/s_axis] [get_bd_intf_pins vnt2p/kernel0]

  # Create port connections
  connect_bd_net -net ARESETN_1 [get_bd_pins axi_interconnect_0/ARESETN] [get_bd_pins axi_interconnect_0/S00_ARESETN] [get_bd_pins axil_intc/ARESETN] [get_bd_pins axil_intc/M05_ARESETN] [get_bd_pins axil_intc/M06_ARESETN] [get_bd_pins axil_intc/S00_ARESETN] [get_bd_pins dummy_ila/probe0] [get_bd_pins plugin_firewall/aresetn] [get_bd_pins psreset_gate_pr_axil/interconnect_aresetn]
  connect_bd_net -net axi_firewall_1_ip2intc_irpt [get_bd_pins shell_ddr_reverse_firewall/ip2intc_irpt] [get_bd_pins xlconcat_0/In2]
  connect_bd_net -net clkwiz_kernel_clk_out1_1_1 [get_bd_ports clkwiz_kernel_clk_out1] [get_bd_pins axi_clock_converter_0/s_axi_aclk] [get_bd_pins axi_interconnect_0/M00_ACLK] [get_bd_pins axi_interconnect_0/M01_ACLK] [get_bd_pins axi_interconnect_0/M02_ACLK] [get_bd_pins axi_vip_2/aclk] [get_bd_pins aximm_master_0/preserve_aclk] [get_bd_pins mae2p/clk_plugin] [get_bd_pins memory_subsystem/aclk] [get_bd_pins p2mae/clk_plugin] [get_bd_pins p2vnr/clk_plugin] [get_bd_pins p2vnt/clk_plugin] [get_bd_pins psreset_gate_pr_kernel/slowest_sync_clk] [get_bd_pins uninet_rx/cam_mem_aclk] [get_bd_pins uninet_rx/s_axi_aclk] [get_bd_pins uninet_rx/s_axis_aclk] [get_bd_pins uninet_tx/cam_mem_aclk] [get_bd_pins uninet_tx/s_axi_aclk] [get_bd_pins uninet_tx/s_axis_aclk] [get_bd_pins vnr2p/clk_plugin] [get_bd_pins vnt2p/clk_plugin]
  connect_bd_net -net ddr0_resetn_1 [get_bd_ports ddr0_resetn] [get_bd_pins psreset_gate_pr_shell_ddr/ext_reset_in]
  connect_bd_net -net ddr_clk_1 [get_bd_ports ddr0_clk] [get_bd_pins axi_clock_converter_0/m_axi_aclk] [get_bd_pins axil_intc/M04_ACLK] [get_bd_pins psreset_gate_pr_shell_ddr/slowest_sync_clk] [get_bd_pins shell_ddr_firewall_reg/aclk] [get_bd_pins shell_ddr_reverse_firewall/aclk]
  connect_bd_net -net plugin_cfg_aclk_1 [get_bd_ports plugin_axil_aclk] [get_bd_pins axi_interconnect_0/ACLK] [get_bd_pins axi_interconnect_0/S00_ACLK] [get_bd_pins axil_intc/ACLK] [get_bd_pins axil_intc/M05_ACLK] [get_bd_pins axil_intc/M06_ACLK] [get_bd_pins axil_intc/S00_ACLK] [get_bd_pins debug_hub/clk] [get_bd_pins dummy_ila/clk] [get_bd_pins plugin_firewall/aclk] [get_bd_pins psreset_gate_pr_axil/slowest_sync_clk]
  connect_bd_net -net plugin_clk_locked_1 [get_bd_ports axil_clk_locked] [get_bd_pins psreset_gate_pr_axil/dcm_locked]
  connect_bd_net -net plugin_clk_locked_2 [get_bd_ports plugin_clk_locked] [get_bd_pins psreset_gate_pr_kernel/dcm_locked]
  connect_bd_net -net plugin_firewall_ip2intc_irpt [get_bd_pins plugin_firewall/ip2intc_irpt] [get_bd_pins xlconcat_1/In2]
  connect_bd_net -net plugin_firewall_mi_r_error [get_bd_pins plugin_firewall/mi_r_error] [get_bd_pins xlconcat_1/In1]
  connect_bd_net -net plugin_firewall_mi_w_error [get_bd_pins plugin_firewall/mi_w_error] [get_bd_pins xlconcat_1/In0]
  connect_bd_net -net psreset_gate_pr_kernel_peripheral_aresetn [get_bd_pins psreset_gate_pr_kernel/peripheral_aresetn] [get_bd_pins uninet_rx/cam_mem_aresetn] [get_bd_pins uninet_rx/s_axi_aresetn] [get_bd_pins uninet_rx/s_axis_aresetn] [get_bd_pins uninet_tx/cam_mem_aresetn] [get_bd_pins uninet_tx/s_axi_aresetn] [get_bd_pins uninet_tx/s_axis_aresetn]
  connect_bd_net -net psreset_gate_pr_shell_ddr_interconnect_aresetn [get_bd_pins axi_clock_converter_0/m_axi_aresetn] [get_bd_pins axil_intc/M04_ARESETN] [get_bd_pins psreset_gate_pr_shell_ddr/interconnect_aresetn] [get_bd_pins shell_ddr_firewall_reg/aresetn] [get_bd_pins shell_ddr_reverse_firewall/aresetn]
  connect_bd_net -net reset_kernel_pr_1 [get_bd_ports reset_kernel_pr] [get_bd_pins psreset_gate_pr_kernel/ext_reset_in]
  connect_bd_net -net reset_kernel_pr_plugin_rstn [get_bd_pins axi_clock_converter_0/s_axi_aresetn] [get_bd_pins axi_interconnect_0/M00_ARESETN] [get_bd_pins axi_interconnect_0/M01_ARESETN] [get_bd_pins axi_interconnect_0/M02_ARESETN] [get_bd_pins axi_vip_2/aresetn] [get_bd_pins mae2p/rst_plugin_n] [get_bd_pins memory_subsystem/aresetn] [get_bd_pins p2mae/rst_plugin_n] [get_bd_pins p2vnr/rst_plugin_n] [get_bd_pins p2vnt/rst_plugin_n] [get_bd_pins psreset_gate_pr_kernel/interconnect_aresetn] [get_bd_pins vnr2p/rst_plugin_n] [get_bd_pins vnt2p/rst_plugin_n]
  connect_bd_net -net shell_ddr_reverse_firewall_si_r_error [get_bd_pins shell_ddr_reverse_firewall/si_r_error] [get_bd_pins xlconcat_0/In1]
  connect_bd_net -net shell_ddr_reverse_firewall_si_w_error [get_bd_pins shell_ddr_reverse_firewall/si_w_error] [get_bd_pins xlconcat_0/In0]
  connect_bd_net -net slice_clk_1 [get_bd_ports slice_clk] [get_bd_pins axil_intc/M00_ACLK] [get_bd_pins axil_intc/M01_ACLK] [get_bd_pins axil_intc/M02_ACLK] [get_bd_pins axil_intc/M03_ACLK] [get_bd_pins axil_intc/M07_ACLK] [get_bd_pins axil_intc/M08_ACLK] [get_bd_pins mae2p/axil_aclk] [get_bd_pins mae2p/clk_slice] [get_bd_pins p2mae/axil_aclk] [get_bd_pins p2mae/clk_slice] [get_bd_pins p2vnr/axil_aclk] [get_bd_pins p2vnr/clk_slice] [get_bd_pins p2vnt/axil_aclk] [get_bd_pins p2vnt/clk_slice] [get_bd_pins psreset_gate_pr_softhub/slowest_sync_clk] [get_bd_pins vnr2p/axil_aclk] [get_bd_pins vnr2p/clk_slice] [get_bd_pins vnt2p/axil_aclk] [get_bd_pins vnt2p/clk_slice]
  connect_bd_net -net slice_clk_locked_1 [get_bd_ports slice_clk_locked] [get_bd_pins psreset_gate_pr_softhub/dcm_locked]
  connect_bd_net -net slice_rstn_1 [get_bd_pins axil_intc/M00_ARESETN] [get_bd_pins axil_intc/M01_ARESETN] [get_bd_pins axil_intc/M02_ARESETN] [get_bd_pins axil_intc/M03_ARESETN] [get_bd_pins axil_intc/M07_ARESETN] [get_bd_pins axil_intc/M08_ARESETN] [get_bd_pins mae2p/axil_aresetn] [get_bd_pins mae2p/rst_slice_n] [get_bd_pins p2mae/axil_aresetn] [get_bd_pins p2mae/rst_slice_n] [get_bd_pins p2vnr/axil_aresetn] [get_bd_pins p2vnr/rst_slice_n] [get_bd_pins p2vnt/axil_aresetn] [get_bd_pins p2vnt/rst_slice_n] [get_bd_pins psreset_gate_pr_softhub/peripheral_aresetn] [get_bd_pins vnr2p/axil_aresetn] [get_bd_pins vnr2p/rst_slice_n] [get_bd_pins vnt2p/axil_aresetn] [get_bd_pins vnt2p/rst_slice_n]
  connect_bd_net -net softhub_rst_n_1 [get_bd_ports softhub_rst_n] [get_bd_pins psreset_gate_pr_axil/ext_reset_in] [get_bd_pins psreset_gate_pr_softhub/ext_reset_in]
  connect_bd_net -net util_reduced_logic_0_Res [get_bd_ports shell_ddr_reverse_fw_intr] [get_bd_pins util_reduced_logic_0/Res]
  connect_bd_net -net util_reduced_logic_1_Res [get_bd_ports plugin_fw_intr] [get_bd_pins util_reduced_logic_1/Res]
  connect_bd_net -net xlconcat_0_dout [get_bd_pins util_reduced_logic_0/Op1] [get_bd_pins xlconcat_0/dout]
  connect_bd_net -net xlconcat_1_dout [get_bd_pins util_reduced_logic_1/Op1] [get_bd_pins xlconcat_1/dout]

  # Create address segments
  assign_bd_address -offset 0xC0000000 -range 0x40000000 -target_address_space [get_bd_addr_spaces aximm_master_0/M_AXIMM] [get_bd_addr_segs memory_subsystem/S00_AXI/M00_AXI_MEM00] -force
  assign_bd_address -offset 0x76000000 -range 0x00020000 -target_address_space [get_bd_addr_spaces aximm_master_0/M_AXIMM] [get_bd_addr_segs memory_subsystem/S00_AXI/PLRAM_MEM00] -force
  assign_bd_address -offset 0xC0000000 -range 0x40000000 -target_address_space [get_bd_addr_spaces memory_subsystem/M00_AXI] [get_bd_addr_segs shell_ddr_M00_AXI/Reg] -force
  assign_bd_address -offset 0xFF400000 -range 0x00001000 -target_address_space [get_bd_addr_spaces plugin_cfg_axil] [get_bd_addr_segs axi_vip_2/S_AXI/Reg] -force
  assign_bd_address -offset 0xFF000000 -range 0x00001000 -target_address_space [get_bd_addr_spaces plugin_cfg_axil] [get_bd_addr_segs mae2p/axil/reg0] -force
  assign_bd_address -offset 0xFF008000 -range 0x00001000 -target_address_space [get_bd_addr_spaces plugin_cfg_axil] [get_bd_addr_segs p2mae/axil/reg0] -force
  assign_bd_address -offset 0xFF009000 -range 0x00001000 -target_address_space [get_bd_addr_spaces plugin_cfg_axil] [get_bd_addr_segs p2vnr/axil/reg0] -force
  assign_bd_address -offset 0xFF00A000 -range 0x00001000 -target_address_space [get_bd_addr_spaces plugin_cfg_axil] [get_bd_addr_segs p2vnt/axil/reg0] -force
  assign_bd_address -offset 0xFF010000 -range 0x00001000 -target_address_space [get_bd_addr_spaces plugin_cfg_axil] [get_bd_addr_segs plugin_firewall/S_AXI_CTL/Control] -force
  assign_bd_address -offset 0xFF011000 -range 0x00001000 -target_address_space [get_bd_addr_spaces plugin_cfg_axil] [get_bd_addr_segs shell_ddr_reverse_firewall/S_AXI_CTL/Control] -force
  assign_bd_address -offset 0xFF020000 -range 0x00010000 -target_address_space [get_bd_addr_spaces plugin_cfg_axil] [get_bd_addr_segs uninet_rx/s_axi/Reg0] -force
  assign_bd_address -offset 0xFF030000 -range 0x00010000 -target_address_space [get_bd_addr_spaces plugin_cfg_axil] [get_bd_addr_segs uninet_tx/s_axi/Reg0] -force
  assign_bd_address -offset 0xFF002000 -range 0x00001000 -target_address_space [get_bd_addr_spaces plugin_cfg_axil] [get_bd_addr_segs vnr2p/axil/reg0] -force
  assign_bd_address -offset 0xFF001000 -range 0x00001000 -target_address_space [get_bd_addr_spaces plugin_cfg_axil] [get_bd_addr_segs vnt2p/axil/reg0] -force


  # Restore current instance
  current_bd_instance $oldCurInst

  # Create PFM attributes
  set_property PFM_NAME {xilinx.com:xd:xilinx_u26z_snic-sf-iep-2lv_202022_71311:202022.71311} [get_files [current_bd_design].bd]
  set_property PFM.CLOCK {clkwiz_kernel_clk_out1 {id "0"  is_default "true"  proc_sys_reset "psreset_gate_pr_kernel"} 
                       } [get_bd_ports /clkwiz_kernel_clk_out1]
  set_property PFM.AXI_PORT {M01_AXI {memport "M_AXI_GP"} M02_AXI {memport "M_AXI_GP"} M03_AXI {memport "M_AXI_GP"} M04_AXI {memport "M_AXI_GP"} M05_AXI {memport "M_AXI_GP"} M06_AXI {memport "M_AXI_GP"} M07_AXI {memport "M_AXI_GP"} M08_AXI {memport "M_AXI_GP"} M09_AXI {memport "M_AXI_GP"} M10_AXI {memport "M_AXI_GP"} M11_AXI {memport "M_AXI_GP"} M12_AXI {memport "M_AXI_GP"} M13_AXI {memport "M_AXI_GP"} M14_AXI {memport "M_AXI_GP"} M15_AXI {memport "M_AXI_GP"} M16_AXI {memport "M_AXI_GP"} M17_AXI {memport "M_AXI_GP"} M18_AXI {memport "M_AXI_GP"} M19_AXI {memport "M_AXI_GP"} M20_AXI {memport "M_AXI_GP"} M21_AXI {memport "M_AXI_GP"} M22_AXI {memport "M_AXI_GP"} M23_AXI {memport "M_AXI_GP"} M24_AXI {memport "M_AXI_GP"} M25_AXI {memport "M_AXI_GP"} M26_AXI {memport "M_AXI_GP"} M27_AXI {memport "M_AXI_GP"} M28_AXI {memport "M_AXI_GP"} M29_AXI {memport "M_AXI_GP"} M30_AXI {memport "M_AXI_GP"}} [get_bd_cells /axi_interconnect_0]
  set_property PFM.AXIS_PORT {kernel0 {type "M_AXIS"} } [get_bd_cells /mae2p]
  set_property PFM.MEMSS {DDR {  M00_AXI_MEM00 "auto preferred sptag bank0"  }  PLRAM {  PLRAM_MEM00 ""  } } [get_bd_cells /memory_subsystem]
  set_property PFM.AXIS_PORT {kernel0 {type "S_AXIS"} } [get_bd_cells /p2mae]
  set_property PFM.AXIS_PORT {kernel0 {type "S_AXIS"} } [get_bd_cells /p2vnr]
  set_property PFM.AXIS_PORT {kernel0 {type "S_AXIS"} } [get_bd_cells /p2vnt]
  set_property PFM.AXIS_PORT {kernel0 {type "M_AXIS"} } [get_bd_cells /vnr2p]
  set_property PFM.AXIS_PORT {kernel0 {type "M_AXIS"} } [get_bd_cells /vnt2p]


  validate_bd_design
  save_bd_design
}
# End of create_root_design()


##################################################################
# MAIN FLOW
##################################################################

create_root_design ""


