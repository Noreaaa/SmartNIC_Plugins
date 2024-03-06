// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.1 (lin64) Build 3247384 Thu Jun 10 19:36:07 MDT 2021
// Date        : Mon Dec 12 00:31:20 2022
// Host        : escad-smartnic-000 running 64-bit Ubuntu 20.04.5 LTS
// Command     : write_verilog -force -mode synth_stub -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ pfm_dynamic_aximm_master_0_0_stub.v
// Design      : pfm_dynamic_aximm_master_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xcu26-vsva1365-2LV-e
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "aximm_master,Vivado 2020.2.2" *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix(m_awaddr, m_awlen, m_awsize, m_awburst, m_awlock, 
  m_awcache, m_awprot, m_awregion, m_awqos, m_awvalid, m_awready, m_wdata, m_wstrb, m_wlast, 
  m_wvalid, m_wready, m_bresp, m_buser, m_bvalid, m_bready, m_araddr, m_arlen, m_arsize, m_arburst, 
  m_arlock, m_arcache, m_arprot, m_arregion, m_arqos, m_arvalid, m_arready, m_rdata, m_rresp, 
  m_rlast, m_rvalid, m_rready, preserve_aclk)
/* synthesis syn_black_box black_box_pad_pin="m_awaddr[31:0],m_awlen[0:0],m_awsize[2:0],m_awburst[1:0],m_awlock[0:0],m_awcache[3:0],m_awprot[2:0],m_awregion[3:0],m_awqos[3:0],m_awvalid[0:0],m_awready[0:0],m_wdata[511:0],m_wstrb[0:0],m_wlast[0:0],m_wvalid[0:0],m_wready[0:0],m_bresp[1:0],m_buser[0:0],m_bvalid[0:0],m_bready[0:0],m_araddr[31:0],m_arlen[7:0],m_arsize[2:0],m_arburst[1:0],m_arlock[0:0],m_arcache[3:0],m_arprot[2:0],m_arregion[3:0],m_arqos[3:0],m_arvalid[0:0],m_arready[0:0],m_rdata[511:0],m_rresp[1:0],m_rlast[0:0],m_rvalid[0:0],m_rready[0:0],preserve_aclk" */;
  output [31:0]m_awaddr;
  output [0:0]m_awlen;
  output [2:0]m_awsize;
  output [1:0]m_awburst;
  output [0:0]m_awlock;
  output [3:0]m_awcache;
  output [2:0]m_awprot;
  output [3:0]m_awregion;
  output [3:0]m_awqos;
  output [0:0]m_awvalid;
  input [0:0]m_awready;
  output [511:0]m_wdata;
  output [0:0]m_wstrb;
  output [0:0]m_wlast;
  output [0:0]m_wvalid;
  input [0:0]m_wready;
  input [1:0]m_bresp;
  input [0:0]m_buser;
  input [0:0]m_bvalid;
  output [0:0]m_bready;
  output [31:0]m_araddr;
  output [7:0]m_arlen;
  output [2:0]m_arsize;
  output [1:0]m_arburst;
  output [0:0]m_arlock;
  output [3:0]m_arcache;
  output [2:0]m_arprot;
  output [3:0]m_arregion;
  output [3:0]m_arqos;
  output [0:0]m_arvalid;
  input [0:0]m_arready;
  input [511:0]m_rdata;
  input [1:0]m_rresp;
  input [0:0]m_rlast;
  input [0:0]m_rvalid;
  output [0:0]m_rready;
  input preserve_aclk;
endmodule
