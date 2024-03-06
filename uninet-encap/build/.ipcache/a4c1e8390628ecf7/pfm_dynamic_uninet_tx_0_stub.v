// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.1 (lin64) Build 3247384 Thu Jun 10 19:36:07 MDT 2021
// Date        : Wed Dec 14 01:07:04 2022
// Host        : escad-smartnic-000 running 64-bit Ubuntu 20.04.5 LTS
// Command     : write_verilog -force -mode synth_stub -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ pfm_dynamic_uninet_tx_0_stub.v
// Design      : pfm_dynamic_uninet_tx_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xcu26-vsva1365-2LV-e
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "design_1,Vivado 2021.1" *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix(cam_mem_aclk, cam_mem_aresetn, m_axis_tdata, 
  m_axis_tkeep, m_axis_tlast, m_axis_tready, m_axis_tvalid, s_axi_aclk, s_axi_araddr, 
  s_axi_aresetn, s_axi_arready, s_axi_arvalid, s_axi_awaddr, s_axi_awready, s_axi_awvalid, 
  s_axi_bready, s_axi_bresp, s_axi_bvalid, s_axi_rdata, s_axi_rready, s_axi_rresp, 
  s_axi_rvalid, s_axi_wdata, s_axi_wready, s_axi_wstrb, s_axi_wvalid, s_axis_aclk, 
  s_axis_aresetn, s_axis_tdata, s_axis_tkeep, s_axis_tlast, s_axis_tready, s_axis_tvalid)
/* synthesis syn_black_box black_box_pad_pin="cam_mem_aclk,cam_mem_aresetn,m_axis_tdata[511:0],m_axis_tkeep[63:0],m_axis_tlast,m_axis_tready,m_axis_tvalid,s_axi_aclk,s_axi_araddr[13:0],s_axi_aresetn,s_axi_arready,s_axi_arvalid,s_axi_awaddr[13:0],s_axi_awready,s_axi_awvalid,s_axi_bready,s_axi_bresp[1:0],s_axi_bvalid,s_axi_rdata[31:0],s_axi_rready,s_axi_rresp[1:0],s_axi_rvalid,s_axi_wdata[31:0],s_axi_wready,s_axi_wstrb[3:0],s_axi_wvalid,s_axis_aclk,s_axis_aresetn,s_axis_tdata[511:0],s_axis_tkeep[63:0],s_axis_tlast,s_axis_tready,s_axis_tvalid" */;
  input cam_mem_aclk;
  input cam_mem_aresetn;
  output [511:0]m_axis_tdata;
  output [63:0]m_axis_tkeep;
  output m_axis_tlast;
  input m_axis_tready;
  output m_axis_tvalid;
  input s_axi_aclk;
  input [13:0]s_axi_araddr;
  input s_axi_aresetn;
  output s_axi_arready;
  input s_axi_arvalid;
  input [13:0]s_axi_awaddr;
  output s_axi_awready;
  input s_axi_awvalid;
  input s_axi_bready;
  output [1:0]s_axi_bresp;
  output s_axi_bvalid;
  output [31:0]s_axi_rdata;
  input s_axi_rready;
  output [1:0]s_axi_rresp;
  output s_axi_rvalid;
  input [31:0]s_axi_wdata;
  output s_axi_wready;
  input [3:0]s_axi_wstrb;
  input s_axi_wvalid;
  input s_axis_aclk;
  input s_axis_aresetn;
  input [511:0]s_axis_tdata;
  input [63:0]s_axis_tkeep;
  input s_axis_tlast;
  output s_axis_tready;
  input s_axis_tvalid;
endmodule
