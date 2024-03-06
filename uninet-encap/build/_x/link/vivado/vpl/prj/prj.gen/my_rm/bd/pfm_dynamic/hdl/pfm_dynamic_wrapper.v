//Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2021.1 (lin64) Build 3247384 Thu Jun 10 19:36:07 MDT 2021
//Date        : Wed Jan 18 02:54:44 2023
//Host        : escad-smartnic-000 running 64-bit Ubuntu 20.04.5 LTS
//Command     : generate_target pfm_dynamic_wrapper.bd
//Design      : pfm_dynamic_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module pfm_dynamic_wrapper
   (axil_clk_locked,
    clkwiz_kernel_clk_out1,
    ddr0_clk,
    ddr0_resetn,
    m0_bscan_bscanid_en,
    m0_bscan_capture,
    m0_bscan_drck,
    m0_bscan_reset,
    m0_bscan_runtest,
    m0_bscan_sel,
    m0_bscan_shift,
    m0_bscan_tck,
    m0_bscan_tdi,
    m0_bscan_tdo,
    m0_bscan_tms,
    m0_bscan_update,
    mae2p_dcm_dcm_af,
    mae2p_dcm_dcm_mdata,
    mae2p_dcm_dcm_meop,
    mae2p_dcm_dcm_msop,
    mae2p_dcm_dcm_mtype,
    mae2p_dcm_dcm_vld,
    mae2p_icsb_icsb_af,
    mae2p_icsb_icsb_chan,
    mae2p_icsb_icsb_data,
    mae2p_icsb_icsb_eop,
    mae2p_icsb_icsb_eop_mty,
    mae2p_icsb_icsb_err,
    mae2p_icsb_icsb_sop,
    mae2p_icsb_icsb_vld,
    p2mae_icsb_icsb_af,
    p2mae_icsb_icsb_chan,
    p2mae_icsb_icsb_data,
    p2mae_icsb_icsb_eop,
    p2mae_icsb_icsb_eop_mty,
    p2mae_icsb_icsb_err,
    p2mae_icsb_icsb_sop,
    p2mae_icsb_icsb_vld,
    p2mae_rd_notify_notify_msg,
    p2mae_rd_notify_notify_vld,
    p2mae_wr_notify_notify_msg,
    p2mae_wr_notify_notify_vld,
    p2vnr_icsb_icsb_af,
    p2vnr_icsb_icsb_chan,
    p2vnr_icsb_icsb_data,
    p2vnr_icsb_icsb_eop,
    p2vnr_icsb_icsb_eop_mty,
    p2vnr_icsb_icsb_err,
    p2vnr_icsb_icsb_sop,
    p2vnr_icsb_icsb_vld,
    p2vnr_rd_notify_notify_msg,
    p2vnr_rd_notify_notify_vld,
    p2vnr_wr_notify_notify_msg,
    p2vnr_wr_notify_notify_vld,
    p2vnt_icsb_icsb_af,
    p2vnt_icsb_icsb_chan,
    p2vnt_icsb_icsb_data,
    p2vnt_icsb_icsb_eop,
    p2vnt_icsb_icsb_eop_mty,
    p2vnt_icsb_icsb_err,
    p2vnt_icsb_icsb_sop,
    p2vnt_icsb_icsb_vld,
    p2vnt_rd_notify_notify_msg,
    p2vnt_rd_notify_notify_vld,
    p2vnt_wr_notify_notify_msg,
    p2vnt_wr_notify_notify_vld,
    plugin_axil_aclk,
    plugin_cfg_axil_araddr,
    plugin_cfg_axil_arprot,
    plugin_cfg_axil_arready,
    plugin_cfg_axil_arvalid,
    plugin_cfg_axil_awaddr,
    plugin_cfg_axil_awprot,
    plugin_cfg_axil_awready,
    plugin_cfg_axil_awvalid,
    plugin_cfg_axil_bready,
    plugin_cfg_axil_bresp,
    plugin_cfg_axil_bvalid,
    plugin_cfg_axil_rdata,
    plugin_cfg_axil_rready,
    plugin_cfg_axil_rresp,
    plugin_cfg_axil_rvalid,
    plugin_cfg_axil_wdata,
    plugin_cfg_axil_wready,
    plugin_cfg_axil_wstrb,
    plugin_cfg_axil_wvalid,
    plugin_clk_locked,
    plugin_fw_intr,
    reset_kernel_pr,
    shell_ddr_M00_AXI_araddr,
    shell_ddr_M00_AXI_arburst,
    shell_ddr_M00_AXI_arcache,
    shell_ddr_M00_AXI_arlen,
    shell_ddr_M00_AXI_arlock,
    shell_ddr_M00_AXI_arprot,
    shell_ddr_M00_AXI_arqos,
    shell_ddr_M00_AXI_arready,
    shell_ddr_M00_AXI_arregion,
    shell_ddr_M00_AXI_arsize,
    shell_ddr_M00_AXI_arvalid,
    shell_ddr_M00_AXI_awaddr,
    shell_ddr_M00_AXI_awburst,
    shell_ddr_M00_AXI_awcache,
    shell_ddr_M00_AXI_awlen,
    shell_ddr_M00_AXI_awlock,
    shell_ddr_M00_AXI_awprot,
    shell_ddr_M00_AXI_awqos,
    shell_ddr_M00_AXI_awready,
    shell_ddr_M00_AXI_awregion,
    shell_ddr_M00_AXI_awsize,
    shell_ddr_M00_AXI_awvalid,
    shell_ddr_M00_AXI_bready,
    shell_ddr_M00_AXI_bresp,
    shell_ddr_M00_AXI_bvalid,
    shell_ddr_M00_AXI_rdata,
    shell_ddr_M00_AXI_rlast,
    shell_ddr_M00_AXI_rready,
    shell_ddr_M00_AXI_rresp,
    shell_ddr_M00_AXI_rvalid,
    shell_ddr_M00_AXI_wdata,
    shell_ddr_M00_AXI_wlast,
    shell_ddr_M00_AXI_wready,
    shell_ddr_M00_AXI_wstrb,
    shell_ddr_M00_AXI_wvalid,
    shell_ddr_reverse_fw_intr,
    slice_clk,
    slice_clk_locked,
    softhub_rst_n,
    vnr2p_dcm_dcm_af,
    vnr2p_dcm_dcm_mdata,
    vnr2p_dcm_dcm_meop,
    vnr2p_dcm_dcm_msop,
    vnr2p_dcm_dcm_mtype,
    vnr2p_dcm_dcm_vld,
    vnr2p_icsb_icsb_af,
    vnr2p_icsb_icsb_chan,
    vnr2p_icsb_icsb_data,
    vnr2p_icsb_icsb_eop,
    vnr2p_icsb_icsb_eop_mty,
    vnr2p_icsb_icsb_err,
    vnr2p_icsb_icsb_sop,
    vnr2p_icsb_icsb_vld,
    vnt2p_dcm_dcm_af,
    vnt2p_dcm_dcm_mdata,
    vnt2p_dcm_dcm_meop,
    vnt2p_dcm_dcm_msop,
    vnt2p_dcm_dcm_mtype,
    vnt2p_dcm_dcm_vld,
    vnt2p_icsb_icsb_af,
    vnt2p_icsb_icsb_chan,
    vnt2p_icsb_icsb_data,
    vnt2p_icsb_icsb_eop,
    vnt2p_icsb_icsb_eop_mty,
    vnt2p_icsb_icsb_err,
    vnt2p_icsb_icsb_sop,
    vnt2p_icsb_icsb_vld);
  input axil_clk_locked;
  input clkwiz_kernel_clk_out1;
  input ddr0_clk;
  input ddr0_resetn;
  input m0_bscan_bscanid_en;
  input m0_bscan_capture;
  input m0_bscan_drck;
  input m0_bscan_reset;
  input m0_bscan_runtest;
  input m0_bscan_sel;
  input m0_bscan_shift;
  input m0_bscan_tck;
  input m0_bscan_tdi;
  output m0_bscan_tdo;
  input m0_bscan_tms;
  input m0_bscan_update;
  input mae2p_dcm_dcm_af;
  output [15:0]mae2p_dcm_dcm_mdata;
  output mae2p_dcm_dcm_meop;
  output mae2p_dcm_dcm_msop;
  output [3:0]mae2p_dcm_dcm_mtype;
  output mae2p_dcm_dcm_vld;
  output [0:0]mae2p_icsb_icsb_af;
  input [0:0]mae2p_icsb_icsb_chan;
  input [1023:0]mae2p_icsb_icsb_data;
  input mae2p_icsb_icsb_eop;
  input [6:0]mae2p_icsb_icsb_eop_mty;
  input [1:0]mae2p_icsb_icsb_err;
  input mae2p_icsb_icsb_sop;
  input mae2p_icsb_icsb_vld;
  input [0:0]p2mae_icsb_icsb_af;
  output [0:0]p2mae_icsb_icsb_chan;
  output [1023:0]p2mae_icsb_icsb_data;
  output p2mae_icsb_icsb_eop;
  output [6:0]p2mae_icsb_icsb_eop_mty;
  output [1:0]p2mae_icsb_icsb_err;
  output p2mae_icsb_icsb_sop;
  output p2mae_icsb_icsb_vld;
  input [5:0]p2mae_rd_notify_notify_msg;
  input p2mae_rd_notify_notify_vld;
  output [19:0]p2mae_wr_notify_notify_msg;
  output p2mae_wr_notify_notify_vld;
  input [1:0]p2vnr_icsb_icsb_af;
  output [0:0]p2vnr_icsb_icsb_chan;
  output [511:0]p2vnr_icsb_icsb_data;
  output p2vnr_icsb_icsb_eop;
  output [5:0]p2vnr_icsb_icsb_eop_mty;
  output [1:0]p2vnr_icsb_icsb_err;
  output p2vnr_icsb_icsb_sop;
  output p2vnr_icsb_icsb_vld;
  input [5:0]p2vnr_rd_notify_notify_msg;
  input p2vnr_rd_notify_notify_vld;
  output [19:0]p2vnr_wr_notify_notify_msg;
  output p2vnr_wr_notify_notify_vld;
  input [0:0]p2vnt_icsb_icsb_af;
  output [0:0]p2vnt_icsb_icsb_chan;
  output [511:0]p2vnt_icsb_icsb_data;
  output p2vnt_icsb_icsb_eop;
  output [5:0]p2vnt_icsb_icsb_eop_mty;
  output [1:0]p2vnt_icsb_icsb_err;
  output p2vnt_icsb_icsb_sop;
  output p2vnt_icsb_icsb_vld;
  input [5:0]p2vnt_rd_notify_notify_msg;
  input p2vnt_rd_notify_notify_vld;
  output [19:0]p2vnt_wr_notify_notify_msg;
  output p2vnt_wr_notify_notify_vld;
  input plugin_axil_aclk;
  input [31:0]plugin_cfg_axil_araddr;
  input [2:0]plugin_cfg_axil_arprot;
  output [0:0]plugin_cfg_axil_arready;
  input [0:0]plugin_cfg_axil_arvalid;
  input [31:0]plugin_cfg_axil_awaddr;
  input [2:0]plugin_cfg_axil_awprot;
  output [0:0]plugin_cfg_axil_awready;
  input [0:0]plugin_cfg_axil_awvalid;
  input [0:0]plugin_cfg_axil_bready;
  output [1:0]plugin_cfg_axil_bresp;
  output [0:0]plugin_cfg_axil_bvalid;
  output [31:0]plugin_cfg_axil_rdata;
  input [0:0]plugin_cfg_axil_rready;
  output [1:0]plugin_cfg_axil_rresp;
  output [0:0]plugin_cfg_axil_rvalid;
  input [31:0]plugin_cfg_axil_wdata;
  output [0:0]plugin_cfg_axil_wready;
  input [3:0]plugin_cfg_axil_wstrb;
  input [0:0]plugin_cfg_axil_wvalid;
  input plugin_clk_locked;
  output plugin_fw_intr;
  input reset_kernel_pr;
  output [31:0]shell_ddr_M00_AXI_araddr;
  output [1:0]shell_ddr_M00_AXI_arburst;
  output [3:0]shell_ddr_M00_AXI_arcache;
  output [7:0]shell_ddr_M00_AXI_arlen;
  output [0:0]shell_ddr_M00_AXI_arlock;
  output [2:0]shell_ddr_M00_AXI_arprot;
  output [3:0]shell_ddr_M00_AXI_arqos;
  input shell_ddr_M00_AXI_arready;
  output [3:0]shell_ddr_M00_AXI_arregion;
  output [2:0]shell_ddr_M00_AXI_arsize;
  output shell_ddr_M00_AXI_arvalid;
  output [31:0]shell_ddr_M00_AXI_awaddr;
  output [1:0]shell_ddr_M00_AXI_awburst;
  output [3:0]shell_ddr_M00_AXI_awcache;
  output [7:0]shell_ddr_M00_AXI_awlen;
  output [0:0]shell_ddr_M00_AXI_awlock;
  output [2:0]shell_ddr_M00_AXI_awprot;
  output [3:0]shell_ddr_M00_AXI_awqos;
  input shell_ddr_M00_AXI_awready;
  output [3:0]shell_ddr_M00_AXI_awregion;
  output [2:0]shell_ddr_M00_AXI_awsize;
  output shell_ddr_M00_AXI_awvalid;
  output shell_ddr_M00_AXI_bready;
  input [1:0]shell_ddr_M00_AXI_bresp;
  input shell_ddr_M00_AXI_bvalid;
  input [511:0]shell_ddr_M00_AXI_rdata;
  input shell_ddr_M00_AXI_rlast;
  output shell_ddr_M00_AXI_rready;
  input [1:0]shell_ddr_M00_AXI_rresp;
  input shell_ddr_M00_AXI_rvalid;
  output [511:0]shell_ddr_M00_AXI_wdata;
  output shell_ddr_M00_AXI_wlast;
  input shell_ddr_M00_AXI_wready;
  output [63:0]shell_ddr_M00_AXI_wstrb;
  output shell_ddr_M00_AXI_wvalid;
  output shell_ddr_reverse_fw_intr;
  input slice_clk;
  input slice_clk_locked;
  input softhub_rst_n;
  input vnr2p_dcm_dcm_af;
  output [15:0]vnr2p_dcm_dcm_mdata;
  output vnr2p_dcm_dcm_meop;
  output vnr2p_dcm_dcm_msop;
  output [3:0]vnr2p_dcm_dcm_mtype;
  output vnr2p_dcm_dcm_vld;
  output [0:0]vnr2p_icsb_icsb_af;
  input [0:0]vnr2p_icsb_icsb_chan;
  input [511:0]vnr2p_icsb_icsb_data;
  input vnr2p_icsb_icsb_eop;
  input [5:0]vnr2p_icsb_icsb_eop_mty;
  input [1:0]vnr2p_icsb_icsb_err;
  input vnr2p_icsb_icsb_sop;
  input vnr2p_icsb_icsb_vld;
  input vnt2p_dcm_dcm_af;
  output [15:0]vnt2p_dcm_dcm_mdata;
  output vnt2p_dcm_dcm_meop;
  output vnt2p_dcm_dcm_msop;
  output [3:0]vnt2p_dcm_dcm_mtype;
  output vnt2p_dcm_dcm_vld;
  output [0:0]vnt2p_icsb_icsb_af;
  input [0:0]vnt2p_icsb_icsb_chan;
  input [511:0]vnt2p_icsb_icsb_data;
  input vnt2p_icsb_icsb_eop;
  input [5:0]vnt2p_icsb_icsb_eop_mty;
  input [1:0]vnt2p_icsb_icsb_err;
  input vnt2p_icsb_icsb_sop;
  input vnt2p_icsb_icsb_vld;

  wire axil_clk_locked;
  wire clkwiz_kernel_clk_out1;
  wire ddr0_clk;
  wire ddr0_resetn;
  wire m0_bscan_bscanid_en;
  wire m0_bscan_capture;
  wire m0_bscan_drck;
  wire m0_bscan_reset;
  wire m0_bscan_runtest;
  wire m0_bscan_sel;
  wire m0_bscan_shift;
  wire m0_bscan_tck;
  wire m0_bscan_tdi;
  wire m0_bscan_tdo;
  wire m0_bscan_tms;
  wire m0_bscan_update;
  wire mae2p_dcm_dcm_af;
  wire [15:0]mae2p_dcm_dcm_mdata;
  wire mae2p_dcm_dcm_meop;
  wire mae2p_dcm_dcm_msop;
  wire [3:0]mae2p_dcm_dcm_mtype;
  wire mae2p_dcm_dcm_vld;
  wire [0:0]mae2p_icsb_icsb_af;
  wire [0:0]mae2p_icsb_icsb_chan;
  wire [1023:0]mae2p_icsb_icsb_data;
  wire mae2p_icsb_icsb_eop;
  wire [6:0]mae2p_icsb_icsb_eop_mty;
  wire [1:0]mae2p_icsb_icsb_err;
  wire mae2p_icsb_icsb_sop;
  wire mae2p_icsb_icsb_vld;
  wire [0:0]p2mae_icsb_icsb_af;
  wire [0:0]p2mae_icsb_icsb_chan;
  wire [1023:0]p2mae_icsb_icsb_data;
  wire p2mae_icsb_icsb_eop;
  wire [6:0]p2mae_icsb_icsb_eop_mty;
  wire [1:0]p2mae_icsb_icsb_err;
  wire p2mae_icsb_icsb_sop;
  wire p2mae_icsb_icsb_vld;
  wire [5:0]p2mae_rd_notify_notify_msg;
  wire p2mae_rd_notify_notify_vld;
  wire [19:0]p2mae_wr_notify_notify_msg;
  wire p2mae_wr_notify_notify_vld;
  wire [1:0]p2vnr_icsb_icsb_af;
  wire [0:0]p2vnr_icsb_icsb_chan;
  wire [511:0]p2vnr_icsb_icsb_data;
  wire p2vnr_icsb_icsb_eop;
  wire [5:0]p2vnr_icsb_icsb_eop_mty;
  wire [1:0]p2vnr_icsb_icsb_err;
  wire p2vnr_icsb_icsb_sop;
  wire p2vnr_icsb_icsb_vld;
  wire [5:0]p2vnr_rd_notify_notify_msg;
  wire p2vnr_rd_notify_notify_vld;
  wire [19:0]p2vnr_wr_notify_notify_msg;
  wire p2vnr_wr_notify_notify_vld;
  wire [0:0]p2vnt_icsb_icsb_af;
  wire [0:0]p2vnt_icsb_icsb_chan;
  wire [511:0]p2vnt_icsb_icsb_data;
  wire p2vnt_icsb_icsb_eop;
  wire [5:0]p2vnt_icsb_icsb_eop_mty;
  wire [1:0]p2vnt_icsb_icsb_err;
  wire p2vnt_icsb_icsb_sop;
  wire p2vnt_icsb_icsb_vld;
  wire [5:0]p2vnt_rd_notify_notify_msg;
  wire p2vnt_rd_notify_notify_vld;
  wire [19:0]p2vnt_wr_notify_notify_msg;
  wire p2vnt_wr_notify_notify_vld;
  wire plugin_axil_aclk;
  wire [31:0]plugin_cfg_axil_araddr;
  wire [2:0]plugin_cfg_axil_arprot;
  wire [0:0]plugin_cfg_axil_arready;
  wire [0:0]plugin_cfg_axil_arvalid;
  wire [31:0]plugin_cfg_axil_awaddr;
  wire [2:0]plugin_cfg_axil_awprot;
  wire [0:0]plugin_cfg_axil_awready;
  wire [0:0]plugin_cfg_axil_awvalid;
  wire [0:0]plugin_cfg_axil_bready;
  wire [1:0]plugin_cfg_axil_bresp;
  wire [0:0]plugin_cfg_axil_bvalid;
  wire [31:0]plugin_cfg_axil_rdata;
  wire [0:0]plugin_cfg_axil_rready;
  wire [1:0]plugin_cfg_axil_rresp;
  wire [0:0]plugin_cfg_axil_rvalid;
  wire [31:0]plugin_cfg_axil_wdata;
  wire [0:0]plugin_cfg_axil_wready;
  wire [3:0]plugin_cfg_axil_wstrb;
  wire [0:0]plugin_cfg_axil_wvalid;
  wire plugin_clk_locked;
  wire plugin_fw_intr;
  wire reset_kernel_pr;
  wire [31:0]shell_ddr_M00_AXI_araddr;
  wire [1:0]shell_ddr_M00_AXI_arburst;
  wire [3:0]shell_ddr_M00_AXI_arcache;
  wire [7:0]shell_ddr_M00_AXI_arlen;
  wire [0:0]shell_ddr_M00_AXI_arlock;
  wire [2:0]shell_ddr_M00_AXI_arprot;
  wire [3:0]shell_ddr_M00_AXI_arqos;
  wire shell_ddr_M00_AXI_arready;
  wire [3:0]shell_ddr_M00_AXI_arregion;
  wire [2:0]shell_ddr_M00_AXI_arsize;
  wire shell_ddr_M00_AXI_arvalid;
  wire [31:0]shell_ddr_M00_AXI_awaddr;
  wire [1:0]shell_ddr_M00_AXI_awburst;
  wire [3:0]shell_ddr_M00_AXI_awcache;
  wire [7:0]shell_ddr_M00_AXI_awlen;
  wire [0:0]shell_ddr_M00_AXI_awlock;
  wire [2:0]shell_ddr_M00_AXI_awprot;
  wire [3:0]shell_ddr_M00_AXI_awqos;
  wire shell_ddr_M00_AXI_awready;
  wire [3:0]shell_ddr_M00_AXI_awregion;
  wire [2:0]shell_ddr_M00_AXI_awsize;
  wire shell_ddr_M00_AXI_awvalid;
  wire shell_ddr_M00_AXI_bready;
  wire [1:0]shell_ddr_M00_AXI_bresp;
  wire shell_ddr_M00_AXI_bvalid;
  wire [511:0]shell_ddr_M00_AXI_rdata;
  wire shell_ddr_M00_AXI_rlast;
  wire shell_ddr_M00_AXI_rready;
  wire [1:0]shell_ddr_M00_AXI_rresp;
  wire shell_ddr_M00_AXI_rvalid;
  wire [511:0]shell_ddr_M00_AXI_wdata;
  wire shell_ddr_M00_AXI_wlast;
  wire shell_ddr_M00_AXI_wready;
  wire [63:0]shell_ddr_M00_AXI_wstrb;
  wire shell_ddr_M00_AXI_wvalid;
  wire shell_ddr_reverse_fw_intr;
  wire slice_clk;
  wire slice_clk_locked;
  wire softhub_rst_n;
  wire vnr2p_dcm_dcm_af;
  wire [15:0]vnr2p_dcm_dcm_mdata;
  wire vnr2p_dcm_dcm_meop;
  wire vnr2p_dcm_dcm_msop;
  wire [3:0]vnr2p_dcm_dcm_mtype;
  wire vnr2p_dcm_dcm_vld;
  wire [0:0]vnr2p_icsb_icsb_af;
  wire [0:0]vnr2p_icsb_icsb_chan;
  wire [511:0]vnr2p_icsb_icsb_data;
  wire vnr2p_icsb_icsb_eop;
  wire [5:0]vnr2p_icsb_icsb_eop_mty;
  wire [1:0]vnr2p_icsb_icsb_err;
  wire vnr2p_icsb_icsb_sop;
  wire vnr2p_icsb_icsb_vld;
  wire vnt2p_dcm_dcm_af;
  wire [15:0]vnt2p_dcm_dcm_mdata;
  wire vnt2p_dcm_dcm_meop;
  wire vnt2p_dcm_dcm_msop;
  wire [3:0]vnt2p_dcm_dcm_mtype;
  wire vnt2p_dcm_dcm_vld;
  wire [0:0]vnt2p_icsb_icsb_af;
  wire [0:0]vnt2p_icsb_icsb_chan;
  wire [511:0]vnt2p_icsb_icsb_data;
  wire vnt2p_icsb_icsb_eop;
  wire [5:0]vnt2p_icsb_icsb_eop_mty;
  wire [1:0]vnt2p_icsb_icsb_err;
  wire vnt2p_icsb_icsb_sop;
  wire vnt2p_icsb_icsb_vld;

  pfm_dynamic pfm_dynamic_i
       (.axil_clk_locked(axil_clk_locked),
        .clkwiz_kernel_clk_out1(clkwiz_kernel_clk_out1),
        .ddr0_clk(ddr0_clk),
        .ddr0_resetn(ddr0_resetn),
        .m0_bscan_bscanid_en(m0_bscan_bscanid_en),
        .m0_bscan_capture(m0_bscan_capture),
        .m0_bscan_drck(m0_bscan_drck),
        .m0_bscan_reset(m0_bscan_reset),
        .m0_bscan_runtest(m0_bscan_runtest),
        .m0_bscan_sel(m0_bscan_sel),
        .m0_bscan_shift(m0_bscan_shift),
        .m0_bscan_tck(m0_bscan_tck),
        .m0_bscan_tdi(m0_bscan_tdi),
        .m0_bscan_tdo(m0_bscan_tdo),
        .m0_bscan_tms(m0_bscan_tms),
        .m0_bscan_update(m0_bscan_update),
        .mae2p_dcm_dcm_af(mae2p_dcm_dcm_af),
        .mae2p_dcm_dcm_mdata(mae2p_dcm_dcm_mdata),
        .mae2p_dcm_dcm_meop(mae2p_dcm_dcm_meop),
        .mae2p_dcm_dcm_msop(mae2p_dcm_dcm_msop),
        .mae2p_dcm_dcm_mtype(mae2p_dcm_dcm_mtype),
        .mae2p_dcm_dcm_vld(mae2p_dcm_dcm_vld),
        .mae2p_icsb_icsb_af(mae2p_icsb_icsb_af),
        .mae2p_icsb_icsb_chan(mae2p_icsb_icsb_chan),
        .mae2p_icsb_icsb_data(mae2p_icsb_icsb_data),
        .mae2p_icsb_icsb_eop(mae2p_icsb_icsb_eop),
        .mae2p_icsb_icsb_eop_mty(mae2p_icsb_icsb_eop_mty),
        .mae2p_icsb_icsb_err(mae2p_icsb_icsb_err),
        .mae2p_icsb_icsb_sop(mae2p_icsb_icsb_sop),
        .mae2p_icsb_icsb_vld(mae2p_icsb_icsb_vld),
        .p2mae_icsb_icsb_af(p2mae_icsb_icsb_af),
        .p2mae_icsb_icsb_chan(p2mae_icsb_icsb_chan),
        .p2mae_icsb_icsb_data(p2mae_icsb_icsb_data),
        .p2mae_icsb_icsb_eop(p2mae_icsb_icsb_eop),
        .p2mae_icsb_icsb_eop_mty(p2mae_icsb_icsb_eop_mty),
        .p2mae_icsb_icsb_err(p2mae_icsb_icsb_err),
        .p2mae_icsb_icsb_sop(p2mae_icsb_icsb_sop),
        .p2mae_icsb_icsb_vld(p2mae_icsb_icsb_vld),
        .p2mae_rd_notify_notify_msg(p2mae_rd_notify_notify_msg),
        .p2mae_rd_notify_notify_vld(p2mae_rd_notify_notify_vld),
        .p2mae_wr_notify_notify_msg(p2mae_wr_notify_notify_msg),
        .p2mae_wr_notify_notify_vld(p2mae_wr_notify_notify_vld),
        .p2vnr_icsb_icsb_af(p2vnr_icsb_icsb_af),
        .p2vnr_icsb_icsb_chan(p2vnr_icsb_icsb_chan),
        .p2vnr_icsb_icsb_data(p2vnr_icsb_icsb_data),
        .p2vnr_icsb_icsb_eop(p2vnr_icsb_icsb_eop),
        .p2vnr_icsb_icsb_eop_mty(p2vnr_icsb_icsb_eop_mty),
        .p2vnr_icsb_icsb_err(p2vnr_icsb_icsb_err),
        .p2vnr_icsb_icsb_sop(p2vnr_icsb_icsb_sop),
        .p2vnr_icsb_icsb_vld(p2vnr_icsb_icsb_vld),
        .p2vnr_rd_notify_notify_msg(p2vnr_rd_notify_notify_msg),
        .p2vnr_rd_notify_notify_vld(p2vnr_rd_notify_notify_vld),
        .p2vnr_wr_notify_notify_msg(p2vnr_wr_notify_notify_msg),
        .p2vnr_wr_notify_notify_vld(p2vnr_wr_notify_notify_vld),
        .p2vnt_icsb_icsb_af(p2vnt_icsb_icsb_af),
        .p2vnt_icsb_icsb_chan(p2vnt_icsb_icsb_chan),
        .p2vnt_icsb_icsb_data(p2vnt_icsb_icsb_data),
        .p2vnt_icsb_icsb_eop(p2vnt_icsb_icsb_eop),
        .p2vnt_icsb_icsb_eop_mty(p2vnt_icsb_icsb_eop_mty),
        .p2vnt_icsb_icsb_err(p2vnt_icsb_icsb_err),
        .p2vnt_icsb_icsb_sop(p2vnt_icsb_icsb_sop),
        .p2vnt_icsb_icsb_vld(p2vnt_icsb_icsb_vld),
        .p2vnt_rd_notify_notify_msg(p2vnt_rd_notify_notify_msg),
        .p2vnt_rd_notify_notify_vld(p2vnt_rd_notify_notify_vld),
        .p2vnt_wr_notify_notify_msg(p2vnt_wr_notify_notify_msg),
        .p2vnt_wr_notify_notify_vld(p2vnt_wr_notify_notify_vld),
        .plugin_axil_aclk(plugin_axil_aclk),
        .plugin_cfg_axil_araddr(plugin_cfg_axil_araddr),
        .plugin_cfg_axil_arprot(plugin_cfg_axil_arprot),
        .plugin_cfg_axil_arready(plugin_cfg_axil_arready),
        .plugin_cfg_axil_arvalid(plugin_cfg_axil_arvalid),
        .plugin_cfg_axil_awaddr(plugin_cfg_axil_awaddr),
        .plugin_cfg_axil_awprot(plugin_cfg_axil_awprot),
        .plugin_cfg_axil_awready(plugin_cfg_axil_awready),
        .plugin_cfg_axil_awvalid(plugin_cfg_axil_awvalid),
        .plugin_cfg_axil_bready(plugin_cfg_axil_bready),
        .plugin_cfg_axil_bresp(plugin_cfg_axil_bresp),
        .plugin_cfg_axil_bvalid(plugin_cfg_axil_bvalid),
        .plugin_cfg_axil_rdata(plugin_cfg_axil_rdata),
        .plugin_cfg_axil_rready(plugin_cfg_axil_rready),
        .plugin_cfg_axil_rresp(plugin_cfg_axil_rresp),
        .plugin_cfg_axil_rvalid(plugin_cfg_axil_rvalid),
        .plugin_cfg_axil_wdata(plugin_cfg_axil_wdata),
        .plugin_cfg_axil_wready(plugin_cfg_axil_wready),
        .plugin_cfg_axil_wstrb(plugin_cfg_axil_wstrb),
        .plugin_cfg_axil_wvalid(plugin_cfg_axil_wvalid),
        .plugin_clk_locked(plugin_clk_locked),
        .plugin_fw_intr(plugin_fw_intr),
        .reset_kernel_pr(reset_kernel_pr),
        .shell_ddr_M00_AXI_araddr(shell_ddr_M00_AXI_araddr),
        .shell_ddr_M00_AXI_arburst(shell_ddr_M00_AXI_arburst),
        .shell_ddr_M00_AXI_arcache(shell_ddr_M00_AXI_arcache),
        .shell_ddr_M00_AXI_arlen(shell_ddr_M00_AXI_arlen),
        .shell_ddr_M00_AXI_arlock(shell_ddr_M00_AXI_arlock),
        .shell_ddr_M00_AXI_arprot(shell_ddr_M00_AXI_arprot),
        .shell_ddr_M00_AXI_arqos(shell_ddr_M00_AXI_arqos),
        .shell_ddr_M00_AXI_arready(shell_ddr_M00_AXI_arready),
        .shell_ddr_M00_AXI_arregion(shell_ddr_M00_AXI_arregion),
        .shell_ddr_M00_AXI_arsize(shell_ddr_M00_AXI_arsize),
        .shell_ddr_M00_AXI_arvalid(shell_ddr_M00_AXI_arvalid),
        .shell_ddr_M00_AXI_awaddr(shell_ddr_M00_AXI_awaddr),
        .shell_ddr_M00_AXI_awburst(shell_ddr_M00_AXI_awburst),
        .shell_ddr_M00_AXI_awcache(shell_ddr_M00_AXI_awcache),
        .shell_ddr_M00_AXI_awlen(shell_ddr_M00_AXI_awlen),
        .shell_ddr_M00_AXI_awlock(shell_ddr_M00_AXI_awlock),
        .shell_ddr_M00_AXI_awprot(shell_ddr_M00_AXI_awprot),
        .shell_ddr_M00_AXI_awqos(shell_ddr_M00_AXI_awqos),
        .shell_ddr_M00_AXI_awready(shell_ddr_M00_AXI_awready),
        .shell_ddr_M00_AXI_awregion(shell_ddr_M00_AXI_awregion),
        .shell_ddr_M00_AXI_awsize(shell_ddr_M00_AXI_awsize),
        .shell_ddr_M00_AXI_awvalid(shell_ddr_M00_AXI_awvalid),
        .shell_ddr_M00_AXI_bready(shell_ddr_M00_AXI_bready),
        .shell_ddr_M00_AXI_bresp(shell_ddr_M00_AXI_bresp),
        .shell_ddr_M00_AXI_bvalid(shell_ddr_M00_AXI_bvalid),
        .shell_ddr_M00_AXI_rdata(shell_ddr_M00_AXI_rdata),
        .shell_ddr_M00_AXI_rlast(shell_ddr_M00_AXI_rlast),
        .shell_ddr_M00_AXI_rready(shell_ddr_M00_AXI_rready),
        .shell_ddr_M00_AXI_rresp(shell_ddr_M00_AXI_rresp),
        .shell_ddr_M00_AXI_rvalid(shell_ddr_M00_AXI_rvalid),
        .shell_ddr_M00_AXI_wdata(shell_ddr_M00_AXI_wdata),
        .shell_ddr_M00_AXI_wlast(shell_ddr_M00_AXI_wlast),
        .shell_ddr_M00_AXI_wready(shell_ddr_M00_AXI_wready),
        .shell_ddr_M00_AXI_wstrb(shell_ddr_M00_AXI_wstrb),
        .shell_ddr_M00_AXI_wvalid(shell_ddr_M00_AXI_wvalid),
        .shell_ddr_reverse_fw_intr(shell_ddr_reverse_fw_intr),
        .slice_clk(slice_clk),
        .slice_clk_locked(slice_clk_locked),
        .softhub_rst_n(softhub_rst_n),
        .vnr2p_dcm_dcm_af(vnr2p_dcm_dcm_af),
        .vnr2p_dcm_dcm_mdata(vnr2p_dcm_dcm_mdata),
        .vnr2p_dcm_dcm_meop(vnr2p_dcm_dcm_meop),
        .vnr2p_dcm_dcm_msop(vnr2p_dcm_dcm_msop),
        .vnr2p_dcm_dcm_mtype(vnr2p_dcm_dcm_mtype),
        .vnr2p_dcm_dcm_vld(vnr2p_dcm_dcm_vld),
        .vnr2p_icsb_icsb_af(vnr2p_icsb_icsb_af),
        .vnr2p_icsb_icsb_chan(vnr2p_icsb_icsb_chan),
        .vnr2p_icsb_icsb_data(vnr2p_icsb_icsb_data),
        .vnr2p_icsb_icsb_eop(vnr2p_icsb_icsb_eop),
        .vnr2p_icsb_icsb_eop_mty(vnr2p_icsb_icsb_eop_mty),
        .vnr2p_icsb_icsb_err(vnr2p_icsb_icsb_err),
        .vnr2p_icsb_icsb_sop(vnr2p_icsb_icsb_sop),
        .vnr2p_icsb_icsb_vld(vnr2p_icsb_icsb_vld),
        .vnt2p_dcm_dcm_af(vnt2p_dcm_dcm_af),
        .vnt2p_dcm_dcm_mdata(vnt2p_dcm_dcm_mdata),
        .vnt2p_dcm_dcm_meop(vnt2p_dcm_dcm_meop),
        .vnt2p_dcm_dcm_msop(vnt2p_dcm_dcm_msop),
        .vnt2p_dcm_dcm_mtype(vnt2p_dcm_dcm_mtype),
        .vnt2p_dcm_dcm_vld(vnt2p_dcm_dcm_vld),
        .vnt2p_icsb_icsb_af(vnt2p_icsb_icsb_af),
        .vnt2p_icsb_icsb_chan(vnt2p_icsb_icsb_chan),
        .vnt2p_icsb_icsb_data(vnt2p_icsb_icsb_data),
        .vnt2p_icsb_icsb_eop(vnt2p_icsb_icsb_eop),
        .vnt2p_icsb_icsb_eop_mty(vnt2p_icsb_icsb_eop_mty),
        .vnt2p_icsb_icsb_err(vnt2p_icsb_icsb_err),
        .vnt2p_icsb_icsb_sop(vnt2p_icsb_icsb_sop),
        .vnt2p_icsb_icsb_vld(vnt2p_icsb_icsb_vld));
endmodule
