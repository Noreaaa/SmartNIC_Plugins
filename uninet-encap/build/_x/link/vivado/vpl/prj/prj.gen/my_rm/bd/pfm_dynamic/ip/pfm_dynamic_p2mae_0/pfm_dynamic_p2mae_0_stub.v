// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.1 (lin64) Build 3247384 Thu Jun 10 19:36:07 MDT 2021
// Date        : Wed Jan 18 02:55:58 2023
// Host        : escad-smartnic-000 running 64-bit Ubuntu 20.04.5 LTS
// Command     : write_verilog -force -mode synth_stub
//               /home/yuanm2/project/smartnic_plugin_developer_kit-v1.0.0-7.213/example_plugins/uninet-encap/build/_x/link/vivado/vpl/prj/prj.gen/my_rm/bd/pfm_dynamic/ip/pfm_dynamic_p2mae_0/pfm_dynamic_p2mae_0_stub.v
// Design      : pfm_dynamic_p2mae_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xcu26-vsva1365-2LV-e
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "softhub_ingress,Vivado 2021.1" *)
module pfm_dynamic_p2mae_0(clk_plugin, rst_plugin_n, clk_slice, 
  rst_slice_n, axil_aclk, axil_aresetn, axil_awaddr, axil_awprot, axil_awvalid, axil_awready, 
  axil_wdata, axil_wstrb, axil_wvalid, axil_wready, axil_bresp, axil_bvalid, axil_bready, 
  axil_araddr, axil_arprot, axil_arvalid, axil_arready, axil_rdata, axil_rresp, axil_rvalid, 
  axil_rready, icsb_af, icsb_vld, icsb_chan, icsb_err, icsb_eop_mty, icsb_eop, icsb_sop, icsb_data, 
  wr_notify_vld, wr_notify_msg, rd_notify_vld, rd_notify_msg, kernel0_tready, kernel0_tvalid, 
  kernel0_tdata, kernel0_tkeep, kernel0_tlast)
/* synthesis syn_black_box black_box_pad_pin="clk_plugin,rst_plugin_n,clk_slice,rst_slice_n,axil_aclk,axil_aresetn,axil_awaddr[11:0],axil_awprot[2:0],axil_awvalid,axil_awready,axil_wdata[31:0],axil_wstrb[3:0],axil_wvalid,axil_wready,axil_bresp[1:0],axil_bvalid,axil_bready,axil_araddr[11:0],axil_arprot[2:0],axil_arvalid,axil_arready,axil_rdata[31:0],axil_rresp[1:0],axil_rvalid,axil_rready,icsb_af[0:0],icsb_vld,icsb_chan[0:0],icsb_err[1:0],icsb_eop_mty[6:0],icsb_eop,icsb_sop,icsb_data[1023:0],wr_notify_vld,wr_notify_msg[19:0],rd_notify_vld,rd_notify_msg[5:0],kernel0_tready,kernel0_tvalid,kernel0_tdata[511:0],kernel0_tkeep[63:0],kernel0_tlast" */;
  input clk_plugin;
  input rst_plugin_n;
  input clk_slice;
  input rst_slice_n;
  input axil_aclk;
  input axil_aresetn;
  input [11:0]axil_awaddr;
  input [2:0]axil_awprot;
  input axil_awvalid;
  output axil_awready;
  input [31:0]axil_wdata;
  input [3:0]axil_wstrb;
  input axil_wvalid;
  output axil_wready;
  output [1:0]axil_bresp;
  output axil_bvalid;
  input axil_bready;
  input [11:0]axil_araddr;
  input [2:0]axil_arprot;
  input axil_arvalid;
  output axil_arready;
  output [31:0]axil_rdata;
  output [1:0]axil_rresp;
  output axil_rvalid;
  input axil_rready;
  input [0:0]icsb_af;
  output icsb_vld;
  output [0:0]icsb_chan;
  output [1:0]icsb_err;
  output [6:0]icsb_eop_mty;
  output icsb_eop;
  output icsb_sop;
  output [1023:0]icsb_data;
  output wr_notify_vld;
  output [19:0]wr_notify_msg;
  input rd_notify_vld;
  input [5:0]rd_notify_msg;
  output kernel0_tready;
  input kernel0_tvalid;
  input [511:0]kernel0_tdata;
  input [63:0]kernel0_tkeep;
  input kernel0_tlast;
endmodule
