// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.1 (lin64) Build 3247384 Thu Jun 10 19:36:07 MDT 2021
// Date        : Wed Jan 18 02:56:41 2023
// Host        : escad-smartnic-000 running 64-bit Ubuntu 20.04.5 LTS
// Command     : write_verilog -force -mode funcsim
//               /home/yuanm2/project/smartnic_plugin_developer_kit-v1.0.0-7.213/example_plugins/uninet-encap/build/_x/link/vivado/vpl/prj/prj.gen/my_rm/bd/pfm_dynamic/pfm_dynamic_sim_netlist.v
// Design      : pfm_dynamic
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xcu26-vsva1365-2LV-e
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* HW_HANDOFF = "pfm_dynamic.hwdef" *) 
(* NotValidForBitStream *)
module pfm_dynamic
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
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.CLKWIZ_KERNEL_CLK_OUT1 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.CLKWIZ_KERNEL_CLK_OUT1, CLK_DOMAIN pfm_dynamic_clkwiz_kernel_clk_out1, FREQ_HZ 250000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.000" *) input clkwiz_kernel_clk_out1;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.DDR0_CLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.DDR0_CLK, ASSOCIATED_BUSIF shell_ddr_M00_AXI, CLK_DOMAIN pfm_dynamic_ddr0_clk, FREQ_HZ 300000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.000" *) input ddr0_clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.DDR0_RESETN RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.DDR0_RESETN, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input ddr0_resetn;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bscan:1.0 m0_bscan BSCANID_EN" *) input m0_bscan_bscanid_en;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bscan:1.0 m0_bscan CAPTURE" *) input m0_bscan_capture;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bscan:1.0 m0_bscan DRCK" *) input m0_bscan_drck;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bscan:1.0 m0_bscan RESET" *) input m0_bscan_reset;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bscan:1.0 m0_bscan RUNTEST" *) input m0_bscan_runtest;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bscan:1.0 m0_bscan SEL" *) input m0_bscan_sel;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bscan:1.0 m0_bscan SHIFT" *) input m0_bscan_shift;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bscan:1.0 m0_bscan TCK" *) input m0_bscan_tck;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bscan:1.0 m0_bscan TDI" *) input m0_bscan_tdi;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bscan:1.0 m0_bscan TDO" *) output m0_bscan_tdo;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bscan:1.0 m0_bscan TMS" *) input m0_bscan_tms;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bscan:1.0 m0_bscan UPDATE" *) input m0_bscan_update;
  (* X_INTERFACE_INFO = "xilinx:interface:dcm:1.0 mae2p_dcm dcm_af" *) input mae2p_dcm_dcm_af;
  (* X_INTERFACE_INFO = "xilinx:interface:dcm:1.0 mae2p_dcm dcm_mdata" *) output [15:0]mae2p_dcm_dcm_mdata;
  (* X_INTERFACE_INFO = "xilinx:interface:dcm:1.0 mae2p_dcm dcm_meop" *) output mae2p_dcm_dcm_meop;
  (* X_INTERFACE_INFO = "xilinx:interface:dcm:1.0 mae2p_dcm dcm_msop" *) output mae2p_dcm_dcm_msop;
  (* X_INTERFACE_INFO = "xilinx:interface:dcm:1.0 mae2p_dcm dcm_mtype" *) output [3:0]mae2p_dcm_dcm_mtype;
  (* X_INTERFACE_INFO = "xilinx:interface:dcm:1.0 mae2p_dcm dcm_vld" *) output mae2p_dcm_dcm_vld;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 mae2p_icsb icsb_af" *) output [0:0]mae2p_icsb_icsb_af;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 mae2p_icsb icsb_chan" *) input [0:0]mae2p_icsb_icsb_chan;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 mae2p_icsb icsb_data" *) input [1023:0]mae2p_icsb_icsb_data;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 mae2p_icsb icsb_eop" *) input mae2p_icsb_icsb_eop;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 mae2p_icsb icsb_eop_mty" *) input [6:0]mae2p_icsb_icsb_eop_mty;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 mae2p_icsb icsb_err" *) input [1:0]mae2p_icsb_icsb_err;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 mae2p_icsb icsb_sop" *) input mae2p_icsb_icsb_sop;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 mae2p_icsb icsb_vld" *) input mae2p_icsb_icsb_vld;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 p2mae_icsb icsb_af" *) input [0:0]p2mae_icsb_icsb_af;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 p2mae_icsb icsb_chan" *) output [0:0]p2mae_icsb_icsb_chan;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 p2mae_icsb icsb_data" *) output [1023:0]p2mae_icsb_icsb_data;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 p2mae_icsb icsb_eop" *) output p2mae_icsb_icsb_eop;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 p2mae_icsb icsb_eop_mty" *) output [6:0]p2mae_icsb_icsb_eop_mty;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 p2mae_icsb icsb_err" *) output [1:0]p2mae_icsb_icsb_err;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 p2mae_icsb icsb_sop" *) output p2mae_icsb_icsb_sop;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 p2mae_icsb icsb_vld" *) output p2mae_icsb_icsb_vld;
  (* X_INTERFACE_INFO = "xilinx:interface:notify:1.0 p2mae_rd_notify notify_msg" *) input [5:0]p2mae_rd_notify_notify_msg;
  (* X_INTERFACE_INFO = "xilinx:interface:notify:1.0 p2mae_rd_notify notify_vld" *) input p2mae_rd_notify_notify_vld;
  (* X_INTERFACE_INFO = "xilinx:interface:notify:1.0 p2mae_wr_notify notify_msg" *) output [19:0]p2mae_wr_notify_notify_msg;
  (* X_INTERFACE_INFO = "xilinx:interface:notify:1.0 p2mae_wr_notify notify_vld" *) output p2mae_wr_notify_notify_vld;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 p2vnr_icsb icsb_af" *) input [1:0]p2vnr_icsb_icsb_af;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 p2vnr_icsb icsb_chan" *) output [0:0]p2vnr_icsb_icsb_chan;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 p2vnr_icsb icsb_data" *) output [511:0]p2vnr_icsb_icsb_data;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 p2vnr_icsb icsb_eop" *) output p2vnr_icsb_icsb_eop;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 p2vnr_icsb icsb_eop_mty" *) output [5:0]p2vnr_icsb_icsb_eop_mty;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 p2vnr_icsb icsb_err" *) output [1:0]p2vnr_icsb_icsb_err;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 p2vnr_icsb icsb_sop" *) output p2vnr_icsb_icsb_sop;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 p2vnr_icsb icsb_vld" *) output p2vnr_icsb_icsb_vld;
  (* X_INTERFACE_INFO = "xilinx:interface:notify:1.0 p2vnr_rd_notify notify_msg" *) input [5:0]p2vnr_rd_notify_notify_msg;
  (* X_INTERFACE_INFO = "xilinx:interface:notify:1.0 p2vnr_rd_notify notify_vld" *) input p2vnr_rd_notify_notify_vld;
  (* X_INTERFACE_INFO = "xilinx:interface:notify:1.0 p2vnr_wr_notify notify_msg" *) output [19:0]p2vnr_wr_notify_notify_msg;
  (* X_INTERFACE_INFO = "xilinx:interface:notify:1.0 p2vnr_wr_notify notify_vld" *) output p2vnr_wr_notify_notify_vld;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 p2vnt_icsb icsb_af" *) input [0:0]p2vnt_icsb_icsb_af;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 p2vnt_icsb icsb_chan" *) output [0:0]p2vnt_icsb_icsb_chan;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 p2vnt_icsb icsb_data" *) output [511:0]p2vnt_icsb_icsb_data;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 p2vnt_icsb icsb_eop" *) output p2vnt_icsb_icsb_eop;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 p2vnt_icsb icsb_eop_mty" *) output [5:0]p2vnt_icsb_icsb_eop_mty;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 p2vnt_icsb icsb_err" *) output [1:0]p2vnt_icsb_icsb_err;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 p2vnt_icsb icsb_sop" *) output p2vnt_icsb_icsb_sop;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 p2vnt_icsb icsb_vld" *) output p2vnt_icsb_icsb_vld;
  (* X_INTERFACE_INFO = "xilinx:interface:notify:1.0 p2vnt_rd_notify notify_msg" *) input [5:0]p2vnt_rd_notify_notify_msg;
  (* X_INTERFACE_INFO = "xilinx:interface:notify:1.0 p2vnt_rd_notify notify_vld" *) input p2vnt_rd_notify_notify_vld;
  (* X_INTERFACE_INFO = "xilinx:interface:notify:1.0 p2vnt_wr_notify notify_msg" *) output [19:0]p2vnt_wr_notify_notify_msg;
  (* X_INTERFACE_INFO = "xilinx:interface:notify:1.0 p2vnt_wr_notify notify_vld" *) output p2vnt_wr_notify_notify_vld;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.PLUGIN_AXIL_ACLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.PLUGIN_AXIL_ACLK, ASSOCIATED_BUSIF plugin_cfg_axil, CLK_DOMAIN pfm_dynamic_plugin_axil_aclk, FREQ_HZ 50000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.000" *) input plugin_axil_aclk;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 plugin_cfg_axil ARADDR" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME plugin_cfg_axil, ADDR_WIDTH 32, ARUSER_WIDTH 0, AWUSER_WIDTH 0, BUSER_WIDTH 0, CLK_DOMAIN pfm_dynamic_plugin_axil_aclk, DATA_WIDTH 32, FREQ_HZ 50000000, HAS_BRESP 1, HAS_BURST 0, HAS_CACHE 0, HAS_LOCK 0, HAS_PROT 1, HAS_QOS 0, HAS_REGION 0, HAS_RRESP 1, HAS_WSTRB 1, ID_WIDTH 0, INSERT_VIP 0, MAX_BURST_LENGTH 1, NUM_READ_OUTSTANDING 1, NUM_READ_THREADS 1, NUM_WRITE_OUTSTANDING 1, NUM_WRITE_THREADS 1, PHASE 0.000, PROTOCOL AXI4LITE, READ_WRITE_MODE READ_WRITE, RUSER_BITS_PER_BYTE 0, RUSER_WIDTH 0, SUPPORTS_NARROW_BURST 0, WUSER_BITS_PER_BYTE 0, WUSER_WIDTH 0" *) input [31:0]plugin_cfg_axil_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 plugin_cfg_axil ARPROT" *) input [2:0]plugin_cfg_axil_arprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 plugin_cfg_axil ARREADY" *) output [0:0]plugin_cfg_axil_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 plugin_cfg_axil ARVALID" *) input [0:0]plugin_cfg_axil_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 plugin_cfg_axil AWADDR" *) input [31:0]plugin_cfg_axil_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 plugin_cfg_axil AWPROT" *) input [2:0]plugin_cfg_axil_awprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 plugin_cfg_axil AWREADY" *) output [0:0]plugin_cfg_axil_awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 plugin_cfg_axil AWVALID" *) input [0:0]plugin_cfg_axil_awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 plugin_cfg_axil BREADY" *) input [0:0]plugin_cfg_axil_bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 plugin_cfg_axil BRESP" *) output [1:0]plugin_cfg_axil_bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 plugin_cfg_axil BVALID" *) output [0:0]plugin_cfg_axil_bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 plugin_cfg_axil RDATA" *) output [31:0]plugin_cfg_axil_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 plugin_cfg_axil RREADY" *) input [0:0]plugin_cfg_axil_rready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 plugin_cfg_axil RRESP" *) output [1:0]plugin_cfg_axil_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 plugin_cfg_axil RVALID" *) output [0:0]plugin_cfg_axil_rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 plugin_cfg_axil WDATA" *) input [31:0]plugin_cfg_axil_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 plugin_cfg_axil WREADY" *) output [0:0]plugin_cfg_axil_wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 plugin_cfg_axil WSTRB" *) input [3:0]plugin_cfg_axil_wstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 plugin_cfg_axil WVALID" *) input [0:0]plugin_cfg_axil_wvalid;
  input plugin_clk_locked;
  output plugin_fw_intr;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.RESET_KERNEL_PR RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.RESET_KERNEL_PR, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input reset_kernel_pr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI ARADDR" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME shell_ddr_M00_AXI, ADDR_WIDTH 32, ARUSER_WIDTH 0, AWUSER_WIDTH 0, BUSER_WIDTH 0, CLK_DOMAIN pfm_dynamic_ddr0_clk, DATA_WIDTH 512, FREQ_HZ 300000000, HAS_BRESP 1, HAS_BURST 1, HAS_CACHE 1, HAS_LOCK 1, HAS_PROT 1, HAS_QOS 1, HAS_REGION 1, HAS_RRESP 1, HAS_WSTRB 1, ID_WIDTH 0, INSERT_VIP 0, MAX_BURST_LENGTH 256, NUM_READ_OUTSTANDING 2, NUM_READ_THREADS 1, NUM_WRITE_OUTSTANDING 2, NUM_WRITE_THREADS 1, PHASE 0.000, PROTOCOL AXI4, READ_WRITE_MODE READ_WRITE, RUSER_BITS_PER_BYTE 0, RUSER_WIDTH 0, SUPPORTS_NARROW_BURST 1, WUSER_BITS_PER_BYTE 0, WUSER_WIDTH 0" *) output [31:0]shell_ddr_M00_AXI_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI ARBURST" *) output [1:0]shell_ddr_M00_AXI_arburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI ARCACHE" *) output [3:0]shell_ddr_M00_AXI_arcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI ARLEN" *) output [7:0]shell_ddr_M00_AXI_arlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI ARLOCK" *) output [0:0]shell_ddr_M00_AXI_arlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI ARPROT" *) output [2:0]shell_ddr_M00_AXI_arprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI ARQOS" *) output [3:0]shell_ddr_M00_AXI_arqos;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI ARREADY" *) input shell_ddr_M00_AXI_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI ARREGION" *) output [3:0]shell_ddr_M00_AXI_arregion;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI ARSIZE" *) output [2:0]shell_ddr_M00_AXI_arsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI ARVALID" *) output shell_ddr_M00_AXI_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI AWADDR" *) output [31:0]shell_ddr_M00_AXI_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI AWBURST" *) output [1:0]shell_ddr_M00_AXI_awburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI AWCACHE" *) output [3:0]shell_ddr_M00_AXI_awcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI AWLEN" *) output [7:0]shell_ddr_M00_AXI_awlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI AWLOCK" *) output [0:0]shell_ddr_M00_AXI_awlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI AWPROT" *) output [2:0]shell_ddr_M00_AXI_awprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI AWQOS" *) output [3:0]shell_ddr_M00_AXI_awqos;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI AWREADY" *) input shell_ddr_M00_AXI_awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI AWREGION" *) output [3:0]shell_ddr_M00_AXI_awregion;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI AWSIZE" *) output [2:0]shell_ddr_M00_AXI_awsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI AWVALID" *) output shell_ddr_M00_AXI_awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI BREADY" *) output shell_ddr_M00_AXI_bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI BRESP" *) input [1:0]shell_ddr_M00_AXI_bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI BVALID" *) input shell_ddr_M00_AXI_bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI RDATA" *) input [511:0]shell_ddr_M00_AXI_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI RLAST" *) input shell_ddr_M00_AXI_rlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI RREADY" *) output shell_ddr_M00_AXI_rready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI RRESP" *) input [1:0]shell_ddr_M00_AXI_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI RVALID" *) input shell_ddr_M00_AXI_rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI WDATA" *) output [511:0]shell_ddr_M00_AXI_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI WLAST" *) output shell_ddr_M00_AXI_wlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI WREADY" *) input shell_ddr_M00_AXI_wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI WSTRB" *) output [63:0]shell_ddr_M00_AXI_wstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI WVALID" *) output shell_ddr_M00_AXI_wvalid;
  output shell_ddr_reverse_fw_intr;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.SLICE_CLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.SLICE_CLK, ASSOCIATED_RESET slice_clk_locked, CLK_DOMAIN pfm_dynamic_slice_clk, FREQ_HZ 250000000.0, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.000" *) input slice_clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.SLICE_CLK_LOCKED RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.SLICE_CLK_LOCKED, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input slice_clk_locked;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.SOFTHUB_RST_N RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.SOFTHUB_RST_N, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input softhub_rst_n;
  (* X_INTERFACE_INFO = "xilinx:interface:dcm:1.0 vnr2p_dcm dcm_af" *) input vnr2p_dcm_dcm_af;
  (* X_INTERFACE_INFO = "xilinx:interface:dcm:1.0 vnr2p_dcm dcm_mdata" *) output [15:0]vnr2p_dcm_dcm_mdata;
  (* X_INTERFACE_INFO = "xilinx:interface:dcm:1.0 vnr2p_dcm dcm_meop" *) output vnr2p_dcm_dcm_meop;
  (* X_INTERFACE_INFO = "xilinx:interface:dcm:1.0 vnr2p_dcm dcm_msop" *) output vnr2p_dcm_dcm_msop;
  (* X_INTERFACE_INFO = "xilinx:interface:dcm:1.0 vnr2p_dcm dcm_mtype" *) output [3:0]vnr2p_dcm_dcm_mtype;
  (* X_INTERFACE_INFO = "xilinx:interface:dcm:1.0 vnr2p_dcm dcm_vld" *) output vnr2p_dcm_dcm_vld;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 vnr2p_icsb icsb_af" *) output [0:0]vnr2p_icsb_icsb_af;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 vnr2p_icsb icsb_chan" *) input [0:0]vnr2p_icsb_icsb_chan;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 vnr2p_icsb icsb_data" *) input [511:0]vnr2p_icsb_icsb_data;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 vnr2p_icsb icsb_eop" *) input vnr2p_icsb_icsb_eop;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 vnr2p_icsb icsb_eop_mty" *) input [5:0]vnr2p_icsb_icsb_eop_mty;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 vnr2p_icsb icsb_err" *) input [1:0]vnr2p_icsb_icsb_err;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 vnr2p_icsb icsb_sop" *) input vnr2p_icsb_icsb_sop;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 vnr2p_icsb icsb_vld" *) input vnr2p_icsb_icsb_vld;
  (* X_INTERFACE_INFO = "xilinx:interface:dcm:1.0 vnt2p_dcm dcm_af" *) input vnt2p_dcm_dcm_af;
  (* X_INTERFACE_INFO = "xilinx:interface:dcm:1.0 vnt2p_dcm dcm_mdata" *) output [15:0]vnt2p_dcm_dcm_mdata;
  (* X_INTERFACE_INFO = "xilinx:interface:dcm:1.0 vnt2p_dcm dcm_meop" *) output vnt2p_dcm_dcm_meop;
  (* X_INTERFACE_INFO = "xilinx:interface:dcm:1.0 vnt2p_dcm dcm_msop" *) output vnt2p_dcm_dcm_msop;
  (* X_INTERFACE_INFO = "xilinx:interface:dcm:1.0 vnt2p_dcm dcm_mtype" *) output [3:0]vnt2p_dcm_dcm_mtype;
  (* X_INTERFACE_INFO = "xilinx:interface:dcm:1.0 vnt2p_dcm dcm_vld" *) output vnt2p_dcm_dcm_vld;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 vnt2p_icsb icsb_af" *) output [0:0]vnt2p_icsb_icsb_af;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 vnt2p_icsb icsb_chan" *) input [0:0]vnt2p_icsb_icsb_chan;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 vnt2p_icsb icsb_data" *) input [511:0]vnt2p_icsb_icsb_data;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 vnt2p_icsb icsb_eop" *) input vnt2p_icsb_icsb_eop;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 vnt2p_icsb icsb_eop_mty" *) input [5:0]vnt2p_icsb_icsb_eop_mty;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 vnt2p_icsb icsb_err" *) input [1:0]vnt2p_icsb_icsb_err;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 vnt2p_icsb icsb_sop" *) input vnt2p_icsb_icsb_sop;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 vnt2p_icsb icsb_vld" *) input vnt2p_icsb_icsb_vld;

  (* MARK_DEBUG *) wire ARESETN_1;
  wire [31:0]axi_clock_converter_0_M_AXI_ARADDR;
  wire [1:0]axi_clock_converter_0_M_AXI_ARBURST;
  wire [3:0]axi_clock_converter_0_M_AXI_ARCACHE;
  wire [7:0]axi_clock_converter_0_M_AXI_ARLEN;
  wire axi_clock_converter_0_M_AXI_ARLOCK;
  wire [2:0]axi_clock_converter_0_M_AXI_ARPROT;
  wire [3:0]axi_clock_converter_0_M_AXI_ARQOS;
  wire axi_clock_converter_0_M_AXI_ARREADY;
  wire [3:0]axi_clock_converter_0_M_AXI_ARREGION;
  wire [2:0]axi_clock_converter_0_M_AXI_ARSIZE;
  wire axi_clock_converter_0_M_AXI_ARVALID;
  wire [31:0]axi_clock_converter_0_M_AXI_AWADDR;
  wire [1:0]axi_clock_converter_0_M_AXI_AWBURST;
  wire [3:0]axi_clock_converter_0_M_AXI_AWCACHE;
  wire [7:0]axi_clock_converter_0_M_AXI_AWLEN;
  wire axi_clock_converter_0_M_AXI_AWLOCK;
  wire [2:0]axi_clock_converter_0_M_AXI_AWPROT;
  wire [3:0]axi_clock_converter_0_M_AXI_AWQOS;
  wire axi_clock_converter_0_M_AXI_AWREADY;
  wire [3:0]axi_clock_converter_0_M_AXI_AWREGION;
  wire [2:0]axi_clock_converter_0_M_AXI_AWSIZE;
  wire axi_clock_converter_0_M_AXI_AWVALID;
  wire axi_clock_converter_0_M_AXI_BREADY;
  wire [1:0]axi_clock_converter_0_M_AXI_BRESP;
  wire axi_clock_converter_0_M_AXI_BVALID;
  wire [511:0]axi_clock_converter_0_M_AXI_RDATA;
  wire axi_clock_converter_0_M_AXI_RLAST;
  wire axi_clock_converter_0_M_AXI_RREADY;
  wire [1:0]axi_clock_converter_0_M_AXI_RRESP;
  wire axi_clock_converter_0_M_AXI_RVALID;
  wire [511:0]axi_clock_converter_0_M_AXI_WDATA;
  wire axi_clock_converter_0_M_AXI_WLAST;
  wire axi_clock_converter_0_M_AXI_WREADY;
  wire [63:0]axi_clock_converter_0_M_AXI_WSTRB;
  wire axi_clock_converter_0_M_AXI_WVALID;
  wire [31:0]axi_firewall_0_M_AXI_ARADDR;
  wire [2:0]axi_firewall_0_M_AXI_ARPROT;
  wire axi_firewall_0_M_AXI_ARREADY;
  wire axi_firewall_0_M_AXI_ARVALID;
  wire [31:0]axi_firewall_0_M_AXI_AWADDR;
  wire [2:0]axi_firewall_0_M_AXI_AWPROT;
  wire axi_firewall_0_M_AXI_AWREADY;
  wire axi_firewall_0_M_AXI_AWVALID;
  wire axi_firewall_0_M_AXI_BREADY;
  wire [1:0]axi_firewall_0_M_AXI_BRESP;
  wire axi_firewall_0_M_AXI_BVALID;
  wire [31:0]axi_firewall_0_M_AXI_RDATA;
  wire axi_firewall_0_M_AXI_RREADY;
  wire [1:0]axi_firewall_0_M_AXI_RRESP;
  wire axi_firewall_0_M_AXI_RVALID;
  wire [31:0]axi_firewall_0_M_AXI_WDATA;
  wire axi_firewall_0_M_AXI_WREADY;
  wire [3:0]axi_firewall_0_M_AXI_WSTRB;
  wire axi_firewall_0_M_AXI_WVALID;
  wire axi_firewall_1_ip2intc_irpt;
  wire [31:0]axi_interconnect_0_M00_AXI_ARADDR;
  wire [2:0]axi_interconnect_0_M00_AXI_ARPROT;
  wire axi_interconnect_0_M00_AXI_ARREADY;
  wire axi_interconnect_0_M00_AXI_ARVALID;
  wire [31:0]axi_interconnect_0_M00_AXI_AWADDR;
  wire [2:0]axi_interconnect_0_M00_AXI_AWPROT;
  wire axi_interconnect_0_M00_AXI_AWREADY;
  wire axi_interconnect_0_M00_AXI_AWVALID;
  wire axi_interconnect_0_M00_AXI_BREADY;
  wire [1:0]axi_interconnect_0_M00_AXI_BRESP;
  wire axi_interconnect_0_M00_AXI_BVALID;
  wire [31:0]axi_interconnect_0_M00_AXI_RDATA;
  wire axi_interconnect_0_M00_AXI_RREADY;
  wire [1:0]axi_interconnect_0_M00_AXI_RRESP;
  wire axi_interconnect_0_M00_AXI_RVALID;
  wire [31:0]axi_interconnect_0_M00_AXI_WDATA;
  wire axi_interconnect_0_M00_AXI_WREADY;
  wire [3:0]axi_interconnect_0_M00_AXI_WSTRB;
  wire axi_interconnect_0_M00_AXI_WVALID;
  wire [12:0]axi_interconnect_0_M01_AXI_ARADDR;
  wire axi_interconnect_0_M01_AXI_ARREADY;
  wire axi_interconnect_0_M01_AXI_ARVALID;
  wire [12:0]axi_interconnect_0_M01_AXI_AWADDR;
  wire axi_interconnect_0_M01_AXI_AWREADY;
  wire axi_interconnect_0_M01_AXI_AWVALID;
  wire axi_interconnect_0_M01_AXI_BREADY;
  wire [1:0]axi_interconnect_0_M01_AXI_BRESP;
  wire axi_interconnect_0_M01_AXI_BVALID;
  wire [31:0]axi_interconnect_0_M01_AXI_RDATA;
  wire axi_interconnect_0_M01_AXI_RREADY;
  wire [1:0]axi_interconnect_0_M01_AXI_RRESP;
  wire axi_interconnect_0_M01_AXI_RVALID;
  wire [31:0]axi_interconnect_0_M01_AXI_WDATA;
  wire axi_interconnect_0_M01_AXI_WREADY;
  wire [3:0]axi_interconnect_0_M01_AXI_WSTRB;
  wire axi_interconnect_0_M01_AXI_WVALID;
  wire [12:0]axi_interconnect_0_M02_AXI_ARADDR;
  wire axi_interconnect_0_M02_AXI_ARREADY;
  wire axi_interconnect_0_M02_AXI_ARVALID;
  wire [12:0]axi_interconnect_0_M02_AXI_AWADDR;
  wire axi_interconnect_0_M02_AXI_AWREADY;
  wire axi_interconnect_0_M02_AXI_AWVALID;
  wire axi_interconnect_0_M02_AXI_BREADY;
  wire [1:0]axi_interconnect_0_M02_AXI_BRESP;
  wire axi_interconnect_0_M02_AXI_BVALID;
  wire [31:0]axi_interconnect_0_M02_AXI_RDATA;
  wire axi_interconnect_0_M02_AXI_RREADY;
  wire [1:0]axi_interconnect_0_M02_AXI_RRESP;
  wire axi_interconnect_0_M02_AXI_RVALID;
  wire [31:0]axi_interconnect_0_M02_AXI_WDATA;
  wire axi_interconnect_0_M02_AXI_WREADY;
  wire [3:0]axi_interconnect_0_M02_AXI_WSTRB;
  wire axi_interconnect_0_M02_AXI_WVALID;
  wire axil_clk_locked;
  wire [11:0]axil_intc_M00_AXI_ARADDR;
  wire [2:0]axil_intc_M00_AXI_ARPROT;
  wire axil_intc_M00_AXI_ARREADY;
  wire axil_intc_M00_AXI_ARVALID;
  wire [11:0]axil_intc_M00_AXI_AWADDR;
  wire [2:0]axil_intc_M00_AXI_AWPROT;
  wire axil_intc_M00_AXI_AWREADY;
  wire axil_intc_M00_AXI_AWVALID;
  wire axil_intc_M00_AXI_BREADY;
  wire [1:0]axil_intc_M00_AXI_BRESP;
  wire axil_intc_M00_AXI_BVALID;
  wire [31:0]axil_intc_M00_AXI_RDATA;
  wire axil_intc_M00_AXI_RREADY;
  wire [1:0]axil_intc_M00_AXI_RRESP;
  wire axil_intc_M00_AXI_RVALID;
  wire [31:0]axil_intc_M00_AXI_WDATA;
  wire axil_intc_M00_AXI_WREADY;
  wire [3:0]axil_intc_M00_AXI_WSTRB;
  wire axil_intc_M00_AXI_WVALID;
  wire [11:0]axil_intc_M01_AXI_ARADDR;
  wire [2:0]axil_intc_M01_AXI_ARPROT;
  wire axil_intc_M01_AXI_ARREADY;
  wire axil_intc_M01_AXI_ARVALID;
  wire [11:0]axil_intc_M01_AXI_AWADDR;
  wire [2:0]axil_intc_M01_AXI_AWPROT;
  wire axil_intc_M01_AXI_AWREADY;
  wire axil_intc_M01_AXI_AWVALID;
  wire axil_intc_M01_AXI_BREADY;
  wire [1:0]axil_intc_M01_AXI_BRESP;
  wire axil_intc_M01_AXI_BVALID;
  wire [31:0]axil_intc_M01_AXI_RDATA;
  wire axil_intc_M01_AXI_RREADY;
  wire [1:0]axil_intc_M01_AXI_RRESP;
  wire axil_intc_M01_AXI_RVALID;
  wire [31:0]axil_intc_M01_AXI_WDATA;
  wire axil_intc_M01_AXI_WREADY;
  wire [3:0]axil_intc_M01_AXI_WSTRB;
  wire axil_intc_M01_AXI_WVALID;
  wire [11:0]axil_intc_M02_AXI_ARADDR;
  wire [2:0]axil_intc_M02_AXI_ARPROT;
  wire axil_intc_M02_AXI_ARREADY;
  wire axil_intc_M02_AXI_ARVALID;
  wire [11:0]axil_intc_M02_AXI_AWADDR;
  wire [2:0]axil_intc_M02_AXI_AWPROT;
  wire axil_intc_M02_AXI_AWREADY;
  wire axil_intc_M02_AXI_AWVALID;
  wire axil_intc_M02_AXI_BREADY;
  wire [1:0]axil_intc_M02_AXI_BRESP;
  wire axil_intc_M02_AXI_BVALID;
  wire [31:0]axil_intc_M02_AXI_RDATA;
  wire axil_intc_M02_AXI_RREADY;
  wire [1:0]axil_intc_M02_AXI_RRESP;
  wire axil_intc_M02_AXI_RVALID;
  wire [31:0]axil_intc_M02_AXI_WDATA;
  wire axil_intc_M02_AXI_WREADY;
  wire [3:0]axil_intc_M02_AXI_WSTRB;
  wire axil_intc_M02_AXI_WVALID;
  wire [11:0]axil_intc_M03_AXI_ARADDR;
  wire [2:0]axil_intc_M03_AXI_ARPROT;
  wire axil_intc_M03_AXI_ARREADY;
  wire axil_intc_M03_AXI_ARVALID;
  wire [11:0]axil_intc_M03_AXI_AWADDR;
  wire [2:0]axil_intc_M03_AXI_AWPROT;
  wire axil_intc_M03_AXI_AWREADY;
  wire axil_intc_M03_AXI_AWVALID;
  wire axil_intc_M03_AXI_BREADY;
  wire [1:0]axil_intc_M03_AXI_BRESP;
  wire axil_intc_M03_AXI_BVALID;
  wire [31:0]axil_intc_M03_AXI_RDATA;
  wire axil_intc_M03_AXI_RREADY;
  wire [1:0]axil_intc_M03_AXI_RRESP;
  wire axil_intc_M03_AXI_RVALID;
  wire [31:0]axil_intc_M03_AXI_WDATA;
  wire axil_intc_M03_AXI_WREADY;
  wire [3:0]axil_intc_M03_AXI_WSTRB;
  wire axil_intc_M03_AXI_WVALID;
  wire [11:0]axil_intc_M04_AXI_ARADDR;
  wire axil_intc_M04_AXI_ARREADY;
  wire axil_intc_M04_AXI_ARVALID;
  wire [11:0]axil_intc_M04_AXI_AWADDR;
  wire axil_intc_M04_AXI_AWREADY;
  wire axil_intc_M04_AXI_AWVALID;
  wire axil_intc_M04_AXI_BREADY;
  wire [1:0]axil_intc_M04_AXI_BRESP;
  wire axil_intc_M04_AXI_BVALID;
  wire [31:0]axil_intc_M04_AXI_RDATA;
  wire axil_intc_M04_AXI_RREADY;
  wire [1:0]axil_intc_M04_AXI_RRESP;
  wire axil_intc_M04_AXI_RVALID;
  wire [31:0]axil_intc_M04_AXI_WDATA;
  wire axil_intc_M04_AXI_WREADY;
  wire [3:0]axil_intc_M04_AXI_WSTRB;
  wire axil_intc_M04_AXI_WVALID;
  wire [11:0]axil_intc_M05_AXI_ARADDR;
  wire axil_intc_M05_AXI_ARREADY;
  wire axil_intc_M05_AXI_ARVALID;
  wire [11:0]axil_intc_M05_AXI_AWADDR;
  wire axil_intc_M05_AXI_AWREADY;
  wire axil_intc_M05_AXI_AWVALID;
  wire axil_intc_M05_AXI_BREADY;
  wire [1:0]axil_intc_M05_AXI_BRESP;
  wire axil_intc_M05_AXI_BVALID;
  wire [31:0]axil_intc_M05_AXI_RDATA;
  wire axil_intc_M05_AXI_RREADY;
  wire [1:0]axil_intc_M05_AXI_RRESP;
  wire axil_intc_M05_AXI_RVALID;
  wire [31:0]axil_intc_M05_AXI_WDATA;
  wire axil_intc_M05_AXI_WREADY;
  wire [3:0]axil_intc_M05_AXI_WSTRB;
  wire axil_intc_M05_AXI_WVALID;
  wire [31:0]axil_intc_M06_AXI_ARADDR;
  wire [2:0]axil_intc_M06_AXI_ARPROT;
  wire axil_intc_M06_AXI_ARREADY;
  wire axil_intc_M06_AXI_ARVALID;
  wire [31:0]axil_intc_M06_AXI_AWADDR;
  wire [2:0]axil_intc_M06_AXI_AWPROT;
  wire axil_intc_M06_AXI_AWREADY;
  wire axil_intc_M06_AXI_AWVALID;
  wire axil_intc_M06_AXI_BREADY;
  wire [1:0]axil_intc_M06_AXI_BRESP;
  wire axil_intc_M06_AXI_BVALID;
  wire [31:0]axil_intc_M06_AXI_RDATA;
  wire axil_intc_M06_AXI_RREADY;
  wire [1:0]axil_intc_M06_AXI_RRESP;
  wire axil_intc_M06_AXI_RVALID;
  wire [31:0]axil_intc_M06_AXI_WDATA;
  wire axil_intc_M06_AXI_WREADY;
  wire [3:0]axil_intc_M06_AXI_WSTRB;
  wire axil_intc_M06_AXI_WVALID;
  wire [11:0]axil_intc_M07_AXI_ARADDR;
  wire [2:0]axil_intc_M07_AXI_ARPROT;
  wire axil_intc_M07_AXI_ARREADY;
  wire axil_intc_M07_AXI_ARVALID;
  wire [11:0]axil_intc_M07_AXI_AWADDR;
  wire [2:0]axil_intc_M07_AXI_AWPROT;
  wire axil_intc_M07_AXI_AWREADY;
  wire axil_intc_M07_AXI_AWVALID;
  wire axil_intc_M07_AXI_BREADY;
  wire [1:0]axil_intc_M07_AXI_BRESP;
  wire axil_intc_M07_AXI_BVALID;
  wire [31:0]axil_intc_M07_AXI_RDATA;
  wire axil_intc_M07_AXI_RREADY;
  wire [1:0]axil_intc_M07_AXI_RRESP;
  wire axil_intc_M07_AXI_RVALID;
  wire [31:0]axil_intc_M07_AXI_WDATA;
  wire axil_intc_M07_AXI_WREADY;
  wire [3:0]axil_intc_M07_AXI_WSTRB;
  wire axil_intc_M07_AXI_WVALID;
  wire [11:0]axil_intc_M08_AXI_ARADDR;
  wire [2:0]axil_intc_M08_AXI_ARPROT;
  wire axil_intc_M08_AXI_ARREADY;
  wire axil_intc_M08_AXI_ARVALID;
  wire [11:0]axil_intc_M08_AXI_AWADDR;
  wire [2:0]axil_intc_M08_AXI_AWPROT;
  wire axil_intc_M08_AXI_AWREADY;
  wire axil_intc_M08_AXI_AWVALID;
  wire axil_intc_M08_AXI_BREADY;
  wire [1:0]axil_intc_M08_AXI_BRESP;
  wire axil_intc_M08_AXI_BVALID;
  wire [31:0]axil_intc_M08_AXI_RDATA;
  wire axil_intc_M08_AXI_RREADY;
  wire [1:0]axil_intc_M08_AXI_RRESP;
  wire axil_intc_M08_AXI_RVALID;
  wire [31:0]axil_intc_M08_AXI_WDATA;
  wire axil_intc_M08_AXI_WREADY;
  wire [3:0]axil_intc_M08_AXI_WSTRB;
  wire axil_intc_M08_AXI_WVALID;
  wire [31:0]aximm_master_0_M_AXIMM_ARADDR;
  wire [1:0]aximm_master_0_M_AXIMM_ARBURST;
  wire [3:0]aximm_master_0_M_AXIMM_ARCACHE;
  wire [7:0]aximm_master_0_M_AXIMM_ARLEN;
  wire aximm_master_0_M_AXIMM_ARLOCK;
  wire [2:0]aximm_master_0_M_AXIMM_ARPROT;
  wire [3:0]aximm_master_0_M_AXIMM_ARQOS;
  wire aximm_master_0_M_AXIMM_ARREADY;
  wire [2:0]aximm_master_0_M_AXIMM_ARSIZE;
  wire aximm_master_0_M_AXIMM_ARVALID;
  wire [31:0]aximm_master_0_M_AXIMM_AWADDR;
  wire [1:0]aximm_master_0_M_AXIMM_AWBURST;
  wire [3:0]aximm_master_0_M_AXIMM_AWCACHE;
  wire aximm_master_0_M_AXIMM_AWLEN;
  wire aximm_master_0_M_AXIMM_AWLOCK;
  wire [2:0]aximm_master_0_M_AXIMM_AWPROT;
  wire [3:0]aximm_master_0_M_AXIMM_AWQOS;
  wire aximm_master_0_M_AXIMM_AWREADY;
  wire [2:0]aximm_master_0_M_AXIMM_AWSIZE;
  wire aximm_master_0_M_AXIMM_AWVALID;
  wire aximm_master_0_M_AXIMM_BREADY;
  wire [1:0]aximm_master_0_M_AXIMM_BRESP;
  wire aximm_master_0_M_AXIMM_BUSER;
  wire aximm_master_0_M_AXIMM_BVALID;
  wire [511:0]aximm_master_0_M_AXIMM_RDATA;
  wire aximm_master_0_M_AXIMM_RLAST;
  wire aximm_master_0_M_AXIMM_RREADY;
  wire [1:0]aximm_master_0_M_AXIMM_RRESP;
  wire aximm_master_0_M_AXIMM_RVALID;
  wire [511:0]aximm_master_0_M_AXIMM_WDATA;
  wire aximm_master_0_M_AXIMM_WLAST;
  wire aximm_master_0_M_AXIMM_WREADY;
  wire aximm_master_0_M_AXIMM_WSTRB;
  wire aximm_master_0_M_AXIMM_WVALID;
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
  wire [511:0]mae2p_kernel0_TDATA;
  wire [63:0]mae2p_kernel0_TKEEP;
  wire mae2p_kernel0_TLAST;
  wire mae2p_kernel0_TREADY;
  wire mae2p_kernel0_TVALID;
  wire memory_subsystem_M00_AXI_ARADDR;
  wire [1:0]memory_subsystem_M00_AXI_ARBURST;
  wire [3:0]memory_subsystem_M00_AXI_ARCACHE;
  wire memory_subsystem_M00_AXI_ARLEN;
  wire memory_subsystem_M00_AXI_ARLOCK;
  wire [2:0]memory_subsystem_M00_AXI_ARPROT;
  wire [3:0]memory_subsystem_M00_AXI_ARQOS;
  wire memory_subsystem_M00_AXI_ARREADY;
  wire [3:0]memory_subsystem_M00_AXI_ARREGION;
  wire [2:0]memory_subsystem_M00_AXI_ARSIZE;
  wire memory_subsystem_M00_AXI_ARVALID;
  wire memory_subsystem_M00_AXI_AWADDR;
  wire [1:0]memory_subsystem_M00_AXI_AWBURST;
  wire [3:0]memory_subsystem_M00_AXI_AWCACHE;
  wire memory_subsystem_M00_AXI_AWLEN;
  wire memory_subsystem_M00_AXI_AWLOCK;
  wire [2:0]memory_subsystem_M00_AXI_AWPROT;
  wire [3:0]memory_subsystem_M00_AXI_AWQOS;
  wire memory_subsystem_M00_AXI_AWREADY;
  wire [3:0]memory_subsystem_M00_AXI_AWREGION;
  wire [2:0]memory_subsystem_M00_AXI_AWSIZE;
  wire memory_subsystem_M00_AXI_AWVALID;
  wire memory_subsystem_M00_AXI_BREADY;
  wire [1:0]memory_subsystem_M00_AXI_BRESP;
  wire memory_subsystem_M00_AXI_BVALID;
  wire [0:0]memory_subsystem_M00_AXI_RDATA;
  wire memory_subsystem_M00_AXI_RLAST;
  wire memory_subsystem_M00_AXI_RREADY;
  wire [1:0]memory_subsystem_M00_AXI_RRESP;
  wire memory_subsystem_M00_AXI_RVALID;
  wire memory_subsystem_M00_AXI_WDATA;
  wire memory_subsystem_M00_AXI_WLAST;
  wire memory_subsystem_M00_AXI_WREADY;
  wire memory_subsystem_M00_AXI_WSTRB;
  wire memory_subsystem_M00_AXI_WVALID;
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
  wire plugin_firewall_ip2intc_irpt;
  wire plugin_firewall_mi_r_error;
  wire plugin_firewall_mi_w_error;
  wire plugin_fw_intr;
  wire psreset_gate_pr_kernel_peripheral_aresetn;
  wire psreset_gate_pr_shell_ddr_interconnect_aresetn;
  wire reset_kernel_pr;
  wire reset_kernel_pr_plugin_rstn;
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
  wire [31:0]shell_ddr_reverse_firewall_M_AXI_ARADDR;
  wire [1:0]shell_ddr_reverse_firewall_M_AXI_ARBURST;
  wire [3:0]shell_ddr_reverse_firewall_M_AXI_ARCACHE;
  wire [7:0]shell_ddr_reverse_firewall_M_AXI_ARLEN;
  wire shell_ddr_reverse_firewall_M_AXI_ARLOCK;
  wire [2:0]shell_ddr_reverse_firewall_M_AXI_ARPROT;
  wire [3:0]shell_ddr_reverse_firewall_M_AXI_ARQOS;
  wire shell_ddr_reverse_firewall_M_AXI_ARREADY;
  wire [3:0]shell_ddr_reverse_firewall_M_AXI_ARREGION;
  wire [2:0]shell_ddr_reverse_firewall_M_AXI_ARSIZE;
  wire shell_ddr_reverse_firewall_M_AXI_ARVALID;
  wire [31:0]shell_ddr_reverse_firewall_M_AXI_AWADDR;
  wire [1:0]shell_ddr_reverse_firewall_M_AXI_AWBURST;
  wire [3:0]shell_ddr_reverse_firewall_M_AXI_AWCACHE;
  wire [7:0]shell_ddr_reverse_firewall_M_AXI_AWLEN;
  wire shell_ddr_reverse_firewall_M_AXI_AWLOCK;
  wire [2:0]shell_ddr_reverse_firewall_M_AXI_AWPROT;
  wire [3:0]shell_ddr_reverse_firewall_M_AXI_AWQOS;
  wire shell_ddr_reverse_firewall_M_AXI_AWREADY;
  wire [3:0]shell_ddr_reverse_firewall_M_AXI_AWREGION;
  wire [2:0]shell_ddr_reverse_firewall_M_AXI_AWSIZE;
  wire shell_ddr_reverse_firewall_M_AXI_AWVALID;
  wire shell_ddr_reverse_firewall_M_AXI_BREADY;
  wire [1:0]shell_ddr_reverse_firewall_M_AXI_BRESP;
  wire shell_ddr_reverse_firewall_M_AXI_BVALID;
  wire [511:0]shell_ddr_reverse_firewall_M_AXI_RDATA;
  wire shell_ddr_reverse_firewall_M_AXI_RLAST;
  wire shell_ddr_reverse_firewall_M_AXI_RREADY;
  wire [1:0]shell_ddr_reverse_firewall_M_AXI_RRESP;
  wire shell_ddr_reverse_firewall_M_AXI_RVALID;
  wire [511:0]shell_ddr_reverse_firewall_M_AXI_WDATA;
  wire shell_ddr_reverse_firewall_M_AXI_WLAST;
  wire shell_ddr_reverse_firewall_M_AXI_WREADY;
  wire [63:0]shell_ddr_reverse_firewall_M_AXI_WSTRB;
  wire shell_ddr_reverse_firewall_M_AXI_WVALID;
  wire shell_ddr_reverse_firewall_si_r_error;
  wire shell_ddr_reverse_firewall_si_w_error;
  wire shell_ddr_reverse_fw_intr;
  wire slice_clk;
  wire slice_clk_locked;
  wire slice_rstn_1;
  wire softhub_rst_n;
  wire [511:0]uninet_rx_m_axis_TDATA;
  wire [63:0]uninet_rx_m_axis_TKEEP;
  wire uninet_rx_m_axis_TLAST;
  wire uninet_rx_m_axis_TREADY;
  wire uninet_rx_m_axis_TVALID;
  wire [511:0]uninet_tx_m_axis_TDATA;
  wire [63:0]uninet_tx_m_axis_TKEEP;
  wire uninet_tx_m_axis_TLAST;
  wire uninet_tx_m_axis_TREADY;
  wire uninet_tx_m_axis_TVALID;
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
  wire [511:0]vnt2p_kernel0_TDATA;
  wire [63:0]vnt2p_kernel0_TKEEP;
  wire vnt2p_kernel0_TLAST;
  wire vnt2p_kernel0_TREADY;
  wire vnt2p_kernel0_TVALID;
  wire [2:0]xlconcat_0_dout;
  wire [2:0]xlconcat_1_dout;
  wire [511:1]NLW_axi_clock_converter_0_s_axi_rdata_UNCONNECTED;
  wire [31:12]NLW_axil_intc_M05_AXI_araddr_UNCONNECTED;
  wire [31:12]NLW_axil_intc_M05_AXI_awaddr_UNCONNECTED;
  wire [3:0]NLW_aximm_master_0_m_arregion_UNCONNECTED;
  wire [3:0]NLW_aximm_master_0_m_awregion_UNCONNECTED;
  wire NLW_memory_subsystem_M00_AXI_arid_UNCONNECTED;
  wire NLW_memory_subsystem_M00_AXI_aruser_UNCONNECTED;
  wire NLW_memory_subsystem_M00_AXI_awid_UNCONNECTED;
  wire NLW_memory_subsystem_M00_AXI_awuser_UNCONNECTED;
  wire NLW_memory_subsystem_M00_AXI_wid_UNCONNECTED;
  wire NLW_memory_subsystem_M00_AXI_wuser_UNCONNECTED;
  wire NLW_p2vnt_kernel0_tready_UNCONNECTED;
  wire NLW_psreset_gate_pr_axil_mb_reset_UNCONNECTED;
  wire [0:0]NLW_psreset_gate_pr_axil_bus_struct_reset_UNCONNECTED;
  wire [0:0]NLW_psreset_gate_pr_axil_peripheral_aresetn_UNCONNECTED;
  wire [0:0]NLW_psreset_gate_pr_axil_peripheral_reset_UNCONNECTED;
  wire NLW_psreset_gate_pr_kernel_mb_reset_UNCONNECTED;
  wire [0:0]NLW_psreset_gate_pr_kernel_bus_struct_reset_UNCONNECTED;
  wire [0:0]NLW_psreset_gate_pr_kernel_peripheral_reset_UNCONNECTED;
  wire NLW_psreset_gate_pr_shell_ddr_mb_reset_UNCONNECTED;
  wire [0:0]NLW_psreset_gate_pr_shell_ddr_bus_struct_reset_UNCONNECTED;
  wire [0:0]NLW_psreset_gate_pr_shell_ddr_peripheral_aresetn_UNCONNECTED;
  wire [0:0]NLW_psreset_gate_pr_shell_ddr_peripheral_reset_UNCONNECTED;
  wire NLW_psreset_gate_pr_softhub_mb_reset_UNCONNECTED;
  wire [0:0]NLW_psreset_gate_pr_softhub_bus_struct_reset_UNCONNECTED;
  wire [0:0]NLW_psreset_gate_pr_softhub_interconnect_aresetn_UNCONNECTED;
  wire [0:0]NLW_psreset_gate_pr_softhub_peripheral_reset_UNCONNECTED;
  wire NLW_vnr2p_kernel0_tlast_UNCONNECTED;
  wire NLW_vnr2p_kernel0_tvalid_UNCONNECTED;
  wire [511:0]NLW_vnr2p_kernel0_tdata_UNCONNECTED;
  wire [63:0]NLW_vnr2p_kernel0_tkeep_UNCONNECTED;

  (* X_CORE_INFO = "axi_clock_converter_v2_1_23_axi_clock_converter,Vivado 2021.1" *) 
  pfm_dynamic_axi_clock_converter_0_0 axi_clock_converter_0
       (.m_axi_aclk(ddr0_clk),
        .m_axi_araddr(axi_clock_converter_0_M_AXI_ARADDR),
        .m_axi_arburst(axi_clock_converter_0_M_AXI_ARBURST),
        .m_axi_arcache(axi_clock_converter_0_M_AXI_ARCACHE),
        .m_axi_aresetn(psreset_gate_pr_shell_ddr_interconnect_aresetn),
        .m_axi_arlen(axi_clock_converter_0_M_AXI_ARLEN),
        .m_axi_arlock(axi_clock_converter_0_M_AXI_ARLOCK),
        .m_axi_arprot(axi_clock_converter_0_M_AXI_ARPROT),
        .m_axi_arqos(axi_clock_converter_0_M_AXI_ARQOS),
        .m_axi_arready(axi_clock_converter_0_M_AXI_ARREADY),
        .m_axi_arregion(axi_clock_converter_0_M_AXI_ARREGION),
        .m_axi_arsize(axi_clock_converter_0_M_AXI_ARSIZE),
        .m_axi_arvalid(axi_clock_converter_0_M_AXI_ARVALID),
        .m_axi_awaddr(axi_clock_converter_0_M_AXI_AWADDR),
        .m_axi_awburst(axi_clock_converter_0_M_AXI_AWBURST),
        .m_axi_awcache(axi_clock_converter_0_M_AXI_AWCACHE),
        .m_axi_awlen(axi_clock_converter_0_M_AXI_AWLEN),
        .m_axi_awlock(axi_clock_converter_0_M_AXI_AWLOCK),
        .m_axi_awprot(axi_clock_converter_0_M_AXI_AWPROT),
        .m_axi_awqos(axi_clock_converter_0_M_AXI_AWQOS),
        .m_axi_awready(axi_clock_converter_0_M_AXI_AWREADY),
        .m_axi_awregion(axi_clock_converter_0_M_AXI_AWREGION),
        .m_axi_awsize(axi_clock_converter_0_M_AXI_AWSIZE),
        .m_axi_awvalid(axi_clock_converter_0_M_AXI_AWVALID),
        .m_axi_bready(axi_clock_converter_0_M_AXI_BREADY),
        .m_axi_bresp(axi_clock_converter_0_M_AXI_BRESP),
        .m_axi_bvalid(axi_clock_converter_0_M_AXI_BVALID),
        .m_axi_rdata(axi_clock_converter_0_M_AXI_RDATA),
        .m_axi_rlast(axi_clock_converter_0_M_AXI_RLAST),
        .m_axi_rready(axi_clock_converter_0_M_AXI_RREADY),
        .m_axi_rresp(axi_clock_converter_0_M_AXI_RRESP),
        .m_axi_rvalid(axi_clock_converter_0_M_AXI_RVALID),
        .m_axi_wdata(axi_clock_converter_0_M_AXI_WDATA),
        .m_axi_wlast(axi_clock_converter_0_M_AXI_WLAST),
        .m_axi_wready(axi_clock_converter_0_M_AXI_WREADY),
        .m_axi_wstrb(axi_clock_converter_0_M_AXI_WSTRB),
        .m_axi_wvalid(axi_clock_converter_0_M_AXI_WVALID),
        .s_axi_aclk(clkwiz_kernel_clk_out1),
        .s_axi_araddr({memory_subsystem_M00_AXI_ARADDR,memory_subsystem_M00_AXI_ARADDR,memory_subsystem_M00_AXI_ARADDR,memory_subsystem_M00_AXI_ARADDR,memory_subsystem_M00_AXI_ARADDR,memory_subsystem_M00_AXI_ARADDR,memory_subsystem_M00_AXI_ARADDR,memory_subsystem_M00_AXI_ARADDR,memory_subsystem_M00_AXI_ARADDR,memory_subsystem_M00_AXI_ARADDR,memory_subsystem_M00_AXI_ARADDR,memory_subsystem_M00_AXI_ARADDR,memory_subsystem_M00_AXI_ARADDR,memory_subsystem_M00_AXI_ARADDR,memory_subsystem_M00_AXI_ARADDR,memory_subsystem_M00_AXI_ARADDR,memory_subsystem_M00_AXI_ARADDR,memory_subsystem_M00_AXI_ARADDR,memory_subsystem_M00_AXI_ARADDR,memory_subsystem_M00_AXI_ARADDR,memory_subsystem_M00_AXI_ARADDR,memory_subsystem_M00_AXI_ARADDR,memory_subsystem_M00_AXI_ARADDR,memory_subsystem_M00_AXI_ARADDR,memory_subsystem_M00_AXI_ARADDR,memory_subsystem_M00_AXI_ARADDR,memory_subsystem_M00_AXI_ARADDR,memory_subsystem_M00_AXI_ARADDR,memory_subsystem_M00_AXI_ARADDR,memory_subsystem_M00_AXI_ARADDR,memory_subsystem_M00_AXI_ARADDR,memory_subsystem_M00_AXI_ARADDR}),
        .s_axi_arburst(memory_subsystem_M00_AXI_ARBURST),
        .s_axi_arcache(memory_subsystem_M00_AXI_ARCACHE),
        .s_axi_aresetn(reset_kernel_pr_plugin_rstn),
        .s_axi_arlen({memory_subsystem_M00_AXI_ARLEN,memory_subsystem_M00_AXI_ARLEN,memory_subsystem_M00_AXI_ARLEN,memory_subsystem_M00_AXI_ARLEN,memory_subsystem_M00_AXI_ARLEN,memory_subsystem_M00_AXI_ARLEN,memory_subsystem_M00_AXI_ARLEN,memory_subsystem_M00_AXI_ARLEN}),
        .s_axi_arlock(memory_subsystem_M00_AXI_ARLOCK),
        .s_axi_arprot(memory_subsystem_M00_AXI_ARPROT),
        .s_axi_arqos(memory_subsystem_M00_AXI_ARQOS),
        .s_axi_arready(memory_subsystem_M00_AXI_ARREADY),
        .s_axi_arregion(memory_subsystem_M00_AXI_ARREGION),
        .s_axi_arsize(memory_subsystem_M00_AXI_ARSIZE),
        .s_axi_arvalid(memory_subsystem_M00_AXI_ARVALID),
        .s_axi_awaddr({memory_subsystem_M00_AXI_AWADDR,memory_subsystem_M00_AXI_AWADDR,memory_subsystem_M00_AXI_AWADDR,memory_subsystem_M00_AXI_AWADDR,memory_subsystem_M00_AXI_AWADDR,memory_subsystem_M00_AXI_AWADDR,memory_subsystem_M00_AXI_AWADDR,memory_subsystem_M00_AXI_AWADDR,memory_subsystem_M00_AXI_AWADDR,memory_subsystem_M00_AXI_AWADDR,memory_subsystem_M00_AXI_AWADDR,memory_subsystem_M00_AXI_AWADDR,memory_subsystem_M00_AXI_AWADDR,memory_subsystem_M00_AXI_AWADDR,memory_subsystem_M00_AXI_AWADDR,memory_subsystem_M00_AXI_AWADDR,memory_subsystem_M00_AXI_AWADDR,memory_subsystem_M00_AXI_AWADDR,memory_subsystem_M00_AXI_AWADDR,memory_subsystem_M00_AXI_AWADDR,memory_subsystem_M00_AXI_AWADDR,memory_subsystem_M00_AXI_AWADDR,memory_subsystem_M00_AXI_AWADDR,memory_subsystem_M00_AXI_AWADDR,memory_subsystem_M00_AXI_AWADDR,memory_subsystem_M00_AXI_AWADDR,memory_subsystem_M00_AXI_AWADDR,memory_subsystem_M00_AXI_AWADDR,memory_subsystem_M00_AXI_AWADDR,memory_subsystem_M00_AXI_AWADDR,memory_subsystem_M00_AXI_AWADDR,memory_subsystem_M00_AXI_AWADDR}),
        .s_axi_awburst(memory_subsystem_M00_AXI_AWBURST),
        .s_axi_awcache(memory_subsystem_M00_AXI_AWCACHE),
        .s_axi_awlen({memory_subsystem_M00_AXI_AWLEN,memory_subsystem_M00_AXI_AWLEN,memory_subsystem_M00_AXI_AWLEN,memory_subsystem_M00_AXI_AWLEN,memory_subsystem_M00_AXI_AWLEN,memory_subsystem_M00_AXI_AWLEN,memory_subsystem_M00_AXI_AWLEN,memory_subsystem_M00_AXI_AWLEN}),
        .s_axi_awlock(memory_subsystem_M00_AXI_AWLOCK),
        .s_axi_awprot(memory_subsystem_M00_AXI_AWPROT),
        .s_axi_awqos(memory_subsystem_M00_AXI_AWQOS),
        .s_axi_awready(memory_subsystem_M00_AXI_AWREADY),
        .s_axi_awregion(memory_subsystem_M00_AXI_AWREGION),
        .s_axi_awsize(memory_subsystem_M00_AXI_AWSIZE),
        .s_axi_awvalid(memory_subsystem_M00_AXI_AWVALID),
        .s_axi_bready(memory_subsystem_M00_AXI_BREADY),
        .s_axi_bresp(memory_subsystem_M00_AXI_BRESP),
        .s_axi_bvalid(memory_subsystem_M00_AXI_BVALID),
        .s_axi_rdata({NLW_axi_clock_converter_0_s_axi_rdata_UNCONNECTED[511:1],memory_subsystem_M00_AXI_RDATA}),
        .s_axi_rlast(memory_subsystem_M00_AXI_RLAST),
        .s_axi_rready(memory_subsystem_M00_AXI_RREADY),
        .s_axi_rresp(memory_subsystem_M00_AXI_RRESP),
        .s_axi_rvalid(memory_subsystem_M00_AXI_RVALID),
        .s_axi_wdata({memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA,memory_subsystem_M00_AXI_WDATA}),
        .s_axi_wlast(memory_subsystem_M00_AXI_WLAST),
        .s_axi_wready(memory_subsystem_M00_AXI_WREADY),
        .s_axi_wstrb({memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB,memory_subsystem_M00_AXI_WSTRB}),
        .s_axi_wvalid(memory_subsystem_M00_AXI_WVALID));
  pfm_dynamic_axi_interconnect_0_0 axi_interconnect_0
       (.ACLK(plugin_axil_aclk),
        .ARESETN(ARESETN_1),
        .M00_ACLK(1'b0),
        .M00_ARESETN(1'b0),
        .M00_AXI_araddr(axi_interconnect_0_M00_AXI_ARADDR),
        .M00_AXI_arprot(axi_interconnect_0_M00_AXI_ARPROT),
        .M00_AXI_arready(axi_interconnect_0_M00_AXI_ARREADY),
        .M00_AXI_arvalid(axi_interconnect_0_M00_AXI_ARVALID),
        .M00_AXI_awaddr(axi_interconnect_0_M00_AXI_AWADDR),
        .M00_AXI_awprot(axi_interconnect_0_M00_AXI_AWPROT),
        .M00_AXI_awready(axi_interconnect_0_M00_AXI_AWREADY),
        .M00_AXI_awvalid(axi_interconnect_0_M00_AXI_AWVALID),
        .M00_AXI_bready(axi_interconnect_0_M00_AXI_BREADY),
        .M00_AXI_bresp(axi_interconnect_0_M00_AXI_BRESP),
        .M00_AXI_bvalid(axi_interconnect_0_M00_AXI_BVALID),
        .M00_AXI_rdata(axi_interconnect_0_M00_AXI_RDATA),
        .M00_AXI_rready(axi_interconnect_0_M00_AXI_RREADY),
        .M00_AXI_rresp(axi_interconnect_0_M00_AXI_RRESP),
        .M00_AXI_rvalid(axi_interconnect_0_M00_AXI_RVALID),
        .M00_AXI_wdata(axi_interconnect_0_M00_AXI_WDATA),
        .M00_AXI_wready(axi_interconnect_0_M00_AXI_WREADY),
        .M00_AXI_wstrb(axi_interconnect_0_M00_AXI_WSTRB),
        .M00_AXI_wvalid(axi_interconnect_0_M00_AXI_WVALID),
        .M01_ACLK(1'b0),
        .M01_ARESETN(1'b0),
        .M01_AXI_araddr(axi_interconnect_0_M01_AXI_ARADDR),
        .M01_AXI_arready(axi_interconnect_0_M01_AXI_ARREADY),
        .M01_AXI_arvalid(axi_interconnect_0_M01_AXI_ARVALID),
        .M01_AXI_awaddr(axi_interconnect_0_M01_AXI_AWADDR),
        .M01_AXI_awready(axi_interconnect_0_M01_AXI_AWREADY),
        .M01_AXI_awvalid(axi_interconnect_0_M01_AXI_AWVALID),
        .M01_AXI_bready(axi_interconnect_0_M01_AXI_BREADY),
        .M01_AXI_bresp(axi_interconnect_0_M01_AXI_BRESP),
        .M01_AXI_bvalid(axi_interconnect_0_M01_AXI_BVALID),
        .M01_AXI_rdata(axi_interconnect_0_M01_AXI_RDATA),
        .M01_AXI_rready(axi_interconnect_0_M01_AXI_RREADY),
        .M01_AXI_rresp(axi_interconnect_0_M01_AXI_RRESP),
        .M01_AXI_rvalid(axi_interconnect_0_M01_AXI_RVALID),
        .M01_AXI_wdata(axi_interconnect_0_M01_AXI_WDATA),
        .M01_AXI_wready(axi_interconnect_0_M01_AXI_WREADY),
        .M01_AXI_wstrb(axi_interconnect_0_M01_AXI_WSTRB),
        .M01_AXI_wvalid(axi_interconnect_0_M01_AXI_WVALID),
        .M02_ACLK(clkwiz_kernel_clk_out1),
        .M02_ARESETN(reset_kernel_pr_plugin_rstn),
        .M02_AXI_araddr(axi_interconnect_0_M02_AXI_ARADDR),
        .M02_AXI_arready(axi_interconnect_0_M02_AXI_ARREADY),
        .M02_AXI_arvalid(axi_interconnect_0_M02_AXI_ARVALID),
        .M02_AXI_awaddr(axi_interconnect_0_M02_AXI_AWADDR),
        .M02_AXI_awready(axi_interconnect_0_M02_AXI_AWREADY),
        .M02_AXI_awvalid(axi_interconnect_0_M02_AXI_AWVALID),
        .M02_AXI_bready(axi_interconnect_0_M02_AXI_BREADY),
        .M02_AXI_bresp(axi_interconnect_0_M02_AXI_BRESP),
        .M02_AXI_bvalid(axi_interconnect_0_M02_AXI_BVALID),
        .M02_AXI_rdata(axi_interconnect_0_M02_AXI_RDATA),
        .M02_AXI_rready(axi_interconnect_0_M02_AXI_RREADY),
        .M02_AXI_rresp(axi_interconnect_0_M02_AXI_RRESP),
        .M02_AXI_rvalid(axi_interconnect_0_M02_AXI_RVALID),
        .M02_AXI_wdata(axi_interconnect_0_M02_AXI_WDATA),
        .M02_AXI_wready(axi_interconnect_0_M02_AXI_WREADY),
        .M02_AXI_wstrb(axi_interconnect_0_M02_AXI_WSTRB),
        .M02_AXI_wvalid(axi_interconnect_0_M02_AXI_WVALID),
        .S00_ACLK(1'b0),
        .S00_ARESETN(1'b0),
        .S00_AXI_araddr(axi_firewall_0_M_AXI_ARADDR),
        .S00_AXI_arprot(axi_firewall_0_M_AXI_ARPROT),
        .S00_AXI_arready(axi_firewall_0_M_AXI_ARREADY),
        .S00_AXI_arvalid(axi_firewall_0_M_AXI_ARVALID),
        .S00_AXI_awaddr(axi_firewall_0_M_AXI_AWADDR),
        .S00_AXI_awprot(axi_firewall_0_M_AXI_AWPROT),
        .S00_AXI_awready(axi_firewall_0_M_AXI_AWREADY),
        .S00_AXI_awvalid(axi_firewall_0_M_AXI_AWVALID),
        .S00_AXI_bready(axi_firewall_0_M_AXI_BREADY),
        .S00_AXI_bresp(axi_firewall_0_M_AXI_BRESP),
        .S00_AXI_bvalid(axi_firewall_0_M_AXI_BVALID),
        .S00_AXI_rdata(axi_firewall_0_M_AXI_RDATA),
        .S00_AXI_rready(axi_firewall_0_M_AXI_RREADY),
        .S00_AXI_rresp(axi_firewall_0_M_AXI_RRESP),
        .S00_AXI_rvalid(axi_firewall_0_M_AXI_RVALID),
        .S00_AXI_wdata(axi_firewall_0_M_AXI_WDATA),
        .S00_AXI_wready(axi_firewall_0_M_AXI_WREADY),
        .S00_AXI_wstrb(axi_firewall_0_M_AXI_WSTRB),
        .S00_AXI_wvalid(axi_firewall_0_M_AXI_WVALID));
  (* X_CORE_INFO = "axi_vip_v1_1_10_top,Vivado 2021.1" *) 
  pfm_dynamic_axi_vip_2_0 axi_vip_2
       (.aclk(clkwiz_kernel_clk_out1),
        .aresetn(reset_kernel_pr_plugin_rstn),
        .s_axi_araddr(axi_interconnect_0_M00_AXI_ARADDR),
        .s_axi_arprot(axi_interconnect_0_M00_AXI_ARPROT),
        .s_axi_arready(axi_interconnect_0_M00_AXI_ARREADY),
        .s_axi_arvalid(axi_interconnect_0_M00_AXI_ARVALID),
        .s_axi_awaddr(axi_interconnect_0_M00_AXI_AWADDR),
        .s_axi_awprot(axi_interconnect_0_M00_AXI_AWPROT),
        .s_axi_awready(axi_interconnect_0_M00_AXI_AWREADY),
        .s_axi_awvalid(axi_interconnect_0_M00_AXI_AWVALID),
        .s_axi_bready(axi_interconnect_0_M00_AXI_BREADY),
        .s_axi_bresp(axi_interconnect_0_M00_AXI_BRESP),
        .s_axi_bvalid(axi_interconnect_0_M00_AXI_BVALID),
        .s_axi_rdata(axi_interconnect_0_M00_AXI_RDATA),
        .s_axi_rready(axi_interconnect_0_M00_AXI_RREADY),
        .s_axi_rresp(axi_interconnect_0_M00_AXI_RRESP),
        .s_axi_rvalid(axi_interconnect_0_M00_AXI_RVALID),
        .s_axi_wdata(axi_interconnect_0_M00_AXI_WDATA),
        .s_axi_wready(axi_interconnect_0_M00_AXI_WREADY),
        .s_axi_wstrb(axi_interconnect_0_M00_AXI_WSTRB),
        .s_axi_wvalid(axi_interconnect_0_M00_AXI_WVALID));
  pfm_dynamic_axil_intc_0 axil_intc
       (.ACLK(plugin_axil_aclk),
        .ARESETN(ARESETN_1),
        .M00_ACLK(slice_clk),
        .M00_ARESETN(slice_rstn_1),
        .M00_AXI_araddr(axil_intc_M00_AXI_ARADDR),
        .M00_AXI_arprot(axil_intc_M00_AXI_ARPROT),
        .M00_AXI_arready(axil_intc_M00_AXI_ARREADY),
        .M00_AXI_arvalid(axil_intc_M00_AXI_ARVALID),
        .M00_AXI_awaddr(axil_intc_M00_AXI_AWADDR),
        .M00_AXI_awprot(axil_intc_M00_AXI_AWPROT),
        .M00_AXI_awready(axil_intc_M00_AXI_AWREADY),
        .M00_AXI_awvalid(axil_intc_M00_AXI_AWVALID),
        .M00_AXI_bready(axil_intc_M00_AXI_BREADY),
        .M00_AXI_bresp(axil_intc_M00_AXI_BRESP),
        .M00_AXI_bvalid(axil_intc_M00_AXI_BVALID),
        .M00_AXI_rdata(axil_intc_M00_AXI_RDATA),
        .M00_AXI_rready(axil_intc_M00_AXI_RREADY),
        .M00_AXI_rresp(axil_intc_M00_AXI_RRESP),
        .M00_AXI_rvalid(axil_intc_M00_AXI_RVALID),
        .M00_AXI_wdata(axil_intc_M00_AXI_WDATA),
        .M00_AXI_wready(axil_intc_M00_AXI_WREADY),
        .M00_AXI_wstrb(axil_intc_M00_AXI_WSTRB),
        .M00_AXI_wvalid(axil_intc_M00_AXI_WVALID),
        .M01_ACLK(1'b0),
        .M01_ARESETN(1'b0),
        .M01_AXI_araddr(axil_intc_M01_AXI_ARADDR),
        .M01_AXI_arprot(axil_intc_M01_AXI_ARPROT),
        .M01_AXI_arready(axil_intc_M01_AXI_ARREADY),
        .M01_AXI_arvalid(axil_intc_M01_AXI_ARVALID),
        .M01_AXI_awaddr(axil_intc_M01_AXI_AWADDR),
        .M01_AXI_awprot(axil_intc_M01_AXI_AWPROT),
        .M01_AXI_awready(axil_intc_M01_AXI_AWREADY),
        .M01_AXI_awvalid(axil_intc_M01_AXI_AWVALID),
        .M01_AXI_bready(axil_intc_M01_AXI_BREADY),
        .M01_AXI_bresp(axil_intc_M01_AXI_BRESP),
        .M01_AXI_bvalid(axil_intc_M01_AXI_BVALID),
        .M01_AXI_rdata(axil_intc_M01_AXI_RDATA),
        .M01_AXI_rready(axil_intc_M01_AXI_RREADY),
        .M01_AXI_rresp(axil_intc_M01_AXI_RRESP),
        .M01_AXI_rvalid(axil_intc_M01_AXI_RVALID),
        .M01_AXI_wdata(axil_intc_M01_AXI_WDATA),
        .M01_AXI_wready(axil_intc_M01_AXI_WREADY),
        .M01_AXI_wstrb(axil_intc_M01_AXI_WSTRB),
        .M01_AXI_wvalid(axil_intc_M01_AXI_WVALID),
        .M02_ACLK(1'b0),
        .M02_ARESETN(1'b0),
        .M02_AXI_araddr(axil_intc_M02_AXI_ARADDR),
        .M02_AXI_arprot(axil_intc_M02_AXI_ARPROT),
        .M02_AXI_arready(axil_intc_M02_AXI_ARREADY),
        .M02_AXI_arvalid(axil_intc_M02_AXI_ARVALID),
        .M02_AXI_awaddr(axil_intc_M02_AXI_AWADDR),
        .M02_AXI_awprot(axil_intc_M02_AXI_AWPROT),
        .M02_AXI_awready(axil_intc_M02_AXI_AWREADY),
        .M02_AXI_awvalid(axil_intc_M02_AXI_AWVALID),
        .M02_AXI_bready(axil_intc_M02_AXI_BREADY),
        .M02_AXI_bresp(axil_intc_M02_AXI_BRESP),
        .M02_AXI_bvalid(axil_intc_M02_AXI_BVALID),
        .M02_AXI_rdata(axil_intc_M02_AXI_RDATA),
        .M02_AXI_rready(axil_intc_M02_AXI_RREADY),
        .M02_AXI_rresp(axil_intc_M02_AXI_RRESP),
        .M02_AXI_rvalid(axil_intc_M02_AXI_RVALID),
        .M02_AXI_wdata(axil_intc_M02_AXI_WDATA),
        .M02_AXI_wready(axil_intc_M02_AXI_WREADY),
        .M02_AXI_wstrb(axil_intc_M02_AXI_WSTRB),
        .M02_AXI_wvalid(axil_intc_M02_AXI_WVALID),
        .M03_ACLK(1'b0),
        .M03_ARESETN(1'b0),
        .M03_AXI_araddr(axil_intc_M03_AXI_ARADDR),
        .M03_AXI_arprot(axil_intc_M03_AXI_ARPROT),
        .M03_AXI_arready(axil_intc_M03_AXI_ARREADY),
        .M03_AXI_arvalid(axil_intc_M03_AXI_ARVALID),
        .M03_AXI_awaddr(axil_intc_M03_AXI_AWADDR),
        .M03_AXI_awprot(axil_intc_M03_AXI_AWPROT),
        .M03_AXI_awready(axil_intc_M03_AXI_AWREADY),
        .M03_AXI_awvalid(axil_intc_M03_AXI_AWVALID),
        .M03_AXI_bready(axil_intc_M03_AXI_BREADY),
        .M03_AXI_bresp(axil_intc_M03_AXI_BRESP),
        .M03_AXI_bvalid(axil_intc_M03_AXI_BVALID),
        .M03_AXI_rdata(axil_intc_M03_AXI_RDATA),
        .M03_AXI_rready(axil_intc_M03_AXI_RREADY),
        .M03_AXI_rresp(axil_intc_M03_AXI_RRESP),
        .M03_AXI_rvalid(axil_intc_M03_AXI_RVALID),
        .M03_AXI_wdata(axil_intc_M03_AXI_WDATA),
        .M03_AXI_wready(axil_intc_M03_AXI_WREADY),
        .M03_AXI_wstrb(axil_intc_M03_AXI_WSTRB),
        .M03_AXI_wvalid(axil_intc_M03_AXI_WVALID),
        .M04_ACLK(ddr0_clk),
        .M04_ARESETN(psreset_gate_pr_shell_ddr_interconnect_aresetn),
        .M04_AXI_araddr(axil_intc_M04_AXI_ARADDR),
        .M04_AXI_arready(axil_intc_M04_AXI_ARREADY),
        .M04_AXI_arvalid(axil_intc_M04_AXI_ARVALID),
        .M04_AXI_awaddr(axil_intc_M04_AXI_AWADDR),
        .M04_AXI_awready(axil_intc_M04_AXI_AWREADY),
        .M04_AXI_awvalid(axil_intc_M04_AXI_AWVALID),
        .M04_AXI_bready(axil_intc_M04_AXI_BREADY),
        .M04_AXI_bresp(axil_intc_M04_AXI_BRESP),
        .M04_AXI_bvalid(axil_intc_M04_AXI_BVALID),
        .M04_AXI_rdata(axil_intc_M04_AXI_RDATA),
        .M04_AXI_rready(axil_intc_M04_AXI_RREADY),
        .M04_AXI_rresp(axil_intc_M04_AXI_RRESP),
        .M04_AXI_rvalid(axil_intc_M04_AXI_RVALID),
        .M04_AXI_wdata(axil_intc_M04_AXI_WDATA),
        .M04_AXI_wready(axil_intc_M04_AXI_WREADY),
        .M04_AXI_wstrb(axil_intc_M04_AXI_WSTRB),
        .M04_AXI_wvalid(axil_intc_M04_AXI_WVALID),
        .M05_ACLK(1'b0),
        .M05_ARESETN(1'b0),
        .M05_AXI_araddr({NLW_axil_intc_M05_AXI_araddr_UNCONNECTED[31:12],axil_intc_M05_AXI_ARADDR}),
        .M05_AXI_arready(axil_intc_M05_AXI_ARREADY),
        .M05_AXI_arvalid(axil_intc_M05_AXI_ARVALID),
        .M05_AXI_awaddr({NLW_axil_intc_M05_AXI_awaddr_UNCONNECTED[31:12],axil_intc_M05_AXI_AWADDR}),
        .M05_AXI_awready(axil_intc_M05_AXI_AWREADY),
        .M05_AXI_awvalid(axil_intc_M05_AXI_AWVALID),
        .M05_AXI_bready(axil_intc_M05_AXI_BREADY),
        .M05_AXI_bresp(axil_intc_M05_AXI_BRESP),
        .M05_AXI_bvalid(axil_intc_M05_AXI_BVALID),
        .M05_AXI_rdata(axil_intc_M05_AXI_RDATA),
        .M05_AXI_rready(axil_intc_M05_AXI_RREADY),
        .M05_AXI_rresp(axil_intc_M05_AXI_RRESP),
        .M05_AXI_rvalid(axil_intc_M05_AXI_RVALID),
        .M05_AXI_wdata(axil_intc_M05_AXI_WDATA),
        .M05_AXI_wready(axil_intc_M05_AXI_WREADY),
        .M05_AXI_wstrb(axil_intc_M05_AXI_WSTRB),
        .M05_AXI_wvalid(axil_intc_M05_AXI_WVALID),
        .M06_ACLK(1'b0),
        .M06_ARESETN(1'b0),
        .M06_AXI_araddr(axil_intc_M06_AXI_ARADDR),
        .M06_AXI_arprot(axil_intc_M06_AXI_ARPROT),
        .M06_AXI_arready(axil_intc_M06_AXI_ARREADY),
        .M06_AXI_arvalid(axil_intc_M06_AXI_ARVALID),
        .M06_AXI_awaddr(axil_intc_M06_AXI_AWADDR),
        .M06_AXI_awprot(axil_intc_M06_AXI_AWPROT),
        .M06_AXI_awready(axil_intc_M06_AXI_AWREADY),
        .M06_AXI_awvalid(axil_intc_M06_AXI_AWVALID),
        .M06_AXI_bready(axil_intc_M06_AXI_BREADY),
        .M06_AXI_bresp(axil_intc_M06_AXI_BRESP),
        .M06_AXI_bvalid(axil_intc_M06_AXI_BVALID),
        .M06_AXI_rdata(axil_intc_M06_AXI_RDATA),
        .M06_AXI_rready(axil_intc_M06_AXI_RREADY),
        .M06_AXI_rresp(axil_intc_M06_AXI_RRESP),
        .M06_AXI_rvalid(axil_intc_M06_AXI_RVALID),
        .M06_AXI_wdata(axil_intc_M06_AXI_WDATA),
        .M06_AXI_wready(axil_intc_M06_AXI_WREADY),
        .M06_AXI_wstrb(axil_intc_M06_AXI_WSTRB),
        .M06_AXI_wvalid(axil_intc_M06_AXI_WVALID),
        .M07_ACLK(1'b0),
        .M07_ARESETN(1'b0),
        .M07_AXI_araddr(axil_intc_M07_AXI_ARADDR),
        .M07_AXI_arprot(axil_intc_M07_AXI_ARPROT),
        .M07_AXI_arready(axil_intc_M07_AXI_ARREADY),
        .M07_AXI_arvalid(axil_intc_M07_AXI_ARVALID),
        .M07_AXI_awaddr(axil_intc_M07_AXI_AWADDR),
        .M07_AXI_awprot(axil_intc_M07_AXI_AWPROT),
        .M07_AXI_awready(axil_intc_M07_AXI_AWREADY),
        .M07_AXI_awvalid(axil_intc_M07_AXI_AWVALID),
        .M07_AXI_bready(axil_intc_M07_AXI_BREADY),
        .M07_AXI_bresp(axil_intc_M07_AXI_BRESP),
        .M07_AXI_bvalid(axil_intc_M07_AXI_BVALID),
        .M07_AXI_rdata(axil_intc_M07_AXI_RDATA),
        .M07_AXI_rready(axil_intc_M07_AXI_RREADY),
        .M07_AXI_rresp(axil_intc_M07_AXI_RRESP),
        .M07_AXI_rvalid(axil_intc_M07_AXI_RVALID),
        .M07_AXI_wdata(axil_intc_M07_AXI_WDATA),
        .M07_AXI_wready(axil_intc_M07_AXI_WREADY),
        .M07_AXI_wstrb(axil_intc_M07_AXI_WSTRB),
        .M07_AXI_wvalid(axil_intc_M07_AXI_WVALID),
        .M08_ACLK(1'b0),
        .M08_ARESETN(1'b0),
        .M08_AXI_araddr(axil_intc_M08_AXI_ARADDR),
        .M08_AXI_arprot(axil_intc_M08_AXI_ARPROT),
        .M08_AXI_arready(axil_intc_M08_AXI_ARREADY),
        .M08_AXI_arvalid(axil_intc_M08_AXI_ARVALID),
        .M08_AXI_awaddr(axil_intc_M08_AXI_AWADDR),
        .M08_AXI_awprot(axil_intc_M08_AXI_AWPROT),
        .M08_AXI_awready(axil_intc_M08_AXI_AWREADY),
        .M08_AXI_awvalid(axil_intc_M08_AXI_AWVALID),
        .M08_AXI_bready(axil_intc_M08_AXI_BREADY),
        .M08_AXI_bresp(axil_intc_M08_AXI_BRESP),
        .M08_AXI_bvalid(axil_intc_M08_AXI_BVALID),
        .M08_AXI_rdata(axil_intc_M08_AXI_RDATA),
        .M08_AXI_rready(axil_intc_M08_AXI_RREADY),
        .M08_AXI_rresp(axil_intc_M08_AXI_RRESP),
        .M08_AXI_rvalid(axil_intc_M08_AXI_RVALID),
        .M08_AXI_wdata(axil_intc_M08_AXI_WDATA),
        .M08_AXI_wready(axil_intc_M08_AXI_WREADY),
        .M08_AXI_wstrb(axil_intc_M08_AXI_WSTRB),
        .M08_AXI_wvalid(axil_intc_M08_AXI_WVALID),
        .S00_ACLK(1'b0),
        .S00_ARESETN(1'b0),
        .S00_AXI_araddr(plugin_cfg_axil_araddr),
        .S00_AXI_arprot(plugin_cfg_axil_arprot),
        .S00_AXI_arready(plugin_cfg_axil_arready),
        .S00_AXI_arvalid(plugin_cfg_axil_arvalid),
        .S00_AXI_awaddr(plugin_cfg_axil_awaddr),
        .S00_AXI_awprot(plugin_cfg_axil_awprot),
        .S00_AXI_awready(plugin_cfg_axil_awready),
        .S00_AXI_awvalid(plugin_cfg_axil_awvalid),
        .S00_AXI_bready(plugin_cfg_axil_bready),
        .S00_AXI_bresp(plugin_cfg_axil_bresp),
        .S00_AXI_bvalid(plugin_cfg_axil_bvalid),
        .S00_AXI_rdata(plugin_cfg_axil_rdata),
        .S00_AXI_rready(plugin_cfg_axil_rready),
        .S00_AXI_rresp(plugin_cfg_axil_rresp),
        .S00_AXI_rvalid(plugin_cfg_axil_rvalid),
        .S00_AXI_wdata(plugin_cfg_axil_wdata),
        .S00_AXI_wready(plugin_cfg_axil_wready),
        .S00_AXI_wstrb(plugin_cfg_axil_wstrb),
        .S00_AXI_wvalid(plugin_cfg_axil_wvalid));
  (* X_CORE_INFO = "aximm_master,Vivado 2020.2.2" *) 
  pfm_dynamic_aximm_master_0_0 aximm_master_0
       (.m_araddr(aximm_master_0_M_AXIMM_ARADDR),
        .m_arburst(aximm_master_0_M_AXIMM_ARBURST),
        .m_arcache(aximm_master_0_M_AXIMM_ARCACHE),
        .m_arlen(aximm_master_0_M_AXIMM_ARLEN),
        .m_arlock(aximm_master_0_M_AXIMM_ARLOCK),
        .m_arprot(aximm_master_0_M_AXIMM_ARPROT),
        .m_arqos(aximm_master_0_M_AXIMM_ARQOS),
        .m_arready(aximm_master_0_M_AXIMM_ARREADY),
        .m_arregion(NLW_aximm_master_0_m_arregion_UNCONNECTED[3:0]),
        .m_arsize(aximm_master_0_M_AXIMM_ARSIZE),
        .m_arvalid(aximm_master_0_M_AXIMM_ARVALID),
        .m_awaddr(aximm_master_0_M_AXIMM_AWADDR),
        .m_awburst(aximm_master_0_M_AXIMM_AWBURST),
        .m_awcache(aximm_master_0_M_AXIMM_AWCACHE),
        .m_awlen(aximm_master_0_M_AXIMM_AWLEN),
        .m_awlock(aximm_master_0_M_AXIMM_AWLOCK),
        .m_awprot(aximm_master_0_M_AXIMM_AWPROT),
        .m_awqos(aximm_master_0_M_AXIMM_AWQOS),
        .m_awready(aximm_master_0_M_AXIMM_AWREADY),
        .m_awregion(NLW_aximm_master_0_m_awregion_UNCONNECTED[3:0]),
        .m_awsize(aximm_master_0_M_AXIMM_AWSIZE),
        .m_awvalid(aximm_master_0_M_AXIMM_AWVALID),
        .m_bready(aximm_master_0_M_AXIMM_BREADY),
        .m_bresp(aximm_master_0_M_AXIMM_BRESP),
        .m_buser(aximm_master_0_M_AXIMM_BUSER),
        .m_bvalid(aximm_master_0_M_AXIMM_BVALID),
        .m_rdata(aximm_master_0_M_AXIMM_RDATA),
        .m_rlast(aximm_master_0_M_AXIMM_RLAST),
        .m_rready(aximm_master_0_M_AXIMM_RREADY),
        .m_rresp(aximm_master_0_M_AXIMM_RRESP),
        .m_rvalid(aximm_master_0_M_AXIMM_RVALID),
        .m_wdata(aximm_master_0_M_AXIMM_WDATA),
        .m_wlast(aximm_master_0_M_AXIMM_WLAST),
        .m_wready(aximm_master_0_M_AXIMM_WREADY),
        .m_wstrb(aximm_master_0_M_AXIMM_WSTRB),
        .m_wvalid(aximm_master_0_M_AXIMM_WVALID),
        .preserve_aclk(clkwiz_kernel_clk_out1));
  (* X_CORE_INFO = "bd_002e,Vivado 2020.2.2" *) 
  pfm_dynamic_debug_hub_0 debug_hub
       (.S_BSCAN_bscanid_en(m0_bscan_bscanid_en),
        .S_BSCAN_capture(m0_bscan_capture),
        .S_BSCAN_drck(m0_bscan_drck),
        .S_BSCAN_reset(m0_bscan_reset),
        .S_BSCAN_runtest(m0_bscan_runtest),
        .S_BSCAN_sel(m0_bscan_sel),
        .S_BSCAN_shift(m0_bscan_shift),
        .S_BSCAN_tck(m0_bscan_tck),
        .S_BSCAN_tdi(m0_bscan_tdi),
        .S_BSCAN_tdo(m0_bscan_tdo),
        .S_BSCAN_tms(m0_bscan_tms),
        .S_BSCAN_update(m0_bscan_update),
        .clk(plugin_axil_aclk));
  (* X_CORE_INFO = "ila,Vivado 2020.2.2" *) 
  pfm_dynamic_dummy_ila_0 dummy_ila
       (.clk(plugin_axil_aclk),
        .probe0(ARESETN_1));
  (* X_CORE_INFO = "softhub_egress,Vivado 2021.1" *) 
  pfm_dynamic_mae2p_0 mae2p
       (.axil_aclk(slice_clk),
        .axil_araddr(axil_intc_M00_AXI_ARADDR),
        .axil_aresetn(slice_rstn_1),
        .axil_arprot(axil_intc_M00_AXI_ARPROT),
        .axil_arready(axil_intc_M00_AXI_ARREADY),
        .axil_arvalid(axil_intc_M00_AXI_ARVALID),
        .axil_awaddr(axil_intc_M00_AXI_AWADDR),
        .axil_awprot(axil_intc_M00_AXI_AWPROT),
        .axil_awready(axil_intc_M00_AXI_AWREADY),
        .axil_awvalid(axil_intc_M00_AXI_AWVALID),
        .axil_bready(axil_intc_M00_AXI_BREADY),
        .axil_bresp(axil_intc_M00_AXI_BRESP),
        .axil_bvalid(axil_intc_M00_AXI_BVALID),
        .axil_rdata(axil_intc_M00_AXI_RDATA),
        .axil_rready(axil_intc_M00_AXI_RREADY),
        .axil_rresp(axil_intc_M00_AXI_RRESP),
        .axil_rvalid(axil_intc_M00_AXI_RVALID),
        .axil_wdata(axil_intc_M00_AXI_WDATA),
        .axil_wready(axil_intc_M00_AXI_WREADY),
        .axil_wstrb(axil_intc_M00_AXI_WSTRB),
        .axil_wvalid(axil_intc_M00_AXI_WVALID),
        .clk_plugin(clkwiz_kernel_clk_out1),
        .clk_slice(slice_clk),
        .dcm_af(mae2p_dcm_dcm_af),
        .dcm_mdata(mae2p_dcm_dcm_mdata),
        .dcm_meop(mae2p_dcm_dcm_meop),
        .dcm_msop(mae2p_dcm_dcm_msop),
        .dcm_mtype(mae2p_dcm_dcm_mtype),
        .dcm_vld(mae2p_dcm_dcm_vld),
        .icsb_af(mae2p_icsb_icsb_af),
        .icsb_chan(mae2p_icsb_icsb_chan),
        .icsb_data(mae2p_icsb_icsb_data),
        .icsb_eop(mae2p_icsb_icsb_eop),
        .icsb_eop_mty(mae2p_icsb_icsb_eop_mty),
        .icsb_err(mae2p_icsb_icsb_err),
        .icsb_sop(mae2p_icsb_icsb_sop),
        .icsb_vld(mae2p_icsb_icsb_vld),
        .kernel0_tdata(mae2p_kernel0_TDATA),
        .kernel0_tkeep(mae2p_kernel0_TKEEP),
        .kernel0_tlast(mae2p_kernel0_TLAST),
        .kernel0_tready(mae2p_kernel0_TREADY),
        .kernel0_tvalid(mae2p_kernel0_TVALID),
        .rst_plugin_n(reset_kernel_pr_plugin_rstn),
        .rst_slice_n(slice_rstn_1));
  (* X_CORE_INFO = "bd_d216,Vivado 2021.1" *) 
  pfm_dynamic_memory_subsystem_0 memory_subsystem
       (.M00_AXI_araddr(memory_subsystem_M00_AXI_ARADDR),
        .M00_AXI_arburst(memory_subsystem_M00_AXI_ARBURST),
        .M00_AXI_arcache(memory_subsystem_M00_AXI_ARCACHE),
        .M00_AXI_arid(NLW_memory_subsystem_M00_AXI_arid_UNCONNECTED),
        .M00_AXI_arlen(memory_subsystem_M00_AXI_ARLEN),
        .M00_AXI_arlock(memory_subsystem_M00_AXI_ARLOCK),
        .M00_AXI_arprot(memory_subsystem_M00_AXI_ARPROT),
        .M00_AXI_arqos(memory_subsystem_M00_AXI_ARQOS),
        .M00_AXI_arready(memory_subsystem_M00_AXI_ARREADY),
        .M00_AXI_arregion(memory_subsystem_M00_AXI_ARREGION),
        .M00_AXI_arsize(memory_subsystem_M00_AXI_ARSIZE),
        .M00_AXI_aruser(NLW_memory_subsystem_M00_AXI_aruser_UNCONNECTED),
        .M00_AXI_arvalid(memory_subsystem_M00_AXI_ARVALID),
        .M00_AXI_awaddr(memory_subsystem_M00_AXI_AWADDR),
        .M00_AXI_awburst(memory_subsystem_M00_AXI_AWBURST),
        .M00_AXI_awcache(memory_subsystem_M00_AXI_AWCACHE),
        .M00_AXI_awid(NLW_memory_subsystem_M00_AXI_awid_UNCONNECTED),
        .M00_AXI_awlen(memory_subsystem_M00_AXI_AWLEN),
        .M00_AXI_awlock(memory_subsystem_M00_AXI_AWLOCK),
        .M00_AXI_awprot(memory_subsystem_M00_AXI_AWPROT),
        .M00_AXI_awqos(memory_subsystem_M00_AXI_AWQOS),
        .M00_AXI_awready(memory_subsystem_M00_AXI_AWREADY),
        .M00_AXI_awregion(memory_subsystem_M00_AXI_AWREGION),
        .M00_AXI_awsize(memory_subsystem_M00_AXI_AWSIZE),
        .M00_AXI_awuser(NLW_memory_subsystem_M00_AXI_awuser_UNCONNECTED),
        .M00_AXI_awvalid(memory_subsystem_M00_AXI_AWVALID),
        .M00_AXI_bid(1'b0),
        .M00_AXI_bready(memory_subsystem_M00_AXI_BREADY),
        .M00_AXI_bresp(memory_subsystem_M00_AXI_BRESP),
        .M00_AXI_buser(1'b0),
        .M00_AXI_bvalid(memory_subsystem_M00_AXI_BVALID),
        .M00_AXI_rdata(memory_subsystem_M00_AXI_RDATA),
        .M00_AXI_rid(1'b0),
        .M00_AXI_rlast(memory_subsystem_M00_AXI_RLAST),
        .M00_AXI_rready(memory_subsystem_M00_AXI_RREADY),
        .M00_AXI_rresp(memory_subsystem_M00_AXI_RRESP),
        .M00_AXI_ruser(1'b0),
        .M00_AXI_rvalid(memory_subsystem_M00_AXI_RVALID),
        .M00_AXI_wdata(memory_subsystem_M00_AXI_WDATA),
        .M00_AXI_wid(NLW_memory_subsystem_M00_AXI_wid_UNCONNECTED),
        .M00_AXI_wlast(memory_subsystem_M00_AXI_WLAST),
        .M00_AXI_wready(memory_subsystem_M00_AXI_WREADY),
        .M00_AXI_wstrb(memory_subsystem_M00_AXI_WSTRB),
        .M00_AXI_wuser(NLW_memory_subsystem_M00_AXI_wuser_UNCONNECTED),
        .M00_AXI_wvalid(memory_subsystem_M00_AXI_WVALID),
        .S00_AXI_araddr(aximm_master_0_M_AXIMM_ARADDR),
        .S00_AXI_arburst(aximm_master_0_M_AXIMM_ARBURST),
        .S00_AXI_arcache(aximm_master_0_M_AXIMM_ARCACHE),
        .S00_AXI_arlen(aximm_master_0_M_AXIMM_ARLEN),
        .S00_AXI_arlock(aximm_master_0_M_AXIMM_ARLOCK),
        .S00_AXI_arprot(aximm_master_0_M_AXIMM_ARPROT),
        .S00_AXI_arqos(aximm_master_0_M_AXIMM_ARQOS),
        .S00_AXI_arready(aximm_master_0_M_AXIMM_ARREADY),
        .S00_AXI_arsize(aximm_master_0_M_AXIMM_ARSIZE),
        .S00_AXI_arvalid(aximm_master_0_M_AXIMM_ARVALID),
        .S00_AXI_awaddr(aximm_master_0_M_AXIMM_AWADDR),
        .S00_AXI_awburst(aximm_master_0_M_AXIMM_AWBURST),
        .S00_AXI_awcache(aximm_master_0_M_AXIMM_AWCACHE),
        .S00_AXI_awlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,aximm_master_0_M_AXIMM_AWLEN}),
        .S00_AXI_awlock(aximm_master_0_M_AXIMM_AWLOCK),
        .S00_AXI_awprot(aximm_master_0_M_AXIMM_AWPROT),
        .S00_AXI_awqos(aximm_master_0_M_AXIMM_AWQOS),
        .S00_AXI_awready(aximm_master_0_M_AXIMM_AWREADY),
        .S00_AXI_awsize(aximm_master_0_M_AXIMM_AWSIZE),
        .S00_AXI_awvalid(aximm_master_0_M_AXIMM_AWVALID),
        .S00_AXI_bready(aximm_master_0_M_AXIMM_BREADY),
        .S00_AXI_bresp(aximm_master_0_M_AXIMM_BRESP),
        .S00_AXI_buser(aximm_master_0_M_AXIMM_BUSER),
        .S00_AXI_bvalid(aximm_master_0_M_AXIMM_BVALID),
        .S00_AXI_rdata(aximm_master_0_M_AXIMM_RDATA),
        .S00_AXI_rlast(aximm_master_0_M_AXIMM_RLAST),
        .S00_AXI_rready(aximm_master_0_M_AXIMM_RREADY),
        .S00_AXI_rresp(aximm_master_0_M_AXIMM_RRESP),
        .S00_AXI_rvalid(aximm_master_0_M_AXIMM_RVALID),
        .S00_AXI_wdata(aximm_master_0_M_AXIMM_WDATA),
        .S00_AXI_wlast(aximm_master_0_M_AXIMM_WLAST),
        .S00_AXI_wready(aximm_master_0_M_AXIMM_WREADY),
        .S00_AXI_wstrb({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,aximm_master_0_M_AXIMM_WSTRB}),
        .S00_AXI_wvalid(aximm_master_0_M_AXIMM_WVALID),
        .aclk(clkwiz_kernel_clk_out1),
        .aresetn(reset_kernel_pr_plugin_rstn));
  (* X_CORE_INFO = "softhub_ingress,Vivado 2021.1" *) 
  pfm_dynamic_p2mae_0 p2mae
       (.axil_aclk(slice_clk),
        .axil_araddr(axil_intc_M02_AXI_ARADDR),
        .axil_aresetn(slice_rstn_1),
        .axil_arprot(axil_intc_M02_AXI_ARPROT),
        .axil_arready(axil_intc_M02_AXI_ARREADY),
        .axil_arvalid(axil_intc_M02_AXI_ARVALID),
        .axil_awaddr(axil_intc_M02_AXI_AWADDR),
        .axil_awprot(axil_intc_M02_AXI_AWPROT),
        .axil_awready(axil_intc_M02_AXI_AWREADY),
        .axil_awvalid(axil_intc_M02_AXI_AWVALID),
        .axil_bready(axil_intc_M02_AXI_BREADY),
        .axil_bresp(axil_intc_M02_AXI_BRESP),
        .axil_bvalid(axil_intc_M02_AXI_BVALID),
        .axil_rdata(axil_intc_M02_AXI_RDATA),
        .axil_rready(axil_intc_M02_AXI_RREADY),
        .axil_rresp(axil_intc_M02_AXI_RRESP),
        .axil_rvalid(axil_intc_M02_AXI_RVALID),
        .axil_wdata(axil_intc_M02_AXI_WDATA),
        .axil_wready(axil_intc_M02_AXI_WREADY),
        .axil_wstrb(axil_intc_M02_AXI_WSTRB),
        .axil_wvalid(axil_intc_M02_AXI_WVALID),
        .clk_plugin(clkwiz_kernel_clk_out1),
        .clk_slice(slice_clk),
        .icsb_af(p2mae_icsb_icsb_af),
        .icsb_chan(p2mae_icsb_icsb_chan),
        .icsb_data(p2mae_icsb_icsb_data),
        .icsb_eop(p2mae_icsb_icsb_eop),
        .icsb_eop_mty(p2mae_icsb_icsb_eop_mty),
        .icsb_err(p2mae_icsb_icsb_err),
        .icsb_sop(p2mae_icsb_icsb_sop),
        .icsb_vld(p2mae_icsb_icsb_vld),
        .kernel0_tdata(uninet_tx_m_axis_TDATA),
        .kernel0_tkeep(uninet_tx_m_axis_TKEEP),
        .kernel0_tlast(uninet_tx_m_axis_TLAST),
        .kernel0_tready(uninet_tx_m_axis_TREADY),
        .kernel0_tvalid(uninet_tx_m_axis_TVALID),
        .rd_notify_msg(p2mae_rd_notify_notify_msg),
        .rd_notify_vld(p2mae_rd_notify_notify_vld),
        .rst_plugin_n(reset_kernel_pr_plugin_rstn),
        .rst_slice_n(slice_rstn_1),
        .wr_notify_msg(p2mae_wr_notify_notify_msg),
        .wr_notify_vld(p2mae_wr_notify_notify_vld));
  (* X_CORE_INFO = "softhub_ingress,Vivado 2021.1" *) 
  pfm_dynamic_p2vnr_0 p2vnr
       (.axil_aclk(slice_clk),
        .axil_araddr(axil_intc_M03_AXI_ARADDR),
        .axil_aresetn(slice_rstn_1),
        .axil_arprot(axil_intc_M03_AXI_ARPROT),
        .axil_arready(axil_intc_M03_AXI_ARREADY),
        .axil_arvalid(axil_intc_M03_AXI_ARVALID),
        .axil_awaddr(axil_intc_M03_AXI_AWADDR),
        .axil_awprot(axil_intc_M03_AXI_AWPROT),
        .axil_awready(axil_intc_M03_AXI_AWREADY),
        .axil_awvalid(axil_intc_M03_AXI_AWVALID),
        .axil_bready(axil_intc_M03_AXI_BREADY),
        .axil_bresp(axil_intc_M03_AXI_BRESP),
        .axil_bvalid(axil_intc_M03_AXI_BVALID),
        .axil_rdata(axil_intc_M03_AXI_RDATA),
        .axil_rready(axil_intc_M03_AXI_RREADY),
        .axil_rresp(axil_intc_M03_AXI_RRESP),
        .axil_rvalid(axil_intc_M03_AXI_RVALID),
        .axil_wdata(axil_intc_M03_AXI_WDATA),
        .axil_wready(axil_intc_M03_AXI_WREADY),
        .axil_wstrb(axil_intc_M03_AXI_WSTRB),
        .axil_wvalid(axil_intc_M03_AXI_WVALID),
        .clk_plugin(clkwiz_kernel_clk_out1),
        .clk_slice(slice_clk),
        .icsb_af(p2vnr_icsb_icsb_af),
        .icsb_chan(p2vnr_icsb_icsb_chan),
        .icsb_data(p2vnr_icsb_icsb_data),
        .icsb_eop(p2vnr_icsb_icsb_eop),
        .icsb_eop_mty(p2vnr_icsb_icsb_eop_mty),
        .icsb_err(p2vnr_icsb_icsb_err),
        .icsb_sop(p2vnr_icsb_icsb_sop),
        .icsb_vld(p2vnr_icsb_icsb_vld),
        .kernel0_tdata(uninet_rx_m_axis_TDATA),
        .kernel0_tkeep(uninet_rx_m_axis_TKEEP),
        .kernel0_tlast(uninet_rx_m_axis_TLAST),
        .kernel0_tready(uninet_rx_m_axis_TREADY),
        .kernel0_tvalid(uninet_rx_m_axis_TVALID),
        .rd_notify_msg(p2vnr_rd_notify_notify_msg),
        .rd_notify_vld(p2vnr_rd_notify_notify_vld),
        .rst_plugin_n(reset_kernel_pr_plugin_rstn),
        .rst_slice_n(slice_rstn_1),
        .wr_notify_msg(p2vnr_wr_notify_notify_msg),
        .wr_notify_vld(p2vnr_wr_notify_notify_vld));
  (* X_CORE_INFO = "softhub_ingress,Vivado 2021.1" *) 
  pfm_dynamic_p2vnt_0 p2vnt
       (.axil_aclk(slice_clk),
        .axil_araddr(axil_intc_M07_AXI_ARADDR),
        .axil_aresetn(slice_rstn_1),
        .axil_arprot(axil_intc_M07_AXI_ARPROT),
        .axil_arready(axil_intc_M07_AXI_ARREADY),
        .axil_arvalid(axil_intc_M07_AXI_ARVALID),
        .axil_awaddr(axil_intc_M07_AXI_AWADDR),
        .axil_awprot(axil_intc_M07_AXI_AWPROT),
        .axil_awready(axil_intc_M07_AXI_AWREADY),
        .axil_awvalid(axil_intc_M07_AXI_AWVALID),
        .axil_bready(axil_intc_M07_AXI_BREADY),
        .axil_bresp(axil_intc_M07_AXI_BRESP),
        .axil_bvalid(axil_intc_M07_AXI_BVALID),
        .axil_rdata(axil_intc_M07_AXI_RDATA),
        .axil_rready(axil_intc_M07_AXI_RREADY),
        .axil_rresp(axil_intc_M07_AXI_RRESP),
        .axil_rvalid(axil_intc_M07_AXI_RVALID),
        .axil_wdata(axil_intc_M07_AXI_WDATA),
        .axil_wready(axil_intc_M07_AXI_WREADY),
        .axil_wstrb(axil_intc_M07_AXI_WSTRB),
        .axil_wvalid(axil_intc_M07_AXI_WVALID),
        .clk_plugin(clkwiz_kernel_clk_out1),
        .clk_slice(slice_clk),
        .icsb_af(p2vnt_icsb_icsb_af),
        .icsb_chan(p2vnt_icsb_icsb_chan),
        .icsb_data(p2vnt_icsb_icsb_data),
        .icsb_eop(p2vnt_icsb_icsb_eop),
        .icsb_eop_mty(p2vnt_icsb_icsb_eop_mty),
        .icsb_err(p2vnt_icsb_icsb_err),
        .icsb_sop(p2vnt_icsb_icsb_sop),
        .icsb_vld(p2vnt_icsb_icsb_vld),
        .kernel0_tdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .kernel0_tkeep({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .kernel0_tlast(1'b0),
        .kernel0_tready(NLW_p2vnt_kernel0_tready_UNCONNECTED),
        .kernel0_tvalid(1'b0),
        .rd_notify_msg(p2vnt_rd_notify_notify_msg),
        .rd_notify_vld(p2vnt_rd_notify_notify_vld),
        .rst_plugin_n(reset_kernel_pr_plugin_rstn),
        .rst_slice_n(slice_rstn_1),
        .wr_notify_msg(p2vnt_wr_notify_notify_msg),
        .wr_notify_vld(p2vnt_wr_notify_notify_vld));
  (* X_CORE_INFO = "axi_firewall_v1_1_3_top,Vivado 2021.1" *) 
  pfm_dynamic_plugin_firewall_0 plugin_firewall
       (.aclk(plugin_axil_aclk),
        .aresetn(ARESETN_1),
        .ip2intc_irpt(plugin_firewall_ip2intc_irpt),
        .m_axi_araddr(axi_firewall_0_M_AXI_ARADDR),
        .m_axi_arprot(axi_firewall_0_M_AXI_ARPROT),
        .m_axi_arready(axi_firewall_0_M_AXI_ARREADY),
        .m_axi_arvalid(axi_firewall_0_M_AXI_ARVALID),
        .m_axi_awaddr(axi_firewall_0_M_AXI_AWADDR),
        .m_axi_awprot(axi_firewall_0_M_AXI_AWPROT),
        .m_axi_awready(axi_firewall_0_M_AXI_AWREADY),
        .m_axi_awvalid(axi_firewall_0_M_AXI_AWVALID),
        .m_axi_bready(axi_firewall_0_M_AXI_BREADY),
        .m_axi_bresp(axi_firewall_0_M_AXI_BRESP),
        .m_axi_bvalid(axi_firewall_0_M_AXI_BVALID),
        .m_axi_rdata(axi_firewall_0_M_AXI_RDATA),
        .m_axi_rready(axi_firewall_0_M_AXI_RREADY),
        .m_axi_rresp(axi_firewall_0_M_AXI_RRESP),
        .m_axi_rvalid(axi_firewall_0_M_AXI_RVALID),
        .m_axi_wdata(axi_firewall_0_M_AXI_WDATA),
        .m_axi_wready(axi_firewall_0_M_AXI_WREADY),
        .m_axi_wstrb(axi_firewall_0_M_AXI_WSTRB),
        .m_axi_wvalid(axi_firewall_0_M_AXI_WVALID),
        .mi_r_error(plugin_firewall_mi_r_error),
        .mi_w_error(plugin_firewall_mi_w_error),
        .s_axi_araddr(axil_intc_M06_AXI_ARADDR),
        .s_axi_arprot(axil_intc_M06_AXI_ARPROT),
        .s_axi_arready(axil_intc_M06_AXI_ARREADY),
        .s_axi_arvalid(axil_intc_M06_AXI_ARVALID),
        .s_axi_awaddr(axil_intc_M06_AXI_AWADDR),
        .s_axi_awprot(axil_intc_M06_AXI_AWPROT),
        .s_axi_awready(axil_intc_M06_AXI_AWREADY),
        .s_axi_awvalid(axil_intc_M06_AXI_AWVALID),
        .s_axi_bready(axil_intc_M06_AXI_BREADY),
        .s_axi_bresp(axil_intc_M06_AXI_BRESP),
        .s_axi_bvalid(axil_intc_M06_AXI_BVALID),
        .s_axi_ctl_araddr(axil_intc_M05_AXI_ARADDR),
        .s_axi_ctl_arready(axil_intc_M05_AXI_ARREADY),
        .s_axi_ctl_arvalid(axil_intc_M05_AXI_ARVALID),
        .s_axi_ctl_awaddr(axil_intc_M05_AXI_AWADDR),
        .s_axi_ctl_awready(axil_intc_M05_AXI_AWREADY),
        .s_axi_ctl_awvalid(axil_intc_M05_AXI_AWVALID),
        .s_axi_ctl_bready(axil_intc_M05_AXI_BREADY),
        .s_axi_ctl_bresp(axil_intc_M05_AXI_BRESP),
        .s_axi_ctl_bvalid(axil_intc_M05_AXI_BVALID),
        .s_axi_ctl_rdata(axil_intc_M05_AXI_RDATA),
        .s_axi_ctl_rready(axil_intc_M05_AXI_RREADY),
        .s_axi_ctl_rresp(axil_intc_M05_AXI_RRESP),
        .s_axi_ctl_rvalid(axil_intc_M05_AXI_RVALID),
        .s_axi_ctl_wdata(axil_intc_M05_AXI_WDATA),
        .s_axi_ctl_wready(axil_intc_M05_AXI_WREADY),
        .s_axi_ctl_wstrb(axil_intc_M05_AXI_WSTRB),
        .s_axi_ctl_wvalid(axil_intc_M05_AXI_WVALID),
        .s_axi_rdata(axil_intc_M06_AXI_RDATA),
        .s_axi_rready(axil_intc_M06_AXI_RREADY),
        .s_axi_rresp(axil_intc_M06_AXI_RRESP),
        .s_axi_rvalid(axil_intc_M06_AXI_RVALID),
        .s_axi_wdata(axil_intc_M06_AXI_WDATA),
        .s_axi_wready(axil_intc_M06_AXI_WREADY),
        .s_axi_wstrb(axil_intc_M06_AXI_WSTRB),
        .s_axi_wvalid(axil_intc_M06_AXI_WVALID));
  (* X_CORE_INFO = "proc_sys_reset,Vivado 2020.2.2" *) 
  pfm_dynamic_psreset_gate_pr_axil_0 psreset_gate_pr_axil
       (.aux_reset_in(1'b1),
        .bus_struct_reset(NLW_psreset_gate_pr_axil_bus_struct_reset_UNCONNECTED[0]),
        .dcm_locked(axil_clk_locked),
        .ext_reset_in(softhub_rst_n),
        .interconnect_aresetn(ARESETN_1),
        .mb_debug_sys_rst(1'b0),
        .mb_reset(NLW_psreset_gate_pr_axil_mb_reset_UNCONNECTED),
        .peripheral_aresetn(NLW_psreset_gate_pr_axil_peripheral_aresetn_UNCONNECTED[0]),
        .peripheral_reset(NLW_psreset_gate_pr_axil_peripheral_reset_UNCONNECTED[0]),
        .slowest_sync_clk(plugin_axil_aclk));
  (* X_CORE_INFO = "proc_sys_reset,Vivado 2020.2.2" *) 
  pfm_dynamic_psreset_gate_pr_kernel_0 psreset_gate_pr_kernel
       (.aux_reset_in(1'b1),
        .bus_struct_reset(NLW_psreset_gate_pr_kernel_bus_struct_reset_UNCONNECTED[0]),
        .dcm_locked(plugin_clk_locked),
        .ext_reset_in(reset_kernel_pr),
        .interconnect_aresetn(reset_kernel_pr_plugin_rstn),
        .mb_debug_sys_rst(1'b0),
        .mb_reset(NLW_psreset_gate_pr_kernel_mb_reset_UNCONNECTED),
        .peripheral_aresetn(psreset_gate_pr_kernel_peripheral_aresetn),
        .peripheral_reset(NLW_psreset_gate_pr_kernel_peripheral_reset_UNCONNECTED[0]),
        .slowest_sync_clk(clkwiz_kernel_clk_out1));
  (* X_CORE_INFO = "proc_sys_reset,Vivado 2020.2.2" *) 
  pfm_dynamic_psreset_gate_pr_shell_ddr_0 psreset_gate_pr_shell_ddr
       (.aux_reset_in(1'b1),
        .bus_struct_reset(NLW_psreset_gate_pr_shell_ddr_bus_struct_reset_UNCONNECTED[0]),
        .dcm_locked(1'b1),
        .ext_reset_in(ddr0_resetn),
        .interconnect_aresetn(psreset_gate_pr_shell_ddr_interconnect_aresetn),
        .mb_debug_sys_rst(1'b0),
        .mb_reset(NLW_psreset_gate_pr_shell_ddr_mb_reset_UNCONNECTED),
        .peripheral_aresetn(NLW_psreset_gate_pr_shell_ddr_peripheral_aresetn_UNCONNECTED[0]),
        .peripheral_reset(NLW_psreset_gate_pr_shell_ddr_peripheral_reset_UNCONNECTED[0]),
        .slowest_sync_clk(ddr0_clk));
  (* X_CORE_INFO = "proc_sys_reset,Vivado 2020.2.2" *) 
  pfm_dynamic_psreset_gate_pr_softhub_0 psreset_gate_pr_softhub
       (.aux_reset_in(1'b1),
        .bus_struct_reset(NLW_psreset_gate_pr_softhub_bus_struct_reset_UNCONNECTED[0]),
        .dcm_locked(slice_clk_locked),
        .ext_reset_in(softhub_rst_n),
        .interconnect_aresetn(NLW_psreset_gate_pr_softhub_interconnect_aresetn_UNCONNECTED[0]),
        .mb_debug_sys_rst(1'b0),
        .mb_reset(NLW_psreset_gate_pr_softhub_mb_reset_UNCONNECTED),
        .peripheral_aresetn(slice_rstn_1),
        .peripheral_reset(NLW_psreset_gate_pr_softhub_peripheral_reset_UNCONNECTED[0]),
        .slowest_sync_clk(slice_clk));
  (* X_CORE_INFO = "axi_register_slice_v2_1_24_axi_register_slice,Vivado 2021.1" *) 
  pfm_dynamic_shell_ddr_firewall_reg_0 shell_ddr_firewall_reg
       (.aclk(ddr0_clk),
        .aresetn(psreset_gate_pr_shell_ddr_interconnect_aresetn),
        .m_axi_araddr(shell_ddr_M00_AXI_araddr),
        .m_axi_arburst(shell_ddr_M00_AXI_arburst),
        .m_axi_arcache(shell_ddr_M00_AXI_arcache),
        .m_axi_arlen(shell_ddr_M00_AXI_arlen),
        .m_axi_arlock(shell_ddr_M00_AXI_arlock),
        .m_axi_arprot(shell_ddr_M00_AXI_arprot),
        .m_axi_arqos(shell_ddr_M00_AXI_arqos),
        .m_axi_arready(shell_ddr_M00_AXI_arready),
        .m_axi_arregion(shell_ddr_M00_AXI_arregion),
        .m_axi_arsize(shell_ddr_M00_AXI_arsize),
        .m_axi_arvalid(shell_ddr_M00_AXI_arvalid),
        .m_axi_awaddr(shell_ddr_M00_AXI_awaddr),
        .m_axi_awburst(shell_ddr_M00_AXI_awburst),
        .m_axi_awcache(shell_ddr_M00_AXI_awcache),
        .m_axi_awlen(shell_ddr_M00_AXI_awlen),
        .m_axi_awlock(shell_ddr_M00_AXI_awlock),
        .m_axi_awprot(shell_ddr_M00_AXI_awprot),
        .m_axi_awqos(shell_ddr_M00_AXI_awqos),
        .m_axi_awready(shell_ddr_M00_AXI_awready),
        .m_axi_awregion(shell_ddr_M00_AXI_awregion),
        .m_axi_awsize(shell_ddr_M00_AXI_awsize),
        .m_axi_awvalid(shell_ddr_M00_AXI_awvalid),
        .m_axi_bready(shell_ddr_M00_AXI_bready),
        .m_axi_bresp(shell_ddr_M00_AXI_bresp),
        .m_axi_bvalid(shell_ddr_M00_AXI_bvalid),
        .m_axi_rdata(shell_ddr_M00_AXI_rdata),
        .m_axi_rlast(shell_ddr_M00_AXI_rlast),
        .m_axi_rready(shell_ddr_M00_AXI_rready),
        .m_axi_rresp(shell_ddr_M00_AXI_rresp),
        .m_axi_rvalid(shell_ddr_M00_AXI_rvalid),
        .m_axi_wdata(shell_ddr_M00_AXI_wdata),
        .m_axi_wlast(shell_ddr_M00_AXI_wlast),
        .m_axi_wready(shell_ddr_M00_AXI_wready),
        .m_axi_wstrb(shell_ddr_M00_AXI_wstrb),
        .m_axi_wvalid(shell_ddr_M00_AXI_wvalid),
        .s_axi_araddr(shell_ddr_reverse_firewall_M_AXI_ARADDR),
        .s_axi_arburst(shell_ddr_reverse_firewall_M_AXI_ARBURST),
        .s_axi_arcache(shell_ddr_reverse_firewall_M_AXI_ARCACHE),
        .s_axi_arlen(shell_ddr_reverse_firewall_M_AXI_ARLEN),
        .s_axi_arlock(shell_ddr_reverse_firewall_M_AXI_ARLOCK),
        .s_axi_arprot(shell_ddr_reverse_firewall_M_AXI_ARPROT),
        .s_axi_arqos(shell_ddr_reverse_firewall_M_AXI_ARQOS),
        .s_axi_arready(shell_ddr_reverse_firewall_M_AXI_ARREADY),
        .s_axi_arregion(shell_ddr_reverse_firewall_M_AXI_ARREGION),
        .s_axi_arsize(shell_ddr_reverse_firewall_M_AXI_ARSIZE),
        .s_axi_arvalid(shell_ddr_reverse_firewall_M_AXI_ARVALID),
        .s_axi_awaddr(shell_ddr_reverse_firewall_M_AXI_AWADDR),
        .s_axi_awburst(shell_ddr_reverse_firewall_M_AXI_AWBURST),
        .s_axi_awcache(shell_ddr_reverse_firewall_M_AXI_AWCACHE),
        .s_axi_awlen(shell_ddr_reverse_firewall_M_AXI_AWLEN),
        .s_axi_awlock(shell_ddr_reverse_firewall_M_AXI_AWLOCK),
        .s_axi_awprot(shell_ddr_reverse_firewall_M_AXI_AWPROT),
        .s_axi_awqos(shell_ddr_reverse_firewall_M_AXI_AWQOS),
        .s_axi_awready(shell_ddr_reverse_firewall_M_AXI_AWREADY),
        .s_axi_awregion(shell_ddr_reverse_firewall_M_AXI_AWREGION),
        .s_axi_awsize(shell_ddr_reverse_firewall_M_AXI_AWSIZE),
        .s_axi_awvalid(shell_ddr_reverse_firewall_M_AXI_AWVALID),
        .s_axi_bready(shell_ddr_reverse_firewall_M_AXI_BREADY),
        .s_axi_bresp(shell_ddr_reverse_firewall_M_AXI_BRESP),
        .s_axi_bvalid(shell_ddr_reverse_firewall_M_AXI_BVALID),
        .s_axi_rdata(shell_ddr_reverse_firewall_M_AXI_RDATA),
        .s_axi_rlast(shell_ddr_reverse_firewall_M_AXI_RLAST),
        .s_axi_rready(shell_ddr_reverse_firewall_M_AXI_RREADY),
        .s_axi_rresp(shell_ddr_reverse_firewall_M_AXI_RRESP),
        .s_axi_rvalid(shell_ddr_reverse_firewall_M_AXI_RVALID),
        .s_axi_wdata(shell_ddr_reverse_firewall_M_AXI_WDATA),
        .s_axi_wlast(shell_ddr_reverse_firewall_M_AXI_WLAST),
        .s_axi_wready(shell_ddr_reverse_firewall_M_AXI_WREADY),
        .s_axi_wstrb(shell_ddr_reverse_firewall_M_AXI_WSTRB),
        .s_axi_wvalid(shell_ddr_reverse_firewall_M_AXI_WVALID));
  (* X_CORE_INFO = "axi_firewall_v1_1_3_top,Vivado 2021.1" *) 
  pfm_dynamic_shell_ddr_reverse_firewall_0 shell_ddr_reverse_firewall
       (.aclk(ddr0_clk),
        .aresetn(psreset_gate_pr_shell_ddr_interconnect_aresetn),
        .ip2intc_irpt(axi_firewall_1_ip2intc_irpt),
        .m_axi_araddr(shell_ddr_reverse_firewall_M_AXI_ARADDR),
        .m_axi_arburst(shell_ddr_reverse_firewall_M_AXI_ARBURST),
        .m_axi_arcache(shell_ddr_reverse_firewall_M_AXI_ARCACHE),
        .m_axi_arlen(shell_ddr_reverse_firewall_M_AXI_ARLEN),
        .m_axi_arlock(shell_ddr_reverse_firewall_M_AXI_ARLOCK),
        .m_axi_arprot(shell_ddr_reverse_firewall_M_AXI_ARPROT),
        .m_axi_arqos(shell_ddr_reverse_firewall_M_AXI_ARQOS),
        .m_axi_arready(shell_ddr_reverse_firewall_M_AXI_ARREADY),
        .m_axi_arregion(shell_ddr_reverse_firewall_M_AXI_ARREGION),
        .m_axi_arsize(shell_ddr_reverse_firewall_M_AXI_ARSIZE),
        .m_axi_arvalid(shell_ddr_reverse_firewall_M_AXI_ARVALID),
        .m_axi_awaddr(shell_ddr_reverse_firewall_M_AXI_AWADDR),
        .m_axi_awburst(shell_ddr_reverse_firewall_M_AXI_AWBURST),
        .m_axi_awcache(shell_ddr_reverse_firewall_M_AXI_AWCACHE),
        .m_axi_awlen(shell_ddr_reverse_firewall_M_AXI_AWLEN),
        .m_axi_awlock(shell_ddr_reverse_firewall_M_AXI_AWLOCK),
        .m_axi_awprot(shell_ddr_reverse_firewall_M_AXI_AWPROT),
        .m_axi_awqos(shell_ddr_reverse_firewall_M_AXI_AWQOS),
        .m_axi_awready(shell_ddr_reverse_firewall_M_AXI_AWREADY),
        .m_axi_awregion(shell_ddr_reverse_firewall_M_AXI_AWREGION),
        .m_axi_awsize(shell_ddr_reverse_firewall_M_AXI_AWSIZE),
        .m_axi_awvalid(shell_ddr_reverse_firewall_M_AXI_AWVALID),
        .m_axi_bready(shell_ddr_reverse_firewall_M_AXI_BREADY),
        .m_axi_bresp(shell_ddr_reverse_firewall_M_AXI_BRESP),
        .m_axi_bvalid(shell_ddr_reverse_firewall_M_AXI_BVALID),
        .m_axi_rdata(shell_ddr_reverse_firewall_M_AXI_RDATA),
        .m_axi_rlast(shell_ddr_reverse_firewall_M_AXI_RLAST),
        .m_axi_rready(shell_ddr_reverse_firewall_M_AXI_RREADY),
        .m_axi_rresp(shell_ddr_reverse_firewall_M_AXI_RRESP),
        .m_axi_rvalid(shell_ddr_reverse_firewall_M_AXI_RVALID),
        .m_axi_wdata(shell_ddr_reverse_firewall_M_AXI_WDATA),
        .m_axi_wlast(shell_ddr_reverse_firewall_M_AXI_WLAST),
        .m_axi_wready(shell_ddr_reverse_firewall_M_AXI_WREADY),
        .m_axi_wstrb(shell_ddr_reverse_firewall_M_AXI_WSTRB),
        .m_axi_wvalid(shell_ddr_reverse_firewall_M_AXI_WVALID),
        .s_axi_araddr(axi_clock_converter_0_M_AXI_ARADDR),
        .s_axi_arburst(axi_clock_converter_0_M_AXI_ARBURST),
        .s_axi_arcache(axi_clock_converter_0_M_AXI_ARCACHE),
        .s_axi_arlen(axi_clock_converter_0_M_AXI_ARLEN),
        .s_axi_arlock(axi_clock_converter_0_M_AXI_ARLOCK),
        .s_axi_arprot(axi_clock_converter_0_M_AXI_ARPROT),
        .s_axi_arqos(axi_clock_converter_0_M_AXI_ARQOS),
        .s_axi_arready(axi_clock_converter_0_M_AXI_ARREADY),
        .s_axi_arregion(axi_clock_converter_0_M_AXI_ARREGION),
        .s_axi_arsize(axi_clock_converter_0_M_AXI_ARSIZE),
        .s_axi_arvalid(axi_clock_converter_0_M_AXI_ARVALID),
        .s_axi_awaddr(axi_clock_converter_0_M_AXI_AWADDR),
        .s_axi_awburst(axi_clock_converter_0_M_AXI_AWBURST),
        .s_axi_awcache(axi_clock_converter_0_M_AXI_AWCACHE),
        .s_axi_awlen(axi_clock_converter_0_M_AXI_AWLEN),
        .s_axi_awlock(axi_clock_converter_0_M_AXI_AWLOCK),
        .s_axi_awprot(axi_clock_converter_0_M_AXI_AWPROT),
        .s_axi_awqos(axi_clock_converter_0_M_AXI_AWQOS),
        .s_axi_awready(axi_clock_converter_0_M_AXI_AWREADY),
        .s_axi_awregion(axi_clock_converter_0_M_AXI_AWREGION),
        .s_axi_awsize(axi_clock_converter_0_M_AXI_AWSIZE),
        .s_axi_awvalid(axi_clock_converter_0_M_AXI_AWVALID),
        .s_axi_bready(axi_clock_converter_0_M_AXI_BREADY),
        .s_axi_bresp(axi_clock_converter_0_M_AXI_BRESP),
        .s_axi_bvalid(axi_clock_converter_0_M_AXI_BVALID),
        .s_axi_ctl_araddr(axil_intc_M04_AXI_ARADDR),
        .s_axi_ctl_arready(axil_intc_M04_AXI_ARREADY),
        .s_axi_ctl_arvalid(axil_intc_M04_AXI_ARVALID),
        .s_axi_ctl_awaddr(axil_intc_M04_AXI_AWADDR),
        .s_axi_ctl_awready(axil_intc_M04_AXI_AWREADY),
        .s_axi_ctl_awvalid(axil_intc_M04_AXI_AWVALID),
        .s_axi_ctl_bready(axil_intc_M04_AXI_BREADY),
        .s_axi_ctl_bresp(axil_intc_M04_AXI_BRESP),
        .s_axi_ctl_bvalid(axil_intc_M04_AXI_BVALID),
        .s_axi_ctl_rdata(axil_intc_M04_AXI_RDATA),
        .s_axi_ctl_rready(axil_intc_M04_AXI_RREADY),
        .s_axi_ctl_rresp(axil_intc_M04_AXI_RRESP),
        .s_axi_ctl_rvalid(axil_intc_M04_AXI_RVALID),
        .s_axi_ctl_wdata(axil_intc_M04_AXI_WDATA),
        .s_axi_ctl_wready(axil_intc_M04_AXI_WREADY),
        .s_axi_ctl_wstrb(axil_intc_M04_AXI_WSTRB),
        .s_axi_ctl_wvalid(axil_intc_M04_AXI_WVALID),
        .s_axi_rdata(axi_clock_converter_0_M_AXI_RDATA),
        .s_axi_rlast(axi_clock_converter_0_M_AXI_RLAST),
        .s_axi_rready(axi_clock_converter_0_M_AXI_RREADY),
        .s_axi_rresp(axi_clock_converter_0_M_AXI_RRESP),
        .s_axi_rvalid(axi_clock_converter_0_M_AXI_RVALID),
        .s_axi_wdata(axi_clock_converter_0_M_AXI_WDATA),
        .s_axi_wlast(axi_clock_converter_0_M_AXI_WLAST),
        .s_axi_wready(axi_clock_converter_0_M_AXI_WREADY),
        .s_axi_wstrb(axi_clock_converter_0_M_AXI_WSTRB),
        .s_axi_wvalid(axi_clock_converter_0_M_AXI_WVALID),
        .si_r_error(shell_ddr_reverse_firewall_si_r_error),
        .si_w_error(shell_ddr_reverse_firewall_si_w_error));
  (* X_CORE_INFO = "design_1,Vivado 2021.1" *) 
  pfm_dynamic_uninet_rx_0 uninet_rx
       (.cam_mem_aclk(clkwiz_kernel_clk_out1),
        .cam_mem_aresetn(psreset_gate_pr_kernel_peripheral_aresetn),
        .m_axis_tdata(uninet_rx_m_axis_TDATA),
        .m_axis_tkeep(uninet_rx_m_axis_TKEEP),
        .m_axis_tlast(uninet_rx_m_axis_TLAST),
        .m_axis_tready(uninet_rx_m_axis_TREADY),
        .m_axis_tvalid(uninet_rx_m_axis_TVALID),
        .s_axi_aclk(clkwiz_kernel_clk_out1),
        .s_axi_araddr(axi_interconnect_0_M02_AXI_ARADDR),
        .s_axi_aresetn(psreset_gate_pr_kernel_peripheral_aresetn),
        .s_axi_arready(axi_interconnect_0_M02_AXI_ARREADY),
        .s_axi_arvalid(axi_interconnect_0_M02_AXI_ARVALID),
        .s_axi_awaddr(axi_interconnect_0_M02_AXI_AWADDR),
        .s_axi_awready(axi_interconnect_0_M02_AXI_AWREADY),
        .s_axi_awvalid(axi_interconnect_0_M02_AXI_AWVALID),
        .s_axi_bready(axi_interconnect_0_M02_AXI_BREADY),
        .s_axi_bresp(axi_interconnect_0_M02_AXI_BRESP),
        .s_axi_bvalid(axi_interconnect_0_M02_AXI_BVALID),
        .s_axi_rdata(axi_interconnect_0_M02_AXI_RDATA),
        .s_axi_rready(axi_interconnect_0_M02_AXI_RREADY),
        .s_axi_rresp(axi_interconnect_0_M02_AXI_RRESP),
        .s_axi_rvalid(axi_interconnect_0_M02_AXI_RVALID),
        .s_axi_wdata(axi_interconnect_0_M02_AXI_WDATA),
        .s_axi_wready(axi_interconnect_0_M02_AXI_WREADY),
        .s_axi_wstrb(axi_interconnect_0_M02_AXI_WSTRB),
        .s_axi_wvalid(axi_interconnect_0_M02_AXI_WVALID),
        .s_axis_aclk(clkwiz_kernel_clk_out1),
        .s_axis_aresetn(psreset_gate_pr_kernel_peripheral_aresetn),
        .s_axis_tdata(mae2p_kernel0_TDATA),
        .s_axis_tkeep(mae2p_kernel0_TKEEP),
        .s_axis_tlast(mae2p_kernel0_TLAST),
        .s_axis_tready(mae2p_kernel0_TREADY),
        .s_axis_tvalid(mae2p_kernel0_TVALID));
  (* X_CORE_INFO = "design_1,Vivado 2021.1" *) 
  pfm_dynamic_uninet_tx_0 uninet_tx
       (.cam_mem_aclk(clkwiz_kernel_clk_out1),
        .cam_mem_aresetn(psreset_gate_pr_kernel_peripheral_aresetn),
        .m_axis_tdata(uninet_tx_m_axis_TDATA),
        .m_axis_tkeep(uninet_tx_m_axis_TKEEP),
        .m_axis_tlast(uninet_tx_m_axis_TLAST),
        .m_axis_tready(uninet_tx_m_axis_TREADY),
        .m_axis_tvalid(uninet_tx_m_axis_TVALID),
        .s_axi_aclk(clkwiz_kernel_clk_out1),
        .s_axi_araddr(axi_interconnect_0_M01_AXI_ARADDR),
        .s_axi_aresetn(psreset_gate_pr_kernel_peripheral_aresetn),
        .s_axi_arready(axi_interconnect_0_M01_AXI_ARREADY),
        .s_axi_arvalid(axi_interconnect_0_M01_AXI_ARVALID),
        .s_axi_awaddr(axi_interconnect_0_M01_AXI_AWADDR),
        .s_axi_awready(axi_interconnect_0_M01_AXI_AWREADY),
        .s_axi_awvalid(axi_interconnect_0_M01_AXI_AWVALID),
        .s_axi_bready(axi_interconnect_0_M01_AXI_BREADY),
        .s_axi_bresp(axi_interconnect_0_M01_AXI_BRESP),
        .s_axi_bvalid(axi_interconnect_0_M01_AXI_BVALID),
        .s_axi_rdata(axi_interconnect_0_M01_AXI_RDATA),
        .s_axi_rready(axi_interconnect_0_M01_AXI_RREADY),
        .s_axi_rresp(axi_interconnect_0_M01_AXI_RRESP),
        .s_axi_rvalid(axi_interconnect_0_M01_AXI_RVALID),
        .s_axi_wdata(axi_interconnect_0_M01_AXI_WDATA),
        .s_axi_wready(axi_interconnect_0_M01_AXI_WREADY),
        .s_axi_wstrb(axi_interconnect_0_M01_AXI_WSTRB),
        .s_axi_wvalid(axi_interconnect_0_M01_AXI_WVALID),
        .s_axis_aclk(clkwiz_kernel_clk_out1),
        .s_axis_aresetn(psreset_gate_pr_kernel_peripheral_aresetn),
        .s_axis_tdata(vnt2p_kernel0_TDATA),
        .s_axis_tkeep(vnt2p_kernel0_TKEEP),
        .s_axis_tlast(vnt2p_kernel0_TLAST),
        .s_axis_tready(vnt2p_kernel0_TREADY),
        .s_axis_tvalid(vnt2p_kernel0_TVALID));
  (* X_CORE_INFO = "util_reduced_logic_v2_0_4_util_reduced_logic,Vivado 2020.2.2" *) 
  pfm_dynamic_util_reduced_logic_0_0 util_reduced_logic_0
       (.Op1(xlconcat_0_dout),
        .Res(shell_ddr_reverse_fw_intr));
  (* X_CORE_INFO = "util_reduced_logic_v2_0_4_util_reduced_logic,Vivado 2020.2.2" *) 
  pfm_dynamic_util_reduced_logic_1_0 util_reduced_logic_1
       (.Op1(xlconcat_1_dout),
        .Res(plugin_fw_intr));
  (* X_CORE_INFO = "softhub_egress,Vivado 2021.1" *) 
  pfm_dynamic_vnr2p_0 vnr2p
       (.axil_aclk(slice_clk),
        .axil_araddr(axil_intc_M08_AXI_ARADDR),
        .axil_aresetn(slice_rstn_1),
        .axil_arprot(axil_intc_M08_AXI_ARPROT),
        .axil_arready(axil_intc_M08_AXI_ARREADY),
        .axil_arvalid(axil_intc_M08_AXI_ARVALID),
        .axil_awaddr(axil_intc_M08_AXI_AWADDR),
        .axil_awprot(axil_intc_M08_AXI_AWPROT),
        .axil_awready(axil_intc_M08_AXI_AWREADY),
        .axil_awvalid(axil_intc_M08_AXI_AWVALID),
        .axil_bready(axil_intc_M08_AXI_BREADY),
        .axil_bresp(axil_intc_M08_AXI_BRESP),
        .axil_bvalid(axil_intc_M08_AXI_BVALID),
        .axil_rdata(axil_intc_M08_AXI_RDATA),
        .axil_rready(axil_intc_M08_AXI_RREADY),
        .axil_rresp(axil_intc_M08_AXI_RRESP),
        .axil_rvalid(axil_intc_M08_AXI_RVALID),
        .axil_wdata(axil_intc_M08_AXI_WDATA),
        .axil_wready(axil_intc_M08_AXI_WREADY),
        .axil_wstrb(axil_intc_M08_AXI_WSTRB),
        .axil_wvalid(axil_intc_M08_AXI_WVALID),
        .clk_plugin(clkwiz_kernel_clk_out1),
        .clk_slice(slice_clk),
        .dcm_af(vnr2p_dcm_dcm_af),
        .dcm_mdata(vnr2p_dcm_dcm_mdata),
        .dcm_meop(vnr2p_dcm_dcm_meop),
        .dcm_msop(vnr2p_dcm_dcm_msop),
        .dcm_mtype(vnr2p_dcm_dcm_mtype),
        .dcm_vld(vnr2p_dcm_dcm_vld),
        .icsb_af(vnr2p_icsb_icsb_af),
        .icsb_chan(vnr2p_icsb_icsb_chan),
        .icsb_data(vnr2p_icsb_icsb_data),
        .icsb_eop(vnr2p_icsb_icsb_eop),
        .icsb_eop_mty(vnr2p_icsb_icsb_eop_mty),
        .icsb_err(vnr2p_icsb_icsb_err),
        .icsb_sop(vnr2p_icsb_icsb_sop),
        .icsb_vld(vnr2p_icsb_icsb_vld),
        .kernel0_tdata(NLW_vnr2p_kernel0_tdata_UNCONNECTED[511:0]),
        .kernel0_tkeep(NLW_vnr2p_kernel0_tkeep_UNCONNECTED[63:0]),
        .kernel0_tlast(NLW_vnr2p_kernel0_tlast_UNCONNECTED),
        .kernel0_tready(1'b1),
        .kernel0_tvalid(NLW_vnr2p_kernel0_tvalid_UNCONNECTED),
        .rst_plugin_n(reset_kernel_pr_plugin_rstn),
        .rst_slice_n(slice_rstn_1));
  (* X_CORE_INFO = "softhub_egress,Vivado 2021.1" *) 
  pfm_dynamic_vnt2p_0 vnt2p
       (.axil_aclk(slice_clk),
        .axil_araddr(axil_intc_M01_AXI_ARADDR),
        .axil_aresetn(slice_rstn_1),
        .axil_arprot(axil_intc_M01_AXI_ARPROT),
        .axil_arready(axil_intc_M01_AXI_ARREADY),
        .axil_arvalid(axil_intc_M01_AXI_ARVALID),
        .axil_awaddr(axil_intc_M01_AXI_AWADDR),
        .axil_awprot(axil_intc_M01_AXI_AWPROT),
        .axil_awready(axil_intc_M01_AXI_AWREADY),
        .axil_awvalid(axil_intc_M01_AXI_AWVALID),
        .axil_bready(axil_intc_M01_AXI_BREADY),
        .axil_bresp(axil_intc_M01_AXI_BRESP),
        .axil_bvalid(axil_intc_M01_AXI_BVALID),
        .axil_rdata(axil_intc_M01_AXI_RDATA),
        .axil_rready(axil_intc_M01_AXI_RREADY),
        .axil_rresp(axil_intc_M01_AXI_RRESP),
        .axil_rvalid(axil_intc_M01_AXI_RVALID),
        .axil_wdata(axil_intc_M01_AXI_WDATA),
        .axil_wready(axil_intc_M01_AXI_WREADY),
        .axil_wstrb(axil_intc_M01_AXI_WSTRB),
        .axil_wvalid(axil_intc_M01_AXI_WVALID),
        .clk_plugin(clkwiz_kernel_clk_out1),
        .clk_slice(slice_clk),
        .dcm_af(vnt2p_dcm_dcm_af),
        .dcm_mdata(vnt2p_dcm_dcm_mdata),
        .dcm_meop(vnt2p_dcm_dcm_meop),
        .dcm_msop(vnt2p_dcm_dcm_msop),
        .dcm_mtype(vnt2p_dcm_dcm_mtype),
        .dcm_vld(vnt2p_dcm_dcm_vld),
        .icsb_af(vnt2p_icsb_icsb_af),
        .icsb_chan(vnt2p_icsb_icsb_chan),
        .icsb_data(vnt2p_icsb_icsb_data),
        .icsb_eop(vnt2p_icsb_icsb_eop),
        .icsb_eop_mty(vnt2p_icsb_icsb_eop_mty),
        .icsb_err(vnt2p_icsb_icsb_err),
        .icsb_sop(vnt2p_icsb_icsb_sop),
        .icsb_vld(vnt2p_icsb_icsb_vld),
        .kernel0_tdata(vnt2p_kernel0_TDATA),
        .kernel0_tkeep(vnt2p_kernel0_TKEEP),
        .kernel0_tlast(vnt2p_kernel0_TLAST),
        .kernel0_tready(vnt2p_kernel0_TREADY),
        .kernel0_tvalid(vnt2p_kernel0_TVALID),
        .rst_plugin_n(reset_kernel_pr_plugin_rstn),
        .rst_slice_n(slice_rstn_1));
  (* CHECK_LICENSE_TYPE = "pfm_dynamic_xlconcat_0_0,xlconcat_v2_1_4_xlconcat,{}" *) 
  (* DowngradeIPIdentifiedWarnings = "yes" *) 
  (* X_CORE_INFO = "xlconcat_v2_1_4_xlconcat,Vivado 2020.2.2" *) 
  pfm_dynamic_xlconcat_0_0 xlconcat_0
       (.In0(shell_ddr_reverse_firewall_si_w_error),
        .In1(shell_ddr_reverse_firewall_si_r_error),
        .In2(axi_firewall_1_ip2intc_irpt),
        .dout(xlconcat_0_dout));
  (* CHECK_LICENSE_TYPE = "pfm_dynamic_xlconcat_1_0,xlconcat_v2_1_4_xlconcat,{}" *) 
  (* DowngradeIPIdentifiedWarnings = "yes" *) 
  (* X_CORE_INFO = "xlconcat_v2_1_4_xlconcat,Vivado 2020.2.2" *) 
  pfm_dynamic_xlconcat_1_0 xlconcat_1
       (.In0(plugin_firewall_mi_w_error),
        .In1(plugin_firewall_mi_r_error),
        .In2(plugin_firewall_ip2intc_irpt),
        .dout(xlconcat_1_dout));
endmodule

(* X_CORE_INFO = "axi_clock_converter_v2_1_23_axi_clock_converter,Vivado 2021.1" *) 
module pfm_dynamic_auto_cc_0
   (s_axi_aclk,
    s_axi_aresetn,
    s_axi_awaddr,
    s_axi_awprot,
    s_axi_awvalid,
    s_axi_awready,
    s_axi_wdata,
    s_axi_wstrb,
    s_axi_wvalid,
    s_axi_wready,
    s_axi_bresp,
    s_axi_bvalid,
    s_axi_bready,
    s_axi_araddr,
    s_axi_arprot,
    s_axi_arvalid,
    s_axi_arready,
    s_axi_rdata,
    s_axi_rresp,
    s_axi_rvalid,
    s_axi_rready,
    m_axi_aclk,
    m_axi_aresetn,
    m_axi_awaddr,
    m_axi_awprot,
    m_axi_awvalid,
    m_axi_awready,
    m_axi_wdata,
    m_axi_wstrb,
    m_axi_wvalid,
    m_axi_wready,
    m_axi_bresp,
    m_axi_bvalid,
    m_axi_bready,
    m_axi_araddr,
    m_axi_arprot,
    m_axi_arvalid,
    m_axi_arready,
    m_axi_rdata,
    m_axi_rresp,
    m_axi_rvalid,
    m_axi_rready);
  input s_axi_aclk;
  input s_axi_aresetn;
  input [31:0]s_axi_awaddr;
  input [2:0]s_axi_awprot;
  input s_axi_awvalid;
  output s_axi_awready;
  input [31:0]s_axi_wdata;
  input [3:0]s_axi_wstrb;
  input s_axi_wvalid;
  output s_axi_wready;
  output [1:0]s_axi_bresp;
  output s_axi_bvalid;
  input s_axi_bready;
  input [31:0]s_axi_araddr;
  input [2:0]s_axi_arprot;
  input s_axi_arvalid;
  output s_axi_arready;
  output [31:0]s_axi_rdata;
  output [1:0]s_axi_rresp;
  output s_axi_rvalid;
  input s_axi_rready;
  input m_axi_aclk;
  input m_axi_aresetn;
  output [31:0]m_axi_awaddr;
  output [2:0]m_axi_awprot;
  output m_axi_awvalid;
  input m_axi_awready;
  output [31:0]m_axi_wdata;
  output [3:0]m_axi_wstrb;
  output m_axi_wvalid;
  input m_axi_wready;
  input [1:0]m_axi_bresp;
  input m_axi_bvalid;
  output m_axi_bready;
  output [31:0]m_axi_araddr;
  output [2:0]m_axi_arprot;
  output m_axi_arvalid;
  input m_axi_arready;
  input [31:0]m_axi_rdata;
  input [1:0]m_axi_rresp;
  input m_axi_rvalid;
  output m_axi_rready;


endmodule

(* X_CORE_INFO = "axi_clock_converter_v2_1_23_axi_clock_converter,Vivado 2021.1" *) 
module pfm_dynamic_auto_cc_1
   (s_axi_aclk,
    s_axi_aresetn,
    s_axi_awaddr,
    s_axi_awprot,
    s_axi_awvalid,
    s_axi_awready,
    s_axi_wdata,
    s_axi_wstrb,
    s_axi_wvalid,
    s_axi_wready,
    s_axi_bresp,
    s_axi_bvalid,
    s_axi_bready,
    s_axi_araddr,
    s_axi_arprot,
    s_axi_arvalid,
    s_axi_arready,
    s_axi_rdata,
    s_axi_rresp,
    s_axi_rvalid,
    s_axi_rready,
    m_axi_aclk,
    m_axi_aresetn,
    m_axi_awaddr,
    m_axi_awprot,
    m_axi_awvalid,
    m_axi_awready,
    m_axi_wdata,
    m_axi_wstrb,
    m_axi_wvalid,
    m_axi_wready,
    m_axi_bresp,
    m_axi_bvalid,
    m_axi_bready,
    m_axi_araddr,
    m_axi_arprot,
    m_axi_arvalid,
    m_axi_arready,
    m_axi_rdata,
    m_axi_rresp,
    m_axi_rvalid,
    m_axi_rready);
  input s_axi_aclk;
  input s_axi_aresetn;
  input [12:0]s_axi_awaddr;
  input [2:0]s_axi_awprot;
  input s_axi_awvalid;
  output s_axi_awready;
  input [31:0]s_axi_wdata;
  input [3:0]s_axi_wstrb;
  input s_axi_wvalid;
  output s_axi_wready;
  output [1:0]s_axi_bresp;
  output s_axi_bvalid;
  input s_axi_bready;
  input [12:0]s_axi_araddr;
  input [2:0]s_axi_arprot;
  input s_axi_arvalid;
  output s_axi_arready;
  output [31:0]s_axi_rdata;
  output [1:0]s_axi_rresp;
  output s_axi_rvalid;
  input s_axi_rready;
  input m_axi_aclk;
  input m_axi_aresetn;
  output [12:0]m_axi_awaddr;
  output [2:0]m_axi_awprot;
  output m_axi_awvalid;
  input m_axi_awready;
  output [31:0]m_axi_wdata;
  output [3:0]m_axi_wstrb;
  output m_axi_wvalid;
  input m_axi_wready;
  input [1:0]m_axi_bresp;
  input m_axi_bvalid;
  output m_axi_bready;
  output [12:0]m_axi_araddr;
  output [2:0]m_axi_arprot;
  output m_axi_arvalid;
  input m_axi_arready;
  input [31:0]m_axi_rdata;
  input [1:0]m_axi_rresp;
  input m_axi_rvalid;
  output m_axi_rready;


endmodule

(* X_CORE_INFO = "axi_clock_converter_v2_1_23_axi_clock_converter,Vivado 2021.1" *) 
module pfm_dynamic_auto_cc_2
   (s_axi_aclk,
    s_axi_aresetn,
    s_axi_awaddr,
    s_axi_awprot,
    s_axi_awvalid,
    s_axi_awready,
    s_axi_wdata,
    s_axi_wstrb,
    s_axi_wvalid,
    s_axi_wready,
    s_axi_bresp,
    s_axi_bvalid,
    s_axi_bready,
    s_axi_araddr,
    s_axi_arprot,
    s_axi_arvalid,
    s_axi_arready,
    s_axi_rdata,
    s_axi_rresp,
    s_axi_rvalid,
    s_axi_rready,
    m_axi_aclk,
    m_axi_aresetn,
    m_axi_awaddr,
    m_axi_awprot,
    m_axi_awvalid,
    m_axi_awready,
    m_axi_wdata,
    m_axi_wstrb,
    m_axi_wvalid,
    m_axi_wready,
    m_axi_bresp,
    m_axi_bvalid,
    m_axi_bready,
    m_axi_araddr,
    m_axi_arprot,
    m_axi_arvalid,
    m_axi_arready,
    m_axi_rdata,
    m_axi_rresp,
    m_axi_rvalid,
    m_axi_rready);
  input s_axi_aclk;
  input s_axi_aresetn;
  input [12:0]s_axi_awaddr;
  input [2:0]s_axi_awprot;
  input s_axi_awvalid;
  output s_axi_awready;
  input [31:0]s_axi_wdata;
  input [3:0]s_axi_wstrb;
  input s_axi_wvalid;
  output s_axi_wready;
  output [1:0]s_axi_bresp;
  output s_axi_bvalid;
  input s_axi_bready;
  input [12:0]s_axi_araddr;
  input [2:0]s_axi_arprot;
  input s_axi_arvalid;
  output s_axi_arready;
  output [31:0]s_axi_rdata;
  output [1:0]s_axi_rresp;
  output s_axi_rvalid;
  input s_axi_rready;
  input m_axi_aclk;
  input m_axi_aresetn;
  output [12:0]m_axi_awaddr;
  output [2:0]m_axi_awprot;
  output m_axi_awvalid;
  input m_axi_awready;
  output [31:0]m_axi_wdata;
  output [3:0]m_axi_wstrb;
  output m_axi_wvalid;
  input m_axi_wready;
  input [1:0]m_axi_bresp;
  input m_axi_bvalid;
  output m_axi_bready;
  output [12:0]m_axi_araddr;
  output [2:0]m_axi_arprot;
  output m_axi_arvalid;
  input m_axi_arready;
  input [31:0]m_axi_rdata;
  input [1:0]m_axi_rresp;
  input m_axi_rvalid;
  output m_axi_rready;


endmodule

(* X_CORE_INFO = "axi_clock_converter_v2_1_23_axi_clock_converter,Vivado 2021.1" *) 
module pfm_dynamic_auto_cc_3
   (s_axi_aclk,
    s_axi_aresetn,
    s_axi_awaddr,
    s_axi_awprot,
    s_axi_awvalid,
    s_axi_awready,
    s_axi_wdata,
    s_axi_wstrb,
    s_axi_wvalid,
    s_axi_wready,
    s_axi_bresp,
    s_axi_bvalid,
    s_axi_bready,
    s_axi_araddr,
    s_axi_arprot,
    s_axi_arvalid,
    s_axi_arready,
    s_axi_rdata,
    s_axi_rresp,
    s_axi_rvalid,
    s_axi_rready,
    m_axi_aclk,
    m_axi_aresetn,
    m_axi_awaddr,
    m_axi_awprot,
    m_axi_awvalid,
    m_axi_awready,
    m_axi_wdata,
    m_axi_wstrb,
    m_axi_wvalid,
    m_axi_wready,
    m_axi_bresp,
    m_axi_bvalid,
    m_axi_bready,
    m_axi_araddr,
    m_axi_arprot,
    m_axi_arvalid,
    m_axi_arready,
    m_axi_rdata,
    m_axi_rresp,
    m_axi_rvalid,
    m_axi_rready);
  input s_axi_aclk;
  input s_axi_aresetn;
  input [11:0]s_axi_awaddr;
  input [2:0]s_axi_awprot;
  input s_axi_awvalid;
  output s_axi_awready;
  input [31:0]s_axi_wdata;
  input [3:0]s_axi_wstrb;
  input s_axi_wvalid;
  output s_axi_wready;
  output [1:0]s_axi_bresp;
  output s_axi_bvalid;
  input s_axi_bready;
  input [11:0]s_axi_araddr;
  input [2:0]s_axi_arprot;
  input s_axi_arvalid;
  output s_axi_arready;
  output [31:0]s_axi_rdata;
  output [1:0]s_axi_rresp;
  output s_axi_rvalid;
  input s_axi_rready;
  input m_axi_aclk;
  input m_axi_aresetn;
  output [11:0]m_axi_awaddr;
  output [2:0]m_axi_awprot;
  output m_axi_awvalid;
  input m_axi_awready;
  output [31:0]m_axi_wdata;
  output [3:0]m_axi_wstrb;
  output m_axi_wvalid;
  input m_axi_wready;
  input [1:0]m_axi_bresp;
  input m_axi_bvalid;
  output m_axi_bready;
  output [11:0]m_axi_araddr;
  output [2:0]m_axi_arprot;
  output m_axi_arvalid;
  input m_axi_arready;
  input [31:0]m_axi_rdata;
  input [1:0]m_axi_rresp;
  input m_axi_rvalid;
  output m_axi_rready;


endmodule

(* X_CORE_INFO = "axi_clock_converter_v2_1_23_axi_clock_converter,Vivado 2021.1" *) 
module pfm_dynamic_auto_cc_4
   (s_axi_aclk,
    s_axi_aresetn,
    s_axi_awaddr,
    s_axi_awprot,
    s_axi_awvalid,
    s_axi_awready,
    s_axi_wdata,
    s_axi_wstrb,
    s_axi_wvalid,
    s_axi_wready,
    s_axi_bresp,
    s_axi_bvalid,
    s_axi_bready,
    s_axi_araddr,
    s_axi_arprot,
    s_axi_arvalid,
    s_axi_arready,
    s_axi_rdata,
    s_axi_rresp,
    s_axi_rvalid,
    s_axi_rready,
    m_axi_aclk,
    m_axi_aresetn,
    m_axi_awaddr,
    m_axi_awprot,
    m_axi_awvalid,
    m_axi_awready,
    m_axi_wdata,
    m_axi_wstrb,
    m_axi_wvalid,
    m_axi_wready,
    m_axi_bresp,
    m_axi_bvalid,
    m_axi_bready,
    m_axi_araddr,
    m_axi_arprot,
    m_axi_arvalid,
    m_axi_arready,
    m_axi_rdata,
    m_axi_rresp,
    m_axi_rvalid,
    m_axi_rready);
  input s_axi_aclk;
  input s_axi_aresetn;
  input [11:0]s_axi_awaddr;
  input [2:0]s_axi_awprot;
  input s_axi_awvalid;
  output s_axi_awready;
  input [31:0]s_axi_wdata;
  input [3:0]s_axi_wstrb;
  input s_axi_wvalid;
  output s_axi_wready;
  output [1:0]s_axi_bresp;
  output s_axi_bvalid;
  input s_axi_bready;
  input [11:0]s_axi_araddr;
  input [2:0]s_axi_arprot;
  input s_axi_arvalid;
  output s_axi_arready;
  output [31:0]s_axi_rdata;
  output [1:0]s_axi_rresp;
  output s_axi_rvalid;
  input s_axi_rready;
  input m_axi_aclk;
  input m_axi_aresetn;
  output [11:0]m_axi_awaddr;
  output [2:0]m_axi_awprot;
  output m_axi_awvalid;
  input m_axi_awready;
  output [31:0]m_axi_wdata;
  output [3:0]m_axi_wstrb;
  output m_axi_wvalid;
  input m_axi_wready;
  input [1:0]m_axi_bresp;
  input m_axi_bvalid;
  output m_axi_bready;
  output [11:0]m_axi_araddr;
  output [2:0]m_axi_arprot;
  output m_axi_arvalid;
  input m_axi_arready;
  input [31:0]m_axi_rdata;
  input [1:0]m_axi_rresp;
  input m_axi_rvalid;
  output m_axi_rready;


endmodule

(* X_CORE_INFO = "axi_clock_converter_v2_1_23_axi_clock_converter,Vivado 2021.1" *) 
module pfm_dynamic_auto_cc_5
   (s_axi_aclk,
    s_axi_aresetn,
    s_axi_awaddr,
    s_axi_awprot,
    s_axi_awvalid,
    s_axi_awready,
    s_axi_wdata,
    s_axi_wstrb,
    s_axi_wvalid,
    s_axi_wready,
    s_axi_bresp,
    s_axi_bvalid,
    s_axi_bready,
    s_axi_araddr,
    s_axi_arprot,
    s_axi_arvalid,
    s_axi_arready,
    s_axi_rdata,
    s_axi_rresp,
    s_axi_rvalid,
    s_axi_rready,
    m_axi_aclk,
    m_axi_aresetn,
    m_axi_awaddr,
    m_axi_awprot,
    m_axi_awvalid,
    m_axi_awready,
    m_axi_wdata,
    m_axi_wstrb,
    m_axi_wvalid,
    m_axi_wready,
    m_axi_bresp,
    m_axi_bvalid,
    m_axi_bready,
    m_axi_araddr,
    m_axi_arprot,
    m_axi_arvalid,
    m_axi_arready,
    m_axi_rdata,
    m_axi_rresp,
    m_axi_rvalid,
    m_axi_rready);
  input s_axi_aclk;
  input s_axi_aresetn;
  input [11:0]s_axi_awaddr;
  input [2:0]s_axi_awprot;
  input s_axi_awvalid;
  output s_axi_awready;
  input [31:0]s_axi_wdata;
  input [3:0]s_axi_wstrb;
  input s_axi_wvalid;
  output s_axi_wready;
  output [1:0]s_axi_bresp;
  output s_axi_bvalid;
  input s_axi_bready;
  input [11:0]s_axi_araddr;
  input [2:0]s_axi_arprot;
  input s_axi_arvalid;
  output s_axi_arready;
  output [31:0]s_axi_rdata;
  output [1:0]s_axi_rresp;
  output s_axi_rvalid;
  input s_axi_rready;
  input m_axi_aclk;
  input m_axi_aresetn;
  output [11:0]m_axi_awaddr;
  output [2:0]m_axi_awprot;
  output m_axi_awvalid;
  input m_axi_awready;
  output [31:0]m_axi_wdata;
  output [3:0]m_axi_wstrb;
  output m_axi_wvalid;
  input m_axi_wready;
  input [1:0]m_axi_bresp;
  input m_axi_bvalid;
  output m_axi_bready;
  output [11:0]m_axi_araddr;
  output [2:0]m_axi_arprot;
  output m_axi_arvalid;
  input m_axi_arready;
  input [31:0]m_axi_rdata;
  input [1:0]m_axi_rresp;
  input m_axi_rvalid;
  output m_axi_rready;


endmodule

(* X_CORE_INFO = "axi_clock_converter_v2_1_23_axi_clock_converter,Vivado 2021.1" *) 
module pfm_dynamic_auto_cc_6
   (s_axi_aclk,
    s_axi_aresetn,
    s_axi_awaddr,
    s_axi_awprot,
    s_axi_awvalid,
    s_axi_awready,
    s_axi_wdata,
    s_axi_wstrb,
    s_axi_wvalid,
    s_axi_wready,
    s_axi_bresp,
    s_axi_bvalid,
    s_axi_bready,
    s_axi_araddr,
    s_axi_arprot,
    s_axi_arvalid,
    s_axi_arready,
    s_axi_rdata,
    s_axi_rresp,
    s_axi_rvalid,
    s_axi_rready,
    m_axi_aclk,
    m_axi_aresetn,
    m_axi_awaddr,
    m_axi_awprot,
    m_axi_awvalid,
    m_axi_awready,
    m_axi_wdata,
    m_axi_wstrb,
    m_axi_wvalid,
    m_axi_wready,
    m_axi_bresp,
    m_axi_bvalid,
    m_axi_bready,
    m_axi_araddr,
    m_axi_arprot,
    m_axi_arvalid,
    m_axi_arready,
    m_axi_rdata,
    m_axi_rresp,
    m_axi_rvalid,
    m_axi_rready);
  input s_axi_aclk;
  input s_axi_aresetn;
  input [11:0]s_axi_awaddr;
  input [2:0]s_axi_awprot;
  input s_axi_awvalid;
  output s_axi_awready;
  input [31:0]s_axi_wdata;
  input [3:0]s_axi_wstrb;
  input s_axi_wvalid;
  output s_axi_wready;
  output [1:0]s_axi_bresp;
  output s_axi_bvalid;
  input s_axi_bready;
  input [11:0]s_axi_araddr;
  input [2:0]s_axi_arprot;
  input s_axi_arvalid;
  output s_axi_arready;
  output [31:0]s_axi_rdata;
  output [1:0]s_axi_rresp;
  output s_axi_rvalid;
  input s_axi_rready;
  input m_axi_aclk;
  input m_axi_aresetn;
  output [11:0]m_axi_awaddr;
  output [2:0]m_axi_awprot;
  output m_axi_awvalid;
  input m_axi_awready;
  output [31:0]m_axi_wdata;
  output [3:0]m_axi_wstrb;
  output m_axi_wvalid;
  input m_axi_wready;
  input [1:0]m_axi_bresp;
  input m_axi_bvalid;
  output m_axi_bready;
  output [11:0]m_axi_araddr;
  output [2:0]m_axi_arprot;
  output m_axi_arvalid;
  input m_axi_arready;
  input [31:0]m_axi_rdata;
  input [1:0]m_axi_rresp;
  input m_axi_rvalid;
  output m_axi_rready;


endmodule

(* X_CORE_INFO = "axi_clock_converter_v2_1_23_axi_clock_converter,Vivado 2021.1" *) 
module pfm_dynamic_auto_cc_7
   (s_axi_aclk,
    s_axi_aresetn,
    s_axi_awaddr,
    s_axi_awprot,
    s_axi_awvalid,
    s_axi_awready,
    s_axi_wdata,
    s_axi_wstrb,
    s_axi_wvalid,
    s_axi_wready,
    s_axi_bresp,
    s_axi_bvalid,
    s_axi_bready,
    s_axi_araddr,
    s_axi_arprot,
    s_axi_arvalid,
    s_axi_arready,
    s_axi_rdata,
    s_axi_rresp,
    s_axi_rvalid,
    s_axi_rready,
    m_axi_aclk,
    m_axi_aresetn,
    m_axi_awaddr,
    m_axi_awprot,
    m_axi_awvalid,
    m_axi_awready,
    m_axi_wdata,
    m_axi_wstrb,
    m_axi_wvalid,
    m_axi_wready,
    m_axi_bresp,
    m_axi_bvalid,
    m_axi_bready,
    m_axi_araddr,
    m_axi_arprot,
    m_axi_arvalid,
    m_axi_arready,
    m_axi_rdata,
    m_axi_rresp,
    m_axi_rvalid,
    m_axi_rready);
  input s_axi_aclk;
  input s_axi_aresetn;
  input [11:0]s_axi_awaddr;
  input [2:0]s_axi_awprot;
  input s_axi_awvalid;
  output s_axi_awready;
  input [31:0]s_axi_wdata;
  input [3:0]s_axi_wstrb;
  input s_axi_wvalid;
  output s_axi_wready;
  output [1:0]s_axi_bresp;
  output s_axi_bvalid;
  input s_axi_bready;
  input [11:0]s_axi_araddr;
  input [2:0]s_axi_arprot;
  input s_axi_arvalid;
  output s_axi_arready;
  output [31:0]s_axi_rdata;
  output [1:0]s_axi_rresp;
  output s_axi_rvalid;
  input s_axi_rready;
  input m_axi_aclk;
  input m_axi_aresetn;
  output [11:0]m_axi_awaddr;
  output [2:0]m_axi_awprot;
  output m_axi_awvalid;
  input m_axi_awready;
  output [31:0]m_axi_wdata;
  output [3:0]m_axi_wstrb;
  output m_axi_wvalid;
  input m_axi_wready;
  input [1:0]m_axi_bresp;
  input m_axi_bvalid;
  output m_axi_bready;
  output [11:0]m_axi_araddr;
  output [2:0]m_axi_arprot;
  output m_axi_arvalid;
  input m_axi_arready;
  input [31:0]m_axi_rdata;
  input [1:0]m_axi_rresp;
  input m_axi_rvalid;
  output m_axi_rready;


endmodule

(* X_CORE_INFO = "axi_clock_converter_v2_1_23_axi_clock_converter,Vivado 2021.1" *) 
module pfm_dynamic_auto_cc_8
   (s_axi_aclk,
    s_axi_aresetn,
    s_axi_awaddr,
    s_axi_awprot,
    s_axi_awvalid,
    s_axi_awready,
    s_axi_wdata,
    s_axi_wstrb,
    s_axi_wvalid,
    s_axi_wready,
    s_axi_bresp,
    s_axi_bvalid,
    s_axi_bready,
    s_axi_araddr,
    s_axi_arprot,
    s_axi_arvalid,
    s_axi_arready,
    s_axi_rdata,
    s_axi_rresp,
    s_axi_rvalid,
    s_axi_rready,
    m_axi_aclk,
    m_axi_aresetn,
    m_axi_awaddr,
    m_axi_awprot,
    m_axi_awvalid,
    m_axi_awready,
    m_axi_wdata,
    m_axi_wstrb,
    m_axi_wvalid,
    m_axi_wready,
    m_axi_bresp,
    m_axi_bvalid,
    m_axi_bready,
    m_axi_araddr,
    m_axi_arprot,
    m_axi_arvalid,
    m_axi_arready,
    m_axi_rdata,
    m_axi_rresp,
    m_axi_rvalid,
    m_axi_rready);
  input s_axi_aclk;
  input s_axi_aresetn;
  input [11:0]s_axi_awaddr;
  input [2:0]s_axi_awprot;
  input s_axi_awvalid;
  output s_axi_awready;
  input [31:0]s_axi_wdata;
  input [3:0]s_axi_wstrb;
  input s_axi_wvalid;
  output s_axi_wready;
  output [1:0]s_axi_bresp;
  output s_axi_bvalid;
  input s_axi_bready;
  input [11:0]s_axi_araddr;
  input [2:0]s_axi_arprot;
  input s_axi_arvalid;
  output s_axi_arready;
  output [31:0]s_axi_rdata;
  output [1:0]s_axi_rresp;
  output s_axi_rvalid;
  input s_axi_rready;
  input m_axi_aclk;
  input m_axi_aresetn;
  output [11:0]m_axi_awaddr;
  output [2:0]m_axi_awprot;
  output m_axi_awvalid;
  input m_axi_awready;
  output [31:0]m_axi_wdata;
  output [3:0]m_axi_wstrb;
  output m_axi_wvalid;
  input m_axi_wready;
  input [1:0]m_axi_bresp;
  input m_axi_bvalid;
  output m_axi_bready;
  output [11:0]m_axi_araddr;
  output [2:0]m_axi_arprot;
  output m_axi_arvalid;
  input m_axi_arready;
  input [31:0]m_axi_rdata;
  input [1:0]m_axi_rresp;
  input m_axi_rvalid;
  output m_axi_rready;


endmodule

(* X_CORE_INFO = "axi_clock_converter_v2_1_23_axi_clock_converter,Vivado 2021.1" *) 
module pfm_dynamic_auto_cc_9
   (s_axi_aclk,
    s_axi_aresetn,
    s_axi_awaddr,
    s_axi_awprot,
    s_axi_awvalid,
    s_axi_awready,
    s_axi_wdata,
    s_axi_wstrb,
    s_axi_wvalid,
    s_axi_wready,
    s_axi_bresp,
    s_axi_bvalid,
    s_axi_bready,
    s_axi_araddr,
    s_axi_arprot,
    s_axi_arvalid,
    s_axi_arready,
    s_axi_rdata,
    s_axi_rresp,
    s_axi_rvalid,
    s_axi_rready,
    m_axi_aclk,
    m_axi_aresetn,
    m_axi_awaddr,
    m_axi_awprot,
    m_axi_awvalid,
    m_axi_awready,
    m_axi_wdata,
    m_axi_wstrb,
    m_axi_wvalid,
    m_axi_wready,
    m_axi_bresp,
    m_axi_bvalid,
    m_axi_bready,
    m_axi_araddr,
    m_axi_arprot,
    m_axi_arvalid,
    m_axi_arready,
    m_axi_rdata,
    m_axi_rresp,
    m_axi_rvalid,
    m_axi_rready);
  input s_axi_aclk;
  input s_axi_aresetn;
  input [11:0]s_axi_awaddr;
  input [2:0]s_axi_awprot;
  input s_axi_awvalid;
  output s_axi_awready;
  input [31:0]s_axi_wdata;
  input [3:0]s_axi_wstrb;
  input s_axi_wvalid;
  output s_axi_wready;
  output [1:0]s_axi_bresp;
  output s_axi_bvalid;
  input s_axi_bready;
  input [11:0]s_axi_araddr;
  input [2:0]s_axi_arprot;
  input s_axi_arvalid;
  output s_axi_arready;
  output [31:0]s_axi_rdata;
  output [1:0]s_axi_rresp;
  output s_axi_rvalid;
  input s_axi_rready;
  input m_axi_aclk;
  input m_axi_aresetn;
  output [11:0]m_axi_awaddr;
  output [2:0]m_axi_awprot;
  output m_axi_awvalid;
  input m_axi_awready;
  output [31:0]m_axi_wdata;
  output [3:0]m_axi_wstrb;
  output m_axi_wvalid;
  input m_axi_wready;
  input [1:0]m_axi_bresp;
  input m_axi_bvalid;
  output m_axi_bready;
  output [11:0]m_axi_araddr;
  output [2:0]m_axi_arprot;
  output m_axi_arvalid;
  input m_axi_arready;
  input [31:0]m_axi_rdata;
  input [1:0]m_axi_rresp;
  input m_axi_rvalid;
  output m_axi_rready;


endmodule

(* X_CORE_INFO = "axi_clock_converter_v2_1_23_axi_clock_converter,Vivado 2021.1" *) 
module pfm_dynamic_axi_clock_converter_0_0
   (s_axi_aclk,
    s_axi_aresetn,
    s_axi_awaddr,
    s_axi_awlen,
    s_axi_awsize,
    s_axi_awburst,
    s_axi_awlock,
    s_axi_awcache,
    s_axi_awprot,
    s_axi_awregion,
    s_axi_awqos,
    s_axi_awvalid,
    s_axi_awready,
    s_axi_wdata,
    s_axi_wstrb,
    s_axi_wlast,
    s_axi_wvalid,
    s_axi_wready,
    s_axi_bresp,
    s_axi_bvalid,
    s_axi_bready,
    s_axi_araddr,
    s_axi_arlen,
    s_axi_arsize,
    s_axi_arburst,
    s_axi_arlock,
    s_axi_arcache,
    s_axi_arprot,
    s_axi_arregion,
    s_axi_arqos,
    s_axi_arvalid,
    s_axi_arready,
    s_axi_rdata,
    s_axi_rresp,
    s_axi_rlast,
    s_axi_rvalid,
    s_axi_rready,
    m_axi_aclk,
    m_axi_aresetn,
    m_axi_awaddr,
    m_axi_awlen,
    m_axi_awsize,
    m_axi_awburst,
    m_axi_awlock,
    m_axi_awcache,
    m_axi_awprot,
    m_axi_awregion,
    m_axi_awqos,
    m_axi_awvalid,
    m_axi_awready,
    m_axi_wdata,
    m_axi_wstrb,
    m_axi_wlast,
    m_axi_wvalid,
    m_axi_wready,
    m_axi_bresp,
    m_axi_bvalid,
    m_axi_bready,
    m_axi_araddr,
    m_axi_arlen,
    m_axi_arsize,
    m_axi_arburst,
    m_axi_arlock,
    m_axi_arcache,
    m_axi_arprot,
    m_axi_arregion,
    m_axi_arqos,
    m_axi_arvalid,
    m_axi_arready,
    m_axi_rdata,
    m_axi_rresp,
    m_axi_rlast,
    m_axi_rvalid,
    m_axi_rready);
  input s_axi_aclk;
  input s_axi_aresetn;
  input [31:0]s_axi_awaddr;
  input [7:0]s_axi_awlen;
  input [2:0]s_axi_awsize;
  input [1:0]s_axi_awburst;
  input [0:0]s_axi_awlock;
  input [3:0]s_axi_awcache;
  input [2:0]s_axi_awprot;
  input [3:0]s_axi_awregion;
  input [3:0]s_axi_awqos;
  input s_axi_awvalid;
  output s_axi_awready;
  input [511:0]s_axi_wdata;
  input [63:0]s_axi_wstrb;
  input s_axi_wlast;
  input s_axi_wvalid;
  output s_axi_wready;
  output [1:0]s_axi_bresp;
  output s_axi_bvalid;
  input s_axi_bready;
  input [31:0]s_axi_araddr;
  input [7:0]s_axi_arlen;
  input [2:0]s_axi_arsize;
  input [1:0]s_axi_arburst;
  input [0:0]s_axi_arlock;
  input [3:0]s_axi_arcache;
  input [2:0]s_axi_arprot;
  input [3:0]s_axi_arregion;
  input [3:0]s_axi_arqos;
  input s_axi_arvalid;
  output s_axi_arready;
  output [511:0]s_axi_rdata;
  output [1:0]s_axi_rresp;
  output s_axi_rlast;
  output s_axi_rvalid;
  input s_axi_rready;
  input m_axi_aclk;
  input m_axi_aresetn;
  output [31:0]m_axi_awaddr;
  output [7:0]m_axi_awlen;
  output [2:0]m_axi_awsize;
  output [1:0]m_axi_awburst;
  output [0:0]m_axi_awlock;
  output [3:0]m_axi_awcache;
  output [2:0]m_axi_awprot;
  output [3:0]m_axi_awregion;
  output [3:0]m_axi_awqos;
  output m_axi_awvalid;
  input m_axi_awready;
  output [511:0]m_axi_wdata;
  output [63:0]m_axi_wstrb;
  output m_axi_wlast;
  output m_axi_wvalid;
  input m_axi_wready;
  input [1:0]m_axi_bresp;
  input m_axi_bvalid;
  output m_axi_bready;
  output [31:0]m_axi_araddr;
  output [7:0]m_axi_arlen;
  output [2:0]m_axi_arsize;
  output [1:0]m_axi_arburst;
  output [0:0]m_axi_arlock;
  output [3:0]m_axi_arcache;
  output [2:0]m_axi_arprot;
  output [3:0]m_axi_arregion;
  output [3:0]m_axi_arqos;
  output m_axi_arvalid;
  input m_axi_arready;
  input [511:0]m_axi_rdata;
  input [1:0]m_axi_rresp;
  input m_axi_rlast;
  input m_axi_rvalid;
  output m_axi_rready;


endmodule

module pfm_dynamic_axi_interconnect_0_0
   (ACLK,
    ARESETN,
    M00_ACLK,
    M00_ARESETN,
    M00_AXI_araddr,
    M00_AXI_arprot,
    M00_AXI_arready,
    M00_AXI_arvalid,
    M00_AXI_awaddr,
    M00_AXI_awprot,
    M00_AXI_awready,
    M00_AXI_awvalid,
    M00_AXI_bready,
    M00_AXI_bresp,
    M00_AXI_bvalid,
    M00_AXI_rdata,
    M00_AXI_rready,
    M00_AXI_rresp,
    M00_AXI_rvalid,
    M00_AXI_wdata,
    M00_AXI_wready,
    M00_AXI_wstrb,
    M00_AXI_wvalid,
    M01_ACLK,
    M01_ARESETN,
    M01_AXI_araddr,
    M01_AXI_arready,
    M01_AXI_arvalid,
    M01_AXI_awaddr,
    M01_AXI_awready,
    M01_AXI_awvalid,
    M01_AXI_bready,
    M01_AXI_bresp,
    M01_AXI_bvalid,
    M01_AXI_rdata,
    M01_AXI_rready,
    M01_AXI_rresp,
    M01_AXI_rvalid,
    M01_AXI_wdata,
    M01_AXI_wready,
    M01_AXI_wstrb,
    M01_AXI_wvalid,
    M02_ACLK,
    M02_ARESETN,
    M02_AXI_araddr,
    M02_AXI_arready,
    M02_AXI_arvalid,
    M02_AXI_awaddr,
    M02_AXI_awready,
    M02_AXI_awvalid,
    M02_AXI_bready,
    M02_AXI_bresp,
    M02_AXI_bvalid,
    M02_AXI_rdata,
    M02_AXI_rready,
    M02_AXI_rresp,
    M02_AXI_rvalid,
    M02_AXI_wdata,
    M02_AXI_wready,
    M02_AXI_wstrb,
    M02_AXI_wvalid,
    S00_ACLK,
    S00_ARESETN,
    S00_AXI_araddr,
    S00_AXI_arprot,
    S00_AXI_arready,
    S00_AXI_arvalid,
    S00_AXI_awaddr,
    S00_AXI_awprot,
    S00_AXI_awready,
    S00_AXI_awvalid,
    S00_AXI_bready,
    S00_AXI_bresp,
    S00_AXI_bvalid,
    S00_AXI_rdata,
    S00_AXI_rready,
    S00_AXI_rresp,
    S00_AXI_rvalid,
    S00_AXI_wdata,
    S00_AXI_wready,
    S00_AXI_wstrb,
    S00_AXI_wvalid);
  input ACLK;
  input ARESETN;
  input M00_ACLK;
  input M00_ARESETN;
  output [31:0]M00_AXI_araddr;
  output [2:0]M00_AXI_arprot;
  input M00_AXI_arready;
  output M00_AXI_arvalid;
  output [31:0]M00_AXI_awaddr;
  output [2:0]M00_AXI_awprot;
  input M00_AXI_awready;
  output M00_AXI_awvalid;
  output M00_AXI_bready;
  input [1:0]M00_AXI_bresp;
  input M00_AXI_bvalid;
  input [31:0]M00_AXI_rdata;
  output M00_AXI_rready;
  input [1:0]M00_AXI_rresp;
  input M00_AXI_rvalid;
  output [31:0]M00_AXI_wdata;
  input M00_AXI_wready;
  output [3:0]M00_AXI_wstrb;
  output M00_AXI_wvalid;
  input M01_ACLK;
  input M01_ARESETN;
  output [12:0]M01_AXI_araddr;
  input M01_AXI_arready;
  output M01_AXI_arvalid;
  output [12:0]M01_AXI_awaddr;
  input M01_AXI_awready;
  output M01_AXI_awvalid;
  output M01_AXI_bready;
  input [1:0]M01_AXI_bresp;
  input M01_AXI_bvalid;
  input [31:0]M01_AXI_rdata;
  output M01_AXI_rready;
  input [1:0]M01_AXI_rresp;
  input M01_AXI_rvalid;
  output [31:0]M01_AXI_wdata;
  input M01_AXI_wready;
  output [3:0]M01_AXI_wstrb;
  output M01_AXI_wvalid;
  input M02_ACLK;
  input M02_ARESETN;
  output [12:0]M02_AXI_araddr;
  input M02_AXI_arready;
  output M02_AXI_arvalid;
  output [12:0]M02_AXI_awaddr;
  input M02_AXI_awready;
  output M02_AXI_awvalid;
  output M02_AXI_bready;
  input [1:0]M02_AXI_bresp;
  input M02_AXI_bvalid;
  input [31:0]M02_AXI_rdata;
  output M02_AXI_rready;
  input [1:0]M02_AXI_rresp;
  input M02_AXI_rvalid;
  output [31:0]M02_AXI_wdata;
  input M02_AXI_wready;
  output [3:0]M02_AXI_wstrb;
  output M02_AXI_wvalid;
  input S00_ACLK;
  input S00_ARESETN;
  input [31:0]S00_AXI_araddr;
  input [2:0]S00_AXI_arprot;
  output S00_AXI_arready;
  input S00_AXI_arvalid;
  input [31:0]S00_AXI_awaddr;
  input [2:0]S00_AXI_awprot;
  output S00_AXI_awready;
  input S00_AXI_awvalid;
  input S00_AXI_bready;
  output [1:0]S00_AXI_bresp;
  output S00_AXI_bvalid;
  output [31:0]S00_AXI_rdata;
  input S00_AXI_rready;
  output [1:0]S00_AXI_rresp;
  output S00_AXI_rvalid;
  input [31:0]S00_AXI_wdata;
  output S00_AXI_wready;
  input [3:0]S00_AXI_wstrb;
  input S00_AXI_wvalid;

  wire ACLK;
  wire ARESETN;
  wire [31:0]M00_AXI_araddr;
  wire [2:0]M00_AXI_arprot;
  wire M00_AXI_arready;
  wire M00_AXI_arvalid;
  wire [31:0]M00_AXI_awaddr;
  wire [2:0]M00_AXI_awprot;
  wire M00_AXI_awready;
  wire M00_AXI_awvalid;
  wire M00_AXI_bready;
  wire [1:0]M00_AXI_bresp;
  wire M00_AXI_bvalid;
  wire [31:0]M00_AXI_rdata;
  wire M00_AXI_rready;
  wire [1:0]M00_AXI_rresp;
  wire M00_AXI_rvalid;
  wire [31:0]M00_AXI_wdata;
  wire M00_AXI_wready;
  wire [3:0]M00_AXI_wstrb;
  wire M00_AXI_wvalid;
  wire [12:0]M01_AXI_araddr;
  wire M01_AXI_arready;
  wire M01_AXI_arvalid;
  wire [12:0]M01_AXI_awaddr;
  wire M01_AXI_awready;
  wire M01_AXI_awvalid;
  wire M01_AXI_bready;
  wire [1:0]M01_AXI_bresp;
  wire M01_AXI_bvalid;
  wire [31:0]M01_AXI_rdata;
  wire M01_AXI_rready;
  wire [1:0]M01_AXI_rresp;
  wire M01_AXI_rvalid;
  wire [31:0]M01_AXI_wdata;
  wire M01_AXI_wready;
  wire [3:0]M01_AXI_wstrb;
  wire M01_AXI_wvalid;
  wire M02_ACLK;
  wire M02_ARESETN;
  wire [12:0]M02_AXI_araddr;
  wire M02_AXI_arready;
  wire M02_AXI_arvalid;
  wire [12:0]M02_AXI_awaddr;
  wire M02_AXI_awready;
  wire M02_AXI_awvalid;
  wire M02_AXI_bready;
  wire [1:0]M02_AXI_bresp;
  wire M02_AXI_bvalid;
  wire [31:0]M02_AXI_rdata;
  wire M02_AXI_rready;
  wire [1:0]M02_AXI_rresp;
  wire M02_AXI_rvalid;
  wire [31:0]M02_AXI_wdata;
  wire M02_AXI_wready;
  wire [3:0]M02_AXI_wstrb;
  wire M02_AXI_wvalid;
  wire [31:0]S00_AXI_araddr;
  wire [2:0]S00_AXI_arprot;
  wire S00_AXI_arready;
  wire S00_AXI_arvalid;
  wire [31:0]S00_AXI_awaddr;
  wire [2:0]S00_AXI_awprot;
  wire S00_AXI_awready;
  wire S00_AXI_awvalid;
  wire S00_AXI_bready;
  wire [1:0]S00_AXI_bresp;
  wire S00_AXI_bvalid;
  wire [31:0]S00_AXI_rdata;
  wire S00_AXI_rready;
  wire [1:0]S00_AXI_rresp;
  wire S00_AXI_rvalid;
  wire [31:0]S00_AXI_wdata;
  wire S00_AXI_wready;
  wire [3:0]S00_AXI_wstrb;
  wire S00_AXI_wvalid;
  wire [31:0]xbar_to_m00_couplers_ARADDR;
  wire [2:0]xbar_to_m00_couplers_ARPROT;
  wire xbar_to_m00_couplers_ARREADY;
  wire xbar_to_m00_couplers_ARVALID;
  wire [31:0]xbar_to_m00_couplers_AWADDR;
  wire [2:0]xbar_to_m00_couplers_AWPROT;
  wire xbar_to_m00_couplers_AWREADY;
  wire xbar_to_m00_couplers_AWVALID;
  wire xbar_to_m00_couplers_BREADY;
  wire [1:0]xbar_to_m00_couplers_BRESP;
  wire xbar_to_m00_couplers_BVALID;
  wire [31:0]xbar_to_m00_couplers_RDATA;
  wire xbar_to_m00_couplers_RREADY;
  wire [1:0]xbar_to_m00_couplers_RRESP;
  wire xbar_to_m00_couplers_RVALID;
  wire [31:0]xbar_to_m00_couplers_WDATA;
  wire xbar_to_m00_couplers_WREADY;
  wire [3:0]xbar_to_m00_couplers_WSTRB;
  wire xbar_to_m00_couplers_WVALID;
  wire [63:32]xbar_to_m01_couplers_ARADDR;
  wire [5:3]xbar_to_m01_couplers_ARPROT;
  wire xbar_to_m01_couplers_ARREADY;
  wire xbar_to_m01_couplers_ARVALID;
  wire [63:32]xbar_to_m01_couplers_AWADDR;
  wire [5:3]xbar_to_m01_couplers_AWPROT;
  wire xbar_to_m01_couplers_AWREADY;
  wire xbar_to_m01_couplers_AWVALID;
  wire xbar_to_m01_couplers_BREADY;
  wire [1:0]xbar_to_m01_couplers_BRESP;
  wire xbar_to_m01_couplers_BVALID;
  wire [31:0]xbar_to_m01_couplers_RDATA;
  wire xbar_to_m01_couplers_RREADY;
  wire [1:0]xbar_to_m01_couplers_RRESP;
  wire xbar_to_m01_couplers_RVALID;
  wire [63:32]xbar_to_m01_couplers_WDATA;
  wire xbar_to_m01_couplers_WREADY;
  wire [7:4]xbar_to_m01_couplers_WSTRB;
  wire xbar_to_m01_couplers_WVALID;
  wire [95:64]xbar_to_m02_couplers_ARADDR;
  wire [8:6]xbar_to_m02_couplers_ARPROT;
  wire xbar_to_m02_couplers_ARREADY;
  wire xbar_to_m02_couplers_ARVALID;
  wire [95:64]xbar_to_m02_couplers_AWADDR;
  wire [8:6]xbar_to_m02_couplers_AWPROT;
  wire xbar_to_m02_couplers_AWREADY;
  wire xbar_to_m02_couplers_AWVALID;
  wire xbar_to_m02_couplers_BREADY;
  wire [1:0]xbar_to_m02_couplers_BRESP;
  wire xbar_to_m02_couplers_BVALID;
  wire [31:0]xbar_to_m02_couplers_RDATA;
  wire xbar_to_m02_couplers_RREADY;
  wire [1:0]xbar_to_m02_couplers_RRESP;
  wire xbar_to_m02_couplers_RVALID;
  wire [95:64]xbar_to_m02_couplers_WDATA;
  wire xbar_to_m02_couplers_WREADY;
  wire [11:8]xbar_to_m02_couplers_WSTRB;
  wire xbar_to_m02_couplers_WVALID;

  pfm_dynamic_m00_couplers_imp_R2G0XH m00_couplers
       (.ACLK(ACLK),
        .ARESETN(ARESETN),
        .M00_AXI_araddr(M00_AXI_araddr),
        .M00_AXI_arprot(M00_AXI_arprot),
        .M00_AXI_arready(M00_AXI_arready),
        .M00_AXI_arvalid(M00_AXI_arvalid),
        .M00_AXI_awaddr(M00_AXI_awaddr),
        .M00_AXI_awprot(M00_AXI_awprot),
        .M00_AXI_awready(M00_AXI_awready),
        .M00_AXI_awvalid(M00_AXI_awvalid),
        .M00_AXI_bready(M00_AXI_bready),
        .M00_AXI_bresp(M00_AXI_bresp),
        .M00_AXI_bvalid(M00_AXI_bvalid),
        .M00_AXI_rdata(M00_AXI_rdata),
        .M00_AXI_rready(M00_AXI_rready),
        .M00_AXI_rresp(M00_AXI_rresp),
        .M00_AXI_rvalid(M00_AXI_rvalid),
        .M00_AXI_wdata(M00_AXI_wdata),
        .M00_AXI_wready(M00_AXI_wready),
        .M00_AXI_wstrb(M00_AXI_wstrb),
        .M00_AXI_wvalid(M00_AXI_wvalid),
        .M02_ACLK(M02_ACLK),
        .M02_ARESETN(M02_ARESETN),
        .m_axi_araddr(xbar_to_m00_couplers_ARADDR),
        .m_axi_arprot(xbar_to_m00_couplers_ARPROT),
        .m_axi_arvalid(xbar_to_m00_couplers_ARVALID),
        .m_axi_awaddr(xbar_to_m00_couplers_AWADDR),
        .m_axi_awprot(xbar_to_m00_couplers_AWPROT),
        .m_axi_awvalid(xbar_to_m00_couplers_AWVALID),
        .m_axi_bready(xbar_to_m00_couplers_BREADY),
        .m_axi_rready(xbar_to_m00_couplers_RREADY),
        .m_axi_wdata(xbar_to_m00_couplers_WDATA),
        .m_axi_wstrb(xbar_to_m00_couplers_WSTRB),
        .m_axi_wvalid(xbar_to_m00_couplers_WVALID),
        .s_axi_arready(xbar_to_m00_couplers_ARREADY),
        .s_axi_awready(xbar_to_m00_couplers_AWREADY),
        .s_axi_bresp(xbar_to_m00_couplers_BRESP),
        .s_axi_bvalid(xbar_to_m00_couplers_BVALID),
        .s_axi_rdata(xbar_to_m00_couplers_RDATA),
        .s_axi_rresp(xbar_to_m00_couplers_RRESP),
        .s_axi_rvalid(xbar_to_m00_couplers_RVALID),
        .s_axi_wready(xbar_to_m00_couplers_WREADY));
  pfm_dynamic_m01_couplers_imp_1YKJPRF m01_couplers
       (.ACLK(ACLK),
        .ARESETN(ARESETN),
        .M01_AXI_araddr(M01_AXI_araddr),
        .M01_AXI_arready(M01_AXI_arready),
        .M01_AXI_arvalid(M01_AXI_arvalid),
        .M01_AXI_awaddr(M01_AXI_awaddr),
        .M01_AXI_awready(M01_AXI_awready),
        .M01_AXI_awvalid(M01_AXI_awvalid),
        .M01_AXI_bready(M01_AXI_bready),
        .M01_AXI_bresp(M01_AXI_bresp),
        .M01_AXI_bvalid(M01_AXI_bvalid),
        .M01_AXI_rdata(M01_AXI_rdata),
        .M01_AXI_rready(M01_AXI_rready),
        .M01_AXI_rresp(M01_AXI_rresp),
        .M01_AXI_rvalid(M01_AXI_rvalid),
        .M01_AXI_wdata(M01_AXI_wdata),
        .M01_AXI_wready(M01_AXI_wready),
        .M01_AXI_wstrb(M01_AXI_wstrb),
        .M01_AXI_wvalid(M01_AXI_wvalid),
        .M02_ACLK(M02_ACLK),
        .M02_ARESETN(M02_ARESETN),
        .S_AXI_araddr(xbar_to_m01_couplers_ARADDR[44:32]),
        .S_AXI_arprot(xbar_to_m01_couplers_ARPROT),
        .S_AXI_arready(xbar_to_m01_couplers_ARREADY),
        .S_AXI_arvalid(xbar_to_m01_couplers_ARVALID),
        .S_AXI_awaddr(xbar_to_m01_couplers_AWADDR[44:32]),
        .S_AXI_awprot(xbar_to_m01_couplers_AWPROT),
        .S_AXI_awready(xbar_to_m01_couplers_AWREADY),
        .S_AXI_awvalid(xbar_to_m01_couplers_AWVALID),
        .S_AXI_bready(xbar_to_m01_couplers_BREADY),
        .S_AXI_bresp(xbar_to_m01_couplers_BRESP),
        .S_AXI_bvalid(xbar_to_m01_couplers_BVALID),
        .S_AXI_rdata(xbar_to_m01_couplers_RDATA),
        .S_AXI_rready(xbar_to_m01_couplers_RREADY),
        .S_AXI_rresp(xbar_to_m01_couplers_RRESP),
        .S_AXI_rvalid(xbar_to_m01_couplers_RVALID),
        .S_AXI_wdata(xbar_to_m01_couplers_WDATA),
        .S_AXI_wready(xbar_to_m01_couplers_WREADY),
        .S_AXI_wstrb(xbar_to_m01_couplers_WSTRB),
        .S_AXI_wvalid(xbar_to_m01_couplers_WVALID));
  pfm_dynamic_m02_couplers_imp_10ZDWAW m02_couplers
       (.ACLK(ACLK),
        .ARESETN(ARESETN),
        .M02_ACLK(M02_ACLK),
        .M02_ARESETN(M02_ARESETN),
        .M02_AXI_araddr(M02_AXI_araddr),
        .M02_AXI_arready(M02_AXI_arready),
        .M02_AXI_arvalid(M02_AXI_arvalid),
        .M02_AXI_awaddr(M02_AXI_awaddr),
        .M02_AXI_awready(M02_AXI_awready),
        .M02_AXI_awvalid(M02_AXI_awvalid),
        .M02_AXI_bready(M02_AXI_bready),
        .M02_AXI_bresp(M02_AXI_bresp),
        .M02_AXI_bvalid(M02_AXI_bvalid),
        .M02_AXI_rdata(M02_AXI_rdata),
        .M02_AXI_rready(M02_AXI_rready),
        .M02_AXI_rresp(M02_AXI_rresp),
        .M02_AXI_rvalid(M02_AXI_rvalid),
        .M02_AXI_wdata(M02_AXI_wdata),
        .M02_AXI_wready(M02_AXI_wready),
        .M02_AXI_wstrb(M02_AXI_wstrb),
        .M02_AXI_wvalid(M02_AXI_wvalid),
        .S_AXI_araddr(xbar_to_m02_couplers_ARADDR[76:64]),
        .S_AXI_arprot(xbar_to_m02_couplers_ARPROT),
        .S_AXI_arready(xbar_to_m02_couplers_ARREADY),
        .S_AXI_arvalid(xbar_to_m02_couplers_ARVALID),
        .S_AXI_awaddr(xbar_to_m02_couplers_AWADDR[76:64]),
        .S_AXI_awprot(xbar_to_m02_couplers_AWPROT),
        .S_AXI_awready(xbar_to_m02_couplers_AWREADY),
        .S_AXI_awvalid(xbar_to_m02_couplers_AWVALID),
        .S_AXI_bready(xbar_to_m02_couplers_BREADY),
        .S_AXI_bresp(xbar_to_m02_couplers_BRESP),
        .S_AXI_bvalid(xbar_to_m02_couplers_BVALID),
        .S_AXI_rdata(xbar_to_m02_couplers_RDATA),
        .S_AXI_rready(xbar_to_m02_couplers_RREADY),
        .S_AXI_rresp(xbar_to_m02_couplers_RRESP),
        .S_AXI_rvalid(xbar_to_m02_couplers_RVALID),
        .S_AXI_wdata(xbar_to_m02_couplers_WDATA),
        .S_AXI_wready(xbar_to_m02_couplers_WREADY),
        .S_AXI_wstrb(xbar_to_m02_couplers_WSTRB),
        .S_AXI_wvalid(xbar_to_m02_couplers_WVALID));
  (* X_CORE_INFO = "axi_crossbar_v2_1_25_axi_crossbar,Vivado 2021.1" *) 
  pfm_dynamic_xbar_1 xbar
       (.aclk(ACLK),
        .aresetn(ARESETN),
        .m_axi_araddr({xbar_to_m02_couplers_ARADDR,xbar_to_m01_couplers_ARADDR,xbar_to_m00_couplers_ARADDR}),
        .m_axi_arprot({xbar_to_m02_couplers_ARPROT,xbar_to_m01_couplers_ARPROT,xbar_to_m00_couplers_ARPROT}),
        .m_axi_arready({xbar_to_m02_couplers_ARREADY,xbar_to_m01_couplers_ARREADY,xbar_to_m00_couplers_ARREADY}),
        .m_axi_arvalid({xbar_to_m02_couplers_ARVALID,xbar_to_m01_couplers_ARVALID,xbar_to_m00_couplers_ARVALID}),
        .m_axi_awaddr({xbar_to_m02_couplers_AWADDR,xbar_to_m01_couplers_AWADDR,xbar_to_m00_couplers_AWADDR}),
        .m_axi_awprot({xbar_to_m02_couplers_AWPROT,xbar_to_m01_couplers_AWPROT,xbar_to_m00_couplers_AWPROT}),
        .m_axi_awready({xbar_to_m02_couplers_AWREADY,xbar_to_m01_couplers_AWREADY,xbar_to_m00_couplers_AWREADY}),
        .m_axi_awvalid({xbar_to_m02_couplers_AWVALID,xbar_to_m01_couplers_AWVALID,xbar_to_m00_couplers_AWVALID}),
        .m_axi_bready({xbar_to_m02_couplers_BREADY,xbar_to_m01_couplers_BREADY,xbar_to_m00_couplers_BREADY}),
        .m_axi_bresp({xbar_to_m02_couplers_BRESP,xbar_to_m01_couplers_BRESP,xbar_to_m00_couplers_BRESP}),
        .m_axi_bvalid({xbar_to_m02_couplers_BVALID,xbar_to_m01_couplers_BVALID,xbar_to_m00_couplers_BVALID}),
        .m_axi_rdata({xbar_to_m02_couplers_RDATA,xbar_to_m01_couplers_RDATA,xbar_to_m00_couplers_RDATA}),
        .m_axi_rready({xbar_to_m02_couplers_RREADY,xbar_to_m01_couplers_RREADY,xbar_to_m00_couplers_RREADY}),
        .m_axi_rresp({xbar_to_m02_couplers_RRESP,xbar_to_m01_couplers_RRESP,xbar_to_m00_couplers_RRESP}),
        .m_axi_rvalid({xbar_to_m02_couplers_RVALID,xbar_to_m01_couplers_RVALID,xbar_to_m00_couplers_RVALID}),
        .m_axi_wdata({xbar_to_m02_couplers_WDATA,xbar_to_m01_couplers_WDATA,xbar_to_m00_couplers_WDATA}),
        .m_axi_wready({xbar_to_m02_couplers_WREADY,xbar_to_m01_couplers_WREADY,xbar_to_m00_couplers_WREADY}),
        .m_axi_wstrb({xbar_to_m02_couplers_WSTRB,xbar_to_m01_couplers_WSTRB,xbar_to_m00_couplers_WSTRB}),
        .m_axi_wvalid({xbar_to_m02_couplers_WVALID,xbar_to_m01_couplers_WVALID,xbar_to_m00_couplers_WVALID}),
        .s_axi_araddr(S00_AXI_araddr),
        .s_axi_arprot(S00_AXI_arprot),
        .s_axi_arready(S00_AXI_arready),
        .s_axi_arvalid(S00_AXI_arvalid),
        .s_axi_awaddr(S00_AXI_awaddr),
        .s_axi_awprot(S00_AXI_awprot),
        .s_axi_awready(S00_AXI_awready),
        .s_axi_awvalid(S00_AXI_awvalid),
        .s_axi_bready(S00_AXI_bready),
        .s_axi_bresp(S00_AXI_bresp),
        .s_axi_bvalid(S00_AXI_bvalid),
        .s_axi_rdata(S00_AXI_rdata),
        .s_axi_rready(S00_AXI_rready),
        .s_axi_rresp(S00_AXI_rresp),
        .s_axi_rvalid(S00_AXI_rvalid),
        .s_axi_wdata(S00_AXI_wdata),
        .s_axi_wready(S00_AXI_wready),
        .s_axi_wstrb(S00_AXI_wstrb),
        .s_axi_wvalid(S00_AXI_wvalid));
endmodule

(* X_CORE_INFO = "axi_vip_v1_1_10_top,Vivado 2021.1" *) 
module pfm_dynamic_axi_vip_2_0
   (aclk,
    aresetn,
    s_axi_awaddr,
    s_axi_awprot,
    s_axi_awvalid,
    s_axi_awready,
    s_axi_wdata,
    s_axi_wstrb,
    s_axi_wvalid,
    s_axi_wready,
    s_axi_bresp,
    s_axi_bvalid,
    s_axi_bready,
    s_axi_araddr,
    s_axi_arprot,
    s_axi_arvalid,
    s_axi_arready,
    s_axi_rdata,
    s_axi_rresp,
    s_axi_rvalid,
    s_axi_rready);
  input aclk;
  input aresetn;
  input [31:0]s_axi_awaddr;
  input [2:0]s_axi_awprot;
  input s_axi_awvalid;
  output s_axi_awready;
  input [31:0]s_axi_wdata;
  input [3:0]s_axi_wstrb;
  input s_axi_wvalid;
  output s_axi_wready;
  output [1:0]s_axi_bresp;
  output s_axi_bvalid;
  input s_axi_bready;
  input [31:0]s_axi_araddr;
  input [2:0]s_axi_arprot;
  input s_axi_arvalid;
  output s_axi_arready;
  output [31:0]s_axi_rdata;
  output [1:0]s_axi_rresp;
  output s_axi_rvalid;
  input s_axi_rready;


endmodule

module pfm_dynamic_axil_intc_0
   (ACLK,
    ARESETN,
    M00_ACLK,
    M00_ARESETN,
    M00_AXI_araddr,
    M00_AXI_arprot,
    M00_AXI_arready,
    M00_AXI_arvalid,
    M00_AXI_awaddr,
    M00_AXI_awprot,
    M00_AXI_awready,
    M00_AXI_awvalid,
    M00_AXI_bready,
    M00_AXI_bresp,
    M00_AXI_bvalid,
    M00_AXI_rdata,
    M00_AXI_rready,
    M00_AXI_rresp,
    M00_AXI_rvalid,
    M00_AXI_wdata,
    M00_AXI_wready,
    M00_AXI_wstrb,
    M00_AXI_wvalid,
    M01_ACLK,
    M01_ARESETN,
    M01_AXI_araddr,
    M01_AXI_arprot,
    M01_AXI_arready,
    M01_AXI_arvalid,
    M01_AXI_awaddr,
    M01_AXI_awprot,
    M01_AXI_awready,
    M01_AXI_awvalid,
    M01_AXI_bready,
    M01_AXI_bresp,
    M01_AXI_bvalid,
    M01_AXI_rdata,
    M01_AXI_rready,
    M01_AXI_rresp,
    M01_AXI_rvalid,
    M01_AXI_wdata,
    M01_AXI_wready,
    M01_AXI_wstrb,
    M01_AXI_wvalid,
    M02_ACLK,
    M02_ARESETN,
    M02_AXI_araddr,
    M02_AXI_arprot,
    M02_AXI_arready,
    M02_AXI_arvalid,
    M02_AXI_awaddr,
    M02_AXI_awprot,
    M02_AXI_awready,
    M02_AXI_awvalid,
    M02_AXI_bready,
    M02_AXI_bresp,
    M02_AXI_bvalid,
    M02_AXI_rdata,
    M02_AXI_rready,
    M02_AXI_rresp,
    M02_AXI_rvalid,
    M02_AXI_wdata,
    M02_AXI_wready,
    M02_AXI_wstrb,
    M02_AXI_wvalid,
    M03_ACLK,
    M03_ARESETN,
    M03_AXI_araddr,
    M03_AXI_arprot,
    M03_AXI_arready,
    M03_AXI_arvalid,
    M03_AXI_awaddr,
    M03_AXI_awprot,
    M03_AXI_awready,
    M03_AXI_awvalid,
    M03_AXI_bready,
    M03_AXI_bresp,
    M03_AXI_bvalid,
    M03_AXI_rdata,
    M03_AXI_rready,
    M03_AXI_rresp,
    M03_AXI_rvalid,
    M03_AXI_wdata,
    M03_AXI_wready,
    M03_AXI_wstrb,
    M03_AXI_wvalid,
    M04_ACLK,
    M04_ARESETN,
    M04_AXI_araddr,
    M04_AXI_arready,
    M04_AXI_arvalid,
    M04_AXI_awaddr,
    M04_AXI_awready,
    M04_AXI_awvalid,
    M04_AXI_bready,
    M04_AXI_bresp,
    M04_AXI_bvalid,
    M04_AXI_rdata,
    M04_AXI_rready,
    M04_AXI_rresp,
    M04_AXI_rvalid,
    M04_AXI_wdata,
    M04_AXI_wready,
    M04_AXI_wstrb,
    M04_AXI_wvalid,
    M05_ACLK,
    M05_ARESETN,
    M05_AXI_araddr,
    M05_AXI_arready,
    M05_AXI_arvalid,
    M05_AXI_awaddr,
    M05_AXI_awready,
    M05_AXI_awvalid,
    M05_AXI_bready,
    M05_AXI_bresp,
    M05_AXI_bvalid,
    M05_AXI_rdata,
    M05_AXI_rready,
    M05_AXI_rresp,
    M05_AXI_rvalid,
    M05_AXI_wdata,
    M05_AXI_wready,
    M05_AXI_wstrb,
    M05_AXI_wvalid,
    M06_ACLK,
    M06_ARESETN,
    M06_AXI_araddr,
    M06_AXI_arprot,
    M06_AXI_arready,
    M06_AXI_arvalid,
    M06_AXI_awaddr,
    M06_AXI_awprot,
    M06_AXI_awready,
    M06_AXI_awvalid,
    M06_AXI_bready,
    M06_AXI_bresp,
    M06_AXI_bvalid,
    M06_AXI_rdata,
    M06_AXI_rready,
    M06_AXI_rresp,
    M06_AXI_rvalid,
    M06_AXI_wdata,
    M06_AXI_wready,
    M06_AXI_wstrb,
    M06_AXI_wvalid,
    M07_ACLK,
    M07_ARESETN,
    M07_AXI_araddr,
    M07_AXI_arprot,
    M07_AXI_arready,
    M07_AXI_arvalid,
    M07_AXI_awaddr,
    M07_AXI_awprot,
    M07_AXI_awready,
    M07_AXI_awvalid,
    M07_AXI_bready,
    M07_AXI_bresp,
    M07_AXI_bvalid,
    M07_AXI_rdata,
    M07_AXI_rready,
    M07_AXI_rresp,
    M07_AXI_rvalid,
    M07_AXI_wdata,
    M07_AXI_wready,
    M07_AXI_wstrb,
    M07_AXI_wvalid,
    M08_ACLK,
    M08_ARESETN,
    M08_AXI_araddr,
    M08_AXI_arprot,
    M08_AXI_arready,
    M08_AXI_arvalid,
    M08_AXI_awaddr,
    M08_AXI_awprot,
    M08_AXI_awready,
    M08_AXI_awvalid,
    M08_AXI_bready,
    M08_AXI_bresp,
    M08_AXI_bvalid,
    M08_AXI_rdata,
    M08_AXI_rready,
    M08_AXI_rresp,
    M08_AXI_rvalid,
    M08_AXI_wdata,
    M08_AXI_wready,
    M08_AXI_wstrb,
    M08_AXI_wvalid,
    S00_ACLK,
    S00_ARESETN,
    S00_AXI_araddr,
    S00_AXI_arprot,
    S00_AXI_arready,
    S00_AXI_arvalid,
    S00_AXI_awaddr,
    S00_AXI_awprot,
    S00_AXI_awready,
    S00_AXI_awvalid,
    S00_AXI_bready,
    S00_AXI_bresp,
    S00_AXI_bvalid,
    S00_AXI_rdata,
    S00_AXI_rready,
    S00_AXI_rresp,
    S00_AXI_rvalid,
    S00_AXI_wdata,
    S00_AXI_wready,
    S00_AXI_wstrb,
    S00_AXI_wvalid);
  input ACLK;
  input ARESETN;
  input M00_ACLK;
  input M00_ARESETN;
  output [11:0]M00_AXI_araddr;
  output [2:0]M00_AXI_arprot;
  input M00_AXI_arready;
  output M00_AXI_arvalid;
  output [11:0]M00_AXI_awaddr;
  output [2:0]M00_AXI_awprot;
  input M00_AXI_awready;
  output M00_AXI_awvalid;
  output M00_AXI_bready;
  input [1:0]M00_AXI_bresp;
  input M00_AXI_bvalid;
  input [31:0]M00_AXI_rdata;
  output M00_AXI_rready;
  input [1:0]M00_AXI_rresp;
  input M00_AXI_rvalid;
  output [31:0]M00_AXI_wdata;
  input M00_AXI_wready;
  output [3:0]M00_AXI_wstrb;
  output M00_AXI_wvalid;
  input M01_ACLK;
  input M01_ARESETN;
  output [11:0]M01_AXI_araddr;
  output [2:0]M01_AXI_arprot;
  input M01_AXI_arready;
  output M01_AXI_arvalid;
  output [11:0]M01_AXI_awaddr;
  output [2:0]M01_AXI_awprot;
  input M01_AXI_awready;
  output M01_AXI_awvalid;
  output M01_AXI_bready;
  input [1:0]M01_AXI_bresp;
  input M01_AXI_bvalid;
  input [31:0]M01_AXI_rdata;
  output M01_AXI_rready;
  input [1:0]M01_AXI_rresp;
  input M01_AXI_rvalid;
  output [31:0]M01_AXI_wdata;
  input M01_AXI_wready;
  output [3:0]M01_AXI_wstrb;
  output M01_AXI_wvalid;
  input M02_ACLK;
  input M02_ARESETN;
  output [11:0]M02_AXI_araddr;
  output [2:0]M02_AXI_arprot;
  input M02_AXI_arready;
  output M02_AXI_arvalid;
  output [11:0]M02_AXI_awaddr;
  output [2:0]M02_AXI_awprot;
  input M02_AXI_awready;
  output M02_AXI_awvalid;
  output M02_AXI_bready;
  input [1:0]M02_AXI_bresp;
  input M02_AXI_bvalid;
  input [31:0]M02_AXI_rdata;
  output M02_AXI_rready;
  input [1:0]M02_AXI_rresp;
  input M02_AXI_rvalid;
  output [31:0]M02_AXI_wdata;
  input M02_AXI_wready;
  output [3:0]M02_AXI_wstrb;
  output M02_AXI_wvalid;
  input M03_ACLK;
  input M03_ARESETN;
  output [11:0]M03_AXI_araddr;
  output [2:0]M03_AXI_arprot;
  input M03_AXI_arready;
  output M03_AXI_arvalid;
  output [11:0]M03_AXI_awaddr;
  output [2:0]M03_AXI_awprot;
  input M03_AXI_awready;
  output M03_AXI_awvalid;
  output M03_AXI_bready;
  input [1:0]M03_AXI_bresp;
  input M03_AXI_bvalid;
  input [31:0]M03_AXI_rdata;
  output M03_AXI_rready;
  input [1:0]M03_AXI_rresp;
  input M03_AXI_rvalid;
  output [31:0]M03_AXI_wdata;
  input M03_AXI_wready;
  output [3:0]M03_AXI_wstrb;
  output M03_AXI_wvalid;
  input M04_ACLK;
  input M04_ARESETN;
  output [11:0]M04_AXI_araddr;
  input M04_AXI_arready;
  output M04_AXI_arvalid;
  output [11:0]M04_AXI_awaddr;
  input M04_AXI_awready;
  output M04_AXI_awvalid;
  output M04_AXI_bready;
  input [1:0]M04_AXI_bresp;
  input M04_AXI_bvalid;
  input [31:0]M04_AXI_rdata;
  output M04_AXI_rready;
  input [1:0]M04_AXI_rresp;
  input M04_AXI_rvalid;
  output [31:0]M04_AXI_wdata;
  input M04_AXI_wready;
  output [3:0]M04_AXI_wstrb;
  output M04_AXI_wvalid;
  input M05_ACLK;
  input M05_ARESETN;
  output [31:0]M05_AXI_araddr;
  input M05_AXI_arready;
  output M05_AXI_arvalid;
  output [31:0]M05_AXI_awaddr;
  input M05_AXI_awready;
  output M05_AXI_awvalid;
  output M05_AXI_bready;
  input [1:0]M05_AXI_bresp;
  input M05_AXI_bvalid;
  input [31:0]M05_AXI_rdata;
  output M05_AXI_rready;
  input [1:0]M05_AXI_rresp;
  input M05_AXI_rvalid;
  output [31:0]M05_AXI_wdata;
  input M05_AXI_wready;
  output [3:0]M05_AXI_wstrb;
  output M05_AXI_wvalid;
  input M06_ACLK;
  input M06_ARESETN;
  output [31:0]M06_AXI_araddr;
  output [2:0]M06_AXI_arprot;
  input M06_AXI_arready;
  output M06_AXI_arvalid;
  output [31:0]M06_AXI_awaddr;
  output [2:0]M06_AXI_awprot;
  input M06_AXI_awready;
  output M06_AXI_awvalid;
  output M06_AXI_bready;
  input [1:0]M06_AXI_bresp;
  input M06_AXI_bvalid;
  input [31:0]M06_AXI_rdata;
  output M06_AXI_rready;
  input [1:0]M06_AXI_rresp;
  input M06_AXI_rvalid;
  output [31:0]M06_AXI_wdata;
  input M06_AXI_wready;
  output [3:0]M06_AXI_wstrb;
  output M06_AXI_wvalid;
  input M07_ACLK;
  input M07_ARESETN;
  output [11:0]M07_AXI_araddr;
  output [2:0]M07_AXI_arprot;
  input M07_AXI_arready;
  output M07_AXI_arvalid;
  output [11:0]M07_AXI_awaddr;
  output [2:0]M07_AXI_awprot;
  input M07_AXI_awready;
  output M07_AXI_awvalid;
  output M07_AXI_bready;
  input [1:0]M07_AXI_bresp;
  input M07_AXI_bvalid;
  input [31:0]M07_AXI_rdata;
  output M07_AXI_rready;
  input [1:0]M07_AXI_rresp;
  input M07_AXI_rvalid;
  output [31:0]M07_AXI_wdata;
  input M07_AXI_wready;
  output [3:0]M07_AXI_wstrb;
  output M07_AXI_wvalid;
  input M08_ACLK;
  input M08_ARESETN;
  output [11:0]M08_AXI_araddr;
  output [2:0]M08_AXI_arprot;
  input M08_AXI_arready;
  output M08_AXI_arvalid;
  output [11:0]M08_AXI_awaddr;
  output [2:0]M08_AXI_awprot;
  input M08_AXI_awready;
  output M08_AXI_awvalid;
  output M08_AXI_bready;
  input [1:0]M08_AXI_bresp;
  input M08_AXI_bvalid;
  input [31:0]M08_AXI_rdata;
  output M08_AXI_rready;
  input [1:0]M08_AXI_rresp;
  input M08_AXI_rvalid;
  output [31:0]M08_AXI_wdata;
  input M08_AXI_wready;
  output [3:0]M08_AXI_wstrb;
  output M08_AXI_wvalid;
  input S00_ACLK;
  input S00_ARESETN;
  input [31:0]S00_AXI_araddr;
  input [2:0]S00_AXI_arprot;
  output [0:0]S00_AXI_arready;
  input [0:0]S00_AXI_arvalid;
  input [31:0]S00_AXI_awaddr;
  input [2:0]S00_AXI_awprot;
  output [0:0]S00_AXI_awready;
  input [0:0]S00_AXI_awvalid;
  input [0:0]S00_AXI_bready;
  output [1:0]S00_AXI_bresp;
  output [0:0]S00_AXI_bvalid;
  output [31:0]S00_AXI_rdata;
  input [0:0]S00_AXI_rready;
  output [1:0]S00_AXI_rresp;
  output [0:0]S00_AXI_rvalid;
  input [31:0]S00_AXI_wdata;
  output [0:0]S00_AXI_wready;
  input [3:0]S00_AXI_wstrb;
  input [0:0]S00_AXI_wvalid;

  wire \<const0> ;
  wire ACLK;
  wire ARESETN;
  wire M00_ACLK;
  wire M00_ARESETN;
  wire [11:0]M00_AXI_araddr;
  wire [2:0]M00_AXI_arprot;
  wire M00_AXI_arready;
  wire M00_AXI_arvalid;
  wire [11:0]M00_AXI_awaddr;
  wire [2:0]M00_AXI_awprot;
  wire M00_AXI_awready;
  wire M00_AXI_awvalid;
  wire M00_AXI_bready;
  wire [1:0]M00_AXI_bresp;
  wire M00_AXI_bvalid;
  wire [31:0]M00_AXI_rdata;
  wire M00_AXI_rready;
  wire [1:0]M00_AXI_rresp;
  wire M00_AXI_rvalid;
  wire [31:0]M00_AXI_wdata;
  wire M00_AXI_wready;
  wire [3:0]M00_AXI_wstrb;
  wire M00_AXI_wvalid;
  wire [11:0]M01_AXI_araddr;
  wire [2:0]M01_AXI_arprot;
  wire M01_AXI_arready;
  wire M01_AXI_arvalid;
  wire [11:0]M01_AXI_awaddr;
  wire [2:0]M01_AXI_awprot;
  wire M01_AXI_awready;
  wire M01_AXI_awvalid;
  wire M01_AXI_bready;
  wire [1:0]M01_AXI_bresp;
  wire M01_AXI_bvalid;
  wire [31:0]M01_AXI_rdata;
  wire M01_AXI_rready;
  wire [1:0]M01_AXI_rresp;
  wire M01_AXI_rvalid;
  wire [31:0]M01_AXI_wdata;
  wire M01_AXI_wready;
  wire [3:0]M01_AXI_wstrb;
  wire M01_AXI_wvalid;
  wire [11:0]M02_AXI_araddr;
  wire [2:0]M02_AXI_arprot;
  wire M02_AXI_arready;
  wire M02_AXI_arvalid;
  wire [11:0]M02_AXI_awaddr;
  wire [2:0]M02_AXI_awprot;
  wire M02_AXI_awready;
  wire M02_AXI_awvalid;
  wire M02_AXI_bready;
  wire [1:0]M02_AXI_bresp;
  wire M02_AXI_bvalid;
  wire [31:0]M02_AXI_rdata;
  wire M02_AXI_rready;
  wire [1:0]M02_AXI_rresp;
  wire M02_AXI_rvalid;
  wire [31:0]M02_AXI_wdata;
  wire M02_AXI_wready;
  wire [3:0]M02_AXI_wstrb;
  wire M02_AXI_wvalid;
  wire [11:0]M03_AXI_araddr;
  wire [2:0]M03_AXI_arprot;
  wire M03_AXI_arready;
  wire M03_AXI_arvalid;
  wire [11:0]M03_AXI_awaddr;
  wire [2:0]M03_AXI_awprot;
  wire M03_AXI_awready;
  wire M03_AXI_awvalid;
  wire M03_AXI_bready;
  wire [1:0]M03_AXI_bresp;
  wire M03_AXI_bvalid;
  wire [31:0]M03_AXI_rdata;
  wire M03_AXI_rready;
  wire [1:0]M03_AXI_rresp;
  wire M03_AXI_rvalid;
  wire [31:0]M03_AXI_wdata;
  wire M03_AXI_wready;
  wire [3:0]M03_AXI_wstrb;
  wire M03_AXI_wvalid;
  wire M04_ACLK;
  wire M04_ARESETN;
  wire [11:0]M04_AXI_araddr;
  wire M04_AXI_arready;
  wire M04_AXI_arvalid;
  wire [11:0]M04_AXI_awaddr;
  wire M04_AXI_awready;
  wire M04_AXI_awvalid;
  wire M04_AXI_bready;
  wire [1:0]M04_AXI_bresp;
  wire M04_AXI_bvalid;
  wire [31:0]M04_AXI_rdata;
  wire M04_AXI_rready;
  wire [1:0]M04_AXI_rresp;
  wire M04_AXI_rvalid;
  wire [31:0]M04_AXI_wdata;
  wire M04_AXI_wready;
  wire [3:0]M04_AXI_wstrb;
  wire M04_AXI_wvalid;
  wire [11:0]\^M05_AXI_araddr ;
  wire M05_AXI_arready;
  wire M05_AXI_arvalid;
  wire [11:0]\^M05_AXI_awaddr ;
  wire M05_AXI_awready;
  wire M05_AXI_awvalid;
  wire M05_AXI_bready;
  wire [1:0]M05_AXI_bresp;
  wire M05_AXI_bvalid;
  wire [31:0]M05_AXI_rdata;
  wire M05_AXI_rready;
  wire [1:0]M05_AXI_rresp;
  wire M05_AXI_rvalid;
  wire [31:0]M05_AXI_wdata;
  wire M05_AXI_wready;
  wire [3:0]M05_AXI_wstrb;
  wire M05_AXI_wvalid;
  wire [31:0]M06_AXI_araddr;
  wire [2:0]M06_AXI_arprot;
  wire M06_AXI_arready;
  wire M06_AXI_arvalid;
  wire [31:0]M06_AXI_awaddr;
  wire [2:0]M06_AXI_awprot;
  wire M06_AXI_awready;
  wire M06_AXI_awvalid;
  wire M06_AXI_bready;
  wire [1:0]M06_AXI_bresp;
  wire M06_AXI_bvalid;
  wire [31:0]M06_AXI_rdata;
  wire M06_AXI_rready;
  wire [1:0]M06_AXI_rresp;
  wire M06_AXI_rvalid;
  wire [31:0]M06_AXI_wdata;
  wire M06_AXI_wready;
  wire [3:0]M06_AXI_wstrb;
  wire M06_AXI_wvalid;
  wire [11:0]M07_AXI_araddr;
  wire [2:0]M07_AXI_arprot;
  wire M07_AXI_arready;
  wire M07_AXI_arvalid;
  wire [11:0]M07_AXI_awaddr;
  wire [2:0]M07_AXI_awprot;
  wire M07_AXI_awready;
  wire M07_AXI_awvalid;
  wire M07_AXI_bready;
  wire [1:0]M07_AXI_bresp;
  wire M07_AXI_bvalid;
  wire [31:0]M07_AXI_rdata;
  wire M07_AXI_rready;
  wire [1:0]M07_AXI_rresp;
  wire M07_AXI_rvalid;
  wire [31:0]M07_AXI_wdata;
  wire M07_AXI_wready;
  wire [3:0]M07_AXI_wstrb;
  wire M07_AXI_wvalid;
  wire [11:0]M08_AXI_araddr;
  wire [2:0]M08_AXI_arprot;
  wire M08_AXI_arready;
  wire M08_AXI_arvalid;
  wire [11:0]M08_AXI_awaddr;
  wire [2:0]M08_AXI_awprot;
  wire M08_AXI_awready;
  wire M08_AXI_awvalid;
  wire M08_AXI_bready;
  wire [1:0]M08_AXI_bresp;
  wire M08_AXI_bvalid;
  wire [31:0]M08_AXI_rdata;
  wire M08_AXI_rready;
  wire [1:0]M08_AXI_rresp;
  wire M08_AXI_rvalid;
  wire [31:0]M08_AXI_wdata;
  wire M08_AXI_wready;
  wire [3:0]M08_AXI_wstrb;
  wire M08_AXI_wvalid;
  wire [31:0]S00_AXI_araddr;
  wire [2:0]S00_AXI_arprot;
  wire [0:0]S00_AXI_arready;
  wire [0:0]S00_AXI_arvalid;
  wire [31:0]S00_AXI_awaddr;
  wire [2:0]S00_AXI_awprot;
  wire [0:0]S00_AXI_awready;
  wire [0:0]S00_AXI_awvalid;
  wire [0:0]S00_AXI_bready;
  wire [1:0]S00_AXI_bresp;
  wire [0:0]S00_AXI_bvalid;
  wire [31:0]S00_AXI_rdata;
  wire [0:0]S00_AXI_rready;
  wire [1:0]S00_AXI_rresp;
  wire [0:0]S00_AXI_rvalid;
  wire [31:0]S00_AXI_wdata;
  wire [0:0]S00_AXI_wready;
  wire [3:0]S00_AXI_wstrb;
  wire [0:0]S00_AXI_wvalid;
  wire xbar_n_137;
  wire xbar_n_138;
  wire xbar_n_139;
  wire xbar_n_140;
  wire xbar_n_141;
  wire xbar_n_142;
  wire xbar_n_143;
  wire xbar_n_144;
  wire xbar_n_145;
  wire xbar_n_146;
  wire xbar_n_147;
  wire xbar_n_148;
  wire xbar_n_149;
  wire xbar_n_150;
  wire xbar_n_151;
  wire xbar_n_152;
  wire xbar_n_153;
  wire xbar_n_154;
  wire xbar_n_155;
  wire xbar_n_156;
  wire xbar_n_803;
  wire xbar_n_804;
  wire xbar_n_805;
  wire xbar_n_806;
  wire xbar_n_807;
  wire xbar_n_808;
  wire xbar_n_809;
  wire xbar_n_810;
  wire xbar_n_811;
  wire xbar_n_812;
  wire xbar_n_813;
  wire xbar_n_814;
  wire xbar_n_815;
  wire xbar_n_816;
  wire xbar_n_817;
  wire xbar_n_818;
  wire xbar_n_819;
  wire xbar_n_820;
  wire xbar_n_821;
  wire xbar_n_822;
  wire [31:0]xbar_to_m00_couplers_ARADDR;
  wire [2:0]xbar_to_m00_couplers_ARPROT;
  wire xbar_to_m00_couplers_ARREADY;
  wire xbar_to_m00_couplers_ARVALID;
  wire [31:0]xbar_to_m00_couplers_AWADDR;
  wire [2:0]xbar_to_m00_couplers_AWPROT;
  wire xbar_to_m00_couplers_AWREADY;
  wire xbar_to_m00_couplers_AWVALID;
  wire xbar_to_m00_couplers_BREADY;
  wire [1:0]xbar_to_m00_couplers_BRESP;
  wire xbar_to_m00_couplers_BVALID;
  wire [31:0]xbar_to_m00_couplers_RDATA;
  wire xbar_to_m00_couplers_RREADY;
  wire [1:0]xbar_to_m00_couplers_RRESP;
  wire xbar_to_m00_couplers_RVALID;
  wire [31:0]xbar_to_m00_couplers_WDATA;
  wire xbar_to_m00_couplers_WREADY;
  wire [3:0]xbar_to_m00_couplers_WSTRB;
  wire xbar_to_m00_couplers_WVALID;
  wire [63:32]xbar_to_m01_couplers_ARADDR;
  wire [5:3]xbar_to_m01_couplers_ARPROT;
  wire xbar_to_m01_couplers_ARREADY;
  wire xbar_to_m01_couplers_ARVALID;
  wire [63:32]xbar_to_m01_couplers_AWADDR;
  wire [5:3]xbar_to_m01_couplers_AWPROT;
  wire xbar_to_m01_couplers_AWREADY;
  wire xbar_to_m01_couplers_AWVALID;
  wire xbar_to_m01_couplers_BREADY;
  wire [1:0]xbar_to_m01_couplers_BRESP;
  wire xbar_to_m01_couplers_BVALID;
  wire [31:0]xbar_to_m01_couplers_RDATA;
  wire xbar_to_m01_couplers_RREADY;
  wire [1:0]xbar_to_m01_couplers_RRESP;
  wire xbar_to_m01_couplers_RVALID;
  wire [63:32]xbar_to_m01_couplers_WDATA;
  wire xbar_to_m01_couplers_WREADY;
  wire [7:4]xbar_to_m01_couplers_WSTRB;
  wire xbar_to_m01_couplers_WVALID;
  wire [95:64]xbar_to_m02_couplers_ARADDR;
  wire [8:6]xbar_to_m02_couplers_ARPROT;
  wire xbar_to_m02_couplers_ARREADY;
  wire xbar_to_m02_couplers_ARVALID;
  wire [95:64]xbar_to_m02_couplers_AWADDR;
  wire [8:6]xbar_to_m02_couplers_AWPROT;
  wire xbar_to_m02_couplers_AWREADY;
  wire xbar_to_m02_couplers_AWVALID;
  wire xbar_to_m02_couplers_BREADY;
  wire [1:0]xbar_to_m02_couplers_BRESP;
  wire xbar_to_m02_couplers_BVALID;
  wire [31:0]xbar_to_m02_couplers_RDATA;
  wire xbar_to_m02_couplers_RREADY;
  wire [1:0]xbar_to_m02_couplers_RRESP;
  wire xbar_to_m02_couplers_RVALID;
  wire [95:64]xbar_to_m02_couplers_WDATA;
  wire xbar_to_m02_couplers_WREADY;
  wire [11:8]xbar_to_m02_couplers_WSTRB;
  wire xbar_to_m02_couplers_WVALID;
  wire [127:96]xbar_to_m03_couplers_ARADDR;
  wire [11:9]xbar_to_m03_couplers_ARPROT;
  wire xbar_to_m03_couplers_ARREADY;
  wire xbar_to_m03_couplers_ARVALID;
  wire [127:96]xbar_to_m03_couplers_AWADDR;
  wire [11:9]xbar_to_m03_couplers_AWPROT;
  wire xbar_to_m03_couplers_AWREADY;
  wire xbar_to_m03_couplers_AWVALID;
  wire xbar_to_m03_couplers_BREADY;
  wire [1:0]xbar_to_m03_couplers_BRESP;
  wire xbar_to_m03_couplers_BVALID;
  wire [31:0]xbar_to_m03_couplers_RDATA;
  wire xbar_to_m03_couplers_RREADY;
  wire [1:0]xbar_to_m03_couplers_RRESP;
  wire xbar_to_m03_couplers_RVALID;
  wire [127:96]xbar_to_m03_couplers_WDATA;
  wire xbar_to_m03_couplers_WREADY;
  wire [15:12]xbar_to_m03_couplers_WSTRB;
  wire xbar_to_m03_couplers_WVALID;
  wire [159:128]xbar_to_m04_couplers_ARADDR;
  wire [14:12]xbar_to_m04_couplers_ARPROT;
  wire xbar_to_m04_couplers_ARREADY;
  wire xbar_to_m04_couplers_ARVALID;
  wire [159:128]xbar_to_m04_couplers_AWADDR;
  wire [14:12]xbar_to_m04_couplers_AWPROT;
  wire xbar_to_m04_couplers_AWREADY;
  wire xbar_to_m04_couplers_AWVALID;
  wire xbar_to_m04_couplers_BREADY;
  wire [1:0]xbar_to_m04_couplers_BRESP;
  wire xbar_to_m04_couplers_BVALID;
  wire [31:0]xbar_to_m04_couplers_RDATA;
  wire xbar_to_m04_couplers_RREADY;
  wire [1:0]xbar_to_m04_couplers_RRESP;
  wire xbar_to_m04_couplers_RVALID;
  wire [159:128]xbar_to_m04_couplers_WDATA;
  wire xbar_to_m04_couplers_WREADY;
  wire [19:16]xbar_to_m04_couplers_WSTRB;
  wire xbar_to_m04_couplers_WVALID;
  wire [255:224]xbar_to_m07_couplers_ARADDR;
  wire [23:21]xbar_to_m07_couplers_ARPROT;
  wire xbar_to_m07_couplers_ARREADY;
  wire xbar_to_m07_couplers_ARVALID;
  wire [255:224]xbar_to_m07_couplers_AWADDR;
  wire [23:21]xbar_to_m07_couplers_AWPROT;
  wire xbar_to_m07_couplers_AWREADY;
  wire xbar_to_m07_couplers_AWVALID;
  wire xbar_to_m07_couplers_BREADY;
  wire [1:0]xbar_to_m07_couplers_BRESP;
  wire xbar_to_m07_couplers_BVALID;
  wire [31:0]xbar_to_m07_couplers_RDATA;
  wire xbar_to_m07_couplers_RREADY;
  wire [1:0]xbar_to_m07_couplers_RRESP;
  wire xbar_to_m07_couplers_RVALID;
  wire [255:224]xbar_to_m07_couplers_WDATA;
  wire xbar_to_m07_couplers_WREADY;
  wire [31:28]xbar_to_m07_couplers_WSTRB;
  wire xbar_to_m07_couplers_WVALID;
  wire [287:256]xbar_to_m08_couplers_ARADDR;
  wire [26:24]xbar_to_m08_couplers_ARPROT;
  wire xbar_to_m08_couplers_ARREADY;
  wire xbar_to_m08_couplers_ARVALID;
  wire [287:256]xbar_to_m08_couplers_AWADDR;
  wire [26:24]xbar_to_m08_couplers_AWPROT;
  wire xbar_to_m08_couplers_AWREADY;
  wire xbar_to_m08_couplers_AWVALID;
  wire xbar_to_m08_couplers_BREADY;
  wire [1:0]xbar_to_m08_couplers_BRESP;
  wire xbar_to_m08_couplers_BVALID;
  wire [31:0]xbar_to_m08_couplers_RDATA;
  wire xbar_to_m08_couplers_RREADY;
  wire [1:0]xbar_to_m08_couplers_RRESP;
  wire xbar_to_m08_couplers_RVALID;
  wire [287:256]xbar_to_m08_couplers_WDATA;
  wire xbar_to_m08_couplers_WREADY;
  wire [35:32]xbar_to_m08_couplers_WSTRB;
  wire xbar_to_m08_couplers_WVALID;
  wire [17:15]NLW_xbar_m_axi_arprot_UNCONNECTED;
  wire [17:15]NLW_xbar_m_axi_awprot_UNCONNECTED;

  assign M05_AXI_araddr[31] = \<const0> ;
  assign M05_AXI_araddr[30] = \<const0> ;
  assign M05_AXI_araddr[29] = \<const0> ;
  assign M05_AXI_araddr[28] = \<const0> ;
  assign M05_AXI_araddr[27] = \<const0> ;
  assign M05_AXI_araddr[26] = \<const0> ;
  assign M05_AXI_araddr[25] = \<const0> ;
  assign M05_AXI_araddr[24] = \<const0> ;
  assign M05_AXI_araddr[23] = \<const0> ;
  assign M05_AXI_araddr[22] = \<const0> ;
  assign M05_AXI_araddr[21] = \<const0> ;
  assign M05_AXI_araddr[20] = \<const0> ;
  assign M05_AXI_araddr[19] = \<const0> ;
  assign M05_AXI_araddr[18] = \<const0> ;
  assign M05_AXI_araddr[17] = \<const0> ;
  assign M05_AXI_araddr[16] = \<const0> ;
  assign M05_AXI_araddr[15] = \<const0> ;
  assign M05_AXI_araddr[14] = \<const0> ;
  assign M05_AXI_araddr[13] = \<const0> ;
  assign M05_AXI_araddr[12] = \<const0> ;
  assign M05_AXI_araddr[11:0] = \^M05_AXI_araddr [11:0];
  assign M05_AXI_awaddr[31] = \<const0> ;
  assign M05_AXI_awaddr[30] = \<const0> ;
  assign M05_AXI_awaddr[29] = \<const0> ;
  assign M05_AXI_awaddr[28] = \<const0> ;
  assign M05_AXI_awaddr[27] = \<const0> ;
  assign M05_AXI_awaddr[26] = \<const0> ;
  assign M05_AXI_awaddr[25] = \<const0> ;
  assign M05_AXI_awaddr[24] = \<const0> ;
  assign M05_AXI_awaddr[23] = \<const0> ;
  assign M05_AXI_awaddr[22] = \<const0> ;
  assign M05_AXI_awaddr[21] = \<const0> ;
  assign M05_AXI_awaddr[20] = \<const0> ;
  assign M05_AXI_awaddr[19] = \<const0> ;
  assign M05_AXI_awaddr[18] = \<const0> ;
  assign M05_AXI_awaddr[17] = \<const0> ;
  assign M05_AXI_awaddr[16] = \<const0> ;
  assign M05_AXI_awaddr[15] = \<const0> ;
  assign M05_AXI_awaddr[14] = \<const0> ;
  assign M05_AXI_awaddr[13] = \<const0> ;
  assign M05_AXI_awaddr[12] = \<const0> ;
  assign M05_AXI_awaddr[11:0] = \^M05_AXI_awaddr [11:0];
  GND GND
       (.G(\<const0> ));
  pfm_dynamic_m00_couplers_imp_39WDH8 m00_couplers
       (.ACLK(ACLK),
        .ARESETN(ARESETN),
        .M00_ACLK(M00_ACLK),
        .M00_ARESETN(M00_ARESETN),
        .M00_AXI_araddr(M00_AXI_araddr),
        .M00_AXI_arprot(M00_AXI_arprot),
        .M00_AXI_arready(M00_AXI_arready),
        .M00_AXI_arvalid(M00_AXI_arvalid),
        .M00_AXI_awaddr(M00_AXI_awaddr),
        .M00_AXI_awprot(M00_AXI_awprot),
        .M00_AXI_awready(M00_AXI_awready),
        .M00_AXI_awvalid(M00_AXI_awvalid),
        .M00_AXI_bready(M00_AXI_bready),
        .M00_AXI_bresp(M00_AXI_bresp),
        .M00_AXI_bvalid(M00_AXI_bvalid),
        .M00_AXI_rdata(M00_AXI_rdata),
        .M00_AXI_rready(M00_AXI_rready),
        .M00_AXI_rresp(M00_AXI_rresp),
        .M00_AXI_rvalid(M00_AXI_rvalid),
        .M00_AXI_wdata(M00_AXI_wdata),
        .M00_AXI_wready(M00_AXI_wready),
        .M00_AXI_wstrb(M00_AXI_wstrb),
        .M00_AXI_wvalid(M00_AXI_wvalid),
        .m_axi_araddr(xbar_to_m00_couplers_ARADDR[11:0]),
        .m_axi_arprot(xbar_to_m00_couplers_ARPROT),
        .m_axi_arvalid(xbar_to_m00_couplers_ARVALID),
        .m_axi_awaddr(xbar_to_m00_couplers_AWADDR[11:0]),
        .m_axi_awprot(xbar_to_m00_couplers_AWPROT),
        .m_axi_awvalid(xbar_to_m00_couplers_AWVALID),
        .m_axi_bready(xbar_to_m00_couplers_BREADY),
        .m_axi_rready(xbar_to_m00_couplers_RREADY),
        .m_axi_wdata(xbar_to_m00_couplers_WDATA),
        .m_axi_wstrb(xbar_to_m00_couplers_WSTRB),
        .m_axi_wvalid(xbar_to_m00_couplers_WVALID),
        .s_axi_arready(xbar_to_m00_couplers_ARREADY),
        .s_axi_awready(xbar_to_m00_couplers_AWREADY),
        .s_axi_bresp(xbar_to_m00_couplers_BRESP),
        .s_axi_bvalid(xbar_to_m00_couplers_BVALID),
        .s_axi_rdata(xbar_to_m00_couplers_RDATA),
        .s_axi_rresp(xbar_to_m00_couplers_RRESP),
        .s_axi_rvalid(xbar_to_m00_couplers_RVALID),
        .s_axi_wready(xbar_to_m00_couplers_WREADY));
  pfm_dynamic_m01_couplers_imp_1538EJM m01_couplers
       (.ACLK(ACLK),
        .ARESETN(ARESETN),
        .M00_ACLK(M00_ACLK),
        .M00_ARESETN(M00_ARESETN),
        .M01_AXI_araddr(M01_AXI_araddr),
        .M01_AXI_arprot(M01_AXI_arprot),
        .M01_AXI_arready(M01_AXI_arready),
        .M01_AXI_arvalid(M01_AXI_arvalid),
        .M01_AXI_awaddr(M01_AXI_awaddr),
        .M01_AXI_awprot(M01_AXI_awprot),
        .M01_AXI_awready(M01_AXI_awready),
        .M01_AXI_awvalid(M01_AXI_awvalid),
        .M01_AXI_bready(M01_AXI_bready),
        .M01_AXI_bresp(M01_AXI_bresp),
        .M01_AXI_bvalid(M01_AXI_bvalid),
        .M01_AXI_rdata(M01_AXI_rdata),
        .M01_AXI_rready(M01_AXI_rready),
        .M01_AXI_rresp(M01_AXI_rresp),
        .M01_AXI_rvalid(M01_AXI_rvalid),
        .M01_AXI_wdata(M01_AXI_wdata),
        .M01_AXI_wready(M01_AXI_wready),
        .M01_AXI_wstrb(M01_AXI_wstrb),
        .M01_AXI_wvalid(M01_AXI_wvalid),
        .m_axi_araddr(xbar_to_m01_couplers_ARADDR[43:32]),
        .m_axi_arprot(xbar_to_m01_couplers_ARPROT),
        .m_axi_arvalid(xbar_to_m01_couplers_ARVALID),
        .m_axi_awaddr(xbar_to_m01_couplers_AWADDR[43:32]),
        .m_axi_awprot(xbar_to_m01_couplers_AWPROT),
        .m_axi_awvalid(xbar_to_m01_couplers_AWVALID),
        .m_axi_bready(xbar_to_m01_couplers_BREADY),
        .m_axi_rready(xbar_to_m01_couplers_RREADY),
        .m_axi_wdata(xbar_to_m01_couplers_WDATA),
        .m_axi_wstrb(xbar_to_m01_couplers_WSTRB),
        .m_axi_wvalid(xbar_to_m01_couplers_WVALID),
        .s_axi_arready(xbar_to_m01_couplers_ARREADY),
        .s_axi_awready(xbar_to_m01_couplers_AWREADY),
        .s_axi_bresp(xbar_to_m01_couplers_BRESP),
        .s_axi_bvalid(xbar_to_m01_couplers_BVALID),
        .s_axi_rdata(xbar_to_m01_couplers_RDATA),
        .s_axi_rresp(xbar_to_m01_couplers_RRESP),
        .s_axi_rvalid(xbar_to_m01_couplers_RVALID),
        .s_axi_wready(xbar_to_m01_couplers_WREADY));
  pfm_dynamic_m02_couplers_imp_1UBOH8H m02_couplers
       (.ACLK(ACLK),
        .ARESETN(ARESETN),
        .M00_ACLK(M00_ACLK),
        .M00_ARESETN(M00_ARESETN),
        .M02_AXI_araddr(M02_AXI_araddr),
        .M02_AXI_arprot(M02_AXI_arprot),
        .M02_AXI_arready(M02_AXI_arready),
        .M02_AXI_arvalid(M02_AXI_arvalid),
        .M02_AXI_awaddr(M02_AXI_awaddr),
        .M02_AXI_awprot(M02_AXI_awprot),
        .M02_AXI_awready(M02_AXI_awready),
        .M02_AXI_awvalid(M02_AXI_awvalid),
        .M02_AXI_bready(M02_AXI_bready),
        .M02_AXI_bresp(M02_AXI_bresp),
        .M02_AXI_bvalid(M02_AXI_bvalid),
        .M02_AXI_rdata(M02_AXI_rdata),
        .M02_AXI_rready(M02_AXI_rready),
        .M02_AXI_rresp(M02_AXI_rresp),
        .M02_AXI_rvalid(M02_AXI_rvalid),
        .M02_AXI_wdata(M02_AXI_wdata),
        .M02_AXI_wready(M02_AXI_wready),
        .M02_AXI_wstrb(M02_AXI_wstrb),
        .M02_AXI_wvalid(M02_AXI_wvalid),
        .m_axi_araddr(xbar_to_m02_couplers_ARADDR[75:64]),
        .m_axi_arprot(xbar_to_m02_couplers_ARPROT),
        .m_axi_arvalid(xbar_to_m02_couplers_ARVALID),
        .m_axi_awaddr(xbar_to_m02_couplers_AWADDR[75:64]),
        .m_axi_awprot(xbar_to_m02_couplers_AWPROT),
        .m_axi_awvalid(xbar_to_m02_couplers_AWVALID),
        .m_axi_bready(xbar_to_m02_couplers_BREADY),
        .m_axi_rready(xbar_to_m02_couplers_RREADY),
        .m_axi_wdata(xbar_to_m02_couplers_WDATA),
        .m_axi_wstrb(xbar_to_m02_couplers_WSTRB),
        .m_axi_wvalid(xbar_to_m02_couplers_WVALID),
        .s_axi_arready(xbar_to_m02_couplers_ARREADY),
        .s_axi_awready(xbar_to_m02_couplers_AWREADY),
        .s_axi_bresp(xbar_to_m02_couplers_BRESP),
        .s_axi_bvalid(xbar_to_m02_couplers_BVALID),
        .s_axi_rdata(xbar_to_m02_couplers_RDATA),
        .s_axi_rresp(xbar_to_m02_couplers_RRESP),
        .s_axi_rvalid(xbar_to_m02_couplers_RVALID),
        .s_axi_wready(xbar_to_m02_couplers_WREADY));
  pfm_dynamic_m03_couplers_imp_VAZ3RZ m03_couplers
       (.ACLK(ACLK),
        .ARESETN(ARESETN),
        .M00_ACLK(M00_ACLK),
        .M00_ARESETN(M00_ARESETN),
        .M03_AXI_araddr(M03_AXI_araddr),
        .M03_AXI_arprot(M03_AXI_arprot),
        .M03_AXI_arready(M03_AXI_arready),
        .M03_AXI_arvalid(M03_AXI_arvalid),
        .M03_AXI_awaddr(M03_AXI_awaddr),
        .M03_AXI_awprot(M03_AXI_awprot),
        .M03_AXI_awready(M03_AXI_awready),
        .M03_AXI_awvalid(M03_AXI_awvalid),
        .M03_AXI_bready(M03_AXI_bready),
        .M03_AXI_bresp(M03_AXI_bresp),
        .M03_AXI_bvalid(M03_AXI_bvalid),
        .M03_AXI_rdata(M03_AXI_rdata),
        .M03_AXI_rready(M03_AXI_rready),
        .M03_AXI_rresp(M03_AXI_rresp),
        .M03_AXI_rvalid(M03_AXI_rvalid),
        .M03_AXI_wdata(M03_AXI_wdata),
        .M03_AXI_wready(M03_AXI_wready),
        .M03_AXI_wstrb(M03_AXI_wstrb),
        .M03_AXI_wvalid(M03_AXI_wvalid),
        .m_axi_araddr(xbar_to_m03_couplers_ARADDR[107:96]),
        .m_axi_arprot(xbar_to_m03_couplers_ARPROT),
        .m_axi_arvalid(xbar_to_m03_couplers_ARVALID),
        .m_axi_awaddr(xbar_to_m03_couplers_AWADDR[107:96]),
        .m_axi_awprot(xbar_to_m03_couplers_AWPROT),
        .m_axi_awvalid(xbar_to_m03_couplers_AWVALID),
        .m_axi_bready(xbar_to_m03_couplers_BREADY),
        .m_axi_rready(xbar_to_m03_couplers_RREADY),
        .m_axi_wdata(xbar_to_m03_couplers_WDATA),
        .m_axi_wstrb(xbar_to_m03_couplers_WSTRB),
        .m_axi_wvalid(xbar_to_m03_couplers_WVALID),
        .s_axi_arready(xbar_to_m03_couplers_ARREADY),
        .s_axi_awready(xbar_to_m03_couplers_AWREADY),
        .s_axi_bresp(xbar_to_m03_couplers_BRESP),
        .s_axi_bvalid(xbar_to_m03_couplers_BVALID),
        .s_axi_rdata(xbar_to_m03_couplers_RDATA),
        .s_axi_rresp(xbar_to_m03_couplers_RRESP),
        .s_axi_rvalid(xbar_to_m03_couplers_RVALID),
        .s_axi_wready(xbar_to_m03_couplers_WREADY));
  pfm_dynamic_m04_couplers_imp_6ZRSSN m04_couplers
       (.ACLK(ACLK),
        .ARESETN(ARESETN),
        .M04_ACLK(M04_ACLK),
        .M04_ARESETN(M04_ARESETN),
        .M04_AXI_araddr(M04_AXI_araddr),
        .M04_AXI_arready(M04_AXI_arready),
        .M04_AXI_arvalid(M04_AXI_arvalid),
        .M04_AXI_awaddr(M04_AXI_awaddr),
        .M04_AXI_awready(M04_AXI_awready),
        .M04_AXI_awvalid(M04_AXI_awvalid),
        .M04_AXI_bready(M04_AXI_bready),
        .M04_AXI_bresp(M04_AXI_bresp),
        .M04_AXI_bvalid(M04_AXI_bvalid),
        .M04_AXI_rdata(M04_AXI_rdata),
        .M04_AXI_rready(M04_AXI_rready),
        .M04_AXI_rresp(M04_AXI_rresp),
        .M04_AXI_rvalid(M04_AXI_rvalid),
        .M04_AXI_wdata(M04_AXI_wdata),
        .M04_AXI_wready(M04_AXI_wready),
        .M04_AXI_wstrb(M04_AXI_wstrb),
        .M04_AXI_wvalid(M04_AXI_wvalid),
        .m_axi_araddr(xbar_to_m04_couplers_ARADDR[139:128]),
        .m_axi_arprot(xbar_to_m04_couplers_ARPROT),
        .m_axi_arvalid(xbar_to_m04_couplers_ARVALID),
        .m_axi_awaddr(xbar_to_m04_couplers_AWADDR[139:128]),
        .m_axi_awprot(xbar_to_m04_couplers_AWPROT),
        .m_axi_awvalid(xbar_to_m04_couplers_AWVALID),
        .m_axi_bready(xbar_to_m04_couplers_BREADY),
        .m_axi_rready(xbar_to_m04_couplers_RREADY),
        .m_axi_wdata(xbar_to_m04_couplers_WDATA),
        .m_axi_wstrb(xbar_to_m04_couplers_WSTRB),
        .m_axi_wvalid(xbar_to_m04_couplers_WVALID),
        .s_axi_arready(xbar_to_m04_couplers_ARREADY),
        .s_axi_awready(xbar_to_m04_couplers_AWREADY),
        .s_axi_bresp(xbar_to_m04_couplers_BRESP),
        .s_axi_bvalid(xbar_to_m04_couplers_BVALID),
        .s_axi_rdata(xbar_to_m04_couplers_RDATA),
        .s_axi_rresp(xbar_to_m04_couplers_RRESP),
        .s_axi_rvalid(xbar_to_m04_couplers_RVALID),
        .s_axi_wready(xbar_to_m04_couplers_WREADY));
  pfm_dynamic_m07_couplers_imp_R8JF50 m07_couplers
       (.ACLK(ACLK),
        .ARESETN(ARESETN),
        .M00_ACLK(M00_ACLK),
        .M00_ARESETN(M00_ARESETN),
        .M07_AXI_araddr(M07_AXI_araddr),
        .M07_AXI_arprot(M07_AXI_arprot),
        .M07_AXI_arready(M07_AXI_arready),
        .M07_AXI_arvalid(M07_AXI_arvalid),
        .M07_AXI_awaddr(M07_AXI_awaddr),
        .M07_AXI_awprot(M07_AXI_awprot),
        .M07_AXI_awready(M07_AXI_awready),
        .M07_AXI_awvalid(M07_AXI_awvalid),
        .M07_AXI_bready(M07_AXI_bready),
        .M07_AXI_bresp(M07_AXI_bresp),
        .M07_AXI_bvalid(M07_AXI_bvalid),
        .M07_AXI_rdata(M07_AXI_rdata),
        .M07_AXI_rready(M07_AXI_rready),
        .M07_AXI_rresp(M07_AXI_rresp),
        .M07_AXI_rvalid(M07_AXI_rvalid),
        .M07_AXI_wdata(M07_AXI_wdata),
        .M07_AXI_wready(M07_AXI_wready),
        .M07_AXI_wstrb(M07_AXI_wstrb),
        .M07_AXI_wvalid(M07_AXI_wvalid),
        .m_axi_araddr(xbar_to_m07_couplers_ARADDR[235:224]),
        .m_axi_arprot(xbar_to_m07_couplers_ARPROT),
        .m_axi_arvalid(xbar_to_m07_couplers_ARVALID),
        .m_axi_awaddr(xbar_to_m07_couplers_AWADDR[235:224]),
        .m_axi_awprot(xbar_to_m07_couplers_AWPROT),
        .m_axi_awvalid(xbar_to_m07_couplers_AWVALID),
        .m_axi_bready(xbar_to_m07_couplers_BREADY),
        .m_axi_rready(xbar_to_m07_couplers_RREADY),
        .m_axi_wdata(xbar_to_m07_couplers_WDATA),
        .m_axi_wstrb(xbar_to_m07_couplers_WSTRB),
        .m_axi_wvalid(xbar_to_m07_couplers_WVALID),
        .s_axi_arready(xbar_to_m07_couplers_ARREADY),
        .s_axi_awready(xbar_to_m07_couplers_AWREADY),
        .s_axi_bresp(xbar_to_m07_couplers_BRESP),
        .s_axi_bvalid(xbar_to_m07_couplers_BVALID),
        .s_axi_rdata(xbar_to_m07_couplers_RDATA),
        .s_axi_rresp(xbar_to_m07_couplers_RRESP),
        .s_axi_rvalid(xbar_to_m07_couplers_RVALID),
        .s_axi_wready(xbar_to_m07_couplers_WREADY));
  pfm_dynamic_m08_couplers_imp_CTYQMI m08_couplers
       (.ACLK(ACLK),
        .ARESETN(ARESETN),
        .M00_ACLK(M00_ACLK),
        .M00_ARESETN(M00_ARESETN),
        .M08_AXI_araddr(M08_AXI_araddr),
        .M08_AXI_arprot(M08_AXI_arprot),
        .M08_AXI_arready(M08_AXI_arready),
        .M08_AXI_arvalid(M08_AXI_arvalid),
        .M08_AXI_awaddr(M08_AXI_awaddr),
        .M08_AXI_awprot(M08_AXI_awprot),
        .M08_AXI_awready(M08_AXI_awready),
        .M08_AXI_awvalid(M08_AXI_awvalid),
        .M08_AXI_bready(M08_AXI_bready),
        .M08_AXI_bresp(M08_AXI_bresp),
        .M08_AXI_bvalid(M08_AXI_bvalid),
        .M08_AXI_rdata(M08_AXI_rdata),
        .M08_AXI_rready(M08_AXI_rready),
        .M08_AXI_rresp(M08_AXI_rresp),
        .M08_AXI_rvalid(M08_AXI_rvalid),
        .M08_AXI_wdata(M08_AXI_wdata),
        .M08_AXI_wready(M08_AXI_wready),
        .M08_AXI_wstrb(M08_AXI_wstrb),
        .M08_AXI_wvalid(M08_AXI_wvalid),
        .m_axi_araddr(xbar_to_m08_couplers_ARADDR[267:256]),
        .m_axi_arprot(xbar_to_m08_couplers_ARPROT),
        .m_axi_arvalid(xbar_to_m08_couplers_ARVALID),
        .m_axi_awaddr(xbar_to_m08_couplers_AWADDR[267:256]),
        .m_axi_awprot(xbar_to_m08_couplers_AWPROT),
        .m_axi_awvalid(xbar_to_m08_couplers_AWVALID),
        .m_axi_bready(xbar_to_m08_couplers_BREADY),
        .m_axi_rready(xbar_to_m08_couplers_RREADY),
        .m_axi_wdata(xbar_to_m08_couplers_WDATA),
        .m_axi_wstrb(xbar_to_m08_couplers_WSTRB),
        .m_axi_wvalid(xbar_to_m08_couplers_WVALID),
        .s_axi_arready(xbar_to_m08_couplers_ARREADY),
        .s_axi_awready(xbar_to_m08_couplers_AWREADY),
        .s_axi_bresp(xbar_to_m08_couplers_BRESP),
        .s_axi_bvalid(xbar_to_m08_couplers_BVALID),
        .s_axi_rdata(xbar_to_m08_couplers_RDATA),
        .s_axi_rresp(xbar_to_m08_couplers_RRESP),
        .s_axi_rvalid(xbar_to_m08_couplers_RVALID),
        .s_axi_wready(xbar_to_m08_couplers_WREADY));
  (* X_CORE_INFO = "axi_crossbar_v2_1_25_axi_crossbar,Vivado 2021.1" *) 
  pfm_dynamic_xbar_0 xbar
       (.aclk(ACLK),
        .aresetn(ARESETN),
        .m_axi_araddr({xbar_to_m08_couplers_ARADDR,xbar_to_m07_couplers_ARADDR,M06_AXI_araddr,xbar_n_803,xbar_n_804,xbar_n_805,xbar_n_806,xbar_n_807,xbar_n_808,xbar_n_809,xbar_n_810,xbar_n_811,xbar_n_812,xbar_n_813,xbar_n_814,xbar_n_815,xbar_n_816,xbar_n_817,xbar_n_818,xbar_n_819,xbar_n_820,xbar_n_821,xbar_n_822,\^M05_AXI_araddr ,xbar_to_m04_couplers_ARADDR,xbar_to_m03_couplers_ARADDR,xbar_to_m02_couplers_ARADDR,xbar_to_m01_couplers_ARADDR,xbar_to_m00_couplers_ARADDR}),
        .m_axi_arprot({xbar_to_m08_couplers_ARPROT,xbar_to_m07_couplers_ARPROT,M06_AXI_arprot,NLW_xbar_m_axi_arprot_UNCONNECTED[17:15],xbar_to_m04_couplers_ARPROT,xbar_to_m03_couplers_ARPROT,xbar_to_m02_couplers_ARPROT,xbar_to_m01_couplers_ARPROT,xbar_to_m00_couplers_ARPROT}),
        .m_axi_arready({xbar_to_m08_couplers_ARREADY,xbar_to_m07_couplers_ARREADY,M06_AXI_arready,M05_AXI_arready,xbar_to_m04_couplers_ARREADY,xbar_to_m03_couplers_ARREADY,xbar_to_m02_couplers_ARREADY,xbar_to_m01_couplers_ARREADY,xbar_to_m00_couplers_ARREADY}),
        .m_axi_arvalid({xbar_to_m08_couplers_ARVALID,xbar_to_m07_couplers_ARVALID,M06_AXI_arvalid,M05_AXI_arvalid,xbar_to_m04_couplers_ARVALID,xbar_to_m03_couplers_ARVALID,xbar_to_m02_couplers_ARVALID,xbar_to_m01_couplers_ARVALID,xbar_to_m00_couplers_ARVALID}),
        .m_axi_awaddr({xbar_to_m08_couplers_AWADDR,xbar_to_m07_couplers_AWADDR,M06_AXI_awaddr,xbar_n_137,xbar_n_138,xbar_n_139,xbar_n_140,xbar_n_141,xbar_n_142,xbar_n_143,xbar_n_144,xbar_n_145,xbar_n_146,xbar_n_147,xbar_n_148,xbar_n_149,xbar_n_150,xbar_n_151,xbar_n_152,xbar_n_153,xbar_n_154,xbar_n_155,xbar_n_156,\^M05_AXI_awaddr ,xbar_to_m04_couplers_AWADDR,xbar_to_m03_couplers_AWADDR,xbar_to_m02_couplers_AWADDR,xbar_to_m01_couplers_AWADDR,xbar_to_m00_couplers_AWADDR}),
        .m_axi_awprot({xbar_to_m08_couplers_AWPROT,xbar_to_m07_couplers_AWPROT,M06_AXI_awprot,NLW_xbar_m_axi_awprot_UNCONNECTED[17:15],xbar_to_m04_couplers_AWPROT,xbar_to_m03_couplers_AWPROT,xbar_to_m02_couplers_AWPROT,xbar_to_m01_couplers_AWPROT,xbar_to_m00_couplers_AWPROT}),
        .m_axi_awready({xbar_to_m08_couplers_AWREADY,xbar_to_m07_couplers_AWREADY,M06_AXI_awready,M05_AXI_awready,xbar_to_m04_couplers_AWREADY,xbar_to_m03_couplers_AWREADY,xbar_to_m02_couplers_AWREADY,xbar_to_m01_couplers_AWREADY,xbar_to_m00_couplers_AWREADY}),
        .m_axi_awvalid({xbar_to_m08_couplers_AWVALID,xbar_to_m07_couplers_AWVALID,M06_AXI_awvalid,M05_AXI_awvalid,xbar_to_m04_couplers_AWVALID,xbar_to_m03_couplers_AWVALID,xbar_to_m02_couplers_AWVALID,xbar_to_m01_couplers_AWVALID,xbar_to_m00_couplers_AWVALID}),
        .m_axi_bready({xbar_to_m08_couplers_BREADY,xbar_to_m07_couplers_BREADY,M06_AXI_bready,M05_AXI_bready,xbar_to_m04_couplers_BREADY,xbar_to_m03_couplers_BREADY,xbar_to_m02_couplers_BREADY,xbar_to_m01_couplers_BREADY,xbar_to_m00_couplers_BREADY}),
        .m_axi_bresp({xbar_to_m08_couplers_BRESP,xbar_to_m07_couplers_BRESP,M06_AXI_bresp,M05_AXI_bresp,xbar_to_m04_couplers_BRESP,xbar_to_m03_couplers_BRESP,xbar_to_m02_couplers_BRESP,xbar_to_m01_couplers_BRESP,xbar_to_m00_couplers_BRESP}),
        .m_axi_bvalid({xbar_to_m08_couplers_BVALID,xbar_to_m07_couplers_BVALID,M06_AXI_bvalid,M05_AXI_bvalid,xbar_to_m04_couplers_BVALID,xbar_to_m03_couplers_BVALID,xbar_to_m02_couplers_BVALID,xbar_to_m01_couplers_BVALID,xbar_to_m00_couplers_BVALID}),
        .m_axi_rdata({xbar_to_m08_couplers_RDATA,xbar_to_m07_couplers_RDATA,M06_AXI_rdata,M05_AXI_rdata,xbar_to_m04_couplers_RDATA,xbar_to_m03_couplers_RDATA,xbar_to_m02_couplers_RDATA,xbar_to_m01_couplers_RDATA,xbar_to_m00_couplers_RDATA}),
        .m_axi_rready({xbar_to_m08_couplers_RREADY,xbar_to_m07_couplers_RREADY,M06_AXI_rready,M05_AXI_rready,xbar_to_m04_couplers_RREADY,xbar_to_m03_couplers_RREADY,xbar_to_m02_couplers_RREADY,xbar_to_m01_couplers_RREADY,xbar_to_m00_couplers_RREADY}),
        .m_axi_rresp({xbar_to_m08_couplers_RRESP,xbar_to_m07_couplers_RRESP,M06_AXI_rresp,M05_AXI_rresp,xbar_to_m04_couplers_RRESP,xbar_to_m03_couplers_RRESP,xbar_to_m02_couplers_RRESP,xbar_to_m01_couplers_RRESP,xbar_to_m00_couplers_RRESP}),
        .m_axi_rvalid({xbar_to_m08_couplers_RVALID,xbar_to_m07_couplers_RVALID,M06_AXI_rvalid,M05_AXI_rvalid,xbar_to_m04_couplers_RVALID,xbar_to_m03_couplers_RVALID,xbar_to_m02_couplers_RVALID,xbar_to_m01_couplers_RVALID,xbar_to_m00_couplers_RVALID}),
        .m_axi_wdata({xbar_to_m08_couplers_WDATA,xbar_to_m07_couplers_WDATA,M06_AXI_wdata,M05_AXI_wdata,xbar_to_m04_couplers_WDATA,xbar_to_m03_couplers_WDATA,xbar_to_m02_couplers_WDATA,xbar_to_m01_couplers_WDATA,xbar_to_m00_couplers_WDATA}),
        .m_axi_wready({xbar_to_m08_couplers_WREADY,xbar_to_m07_couplers_WREADY,M06_AXI_wready,M05_AXI_wready,xbar_to_m04_couplers_WREADY,xbar_to_m03_couplers_WREADY,xbar_to_m02_couplers_WREADY,xbar_to_m01_couplers_WREADY,xbar_to_m00_couplers_WREADY}),
        .m_axi_wstrb({xbar_to_m08_couplers_WSTRB,xbar_to_m07_couplers_WSTRB,M06_AXI_wstrb,M05_AXI_wstrb,xbar_to_m04_couplers_WSTRB,xbar_to_m03_couplers_WSTRB,xbar_to_m02_couplers_WSTRB,xbar_to_m01_couplers_WSTRB,xbar_to_m00_couplers_WSTRB}),
        .m_axi_wvalid({xbar_to_m08_couplers_WVALID,xbar_to_m07_couplers_WVALID,M06_AXI_wvalid,M05_AXI_wvalid,xbar_to_m04_couplers_WVALID,xbar_to_m03_couplers_WVALID,xbar_to_m02_couplers_WVALID,xbar_to_m01_couplers_WVALID,xbar_to_m00_couplers_WVALID}),
        .s_axi_araddr(S00_AXI_araddr),
        .s_axi_arprot(S00_AXI_arprot),
        .s_axi_arready(S00_AXI_arready),
        .s_axi_arvalid(S00_AXI_arvalid),
        .s_axi_awaddr(S00_AXI_awaddr),
        .s_axi_awprot(S00_AXI_awprot),
        .s_axi_awready(S00_AXI_awready),
        .s_axi_awvalid(S00_AXI_awvalid),
        .s_axi_bready(S00_AXI_bready),
        .s_axi_bresp(S00_AXI_bresp),
        .s_axi_bvalid(S00_AXI_bvalid),
        .s_axi_rdata(S00_AXI_rdata),
        .s_axi_rready(S00_AXI_rready),
        .s_axi_rresp(S00_AXI_rresp),
        .s_axi_rvalid(S00_AXI_rvalid),
        .s_axi_wdata(S00_AXI_wdata),
        .s_axi_wready(S00_AXI_wready),
        .s_axi_wstrb(S00_AXI_wstrb),
        .s_axi_wvalid(S00_AXI_wvalid));
endmodule

(* X_CORE_INFO = "aximm_master,Vivado 2020.2.2" *) 
module pfm_dynamic_aximm_master_0_0
   (m_awaddr,
    m_awlen,
    m_awsize,
    m_awburst,
    m_awlock,
    m_awcache,
    m_awprot,
    m_awregion,
    m_awqos,
    m_awvalid,
    m_awready,
    m_wdata,
    m_wstrb,
    m_wlast,
    m_wvalid,
    m_wready,
    m_bresp,
    m_buser,
    m_bvalid,
    m_bready,
    m_araddr,
    m_arlen,
    m_arsize,
    m_arburst,
    m_arlock,
    m_arcache,
    m_arprot,
    m_arregion,
    m_arqos,
    m_arvalid,
    m_arready,
    m_rdata,
    m_rresp,
    m_rlast,
    m_rvalid,
    m_rready,
    preserve_aclk);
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

(* X_CORE_INFO = "bd_002e,Vivado 2020.2.2" *) 
module pfm_dynamic_debug_hub_0
   (clk,
    S_BSCAN_bscanid_en,
    S_BSCAN_capture,
    S_BSCAN_drck,
    S_BSCAN_reset,
    S_BSCAN_runtest,
    S_BSCAN_sel,
    S_BSCAN_shift,
    S_BSCAN_tck,
    S_BSCAN_tdi,
    S_BSCAN_tdo,
    S_BSCAN_tms,
    S_BSCAN_update);
  input clk;
  input S_BSCAN_bscanid_en;
  input S_BSCAN_capture;
  input S_BSCAN_drck;
  input S_BSCAN_reset;
  input S_BSCAN_runtest;
  input S_BSCAN_sel;
  input S_BSCAN_shift;
  input S_BSCAN_tck;
  input S_BSCAN_tdi;
  output S_BSCAN_tdo;
  input S_BSCAN_tms;
  input S_BSCAN_update;


endmodule

(* X_CORE_INFO = "ila,Vivado 2020.2.2" *) 
module pfm_dynamic_dummy_ila_0
   (clk,
    probe0);
  input clk;
  input [0:0]probe0;


endmodule

(* ORIG_REF_NAME = "m00_couplers_imp_39WDH8" *) 
module pfm_dynamic_m00_couplers_imp_39WDH8
   (s_axi_awready,
    s_axi_wready,
    s_axi_bresp,
    s_axi_bvalid,
    s_axi_arready,
    s_axi_rdata,
    s_axi_rresp,
    s_axi_rvalid,
    M00_AXI_awaddr,
    M00_AXI_awprot,
    M00_AXI_awvalid,
    M00_AXI_wdata,
    M00_AXI_wstrb,
    M00_AXI_wvalid,
    M00_AXI_bready,
    M00_AXI_araddr,
    M00_AXI_arprot,
    M00_AXI_arvalid,
    M00_AXI_rready,
    ACLK,
    ARESETN,
    m_axi_awaddr,
    m_axi_awprot,
    m_axi_awvalid,
    m_axi_wdata,
    m_axi_wstrb,
    m_axi_wvalid,
    m_axi_bready,
    m_axi_araddr,
    m_axi_arprot,
    m_axi_arvalid,
    m_axi_rready,
    M00_ACLK,
    M00_ARESETN,
    M00_AXI_awready,
    M00_AXI_wready,
    M00_AXI_bresp,
    M00_AXI_bvalid,
    M00_AXI_arready,
    M00_AXI_rdata,
    M00_AXI_rresp,
    M00_AXI_rvalid);
  output s_axi_awready;
  output s_axi_wready;
  output [1:0]s_axi_bresp;
  output s_axi_bvalid;
  output s_axi_arready;
  output [31:0]s_axi_rdata;
  output [1:0]s_axi_rresp;
  output s_axi_rvalid;
  output [11:0]M00_AXI_awaddr;
  output [2:0]M00_AXI_awprot;
  output M00_AXI_awvalid;
  output [31:0]M00_AXI_wdata;
  output [3:0]M00_AXI_wstrb;
  output M00_AXI_wvalid;
  output M00_AXI_bready;
  output [11:0]M00_AXI_araddr;
  output [2:0]M00_AXI_arprot;
  output M00_AXI_arvalid;
  output M00_AXI_rready;
  input ACLK;
  input ARESETN;
  input [11:0]m_axi_awaddr;
  input [2:0]m_axi_awprot;
  input [0:0]m_axi_awvalid;
  input [31:0]m_axi_wdata;
  input [3:0]m_axi_wstrb;
  input [0:0]m_axi_wvalid;
  input [0:0]m_axi_bready;
  input [11:0]m_axi_araddr;
  input [2:0]m_axi_arprot;
  input [0:0]m_axi_arvalid;
  input [0:0]m_axi_rready;
  input M00_ACLK;
  input M00_ARESETN;
  input M00_AXI_awready;
  input M00_AXI_wready;
  input [1:0]M00_AXI_bresp;
  input M00_AXI_bvalid;
  input M00_AXI_arready;
  input [31:0]M00_AXI_rdata;
  input [1:0]M00_AXI_rresp;
  input M00_AXI_rvalid;

  wire ACLK;
  wire ARESETN;
  wire M00_ACLK;
  wire M00_ARESETN;
  wire [11:0]M00_AXI_araddr;
  wire [2:0]M00_AXI_arprot;
  wire M00_AXI_arready;
  wire M00_AXI_arvalid;
  wire [11:0]M00_AXI_awaddr;
  wire [2:0]M00_AXI_awprot;
  wire M00_AXI_awready;
  wire M00_AXI_awvalid;
  wire M00_AXI_bready;
  wire [1:0]M00_AXI_bresp;
  wire M00_AXI_bvalid;
  wire [31:0]M00_AXI_rdata;
  wire M00_AXI_rready;
  wire [1:0]M00_AXI_rresp;
  wire M00_AXI_rvalid;
  wire [31:0]M00_AXI_wdata;
  wire M00_AXI_wready;
  wire [3:0]M00_AXI_wstrb;
  wire M00_AXI_wvalid;
  wire [11:0]m_axi_araddr;
  wire [2:0]m_axi_arprot;
  wire [0:0]m_axi_arvalid;
  wire [11:0]m_axi_awaddr;
  wire [2:0]m_axi_awprot;
  wire [0:0]m_axi_awvalid;
  wire [0:0]m_axi_bready;
  wire [0:0]m_axi_rready;
  wire [31:0]m_axi_wdata;
  wire [3:0]m_axi_wstrb;
  wire [0:0]m_axi_wvalid;
  wire s_axi_arready;
  wire s_axi_awready;
  wire [1:0]s_axi_bresp;
  wire s_axi_bvalid;
  wire [31:0]s_axi_rdata;
  wire [1:0]s_axi_rresp;
  wire s_axi_rvalid;
  wire s_axi_wready;

  (* X_CORE_INFO = "axi_clock_converter_v2_1_23_axi_clock_converter,Vivado 2021.1" *) 
  pfm_dynamic_auto_cc_3 auto_cc
       (.m_axi_aclk(M00_ACLK),
        .m_axi_araddr(M00_AXI_araddr),
        .m_axi_aresetn(M00_ARESETN),
        .m_axi_arprot(M00_AXI_arprot),
        .m_axi_arready(M00_AXI_arready),
        .m_axi_arvalid(M00_AXI_arvalid),
        .m_axi_awaddr(M00_AXI_awaddr),
        .m_axi_awprot(M00_AXI_awprot),
        .m_axi_awready(M00_AXI_awready),
        .m_axi_awvalid(M00_AXI_awvalid),
        .m_axi_bready(M00_AXI_bready),
        .m_axi_bresp(M00_AXI_bresp),
        .m_axi_bvalid(M00_AXI_bvalid),
        .m_axi_rdata(M00_AXI_rdata),
        .m_axi_rready(M00_AXI_rready),
        .m_axi_rresp(M00_AXI_rresp),
        .m_axi_rvalid(M00_AXI_rvalid),
        .m_axi_wdata(M00_AXI_wdata),
        .m_axi_wready(M00_AXI_wready),
        .m_axi_wstrb(M00_AXI_wstrb),
        .m_axi_wvalid(M00_AXI_wvalid),
        .s_axi_aclk(ACLK),
        .s_axi_araddr(m_axi_araddr),
        .s_axi_aresetn(ARESETN),
        .s_axi_arprot(m_axi_arprot),
        .s_axi_arready(s_axi_arready),
        .s_axi_arvalid(m_axi_arvalid),
        .s_axi_awaddr(m_axi_awaddr),
        .s_axi_awprot(m_axi_awprot),
        .s_axi_awready(s_axi_awready),
        .s_axi_awvalid(m_axi_awvalid),
        .s_axi_bready(m_axi_bready),
        .s_axi_bresp(s_axi_bresp),
        .s_axi_bvalid(s_axi_bvalid),
        .s_axi_rdata(s_axi_rdata),
        .s_axi_rready(m_axi_rready),
        .s_axi_rresp(s_axi_rresp),
        .s_axi_rvalid(s_axi_rvalid),
        .s_axi_wdata(m_axi_wdata),
        .s_axi_wready(s_axi_wready),
        .s_axi_wstrb(m_axi_wstrb),
        .s_axi_wvalid(m_axi_wvalid));
endmodule

(* ORIG_REF_NAME = "m00_couplers_imp_R2G0XH" *) 
module pfm_dynamic_m00_couplers_imp_R2G0XH
   (s_axi_awready,
    s_axi_wready,
    s_axi_bresp,
    s_axi_bvalid,
    s_axi_arready,
    s_axi_rdata,
    s_axi_rresp,
    s_axi_rvalid,
    M00_AXI_awaddr,
    M00_AXI_awprot,
    M00_AXI_awvalid,
    M00_AXI_wdata,
    M00_AXI_wstrb,
    M00_AXI_wvalid,
    M00_AXI_bready,
    M00_AXI_araddr,
    M00_AXI_arprot,
    M00_AXI_arvalid,
    M00_AXI_rready,
    ACLK,
    ARESETN,
    m_axi_awaddr,
    m_axi_awprot,
    m_axi_awvalid,
    m_axi_wdata,
    m_axi_wstrb,
    m_axi_wvalid,
    m_axi_bready,
    m_axi_araddr,
    m_axi_arprot,
    m_axi_arvalid,
    m_axi_rready,
    M02_ACLK,
    M02_ARESETN,
    M00_AXI_awready,
    M00_AXI_wready,
    M00_AXI_bresp,
    M00_AXI_bvalid,
    M00_AXI_arready,
    M00_AXI_rdata,
    M00_AXI_rresp,
    M00_AXI_rvalid);
  output s_axi_awready;
  output s_axi_wready;
  output [1:0]s_axi_bresp;
  output s_axi_bvalid;
  output s_axi_arready;
  output [31:0]s_axi_rdata;
  output [1:0]s_axi_rresp;
  output s_axi_rvalid;
  output [31:0]M00_AXI_awaddr;
  output [2:0]M00_AXI_awprot;
  output M00_AXI_awvalid;
  output [31:0]M00_AXI_wdata;
  output [3:0]M00_AXI_wstrb;
  output M00_AXI_wvalid;
  output M00_AXI_bready;
  output [31:0]M00_AXI_araddr;
  output [2:0]M00_AXI_arprot;
  output M00_AXI_arvalid;
  output M00_AXI_rready;
  input ACLK;
  input ARESETN;
  input [31:0]m_axi_awaddr;
  input [2:0]m_axi_awprot;
  input [0:0]m_axi_awvalid;
  input [31:0]m_axi_wdata;
  input [3:0]m_axi_wstrb;
  input [0:0]m_axi_wvalid;
  input [0:0]m_axi_bready;
  input [31:0]m_axi_araddr;
  input [2:0]m_axi_arprot;
  input [0:0]m_axi_arvalid;
  input [0:0]m_axi_rready;
  input M02_ACLK;
  input M02_ARESETN;
  input M00_AXI_awready;
  input M00_AXI_wready;
  input [1:0]M00_AXI_bresp;
  input M00_AXI_bvalid;
  input M00_AXI_arready;
  input [31:0]M00_AXI_rdata;
  input [1:0]M00_AXI_rresp;
  input M00_AXI_rvalid;

  wire ACLK;
  wire ARESETN;
  wire [31:0]M00_AXI_araddr;
  wire [2:0]M00_AXI_arprot;
  wire M00_AXI_arready;
  wire M00_AXI_arvalid;
  wire [31:0]M00_AXI_awaddr;
  wire [2:0]M00_AXI_awprot;
  wire M00_AXI_awready;
  wire M00_AXI_awvalid;
  wire M00_AXI_bready;
  wire [1:0]M00_AXI_bresp;
  wire M00_AXI_bvalid;
  wire [31:0]M00_AXI_rdata;
  wire M00_AXI_rready;
  wire [1:0]M00_AXI_rresp;
  wire M00_AXI_rvalid;
  wire [31:0]M00_AXI_wdata;
  wire M00_AXI_wready;
  wire [3:0]M00_AXI_wstrb;
  wire M00_AXI_wvalid;
  wire M02_ACLK;
  wire M02_ARESETN;
  wire [31:0]m_axi_araddr;
  wire [2:0]m_axi_arprot;
  wire [0:0]m_axi_arvalid;
  wire [31:0]m_axi_awaddr;
  wire [2:0]m_axi_awprot;
  wire [0:0]m_axi_awvalid;
  wire [0:0]m_axi_bready;
  wire [0:0]m_axi_rready;
  wire [31:0]m_axi_wdata;
  wire [3:0]m_axi_wstrb;
  wire [0:0]m_axi_wvalid;
  wire s_axi_arready;
  wire s_axi_awready;
  wire [1:0]s_axi_bresp;
  wire s_axi_bvalid;
  wire [31:0]s_axi_rdata;
  wire [1:0]s_axi_rresp;
  wire s_axi_rvalid;
  wire s_axi_wready;

  (* X_CORE_INFO = "axi_clock_converter_v2_1_23_axi_clock_converter,Vivado 2021.1" *) 
  pfm_dynamic_auto_cc_0 auto_cc
       (.m_axi_aclk(M02_ACLK),
        .m_axi_araddr(M00_AXI_araddr),
        .m_axi_aresetn(M02_ARESETN),
        .m_axi_arprot(M00_AXI_arprot),
        .m_axi_arready(M00_AXI_arready),
        .m_axi_arvalid(M00_AXI_arvalid),
        .m_axi_awaddr(M00_AXI_awaddr),
        .m_axi_awprot(M00_AXI_awprot),
        .m_axi_awready(M00_AXI_awready),
        .m_axi_awvalid(M00_AXI_awvalid),
        .m_axi_bready(M00_AXI_bready),
        .m_axi_bresp(M00_AXI_bresp),
        .m_axi_bvalid(M00_AXI_bvalid),
        .m_axi_rdata(M00_AXI_rdata),
        .m_axi_rready(M00_AXI_rready),
        .m_axi_rresp(M00_AXI_rresp),
        .m_axi_rvalid(M00_AXI_rvalid),
        .m_axi_wdata(M00_AXI_wdata),
        .m_axi_wready(M00_AXI_wready),
        .m_axi_wstrb(M00_AXI_wstrb),
        .m_axi_wvalid(M00_AXI_wvalid),
        .s_axi_aclk(ACLK),
        .s_axi_araddr(m_axi_araddr),
        .s_axi_aresetn(ARESETN),
        .s_axi_arprot(m_axi_arprot),
        .s_axi_arready(s_axi_arready),
        .s_axi_arvalid(m_axi_arvalid),
        .s_axi_awaddr(m_axi_awaddr),
        .s_axi_awprot(m_axi_awprot),
        .s_axi_awready(s_axi_awready),
        .s_axi_awvalid(m_axi_awvalid),
        .s_axi_bready(m_axi_bready),
        .s_axi_bresp(s_axi_bresp),
        .s_axi_bvalid(s_axi_bvalid),
        .s_axi_rdata(s_axi_rdata),
        .s_axi_rready(m_axi_rready),
        .s_axi_rresp(s_axi_rresp),
        .s_axi_rvalid(s_axi_rvalid),
        .s_axi_wdata(m_axi_wdata),
        .s_axi_wready(s_axi_wready),
        .s_axi_wstrb(m_axi_wstrb),
        .s_axi_wvalid(m_axi_wvalid));
endmodule

(* ORIG_REF_NAME = "m01_couplers_imp_1538EJM" *) 
module pfm_dynamic_m01_couplers_imp_1538EJM
   (s_axi_awready,
    s_axi_wready,
    s_axi_bresp,
    s_axi_bvalid,
    s_axi_arready,
    s_axi_rdata,
    s_axi_rresp,
    s_axi_rvalid,
    M01_AXI_awaddr,
    M01_AXI_awprot,
    M01_AXI_awvalid,
    M01_AXI_wdata,
    M01_AXI_wstrb,
    M01_AXI_wvalid,
    M01_AXI_bready,
    M01_AXI_araddr,
    M01_AXI_arprot,
    M01_AXI_arvalid,
    M01_AXI_rready,
    ACLK,
    ARESETN,
    m_axi_awaddr,
    m_axi_awprot,
    m_axi_awvalid,
    m_axi_wdata,
    m_axi_wstrb,
    m_axi_wvalid,
    m_axi_bready,
    m_axi_araddr,
    m_axi_arprot,
    m_axi_arvalid,
    m_axi_rready,
    M00_ACLK,
    M00_ARESETN,
    M01_AXI_awready,
    M01_AXI_wready,
    M01_AXI_bresp,
    M01_AXI_bvalid,
    M01_AXI_arready,
    M01_AXI_rdata,
    M01_AXI_rresp,
    M01_AXI_rvalid);
  output s_axi_awready;
  output s_axi_wready;
  output [1:0]s_axi_bresp;
  output s_axi_bvalid;
  output s_axi_arready;
  output [31:0]s_axi_rdata;
  output [1:0]s_axi_rresp;
  output s_axi_rvalid;
  output [11:0]M01_AXI_awaddr;
  output [2:0]M01_AXI_awprot;
  output M01_AXI_awvalid;
  output [31:0]M01_AXI_wdata;
  output [3:0]M01_AXI_wstrb;
  output M01_AXI_wvalid;
  output M01_AXI_bready;
  output [11:0]M01_AXI_araddr;
  output [2:0]M01_AXI_arprot;
  output M01_AXI_arvalid;
  output M01_AXI_rready;
  input ACLK;
  input ARESETN;
  input [11:0]m_axi_awaddr;
  input [2:0]m_axi_awprot;
  input [0:0]m_axi_awvalid;
  input [31:0]m_axi_wdata;
  input [3:0]m_axi_wstrb;
  input [0:0]m_axi_wvalid;
  input [0:0]m_axi_bready;
  input [11:0]m_axi_araddr;
  input [2:0]m_axi_arprot;
  input [0:0]m_axi_arvalid;
  input [0:0]m_axi_rready;
  input M00_ACLK;
  input M00_ARESETN;
  input M01_AXI_awready;
  input M01_AXI_wready;
  input [1:0]M01_AXI_bresp;
  input M01_AXI_bvalid;
  input M01_AXI_arready;
  input [31:0]M01_AXI_rdata;
  input [1:0]M01_AXI_rresp;
  input M01_AXI_rvalid;

  wire ACLK;
  wire ARESETN;
  wire M00_ACLK;
  wire M00_ARESETN;
  wire [11:0]M01_AXI_araddr;
  wire [2:0]M01_AXI_arprot;
  wire M01_AXI_arready;
  wire M01_AXI_arvalid;
  wire [11:0]M01_AXI_awaddr;
  wire [2:0]M01_AXI_awprot;
  wire M01_AXI_awready;
  wire M01_AXI_awvalid;
  wire M01_AXI_bready;
  wire [1:0]M01_AXI_bresp;
  wire M01_AXI_bvalid;
  wire [31:0]M01_AXI_rdata;
  wire M01_AXI_rready;
  wire [1:0]M01_AXI_rresp;
  wire M01_AXI_rvalid;
  wire [31:0]M01_AXI_wdata;
  wire M01_AXI_wready;
  wire [3:0]M01_AXI_wstrb;
  wire M01_AXI_wvalid;
  wire [11:0]m_axi_araddr;
  wire [2:0]m_axi_arprot;
  wire [0:0]m_axi_arvalid;
  wire [11:0]m_axi_awaddr;
  wire [2:0]m_axi_awprot;
  wire [0:0]m_axi_awvalid;
  wire [0:0]m_axi_bready;
  wire [0:0]m_axi_rready;
  wire [31:0]m_axi_wdata;
  wire [3:0]m_axi_wstrb;
  wire [0:0]m_axi_wvalid;
  wire s_axi_arready;
  wire s_axi_awready;
  wire [1:0]s_axi_bresp;
  wire s_axi_bvalid;
  wire [31:0]s_axi_rdata;
  wire [1:0]s_axi_rresp;
  wire s_axi_rvalid;
  wire s_axi_wready;

  (* X_CORE_INFO = "axi_clock_converter_v2_1_23_axi_clock_converter,Vivado 2021.1" *) 
  pfm_dynamic_auto_cc_4 auto_cc
       (.m_axi_aclk(M00_ACLK),
        .m_axi_araddr(M01_AXI_araddr),
        .m_axi_aresetn(M00_ARESETN),
        .m_axi_arprot(M01_AXI_arprot),
        .m_axi_arready(M01_AXI_arready),
        .m_axi_arvalid(M01_AXI_arvalid),
        .m_axi_awaddr(M01_AXI_awaddr),
        .m_axi_awprot(M01_AXI_awprot),
        .m_axi_awready(M01_AXI_awready),
        .m_axi_awvalid(M01_AXI_awvalid),
        .m_axi_bready(M01_AXI_bready),
        .m_axi_bresp(M01_AXI_bresp),
        .m_axi_bvalid(M01_AXI_bvalid),
        .m_axi_rdata(M01_AXI_rdata),
        .m_axi_rready(M01_AXI_rready),
        .m_axi_rresp(M01_AXI_rresp),
        .m_axi_rvalid(M01_AXI_rvalid),
        .m_axi_wdata(M01_AXI_wdata),
        .m_axi_wready(M01_AXI_wready),
        .m_axi_wstrb(M01_AXI_wstrb),
        .m_axi_wvalid(M01_AXI_wvalid),
        .s_axi_aclk(ACLK),
        .s_axi_araddr(m_axi_araddr),
        .s_axi_aresetn(ARESETN),
        .s_axi_arprot(m_axi_arprot),
        .s_axi_arready(s_axi_arready),
        .s_axi_arvalid(m_axi_arvalid),
        .s_axi_awaddr(m_axi_awaddr),
        .s_axi_awprot(m_axi_awprot),
        .s_axi_awready(s_axi_awready),
        .s_axi_awvalid(m_axi_awvalid),
        .s_axi_bready(m_axi_bready),
        .s_axi_bresp(s_axi_bresp),
        .s_axi_bvalid(s_axi_bvalid),
        .s_axi_rdata(s_axi_rdata),
        .s_axi_rready(m_axi_rready),
        .s_axi_rresp(s_axi_rresp),
        .s_axi_rvalid(s_axi_rvalid),
        .s_axi_wdata(m_axi_wdata),
        .s_axi_wready(s_axi_wready),
        .s_axi_wstrb(m_axi_wstrb),
        .s_axi_wvalid(m_axi_wvalid));
endmodule

(* ORIG_REF_NAME = "m01_couplers_imp_1YKJPRF" *) 
module pfm_dynamic_m01_couplers_imp_1YKJPRF
   (S_AXI_awready,
    S_AXI_wready,
    S_AXI_bresp,
    S_AXI_bvalid,
    S_AXI_arready,
    S_AXI_rdata,
    S_AXI_rresp,
    S_AXI_rvalid,
    M01_AXI_awaddr,
    M01_AXI_awvalid,
    M01_AXI_wdata,
    M01_AXI_wstrb,
    M01_AXI_wvalid,
    M01_AXI_bready,
    M01_AXI_araddr,
    M01_AXI_arvalid,
    M01_AXI_rready,
    ACLK,
    ARESETN,
    S_AXI_awaddr,
    S_AXI_awprot,
    S_AXI_awvalid,
    S_AXI_wdata,
    S_AXI_wstrb,
    S_AXI_wvalid,
    S_AXI_bready,
    S_AXI_araddr,
    S_AXI_arprot,
    S_AXI_arvalid,
    S_AXI_rready,
    M02_ACLK,
    M02_ARESETN,
    M01_AXI_awready,
    M01_AXI_wready,
    M01_AXI_bresp,
    M01_AXI_bvalid,
    M01_AXI_arready,
    M01_AXI_rdata,
    M01_AXI_rresp,
    M01_AXI_rvalid);
  output S_AXI_awready;
  output S_AXI_wready;
  output [1:0]S_AXI_bresp;
  output S_AXI_bvalid;
  output S_AXI_arready;
  output [31:0]S_AXI_rdata;
  output [1:0]S_AXI_rresp;
  output S_AXI_rvalid;
  output [12:0]M01_AXI_awaddr;
  output M01_AXI_awvalid;
  output [31:0]M01_AXI_wdata;
  output [3:0]M01_AXI_wstrb;
  output M01_AXI_wvalid;
  output M01_AXI_bready;
  output [12:0]M01_AXI_araddr;
  output M01_AXI_arvalid;
  output M01_AXI_rready;
  input ACLK;
  input ARESETN;
  input [12:0]S_AXI_awaddr;
  input [2:0]S_AXI_awprot;
  input S_AXI_awvalid;
  input [31:0]S_AXI_wdata;
  input [3:0]S_AXI_wstrb;
  input S_AXI_wvalid;
  input S_AXI_bready;
  input [12:0]S_AXI_araddr;
  input [2:0]S_AXI_arprot;
  input S_AXI_arvalid;
  input S_AXI_rready;
  input M02_ACLK;
  input M02_ARESETN;
  input M01_AXI_awready;
  input M01_AXI_wready;
  input [1:0]M01_AXI_bresp;
  input M01_AXI_bvalid;
  input M01_AXI_arready;
  input [31:0]M01_AXI_rdata;
  input [1:0]M01_AXI_rresp;
  input M01_AXI_rvalid;

  wire ACLK;
  wire ARESETN;
  wire [12:0]M01_AXI_araddr;
  wire M01_AXI_arready;
  wire M01_AXI_arvalid;
  wire [12:0]M01_AXI_awaddr;
  wire M01_AXI_awready;
  wire M01_AXI_awvalid;
  wire M01_AXI_bready;
  wire [1:0]M01_AXI_bresp;
  wire M01_AXI_bvalid;
  wire [31:0]M01_AXI_rdata;
  wire M01_AXI_rready;
  wire [1:0]M01_AXI_rresp;
  wire M01_AXI_rvalid;
  wire [31:0]M01_AXI_wdata;
  wire M01_AXI_wready;
  wire [3:0]M01_AXI_wstrb;
  wire M01_AXI_wvalid;
  wire M02_ACLK;
  wire M02_ARESETN;
  wire [12:0]S_AXI_araddr;
  wire [2:0]S_AXI_arprot;
  wire S_AXI_arready;
  wire S_AXI_arvalid;
  wire [12:0]S_AXI_awaddr;
  wire [2:0]S_AXI_awprot;
  wire S_AXI_awready;
  wire S_AXI_awvalid;
  wire S_AXI_bready;
  wire [1:0]S_AXI_bresp;
  wire S_AXI_bvalid;
  wire [31:0]S_AXI_rdata;
  wire S_AXI_rready;
  wire [1:0]S_AXI_rresp;
  wire S_AXI_rvalid;
  wire [31:0]S_AXI_wdata;
  wire S_AXI_wready;
  wire [3:0]S_AXI_wstrb;
  wire S_AXI_wvalid;
  wire [12:0]auto_cc_to_m01_regslice_ARADDR;
  wire [2:0]auto_cc_to_m01_regslice_ARPROT;
  wire auto_cc_to_m01_regslice_ARREADY;
  wire auto_cc_to_m01_regslice_ARVALID;
  wire [12:0]auto_cc_to_m01_regslice_AWADDR;
  wire [2:0]auto_cc_to_m01_regslice_AWPROT;
  wire auto_cc_to_m01_regslice_AWREADY;
  wire auto_cc_to_m01_regslice_AWVALID;
  wire auto_cc_to_m01_regslice_BREADY;
  wire [1:0]auto_cc_to_m01_regslice_BRESP;
  wire auto_cc_to_m01_regslice_BVALID;
  wire [31:0]auto_cc_to_m01_regslice_RDATA;
  wire auto_cc_to_m01_regslice_RREADY;
  wire [1:0]auto_cc_to_m01_regslice_RRESP;
  wire auto_cc_to_m01_regslice_RVALID;
  wire [31:0]auto_cc_to_m01_regslice_WDATA;
  wire auto_cc_to_m01_regslice_WREADY;
  wire [3:0]auto_cc_to_m01_regslice_WSTRB;
  wire auto_cc_to_m01_regslice_WVALID;
  wire [2:0]NLW_m01_regslice_m_axi_arprot_UNCONNECTED;
  wire [2:0]NLW_m01_regslice_m_axi_awprot_UNCONNECTED;

  (* X_CORE_INFO = "axi_clock_converter_v2_1_23_axi_clock_converter,Vivado 2021.1" *) 
  pfm_dynamic_auto_cc_1 auto_cc
       (.m_axi_aclk(M02_ACLK),
        .m_axi_araddr(auto_cc_to_m01_regslice_ARADDR),
        .m_axi_aresetn(M02_ARESETN),
        .m_axi_arprot(auto_cc_to_m01_regslice_ARPROT),
        .m_axi_arready(auto_cc_to_m01_regslice_ARREADY),
        .m_axi_arvalid(auto_cc_to_m01_regslice_ARVALID),
        .m_axi_awaddr(auto_cc_to_m01_regslice_AWADDR),
        .m_axi_awprot(auto_cc_to_m01_regslice_AWPROT),
        .m_axi_awready(auto_cc_to_m01_regslice_AWREADY),
        .m_axi_awvalid(auto_cc_to_m01_regslice_AWVALID),
        .m_axi_bready(auto_cc_to_m01_regslice_BREADY),
        .m_axi_bresp(auto_cc_to_m01_regslice_BRESP),
        .m_axi_bvalid(auto_cc_to_m01_regslice_BVALID),
        .m_axi_rdata(auto_cc_to_m01_regslice_RDATA),
        .m_axi_rready(auto_cc_to_m01_regslice_RREADY),
        .m_axi_rresp(auto_cc_to_m01_regslice_RRESP),
        .m_axi_rvalid(auto_cc_to_m01_regslice_RVALID),
        .m_axi_wdata(auto_cc_to_m01_regslice_WDATA),
        .m_axi_wready(auto_cc_to_m01_regslice_WREADY),
        .m_axi_wstrb(auto_cc_to_m01_regslice_WSTRB),
        .m_axi_wvalid(auto_cc_to_m01_regslice_WVALID),
        .s_axi_aclk(ACLK),
        .s_axi_araddr(S_AXI_araddr),
        .s_axi_aresetn(ARESETN),
        .s_axi_arprot(S_AXI_arprot),
        .s_axi_arready(S_AXI_arready),
        .s_axi_arvalid(S_AXI_arvalid),
        .s_axi_awaddr(S_AXI_awaddr),
        .s_axi_awprot(S_AXI_awprot),
        .s_axi_awready(S_AXI_awready),
        .s_axi_awvalid(S_AXI_awvalid),
        .s_axi_bready(S_AXI_bready),
        .s_axi_bresp(S_AXI_bresp),
        .s_axi_bvalid(S_AXI_bvalid),
        .s_axi_rdata(S_AXI_rdata),
        .s_axi_rready(S_AXI_rready),
        .s_axi_rresp(S_AXI_rresp),
        .s_axi_rvalid(S_AXI_rvalid),
        .s_axi_wdata(S_AXI_wdata),
        .s_axi_wready(S_AXI_wready),
        .s_axi_wstrb(S_AXI_wstrb),
        .s_axi_wvalid(S_AXI_wvalid));
  (* X_CORE_INFO = "axi_register_slice_v2_1_24_axi_register_slice,Vivado 2021.1" *) 
  pfm_dynamic_m01_regslice_0 m01_regslice
       (.aclk(M02_ACLK),
        .aresetn(M02_ARESETN),
        .m_axi_araddr(M01_AXI_araddr),
        .m_axi_arprot(NLW_m01_regslice_m_axi_arprot_UNCONNECTED[2:0]),
        .m_axi_arready(M01_AXI_arready),
        .m_axi_arvalid(M01_AXI_arvalid),
        .m_axi_awaddr(M01_AXI_awaddr),
        .m_axi_awprot(NLW_m01_regslice_m_axi_awprot_UNCONNECTED[2:0]),
        .m_axi_awready(M01_AXI_awready),
        .m_axi_awvalid(M01_AXI_awvalid),
        .m_axi_bready(M01_AXI_bready),
        .m_axi_bresp(M01_AXI_bresp),
        .m_axi_bvalid(M01_AXI_bvalid),
        .m_axi_rdata(M01_AXI_rdata),
        .m_axi_rready(M01_AXI_rready),
        .m_axi_rresp(M01_AXI_rresp),
        .m_axi_rvalid(M01_AXI_rvalid),
        .m_axi_wdata(M01_AXI_wdata),
        .m_axi_wready(M01_AXI_wready),
        .m_axi_wstrb(M01_AXI_wstrb),
        .m_axi_wvalid(M01_AXI_wvalid),
        .s_axi_araddr(auto_cc_to_m01_regslice_ARADDR),
        .s_axi_arprot(auto_cc_to_m01_regslice_ARPROT),
        .s_axi_arready(auto_cc_to_m01_regslice_ARREADY),
        .s_axi_arvalid(auto_cc_to_m01_regslice_ARVALID),
        .s_axi_awaddr(auto_cc_to_m01_regslice_AWADDR),
        .s_axi_awprot(auto_cc_to_m01_regslice_AWPROT),
        .s_axi_awready(auto_cc_to_m01_regslice_AWREADY),
        .s_axi_awvalid(auto_cc_to_m01_regslice_AWVALID),
        .s_axi_bready(auto_cc_to_m01_regslice_BREADY),
        .s_axi_bresp(auto_cc_to_m01_regslice_BRESP),
        .s_axi_bvalid(auto_cc_to_m01_regslice_BVALID),
        .s_axi_rdata(auto_cc_to_m01_regslice_RDATA),
        .s_axi_rready(auto_cc_to_m01_regslice_RREADY),
        .s_axi_rresp(auto_cc_to_m01_regslice_RRESP),
        .s_axi_rvalid(auto_cc_to_m01_regslice_RVALID),
        .s_axi_wdata(auto_cc_to_m01_regslice_WDATA),
        .s_axi_wready(auto_cc_to_m01_regslice_WREADY),
        .s_axi_wstrb(auto_cc_to_m01_regslice_WSTRB),
        .s_axi_wvalid(auto_cc_to_m01_regslice_WVALID));
endmodule

(* X_CORE_INFO = "axi_register_slice_v2_1_24_axi_register_slice,Vivado 2021.1" *) 
module pfm_dynamic_m01_regslice_0
   (aclk,
    aresetn,
    s_axi_awaddr,
    s_axi_awprot,
    s_axi_awvalid,
    s_axi_awready,
    s_axi_wdata,
    s_axi_wstrb,
    s_axi_wvalid,
    s_axi_wready,
    s_axi_bresp,
    s_axi_bvalid,
    s_axi_bready,
    s_axi_araddr,
    s_axi_arprot,
    s_axi_arvalid,
    s_axi_arready,
    s_axi_rdata,
    s_axi_rresp,
    s_axi_rvalid,
    s_axi_rready,
    m_axi_awaddr,
    m_axi_awprot,
    m_axi_awvalid,
    m_axi_awready,
    m_axi_wdata,
    m_axi_wstrb,
    m_axi_wvalid,
    m_axi_wready,
    m_axi_bresp,
    m_axi_bvalid,
    m_axi_bready,
    m_axi_araddr,
    m_axi_arprot,
    m_axi_arvalid,
    m_axi_arready,
    m_axi_rdata,
    m_axi_rresp,
    m_axi_rvalid,
    m_axi_rready);
  input aclk;
  input aresetn;
  input [12:0]s_axi_awaddr;
  input [2:0]s_axi_awprot;
  input s_axi_awvalid;
  output s_axi_awready;
  input [31:0]s_axi_wdata;
  input [3:0]s_axi_wstrb;
  input s_axi_wvalid;
  output s_axi_wready;
  output [1:0]s_axi_bresp;
  output s_axi_bvalid;
  input s_axi_bready;
  input [12:0]s_axi_araddr;
  input [2:0]s_axi_arprot;
  input s_axi_arvalid;
  output s_axi_arready;
  output [31:0]s_axi_rdata;
  output [1:0]s_axi_rresp;
  output s_axi_rvalid;
  input s_axi_rready;
  output [12:0]m_axi_awaddr;
  output [2:0]m_axi_awprot;
  output m_axi_awvalid;
  input m_axi_awready;
  output [31:0]m_axi_wdata;
  output [3:0]m_axi_wstrb;
  output m_axi_wvalid;
  input m_axi_wready;
  input [1:0]m_axi_bresp;
  input m_axi_bvalid;
  output m_axi_bready;
  output [12:0]m_axi_araddr;
  output [2:0]m_axi_arprot;
  output m_axi_arvalid;
  input m_axi_arready;
  input [31:0]m_axi_rdata;
  input [1:0]m_axi_rresp;
  input m_axi_rvalid;
  output m_axi_rready;


endmodule

(* ORIG_REF_NAME = "m02_couplers_imp_10ZDWAW" *) 
module pfm_dynamic_m02_couplers_imp_10ZDWAW
   (S_AXI_awready,
    S_AXI_wready,
    S_AXI_bresp,
    S_AXI_bvalid,
    S_AXI_arready,
    S_AXI_rdata,
    S_AXI_rresp,
    S_AXI_rvalid,
    M02_AXI_awaddr,
    M02_AXI_awvalid,
    M02_AXI_wdata,
    M02_AXI_wstrb,
    M02_AXI_wvalid,
    M02_AXI_bready,
    M02_AXI_araddr,
    M02_AXI_arvalid,
    M02_AXI_rready,
    ACLK,
    ARESETN,
    S_AXI_awaddr,
    S_AXI_awprot,
    S_AXI_awvalid,
    S_AXI_wdata,
    S_AXI_wstrb,
    S_AXI_wvalid,
    S_AXI_bready,
    S_AXI_araddr,
    S_AXI_arprot,
    S_AXI_arvalid,
    S_AXI_rready,
    M02_ACLK,
    M02_ARESETN,
    M02_AXI_awready,
    M02_AXI_wready,
    M02_AXI_bresp,
    M02_AXI_bvalid,
    M02_AXI_arready,
    M02_AXI_rdata,
    M02_AXI_rresp,
    M02_AXI_rvalid);
  output S_AXI_awready;
  output S_AXI_wready;
  output [1:0]S_AXI_bresp;
  output S_AXI_bvalid;
  output S_AXI_arready;
  output [31:0]S_AXI_rdata;
  output [1:0]S_AXI_rresp;
  output S_AXI_rvalid;
  output [12:0]M02_AXI_awaddr;
  output M02_AXI_awvalid;
  output [31:0]M02_AXI_wdata;
  output [3:0]M02_AXI_wstrb;
  output M02_AXI_wvalid;
  output M02_AXI_bready;
  output [12:0]M02_AXI_araddr;
  output M02_AXI_arvalid;
  output M02_AXI_rready;
  input ACLK;
  input ARESETN;
  input [12:0]S_AXI_awaddr;
  input [2:0]S_AXI_awprot;
  input S_AXI_awvalid;
  input [31:0]S_AXI_wdata;
  input [3:0]S_AXI_wstrb;
  input S_AXI_wvalid;
  input S_AXI_bready;
  input [12:0]S_AXI_araddr;
  input [2:0]S_AXI_arprot;
  input S_AXI_arvalid;
  input S_AXI_rready;
  input M02_ACLK;
  input M02_ARESETN;
  input M02_AXI_awready;
  input M02_AXI_wready;
  input [1:0]M02_AXI_bresp;
  input M02_AXI_bvalid;
  input M02_AXI_arready;
  input [31:0]M02_AXI_rdata;
  input [1:0]M02_AXI_rresp;
  input M02_AXI_rvalid;

  wire ACLK;
  wire ARESETN;
  wire M02_ACLK;
  wire M02_ARESETN;
  wire [12:0]M02_AXI_araddr;
  wire M02_AXI_arready;
  wire M02_AXI_arvalid;
  wire [12:0]M02_AXI_awaddr;
  wire M02_AXI_awready;
  wire M02_AXI_awvalid;
  wire M02_AXI_bready;
  wire [1:0]M02_AXI_bresp;
  wire M02_AXI_bvalid;
  wire [31:0]M02_AXI_rdata;
  wire M02_AXI_rready;
  wire [1:0]M02_AXI_rresp;
  wire M02_AXI_rvalid;
  wire [31:0]M02_AXI_wdata;
  wire M02_AXI_wready;
  wire [3:0]M02_AXI_wstrb;
  wire M02_AXI_wvalid;
  wire [12:0]S_AXI_araddr;
  wire [2:0]S_AXI_arprot;
  wire S_AXI_arready;
  wire S_AXI_arvalid;
  wire [12:0]S_AXI_awaddr;
  wire [2:0]S_AXI_awprot;
  wire S_AXI_awready;
  wire S_AXI_awvalid;
  wire S_AXI_bready;
  wire [1:0]S_AXI_bresp;
  wire S_AXI_bvalid;
  wire [31:0]S_AXI_rdata;
  wire S_AXI_rready;
  wire [1:0]S_AXI_rresp;
  wire S_AXI_rvalid;
  wire [31:0]S_AXI_wdata;
  wire S_AXI_wready;
  wire [3:0]S_AXI_wstrb;
  wire S_AXI_wvalid;
  wire [12:0]auto_cc_to_m02_regslice_ARADDR;
  wire [2:0]auto_cc_to_m02_regslice_ARPROT;
  wire auto_cc_to_m02_regslice_ARREADY;
  wire auto_cc_to_m02_regslice_ARVALID;
  wire [12:0]auto_cc_to_m02_regslice_AWADDR;
  wire [2:0]auto_cc_to_m02_regslice_AWPROT;
  wire auto_cc_to_m02_regslice_AWREADY;
  wire auto_cc_to_m02_regslice_AWVALID;
  wire auto_cc_to_m02_regslice_BREADY;
  wire [1:0]auto_cc_to_m02_regslice_BRESP;
  wire auto_cc_to_m02_regslice_BVALID;
  wire [31:0]auto_cc_to_m02_regslice_RDATA;
  wire auto_cc_to_m02_regslice_RREADY;
  wire [1:0]auto_cc_to_m02_regslice_RRESP;
  wire auto_cc_to_m02_regslice_RVALID;
  wire [31:0]auto_cc_to_m02_regslice_WDATA;
  wire auto_cc_to_m02_regslice_WREADY;
  wire [3:0]auto_cc_to_m02_regslice_WSTRB;
  wire auto_cc_to_m02_regslice_WVALID;
  wire [2:0]NLW_m02_regslice_m_axi_arprot_UNCONNECTED;
  wire [2:0]NLW_m02_regslice_m_axi_awprot_UNCONNECTED;

  (* X_CORE_INFO = "axi_clock_converter_v2_1_23_axi_clock_converter,Vivado 2021.1" *) 
  pfm_dynamic_auto_cc_2 auto_cc
       (.m_axi_aclk(M02_ACLK),
        .m_axi_araddr(auto_cc_to_m02_regslice_ARADDR),
        .m_axi_aresetn(M02_ARESETN),
        .m_axi_arprot(auto_cc_to_m02_regslice_ARPROT),
        .m_axi_arready(auto_cc_to_m02_regslice_ARREADY),
        .m_axi_arvalid(auto_cc_to_m02_regslice_ARVALID),
        .m_axi_awaddr(auto_cc_to_m02_regslice_AWADDR),
        .m_axi_awprot(auto_cc_to_m02_regslice_AWPROT),
        .m_axi_awready(auto_cc_to_m02_regslice_AWREADY),
        .m_axi_awvalid(auto_cc_to_m02_regslice_AWVALID),
        .m_axi_bready(auto_cc_to_m02_regslice_BREADY),
        .m_axi_bresp(auto_cc_to_m02_regslice_BRESP),
        .m_axi_bvalid(auto_cc_to_m02_regslice_BVALID),
        .m_axi_rdata(auto_cc_to_m02_regslice_RDATA),
        .m_axi_rready(auto_cc_to_m02_regslice_RREADY),
        .m_axi_rresp(auto_cc_to_m02_regslice_RRESP),
        .m_axi_rvalid(auto_cc_to_m02_regslice_RVALID),
        .m_axi_wdata(auto_cc_to_m02_regslice_WDATA),
        .m_axi_wready(auto_cc_to_m02_regslice_WREADY),
        .m_axi_wstrb(auto_cc_to_m02_regslice_WSTRB),
        .m_axi_wvalid(auto_cc_to_m02_regslice_WVALID),
        .s_axi_aclk(ACLK),
        .s_axi_araddr(S_AXI_araddr),
        .s_axi_aresetn(ARESETN),
        .s_axi_arprot(S_AXI_arprot),
        .s_axi_arready(S_AXI_arready),
        .s_axi_arvalid(S_AXI_arvalid),
        .s_axi_awaddr(S_AXI_awaddr),
        .s_axi_awprot(S_AXI_awprot),
        .s_axi_awready(S_AXI_awready),
        .s_axi_awvalid(S_AXI_awvalid),
        .s_axi_bready(S_AXI_bready),
        .s_axi_bresp(S_AXI_bresp),
        .s_axi_bvalid(S_AXI_bvalid),
        .s_axi_rdata(S_AXI_rdata),
        .s_axi_rready(S_AXI_rready),
        .s_axi_rresp(S_AXI_rresp),
        .s_axi_rvalid(S_AXI_rvalid),
        .s_axi_wdata(S_AXI_wdata),
        .s_axi_wready(S_AXI_wready),
        .s_axi_wstrb(S_AXI_wstrb),
        .s_axi_wvalid(S_AXI_wvalid));
  (* X_CORE_INFO = "axi_register_slice_v2_1_24_axi_register_slice,Vivado 2021.1" *) 
  pfm_dynamic_m02_regslice_0 m02_regslice
       (.aclk(M02_ACLK),
        .aresetn(M02_ARESETN),
        .m_axi_araddr(M02_AXI_araddr),
        .m_axi_arprot(NLW_m02_regslice_m_axi_arprot_UNCONNECTED[2:0]),
        .m_axi_arready(M02_AXI_arready),
        .m_axi_arvalid(M02_AXI_arvalid),
        .m_axi_awaddr(M02_AXI_awaddr),
        .m_axi_awprot(NLW_m02_regslice_m_axi_awprot_UNCONNECTED[2:0]),
        .m_axi_awready(M02_AXI_awready),
        .m_axi_awvalid(M02_AXI_awvalid),
        .m_axi_bready(M02_AXI_bready),
        .m_axi_bresp(M02_AXI_bresp),
        .m_axi_bvalid(M02_AXI_bvalid),
        .m_axi_rdata(M02_AXI_rdata),
        .m_axi_rready(M02_AXI_rready),
        .m_axi_rresp(M02_AXI_rresp),
        .m_axi_rvalid(M02_AXI_rvalid),
        .m_axi_wdata(M02_AXI_wdata),
        .m_axi_wready(M02_AXI_wready),
        .m_axi_wstrb(M02_AXI_wstrb),
        .m_axi_wvalid(M02_AXI_wvalid),
        .s_axi_araddr(auto_cc_to_m02_regslice_ARADDR),
        .s_axi_arprot(auto_cc_to_m02_regslice_ARPROT),
        .s_axi_arready(auto_cc_to_m02_regslice_ARREADY),
        .s_axi_arvalid(auto_cc_to_m02_regslice_ARVALID),
        .s_axi_awaddr(auto_cc_to_m02_regslice_AWADDR),
        .s_axi_awprot(auto_cc_to_m02_regslice_AWPROT),
        .s_axi_awready(auto_cc_to_m02_regslice_AWREADY),
        .s_axi_awvalid(auto_cc_to_m02_regslice_AWVALID),
        .s_axi_bready(auto_cc_to_m02_regslice_BREADY),
        .s_axi_bresp(auto_cc_to_m02_regslice_BRESP),
        .s_axi_bvalid(auto_cc_to_m02_regslice_BVALID),
        .s_axi_rdata(auto_cc_to_m02_regslice_RDATA),
        .s_axi_rready(auto_cc_to_m02_regslice_RREADY),
        .s_axi_rresp(auto_cc_to_m02_regslice_RRESP),
        .s_axi_rvalid(auto_cc_to_m02_regslice_RVALID),
        .s_axi_wdata(auto_cc_to_m02_regslice_WDATA),
        .s_axi_wready(auto_cc_to_m02_regslice_WREADY),
        .s_axi_wstrb(auto_cc_to_m02_regslice_WSTRB),
        .s_axi_wvalid(auto_cc_to_m02_regslice_WVALID));
endmodule

(* ORIG_REF_NAME = "m02_couplers_imp_1UBOH8H" *) 
module pfm_dynamic_m02_couplers_imp_1UBOH8H
   (s_axi_awready,
    s_axi_wready,
    s_axi_bresp,
    s_axi_bvalid,
    s_axi_arready,
    s_axi_rdata,
    s_axi_rresp,
    s_axi_rvalid,
    M02_AXI_awaddr,
    M02_AXI_awprot,
    M02_AXI_awvalid,
    M02_AXI_wdata,
    M02_AXI_wstrb,
    M02_AXI_wvalid,
    M02_AXI_bready,
    M02_AXI_araddr,
    M02_AXI_arprot,
    M02_AXI_arvalid,
    M02_AXI_rready,
    ACLK,
    ARESETN,
    m_axi_awaddr,
    m_axi_awprot,
    m_axi_awvalid,
    m_axi_wdata,
    m_axi_wstrb,
    m_axi_wvalid,
    m_axi_bready,
    m_axi_araddr,
    m_axi_arprot,
    m_axi_arvalid,
    m_axi_rready,
    M00_ACLK,
    M00_ARESETN,
    M02_AXI_awready,
    M02_AXI_wready,
    M02_AXI_bresp,
    M02_AXI_bvalid,
    M02_AXI_arready,
    M02_AXI_rdata,
    M02_AXI_rresp,
    M02_AXI_rvalid);
  output s_axi_awready;
  output s_axi_wready;
  output [1:0]s_axi_bresp;
  output s_axi_bvalid;
  output s_axi_arready;
  output [31:0]s_axi_rdata;
  output [1:0]s_axi_rresp;
  output s_axi_rvalid;
  output [11:0]M02_AXI_awaddr;
  output [2:0]M02_AXI_awprot;
  output M02_AXI_awvalid;
  output [31:0]M02_AXI_wdata;
  output [3:0]M02_AXI_wstrb;
  output M02_AXI_wvalid;
  output M02_AXI_bready;
  output [11:0]M02_AXI_araddr;
  output [2:0]M02_AXI_arprot;
  output M02_AXI_arvalid;
  output M02_AXI_rready;
  input ACLK;
  input ARESETN;
  input [11:0]m_axi_awaddr;
  input [2:0]m_axi_awprot;
  input [0:0]m_axi_awvalid;
  input [31:0]m_axi_wdata;
  input [3:0]m_axi_wstrb;
  input [0:0]m_axi_wvalid;
  input [0:0]m_axi_bready;
  input [11:0]m_axi_araddr;
  input [2:0]m_axi_arprot;
  input [0:0]m_axi_arvalid;
  input [0:0]m_axi_rready;
  input M00_ACLK;
  input M00_ARESETN;
  input M02_AXI_awready;
  input M02_AXI_wready;
  input [1:0]M02_AXI_bresp;
  input M02_AXI_bvalid;
  input M02_AXI_arready;
  input [31:0]M02_AXI_rdata;
  input [1:0]M02_AXI_rresp;
  input M02_AXI_rvalid;

  wire ACLK;
  wire ARESETN;
  wire M00_ACLK;
  wire M00_ARESETN;
  wire [11:0]M02_AXI_araddr;
  wire [2:0]M02_AXI_arprot;
  wire M02_AXI_arready;
  wire M02_AXI_arvalid;
  wire [11:0]M02_AXI_awaddr;
  wire [2:0]M02_AXI_awprot;
  wire M02_AXI_awready;
  wire M02_AXI_awvalid;
  wire M02_AXI_bready;
  wire [1:0]M02_AXI_bresp;
  wire M02_AXI_bvalid;
  wire [31:0]M02_AXI_rdata;
  wire M02_AXI_rready;
  wire [1:0]M02_AXI_rresp;
  wire M02_AXI_rvalid;
  wire [31:0]M02_AXI_wdata;
  wire M02_AXI_wready;
  wire [3:0]M02_AXI_wstrb;
  wire M02_AXI_wvalid;
  wire [11:0]m_axi_araddr;
  wire [2:0]m_axi_arprot;
  wire [0:0]m_axi_arvalid;
  wire [11:0]m_axi_awaddr;
  wire [2:0]m_axi_awprot;
  wire [0:0]m_axi_awvalid;
  wire [0:0]m_axi_bready;
  wire [0:0]m_axi_rready;
  wire [31:0]m_axi_wdata;
  wire [3:0]m_axi_wstrb;
  wire [0:0]m_axi_wvalid;
  wire s_axi_arready;
  wire s_axi_awready;
  wire [1:0]s_axi_bresp;
  wire s_axi_bvalid;
  wire [31:0]s_axi_rdata;
  wire [1:0]s_axi_rresp;
  wire s_axi_rvalid;
  wire s_axi_wready;

  (* X_CORE_INFO = "axi_clock_converter_v2_1_23_axi_clock_converter,Vivado 2021.1" *) 
  pfm_dynamic_auto_cc_5 auto_cc
       (.m_axi_aclk(M00_ACLK),
        .m_axi_araddr(M02_AXI_araddr),
        .m_axi_aresetn(M00_ARESETN),
        .m_axi_arprot(M02_AXI_arprot),
        .m_axi_arready(M02_AXI_arready),
        .m_axi_arvalid(M02_AXI_arvalid),
        .m_axi_awaddr(M02_AXI_awaddr),
        .m_axi_awprot(M02_AXI_awprot),
        .m_axi_awready(M02_AXI_awready),
        .m_axi_awvalid(M02_AXI_awvalid),
        .m_axi_bready(M02_AXI_bready),
        .m_axi_bresp(M02_AXI_bresp),
        .m_axi_bvalid(M02_AXI_bvalid),
        .m_axi_rdata(M02_AXI_rdata),
        .m_axi_rready(M02_AXI_rready),
        .m_axi_rresp(M02_AXI_rresp),
        .m_axi_rvalid(M02_AXI_rvalid),
        .m_axi_wdata(M02_AXI_wdata),
        .m_axi_wready(M02_AXI_wready),
        .m_axi_wstrb(M02_AXI_wstrb),
        .m_axi_wvalid(M02_AXI_wvalid),
        .s_axi_aclk(ACLK),
        .s_axi_araddr(m_axi_araddr),
        .s_axi_aresetn(ARESETN),
        .s_axi_arprot(m_axi_arprot),
        .s_axi_arready(s_axi_arready),
        .s_axi_arvalid(m_axi_arvalid),
        .s_axi_awaddr(m_axi_awaddr),
        .s_axi_awprot(m_axi_awprot),
        .s_axi_awready(s_axi_awready),
        .s_axi_awvalid(m_axi_awvalid),
        .s_axi_bready(m_axi_bready),
        .s_axi_bresp(s_axi_bresp),
        .s_axi_bvalid(s_axi_bvalid),
        .s_axi_rdata(s_axi_rdata),
        .s_axi_rready(m_axi_rready),
        .s_axi_rresp(s_axi_rresp),
        .s_axi_rvalid(s_axi_rvalid),
        .s_axi_wdata(m_axi_wdata),
        .s_axi_wready(s_axi_wready),
        .s_axi_wstrb(m_axi_wstrb),
        .s_axi_wvalid(m_axi_wvalid));
endmodule

(* X_CORE_INFO = "axi_register_slice_v2_1_24_axi_register_slice,Vivado 2021.1" *) 
module pfm_dynamic_m02_regslice_0
   (aclk,
    aresetn,
    s_axi_awaddr,
    s_axi_awprot,
    s_axi_awvalid,
    s_axi_awready,
    s_axi_wdata,
    s_axi_wstrb,
    s_axi_wvalid,
    s_axi_wready,
    s_axi_bresp,
    s_axi_bvalid,
    s_axi_bready,
    s_axi_araddr,
    s_axi_arprot,
    s_axi_arvalid,
    s_axi_arready,
    s_axi_rdata,
    s_axi_rresp,
    s_axi_rvalid,
    s_axi_rready,
    m_axi_awaddr,
    m_axi_awprot,
    m_axi_awvalid,
    m_axi_awready,
    m_axi_wdata,
    m_axi_wstrb,
    m_axi_wvalid,
    m_axi_wready,
    m_axi_bresp,
    m_axi_bvalid,
    m_axi_bready,
    m_axi_araddr,
    m_axi_arprot,
    m_axi_arvalid,
    m_axi_arready,
    m_axi_rdata,
    m_axi_rresp,
    m_axi_rvalid,
    m_axi_rready);
  input aclk;
  input aresetn;
  input [12:0]s_axi_awaddr;
  input [2:0]s_axi_awprot;
  input s_axi_awvalid;
  output s_axi_awready;
  input [31:0]s_axi_wdata;
  input [3:0]s_axi_wstrb;
  input s_axi_wvalid;
  output s_axi_wready;
  output [1:0]s_axi_bresp;
  output s_axi_bvalid;
  input s_axi_bready;
  input [12:0]s_axi_araddr;
  input [2:0]s_axi_arprot;
  input s_axi_arvalid;
  output s_axi_arready;
  output [31:0]s_axi_rdata;
  output [1:0]s_axi_rresp;
  output s_axi_rvalid;
  input s_axi_rready;
  output [12:0]m_axi_awaddr;
  output [2:0]m_axi_awprot;
  output m_axi_awvalid;
  input m_axi_awready;
  output [31:0]m_axi_wdata;
  output [3:0]m_axi_wstrb;
  output m_axi_wvalid;
  input m_axi_wready;
  input [1:0]m_axi_bresp;
  input m_axi_bvalid;
  output m_axi_bready;
  output [12:0]m_axi_araddr;
  output [2:0]m_axi_arprot;
  output m_axi_arvalid;
  input m_axi_arready;
  input [31:0]m_axi_rdata;
  input [1:0]m_axi_rresp;
  input m_axi_rvalid;
  output m_axi_rready;


endmodule

(* ORIG_REF_NAME = "m03_couplers_imp_VAZ3RZ" *) 
module pfm_dynamic_m03_couplers_imp_VAZ3RZ
   (s_axi_awready,
    s_axi_wready,
    s_axi_bresp,
    s_axi_bvalid,
    s_axi_arready,
    s_axi_rdata,
    s_axi_rresp,
    s_axi_rvalid,
    M03_AXI_awaddr,
    M03_AXI_awprot,
    M03_AXI_awvalid,
    M03_AXI_wdata,
    M03_AXI_wstrb,
    M03_AXI_wvalid,
    M03_AXI_bready,
    M03_AXI_araddr,
    M03_AXI_arprot,
    M03_AXI_arvalid,
    M03_AXI_rready,
    ACLK,
    ARESETN,
    m_axi_awaddr,
    m_axi_awprot,
    m_axi_awvalid,
    m_axi_wdata,
    m_axi_wstrb,
    m_axi_wvalid,
    m_axi_bready,
    m_axi_araddr,
    m_axi_arprot,
    m_axi_arvalid,
    m_axi_rready,
    M00_ACLK,
    M00_ARESETN,
    M03_AXI_awready,
    M03_AXI_wready,
    M03_AXI_bresp,
    M03_AXI_bvalid,
    M03_AXI_arready,
    M03_AXI_rdata,
    M03_AXI_rresp,
    M03_AXI_rvalid);
  output s_axi_awready;
  output s_axi_wready;
  output [1:0]s_axi_bresp;
  output s_axi_bvalid;
  output s_axi_arready;
  output [31:0]s_axi_rdata;
  output [1:0]s_axi_rresp;
  output s_axi_rvalid;
  output [11:0]M03_AXI_awaddr;
  output [2:0]M03_AXI_awprot;
  output M03_AXI_awvalid;
  output [31:0]M03_AXI_wdata;
  output [3:0]M03_AXI_wstrb;
  output M03_AXI_wvalid;
  output M03_AXI_bready;
  output [11:0]M03_AXI_araddr;
  output [2:0]M03_AXI_arprot;
  output M03_AXI_arvalid;
  output M03_AXI_rready;
  input ACLK;
  input ARESETN;
  input [11:0]m_axi_awaddr;
  input [2:0]m_axi_awprot;
  input [0:0]m_axi_awvalid;
  input [31:0]m_axi_wdata;
  input [3:0]m_axi_wstrb;
  input [0:0]m_axi_wvalid;
  input [0:0]m_axi_bready;
  input [11:0]m_axi_araddr;
  input [2:0]m_axi_arprot;
  input [0:0]m_axi_arvalid;
  input [0:0]m_axi_rready;
  input M00_ACLK;
  input M00_ARESETN;
  input M03_AXI_awready;
  input M03_AXI_wready;
  input [1:0]M03_AXI_bresp;
  input M03_AXI_bvalid;
  input M03_AXI_arready;
  input [31:0]M03_AXI_rdata;
  input [1:0]M03_AXI_rresp;
  input M03_AXI_rvalid;

  wire ACLK;
  wire ARESETN;
  wire M00_ACLK;
  wire M00_ARESETN;
  wire [11:0]M03_AXI_araddr;
  wire [2:0]M03_AXI_arprot;
  wire M03_AXI_arready;
  wire M03_AXI_arvalid;
  wire [11:0]M03_AXI_awaddr;
  wire [2:0]M03_AXI_awprot;
  wire M03_AXI_awready;
  wire M03_AXI_awvalid;
  wire M03_AXI_bready;
  wire [1:0]M03_AXI_bresp;
  wire M03_AXI_bvalid;
  wire [31:0]M03_AXI_rdata;
  wire M03_AXI_rready;
  wire [1:0]M03_AXI_rresp;
  wire M03_AXI_rvalid;
  wire [31:0]M03_AXI_wdata;
  wire M03_AXI_wready;
  wire [3:0]M03_AXI_wstrb;
  wire M03_AXI_wvalid;
  wire [11:0]m_axi_araddr;
  wire [2:0]m_axi_arprot;
  wire [0:0]m_axi_arvalid;
  wire [11:0]m_axi_awaddr;
  wire [2:0]m_axi_awprot;
  wire [0:0]m_axi_awvalid;
  wire [0:0]m_axi_bready;
  wire [0:0]m_axi_rready;
  wire [31:0]m_axi_wdata;
  wire [3:0]m_axi_wstrb;
  wire [0:0]m_axi_wvalid;
  wire s_axi_arready;
  wire s_axi_awready;
  wire [1:0]s_axi_bresp;
  wire s_axi_bvalid;
  wire [31:0]s_axi_rdata;
  wire [1:0]s_axi_rresp;
  wire s_axi_rvalid;
  wire s_axi_wready;

  (* X_CORE_INFO = "axi_clock_converter_v2_1_23_axi_clock_converter,Vivado 2021.1" *) 
  pfm_dynamic_auto_cc_6 auto_cc
       (.m_axi_aclk(M00_ACLK),
        .m_axi_araddr(M03_AXI_araddr),
        .m_axi_aresetn(M00_ARESETN),
        .m_axi_arprot(M03_AXI_arprot),
        .m_axi_arready(M03_AXI_arready),
        .m_axi_arvalid(M03_AXI_arvalid),
        .m_axi_awaddr(M03_AXI_awaddr),
        .m_axi_awprot(M03_AXI_awprot),
        .m_axi_awready(M03_AXI_awready),
        .m_axi_awvalid(M03_AXI_awvalid),
        .m_axi_bready(M03_AXI_bready),
        .m_axi_bresp(M03_AXI_bresp),
        .m_axi_bvalid(M03_AXI_bvalid),
        .m_axi_rdata(M03_AXI_rdata),
        .m_axi_rready(M03_AXI_rready),
        .m_axi_rresp(M03_AXI_rresp),
        .m_axi_rvalid(M03_AXI_rvalid),
        .m_axi_wdata(M03_AXI_wdata),
        .m_axi_wready(M03_AXI_wready),
        .m_axi_wstrb(M03_AXI_wstrb),
        .m_axi_wvalid(M03_AXI_wvalid),
        .s_axi_aclk(ACLK),
        .s_axi_araddr(m_axi_araddr),
        .s_axi_aresetn(ARESETN),
        .s_axi_arprot(m_axi_arprot),
        .s_axi_arready(s_axi_arready),
        .s_axi_arvalid(m_axi_arvalid),
        .s_axi_awaddr(m_axi_awaddr),
        .s_axi_awprot(m_axi_awprot),
        .s_axi_awready(s_axi_awready),
        .s_axi_awvalid(m_axi_awvalid),
        .s_axi_bready(m_axi_bready),
        .s_axi_bresp(s_axi_bresp),
        .s_axi_bvalid(s_axi_bvalid),
        .s_axi_rdata(s_axi_rdata),
        .s_axi_rready(m_axi_rready),
        .s_axi_rresp(s_axi_rresp),
        .s_axi_rvalid(s_axi_rvalid),
        .s_axi_wdata(m_axi_wdata),
        .s_axi_wready(s_axi_wready),
        .s_axi_wstrb(m_axi_wstrb),
        .s_axi_wvalid(m_axi_wvalid));
endmodule

(* ORIG_REF_NAME = "m04_couplers_imp_6ZRSSN" *) 
module pfm_dynamic_m04_couplers_imp_6ZRSSN
   (s_axi_awready,
    s_axi_wready,
    s_axi_bresp,
    s_axi_bvalid,
    s_axi_arready,
    s_axi_rdata,
    s_axi_rresp,
    s_axi_rvalid,
    M04_AXI_awaddr,
    M04_AXI_awvalid,
    M04_AXI_wdata,
    M04_AXI_wstrb,
    M04_AXI_wvalid,
    M04_AXI_bready,
    M04_AXI_araddr,
    M04_AXI_arvalid,
    M04_AXI_rready,
    ACLK,
    ARESETN,
    m_axi_awaddr,
    m_axi_awprot,
    m_axi_awvalid,
    m_axi_wdata,
    m_axi_wstrb,
    m_axi_wvalid,
    m_axi_bready,
    m_axi_araddr,
    m_axi_arprot,
    m_axi_arvalid,
    m_axi_rready,
    M04_ACLK,
    M04_ARESETN,
    M04_AXI_awready,
    M04_AXI_wready,
    M04_AXI_bresp,
    M04_AXI_bvalid,
    M04_AXI_arready,
    M04_AXI_rdata,
    M04_AXI_rresp,
    M04_AXI_rvalid);
  output s_axi_awready;
  output s_axi_wready;
  output [1:0]s_axi_bresp;
  output s_axi_bvalid;
  output s_axi_arready;
  output [31:0]s_axi_rdata;
  output [1:0]s_axi_rresp;
  output s_axi_rvalid;
  output [11:0]M04_AXI_awaddr;
  output M04_AXI_awvalid;
  output [31:0]M04_AXI_wdata;
  output [3:0]M04_AXI_wstrb;
  output M04_AXI_wvalid;
  output M04_AXI_bready;
  output [11:0]M04_AXI_araddr;
  output M04_AXI_arvalid;
  output M04_AXI_rready;
  input ACLK;
  input ARESETN;
  input [11:0]m_axi_awaddr;
  input [2:0]m_axi_awprot;
  input [0:0]m_axi_awvalid;
  input [31:0]m_axi_wdata;
  input [3:0]m_axi_wstrb;
  input [0:0]m_axi_wvalid;
  input [0:0]m_axi_bready;
  input [11:0]m_axi_araddr;
  input [2:0]m_axi_arprot;
  input [0:0]m_axi_arvalid;
  input [0:0]m_axi_rready;
  input M04_ACLK;
  input M04_ARESETN;
  input M04_AXI_awready;
  input M04_AXI_wready;
  input [1:0]M04_AXI_bresp;
  input M04_AXI_bvalid;
  input M04_AXI_arready;
  input [31:0]M04_AXI_rdata;
  input [1:0]M04_AXI_rresp;
  input M04_AXI_rvalid;

  wire ACLK;
  wire ARESETN;
  wire M04_ACLK;
  wire M04_ARESETN;
  wire [11:0]M04_AXI_araddr;
  wire M04_AXI_arready;
  wire M04_AXI_arvalid;
  wire [11:0]M04_AXI_awaddr;
  wire M04_AXI_awready;
  wire M04_AXI_awvalid;
  wire M04_AXI_bready;
  wire [1:0]M04_AXI_bresp;
  wire M04_AXI_bvalid;
  wire [31:0]M04_AXI_rdata;
  wire M04_AXI_rready;
  wire [1:0]M04_AXI_rresp;
  wire M04_AXI_rvalid;
  wire [31:0]M04_AXI_wdata;
  wire M04_AXI_wready;
  wire [3:0]M04_AXI_wstrb;
  wire M04_AXI_wvalid;
  wire [11:0]m_axi_araddr;
  wire [2:0]m_axi_arprot;
  wire [0:0]m_axi_arvalid;
  wire [11:0]m_axi_awaddr;
  wire [2:0]m_axi_awprot;
  wire [0:0]m_axi_awvalid;
  wire [0:0]m_axi_bready;
  wire [0:0]m_axi_rready;
  wire [31:0]m_axi_wdata;
  wire [3:0]m_axi_wstrb;
  wire [0:0]m_axi_wvalid;
  wire s_axi_arready;
  wire s_axi_awready;
  wire [1:0]s_axi_bresp;
  wire s_axi_bvalid;
  wire [31:0]s_axi_rdata;
  wire [1:0]s_axi_rresp;
  wire s_axi_rvalid;
  wire s_axi_wready;
  wire [2:0]NLW_auto_cc_m_axi_arprot_UNCONNECTED;
  wire [2:0]NLW_auto_cc_m_axi_awprot_UNCONNECTED;

  (* X_CORE_INFO = "axi_clock_converter_v2_1_23_axi_clock_converter,Vivado 2021.1" *) 
  pfm_dynamic_auto_cc_7 auto_cc
       (.m_axi_aclk(M04_ACLK),
        .m_axi_araddr(M04_AXI_araddr),
        .m_axi_aresetn(M04_ARESETN),
        .m_axi_arprot(NLW_auto_cc_m_axi_arprot_UNCONNECTED[2:0]),
        .m_axi_arready(M04_AXI_arready),
        .m_axi_arvalid(M04_AXI_arvalid),
        .m_axi_awaddr(M04_AXI_awaddr),
        .m_axi_awprot(NLW_auto_cc_m_axi_awprot_UNCONNECTED[2:0]),
        .m_axi_awready(M04_AXI_awready),
        .m_axi_awvalid(M04_AXI_awvalid),
        .m_axi_bready(M04_AXI_bready),
        .m_axi_bresp(M04_AXI_bresp),
        .m_axi_bvalid(M04_AXI_bvalid),
        .m_axi_rdata(M04_AXI_rdata),
        .m_axi_rready(M04_AXI_rready),
        .m_axi_rresp(M04_AXI_rresp),
        .m_axi_rvalid(M04_AXI_rvalid),
        .m_axi_wdata(M04_AXI_wdata),
        .m_axi_wready(M04_AXI_wready),
        .m_axi_wstrb(M04_AXI_wstrb),
        .m_axi_wvalid(M04_AXI_wvalid),
        .s_axi_aclk(ACLK),
        .s_axi_araddr(m_axi_araddr),
        .s_axi_aresetn(ARESETN),
        .s_axi_arprot(m_axi_arprot),
        .s_axi_arready(s_axi_arready),
        .s_axi_arvalid(m_axi_arvalid),
        .s_axi_awaddr(m_axi_awaddr),
        .s_axi_awprot(m_axi_awprot),
        .s_axi_awready(s_axi_awready),
        .s_axi_awvalid(m_axi_awvalid),
        .s_axi_bready(m_axi_bready),
        .s_axi_bresp(s_axi_bresp),
        .s_axi_bvalid(s_axi_bvalid),
        .s_axi_rdata(s_axi_rdata),
        .s_axi_rready(m_axi_rready),
        .s_axi_rresp(s_axi_rresp),
        .s_axi_rvalid(s_axi_rvalid),
        .s_axi_wdata(m_axi_wdata),
        .s_axi_wready(s_axi_wready),
        .s_axi_wstrb(m_axi_wstrb),
        .s_axi_wvalid(m_axi_wvalid));
endmodule

(* ORIG_REF_NAME = "m07_couplers_imp_R8JF50" *) 
module pfm_dynamic_m07_couplers_imp_R8JF50
   (s_axi_awready,
    s_axi_wready,
    s_axi_bresp,
    s_axi_bvalid,
    s_axi_arready,
    s_axi_rdata,
    s_axi_rresp,
    s_axi_rvalid,
    M07_AXI_awaddr,
    M07_AXI_awprot,
    M07_AXI_awvalid,
    M07_AXI_wdata,
    M07_AXI_wstrb,
    M07_AXI_wvalid,
    M07_AXI_bready,
    M07_AXI_araddr,
    M07_AXI_arprot,
    M07_AXI_arvalid,
    M07_AXI_rready,
    ACLK,
    ARESETN,
    m_axi_awaddr,
    m_axi_awprot,
    m_axi_awvalid,
    m_axi_wdata,
    m_axi_wstrb,
    m_axi_wvalid,
    m_axi_bready,
    m_axi_araddr,
    m_axi_arprot,
    m_axi_arvalid,
    m_axi_rready,
    M00_ACLK,
    M00_ARESETN,
    M07_AXI_awready,
    M07_AXI_wready,
    M07_AXI_bresp,
    M07_AXI_bvalid,
    M07_AXI_arready,
    M07_AXI_rdata,
    M07_AXI_rresp,
    M07_AXI_rvalid);
  output s_axi_awready;
  output s_axi_wready;
  output [1:0]s_axi_bresp;
  output s_axi_bvalid;
  output s_axi_arready;
  output [31:0]s_axi_rdata;
  output [1:0]s_axi_rresp;
  output s_axi_rvalid;
  output [11:0]M07_AXI_awaddr;
  output [2:0]M07_AXI_awprot;
  output M07_AXI_awvalid;
  output [31:0]M07_AXI_wdata;
  output [3:0]M07_AXI_wstrb;
  output M07_AXI_wvalid;
  output M07_AXI_bready;
  output [11:0]M07_AXI_araddr;
  output [2:0]M07_AXI_arprot;
  output M07_AXI_arvalid;
  output M07_AXI_rready;
  input ACLK;
  input ARESETN;
  input [11:0]m_axi_awaddr;
  input [2:0]m_axi_awprot;
  input [0:0]m_axi_awvalid;
  input [31:0]m_axi_wdata;
  input [3:0]m_axi_wstrb;
  input [0:0]m_axi_wvalid;
  input [0:0]m_axi_bready;
  input [11:0]m_axi_araddr;
  input [2:0]m_axi_arprot;
  input [0:0]m_axi_arvalid;
  input [0:0]m_axi_rready;
  input M00_ACLK;
  input M00_ARESETN;
  input M07_AXI_awready;
  input M07_AXI_wready;
  input [1:0]M07_AXI_bresp;
  input M07_AXI_bvalid;
  input M07_AXI_arready;
  input [31:0]M07_AXI_rdata;
  input [1:0]M07_AXI_rresp;
  input M07_AXI_rvalid;

  wire ACLK;
  wire ARESETN;
  wire M00_ACLK;
  wire M00_ARESETN;
  wire [11:0]M07_AXI_araddr;
  wire [2:0]M07_AXI_arprot;
  wire M07_AXI_arready;
  wire M07_AXI_arvalid;
  wire [11:0]M07_AXI_awaddr;
  wire [2:0]M07_AXI_awprot;
  wire M07_AXI_awready;
  wire M07_AXI_awvalid;
  wire M07_AXI_bready;
  wire [1:0]M07_AXI_bresp;
  wire M07_AXI_bvalid;
  wire [31:0]M07_AXI_rdata;
  wire M07_AXI_rready;
  wire [1:0]M07_AXI_rresp;
  wire M07_AXI_rvalid;
  wire [31:0]M07_AXI_wdata;
  wire M07_AXI_wready;
  wire [3:0]M07_AXI_wstrb;
  wire M07_AXI_wvalid;
  wire [11:0]m_axi_araddr;
  wire [2:0]m_axi_arprot;
  wire [0:0]m_axi_arvalid;
  wire [11:0]m_axi_awaddr;
  wire [2:0]m_axi_awprot;
  wire [0:0]m_axi_awvalid;
  wire [0:0]m_axi_bready;
  wire [0:0]m_axi_rready;
  wire [31:0]m_axi_wdata;
  wire [3:0]m_axi_wstrb;
  wire [0:0]m_axi_wvalid;
  wire s_axi_arready;
  wire s_axi_awready;
  wire [1:0]s_axi_bresp;
  wire s_axi_bvalid;
  wire [31:0]s_axi_rdata;
  wire [1:0]s_axi_rresp;
  wire s_axi_rvalid;
  wire s_axi_wready;

  (* X_CORE_INFO = "axi_clock_converter_v2_1_23_axi_clock_converter,Vivado 2021.1" *) 
  pfm_dynamic_auto_cc_8 auto_cc
       (.m_axi_aclk(M00_ACLK),
        .m_axi_araddr(M07_AXI_araddr),
        .m_axi_aresetn(M00_ARESETN),
        .m_axi_arprot(M07_AXI_arprot),
        .m_axi_arready(M07_AXI_arready),
        .m_axi_arvalid(M07_AXI_arvalid),
        .m_axi_awaddr(M07_AXI_awaddr),
        .m_axi_awprot(M07_AXI_awprot),
        .m_axi_awready(M07_AXI_awready),
        .m_axi_awvalid(M07_AXI_awvalid),
        .m_axi_bready(M07_AXI_bready),
        .m_axi_bresp(M07_AXI_bresp),
        .m_axi_bvalid(M07_AXI_bvalid),
        .m_axi_rdata(M07_AXI_rdata),
        .m_axi_rready(M07_AXI_rready),
        .m_axi_rresp(M07_AXI_rresp),
        .m_axi_rvalid(M07_AXI_rvalid),
        .m_axi_wdata(M07_AXI_wdata),
        .m_axi_wready(M07_AXI_wready),
        .m_axi_wstrb(M07_AXI_wstrb),
        .m_axi_wvalid(M07_AXI_wvalid),
        .s_axi_aclk(ACLK),
        .s_axi_araddr(m_axi_araddr),
        .s_axi_aresetn(ARESETN),
        .s_axi_arprot(m_axi_arprot),
        .s_axi_arready(s_axi_arready),
        .s_axi_arvalid(m_axi_arvalid),
        .s_axi_awaddr(m_axi_awaddr),
        .s_axi_awprot(m_axi_awprot),
        .s_axi_awready(s_axi_awready),
        .s_axi_awvalid(m_axi_awvalid),
        .s_axi_bready(m_axi_bready),
        .s_axi_bresp(s_axi_bresp),
        .s_axi_bvalid(s_axi_bvalid),
        .s_axi_rdata(s_axi_rdata),
        .s_axi_rready(m_axi_rready),
        .s_axi_rresp(s_axi_rresp),
        .s_axi_rvalid(s_axi_rvalid),
        .s_axi_wdata(m_axi_wdata),
        .s_axi_wready(s_axi_wready),
        .s_axi_wstrb(m_axi_wstrb),
        .s_axi_wvalid(m_axi_wvalid));
endmodule

(* ORIG_REF_NAME = "m08_couplers_imp_CTYQMI" *) 
module pfm_dynamic_m08_couplers_imp_CTYQMI
   (s_axi_awready,
    s_axi_wready,
    s_axi_bresp,
    s_axi_bvalid,
    s_axi_arready,
    s_axi_rdata,
    s_axi_rresp,
    s_axi_rvalid,
    M08_AXI_awaddr,
    M08_AXI_awprot,
    M08_AXI_awvalid,
    M08_AXI_wdata,
    M08_AXI_wstrb,
    M08_AXI_wvalid,
    M08_AXI_bready,
    M08_AXI_araddr,
    M08_AXI_arprot,
    M08_AXI_arvalid,
    M08_AXI_rready,
    ACLK,
    ARESETN,
    m_axi_awaddr,
    m_axi_awprot,
    m_axi_awvalid,
    m_axi_wdata,
    m_axi_wstrb,
    m_axi_wvalid,
    m_axi_bready,
    m_axi_araddr,
    m_axi_arprot,
    m_axi_arvalid,
    m_axi_rready,
    M00_ACLK,
    M00_ARESETN,
    M08_AXI_awready,
    M08_AXI_wready,
    M08_AXI_bresp,
    M08_AXI_bvalid,
    M08_AXI_arready,
    M08_AXI_rdata,
    M08_AXI_rresp,
    M08_AXI_rvalid);
  output s_axi_awready;
  output s_axi_wready;
  output [1:0]s_axi_bresp;
  output s_axi_bvalid;
  output s_axi_arready;
  output [31:0]s_axi_rdata;
  output [1:0]s_axi_rresp;
  output s_axi_rvalid;
  output [11:0]M08_AXI_awaddr;
  output [2:0]M08_AXI_awprot;
  output M08_AXI_awvalid;
  output [31:0]M08_AXI_wdata;
  output [3:0]M08_AXI_wstrb;
  output M08_AXI_wvalid;
  output M08_AXI_bready;
  output [11:0]M08_AXI_araddr;
  output [2:0]M08_AXI_arprot;
  output M08_AXI_arvalid;
  output M08_AXI_rready;
  input ACLK;
  input ARESETN;
  input [11:0]m_axi_awaddr;
  input [2:0]m_axi_awprot;
  input [0:0]m_axi_awvalid;
  input [31:0]m_axi_wdata;
  input [3:0]m_axi_wstrb;
  input [0:0]m_axi_wvalid;
  input [0:0]m_axi_bready;
  input [11:0]m_axi_araddr;
  input [2:0]m_axi_arprot;
  input [0:0]m_axi_arvalid;
  input [0:0]m_axi_rready;
  input M00_ACLK;
  input M00_ARESETN;
  input M08_AXI_awready;
  input M08_AXI_wready;
  input [1:0]M08_AXI_bresp;
  input M08_AXI_bvalid;
  input M08_AXI_arready;
  input [31:0]M08_AXI_rdata;
  input [1:0]M08_AXI_rresp;
  input M08_AXI_rvalid;

  wire ACLK;
  wire ARESETN;
  wire M00_ACLK;
  wire M00_ARESETN;
  wire [11:0]M08_AXI_araddr;
  wire [2:0]M08_AXI_arprot;
  wire M08_AXI_arready;
  wire M08_AXI_arvalid;
  wire [11:0]M08_AXI_awaddr;
  wire [2:0]M08_AXI_awprot;
  wire M08_AXI_awready;
  wire M08_AXI_awvalid;
  wire M08_AXI_bready;
  wire [1:0]M08_AXI_bresp;
  wire M08_AXI_bvalid;
  wire [31:0]M08_AXI_rdata;
  wire M08_AXI_rready;
  wire [1:0]M08_AXI_rresp;
  wire M08_AXI_rvalid;
  wire [31:0]M08_AXI_wdata;
  wire M08_AXI_wready;
  wire [3:0]M08_AXI_wstrb;
  wire M08_AXI_wvalid;
  wire [11:0]m_axi_araddr;
  wire [2:0]m_axi_arprot;
  wire [0:0]m_axi_arvalid;
  wire [11:0]m_axi_awaddr;
  wire [2:0]m_axi_awprot;
  wire [0:0]m_axi_awvalid;
  wire [0:0]m_axi_bready;
  wire [0:0]m_axi_rready;
  wire [31:0]m_axi_wdata;
  wire [3:0]m_axi_wstrb;
  wire [0:0]m_axi_wvalid;
  wire s_axi_arready;
  wire s_axi_awready;
  wire [1:0]s_axi_bresp;
  wire s_axi_bvalid;
  wire [31:0]s_axi_rdata;
  wire [1:0]s_axi_rresp;
  wire s_axi_rvalid;
  wire s_axi_wready;

  (* X_CORE_INFO = "axi_clock_converter_v2_1_23_axi_clock_converter,Vivado 2021.1" *) 
  pfm_dynamic_auto_cc_9 auto_cc
       (.m_axi_aclk(M00_ACLK),
        .m_axi_araddr(M08_AXI_araddr),
        .m_axi_aresetn(M00_ARESETN),
        .m_axi_arprot(M08_AXI_arprot),
        .m_axi_arready(M08_AXI_arready),
        .m_axi_arvalid(M08_AXI_arvalid),
        .m_axi_awaddr(M08_AXI_awaddr),
        .m_axi_awprot(M08_AXI_awprot),
        .m_axi_awready(M08_AXI_awready),
        .m_axi_awvalid(M08_AXI_awvalid),
        .m_axi_bready(M08_AXI_bready),
        .m_axi_bresp(M08_AXI_bresp),
        .m_axi_bvalid(M08_AXI_bvalid),
        .m_axi_rdata(M08_AXI_rdata),
        .m_axi_rready(M08_AXI_rready),
        .m_axi_rresp(M08_AXI_rresp),
        .m_axi_rvalid(M08_AXI_rvalid),
        .m_axi_wdata(M08_AXI_wdata),
        .m_axi_wready(M08_AXI_wready),
        .m_axi_wstrb(M08_AXI_wstrb),
        .m_axi_wvalid(M08_AXI_wvalid),
        .s_axi_aclk(ACLK),
        .s_axi_araddr(m_axi_araddr),
        .s_axi_aresetn(ARESETN),
        .s_axi_arprot(m_axi_arprot),
        .s_axi_arready(s_axi_arready),
        .s_axi_arvalid(m_axi_arvalid),
        .s_axi_awaddr(m_axi_awaddr),
        .s_axi_awprot(m_axi_awprot),
        .s_axi_awready(s_axi_awready),
        .s_axi_awvalid(m_axi_awvalid),
        .s_axi_bready(m_axi_bready),
        .s_axi_bresp(s_axi_bresp),
        .s_axi_bvalid(s_axi_bvalid),
        .s_axi_rdata(s_axi_rdata),
        .s_axi_rready(m_axi_rready),
        .s_axi_rresp(s_axi_rresp),
        .s_axi_rvalid(s_axi_rvalid),
        .s_axi_wdata(m_axi_wdata),
        .s_axi_wready(s_axi_wready),
        .s_axi_wstrb(m_axi_wstrb),
        .s_axi_wvalid(m_axi_wvalid));
endmodule

(* X_CORE_INFO = "softhub_egress,Vivado 2021.1" *) 
module pfm_dynamic_mae2p_0
   (clk_plugin,
    rst_plugin_n,
    clk_slice,
    rst_slice_n,
    axil_aclk,
    axil_aresetn,
    axil_awaddr,
    axil_awprot,
    axil_awvalid,
    axil_awready,
    axil_wdata,
    axil_wstrb,
    axil_wvalid,
    axil_wready,
    axil_bresp,
    axil_bvalid,
    axil_bready,
    axil_araddr,
    axil_arprot,
    axil_arvalid,
    axil_arready,
    axil_rdata,
    axil_rresp,
    axil_rvalid,
    axil_rready,
    icsb_af,
    icsb_vld,
    icsb_chan,
    icsb_err,
    icsb_eop_mty,
    icsb_eop,
    icsb_sop,
    icsb_data,
    dcm_af,
    dcm_vld,
    dcm_mtype,
    dcm_meop,
    dcm_msop,
    dcm_mdata,
    kernel0_tready,
    kernel0_tvalid,
    kernel0_tdata,
    kernel0_tkeep,
    kernel0_tlast);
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
  output [0:0]icsb_af;
  input icsb_vld;
  input [0:0]icsb_chan;
  input [1:0]icsb_err;
  input [6:0]icsb_eop_mty;
  input icsb_eop;
  input icsb_sop;
  input [1023:0]icsb_data;
  input dcm_af;
  output dcm_vld;
  output [3:0]dcm_mtype;
  output dcm_meop;
  output dcm_msop;
  output [15:0]dcm_mdata;
  input kernel0_tready;
  output kernel0_tvalid;
  output [511:0]kernel0_tdata;
  output [63:0]kernel0_tkeep;
  output kernel0_tlast;


endmodule

(* X_CORE_INFO = "bd_d216,Vivado 2021.1" *) 
module pfm_dynamic_memory_subsystem_0
   (aclk,
    aresetn,
    S00_AXI_awaddr,
    S00_AXI_awlen,
    S00_AXI_awsize,
    S00_AXI_awburst,
    S00_AXI_awlock,
    S00_AXI_awcache,
    S00_AXI_awprot,
    S00_AXI_awqos,
    S00_AXI_awvalid,
    S00_AXI_awready,
    S00_AXI_wdata,
    S00_AXI_wstrb,
    S00_AXI_wlast,
    S00_AXI_wvalid,
    S00_AXI_wready,
    S00_AXI_bresp,
    S00_AXI_bvalid,
    S00_AXI_bready,
    S00_AXI_araddr,
    S00_AXI_arlen,
    S00_AXI_arsize,
    S00_AXI_arburst,
    S00_AXI_arlock,
    S00_AXI_arcache,
    S00_AXI_arprot,
    S00_AXI_arqos,
    S00_AXI_arvalid,
    S00_AXI_arready,
    S00_AXI_rdata,
    S00_AXI_rresp,
    S00_AXI_rlast,
    S00_AXI_rvalid,
    S00_AXI_rready,
    M00_AXI_awid,
    M00_AXI_awaddr,
    M00_AXI_awlen,
    M00_AXI_awsize,
    M00_AXI_awburst,
    M00_AXI_awlock,
    M00_AXI_awcache,
    M00_AXI_awprot,
    M00_AXI_awregion,
    M00_AXI_awqos,
    M00_AXI_awuser,
    M00_AXI_awvalid,
    M00_AXI_awready,
    M00_AXI_wid,
    M00_AXI_wdata,
    M00_AXI_wstrb,
    M00_AXI_wlast,
    M00_AXI_wuser,
    M00_AXI_wvalid,
    M00_AXI_wready,
    M00_AXI_bid,
    M00_AXI_bresp,
    M00_AXI_buser,
    M00_AXI_bvalid,
    M00_AXI_bready,
    M00_AXI_arid,
    M00_AXI_araddr,
    M00_AXI_arlen,
    M00_AXI_arsize,
    M00_AXI_arburst,
    M00_AXI_arlock,
    M00_AXI_arcache,
    M00_AXI_arprot,
    M00_AXI_arregion,
    M00_AXI_arqos,
    M00_AXI_aruser,
    M00_AXI_arvalid,
    M00_AXI_arready,
    M00_AXI_rid,
    M00_AXI_rdata,
    M00_AXI_rresp,
    M00_AXI_rlast,
    M00_AXI_ruser,
    M00_AXI_rvalid,
    M00_AXI_rready,
    S00_AXI_buser);
  input aclk;
  input aresetn;
  input [31:0]S00_AXI_awaddr;
  input [7:0]S00_AXI_awlen;
  input [2:0]S00_AXI_awsize;
  input [1:0]S00_AXI_awburst;
  input [0:0]S00_AXI_awlock;
  input [3:0]S00_AXI_awcache;
  input [2:0]S00_AXI_awprot;
  input [3:0]S00_AXI_awqos;
  input [0:0]S00_AXI_awvalid;
  output [0:0]S00_AXI_awready;
  input [511:0]S00_AXI_wdata;
  input [63:0]S00_AXI_wstrb;
  input [0:0]S00_AXI_wlast;
  input [0:0]S00_AXI_wvalid;
  output [0:0]S00_AXI_wready;
  output [1:0]S00_AXI_bresp;
  output [0:0]S00_AXI_bvalid;
  input [0:0]S00_AXI_bready;
  input [31:0]S00_AXI_araddr;
  input [7:0]S00_AXI_arlen;
  input [2:0]S00_AXI_arsize;
  input [1:0]S00_AXI_arburst;
  input [0:0]S00_AXI_arlock;
  input [3:0]S00_AXI_arcache;
  input [2:0]S00_AXI_arprot;
  input [3:0]S00_AXI_arqos;
  input [0:0]S00_AXI_arvalid;
  output [0:0]S00_AXI_arready;
  output [511:0]S00_AXI_rdata;
  output [1:0]S00_AXI_rresp;
  output [0:0]S00_AXI_rlast;
  output [0:0]S00_AXI_rvalid;
  input [0:0]S00_AXI_rready;
  output M00_AXI_awid;
  output M00_AXI_awaddr;
  output M00_AXI_awlen;
  output [2:0]M00_AXI_awsize;
  output [1:0]M00_AXI_awburst;
  output M00_AXI_awlock;
  output [3:0]M00_AXI_awcache;
  output [2:0]M00_AXI_awprot;
  output [3:0]M00_AXI_awregion;
  output [3:0]M00_AXI_awqos;
  output M00_AXI_awuser;
  output [0:0]M00_AXI_awvalid;
  input [0:0]M00_AXI_awready;
  output M00_AXI_wid;
  output M00_AXI_wdata;
  output M00_AXI_wstrb;
  output [0:0]M00_AXI_wlast;
  output M00_AXI_wuser;
  output [0:0]M00_AXI_wvalid;
  input [0:0]M00_AXI_wready;
  input M00_AXI_bid;
  input [1:0]M00_AXI_bresp;
  input M00_AXI_buser;
  input [0:0]M00_AXI_bvalid;
  output [0:0]M00_AXI_bready;
  output M00_AXI_arid;
  output M00_AXI_araddr;
  output M00_AXI_arlen;
  output [2:0]M00_AXI_arsize;
  output [1:0]M00_AXI_arburst;
  output M00_AXI_arlock;
  output [3:0]M00_AXI_arcache;
  output [2:0]M00_AXI_arprot;
  output [3:0]M00_AXI_arregion;
  output [3:0]M00_AXI_arqos;
  output M00_AXI_aruser;
  output [0:0]M00_AXI_arvalid;
  input [0:0]M00_AXI_arready;
  input M00_AXI_rid;
  input M00_AXI_rdata;
  input [1:0]M00_AXI_rresp;
  input [0:0]M00_AXI_rlast;
  input M00_AXI_ruser;
  input [0:0]M00_AXI_rvalid;
  output [0:0]M00_AXI_rready;
  output [0:0]S00_AXI_buser;


endmodule

(* X_CORE_INFO = "softhub_ingress,Vivado 2021.1" *) 
module pfm_dynamic_p2mae_0
   (clk_plugin,
    rst_plugin_n,
    clk_slice,
    rst_slice_n,
    axil_aclk,
    axil_aresetn,
    axil_awaddr,
    axil_awprot,
    axil_awvalid,
    axil_awready,
    axil_wdata,
    axil_wstrb,
    axil_wvalid,
    axil_wready,
    axil_bresp,
    axil_bvalid,
    axil_bready,
    axil_araddr,
    axil_arprot,
    axil_arvalid,
    axil_arready,
    axil_rdata,
    axil_rresp,
    axil_rvalid,
    axil_rready,
    icsb_af,
    icsb_vld,
    icsb_chan,
    icsb_err,
    icsb_eop_mty,
    icsb_eop,
    icsb_sop,
    icsb_data,
    wr_notify_vld,
    wr_notify_msg,
    rd_notify_vld,
    rd_notify_msg,
    kernel0_tready,
    kernel0_tvalid,
    kernel0_tdata,
    kernel0_tkeep,
    kernel0_tlast);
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

(* X_CORE_INFO = "softhub_ingress,Vivado 2021.1" *) 
module pfm_dynamic_p2vnr_0
   (clk_plugin,
    rst_plugin_n,
    clk_slice,
    rst_slice_n,
    axil_aclk,
    axil_aresetn,
    axil_awaddr,
    axil_awprot,
    axil_awvalid,
    axil_awready,
    axil_wdata,
    axil_wstrb,
    axil_wvalid,
    axil_wready,
    axil_bresp,
    axil_bvalid,
    axil_bready,
    axil_araddr,
    axil_arprot,
    axil_arvalid,
    axil_arready,
    axil_rdata,
    axil_rresp,
    axil_rvalid,
    axil_rready,
    icsb_af,
    icsb_vld,
    icsb_chan,
    icsb_err,
    icsb_eop_mty,
    icsb_eop,
    icsb_sop,
    icsb_data,
    wr_notify_vld,
    wr_notify_msg,
    rd_notify_vld,
    rd_notify_msg,
    kernel0_tready,
    kernel0_tvalid,
    kernel0_tdata,
    kernel0_tkeep,
    kernel0_tlast);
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
  input [1:0]icsb_af;
  output icsb_vld;
  output [0:0]icsb_chan;
  output [1:0]icsb_err;
  output [5:0]icsb_eop_mty;
  output icsb_eop;
  output icsb_sop;
  output [511:0]icsb_data;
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

(* X_CORE_INFO = "softhub_ingress,Vivado 2021.1" *) 
module pfm_dynamic_p2vnt_0
   (clk_plugin,
    rst_plugin_n,
    clk_slice,
    rst_slice_n,
    axil_aclk,
    axil_aresetn,
    axil_awaddr,
    axil_awprot,
    axil_awvalid,
    axil_awready,
    axil_wdata,
    axil_wstrb,
    axil_wvalid,
    axil_wready,
    axil_bresp,
    axil_bvalid,
    axil_bready,
    axil_araddr,
    axil_arprot,
    axil_arvalid,
    axil_arready,
    axil_rdata,
    axil_rresp,
    axil_rvalid,
    axil_rready,
    icsb_af,
    icsb_vld,
    icsb_chan,
    icsb_err,
    icsb_eop_mty,
    icsb_eop,
    icsb_sop,
    icsb_data,
    wr_notify_vld,
    wr_notify_msg,
    rd_notify_vld,
    rd_notify_msg,
    kernel0_tready,
    kernel0_tvalid,
    kernel0_tdata,
    kernel0_tkeep,
    kernel0_tlast);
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
  output [5:0]icsb_eop_mty;
  output icsb_eop;
  output icsb_sop;
  output [511:0]icsb_data;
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

(* X_CORE_INFO = "axi_firewall_v1_1_3_top,Vivado 2021.1" *) 
module pfm_dynamic_plugin_firewall_0
   (aclk,
    aresetn,
    s_axi_awaddr,
    s_axi_awprot,
    s_axi_awvalid,
    s_axi_awready,
    s_axi_wdata,
    s_axi_wstrb,
    s_axi_wvalid,
    s_axi_wready,
    s_axi_bresp,
    s_axi_bvalid,
    s_axi_bready,
    s_axi_araddr,
    s_axi_arprot,
    s_axi_arvalid,
    s_axi_arready,
    s_axi_rdata,
    s_axi_rresp,
    s_axi_rvalid,
    s_axi_rready,
    m_axi_awaddr,
    m_axi_awprot,
    m_axi_awvalid,
    m_axi_awready,
    m_axi_wdata,
    m_axi_wstrb,
    m_axi_wvalid,
    m_axi_wready,
    m_axi_bresp,
    m_axi_bvalid,
    m_axi_bready,
    m_axi_araddr,
    m_axi_arprot,
    m_axi_arvalid,
    m_axi_arready,
    m_axi_rdata,
    m_axi_rresp,
    m_axi_rvalid,
    m_axi_rready,
    s_axi_ctl_awaddr,
    s_axi_ctl_awvalid,
    s_axi_ctl_awready,
    s_axi_ctl_wdata,
    s_axi_ctl_wstrb,
    s_axi_ctl_wvalid,
    s_axi_ctl_wready,
    s_axi_ctl_bresp,
    s_axi_ctl_bvalid,
    s_axi_ctl_bready,
    s_axi_ctl_araddr,
    s_axi_ctl_arvalid,
    s_axi_ctl_arready,
    s_axi_ctl_rdata,
    s_axi_ctl_rresp,
    s_axi_ctl_rvalid,
    s_axi_ctl_rready,
    mi_w_error,
    mi_r_error,
    ip2intc_irpt);
  input aclk;
  input aresetn;
  input [31:0]s_axi_awaddr;
  input [2:0]s_axi_awprot;
  input s_axi_awvalid;
  output s_axi_awready;
  input [31:0]s_axi_wdata;
  input [3:0]s_axi_wstrb;
  input s_axi_wvalid;
  output s_axi_wready;
  output [1:0]s_axi_bresp;
  output s_axi_bvalid;
  input s_axi_bready;
  input [31:0]s_axi_araddr;
  input [2:0]s_axi_arprot;
  input s_axi_arvalid;
  output s_axi_arready;
  output [31:0]s_axi_rdata;
  output [1:0]s_axi_rresp;
  output s_axi_rvalid;
  input s_axi_rready;
  output [31:0]m_axi_awaddr;
  output [2:0]m_axi_awprot;
  output m_axi_awvalid;
  input m_axi_awready;
  output [31:0]m_axi_wdata;
  output [3:0]m_axi_wstrb;
  output m_axi_wvalid;
  input m_axi_wready;
  input [1:0]m_axi_bresp;
  input m_axi_bvalid;
  output m_axi_bready;
  output [31:0]m_axi_araddr;
  output [2:0]m_axi_arprot;
  output m_axi_arvalid;
  input m_axi_arready;
  input [31:0]m_axi_rdata;
  input [1:0]m_axi_rresp;
  input m_axi_rvalid;
  output m_axi_rready;
  input [11:0]s_axi_ctl_awaddr;
  input s_axi_ctl_awvalid;
  output s_axi_ctl_awready;
  input [31:0]s_axi_ctl_wdata;
  input [3:0]s_axi_ctl_wstrb;
  input s_axi_ctl_wvalid;
  output s_axi_ctl_wready;
  output [1:0]s_axi_ctl_bresp;
  output s_axi_ctl_bvalid;
  input s_axi_ctl_bready;
  input [11:0]s_axi_ctl_araddr;
  input s_axi_ctl_arvalid;
  output s_axi_ctl_arready;
  output [31:0]s_axi_ctl_rdata;
  output [1:0]s_axi_ctl_rresp;
  output s_axi_ctl_rvalid;
  input s_axi_ctl_rready;
  output mi_w_error;
  output mi_r_error;
  output ip2intc_irpt;


endmodule

(* X_CORE_INFO = "proc_sys_reset,Vivado 2020.2.2" *) 
module pfm_dynamic_psreset_gate_pr_axil_0
   (slowest_sync_clk,
    ext_reset_in,
    aux_reset_in,
    mb_debug_sys_rst,
    dcm_locked,
    mb_reset,
    bus_struct_reset,
    peripheral_reset,
    interconnect_aresetn,
    peripheral_aresetn);
  input slowest_sync_clk;
  input ext_reset_in;
  input aux_reset_in;
  input mb_debug_sys_rst;
  input dcm_locked;
  output mb_reset;
  output [0:0]bus_struct_reset;
  output [0:0]peripheral_reset;
  output [0:0]interconnect_aresetn;
  output [0:0]peripheral_aresetn;


endmodule

(* X_CORE_INFO = "proc_sys_reset,Vivado 2020.2.2" *) 
module pfm_dynamic_psreset_gate_pr_kernel_0
   (slowest_sync_clk,
    ext_reset_in,
    aux_reset_in,
    mb_debug_sys_rst,
    dcm_locked,
    mb_reset,
    bus_struct_reset,
    peripheral_reset,
    interconnect_aresetn,
    peripheral_aresetn);
  input slowest_sync_clk;
  input ext_reset_in;
  input aux_reset_in;
  input mb_debug_sys_rst;
  input dcm_locked;
  output mb_reset;
  output [0:0]bus_struct_reset;
  output [0:0]peripheral_reset;
  output [0:0]interconnect_aresetn;
  output [0:0]peripheral_aresetn;


endmodule

(* X_CORE_INFO = "proc_sys_reset,Vivado 2020.2.2" *) 
module pfm_dynamic_psreset_gate_pr_shell_ddr_0
   (slowest_sync_clk,
    ext_reset_in,
    aux_reset_in,
    mb_debug_sys_rst,
    dcm_locked,
    mb_reset,
    bus_struct_reset,
    peripheral_reset,
    interconnect_aresetn,
    peripheral_aresetn);
  input slowest_sync_clk;
  input ext_reset_in;
  input aux_reset_in;
  input mb_debug_sys_rst;
  input dcm_locked;
  output mb_reset;
  output [0:0]bus_struct_reset;
  output [0:0]peripheral_reset;
  output [0:0]interconnect_aresetn;
  output [0:0]peripheral_aresetn;


endmodule

(* X_CORE_INFO = "proc_sys_reset,Vivado 2020.2.2" *) 
module pfm_dynamic_psreset_gate_pr_softhub_0
   (slowest_sync_clk,
    ext_reset_in,
    aux_reset_in,
    mb_debug_sys_rst,
    dcm_locked,
    mb_reset,
    bus_struct_reset,
    peripheral_reset,
    interconnect_aresetn,
    peripheral_aresetn);
  input slowest_sync_clk;
  input ext_reset_in;
  input aux_reset_in;
  input mb_debug_sys_rst;
  input dcm_locked;
  output mb_reset;
  output [0:0]bus_struct_reset;
  output [0:0]peripheral_reset;
  output [0:0]interconnect_aresetn;
  output [0:0]peripheral_aresetn;


endmodule

(* X_CORE_INFO = "axi_register_slice_v2_1_24_axi_register_slice,Vivado 2021.1" *) 
module pfm_dynamic_shell_ddr_firewall_reg_0
   (aclk,
    aresetn,
    s_axi_awaddr,
    s_axi_awlen,
    s_axi_awsize,
    s_axi_awburst,
    s_axi_awlock,
    s_axi_awcache,
    s_axi_awprot,
    s_axi_awregion,
    s_axi_awqos,
    s_axi_awvalid,
    s_axi_awready,
    s_axi_wdata,
    s_axi_wstrb,
    s_axi_wlast,
    s_axi_wvalid,
    s_axi_wready,
    s_axi_bresp,
    s_axi_bvalid,
    s_axi_bready,
    s_axi_araddr,
    s_axi_arlen,
    s_axi_arsize,
    s_axi_arburst,
    s_axi_arlock,
    s_axi_arcache,
    s_axi_arprot,
    s_axi_arregion,
    s_axi_arqos,
    s_axi_arvalid,
    s_axi_arready,
    s_axi_rdata,
    s_axi_rresp,
    s_axi_rlast,
    s_axi_rvalid,
    s_axi_rready,
    m_axi_awaddr,
    m_axi_awlen,
    m_axi_awsize,
    m_axi_awburst,
    m_axi_awlock,
    m_axi_awcache,
    m_axi_awprot,
    m_axi_awregion,
    m_axi_awqos,
    m_axi_awvalid,
    m_axi_awready,
    m_axi_wdata,
    m_axi_wstrb,
    m_axi_wlast,
    m_axi_wvalid,
    m_axi_wready,
    m_axi_bresp,
    m_axi_bvalid,
    m_axi_bready,
    m_axi_araddr,
    m_axi_arlen,
    m_axi_arsize,
    m_axi_arburst,
    m_axi_arlock,
    m_axi_arcache,
    m_axi_arprot,
    m_axi_arregion,
    m_axi_arqos,
    m_axi_arvalid,
    m_axi_arready,
    m_axi_rdata,
    m_axi_rresp,
    m_axi_rlast,
    m_axi_rvalid,
    m_axi_rready);
  input aclk;
  input aresetn;
  input [31:0]s_axi_awaddr;
  input [7:0]s_axi_awlen;
  input [2:0]s_axi_awsize;
  input [1:0]s_axi_awburst;
  input [0:0]s_axi_awlock;
  input [3:0]s_axi_awcache;
  input [2:0]s_axi_awprot;
  input [3:0]s_axi_awregion;
  input [3:0]s_axi_awqos;
  input s_axi_awvalid;
  output s_axi_awready;
  input [511:0]s_axi_wdata;
  input [63:0]s_axi_wstrb;
  input s_axi_wlast;
  input s_axi_wvalid;
  output s_axi_wready;
  output [1:0]s_axi_bresp;
  output s_axi_bvalid;
  input s_axi_bready;
  input [31:0]s_axi_araddr;
  input [7:0]s_axi_arlen;
  input [2:0]s_axi_arsize;
  input [1:0]s_axi_arburst;
  input [0:0]s_axi_arlock;
  input [3:0]s_axi_arcache;
  input [2:0]s_axi_arprot;
  input [3:0]s_axi_arregion;
  input [3:0]s_axi_arqos;
  input s_axi_arvalid;
  output s_axi_arready;
  output [511:0]s_axi_rdata;
  output [1:0]s_axi_rresp;
  output s_axi_rlast;
  output s_axi_rvalid;
  input s_axi_rready;
  output [31:0]m_axi_awaddr;
  output [7:0]m_axi_awlen;
  output [2:0]m_axi_awsize;
  output [1:0]m_axi_awburst;
  output [0:0]m_axi_awlock;
  output [3:0]m_axi_awcache;
  output [2:0]m_axi_awprot;
  output [3:0]m_axi_awregion;
  output [3:0]m_axi_awqos;
  output m_axi_awvalid;
  input m_axi_awready;
  output [511:0]m_axi_wdata;
  output [63:0]m_axi_wstrb;
  output m_axi_wlast;
  output m_axi_wvalid;
  input m_axi_wready;
  input [1:0]m_axi_bresp;
  input m_axi_bvalid;
  output m_axi_bready;
  output [31:0]m_axi_araddr;
  output [7:0]m_axi_arlen;
  output [2:0]m_axi_arsize;
  output [1:0]m_axi_arburst;
  output [0:0]m_axi_arlock;
  output [3:0]m_axi_arcache;
  output [2:0]m_axi_arprot;
  output [3:0]m_axi_arregion;
  output [3:0]m_axi_arqos;
  output m_axi_arvalid;
  input m_axi_arready;
  input [511:0]m_axi_rdata;
  input [1:0]m_axi_rresp;
  input m_axi_rlast;
  input m_axi_rvalid;
  output m_axi_rready;


endmodule

(* X_CORE_INFO = "axi_firewall_v1_1_3_top,Vivado 2021.1" *) 
module pfm_dynamic_shell_ddr_reverse_firewall_0
   (aclk,
    aresetn,
    s_axi_awaddr,
    s_axi_awlen,
    s_axi_awsize,
    s_axi_awburst,
    s_axi_awlock,
    s_axi_awcache,
    s_axi_awprot,
    s_axi_awqos,
    s_axi_awregion,
    s_axi_awvalid,
    s_axi_awready,
    s_axi_wdata,
    s_axi_wstrb,
    s_axi_wlast,
    s_axi_wvalid,
    s_axi_wready,
    s_axi_bresp,
    s_axi_bvalid,
    s_axi_bready,
    s_axi_araddr,
    s_axi_arlen,
    s_axi_arsize,
    s_axi_arburst,
    s_axi_arlock,
    s_axi_arcache,
    s_axi_arprot,
    s_axi_arqos,
    s_axi_arregion,
    s_axi_arvalid,
    s_axi_arready,
    s_axi_rdata,
    s_axi_rresp,
    s_axi_rlast,
    s_axi_rvalid,
    s_axi_rready,
    m_axi_awaddr,
    m_axi_awlen,
    m_axi_awsize,
    m_axi_awburst,
    m_axi_awlock,
    m_axi_awcache,
    m_axi_awprot,
    m_axi_awqos,
    m_axi_awregion,
    m_axi_awvalid,
    m_axi_awready,
    m_axi_wdata,
    m_axi_wstrb,
    m_axi_wlast,
    m_axi_wvalid,
    m_axi_wready,
    m_axi_bresp,
    m_axi_bvalid,
    m_axi_bready,
    m_axi_araddr,
    m_axi_arlen,
    m_axi_arsize,
    m_axi_arburst,
    m_axi_arlock,
    m_axi_arcache,
    m_axi_arprot,
    m_axi_arqos,
    m_axi_arregion,
    m_axi_arvalid,
    m_axi_arready,
    m_axi_rdata,
    m_axi_rresp,
    m_axi_rlast,
    m_axi_rvalid,
    m_axi_rready,
    s_axi_ctl_awaddr,
    s_axi_ctl_awvalid,
    s_axi_ctl_awready,
    s_axi_ctl_wdata,
    s_axi_ctl_wstrb,
    s_axi_ctl_wvalid,
    s_axi_ctl_wready,
    s_axi_ctl_bresp,
    s_axi_ctl_bvalid,
    s_axi_ctl_bready,
    s_axi_ctl_araddr,
    s_axi_ctl_arvalid,
    s_axi_ctl_arready,
    s_axi_ctl_rdata,
    s_axi_ctl_rresp,
    s_axi_ctl_rvalid,
    s_axi_ctl_rready,
    si_w_error,
    si_r_error,
    ip2intc_irpt);
  input aclk;
  input aresetn;
  input [31:0]s_axi_awaddr;
  input [7:0]s_axi_awlen;
  input [2:0]s_axi_awsize;
  input [1:0]s_axi_awburst;
  input [0:0]s_axi_awlock;
  input [3:0]s_axi_awcache;
  input [2:0]s_axi_awprot;
  input [3:0]s_axi_awqos;
  input [3:0]s_axi_awregion;
  input s_axi_awvalid;
  output s_axi_awready;
  input [511:0]s_axi_wdata;
  input [63:0]s_axi_wstrb;
  input s_axi_wlast;
  input s_axi_wvalid;
  output s_axi_wready;
  output [1:0]s_axi_bresp;
  output s_axi_bvalid;
  input s_axi_bready;
  input [31:0]s_axi_araddr;
  input [7:0]s_axi_arlen;
  input [2:0]s_axi_arsize;
  input [1:0]s_axi_arburst;
  input [0:0]s_axi_arlock;
  input [3:0]s_axi_arcache;
  input [2:0]s_axi_arprot;
  input [3:0]s_axi_arqos;
  input [3:0]s_axi_arregion;
  input s_axi_arvalid;
  output s_axi_arready;
  output [511:0]s_axi_rdata;
  output [1:0]s_axi_rresp;
  output s_axi_rlast;
  output s_axi_rvalid;
  input s_axi_rready;
  output [31:0]m_axi_awaddr;
  output [7:0]m_axi_awlen;
  output [2:0]m_axi_awsize;
  output [1:0]m_axi_awburst;
  output [0:0]m_axi_awlock;
  output [3:0]m_axi_awcache;
  output [2:0]m_axi_awprot;
  output [3:0]m_axi_awqos;
  output [3:0]m_axi_awregion;
  output m_axi_awvalid;
  input m_axi_awready;
  output [511:0]m_axi_wdata;
  output [63:0]m_axi_wstrb;
  output m_axi_wlast;
  output m_axi_wvalid;
  input m_axi_wready;
  input [1:0]m_axi_bresp;
  input m_axi_bvalid;
  output m_axi_bready;
  output [31:0]m_axi_araddr;
  output [7:0]m_axi_arlen;
  output [2:0]m_axi_arsize;
  output [1:0]m_axi_arburst;
  output [0:0]m_axi_arlock;
  output [3:0]m_axi_arcache;
  output [2:0]m_axi_arprot;
  output [3:0]m_axi_arqos;
  output [3:0]m_axi_arregion;
  output m_axi_arvalid;
  input m_axi_arready;
  input [511:0]m_axi_rdata;
  input [1:0]m_axi_rresp;
  input m_axi_rlast;
  input m_axi_rvalid;
  output m_axi_rready;
  input [11:0]s_axi_ctl_awaddr;
  input s_axi_ctl_awvalid;
  output s_axi_ctl_awready;
  input [31:0]s_axi_ctl_wdata;
  input [3:0]s_axi_ctl_wstrb;
  input s_axi_ctl_wvalid;
  output s_axi_ctl_wready;
  output [1:0]s_axi_ctl_bresp;
  output s_axi_ctl_bvalid;
  input s_axi_ctl_bready;
  input [11:0]s_axi_ctl_araddr;
  input s_axi_ctl_arvalid;
  output s_axi_ctl_arready;
  output [31:0]s_axi_ctl_rdata;
  output [1:0]s_axi_ctl_rresp;
  output s_axi_ctl_rvalid;
  input s_axi_ctl_rready;
  output si_w_error;
  output si_r_error;
  output ip2intc_irpt;


endmodule

(* X_CORE_INFO = "design_1,Vivado 2021.1" *) 
module pfm_dynamic_uninet_rx_0
   (cam_mem_aclk,
    cam_mem_aresetn,
    m_axis_tdata,
    m_axis_tkeep,
    m_axis_tlast,
    m_axis_tready,
    m_axis_tvalid,
    s_axi_aclk,
    s_axi_araddr,
    s_axi_aresetn,
    s_axi_arready,
    s_axi_arvalid,
    s_axi_awaddr,
    s_axi_awready,
    s_axi_awvalid,
    s_axi_bready,
    s_axi_bresp,
    s_axi_bvalid,
    s_axi_rdata,
    s_axi_rready,
    s_axi_rresp,
    s_axi_rvalid,
    s_axi_wdata,
    s_axi_wready,
    s_axi_wstrb,
    s_axi_wvalid,
    s_axis_aclk,
    s_axis_aresetn,
    s_axis_tdata,
    s_axis_tkeep,
    s_axis_tlast,
    s_axis_tready,
    s_axis_tvalid);
  input cam_mem_aclk;
  input cam_mem_aresetn;
  output [511:0]m_axis_tdata;
  output [63:0]m_axis_tkeep;
  output m_axis_tlast;
  input m_axis_tready;
  output m_axis_tvalid;
  input s_axi_aclk;
  input [12:0]s_axi_araddr;
  input s_axi_aresetn;
  output s_axi_arready;
  input s_axi_arvalid;
  input [12:0]s_axi_awaddr;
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

(* X_CORE_INFO = "design_1,Vivado 2021.1" *) 
module pfm_dynamic_uninet_tx_0
   (cam_mem_aclk,
    cam_mem_aresetn,
    m_axis_tdata,
    m_axis_tkeep,
    m_axis_tlast,
    m_axis_tready,
    m_axis_tvalid,
    s_axi_aclk,
    s_axi_araddr,
    s_axi_aresetn,
    s_axi_arready,
    s_axi_arvalid,
    s_axi_awaddr,
    s_axi_awready,
    s_axi_awvalid,
    s_axi_bready,
    s_axi_bresp,
    s_axi_bvalid,
    s_axi_rdata,
    s_axi_rready,
    s_axi_rresp,
    s_axi_rvalid,
    s_axi_wdata,
    s_axi_wready,
    s_axi_wstrb,
    s_axi_wvalid,
    s_axis_aclk,
    s_axis_aresetn,
    s_axis_tdata,
    s_axis_tkeep,
    s_axis_tlast,
    s_axis_tready,
    s_axis_tvalid);
  input cam_mem_aclk;
  input cam_mem_aresetn;
  output [511:0]m_axis_tdata;
  output [63:0]m_axis_tkeep;
  output m_axis_tlast;
  input m_axis_tready;
  output m_axis_tvalid;
  input s_axi_aclk;
  input [12:0]s_axi_araddr;
  input s_axi_aresetn;
  output s_axi_arready;
  input s_axi_arvalid;
  input [12:0]s_axi_awaddr;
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

(* X_CORE_INFO = "util_reduced_logic_v2_0_4_util_reduced_logic,Vivado 2020.2.2" *) 
module pfm_dynamic_util_reduced_logic_0_0
   (Op1,
    Res);
  input [2:0]Op1;
  output Res;


endmodule

(* X_CORE_INFO = "util_reduced_logic_v2_0_4_util_reduced_logic,Vivado 2020.2.2" *) 
module pfm_dynamic_util_reduced_logic_1_0
   (Op1,
    Res);
  input [2:0]Op1;
  output Res;


endmodule

(* X_CORE_INFO = "softhub_egress,Vivado 2021.1" *) 
module pfm_dynamic_vnr2p_0
   (clk_plugin,
    rst_plugin_n,
    clk_slice,
    rst_slice_n,
    axil_aclk,
    axil_aresetn,
    axil_awaddr,
    axil_awprot,
    axil_awvalid,
    axil_awready,
    axil_wdata,
    axil_wstrb,
    axil_wvalid,
    axil_wready,
    axil_bresp,
    axil_bvalid,
    axil_bready,
    axil_araddr,
    axil_arprot,
    axil_arvalid,
    axil_arready,
    axil_rdata,
    axil_rresp,
    axil_rvalid,
    axil_rready,
    icsb_af,
    icsb_vld,
    icsb_chan,
    icsb_err,
    icsb_eop_mty,
    icsb_eop,
    icsb_sop,
    icsb_data,
    dcm_af,
    dcm_vld,
    dcm_mtype,
    dcm_meop,
    dcm_msop,
    dcm_mdata,
    kernel0_tready,
    kernel0_tvalid,
    kernel0_tdata,
    kernel0_tkeep,
    kernel0_tlast);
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
  output [0:0]icsb_af;
  input icsb_vld;
  input [0:0]icsb_chan;
  input [1:0]icsb_err;
  input [5:0]icsb_eop_mty;
  input icsb_eop;
  input icsb_sop;
  input [511:0]icsb_data;
  input dcm_af;
  output dcm_vld;
  output [3:0]dcm_mtype;
  output dcm_meop;
  output dcm_msop;
  output [15:0]dcm_mdata;
  input kernel0_tready;
  output kernel0_tvalid;
  output [511:0]kernel0_tdata;
  output [63:0]kernel0_tkeep;
  output kernel0_tlast;


endmodule

(* X_CORE_INFO = "softhub_egress,Vivado 2021.1" *) 
module pfm_dynamic_vnt2p_0
   (clk_plugin,
    rst_plugin_n,
    clk_slice,
    rst_slice_n,
    axil_aclk,
    axil_aresetn,
    axil_awaddr,
    axil_awprot,
    axil_awvalid,
    axil_awready,
    axil_wdata,
    axil_wstrb,
    axil_wvalid,
    axil_wready,
    axil_bresp,
    axil_bvalid,
    axil_bready,
    axil_araddr,
    axil_arprot,
    axil_arvalid,
    axil_arready,
    axil_rdata,
    axil_rresp,
    axil_rvalid,
    axil_rready,
    icsb_af,
    icsb_vld,
    icsb_chan,
    icsb_err,
    icsb_eop_mty,
    icsb_eop,
    icsb_sop,
    icsb_data,
    dcm_af,
    dcm_vld,
    dcm_mtype,
    dcm_meop,
    dcm_msop,
    dcm_mdata,
    kernel0_tready,
    kernel0_tvalid,
    kernel0_tdata,
    kernel0_tkeep,
    kernel0_tlast);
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
  output [0:0]icsb_af;
  input icsb_vld;
  input [0:0]icsb_chan;
  input [1:0]icsb_err;
  input [5:0]icsb_eop_mty;
  input icsb_eop;
  input icsb_sop;
  input [511:0]icsb_data;
  input dcm_af;
  output dcm_vld;
  output [3:0]dcm_mtype;
  output dcm_meop;
  output dcm_msop;
  output [15:0]dcm_mdata;
  input kernel0_tready;
  output kernel0_tvalid;
  output [511:0]kernel0_tdata;
  output [63:0]kernel0_tkeep;
  output kernel0_tlast;


endmodule

(* X_CORE_INFO = "axi_crossbar_v2_1_25_axi_crossbar,Vivado 2021.1" *) 
module pfm_dynamic_xbar_0
   (aclk,
    aresetn,
    s_axi_awaddr,
    s_axi_awprot,
    s_axi_awvalid,
    s_axi_awready,
    s_axi_wdata,
    s_axi_wstrb,
    s_axi_wvalid,
    s_axi_wready,
    s_axi_bresp,
    s_axi_bvalid,
    s_axi_bready,
    s_axi_araddr,
    s_axi_arprot,
    s_axi_arvalid,
    s_axi_arready,
    s_axi_rdata,
    s_axi_rresp,
    s_axi_rvalid,
    s_axi_rready,
    m_axi_awaddr,
    m_axi_awprot,
    m_axi_awvalid,
    m_axi_awready,
    m_axi_wdata,
    m_axi_wstrb,
    m_axi_wvalid,
    m_axi_wready,
    m_axi_bresp,
    m_axi_bvalid,
    m_axi_bready,
    m_axi_araddr,
    m_axi_arprot,
    m_axi_arvalid,
    m_axi_arready,
    m_axi_rdata,
    m_axi_rresp,
    m_axi_rvalid,
    m_axi_rready);
  input aclk;
  input aresetn;
  input [31:0]s_axi_awaddr;
  input [2:0]s_axi_awprot;
  input [0:0]s_axi_awvalid;
  output [0:0]s_axi_awready;
  input [31:0]s_axi_wdata;
  input [3:0]s_axi_wstrb;
  input [0:0]s_axi_wvalid;
  output [0:0]s_axi_wready;
  output [1:0]s_axi_bresp;
  output [0:0]s_axi_bvalid;
  input [0:0]s_axi_bready;
  input [31:0]s_axi_araddr;
  input [2:0]s_axi_arprot;
  input [0:0]s_axi_arvalid;
  output [0:0]s_axi_arready;
  output [31:0]s_axi_rdata;
  output [1:0]s_axi_rresp;
  output [0:0]s_axi_rvalid;
  input [0:0]s_axi_rready;
  output [287:0]m_axi_awaddr;
  output [26:0]m_axi_awprot;
  output [8:0]m_axi_awvalid;
  input [8:0]m_axi_awready;
  output [287:0]m_axi_wdata;
  output [35:0]m_axi_wstrb;
  output [8:0]m_axi_wvalid;
  input [8:0]m_axi_wready;
  input [17:0]m_axi_bresp;
  input [8:0]m_axi_bvalid;
  output [8:0]m_axi_bready;
  output [287:0]m_axi_araddr;
  output [26:0]m_axi_arprot;
  output [8:0]m_axi_arvalid;
  input [8:0]m_axi_arready;
  input [287:0]m_axi_rdata;
  input [17:0]m_axi_rresp;
  input [8:0]m_axi_rvalid;
  output [8:0]m_axi_rready;


endmodule

(* X_CORE_INFO = "axi_crossbar_v2_1_25_axi_crossbar,Vivado 2021.1" *) 
module pfm_dynamic_xbar_1
   (aclk,
    aresetn,
    s_axi_awaddr,
    s_axi_awprot,
    s_axi_awvalid,
    s_axi_awready,
    s_axi_wdata,
    s_axi_wstrb,
    s_axi_wvalid,
    s_axi_wready,
    s_axi_bresp,
    s_axi_bvalid,
    s_axi_bready,
    s_axi_araddr,
    s_axi_arprot,
    s_axi_arvalid,
    s_axi_arready,
    s_axi_rdata,
    s_axi_rresp,
    s_axi_rvalid,
    s_axi_rready,
    m_axi_awaddr,
    m_axi_awprot,
    m_axi_awvalid,
    m_axi_awready,
    m_axi_wdata,
    m_axi_wstrb,
    m_axi_wvalid,
    m_axi_wready,
    m_axi_bresp,
    m_axi_bvalid,
    m_axi_bready,
    m_axi_araddr,
    m_axi_arprot,
    m_axi_arvalid,
    m_axi_arready,
    m_axi_rdata,
    m_axi_rresp,
    m_axi_rvalid,
    m_axi_rready);
  input aclk;
  input aresetn;
  input [31:0]s_axi_awaddr;
  input [2:0]s_axi_awprot;
  input [0:0]s_axi_awvalid;
  output [0:0]s_axi_awready;
  input [31:0]s_axi_wdata;
  input [3:0]s_axi_wstrb;
  input [0:0]s_axi_wvalid;
  output [0:0]s_axi_wready;
  output [1:0]s_axi_bresp;
  output [0:0]s_axi_bvalid;
  input [0:0]s_axi_bready;
  input [31:0]s_axi_araddr;
  input [2:0]s_axi_arprot;
  input [0:0]s_axi_arvalid;
  output [0:0]s_axi_arready;
  output [31:0]s_axi_rdata;
  output [1:0]s_axi_rresp;
  output [0:0]s_axi_rvalid;
  input [0:0]s_axi_rready;
  output [95:0]m_axi_awaddr;
  output [8:0]m_axi_awprot;
  output [2:0]m_axi_awvalid;
  input [2:0]m_axi_awready;
  output [95:0]m_axi_wdata;
  output [11:0]m_axi_wstrb;
  output [2:0]m_axi_wvalid;
  input [2:0]m_axi_wready;
  input [5:0]m_axi_bresp;
  input [2:0]m_axi_bvalid;
  output [2:0]m_axi_bready;
  output [95:0]m_axi_araddr;
  output [8:0]m_axi_arprot;
  output [2:0]m_axi_arvalid;
  input [2:0]m_axi_arready;
  input [95:0]m_axi_rdata;
  input [5:0]m_axi_rresp;
  input [2:0]m_axi_rvalid;
  output [2:0]m_axi_rready;


endmodule

(* CHECK_LICENSE_TYPE = "pfm_dynamic_xlconcat_0_0,xlconcat_v2_1_4_xlconcat,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* X_CORE_INFO = "xlconcat_v2_1_4_xlconcat,Vivado 2020.2.2" *) 
module pfm_dynamic_xlconcat_0_0
   (In0,
    In1,
    In2,
    dout);
  input [0:0]In0;
  input [0:0]In1;
  input [0:0]In2;
  output [2:0]dout;

  wire [0:0]In0;
  wire [0:0]In1;
  wire [0:0]In2;

  assign dout[2] = In2;
  assign dout[1] = In1;
  assign dout[0] = In0;
endmodule

(* CHECK_LICENSE_TYPE = "pfm_dynamic_xlconcat_1_0,xlconcat_v2_1_4_xlconcat,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* X_CORE_INFO = "xlconcat_v2_1_4_xlconcat,Vivado 2020.2.2" *) 
module pfm_dynamic_xlconcat_1_0
   (In0,
    In1,
    In2,
    dout);
  input [0:0]In0;
  input [0:0]In1;
  input [0:0]In2;
  output [2:0]dout;

  wire [0:0]In0;
  wire [0:0]In1;
  wire [0:0]In2;

  assign dout[2] = In2;
  assign dout[1] = In1;
  assign dout[0] = In0;
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
