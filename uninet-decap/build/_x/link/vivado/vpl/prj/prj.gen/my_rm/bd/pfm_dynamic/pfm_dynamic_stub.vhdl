-- Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2021.1 (lin64) Build 3247384 Thu Jun 10 19:36:07 MDT 2021
-- Date        : Wed Jan 18 02:57:50 2023
-- Host        : escad-smartnic-000 running 64-bit Ubuntu 20.04.5 LTS
-- Command     : write_vhdl -force -mode synth_stub
--               /home/yuanm2/project/smartnic_plugin_developer_kit-v1.0.0-7.213/example_plugins/uninet-decap/build/_x/link/vivado/vpl/prj/prj.gen/my_rm/bd/pfm_dynamic/pfm_dynamic_stub.vhdl
-- Design      : pfm_dynamic
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xcu26-vsva1365-2LV-e
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity pfm_dynamic is
  Port ( 
    axil_clk_locked : in STD_LOGIC;
    clkwiz_kernel_clk_out1 : in STD_LOGIC;
    ddr0_clk : in STD_LOGIC;
    ddr0_resetn : in STD_LOGIC;
    m0_bscan_bscanid_en : in STD_LOGIC;
    m0_bscan_capture : in STD_LOGIC;
    m0_bscan_drck : in STD_LOGIC;
    m0_bscan_reset : in STD_LOGIC;
    m0_bscan_runtest : in STD_LOGIC;
    m0_bscan_sel : in STD_LOGIC;
    m0_bscan_shift : in STD_LOGIC;
    m0_bscan_tck : in STD_LOGIC;
    m0_bscan_tdi : in STD_LOGIC;
    m0_bscan_tdo : out STD_LOGIC;
    m0_bscan_tms : in STD_LOGIC;
    m0_bscan_update : in STD_LOGIC;
    mae2p_dcm_dcm_af : in STD_LOGIC;
    mae2p_dcm_dcm_mdata : out STD_LOGIC_VECTOR ( 15 downto 0 );
    mae2p_dcm_dcm_meop : out STD_LOGIC;
    mae2p_dcm_dcm_msop : out STD_LOGIC;
    mae2p_dcm_dcm_mtype : out STD_LOGIC_VECTOR ( 3 downto 0 );
    mae2p_dcm_dcm_vld : out STD_LOGIC;
    mae2p_icsb_icsb_af : out STD_LOGIC_VECTOR ( 0 to 0 );
    mae2p_icsb_icsb_chan : in STD_LOGIC_VECTOR ( 0 to 0 );
    mae2p_icsb_icsb_data : in STD_LOGIC_VECTOR ( 1023 downto 0 );
    mae2p_icsb_icsb_eop : in STD_LOGIC;
    mae2p_icsb_icsb_eop_mty : in STD_LOGIC_VECTOR ( 6 downto 0 );
    mae2p_icsb_icsb_err : in STD_LOGIC_VECTOR ( 1 downto 0 );
    mae2p_icsb_icsb_sop : in STD_LOGIC;
    mae2p_icsb_icsb_vld : in STD_LOGIC;
    p2mae_icsb_icsb_af : in STD_LOGIC_VECTOR ( 0 to 0 );
    p2mae_icsb_icsb_chan : out STD_LOGIC_VECTOR ( 0 to 0 );
    p2mae_icsb_icsb_data : out STD_LOGIC_VECTOR ( 1023 downto 0 );
    p2mae_icsb_icsb_eop : out STD_LOGIC;
    p2mae_icsb_icsb_eop_mty : out STD_LOGIC_VECTOR ( 6 downto 0 );
    p2mae_icsb_icsb_err : out STD_LOGIC_VECTOR ( 1 downto 0 );
    p2mae_icsb_icsb_sop : out STD_LOGIC;
    p2mae_icsb_icsb_vld : out STD_LOGIC;
    p2mae_rd_notify_notify_msg : in STD_LOGIC_VECTOR ( 5 downto 0 );
    p2mae_rd_notify_notify_vld : in STD_LOGIC;
    p2mae_wr_notify_notify_msg : out STD_LOGIC_VECTOR ( 19 downto 0 );
    p2mae_wr_notify_notify_vld : out STD_LOGIC;
    p2vnr_icsb_icsb_af : in STD_LOGIC_VECTOR ( 1 downto 0 );
    p2vnr_icsb_icsb_chan : out STD_LOGIC_VECTOR ( 0 to 0 );
    p2vnr_icsb_icsb_data : out STD_LOGIC_VECTOR ( 511 downto 0 );
    p2vnr_icsb_icsb_eop : out STD_LOGIC;
    p2vnr_icsb_icsb_eop_mty : out STD_LOGIC_VECTOR ( 5 downto 0 );
    p2vnr_icsb_icsb_err : out STD_LOGIC_VECTOR ( 1 downto 0 );
    p2vnr_icsb_icsb_sop : out STD_LOGIC;
    p2vnr_icsb_icsb_vld : out STD_LOGIC;
    p2vnr_rd_notify_notify_msg : in STD_LOGIC_VECTOR ( 5 downto 0 );
    p2vnr_rd_notify_notify_vld : in STD_LOGIC;
    p2vnr_wr_notify_notify_msg : out STD_LOGIC_VECTOR ( 19 downto 0 );
    p2vnr_wr_notify_notify_vld : out STD_LOGIC;
    p2vnt_icsb_icsb_af : in STD_LOGIC_VECTOR ( 0 to 0 );
    p2vnt_icsb_icsb_chan : out STD_LOGIC_VECTOR ( 0 to 0 );
    p2vnt_icsb_icsb_data : out STD_LOGIC_VECTOR ( 511 downto 0 );
    p2vnt_icsb_icsb_eop : out STD_LOGIC;
    p2vnt_icsb_icsb_eop_mty : out STD_LOGIC_VECTOR ( 5 downto 0 );
    p2vnt_icsb_icsb_err : out STD_LOGIC_VECTOR ( 1 downto 0 );
    p2vnt_icsb_icsb_sop : out STD_LOGIC;
    p2vnt_icsb_icsb_vld : out STD_LOGIC;
    p2vnt_rd_notify_notify_msg : in STD_LOGIC_VECTOR ( 5 downto 0 );
    p2vnt_rd_notify_notify_vld : in STD_LOGIC;
    p2vnt_wr_notify_notify_msg : out STD_LOGIC_VECTOR ( 19 downto 0 );
    p2vnt_wr_notify_notify_vld : out STD_LOGIC;
    plugin_axil_aclk : in STD_LOGIC;
    plugin_cfg_axil_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    plugin_cfg_axil_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    plugin_cfg_axil_arready : out STD_LOGIC_VECTOR ( 0 to 0 );
    plugin_cfg_axil_arvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    plugin_cfg_axil_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    plugin_cfg_axil_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    plugin_cfg_axil_awready : out STD_LOGIC_VECTOR ( 0 to 0 );
    plugin_cfg_axil_awvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    plugin_cfg_axil_bready : in STD_LOGIC_VECTOR ( 0 to 0 );
    plugin_cfg_axil_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    plugin_cfg_axil_bvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    plugin_cfg_axil_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    plugin_cfg_axil_rready : in STD_LOGIC_VECTOR ( 0 to 0 );
    plugin_cfg_axil_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    plugin_cfg_axil_rvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    plugin_cfg_axil_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    plugin_cfg_axil_wready : out STD_LOGIC_VECTOR ( 0 to 0 );
    plugin_cfg_axil_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    plugin_cfg_axil_wvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    plugin_clk_locked : in STD_LOGIC;
    plugin_fw_intr : out STD_LOGIC;
    reset_kernel_pr : in STD_LOGIC;
    shell_ddr_M00_AXI_araddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    shell_ddr_M00_AXI_arburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    shell_ddr_M00_AXI_arcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    shell_ddr_M00_AXI_arlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    shell_ddr_M00_AXI_arlock : out STD_LOGIC_VECTOR ( 0 to 0 );
    shell_ddr_M00_AXI_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    shell_ddr_M00_AXI_arqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    shell_ddr_M00_AXI_arready : in STD_LOGIC;
    shell_ddr_M00_AXI_arregion : out STD_LOGIC_VECTOR ( 3 downto 0 );
    shell_ddr_M00_AXI_arsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    shell_ddr_M00_AXI_arvalid : out STD_LOGIC;
    shell_ddr_M00_AXI_awaddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    shell_ddr_M00_AXI_awburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    shell_ddr_M00_AXI_awcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    shell_ddr_M00_AXI_awlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    shell_ddr_M00_AXI_awlock : out STD_LOGIC_VECTOR ( 0 to 0 );
    shell_ddr_M00_AXI_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    shell_ddr_M00_AXI_awqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    shell_ddr_M00_AXI_awready : in STD_LOGIC;
    shell_ddr_M00_AXI_awregion : out STD_LOGIC_VECTOR ( 3 downto 0 );
    shell_ddr_M00_AXI_awsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    shell_ddr_M00_AXI_awvalid : out STD_LOGIC;
    shell_ddr_M00_AXI_bready : out STD_LOGIC;
    shell_ddr_M00_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    shell_ddr_M00_AXI_bvalid : in STD_LOGIC;
    shell_ddr_M00_AXI_rdata : in STD_LOGIC_VECTOR ( 511 downto 0 );
    shell_ddr_M00_AXI_rlast : in STD_LOGIC;
    shell_ddr_M00_AXI_rready : out STD_LOGIC;
    shell_ddr_M00_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    shell_ddr_M00_AXI_rvalid : in STD_LOGIC;
    shell_ddr_M00_AXI_wdata : out STD_LOGIC_VECTOR ( 511 downto 0 );
    shell_ddr_M00_AXI_wlast : out STD_LOGIC;
    shell_ddr_M00_AXI_wready : in STD_LOGIC;
    shell_ddr_M00_AXI_wstrb : out STD_LOGIC_VECTOR ( 63 downto 0 );
    shell_ddr_M00_AXI_wvalid : out STD_LOGIC;
    shell_ddr_reverse_fw_intr : out STD_LOGIC;
    slice_clk : in STD_LOGIC;
    slice_clk_locked : in STD_LOGIC;
    softhub_rst_n : in STD_LOGIC;
    vnr2p_dcm_dcm_af : in STD_LOGIC;
    vnr2p_dcm_dcm_mdata : out STD_LOGIC_VECTOR ( 15 downto 0 );
    vnr2p_dcm_dcm_meop : out STD_LOGIC;
    vnr2p_dcm_dcm_msop : out STD_LOGIC;
    vnr2p_dcm_dcm_mtype : out STD_LOGIC_VECTOR ( 3 downto 0 );
    vnr2p_dcm_dcm_vld : out STD_LOGIC;
    vnr2p_icsb_icsb_af : out STD_LOGIC_VECTOR ( 0 to 0 );
    vnr2p_icsb_icsb_chan : in STD_LOGIC_VECTOR ( 0 to 0 );
    vnr2p_icsb_icsb_data : in STD_LOGIC_VECTOR ( 511 downto 0 );
    vnr2p_icsb_icsb_eop : in STD_LOGIC;
    vnr2p_icsb_icsb_eop_mty : in STD_LOGIC_VECTOR ( 5 downto 0 );
    vnr2p_icsb_icsb_err : in STD_LOGIC_VECTOR ( 1 downto 0 );
    vnr2p_icsb_icsb_sop : in STD_LOGIC;
    vnr2p_icsb_icsb_vld : in STD_LOGIC;
    vnt2p_dcm_dcm_af : in STD_LOGIC;
    vnt2p_dcm_dcm_mdata : out STD_LOGIC_VECTOR ( 15 downto 0 );
    vnt2p_dcm_dcm_meop : out STD_LOGIC;
    vnt2p_dcm_dcm_msop : out STD_LOGIC;
    vnt2p_dcm_dcm_mtype : out STD_LOGIC_VECTOR ( 3 downto 0 );
    vnt2p_dcm_dcm_vld : out STD_LOGIC;
    vnt2p_icsb_icsb_af : out STD_LOGIC_VECTOR ( 0 to 0 );
    vnt2p_icsb_icsb_chan : in STD_LOGIC_VECTOR ( 0 to 0 );
    vnt2p_icsb_icsb_data : in STD_LOGIC_VECTOR ( 511 downto 0 );
    vnt2p_icsb_icsb_eop : in STD_LOGIC;
    vnt2p_icsb_icsb_eop_mty : in STD_LOGIC_VECTOR ( 5 downto 0 );
    vnt2p_icsb_icsb_err : in STD_LOGIC_VECTOR ( 1 downto 0 );
    vnt2p_icsb_icsb_sop : in STD_LOGIC;
    vnt2p_icsb_icsb_vld : in STD_LOGIC
  );

end pfm_dynamic;

architecture stub of pfm_dynamic is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "axil_clk_locked,clkwiz_kernel_clk_out1,ddr0_clk,ddr0_resetn,m0_bscan_bscanid_en,m0_bscan_capture,m0_bscan_drck,m0_bscan_reset,m0_bscan_runtest,m0_bscan_sel,m0_bscan_shift,m0_bscan_tck,m0_bscan_tdi,m0_bscan_tdo,m0_bscan_tms,m0_bscan_update,mae2p_dcm_dcm_af,mae2p_dcm_dcm_mdata[15:0],mae2p_dcm_dcm_meop,mae2p_dcm_dcm_msop,mae2p_dcm_dcm_mtype[3:0],mae2p_dcm_dcm_vld,mae2p_icsb_icsb_af[0:0],mae2p_icsb_icsb_chan[0:0],mae2p_icsb_icsb_data[1023:0],mae2p_icsb_icsb_eop,mae2p_icsb_icsb_eop_mty[6:0],mae2p_icsb_icsb_err[1:0],mae2p_icsb_icsb_sop,mae2p_icsb_icsb_vld,p2mae_icsb_icsb_af[0:0],p2mae_icsb_icsb_chan[0:0],p2mae_icsb_icsb_data[1023:0],p2mae_icsb_icsb_eop,p2mae_icsb_icsb_eop_mty[6:0],p2mae_icsb_icsb_err[1:0],p2mae_icsb_icsb_sop,p2mae_icsb_icsb_vld,p2mae_rd_notify_notify_msg[5:0],p2mae_rd_notify_notify_vld,p2mae_wr_notify_notify_msg[19:0],p2mae_wr_notify_notify_vld,p2vnr_icsb_icsb_af[1:0],p2vnr_icsb_icsb_chan[0:0],p2vnr_icsb_icsb_data[511:0],p2vnr_icsb_icsb_eop,p2vnr_icsb_icsb_eop_mty[5:0],p2vnr_icsb_icsb_err[1:0],p2vnr_icsb_icsb_sop,p2vnr_icsb_icsb_vld,p2vnr_rd_notify_notify_msg[5:0],p2vnr_rd_notify_notify_vld,p2vnr_wr_notify_notify_msg[19:0],p2vnr_wr_notify_notify_vld,p2vnt_icsb_icsb_af[0:0],p2vnt_icsb_icsb_chan[0:0],p2vnt_icsb_icsb_data[511:0],p2vnt_icsb_icsb_eop,p2vnt_icsb_icsb_eop_mty[5:0],p2vnt_icsb_icsb_err[1:0],p2vnt_icsb_icsb_sop,p2vnt_icsb_icsb_vld,p2vnt_rd_notify_notify_msg[5:0],p2vnt_rd_notify_notify_vld,p2vnt_wr_notify_notify_msg[19:0],p2vnt_wr_notify_notify_vld,plugin_axil_aclk,plugin_cfg_axil_araddr[31:0],plugin_cfg_axil_arprot[2:0],plugin_cfg_axil_arready[0:0],plugin_cfg_axil_arvalid[0:0],plugin_cfg_axil_awaddr[31:0],plugin_cfg_axil_awprot[2:0],plugin_cfg_axil_awready[0:0],plugin_cfg_axil_awvalid[0:0],plugin_cfg_axil_bready[0:0],plugin_cfg_axil_bresp[1:0],plugin_cfg_axil_bvalid[0:0],plugin_cfg_axil_rdata[31:0],plugin_cfg_axil_rready[0:0],plugin_cfg_axil_rresp[1:0],plugin_cfg_axil_rvalid[0:0],plugin_cfg_axil_wdata[31:0],plugin_cfg_axil_wready[0:0],plugin_cfg_axil_wstrb[3:0],plugin_cfg_axil_wvalid[0:0],plugin_clk_locked,plugin_fw_intr,reset_kernel_pr,shell_ddr_M00_AXI_araddr[31:0],shell_ddr_M00_AXI_arburst[1:0],shell_ddr_M00_AXI_arcache[3:0],shell_ddr_M00_AXI_arlen[7:0],shell_ddr_M00_AXI_arlock[0:0],shell_ddr_M00_AXI_arprot[2:0],shell_ddr_M00_AXI_arqos[3:0],shell_ddr_M00_AXI_arready,shell_ddr_M00_AXI_arregion[3:0],shell_ddr_M00_AXI_arsize[2:0],shell_ddr_M00_AXI_arvalid,shell_ddr_M00_AXI_awaddr[31:0],shell_ddr_M00_AXI_awburst[1:0],shell_ddr_M00_AXI_awcache[3:0],shell_ddr_M00_AXI_awlen[7:0],shell_ddr_M00_AXI_awlock[0:0],shell_ddr_M00_AXI_awprot[2:0],shell_ddr_M00_AXI_awqos[3:0],shell_ddr_M00_AXI_awready,shell_ddr_M00_AXI_awregion[3:0],shell_ddr_M00_AXI_awsize[2:0],shell_ddr_M00_AXI_awvalid,shell_ddr_M00_AXI_bready,shell_ddr_M00_AXI_bresp[1:0],shell_ddr_M00_AXI_bvalid,shell_ddr_M00_AXI_rdata[511:0],shell_ddr_M00_AXI_rlast,shell_ddr_M00_AXI_rready,shell_ddr_M00_AXI_rresp[1:0],shell_ddr_M00_AXI_rvalid,shell_ddr_M00_AXI_wdata[511:0],shell_ddr_M00_AXI_wlast,shell_ddr_M00_AXI_wready,shell_ddr_M00_AXI_wstrb[63:0],shell_ddr_M00_AXI_wvalid,shell_ddr_reverse_fw_intr,slice_clk,slice_clk_locked,softhub_rst_n,vnr2p_dcm_dcm_af,vnr2p_dcm_dcm_mdata[15:0],vnr2p_dcm_dcm_meop,vnr2p_dcm_dcm_msop,vnr2p_dcm_dcm_mtype[3:0],vnr2p_dcm_dcm_vld,vnr2p_icsb_icsb_af[0:0],vnr2p_icsb_icsb_chan[0:0],vnr2p_icsb_icsb_data[511:0],vnr2p_icsb_icsb_eop,vnr2p_icsb_icsb_eop_mty[5:0],vnr2p_icsb_icsb_err[1:0],vnr2p_icsb_icsb_sop,vnr2p_icsb_icsb_vld,vnt2p_dcm_dcm_af,vnt2p_dcm_dcm_mdata[15:0],vnt2p_dcm_dcm_meop,vnt2p_dcm_dcm_msop,vnt2p_dcm_dcm_mtype[3:0],vnt2p_dcm_dcm_vld,vnt2p_icsb_icsb_af[0:0],vnt2p_icsb_icsb_chan[0:0],vnt2p_icsb_icsb_data[511:0],vnt2p_icsb_icsb_eop,vnt2p_icsb_icsb_eop_mty[5:0],vnt2p_icsb_icsb_err[1:0],vnt2p_icsb_icsb_sop,vnt2p_icsb_icsb_vld";
begin
end;
