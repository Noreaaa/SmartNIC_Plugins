-- Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2021.1 (lin64) Build 3247384 Thu Jun 10 19:36:07 MDT 2021
-- Date        : Wed Apr 12 06:57:35 2023
-- Host        : escad-smartnic-000 running 64-bit Ubuntu 20.04.5 LTS
-- Command     : write_vhdl -force -mode synth_stub -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ pfm_dynamic_aximm_master_0_0_stub.vhdl
-- Design      : pfm_dynamic_aximm_master_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xcu26-vsva1365-2LV-e
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  Port ( 
    m_awaddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_awlen : out STD_LOGIC_VECTOR ( 0 to 0 );
    m_awsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_awburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_awlock : out STD_LOGIC_VECTOR ( 0 to 0 );
    m_awcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_awregion : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_awqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_awvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    m_awready : in STD_LOGIC_VECTOR ( 0 to 0 );
    m_wdata : out STD_LOGIC_VECTOR ( 511 downto 0 );
    m_wstrb : out STD_LOGIC_VECTOR ( 0 to 0 );
    m_wlast : out STD_LOGIC_VECTOR ( 0 to 0 );
    m_wvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    m_wready : in STD_LOGIC_VECTOR ( 0 to 0 );
    m_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_buser : in STD_LOGIC_VECTOR ( 0 to 0 );
    m_bvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    m_bready : out STD_LOGIC_VECTOR ( 0 to 0 );
    m_araddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_arlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_arsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_arburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_arlock : out STD_LOGIC_VECTOR ( 0 to 0 );
    m_arcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_arregion : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_arqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_arvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    m_arready : in STD_LOGIC_VECTOR ( 0 to 0 );
    m_rdata : in STD_LOGIC_VECTOR ( 511 downto 0 );
    m_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_rlast : in STD_LOGIC_VECTOR ( 0 to 0 );
    m_rvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    m_rready : out STD_LOGIC_VECTOR ( 0 to 0 );
    preserve_aclk : in STD_LOGIC
  );

end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture stub of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "m_awaddr[31:0],m_awlen[0:0],m_awsize[2:0],m_awburst[1:0],m_awlock[0:0],m_awcache[3:0],m_awprot[2:0],m_awregion[3:0],m_awqos[3:0],m_awvalid[0:0],m_awready[0:0],m_wdata[511:0],m_wstrb[0:0],m_wlast[0:0],m_wvalid[0:0],m_wready[0:0],m_bresp[1:0],m_buser[0:0],m_bvalid[0:0],m_bready[0:0],m_araddr[31:0],m_arlen[7:0],m_arsize[2:0],m_arburst[1:0],m_arlock[0:0],m_arcache[3:0],m_arprot[2:0],m_arregion[3:0],m_arqos[3:0],m_arvalid[0:0],m_arready[0:0],m_rdata[511:0],m_rresp[1:0],m_rlast[0:0],m_rvalid[0:0],m_rready[0:0],preserve_aclk";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "aximm_master,Vivado 2020.2.2";
begin
end;
