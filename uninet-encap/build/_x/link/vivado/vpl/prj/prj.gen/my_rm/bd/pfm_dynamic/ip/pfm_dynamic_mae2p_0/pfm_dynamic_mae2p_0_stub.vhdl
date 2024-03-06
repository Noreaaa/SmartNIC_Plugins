-- Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2021.1 (lin64) Build 3247384 Thu Jun 10 19:36:07 MDT 2021
-- Date        : Wed Jan 18 02:55:50 2023
-- Host        : escad-smartnic-000 running 64-bit Ubuntu 20.04.5 LTS
-- Command     : write_vhdl -force -mode synth_stub
--               /home/yuanm2/project/smartnic_plugin_developer_kit-v1.0.0-7.213/example_plugins/uninet-encap/build/_x/link/vivado/vpl/prj/prj.gen/my_rm/bd/pfm_dynamic/ip/pfm_dynamic_mae2p_0/pfm_dynamic_mae2p_0_stub.vhdl
-- Design      : pfm_dynamic_mae2p_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xcu26-vsva1365-2LV-e
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity pfm_dynamic_mae2p_0 is
  Port ( 
    clk_plugin : in STD_LOGIC;
    rst_plugin_n : in STD_LOGIC;
    clk_slice : in STD_LOGIC;
    rst_slice_n : in STD_LOGIC;
    axil_aclk : in STD_LOGIC;
    axil_aresetn : in STD_LOGIC;
    axil_awaddr : in STD_LOGIC_VECTOR ( 11 downto 0 );
    axil_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    axil_awvalid : in STD_LOGIC;
    axil_awready : out STD_LOGIC;
    axil_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    axil_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    axil_wvalid : in STD_LOGIC;
    axil_wready : out STD_LOGIC;
    axil_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    axil_bvalid : out STD_LOGIC;
    axil_bready : in STD_LOGIC;
    axil_araddr : in STD_LOGIC_VECTOR ( 11 downto 0 );
    axil_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    axil_arvalid : in STD_LOGIC;
    axil_arready : out STD_LOGIC;
    axil_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    axil_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    axil_rvalid : out STD_LOGIC;
    axil_rready : in STD_LOGIC;
    icsb_af : out STD_LOGIC_VECTOR ( 0 to 0 );
    icsb_vld : in STD_LOGIC;
    icsb_chan : in STD_LOGIC_VECTOR ( 0 to 0 );
    icsb_err : in STD_LOGIC_VECTOR ( 1 downto 0 );
    icsb_eop_mty : in STD_LOGIC_VECTOR ( 6 downto 0 );
    icsb_eop : in STD_LOGIC;
    icsb_sop : in STD_LOGIC;
    icsb_data : in STD_LOGIC_VECTOR ( 1023 downto 0 );
    dcm_af : in STD_LOGIC;
    dcm_vld : out STD_LOGIC;
    dcm_mtype : out STD_LOGIC_VECTOR ( 3 downto 0 );
    dcm_meop : out STD_LOGIC;
    dcm_msop : out STD_LOGIC;
    dcm_mdata : out STD_LOGIC_VECTOR ( 15 downto 0 );
    kernel0_tready : in STD_LOGIC;
    kernel0_tvalid : out STD_LOGIC;
    kernel0_tdata : out STD_LOGIC_VECTOR ( 511 downto 0 );
    kernel0_tkeep : out STD_LOGIC_VECTOR ( 63 downto 0 );
    kernel0_tlast : out STD_LOGIC
  );

end pfm_dynamic_mae2p_0;

architecture stub of pfm_dynamic_mae2p_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "clk_plugin,rst_plugin_n,clk_slice,rst_slice_n,axil_aclk,axil_aresetn,axil_awaddr[11:0],axil_awprot[2:0],axil_awvalid,axil_awready,axil_wdata[31:0],axil_wstrb[3:0],axil_wvalid,axil_wready,axil_bresp[1:0],axil_bvalid,axil_bready,axil_araddr[11:0],axil_arprot[2:0],axil_arvalid,axil_arready,axil_rdata[31:0],axil_rresp[1:0],axil_rvalid,axil_rready,icsb_af[0:0],icsb_vld,icsb_chan[0:0],icsb_err[1:0],icsb_eop_mty[6:0],icsb_eop,icsb_sop,icsb_data[1023:0],dcm_af,dcm_vld,dcm_mtype[3:0],dcm_meop,dcm_msop,dcm_mdata[15:0],kernel0_tready,kernel0_tvalid,kernel0_tdata[511:0],kernel0_tkeep[63:0],kernel0_tlast";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "softhub_egress,Vivado 2021.1";
begin
end;
