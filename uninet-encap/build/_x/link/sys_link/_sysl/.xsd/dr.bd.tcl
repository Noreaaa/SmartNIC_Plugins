

#---------------------------
# Constant blocks
#---------------------------

#---------------------------
# Platform Parameters for xilinx_u26z_snic-sf-iep-2lv_202022_71311
#---------------------------
set axi_interconnect_0 [get_bd_cell /axi_interconnect_0]
    
set_property -dict [ list \
  CONFIG.NUM_SI 1 \
  CONFIG.NUM_MI 3 \
  CONFIG.M01_HAS_REGSLICE 1 \
  CONFIG.M02_HAS_REGSLICE 1 \
  ] $axi_interconnect_0

#---------------------------
# Instantiating uninet_tx
#---------------------------
set uninet_tx [create_bd_cell -type ip -vlnv xilinx.com:user:uninet:1.0 uninet_tx]
  

#---------------------------
# Instantiating uninet_rx
#---------------------------
set uninet_rx [create_bd_cell -type ip -vlnv xilinx.com:user:uninet:1.0 uninet_rx]
  

#---------------------------
# Connectivity Phase 1
#---------------------------
connect_bd_intf_net \
  [get_bd_intf_pins -auto_enable /axi_interconnect_0/M01_AXI] \
  [get_bd_intf_pins -auto_enable /uninet_tx/s_axi] \

connect_bd_intf_net \
  [get_bd_intf_pins -auto_enable /axi_interconnect_0/M02_AXI] \
  [get_bd_intf_pins -auto_enable /uninet_rx/s_axi] \

connect_bd_intf_net \
  [get_bd_intf_pins -auto_enable /uninet_tx/m_axis] \
  [get_bd_intf_pins -auto_enable /p2mae/kernel0] \

connect_bd_intf_net \
  [get_bd_intf_pins -auto_enable /vnt2p/kernel0] \
  [get_bd_intf_pins -auto_enable /uninet_tx/s_axis] \

connect_bd_intf_net \
  [get_bd_intf_pins -auto_enable /uninet_rx/m_axis] \
  [get_bd_intf_pins -auto_enable /p2vnr/kernel0] \

connect_bd_intf_net \
  [get_bd_intf_pins -auto_enable /mae2p/kernel0] \
  [get_bd_intf_pins -auto_enable /uninet_rx/s_axis] \

connect_bd_net  \
  [get_bd_pins -auto_enable /clkwiz_kernel_clk_out1] \
  [get_bd_pins -auto_enable /axi_interconnect_0/M01_ACLK] \
  [get_bd_pins -auto_enable /axi_interconnect_0/M02_ACLK] \
  [get_bd_pins -auto_enable /uninet_tx/s_axi_aclk] \
  [get_bd_pins -auto_enable /uninet_tx/s_axis_aclk] \
  [get_bd_pins -auto_enable /uninet_tx/cam_mem_aclk] \
  [get_bd_pins -auto_enable /uninet_rx/s_axi_aclk] \
  [get_bd_pins -auto_enable /uninet_rx/s_axis_aclk] \
  [get_bd_pins -auto_enable /uninet_rx/cam_mem_aclk] \

connect_bd_net  \
  [get_bd_pins -auto_enable /psreset_gate_pr_kernel/interconnect_aresetn] \
  [get_bd_pins -auto_enable /axi_interconnect_0/M01_ARESETN] \
  [get_bd_pins -auto_enable /axi_interconnect_0/M02_ARESETN] \

connect_bd_net  \
  [get_bd_pins -auto_enable /psreset_gate_pr_kernel/peripheral_aresetn] \
  [get_bd_pins -auto_enable /uninet_tx/s_axi_aresetn] \
  [get_bd_pins -auto_enable /uninet_tx/s_axis_aresetn] \
  [get_bd_pins -auto_enable /uninet_tx/cam_mem_aresetn] \
  [get_bd_pins -auto_enable /uninet_rx/s_axi_aresetn] \
  [get_bd_pins -auto_enable /uninet_rx/s_axis_aresetn] \
  [get_bd_pins -auto_enable /uninet_rx/cam_mem_aresetn] \


#---------------------------
# Connectivity Phase 2
#---------------------------

#---------------------------
# Create Stream Map file
#---------------------------
set stream_subsystems [get_bd_cells * -hierarchical -quiet -filter {VLNV =~ "*:*:sdx_stream_subsystem:*"}]
if {[string length $stream_subsystems] > 0} {    
  set xmlFile $vpl_output_dir/qdma_stream_map.xml
  set fp [open ${xmlFile} w]
  puts $fp "<?xml version=\"1.0\" encoding=\"UTF-8\"?>"
  puts $fp "<xd:streamMap xmlns:xd=\"http://www.xilinx.com/xd\">"
  foreach streamSS [get_bd_cells * -hierarchical -quiet -filter {VLNV =~ "*:*:sdx_stream_subsystem:*"}] {
    set ssInstance [string trimleft $streamSS /]
    set ssRegion [get_property CONFIG.SLR_ASSIGNMENTS $streamSS]
    foreach ssIntf [get_bd_intf_pins $streamSS/* -quiet -filter {NAME=~"S??_AXIS"}] {
      set pinName [get_property NAME $ssIntf]
      set routeId [sdx_stream_subsystem::get_routeid $ssIntf]
      set flowId [sdx_stream_subsystem::get_flowid $ssIntf]
      puts $fp "  <xd:streamRoute xd:instanceRef=\"$ssInstance\" xd:portRef=\"$pinName\" xd:route=\"$routeId\" xd:flow=\"$flowId\" xd:region=\"$ssRegion\">"
      foreach connection [find_bd_objs -relation connected_to $ssIntf -thru_hier] {
        set connectedRegion [get_property CONFIG.SLR_ASSIGNMENTS [bd::utils::get_parent $connection]]
        set connectedPort [bd::utils::get_short_name $connection]
        set connectedInst [string trimleft [bd::utils::get_parent $connection] /]
        puts $fp "    <xd:connection xd:instanceRef=\"$connectedInst\" xd:portRef=\"$connectedPort\" xd:region=\"$connectedRegion\"/>"
      }
      puts $fp "  </xd:streamRoute>"
    }
    foreach ssIntf [get_bd_intf_pins $streamSS/* -quiet -filter {NAME=~"M??_AXIS"}] {
      set pinName [get_property NAME $ssIntf]
      set routeId [sdx_stream_subsystem::get_routeid $ssIntf]
      set flowId [sdx_stream_subsystem::get_flowid $ssIntf]
      puts $fp "  <xd:streamRoute xd:instanceRef=\"$ssInstance\" xd:portRef=\"$pinName\" xd:route=\"$routeId\" xd:flow=\"$flowId\" xd:region=\"$ssRegion\">"
      foreach connection [find_bd_objs -relation connected_to $ssIntf -thru_hier] {
        set connectedRegion [get_property CONFIG.SLR_ASSIGNMENTS [bd::utils::get_parent $connection]]
        set connectedPort [bd::utils::get_short_name $connection]
        set connectedInst [string trimleft [bd::utils::get_parent $connection] /]
        puts $fp "    <xd:connection xd:instanceRef=\"$connectedInst\" xd:portRef=\"$connectedPort\" xd:region=\"$connectedRegion\"/>"
      }
      puts $fp "  </xd:streamRoute>"
    }
  }
  puts $fp "</xd:streamMap>"
  close $fp
}

