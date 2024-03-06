-- Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2021.1 (lin64) Build 3247384 Thu Jun 10 19:36:07 MDT 2021
-- Date        : Wed Jan 18 02:57:50 2023
-- Host        : escad-smartnic-000 running 64-bit Ubuntu 20.04.5 LTS
-- Command     : write_vhdl -force -mode funcsim
--               /home/yuanm2/project/smartnic_plugin_developer_kit-v1.0.0-7.213/example_plugins/uninet-decap/build/_x/link/vivado/vpl/prj/prj.gen/my_rm/bd/pfm_dynamic/pfm_dynamic_sim_netlist.vhdl
-- Design      : pfm_dynamic
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xcu26-vsva1365-2LV-e
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity pfm_dynamic_xlconcat_0_0 is
  port (
    In0 : in STD_LOGIC_VECTOR ( 0 to 0 );
    In1 : in STD_LOGIC_VECTOR ( 0 to 0 );
    In2 : in STD_LOGIC_VECTOR ( 0 to 0 );
    dout : out STD_LOGIC_VECTOR ( 2 downto 0 )
  );
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of pfm_dynamic_xlconcat_0_0 : entity is "pfm_dynamic_xlconcat_0_0,xlconcat_v2_1_4_xlconcat,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of pfm_dynamic_xlconcat_0_0 : entity is "yes";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of pfm_dynamic_xlconcat_0_0 : entity is "xlconcat_v2_1_4_xlconcat,Vivado 2020.2.2";
end pfm_dynamic_xlconcat_0_0;

architecture STRUCTURE of pfm_dynamic_xlconcat_0_0 is
  signal \^in0\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \^in1\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \^in2\ : STD_LOGIC_VECTOR ( 0 to 0 );
begin
  \^in0\(0) <= In0(0);
  \^in1\(0) <= In1(0);
  \^in2\(0) <= In2(0);
  dout(2) <= \^in2\(0);
  dout(1) <= \^in1\(0);
  dout(0) <= \^in0\(0);
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity pfm_dynamic_xlconcat_1_0 is
  port (
    In0 : in STD_LOGIC_VECTOR ( 0 to 0 );
    In1 : in STD_LOGIC_VECTOR ( 0 to 0 );
    In2 : in STD_LOGIC_VECTOR ( 0 to 0 );
    dout : out STD_LOGIC_VECTOR ( 2 downto 0 )
  );
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of pfm_dynamic_xlconcat_1_0 : entity is "pfm_dynamic_xlconcat_1_0,xlconcat_v2_1_4_xlconcat,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of pfm_dynamic_xlconcat_1_0 : entity is "yes";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of pfm_dynamic_xlconcat_1_0 : entity is "xlconcat_v2_1_4_xlconcat,Vivado 2020.2.2";
end pfm_dynamic_xlconcat_1_0;

architecture STRUCTURE of pfm_dynamic_xlconcat_1_0 is
  signal \^in0\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \^in1\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \^in2\ : STD_LOGIC_VECTOR ( 0 to 0 );
begin
  \^in0\(0) <= In0(0);
  \^in1\(0) <= In1(0);
  \^in2\(0) <= In2(0);
  dout(2) <= \^in2\(0);
  dout(1) <= \^in1\(0);
  dout(0) <= \^in0\(0);
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity pfm_dynamic_m00_couplers_imp_39WDH8 is
  port (
    s_axi_awready : out STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rvalid : out STD_LOGIC;
    M00_AXI_awaddr : out STD_LOGIC_VECTOR ( 11 downto 0 );
    M00_AXI_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_awvalid : out STD_LOGIC;
    M00_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_wvalid : out STD_LOGIC;
    M00_AXI_bready : out STD_LOGIC;
    M00_AXI_araddr : out STD_LOGIC_VECTOR ( 11 downto 0 );
    M00_AXI_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_arvalid : out STD_LOGIC;
    M00_AXI_rready : out STD_LOGIC;
    ACLK : in STD_LOGIC;
    ARESETN : in STD_LOGIC;
    m_axi_awaddr : in STD_LOGIC_VECTOR ( 11 downto 0 );
    m_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_awvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_wvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_bready : in STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_araddr : in STD_LOGIC_VECTOR ( 11 downto 0 );
    m_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_arvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_rready : in STD_LOGIC_VECTOR ( 0 to 0 );
    M00_ACLK : in STD_LOGIC;
    M00_ARESETN : in STD_LOGIC;
    M00_AXI_awready : in STD_LOGIC;
    M00_AXI_wready : in STD_LOGIC;
    M00_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_bvalid : in STD_LOGIC;
    M00_AXI_arready : in STD_LOGIC;
    M00_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_rvalid : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of pfm_dynamic_m00_couplers_imp_39WDH8 : entity is "m00_couplers_imp_39WDH8";
end pfm_dynamic_m00_couplers_imp_39WDH8;

architecture STRUCTURE of pfm_dynamic_m00_couplers_imp_39WDH8 is
  component pfm_dynamic_auto_cc_3 is
  port (
    s_axi_aclk : in STD_LOGIC;
    s_axi_aresetn : in STD_LOGIC;
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_araddr : in STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    m_axi_aclk : in STD_LOGIC;
    m_axi_aresetn : in STD_LOGIC;
    m_axi_awaddr : out STD_LOGIC_VECTOR ( 11 downto 0 );
    m_axi_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_awvalid : out STD_LOGIC;
    m_axi_awready : in STD_LOGIC;
    m_axi_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_wvalid : out STD_LOGIC;
    m_axi_wready : in STD_LOGIC;
    m_axi_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_bvalid : in STD_LOGIC;
    m_axi_bready : out STD_LOGIC;
    m_axi_araddr : out STD_LOGIC_VECTOR ( 11 downto 0 );
    m_axi_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_arvalid : out STD_LOGIC;
    m_axi_arready : in STD_LOGIC;
    m_axi_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_rvalid : in STD_LOGIC;
    m_axi_rready : out STD_LOGIC
  );
  end component pfm_dynamic_auto_cc_3;
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of auto_cc : label is "axi_clock_converter_v2_1_23_axi_clock_converter,Vivado 2021.1";
begin
auto_cc: component pfm_dynamic_auto_cc_3
     port map (
      m_axi_aclk => M00_ACLK,
      m_axi_araddr(11 downto 0) => M00_AXI_araddr(11 downto 0),
      m_axi_aresetn => M00_ARESETN,
      m_axi_arprot(2 downto 0) => M00_AXI_arprot(2 downto 0),
      m_axi_arready => M00_AXI_arready,
      m_axi_arvalid => M00_AXI_arvalid,
      m_axi_awaddr(11 downto 0) => M00_AXI_awaddr(11 downto 0),
      m_axi_awprot(2 downto 0) => M00_AXI_awprot(2 downto 0),
      m_axi_awready => M00_AXI_awready,
      m_axi_awvalid => M00_AXI_awvalid,
      m_axi_bready => M00_AXI_bready,
      m_axi_bresp(1 downto 0) => M00_AXI_bresp(1 downto 0),
      m_axi_bvalid => M00_AXI_bvalid,
      m_axi_rdata(31 downto 0) => M00_AXI_rdata(31 downto 0),
      m_axi_rready => M00_AXI_rready,
      m_axi_rresp(1 downto 0) => M00_AXI_rresp(1 downto 0),
      m_axi_rvalid => M00_AXI_rvalid,
      m_axi_wdata(31 downto 0) => M00_AXI_wdata(31 downto 0),
      m_axi_wready => M00_AXI_wready,
      m_axi_wstrb(3 downto 0) => M00_AXI_wstrb(3 downto 0),
      m_axi_wvalid => M00_AXI_wvalid,
      s_axi_aclk => ACLK,
      s_axi_araddr(11 downto 0) => m_axi_araddr(11 downto 0),
      s_axi_aresetn => ARESETN,
      s_axi_arprot(2 downto 0) => m_axi_arprot(2 downto 0),
      s_axi_arready => s_axi_arready,
      s_axi_arvalid => m_axi_arvalid(0),
      s_axi_awaddr(11 downto 0) => m_axi_awaddr(11 downto 0),
      s_axi_awprot(2 downto 0) => m_axi_awprot(2 downto 0),
      s_axi_awready => s_axi_awready,
      s_axi_awvalid => m_axi_awvalid(0),
      s_axi_bready => m_axi_bready(0),
      s_axi_bresp(1 downto 0) => s_axi_bresp(1 downto 0),
      s_axi_bvalid => s_axi_bvalid,
      s_axi_rdata(31 downto 0) => s_axi_rdata(31 downto 0),
      s_axi_rready => m_axi_rready(0),
      s_axi_rresp(1 downto 0) => s_axi_rresp(1 downto 0),
      s_axi_rvalid => s_axi_rvalid,
      s_axi_wdata(31 downto 0) => m_axi_wdata(31 downto 0),
      s_axi_wready => s_axi_wready,
      s_axi_wstrb(3 downto 0) => m_axi_wstrb(3 downto 0),
      s_axi_wvalid => m_axi_wvalid(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity pfm_dynamic_m00_couplers_imp_R2G0XH is
  port (
    s_axi_awready : out STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rvalid : out STD_LOGIC;
    M00_AXI_awaddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_awvalid : out STD_LOGIC;
    M00_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_wvalid : out STD_LOGIC;
    M00_AXI_bready : out STD_LOGIC;
    M00_AXI_araddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_arvalid : out STD_LOGIC;
    M00_AXI_rready : out STD_LOGIC;
    ACLK : in STD_LOGIC;
    ARESETN : in STD_LOGIC;
    m_axi_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_awvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_wvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_bready : in STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_arvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_rready : in STD_LOGIC_VECTOR ( 0 to 0 );
    M02_ACLK : in STD_LOGIC;
    M02_ARESETN : in STD_LOGIC;
    M00_AXI_awready : in STD_LOGIC;
    M00_AXI_wready : in STD_LOGIC;
    M00_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_bvalid : in STD_LOGIC;
    M00_AXI_arready : in STD_LOGIC;
    M00_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_rvalid : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of pfm_dynamic_m00_couplers_imp_R2G0XH : entity is "m00_couplers_imp_R2G0XH";
end pfm_dynamic_m00_couplers_imp_R2G0XH;

architecture STRUCTURE of pfm_dynamic_m00_couplers_imp_R2G0XH is
  component pfm_dynamic_auto_cc_0 is
  port (
    s_axi_aclk : in STD_LOGIC;
    s_axi_aresetn : in STD_LOGIC;
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    m_axi_aclk : in STD_LOGIC;
    m_axi_aresetn : in STD_LOGIC;
    m_axi_awaddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_awvalid : out STD_LOGIC;
    m_axi_awready : in STD_LOGIC;
    m_axi_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_wvalid : out STD_LOGIC;
    m_axi_wready : in STD_LOGIC;
    m_axi_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_bvalid : in STD_LOGIC;
    m_axi_bready : out STD_LOGIC;
    m_axi_araddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_arvalid : out STD_LOGIC;
    m_axi_arready : in STD_LOGIC;
    m_axi_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_rvalid : in STD_LOGIC;
    m_axi_rready : out STD_LOGIC
  );
  end component pfm_dynamic_auto_cc_0;
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of auto_cc : label is "axi_clock_converter_v2_1_23_axi_clock_converter,Vivado 2021.1";
begin
auto_cc: component pfm_dynamic_auto_cc_0
     port map (
      m_axi_aclk => M02_ACLK,
      m_axi_araddr(31 downto 0) => M00_AXI_araddr(31 downto 0),
      m_axi_aresetn => M02_ARESETN,
      m_axi_arprot(2 downto 0) => M00_AXI_arprot(2 downto 0),
      m_axi_arready => M00_AXI_arready,
      m_axi_arvalid => M00_AXI_arvalid,
      m_axi_awaddr(31 downto 0) => M00_AXI_awaddr(31 downto 0),
      m_axi_awprot(2 downto 0) => M00_AXI_awprot(2 downto 0),
      m_axi_awready => M00_AXI_awready,
      m_axi_awvalid => M00_AXI_awvalid,
      m_axi_bready => M00_AXI_bready,
      m_axi_bresp(1 downto 0) => M00_AXI_bresp(1 downto 0),
      m_axi_bvalid => M00_AXI_bvalid,
      m_axi_rdata(31 downto 0) => M00_AXI_rdata(31 downto 0),
      m_axi_rready => M00_AXI_rready,
      m_axi_rresp(1 downto 0) => M00_AXI_rresp(1 downto 0),
      m_axi_rvalid => M00_AXI_rvalid,
      m_axi_wdata(31 downto 0) => M00_AXI_wdata(31 downto 0),
      m_axi_wready => M00_AXI_wready,
      m_axi_wstrb(3 downto 0) => M00_AXI_wstrb(3 downto 0),
      m_axi_wvalid => M00_AXI_wvalid,
      s_axi_aclk => ACLK,
      s_axi_araddr(31 downto 0) => m_axi_araddr(31 downto 0),
      s_axi_aresetn => ARESETN,
      s_axi_arprot(2 downto 0) => m_axi_arprot(2 downto 0),
      s_axi_arready => s_axi_arready,
      s_axi_arvalid => m_axi_arvalid(0),
      s_axi_awaddr(31 downto 0) => m_axi_awaddr(31 downto 0),
      s_axi_awprot(2 downto 0) => m_axi_awprot(2 downto 0),
      s_axi_awready => s_axi_awready,
      s_axi_awvalid => m_axi_awvalid(0),
      s_axi_bready => m_axi_bready(0),
      s_axi_bresp(1 downto 0) => s_axi_bresp(1 downto 0),
      s_axi_bvalid => s_axi_bvalid,
      s_axi_rdata(31 downto 0) => s_axi_rdata(31 downto 0),
      s_axi_rready => m_axi_rready(0),
      s_axi_rresp(1 downto 0) => s_axi_rresp(1 downto 0),
      s_axi_rvalid => s_axi_rvalid,
      s_axi_wdata(31 downto 0) => m_axi_wdata(31 downto 0),
      s_axi_wready => s_axi_wready,
      s_axi_wstrb(3 downto 0) => m_axi_wstrb(3 downto 0),
      s_axi_wvalid => m_axi_wvalid(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity pfm_dynamic_m01_couplers_imp_1538EJM is
  port (
    s_axi_awready : out STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rvalid : out STD_LOGIC;
    M01_AXI_awaddr : out STD_LOGIC_VECTOR ( 11 downto 0 );
    M01_AXI_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M01_AXI_awvalid : out STD_LOGIC;
    M01_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M01_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M01_AXI_wvalid : out STD_LOGIC;
    M01_AXI_bready : out STD_LOGIC;
    M01_AXI_araddr : out STD_LOGIC_VECTOR ( 11 downto 0 );
    M01_AXI_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M01_AXI_arvalid : out STD_LOGIC;
    M01_AXI_rready : out STD_LOGIC;
    ACLK : in STD_LOGIC;
    ARESETN : in STD_LOGIC;
    m_axi_awaddr : in STD_LOGIC_VECTOR ( 11 downto 0 );
    m_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_awvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_wvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_bready : in STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_araddr : in STD_LOGIC_VECTOR ( 11 downto 0 );
    m_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_arvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_rready : in STD_LOGIC_VECTOR ( 0 to 0 );
    M00_ACLK : in STD_LOGIC;
    M00_ARESETN : in STD_LOGIC;
    M01_AXI_awready : in STD_LOGIC;
    M01_AXI_wready : in STD_LOGIC;
    M01_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M01_AXI_bvalid : in STD_LOGIC;
    M01_AXI_arready : in STD_LOGIC;
    M01_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M01_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M01_AXI_rvalid : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of pfm_dynamic_m01_couplers_imp_1538EJM : entity is "m01_couplers_imp_1538EJM";
end pfm_dynamic_m01_couplers_imp_1538EJM;

architecture STRUCTURE of pfm_dynamic_m01_couplers_imp_1538EJM is
  component pfm_dynamic_auto_cc_4 is
  port (
    s_axi_aclk : in STD_LOGIC;
    s_axi_aresetn : in STD_LOGIC;
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_araddr : in STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    m_axi_aclk : in STD_LOGIC;
    m_axi_aresetn : in STD_LOGIC;
    m_axi_awaddr : out STD_LOGIC_VECTOR ( 11 downto 0 );
    m_axi_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_awvalid : out STD_LOGIC;
    m_axi_awready : in STD_LOGIC;
    m_axi_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_wvalid : out STD_LOGIC;
    m_axi_wready : in STD_LOGIC;
    m_axi_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_bvalid : in STD_LOGIC;
    m_axi_bready : out STD_LOGIC;
    m_axi_araddr : out STD_LOGIC_VECTOR ( 11 downto 0 );
    m_axi_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_arvalid : out STD_LOGIC;
    m_axi_arready : in STD_LOGIC;
    m_axi_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_rvalid : in STD_LOGIC;
    m_axi_rready : out STD_LOGIC
  );
  end component pfm_dynamic_auto_cc_4;
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of auto_cc : label is "axi_clock_converter_v2_1_23_axi_clock_converter,Vivado 2021.1";
begin
auto_cc: component pfm_dynamic_auto_cc_4
     port map (
      m_axi_aclk => M00_ACLK,
      m_axi_araddr(11 downto 0) => M01_AXI_araddr(11 downto 0),
      m_axi_aresetn => M00_ARESETN,
      m_axi_arprot(2 downto 0) => M01_AXI_arprot(2 downto 0),
      m_axi_arready => M01_AXI_arready,
      m_axi_arvalid => M01_AXI_arvalid,
      m_axi_awaddr(11 downto 0) => M01_AXI_awaddr(11 downto 0),
      m_axi_awprot(2 downto 0) => M01_AXI_awprot(2 downto 0),
      m_axi_awready => M01_AXI_awready,
      m_axi_awvalid => M01_AXI_awvalid,
      m_axi_bready => M01_AXI_bready,
      m_axi_bresp(1 downto 0) => M01_AXI_bresp(1 downto 0),
      m_axi_bvalid => M01_AXI_bvalid,
      m_axi_rdata(31 downto 0) => M01_AXI_rdata(31 downto 0),
      m_axi_rready => M01_AXI_rready,
      m_axi_rresp(1 downto 0) => M01_AXI_rresp(1 downto 0),
      m_axi_rvalid => M01_AXI_rvalid,
      m_axi_wdata(31 downto 0) => M01_AXI_wdata(31 downto 0),
      m_axi_wready => M01_AXI_wready,
      m_axi_wstrb(3 downto 0) => M01_AXI_wstrb(3 downto 0),
      m_axi_wvalid => M01_AXI_wvalid,
      s_axi_aclk => ACLK,
      s_axi_araddr(11 downto 0) => m_axi_araddr(11 downto 0),
      s_axi_aresetn => ARESETN,
      s_axi_arprot(2 downto 0) => m_axi_arprot(2 downto 0),
      s_axi_arready => s_axi_arready,
      s_axi_arvalid => m_axi_arvalid(0),
      s_axi_awaddr(11 downto 0) => m_axi_awaddr(11 downto 0),
      s_axi_awprot(2 downto 0) => m_axi_awprot(2 downto 0),
      s_axi_awready => s_axi_awready,
      s_axi_awvalid => m_axi_awvalid(0),
      s_axi_bready => m_axi_bready(0),
      s_axi_bresp(1 downto 0) => s_axi_bresp(1 downto 0),
      s_axi_bvalid => s_axi_bvalid,
      s_axi_rdata(31 downto 0) => s_axi_rdata(31 downto 0),
      s_axi_rready => m_axi_rready(0),
      s_axi_rresp(1 downto 0) => s_axi_rresp(1 downto 0),
      s_axi_rvalid => s_axi_rvalid,
      s_axi_wdata(31 downto 0) => m_axi_wdata(31 downto 0),
      s_axi_wready => s_axi_wready,
      s_axi_wstrb(3 downto 0) => m_axi_wstrb(3 downto 0),
      s_axi_wvalid => m_axi_wvalid(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity pfm_dynamic_m01_couplers_imp_1YKJPRF is
  port (
    S_AXI_awready : out STD_LOGIC;
    S_AXI_wready : out STD_LOGIC;
    S_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXI_bvalid : out STD_LOGIC;
    S_AXI_arready : out STD_LOGIC;
    S_AXI_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    S_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXI_rvalid : out STD_LOGIC;
    M01_AXI_awaddr : out STD_LOGIC_VECTOR ( 12 downto 0 );
    M01_AXI_awvalid : out STD_LOGIC;
    M01_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M01_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M01_AXI_wvalid : out STD_LOGIC;
    M01_AXI_bready : out STD_LOGIC;
    M01_AXI_araddr : out STD_LOGIC_VECTOR ( 12 downto 0 );
    M01_AXI_arvalid : out STD_LOGIC;
    M01_AXI_rready : out STD_LOGIC;
    ACLK : in STD_LOGIC;
    ARESETN : in STD_LOGIC;
    S_AXI_awaddr : in STD_LOGIC_VECTOR ( 12 downto 0 );
    S_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S_AXI_awvalid : in STD_LOGIC;
    S_AXI_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S_AXI_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_wvalid : in STD_LOGIC;
    S_AXI_bready : in STD_LOGIC;
    S_AXI_araddr : in STD_LOGIC_VECTOR ( 12 downto 0 );
    S_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S_AXI_arvalid : in STD_LOGIC;
    S_AXI_rready : in STD_LOGIC;
    M02_ACLK : in STD_LOGIC;
    M02_ARESETN : in STD_LOGIC;
    M01_AXI_awready : in STD_LOGIC;
    M01_AXI_wready : in STD_LOGIC;
    M01_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M01_AXI_bvalid : in STD_LOGIC;
    M01_AXI_arready : in STD_LOGIC;
    M01_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M01_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M01_AXI_rvalid : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of pfm_dynamic_m01_couplers_imp_1YKJPRF : entity is "m01_couplers_imp_1YKJPRF";
end pfm_dynamic_m01_couplers_imp_1YKJPRF;

architecture STRUCTURE of pfm_dynamic_m01_couplers_imp_1YKJPRF is
  component pfm_dynamic_auto_cc_1 is
  port (
    s_axi_aclk : in STD_LOGIC;
    s_axi_aresetn : in STD_LOGIC;
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 12 downto 0 );
    s_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_araddr : in STD_LOGIC_VECTOR ( 12 downto 0 );
    s_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    m_axi_aclk : in STD_LOGIC;
    m_axi_aresetn : in STD_LOGIC;
    m_axi_awaddr : out STD_LOGIC_VECTOR ( 12 downto 0 );
    m_axi_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_awvalid : out STD_LOGIC;
    m_axi_awready : in STD_LOGIC;
    m_axi_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_wvalid : out STD_LOGIC;
    m_axi_wready : in STD_LOGIC;
    m_axi_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_bvalid : in STD_LOGIC;
    m_axi_bready : out STD_LOGIC;
    m_axi_araddr : out STD_LOGIC_VECTOR ( 12 downto 0 );
    m_axi_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_arvalid : out STD_LOGIC;
    m_axi_arready : in STD_LOGIC;
    m_axi_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_rvalid : in STD_LOGIC;
    m_axi_rready : out STD_LOGIC
  );
  end component pfm_dynamic_auto_cc_1;
  component pfm_dynamic_m01_regslice_0 is
  port (
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 12 downto 0 );
    s_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_araddr : in STD_LOGIC_VECTOR ( 12 downto 0 );
    s_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    m_axi_awaddr : out STD_LOGIC_VECTOR ( 12 downto 0 );
    m_axi_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_awvalid : out STD_LOGIC;
    m_axi_awready : in STD_LOGIC;
    m_axi_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_wvalid : out STD_LOGIC;
    m_axi_wready : in STD_LOGIC;
    m_axi_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_bvalid : in STD_LOGIC;
    m_axi_bready : out STD_LOGIC;
    m_axi_araddr : out STD_LOGIC_VECTOR ( 12 downto 0 );
    m_axi_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_arvalid : out STD_LOGIC;
    m_axi_arready : in STD_LOGIC;
    m_axi_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_rvalid : in STD_LOGIC;
    m_axi_rready : out STD_LOGIC
  );
  end component pfm_dynamic_m01_regslice_0;
  signal auto_cc_to_m01_regslice_ARADDR : STD_LOGIC_VECTOR ( 12 downto 0 );
  signal auto_cc_to_m01_regslice_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal auto_cc_to_m01_regslice_ARREADY : STD_LOGIC;
  signal auto_cc_to_m01_regslice_ARVALID : STD_LOGIC;
  signal auto_cc_to_m01_regslice_AWADDR : STD_LOGIC_VECTOR ( 12 downto 0 );
  signal auto_cc_to_m01_regslice_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal auto_cc_to_m01_regslice_AWREADY : STD_LOGIC;
  signal auto_cc_to_m01_regslice_AWVALID : STD_LOGIC;
  signal auto_cc_to_m01_regslice_BREADY : STD_LOGIC;
  signal auto_cc_to_m01_regslice_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal auto_cc_to_m01_regslice_BVALID : STD_LOGIC;
  signal auto_cc_to_m01_regslice_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal auto_cc_to_m01_regslice_RREADY : STD_LOGIC;
  signal auto_cc_to_m01_regslice_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal auto_cc_to_m01_regslice_RVALID : STD_LOGIC;
  signal auto_cc_to_m01_regslice_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal auto_cc_to_m01_regslice_WREADY : STD_LOGIC;
  signal auto_cc_to_m01_regslice_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal auto_cc_to_m01_regslice_WVALID : STD_LOGIC;
  signal NLW_m01_regslice_m_axi_arprot_UNCONNECTED : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal NLW_m01_regslice_m_axi_awprot_UNCONNECTED : STD_LOGIC_VECTOR ( 2 downto 0 );
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of auto_cc : label is "axi_clock_converter_v2_1_23_axi_clock_converter,Vivado 2021.1";
  attribute X_CORE_INFO of m01_regslice : label is "axi_register_slice_v2_1_24_axi_register_slice,Vivado 2021.1";
begin
auto_cc: component pfm_dynamic_auto_cc_1
     port map (
      m_axi_aclk => M02_ACLK,
      m_axi_araddr(12 downto 0) => auto_cc_to_m01_regslice_ARADDR(12 downto 0),
      m_axi_aresetn => M02_ARESETN,
      m_axi_arprot(2 downto 0) => auto_cc_to_m01_regslice_ARPROT(2 downto 0),
      m_axi_arready => auto_cc_to_m01_regslice_ARREADY,
      m_axi_arvalid => auto_cc_to_m01_regslice_ARVALID,
      m_axi_awaddr(12 downto 0) => auto_cc_to_m01_regslice_AWADDR(12 downto 0),
      m_axi_awprot(2 downto 0) => auto_cc_to_m01_regslice_AWPROT(2 downto 0),
      m_axi_awready => auto_cc_to_m01_regslice_AWREADY,
      m_axi_awvalid => auto_cc_to_m01_regslice_AWVALID,
      m_axi_bready => auto_cc_to_m01_regslice_BREADY,
      m_axi_bresp(1 downto 0) => auto_cc_to_m01_regslice_BRESP(1 downto 0),
      m_axi_bvalid => auto_cc_to_m01_regslice_BVALID,
      m_axi_rdata(31 downto 0) => auto_cc_to_m01_regslice_RDATA(31 downto 0),
      m_axi_rready => auto_cc_to_m01_regslice_RREADY,
      m_axi_rresp(1 downto 0) => auto_cc_to_m01_regslice_RRESP(1 downto 0),
      m_axi_rvalid => auto_cc_to_m01_regslice_RVALID,
      m_axi_wdata(31 downto 0) => auto_cc_to_m01_regslice_WDATA(31 downto 0),
      m_axi_wready => auto_cc_to_m01_regslice_WREADY,
      m_axi_wstrb(3 downto 0) => auto_cc_to_m01_regslice_WSTRB(3 downto 0),
      m_axi_wvalid => auto_cc_to_m01_regslice_WVALID,
      s_axi_aclk => ACLK,
      s_axi_araddr(12 downto 0) => S_AXI_araddr(12 downto 0),
      s_axi_aresetn => ARESETN,
      s_axi_arprot(2 downto 0) => S_AXI_arprot(2 downto 0),
      s_axi_arready => S_AXI_arready,
      s_axi_arvalid => S_AXI_arvalid,
      s_axi_awaddr(12 downto 0) => S_AXI_awaddr(12 downto 0),
      s_axi_awprot(2 downto 0) => S_AXI_awprot(2 downto 0),
      s_axi_awready => S_AXI_awready,
      s_axi_awvalid => S_AXI_awvalid,
      s_axi_bready => S_AXI_bready,
      s_axi_bresp(1 downto 0) => S_AXI_bresp(1 downto 0),
      s_axi_bvalid => S_AXI_bvalid,
      s_axi_rdata(31 downto 0) => S_AXI_rdata(31 downto 0),
      s_axi_rready => S_AXI_rready,
      s_axi_rresp(1 downto 0) => S_AXI_rresp(1 downto 0),
      s_axi_rvalid => S_AXI_rvalid,
      s_axi_wdata(31 downto 0) => S_AXI_wdata(31 downto 0),
      s_axi_wready => S_AXI_wready,
      s_axi_wstrb(3 downto 0) => S_AXI_wstrb(3 downto 0),
      s_axi_wvalid => S_AXI_wvalid
    );
m01_regslice: component pfm_dynamic_m01_regslice_0
     port map (
      aclk => M02_ACLK,
      aresetn => M02_ARESETN,
      m_axi_araddr(12 downto 0) => M01_AXI_araddr(12 downto 0),
      m_axi_arprot(2 downto 0) => NLW_m01_regslice_m_axi_arprot_UNCONNECTED(2 downto 0),
      m_axi_arready => M01_AXI_arready,
      m_axi_arvalid => M01_AXI_arvalid,
      m_axi_awaddr(12 downto 0) => M01_AXI_awaddr(12 downto 0),
      m_axi_awprot(2 downto 0) => NLW_m01_regslice_m_axi_awprot_UNCONNECTED(2 downto 0),
      m_axi_awready => M01_AXI_awready,
      m_axi_awvalid => M01_AXI_awvalid,
      m_axi_bready => M01_AXI_bready,
      m_axi_bresp(1 downto 0) => M01_AXI_bresp(1 downto 0),
      m_axi_bvalid => M01_AXI_bvalid,
      m_axi_rdata(31 downto 0) => M01_AXI_rdata(31 downto 0),
      m_axi_rready => M01_AXI_rready,
      m_axi_rresp(1 downto 0) => M01_AXI_rresp(1 downto 0),
      m_axi_rvalid => M01_AXI_rvalid,
      m_axi_wdata(31 downto 0) => M01_AXI_wdata(31 downto 0),
      m_axi_wready => M01_AXI_wready,
      m_axi_wstrb(3 downto 0) => M01_AXI_wstrb(3 downto 0),
      m_axi_wvalid => M01_AXI_wvalid,
      s_axi_araddr(12 downto 0) => auto_cc_to_m01_regslice_ARADDR(12 downto 0),
      s_axi_arprot(2 downto 0) => auto_cc_to_m01_regslice_ARPROT(2 downto 0),
      s_axi_arready => auto_cc_to_m01_regslice_ARREADY,
      s_axi_arvalid => auto_cc_to_m01_regslice_ARVALID,
      s_axi_awaddr(12 downto 0) => auto_cc_to_m01_regslice_AWADDR(12 downto 0),
      s_axi_awprot(2 downto 0) => auto_cc_to_m01_regslice_AWPROT(2 downto 0),
      s_axi_awready => auto_cc_to_m01_regslice_AWREADY,
      s_axi_awvalid => auto_cc_to_m01_regslice_AWVALID,
      s_axi_bready => auto_cc_to_m01_regslice_BREADY,
      s_axi_bresp(1 downto 0) => auto_cc_to_m01_regslice_BRESP(1 downto 0),
      s_axi_bvalid => auto_cc_to_m01_regslice_BVALID,
      s_axi_rdata(31 downto 0) => auto_cc_to_m01_regslice_RDATA(31 downto 0),
      s_axi_rready => auto_cc_to_m01_regslice_RREADY,
      s_axi_rresp(1 downto 0) => auto_cc_to_m01_regslice_RRESP(1 downto 0),
      s_axi_rvalid => auto_cc_to_m01_regslice_RVALID,
      s_axi_wdata(31 downto 0) => auto_cc_to_m01_regslice_WDATA(31 downto 0),
      s_axi_wready => auto_cc_to_m01_regslice_WREADY,
      s_axi_wstrb(3 downto 0) => auto_cc_to_m01_regslice_WSTRB(3 downto 0),
      s_axi_wvalid => auto_cc_to_m01_regslice_WVALID
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity pfm_dynamic_m02_couplers_imp_10ZDWAW is
  port (
    S_AXI_awready : out STD_LOGIC;
    S_AXI_wready : out STD_LOGIC;
    S_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXI_bvalid : out STD_LOGIC;
    S_AXI_arready : out STD_LOGIC;
    S_AXI_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    S_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXI_rvalid : out STD_LOGIC;
    M02_AXI_awaddr : out STD_LOGIC_VECTOR ( 12 downto 0 );
    M02_AXI_awvalid : out STD_LOGIC;
    M02_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M02_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M02_AXI_wvalid : out STD_LOGIC;
    M02_AXI_bready : out STD_LOGIC;
    M02_AXI_araddr : out STD_LOGIC_VECTOR ( 12 downto 0 );
    M02_AXI_arvalid : out STD_LOGIC;
    M02_AXI_rready : out STD_LOGIC;
    ACLK : in STD_LOGIC;
    ARESETN : in STD_LOGIC;
    S_AXI_awaddr : in STD_LOGIC_VECTOR ( 12 downto 0 );
    S_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S_AXI_awvalid : in STD_LOGIC;
    S_AXI_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S_AXI_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_wvalid : in STD_LOGIC;
    S_AXI_bready : in STD_LOGIC;
    S_AXI_araddr : in STD_LOGIC_VECTOR ( 12 downto 0 );
    S_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S_AXI_arvalid : in STD_LOGIC;
    S_AXI_rready : in STD_LOGIC;
    M02_ACLK : in STD_LOGIC;
    M02_ARESETN : in STD_LOGIC;
    M02_AXI_awready : in STD_LOGIC;
    M02_AXI_wready : in STD_LOGIC;
    M02_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M02_AXI_bvalid : in STD_LOGIC;
    M02_AXI_arready : in STD_LOGIC;
    M02_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M02_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M02_AXI_rvalid : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of pfm_dynamic_m02_couplers_imp_10ZDWAW : entity is "m02_couplers_imp_10ZDWAW";
end pfm_dynamic_m02_couplers_imp_10ZDWAW;

architecture STRUCTURE of pfm_dynamic_m02_couplers_imp_10ZDWAW is
  component pfm_dynamic_auto_cc_2 is
  port (
    s_axi_aclk : in STD_LOGIC;
    s_axi_aresetn : in STD_LOGIC;
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 12 downto 0 );
    s_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_araddr : in STD_LOGIC_VECTOR ( 12 downto 0 );
    s_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    m_axi_aclk : in STD_LOGIC;
    m_axi_aresetn : in STD_LOGIC;
    m_axi_awaddr : out STD_LOGIC_VECTOR ( 12 downto 0 );
    m_axi_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_awvalid : out STD_LOGIC;
    m_axi_awready : in STD_LOGIC;
    m_axi_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_wvalid : out STD_LOGIC;
    m_axi_wready : in STD_LOGIC;
    m_axi_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_bvalid : in STD_LOGIC;
    m_axi_bready : out STD_LOGIC;
    m_axi_araddr : out STD_LOGIC_VECTOR ( 12 downto 0 );
    m_axi_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_arvalid : out STD_LOGIC;
    m_axi_arready : in STD_LOGIC;
    m_axi_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_rvalid : in STD_LOGIC;
    m_axi_rready : out STD_LOGIC
  );
  end component pfm_dynamic_auto_cc_2;
  component pfm_dynamic_m02_regslice_0 is
  port (
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 12 downto 0 );
    s_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_araddr : in STD_LOGIC_VECTOR ( 12 downto 0 );
    s_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    m_axi_awaddr : out STD_LOGIC_VECTOR ( 12 downto 0 );
    m_axi_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_awvalid : out STD_LOGIC;
    m_axi_awready : in STD_LOGIC;
    m_axi_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_wvalid : out STD_LOGIC;
    m_axi_wready : in STD_LOGIC;
    m_axi_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_bvalid : in STD_LOGIC;
    m_axi_bready : out STD_LOGIC;
    m_axi_araddr : out STD_LOGIC_VECTOR ( 12 downto 0 );
    m_axi_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_arvalid : out STD_LOGIC;
    m_axi_arready : in STD_LOGIC;
    m_axi_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_rvalid : in STD_LOGIC;
    m_axi_rready : out STD_LOGIC
  );
  end component pfm_dynamic_m02_regslice_0;
  signal auto_cc_to_m02_regslice_ARADDR : STD_LOGIC_VECTOR ( 12 downto 0 );
  signal auto_cc_to_m02_regslice_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal auto_cc_to_m02_regslice_ARREADY : STD_LOGIC;
  signal auto_cc_to_m02_regslice_ARVALID : STD_LOGIC;
  signal auto_cc_to_m02_regslice_AWADDR : STD_LOGIC_VECTOR ( 12 downto 0 );
  signal auto_cc_to_m02_regslice_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal auto_cc_to_m02_regslice_AWREADY : STD_LOGIC;
  signal auto_cc_to_m02_regslice_AWVALID : STD_LOGIC;
  signal auto_cc_to_m02_regslice_BREADY : STD_LOGIC;
  signal auto_cc_to_m02_regslice_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal auto_cc_to_m02_regslice_BVALID : STD_LOGIC;
  signal auto_cc_to_m02_regslice_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal auto_cc_to_m02_regslice_RREADY : STD_LOGIC;
  signal auto_cc_to_m02_regslice_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal auto_cc_to_m02_regslice_RVALID : STD_LOGIC;
  signal auto_cc_to_m02_regslice_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal auto_cc_to_m02_regslice_WREADY : STD_LOGIC;
  signal auto_cc_to_m02_regslice_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal auto_cc_to_m02_regslice_WVALID : STD_LOGIC;
  signal NLW_m02_regslice_m_axi_arprot_UNCONNECTED : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal NLW_m02_regslice_m_axi_awprot_UNCONNECTED : STD_LOGIC_VECTOR ( 2 downto 0 );
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of auto_cc : label is "axi_clock_converter_v2_1_23_axi_clock_converter,Vivado 2021.1";
  attribute X_CORE_INFO of m02_regslice : label is "axi_register_slice_v2_1_24_axi_register_slice,Vivado 2021.1";
begin
auto_cc: component pfm_dynamic_auto_cc_2
     port map (
      m_axi_aclk => M02_ACLK,
      m_axi_araddr(12 downto 0) => auto_cc_to_m02_regslice_ARADDR(12 downto 0),
      m_axi_aresetn => M02_ARESETN,
      m_axi_arprot(2 downto 0) => auto_cc_to_m02_regslice_ARPROT(2 downto 0),
      m_axi_arready => auto_cc_to_m02_regslice_ARREADY,
      m_axi_arvalid => auto_cc_to_m02_regslice_ARVALID,
      m_axi_awaddr(12 downto 0) => auto_cc_to_m02_regslice_AWADDR(12 downto 0),
      m_axi_awprot(2 downto 0) => auto_cc_to_m02_regslice_AWPROT(2 downto 0),
      m_axi_awready => auto_cc_to_m02_regslice_AWREADY,
      m_axi_awvalid => auto_cc_to_m02_regslice_AWVALID,
      m_axi_bready => auto_cc_to_m02_regslice_BREADY,
      m_axi_bresp(1 downto 0) => auto_cc_to_m02_regslice_BRESP(1 downto 0),
      m_axi_bvalid => auto_cc_to_m02_regslice_BVALID,
      m_axi_rdata(31 downto 0) => auto_cc_to_m02_regslice_RDATA(31 downto 0),
      m_axi_rready => auto_cc_to_m02_regslice_RREADY,
      m_axi_rresp(1 downto 0) => auto_cc_to_m02_regslice_RRESP(1 downto 0),
      m_axi_rvalid => auto_cc_to_m02_regslice_RVALID,
      m_axi_wdata(31 downto 0) => auto_cc_to_m02_regslice_WDATA(31 downto 0),
      m_axi_wready => auto_cc_to_m02_regslice_WREADY,
      m_axi_wstrb(3 downto 0) => auto_cc_to_m02_regslice_WSTRB(3 downto 0),
      m_axi_wvalid => auto_cc_to_m02_regslice_WVALID,
      s_axi_aclk => ACLK,
      s_axi_araddr(12 downto 0) => S_AXI_araddr(12 downto 0),
      s_axi_aresetn => ARESETN,
      s_axi_arprot(2 downto 0) => S_AXI_arprot(2 downto 0),
      s_axi_arready => S_AXI_arready,
      s_axi_arvalid => S_AXI_arvalid,
      s_axi_awaddr(12 downto 0) => S_AXI_awaddr(12 downto 0),
      s_axi_awprot(2 downto 0) => S_AXI_awprot(2 downto 0),
      s_axi_awready => S_AXI_awready,
      s_axi_awvalid => S_AXI_awvalid,
      s_axi_bready => S_AXI_bready,
      s_axi_bresp(1 downto 0) => S_AXI_bresp(1 downto 0),
      s_axi_bvalid => S_AXI_bvalid,
      s_axi_rdata(31 downto 0) => S_AXI_rdata(31 downto 0),
      s_axi_rready => S_AXI_rready,
      s_axi_rresp(1 downto 0) => S_AXI_rresp(1 downto 0),
      s_axi_rvalid => S_AXI_rvalid,
      s_axi_wdata(31 downto 0) => S_AXI_wdata(31 downto 0),
      s_axi_wready => S_AXI_wready,
      s_axi_wstrb(3 downto 0) => S_AXI_wstrb(3 downto 0),
      s_axi_wvalid => S_AXI_wvalid
    );
m02_regslice: component pfm_dynamic_m02_regslice_0
     port map (
      aclk => M02_ACLK,
      aresetn => M02_ARESETN,
      m_axi_araddr(12 downto 0) => M02_AXI_araddr(12 downto 0),
      m_axi_arprot(2 downto 0) => NLW_m02_regslice_m_axi_arprot_UNCONNECTED(2 downto 0),
      m_axi_arready => M02_AXI_arready,
      m_axi_arvalid => M02_AXI_arvalid,
      m_axi_awaddr(12 downto 0) => M02_AXI_awaddr(12 downto 0),
      m_axi_awprot(2 downto 0) => NLW_m02_regslice_m_axi_awprot_UNCONNECTED(2 downto 0),
      m_axi_awready => M02_AXI_awready,
      m_axi_awvalid => M02_AXI_awvalid,
      m_axi_bready => M02_AXI_bready,
      m_axi_bresp(1 downto 0) => M02_AXI_bresp(1 downto 0),
      m_axi_bvalid => M02_AXI_bvalid,
      m_axi_rdata(31 downto 0) => M02_AXI_rdata(31 downto 0),
      m_axi_rready => M02_AXI_rready,
      m_axi_rresp(1 downto 0) => M02_AXI_rresp(1 downto 0),
      m_axi_rvalid => M02_AXI_rvalid,
      m_axi_wdata(31 downto 0) => M02_AXI_wdata(31 downto 0),
      m_axi_wready => M02_AXI_wready,
      m_axi_wstrb(3 downto 0) => M02_AXI_wstrb(3 downto 0),
      m_axi_wvalid => M02_AXI_wvalid,
      s_axi_araddr(12 downto 0) => auto_cc_to_m02_regslice_ARADDR(12 downto 0),
      s_axi_arprot(2 downto 0) => auto_cc_to_m02_regslice_ARPROT(2 downto 0),
      s_axi_arready => auto_cc_to_m02_regslice_ARREADY,
      s_axi_arvalid => auto_cc_to_m02_regslice_ARVALID,
      s_axi_awaddr(12 downto 0) => auto_cc_to_m02_regslice_AWADDR(12 downto 0),
      s_axi_awprot(2 downto 0) => auto_cc_to_m02_regslice_AWPROT(2 downto 0),
      s_axi_awready => auto_cc_to_m02_regslice_AWREADY,
      s_axi_awvalid => auto_cc_to_m02_regslice_AWVALID,
      s_axi_bready => auto_cc_to_m02_regslice_BREADY,
      s_axi_bresp(1 downto 0) => auto_cc_to_m02_regslice_BRESP(1 downto 0),
      s_axi_bvalid => auto_cc_to_m02_regslice_BVALID,
      s_axi_rdata(31 downto 0) => auto_cc_to_m02_regslice_RDATA(31 downto 0),
      s_axi_rready => auto_cc_to_m02_regslice_RREADY,
      s_axi_rresp(1 downto 0) => auto_cc_to_m02_regslice_RRESP(1 downto 0),
      s_axi_rvalid => auto_cc_to_m02_regslice_RVALID,
      s_axi_wdata(31 downto 0) => auto_cc_to_m02_regslice_WDATA(31 downto 0),
      s_axi_wready => auto_cc_to_m02_regslice_WREADY,
      s_axi_wstrb(3 downto 0) => auto_cc_to_m02_regslice_WSTRB(3 downto 0),
      s_axi_wvalid => auto_cc_to_m02_regslice_WVALID
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity pfm_dynamic_m02_couplers_imp_1UBOH8H is
  port (
    s_axi_awready : out STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rvalid : out STD_LOGIC;
    M02_AXI_awaddr : out STD_LOGIC_VECTOR ( 11 downto 0 );
    M02_AXI_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M02_AXI_awvalid : out STD_LOGIC;
    M02_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M02_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M02_AXI_wvalid : out STD_LOGIC;
    M02_AXI_bready : out STD_LOGIC;
    M02_AXI_araddr : out STD_LOGIC_VECTOR ( 11 downto 0 );
    M02_AXI_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M02_AXI_arvalid : out STD_LOGIC;
    M02_AXI_rready : out STD_LOGIC;
    ACLK : in STD_LOGIC;
    ARESETN : in STD_LOGIC;
    m_axi_awaddr : in STD_LOGIC_VECTOR ( 11 downto 0 );
    m_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_awvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_wvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_bready : in STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_araddr : in STD_LOGIC_VECTOR ( 11 downto 0 );
    m_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_arvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_rready : in STD_LOGIC_VECTOR ( 0 to 0 );
    M00_ACLK : in STD_LOGIC;
    M00_ARESETN : in STD_LOGIC;
    M02_AXI_awready : in STD_LOGIC;
    M02_AXI_wready : in STD_LOGIC;
    M02_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M02_AXI_bvalid : in STD_LOGIC;
    M02_AXI_arready : in STD_LOGIC;
    M02_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M02_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M02_AXI_rvalid : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of pfm_dynamic_m02_couplers_imp_1UBOH8H : entity is "m02_couplers_imp_1UBOH8H";
end pfm_dynamic_m02_couplers_imp_1UBOH8H;

architecture STRUCTURE of pfm_dynamic_m02_couplers_imp_1UBOH8H is
  component pfm_dynamic_auto_cc_5 is
  port (
    s_axi_aclk : in STD_LOGIC;
    s_axi_aresetn : in STD_LOGIC;
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_araddr : in STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    m_axi_aclk : in STD_LOGIC;
    m_axi_aresetn : in STD_LOGIC;
    m_axi_awaddr : out STD_LOGIC_VECTOR ( 11 downto 0 );
    m_axi_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_awvalid : out STD_LOGIC;
    m_axi_awready : in STD_LOGIC;
    m_axi_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_wvalid : out STD_LOGIC;
    m_axi_wready : in STD_LOGIC;
    m_axi_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_bvalid : in STD_LOGIC;
    m_axi_bready : out STD_LOGIC;
    m_axi_araddr : out STD_LOGIC_VECTOR ( 11 downto 0 );
    m_axi_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_arvalid : out STD_LOGIC;
    m_axi_arready : in STD_LOGIC;
    m_axi_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_rvalid : in STD_LOGIC;
    m_axi_rready : out STD_LOGIC
  );
  end component pfm_dynamic_auto_cc_5;
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of auto_cc : label is "axi_clock_converter_v2_1_23_axi_clock_converter,Vivado 2021.1";
begin
auto_cc: component pfm_dynamic_auto_cc_5
     port map (
      m_axi_aclk => M00_ACLK,
      m_axi_araddr(11 downto 0) => M02_AXI_araddr(11 downto 0),
      m_axi_aresetn => M00_ARESETN,
      m_axi_arprot(2 downto 0) => M02_AXI_arprot(2 downto 0),
      m_axi_arready => M02_AXI_arready,
      m_axi_arvalid => M02_AXI_arvalid,
      m_axi_awaddr(11 downto 0) => M02_AXI_awaddr(11 downto 0),
      m_axi_awprot(2 downto 0) => M02_AXI_awprot(2 downto 0),
      m_axi_awready => M02_AXI_awready,
      m_axi_awvalid => M02_AXI_awvalid,
      m_axi_bready => M02_AXI_bready,
      m_axi_bresp(1 downto 0) => M02_AXI_bresp(1 downto 0),
      m_axi_bvalid => M02_AXI_bvalid,
      m_axi_rdata(31 downto 0) => M02_AXI_rdata(31 downto 0),
      m_axi_rready => M02_AXI_rready,
      m_axi_rresp(1 downto 0) => M02_AXI_rresp(1 downto 0),
      m_axi_rvalid => M02_AXI_rvalid,
      m_axi_wdata(31 downto 0) => M02_AXI_wdata(31 downto 0),
      m_axi_wready => M02_AXI_wready,
      m_axi_wstrb(3 downto 0) => M02_AXI_wstrb(3 downto 0),
      m_axi_wvalid => M02_AXI_wvalid,
      s_axi_aclk => ACLK,
      s_axi_araddr(11 downto 0) => m_axi_araddr(11 downto 0),
      s_axi_aresetn => ARESETN,
      s_axi_arprot(2 downto 0) => m_axi_arprot(2 downto 0),
      s_axi_arready => s_axi_arready,
      s_axi_arvalid => m_axi_arvalid(0),
      s_axi_awaddr(11 downto 0) => m_axi_awaddr(11 downto 0),
      s_axi_awprot(2 downto 0) => m_axi_awprot(2 downto 0),
      s_axi_awready => s_axi_awready,
      s_axi_awvalid => m_axi_awvalid(0),
      s_axi_bready => m_axi_bready(0),
      s_axi_bresp(1 downto 0) => s_axi_bresp(1 downto 0),
      s_axi_bvalid => s_axi_bvalid,
      s_axi_rdata(31 downto 0) => s_axi_rdata(31 downto 0),
      s_axi_rready => m_axi_rready(0),
      s_axi_rresp(1 downto 0) => s_axi_rresp(1 downto 0),
      s_axi_rvalid => s_axi_rvalid,
      s_axi_wdata(31 downto 0) => m_axi_wdata(31 downto 0),
      s_axi_wready => s_axi_wready,
      s_axi_wstrb(3 downto 0) => m_axi_wstrb(3 downto 0),
      s_axi_wvalid => m_axi_wvalid(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity pfm_dynamic_m03_couplers_imp_VAZ3RZ is
  port (
    s_axi_awready : out STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rvalid : out STD_LOGIC;
    M03_AXI_awaddr : out STD_LOGIC_VECTOR ( 11 downto 0 );
    M03_AXI_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M03_AXI_awvalid : out STD_LOGIC;
    M03_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M03_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M03_AXI_wvalid : out STD_LOGIC;
    M03_AXI_bready : out STD_LOGIC;
    M03_AXI_araddr : out STD_LOGIC_VECTOR ( 11 downto 0 );
    M03_AXI_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M03_AXI_arvalid : out STD_LOGIC;
    M03_AXI_rready : out STD_LOGIC;
    ACLK : in STD_LOGIC;
    ARESETN : in STD_LOGIC;
    m_axi_awaddr : in STD_LOGIC_VECTOR ( 11 downto 0 );
    m_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_awvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_wvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_bready : in STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_araddr : in STD_LOGIC_VECTOR ( 11 downto 0 );
    m_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_arvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_rready : in STD_LOGIC_VECTOR ( 0 to 0 );
    M00_ACLK : in STD_LOGIC;
    M00_ARESETN : in STD_LOGIC;
    M03_AXI_awready : in STD_LOGIC;
    M03_AXI_wready : in STD_LOGIC;
    M03_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M03_AXI_bvalid : in STD_LOGIC;
    M03_AXI_arready : in STD_LOGIC;
    M03_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M03_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M03_AXI_rvalid : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of pfm_dynamic_m03_couplers_imp_VAZ3RZ : entity is "m03_couplers_imp_VAZ3RZ";
end pfm_dynamic_m03_couplers_imp_VAZ3RZ;

architecture STRUCTURE of pfm_dynamic_m03_couplers_imp_VAZ3RZ is
  component pfm_dynamic_auto_cc_6 is
  port (
    s_axi_aclk : in STD_LOGIC;
    s_axi_aresetn : in STD_LOGIC;
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_araddr : in STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    m_axi_aclk : in STD_LOGIC;
    m_axi_aresetn : in STD_LOGIC;
    m_axi_awaddr : out STD_LOGIC_VECTOR ( 11 downto 0 );
    m_axi_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_awvalid : out STD_LOGIC;
    m_axi_awready : in STD_LOGIC;
    m_axi_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_wvalid : out STD_LOGIC;
    m_axi_wready : in STD_LOGIC;
    m_axi_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_bvalid : in STD_LOGIC;
    m_axi_bready : out STD_LOGIC;
    m_axi_araddr : out STD_LOGIC_VECTOR ( 11 downto 0 );
    m_axi_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_arvalid : out STD_LOGIC;
    m_axi_arready : in STD_LOGIC;
    m_axi_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_rvalid : in STD_LOGIC;
    m_axi_rready : out STD_LOGIC
  );
  end component pfm_dynamic_auto_cc_6;
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of auto_cc : label is "axi_clock_converter_v2_1_23_axi_clock_converter,Vivado 2021.1";
begin
auto_cc: component pfm_dynamic_auto_cc_6
     port map (
      m_axi_aclk => M00_ACLK,
      m_axi_araddr(11 downto 0) => M03_AXI_araddr(11 downto 0),
      m_axi_aresetn => M00_ARESETN,
      m_axi_arprot(2 downto 0) => M03_AXI_arprot(2 downto 0),
      m_axi_arready => M03_AXI_arready,
      m_axi_arvalid => M03_AXI_arvalid,
      m_axi_awaddr(11 downto 0) => M03_AXI_awaddr(11 downto 0),
      m_axi_awprot(2 downto 0) => M03_AXI_awprot(2 downto 0),
      m_axi_awready => M03_AXI_awready,
      m_axi_awvalid => M03_AXI_awvalid,
      m_axi_bready => M03_AXI_bready,
      m_axi_bresp(1 downto 0) => M03_AXI_bresp(1 downto 0),
      m_axi_bvalid => M03_AXI_bvalid,
      m_axi_rdata(31 downto 0) => M03_AXI_rdata(31 downto 0),
      m_axi_rready => M03_AXI_rready,
      m_axi_rresp(1 downto 0) => M03_AXI_rresp(1 downto 0),
      m_axi_rvalid => M03_AXI_rvalid,
      m_axi_wdata(31 downto 0) => M03_AXI_wdata(31 downto 0),
      m_axi_wready => M03_AXI_wready,
      m_axi_wstrb(3 downto 0) => M03_AXI_wstrb(3 downto 0),
      m_axi_wvalid => M03_AXI_wvalid,
      s_axi_aclk => ACLK,
      s_axi_araddr(11 downto 0) => m_axi_araddr(11 downto 0),
      s_axi_aresetn => ARESETN,
      s_axi_arprot(2 downto 0) => m_axi_arprot(2 downto 0),
      s_axi_arready => s_axi_arready,
      s_axi_arvalid => m_axi_arvalid(0),
      s_axi_awaddr(11 downto 0) => m_axi_awaddr(11 downto 0),
      s_axi_awprot(2 downto 0) => m_axi_awprot(2 downto 0),
      s_axi_awready => s_axi_awready,
      s_axi_awvalid => m_axi_awvalid(0),
      s_axi_bready => m_axi_bready(0),
      s_axi_bresp(1 downto 0) => s_axi_bresp(1 downto 0),
      s_axi_bvalid => s_axi_bvalid,
      s_axi_rdata(31 downto 0) => s_axi_rdata(31 downto 0),
      s_axi_rready => m_axi_rready(0),
      s_axi_rresp(1 downto 0) => s_axi_rresp(1 downto 0),
      s_axi_rvalid => s_axi_rvalid,
      s_axi_wdata(31 downto 0) => m_axi_wdata(31 downto 0),
      s_axi_wready => s_axi_wready,
      s_axi_wstrb(3 downto 0) => m_axi_wstrb(3 downto 0),
      s_axi_wvalid => m_axi_wvalid(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity pfm_dynamic_m04_couplers_imp_6ZRSSN is
  port (
    s_axi_awready : out STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rvalid : out STD_LOGIC;
    M04_AXI_awaddr : out STD_LOGIC_VECTOR ( 11 downto 0 );
    M04_AXI_awvalid : out STD_LOGIC;
    M04_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M04_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M04_AXI_wvalid : out STD_LOGIC;
    M04_AXI_bready : out STD_LOGIC;
    M04_AXI_araddr : out STD_LOGIC_VECTOR ( 11 downto 0 );
    M04_AXI_arvalid : out STD_LOGIC;
    M04_AXI_rready : out STD_LOGIC;
    ACLK : in STD_LOGIC;
    ARESETN : in STD_LOGIC;
    m_axi_awaddr : in STD_LOGIC_VECTOR ( 11 downto 0 );
    m_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_awvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_wvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_bready : in STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_araddr : in STD_LOGIC_VECTOR ( 11 downto 0 );
    m_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_arvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_rready : in STD_LOGIC_VECTOR ( 0 to 0 );
    M04_ACLK : in STD_LOGIC;
    M04_ARESETN : in STD_LOGIC;
    M04_AXI_awready : in STD_LOGIC;
    M04_AXI_wready : in STD_LOGIC;
    M04_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M04_AXI_bvalid : in STD_LOGIC;
    M04_AXI_arready : in STD_LOGIC;
    M04_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M04_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M04_AXI_rvalid : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of pfm_dynamic_m04_couplers_imp_6ZRSSN : entity is "m04_couplers_imp_6ZRSSN";
end pfm_dynamic_m04_couplers_imp_6ZRSSN;

architecture STRUCTURE of pfm_dynamic_m04_couplers_imp_6ZRSSN is
  component pfm_dynamic_auto_cc_7 is
  port (
    s_axi_aclk : in STD_LOGIC;
    s_axi_aresetn : in STD_LOGIC;
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_araddr : in STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    m_axi_aclk : in STD_LOGIC;
    m_axi_aresetn : in STD_LOGIC;
    m_axi_awaddr : out STD_LOGIC_VECTOR ( 11 downto 0 );
    m_axi_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_awvalid : out STD_LOGIC;
    m_axi_awready : in STD_LOGIC;
    m_axi_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_wvalid : out STD_LOGIC;
    m_axi_wready : in STD_LOGIC;
    m_axi_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_bvalid : in STD_LOGIC;
    m_axi_bready : out STD_LOGIC;
    m_axi_araddr : out STD_LOGIC_VECTOR ( 11 downto 0 );
    m_axi_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_arvalid : out STD_LOGIC;
    m_axi_arready : in STD_LOGIC;
    m_axi_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_rvalid : in STD_LOGIC;
    m_axi_rready : out STD_LOGIC
  );
  end component pfm_dynamic_auto_cc_7;
  signal NLW_auto_cc_m_axi_arprot_UNCONNECTED : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal NLW_auto_cc_m_axi_awprot_UNCONNECTED : STD_LOGIC_VECTOR ( 2 downto 0 );
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of auto_cc : label is "axi_clock_converter_v2_1_23_axi_clock_converter,Vivado 2021.1";
begin
auto_cc: component pfm_dynamic_auto_cc_7
     port map (
      m_axi_aclk => M04_ACLK,
      m_axi_araddr(11 downto 0) => M04_AXI_araddr(11 downto 0),
      m_axi_aresetn => M04_ARESETN,
      m_axi_arprot(2 downto 0) => NLW_auto_cc_m_axi_arprot_UNCONNECTED(2 downto 0),
      m_axi_arready => M04_AXI_arready,
      m_axi_arvalid => M04_AXI_arvalid,
      m_axi_awaddr(11 downto 0) => M04_AXI_awaddr(11 downto 0),
      m_axi_awprot(2 downto 0) => NLW_auto_cc_m_axi_awprot_UNCONNECTED(2 downto 0),
      m_axi_awready => M04_AXI_awready,
      m_axi_awvalid => M04_AXI_awvalid,
      m_axi_bready => M04_AXI_bready,
      m_axi_bresp(1 downto 0) => M04_AXI_bresp(1 downto 0),
      m_axi_bvalid => M04_AXI_bvalid,
      m_axi_rdata(31 downto 0) => M04_AXI_rdata(31 downto 0),
      m_axi_rready => M04_AXI_rready,
      m_axi_rresp(1 downto 0) => M04_AXI_rresp(1 downto 0),
      m_axi_rvalid => M04_AXI_rvalid,
      m_axi_wdata(31 downto 0) => M04_AXI_wdata(31 downto 0),
      m_axi_wready => M04_AXI_wready,
      m_axi_wstrb(3 downto 0) => M04_AXI_wstrb(3 downto 0),
      m_axi_wvalid => M04_AXI_wvalid,
      s_axi_aclk => ACLK,
      s_axi_araddr(11 downto 0) => m_axi_araddr(11 downto 0),
      s_axi_aresetn => ARESETN,
      s_axi_arprot(2 downto 0) => m_axi_arprot(2 downto 0),
      s_axi_arready => s_axi_arready,
      s_axi_arvalid => m_axi_arvalid(0),
      s_axi_awaddr(11 downto 0) => m_axi_awaddr(11 downto 0),
      s_axi_awprot(2 downto 0) => m_axi_awprot(2 downto 0),
      s_axi_awready => s_axi_awready,
      s_axi_awvalid => m_axi_awvalid(0),
      s_axi_bready => m_axi_bready(0),
      s_axi_bresp(1 downto 0) => s_axi_bresp(1 downto 0),
      s_axi_bvalid => s_axi_bvalid,
      s_axi_rdata(31 downto 0) => s_axi_rdata(31 downto 0),
      s_axi_rready => m_axi_rready(0),
      s_axi_rresp(1 downto 0) => s_axi_rresp(1 downto 0),
      s_axi_rvalid => s_axi_rvalid,
      s_axi_wdata(31 downto 0) => m_axi_wdata(31 downto 0),
      s_axi_wready => s_axi_wready,
      s_axi_wstrb(3 downto 0) => m_axi_wstrb(3 downto 0),
      s_axi_wvalid => m_axi_wvalid(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity pfm_dynamic_m07_couplers_imp_R8JF50 is
  port (
    s_axi_awready : out STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rvalid : out STD_LOGIC;
    M07_AXI_awaddr : out STD_LOGIC_VECTOR ( 11 downto 0 );
    M07_AXI_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M07_AXI_awvalid : out STD_LOGIC;
    M07_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M07_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M07_AXI_wvalid : out STD_LOGIC;
    M07_AXI_bready : out STD_LOGIC;
    M07_AXI_araddr : out STD_LOGIC_VECTOR ( 11 downto 0 );
    M07_AXI_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M07_AXI_arvalid : out STD_LOGIC;
    M07_AXI_rready : out STD_LOGIC;
    ACLK : in STD_LOGIC;
    ARESETN : in STD_LOGIC;
    m_axi_awaddr : in STD_LOGIC_VECTOR ( 11 downto 0 );
    m_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_awvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_wvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_bready : in STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_araddr : in STD_LOGIC_VECTOR ( 11 downto 0 );
    m_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_arvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_rready : in STD_LOGIC_VECTOR ( 0 to 0 );
    M00_ACLK : in STD_LOGIC;
    M00_ARESETN : in STD_LOGIC;
    M07_AXI_awready : in STD_LOGIC;
    M07_AXI_wready : in STD_LOGIC;
    M07_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M07_AXI_bvalid : in STD_LOGIC;
    M07_AXI_arready : in STD_LOGIC;
    M07_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M07_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M07_AXI_rvalid : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of pfm_dynamic_m07_couplers_imp_R8JF50 : entity is "m07_couplers_imp_R8JF50";
end pfm_dynamic_m07_couplers_imp_R8JF50;

architecture STRUCTURE of pfm_dynamic_m07_couplers_imp_R8JF50 is
  component pfm_dynamic_auto_cc_8 is
  port (
    s_axi_aclk : in STD_LOGIC;
    s_axi_aresetn : in STD_LOGIC;
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_araddr : in STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    m_axi_aclk : in STD_LOGIC;
    m_axi_aresetn : in STD_LOGIC;
    m_axi_awaddr : out STD_LOGIC_VECTOR ( 11 downto 0 );
    m_axi_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_awvalid : out STD_LOGIC;
    m_axi_awready : in STD_LOGIC;
    m_axi_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_wvalid : out STD_LOGIC;
    m_axi_wready : in STD_LOGIC;
    m_axi_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_bvalid : in STD_LOGIC;
    m_axi_bready : out STD_LOGIC;
    m_axi_araddr : out STD_LOGIC_VECTOR ( 11 downto 0 );
    m_axi_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_arvalid : out STD_LOGIC;
    m_axi_arready : in STD_LOGIC;
    m_axi_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_rvalid : in STD_LOGIC;
    m_axi_rready : out STD_LOGIC
  );
  end component pfm_dynamic_auto_cc_8;
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of auto_cc : label is "axi_clock_converter_v2_1_23_axi_clock_converter,Vivado 2021.1";
begin
auto_cc: component pfm_dynamic_auto_cc_8
     port map (
      m_axi_aclk => M00_ACLK,
      m_axi_araddr(11 downto 0) => M07_AXI_araddr(11 downto 0),
      m_axi_aresetn => M00_ARESETN,
      m_axi_arprot(2 downto 0) => M07_AXI_arprot(2 downto 0),
      m_axi_arready => M07_AXI_arready,
      m_axi_arvalid => M07_AXI_arvalid,
      m_axi_awaddr(11 downto 0) => M07_AXI_awaddr(11 downto 0),
      m_axi_awprot(2 downto 0) => M07_AXI_awprot(2 downto 0),
      m_axi_awready => M07_AXI_awready,
      m_axi_awvalid => M07_AXI_awvalid,
      m_axi_bready => M07_AXI_bready,
      m_axi_bresp(1 downto 0) => M07_AXI_bresp(1 downto 0),
      m_axi_bvalid => M07_AXI_bvalid,
      m_axi_rdata(31 downto 0) => M07_AXI_rdata(31 downto 0),
      m_axi_rready => M07_AXI_rready,
      m_axi_rresp(1 downto 0) => M07_AXI_rresp(1 downto 0),
      m_axi_rvalid => M07_AXI_rvalid,
      m_axi_wdata(31 downto 0) => M07_AXI_wdata(31 downto 0),
      m_axi_wready => M07_AXI_wready,
      m_axi_wstrb(3 downto 0) => M07_AXI_wstrb(3 downto 0),
      m_axi_wvalid => M07_AXI_wvalid,
      s_axi_aclk => ACLK,
      s_axi_araddr(11 downto 0) => m_axi_araddr(11 downto 0),
      s_axi_aresetn => ARESETN,
      s_axi_arprot(2 downto 0) => m_axi_arprot(2 downto 0),
      s_axi_arready => s_axi_arready,
      s_axi_arvalid => m_axi_arvalid(0),
      s_axi_awaddr(11 downto 0) => m_axi_awaddr(11 downto 0),
      s_axi_awprot(2 downto 0) => m_axi_awprot(2 downto 0),
      s_axi_awready => s_axi_awready,
      s_axi_awvalid => m_axi_awvalid(0),
      s_axi_bready => m_axi_bready(0),
      s_axi_bresp(1 downto 0) => s_axi_bresp(1 downto 0),
      s_axi_bvalid => s_axi_bvalid,
      s_axi_rdata(31 downto 0) => s_axi_rdata(31 downto 0),
      s_axi_rready => m_axi_rready(0),
      s_axi_rresp(1 downto 0) => s_axi_rresp(1 downto 0),
      s_axi_rvalid => s_axi_rvalid,
      s_axi_wdata(31 downto 0) => m_axi_wdata(31 downto 0),
      s_axi_wready => s_axi_wready,
      s_axi_wstrb(3 downto 0) => m_axi_wstrb(3 downto 0),
      s_axi_wvalid => m_axi_wvalid(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity pfm_dynamic_m08_couplers_imp_CTYQMI is
  port (
    s_axi_awready : out STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rvalid : out STD_LOGIC;
    M08_AXI_awaddr : out STD_LOGIC_VECTOR ( 11 downto 0 );
    M08_AXI_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M08_AXI_awvalid : out STD_LOGIC;
    M08_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M08_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M08_AXI_wvalid : out STD_LOGIC;
    M08_AXI_bready : out STD_LOGIC;
    M08_AXI_araddr : out STD_LOGIC_VECTOR ( 11 downto 0 );
    M08_AXI_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M08_AXI_arvalid : out STD_LOGIC;
    M08_AXI_rready : out STD_LOGIC;
    ACLK : in STD_LOGIC;
    ARESETN : in STD_LOGIC;
    m_axi_awaddr : in STD_LOGIC_VECTOR ( 11 downto 0 );
    m_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_awvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_wvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_bready : in STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_araddr : in STD_LOGIC_VECTOR ( 11 downto 0 );
    m_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_arvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_rready : in STD_LOGIC_VECTOR ( 0 to 0 );
    M00_ACLK : in STD_LOGIC;
    M00_ARESETN : in STD_LOGIC;
    M08_AXI_awready : in STD_LOGIC;
    M08_AXI_wready : in STD_LOGIC;
    M08_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M08_AXI_bvalid : in STD_LOGIC;
    M08_AXI_arready : in STD_LOGIC;
    M08_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M08_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M08_AXI_rvalid : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of pfm_dynamic_m08_couplers_imp_CTYQMI : entity is "m08_couplers_imp_CTYQMI";
end pfm_dynamic_m08_couplers_imp_CTYQMI;

architecture STRUCTURE of pfm_dynamic_m08_couplers_imp_CTYQMI is
  component pfm_dynamic_auto_cc_9 is
  port (
    s_axi_aclk : in STD_LOGIC;
    s_axi_aresetn : in STD_LOGIC;
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_araddr : in STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    m_axi_aclk : in STD_LOGIC;
    m_axi_aresetn : in STD_LOGIC;
    m_axi_awaddr : out STD_LOGIC_VECTOR ( 11 downto 0 );
    m_axi_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_awvalid : out STD_LOGIC;
    m_axi_awready : in STD_LOGIC;
    m_axi_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_wvalid : out STD_LOGIC;
    m_axi_wready : in STD_LOGIC;
    m_axi_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_bvalid : in STD_LOGIC;
    m_axi_bready : out STD_LOGIC;
    m_axi_araddr : out STD_LOGIC_VECTOR ( 11 downto 0 );
    m_axi_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_arvalid : out STD_LOGIC;
    m_axi_arready : in STD_LOGIC;
    m_axi_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_rvalid : in STD_LOGIC;
    m_axi_rready : out STD_LOGIC
  );
  end component pfm_dynamic_auto_cc_9;
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of auto_cc : label is "axi_clock_converter_v2_1_23_axi_clock_converter,Vivado 2021.1";
begin
auto_cc: component pfm_dynamic_auto_cc_9
     port map (
      m_axi_aclk => M00_ACLK,
      m_axi_araddr(11 downto 0) => M08_AXI_araddr(11 downto 0),
      m_axi_aresetn => M00_ARESETN,
      m_axi_arprot(2 downto 0) => M08_AXI_arprot(2 downto 0),
      m_axi_arready => M08_AXI_arready,
      m_axi_arvalid => M08_AXI_arvalid,
      m_axi_awaddr(11 downto 0) => M08_AXI_awaddr(11 downto 0),
      m_axi_awprot(2 downto 0) => M08_AXI_awprot(2 downto 0),
      m_axi_awready => M08_AXI_awready,
      m_axi_awvalid => M08_AXI_awvalid,
      m_axi_bready => M08_AXI_bready,
      m_axi_bresp(1 downto 0) => M08_AXI_bresp(1 downto 0),
      m_axi_bvalid => M08_AXI_bvalid,
      m_axi_rdata(31 downto 0) => M08_AXI_rdata(31 downto 0),
      m_axi_rready => M08_AXI_rready,
      m_axi_rresp(1 downto 0) => M08_AXI_rresp(1 downto 0),
      m_axi_rvalid => M08_AXI_rvalid,
      m_axi_wdata(31 downto 0) => M08_AXI_wdata(31 downto 0),
      m_axi_wready => M08_AXI_wready,
      m_axi_wstrb(3 downto 0) => M08_AXI_wstrb(3 downto 0),
      m_axi_wvalid => M08_AXI_wvalid,
      s_axi_aclk => ACLK,
      s_axi_araddr(11 downto 0) => m_axi_araddr(11 downto 0),
      s_axi_aresetn => ARESETN,
      s_axi_arprot(2 downto 0) => m_axi_arprot(2 downto 0),
      s_axi_arready => s_axi_arready,
      s_axi_arvalid => m_axi_arvalid(0),
      s_axi_awaddr(11 downto 0) => m_axi_awaddr(11 downto 0),
      s_axi_awprot(2 downto 0) => m_axi_awprot(2 downto 0),
      s_axi_awready => s_axi_awready,
      s_axi_awvalid => m_axi_awvalid(0),
      s_axi_bready => m_axi_bready(0),
      s_axi_bresp(1 downto 0) => s_axi_bresp(1 downto 0),
      s_axi_bvalid => s_axi_bvalid,
      s_axi_rdata(31 downto 0) => s_axi_rdata(31 downto 0),
      s_axi_rready => m_axi_rready(0),
      s_axi_rresp(1 downto 0) => s_axi_rresp(1 downto 0),
      s_axi_rvalid => s_axi_rvalid,
      s_axi_wdata(31 downto 0) => m_axi_wdata(31 downto 0),
      s_axi_wready => s_axi_wready,
      s_axi_wstrb(3 downto 0) => m_axi_wstrb(3 downto 0),
      s_axi_wvalid => m_axi_wvalid(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity pfm_dynamic_axi_interconnect_0_0 is
  port (
    ACLK : in STD_LOGIC;
    ARESETN : in STD_LOGIC;
    M00_ACLK : in STD_LOGIC;
    M00_ARESETN : in STD_LOGIC;
    M00_AXI_araddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_arready : in STD_LOGIC;
    M00_AXI_arvalid : out STD_LOGIC;
    M00_AXI_awaddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_awready : in STD_LOGIC;
    M00_AXI_awvalid : out STD_LOGIC;
    M00_AXI_bready : out STD_LOGIC;
    M00_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_bvalid : in STD_LOGIC;
    M00_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_rready : out STD_LOGIC;
    M00_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_rvalid : in STD_LOGIC;
    M00_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_wready : in STD_LOGIC;
    M00_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_wvalid : out STD_LOGIC;
    M01_ACLK : in STD_LOGIC;
    M01_ARESETN : in STD_LOGIC;
    M01_AXI_araddr : out STD_LOGIC_VECTOR ( 12 downto 0 );
    M01_AXI_arready : in STD_LOGIC;
    M01_AXI_arvalid : out STD_LOGIC;
    M01_AXI_awaddr : out STD_LOGIC_VECTOR ( 12 downto 0 );
    M01_AXI_awready : in STD_LOGIC;
    M01_AXI_awvalid : out STD_LOGIC;
    M01_AXI_bready : out STD_LOGIC;
    M01_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M01_AXI_bvalid : in STD_LOGIC;
    M01_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M01_AXI_rready : out STD_LOGIC;
    M01_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M01_AXI_rvalid : in STD_LOGIC;
    M01_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M01_AXI_wready : in STD_LOGIC;
    M01_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M01_AXI_wvalid : out STD_LOGIC;
    M02_ACLK : in STD_LOGIC;
    M02_ARESETN : in STD_LOGIC;
    M02_AXI_araddr : out STD_LOGIC_VECTOR ( 12 downto 0 );
    M02_AXI_arready : in STD_LOGIC;
    M02_AXI_arvalid : out STD_LOGIC;
    M02_AXI_awaddr : out STD_LOGIC_VECTOR ( 12 downto 0 );
    M02_AXI_awready : in STD_LOGIC;
    M02_AXI_awvalid : out STD_LOGIC;
    M02_AXI_bready : out STD_LOGIC;
    M02_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M02_AXI_bvalid : in STD_LOGIC;
    M02_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M02_AXI_rready : out STD_LOGIC;
    M02_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M02_AXI_rvalid : in STD_LOGIC;
    M02_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M02_AXI_wready : in STD_LOGIC;
    M02_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M02_AXI_wvalid : out STD_LOGIC;
    S00_ACLK : in STD_LOGIC;
    S00_ARESETN : in STD_LOGIC;
    S00_AXI_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_arready : out STD_LOGIC;
    S00_AXI_arvalid : in STD_LOGIC;
    S00_AXI_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_awready : out STD_LOGIC;
    S00_AXI_awvalid : in STD_LOGIC;
    S00_AXI_bready : in STD_LOGIC;
    S00_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_bvalid : out STD_LOGIC;
    S00_AXI_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_rready : in STD_LOGIC;
    S00_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_rvalid : out STD_LOGIC;
    S00_AXI_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_wready : out STD_LOGIC;
    S00_AXI_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_wvalid : in STD_LOGIC
  );
end pfm_dynamic_axi_interconnect_0_0;

architecture STRUCTURE of pfm_dynamic_axi_interconnect_0_0 is
  component pfm_dynamic_xbar_1 is
  port (
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_awready : out STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_wvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_wready : out STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_bready : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_arready : out STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_rready : in STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_awaddr : out STD_LOGIC_VECTOR ( 95 downto 0 );
    m_axi_awprot : out STD_LOGIC_VECTOR ( 8 downto 0 );
    m_axi_awvalid : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_awready : in STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_wdata : out STD_LOGIC_VECTOR ( 95 downto 0 );
    m_axi_wstrb : out STD_LOGIC_VECTOR ( 11 downto 0 );
    m_axi_wvalid : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_wready : in STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_bresp : in STD_LOGIC_VECTOR ( 5 downto 0 );
    m_axi_bvalid : in STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_bready : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_araddr : out STD_LOGIC_VECTOR ( 95 downto 0 );
    m_axi_arprot : out STD_LOGIC_VECTOR ( 8 downto 0 );
    m_axi_arvalid : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_arready : in STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_rdata : in STD_LOGIC_VECTOR ( 95 downto 0 );
    m_axi_rresp : in STD_LOGIC_VECTOR ( 5 downto 0 );
    m_axi_rvalid : in STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_rready : out STD_LOGIC_VECTOR ( 2 downto 0 )
  );
  end component pfm_dynamic_xbar_1;
  signal xbar_to_m00_couplers_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal xbar_to_m00_couplers_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal xbar_to_m00_couplers_ARREADY : STD_LOGIC;
  signal xbar_to_m00_couplers_ARVALID : STD_LOGIC;
  signal xbar_to_m00_couplers_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal xbar_to_m00_couplers_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal xbar_to_m00_couplers_AWREADY : STD_LOGIC;
  signal xbar_to_m00_couplers_AWVALID : STD_LOGIC;
  signal xbar_to_m00_couplers_BREADY : STD_LOGIC;
  signal xbar_to_m00_couplers_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal xbar_to_m00_couplers_BVALID : STD_LOGIC;
  signal xbar_to_m00_couplers_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal xbar_to_m00_couplers_RREADY : STD_LOGIC;
  signal xbar_to_m00_couplers_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal xbar_to_m00_couplers_RVALID : STD_LOGIC;
  signal xbar_to_m00_couplers_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal xbar_to_m00_couplers_WREADY : STD_LOGIC;
  signal xbar_to_m00_couplers_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal xbar_to_m00_couplers_WVALID : STD_LOGIC;
  signal xbar_to_m01_couplers_ARADDR : STD_LOGIC_VECTOR ( 63 downto 32 );
  signal xbar_to_m01_couplers_ARPROT : STD_LOGIC_VECTOR ( 5 downto 3 );
  signal xbar_to_m01_couplers_ARREADY : STD_LOGIC;
  signal xbar_to_m01_couplers_ARVALID : STD_LOGIC;
  signal xbar_to_m01_couplers_AWADDR : STD_LOGIC_VECTOR ( 63 downto 32 );
  signal xbar_to_m01_couplers_AWPROT : STD_LOGIC_VECTOR ( 5 downto 3 );
  signal xbar_to_m01_couplers_AWREADY : STD_LOGIC;
  signal xbar_to_m01_couplers_AWVALID : STD_LOGIC;
  signal xbar_to_m01_couplers_BREADY : STD_LOGIC;
  signal xbar_to_m01_couplers_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal xbar_to_m01_couplers_BVALID : STD_LOGIC;
  signal xbar_to_m01_couplers_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal xbar_to_m01_couplers_RREADY : STD_LOGIC;
  signal xbar_to_m01_couplers_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal xbar_to_m01_couplers_RVALID : STD_LOGIC;
  signal xbar_to_m01_couplers_WDATA : STD_LOGIC_VECTOR ( 63 downto 32 );
  signal xbar_to_m01_couplers_WREADY : STD_LOGIC;
  signal xbar_to_m01_couplers_WSTRB : STD_LOGIC_VECTOR ( 7 downto 4 );
  signal xbar_to_m01_couplers_WVALID : STD_LOGIC;
  signal xbar_to_m02_couplers_ARADDR : STD_LOGIC_VECTOR ( 95 downto 64 );
  signal xbar_to_m02_couplers_ARPROT : STD_LOGIC_VECTOR ( 8 downto 6 );
  signal xbar_to_m02_couplers_ARREADY : STD_LOGIC;
  signal xbar_to_m02_couplers_ARVALID : STD_LOGIC;
  signal xbar_to_m02_couplers_AWADDR : STD_LOGIC_VECTOR ( 95 downto 64 );
  signal xbar_to_m02_couplers_AWPROT : STD_LOGIC_VECTOR ( 8 downto 6 );
  signal xbar_to_m02_couplers_AWREADY : STD_LOGIC;
  signal xbar_to_m02_couplers_AWVALID : STD_LOGIC;
  signal xbar_to_m02_couplers_BREADY : STD_LOGIC;
  signal xbar_to_m02_couplers_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal xbar_to_m02_couplers_BVALID : STD_LOGIC;
  signal xbar_to_m02_couplers_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal xbar_to_m02_couplers_RREADY : STD_LOGIC;
  signal xbar_to_m02_couplers_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal xbar_to_m02_couplers_RVALID : STD_LOGIC;
  signal xbar_to_m02_couplers_WDATA : STD_LOGIC_VECTOR ( 95 downto 64 );
  signal xbar_to_m02_couplers_WREADY : STD_LOGIC;
  signal xbar_to_m02_couplers_WSTRB : STD_LOGIC_VECTOR ( 11 downto 8 );
  signal xbar_to_m02_couplers_WVALID : STD_LOGIC;
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of xbar : label is "axi_crossbar_v2_1_25_axi_crossbar,Vivado 2021.1";
begin
m00_couplers: entity work.pfm_dynamic_m00_couplers_imp_R2G0XH
     port map (
      ACLK => ACLK,
      ARESETN => ARESETN,
      M00_AXI_araddr(31 downto 0) => M00_AXI_araddr(31 downto 0),
      M00_AXI_arprot(2 downto 0) => M00_AXI_arprot(2 downto 0),
      M00_AXI_arready => M00_AXI_arready,
      M00_AXI_arvalid => M00_AXI_arvalid,
      M00_AXI_awaddr(31 downto 0) => M00_AXI_awaddr(31 downto 0),
      M00_AXI_awprot(2 downto 0) => M00_AXI_awprot(2 downto 0),
      M00_AXI_awready => M00_AXI_awready,
      M00_AXI_awvalid => M00_AXI_awvalid,
      M00_AXI_bready => M00_AXI_bready,
      M00_AXI_bresp(1 downto 0) => M00_AXI_bresp(1 downto 0),
      M00_AXI_bvalid => M00_AXI_bvalid,
      M00_AXI_rdata(31 downto 0) => M00_AXI_rdata(31 downto 0),
      M00_AXI_rready => M00_AXI_rready,
      M00_AXI_rresp(1 downto 0) => M00_AXI_rresp(1 downto 0),
      M00_AXI_rvalid => M00_AXI_rvalid,
      M00_AXI_wdata(31 downto 0) => M00_AXI_wdata(31 downto 0),
      M00_AXI_wready => M00_AXI_wready,
      M00_AXI_wstrb(3 downto 0) => M00_AXI_wstrb(3 downto 0),
      M00_AXI_wvalid => M00_AXI_wvalid,
      M02_ACLK => M02_ACLK,
      M02_ARESETN => M02_ARESETN,
      m_axi_araddr(31 downto 0) => xbar_to_m00_couplers_ARADDR(31 downto 0),
      m_axi_arprot(2 downto 0) => xbar_to_m00_couplers_ARPROT(2 downto 0),
      m_axi_arvalid(0) => xbar_to_m00_couplers_ARVALID,
      m_axi_awaddr(31 downto 0) => xbar_to_m00_couplers_AWADDR(31 downto 0),
      m_axi_awprot(2 downto 0) => xbar_to_m00_couplers_AWPROT(2 downto 0),
      m_axi_awvalid(0) => xbar_to_m00_couplers_AWVALID,
      m_axi_bready(0) => xbar_to_m00_couplers_BREADY,
      m_axi_rready(0) => xbar_to_m00_couplers_RREADY,
      m_axi_wdata(31 downto 0) => xbar_to_m00_couplers_WDATA(31 downto 0),
      m_axi_wstrb(3 downto 0) => xbar_to_m00_couplers_WSTRB(3 downto 0),
      m_axi_wvalid(0) => xbar_to_m00_couplers_WVALID,
      s_axi_arready => xbar_to_m00_couplers_ARREADY,
      s_axi_awready => xbar_to_m00_couplers_AWREADY,
      s_axi_bresp(1 downto 0) => xbar_to_m00_couplers_BRESP(1 downto 0),
      s_axi_bvalid => xbar_to_m00_couplers_BVALID,
      s_axi_rdata(31 downto 0) => xbar_to_m00_couplers_RDATA(31 downto 0),
      s_axi_rresp(1 downto 0) => xbar_to_m00_couplers_RRESP(1 downto 0),
      s_axi_rvalid => xbar_to_m00_couplers_RVALID,
      s_axi_wready => xbar_to_m00_couplers_WREADY
    );
m01_couplers: entity work.pfm_dynamic_m01_couplers_imp_1YKJPRF
     port map (
      ACLK => ACLK,
      ARESETN => ARESETN,
      M01_AXI_araddr(12 downto 0) => M01_AXI_araddr(12 downto 0),
      M01_AXI_arready => M01_AXI_arready,
      M01_AXI_arvalid => M01_AXI_arvalid,
      M01_AXI_awaddr(12 downto 0) => M01_AXI_awaddr(12 downto 0),
      M01_AXI_awready => M01_AXI_awready,
      M01_AXI_awvalid => M01_AXI_awvalid,
      M01_AXI_bready => M01_AXI_bready,
      M01_AXI_bresp(1 downto 0) => M01_AXI_bresp(1 downto 0),
      M01_AXI_bvalid => M01_AXI_bvalid,
      M01_AXI_rdata(31 downto 0) => M01_AXI_rdata(31 downto 0),
      M01_AXI_rready => M01_AXI_rready,
      M01_AXI_rresp(1 downto 0) => M01_AXI_rresp(1 downto 0),
      M01_AXI_rvalid => M01_AXI_rvalid,
      M01_AXI_wdata(31 downto 0) => M01_AXI_wdata(31 downto 0),
      M01_AXI_wready => M01_AXI_wready,
      M01_AXI_wstrb(3 downto 0) => M01_AXI_wstrb(3 downto 0),
      M01_AXI_wvalid => M01_AXI_wvalid,
      M02_ACLK => M02_ACLK,
      M02_ARESETN => M02_ARESETN,
      S_AXI_araddr(12 downto 0) => xbar_to_m01_couplers_ARADDR(44 downto 32),
      S_AXI_arprot(2 downto 0) => xbar_to_m01_couplers_ARPROT(5 downto 3),
      S_AXI_arready => xbar_to_m01_couplers_ARREADY,
      S_AXI_arvalid => xbar_to_m01_couplers_ARVALID,
      S_AXI_awaddr(12 downto 0) => xbar_to_m01_couplers_AWADDR(44 downto 32),
      S_AXI_awprot(2 downto 0) => xbar_to_m01_couplers_AWPROT(5 downto 3),
      S_AXI_awready => xbar_to_m01_couplers_AWREADY,
      S_AXI_awvalid => xbar_to_m01_couplers_AWVALID,
      S_AXI_bready => xbar_to_m01_couplers_BREADY,
      S_AXI_bresp(1 downto 0) => xbar_to_m01_couplers_BRESP(1 downto 0),
      S_AXI_bvalid => xbar_to_m01_couplers_BVALID,
      S_AXI_rdata(31 downto 0) => xbar_to_m01_couplers_RDATA(31 downto 0),
      S_AXI_rready => xbar_to_m01_couplers_RREADY,
      S_AXI_rresp(1 downto 0) => xbar_to_m01_couplers_RRESP(1 downto 0),
      S_AXI_rvalid => xbar_to_m01_couplers_RVALID,
      S_AXI_wdata(31 downto 0) => xbar_to_m01_couplers_WDATA(63 downto 32),
      S_AXI_wready => xbar_to_m01_couplers_WREADY,
      S_AXI_wstrb(3 downto 0) => xbar_to_m01_couplers_WSTRB(7 downto 4),
      S_AXI_wvalid => xbar_to_m01_couplers_WVALID
    );
m02_couplers: entity work.pfm_dynamic_m02_couplers_imp_10ZDWAW
     port map (
      ACLK => ACLK,
      ARESETN => ARESETN,
      M02_ACLK => M02_ACLK,
      M02_ARESETN => M02_ARESETN,
      M02_AXI_araddr(12 downto 0) => M02_AXI_araddr(12 downto 0),
      M02_AXI_arready => M02_AXI_arready,
      M02_AXI_arvalid => M02_AXI_arvalid,
      M02_AXI_awaddr(12 downto 0) => M02_AXI_awaddr(12 downto 0),
      M02_AXI_awready => M02_AXI_awready,
      M02_AXI_awvalid => M02_AXI_awvalid,
      M02_AXI_bready => M02_AXI_bready,
      M02_AXI_bresp(1 downto 0) => M02_AXI_bresp(1 downto 0),
      M02_AXI_bvalid => M02_AXI_bvalid,
      M02_AXI_rdata(31 downto 0) => M02_AXI_rdata(31 downto 0),
      M02_AXI_rready => M02_AXI_rready,
      M02_AXI_rresp(1 downto 0) => M02_AXI_rresp(1 downto 0),
      M02_AXI_rvalid => M02_AXI_rvalid,
      M02_AXI_wdata(31 downto 0) => M02_AXI_wdata(31 downto 0),
      M02_AXI_wready => M02_AXI_wready,
      M02_AXI_wstrb(3 downto 0) => M02_AXI_wstrb(3 downto 0),
      M02_AXI_wvalid => M02_AXI_wvalid,
      S_AXI_araddr(12 downto 0) => xbar_to_m02_couplers_ARADDR(76 downto 64),
      S_AXI_arprot(2 downto 0) => xbar_to_m02_couplers_ARPROT(8 downto 6),
      S_AXI_arready => xbar_to_m02_couplers_ARREADY,
      S_AXI_arvalid => xbar_to_m02_couplers_ARVALID,
      S_AXI_awaddr(12 downto 0) => xbar_to_m02_couplers_AWADDR(76 downto 64),
      S_AXI_awprot(2 downto 0) => xbar_to_m02_couplers_AWPROT(8 downto 6),
      S_AXI_awready => xbar_to_m02_couplers_AWREADY,
      S_AXI_awvalid => xbar_to_m02_couplers_AWVALID,
      S_AXI_bready => xbar_to_m02_couplers_BREADY,
      S_AXI_bresp(1 downto 0) => xbar_to_m02_couplers_BRESP(1 downto 0),
      S_AXI_bvalid => xbar_to_m02_couplers_BVALID,
      S_AXI_rdata(31 downto 0) => xbar_to_m02_couplers_RDATA(31 downto 0),
      S_AXI_rready => xbar_to_m02_couplers_RREADY,
      S_AXI_rresp(1 downto 0) => xbar_to_m02_couplers_RRESP(1 downto 0),
      S_AXI_rvalid => xbar_to_m02_couplers_RVALID,
      S_AXI_wdata(31 downto 0) => xbar_to_m02_couplers_WDATA(95 downto 64),
      S_AXI_wready => xbar_to_m02_couplers_WREADY,
      S_AXI_wstrb(3 downto 0) => xbar_to_m02_couplers_WSTRB(11 downto 8),
      S_AXI_wvalid => xbar_to_m02_couplers_WVALID
    );
xbar: component pfm_dynamic_xbar_1
     port map (
      aclk => ACLK,
      aresetn => ARESETN,
      m_axi_araddr(95 downto 64) => xbar_to_m02_couplers_ARADDR(95 downto 64),
      m_axi_araddr(63 downto 32) => xbar_to_m01_couplers_ARADDR(63 downto 32),
      m_axi_araddr(31 downto 0) => xbar_to_m00_couplers_ARADDR(31 downto 0),
      m_axi_arprot(8 downto 6) => xbar_to_m02_couplers_ARPROT(8 downto 6),
      m_axi_arprot(5 downto 3) => xbar_to_m01_couplers_ARPROT(5 downto 3),
      m_axi_arprot(2 downto 0) => xbar_to_m00_couplers_ARPROT(2 downto 0),
      m_axi_arready(2) => xbar_to_m02_couplers_ARREADY,
      m_axi_arready(1) => xbar_to_m01_couplers_ARREADY,
      m_axi_arready(0) => xbar_to_m00_couplers_ARREADY,
      m_axi_arvalid(2) => xbar_to_m02_couplers_ARVALID,
      m_axi_arvalid(1) => xbar_to_m01_couplers_ARVALID,
      m_axi_arvalid(0) => xbar_to_m00_couplers_ARVALID,
      m_axi_awaddr(95 downto 64) => xbar_to_m02_couplers_AWADDR(95 downto 64),
      m_axi_awaddr(63 downto 32) => xbar_to_m01_couplers_AWADDR(63 downto 32),
      m_axi_awaddr(31 downto 0) => xbar_to_m00_couplers_AWADDR(31 downto 0),
      m_axi_awprot(8 downto 6) => xbar_to_m02_couplers_AWPROT(8 downto 6),
      m_axi_awprot(5 downto 3) => xbar_to_m01_couplers_AWPROT(5 downto 3),
      m_axi_awprot(2 downto 0) => xbar_to_m00_couplers_AWPROT(2 downto 0),
      m_axi_awready(2) => xbar_to_m02_couplers_AWREADY,
      m_axi_awready(1) => xbar_to_m01_couplers_AWREADY,
      m_axi_awready(0) => xbar_to_m00_couplers_AWREADY,
      m_axi_awvalid(2) => xbar_to_m02_couplers_AWVALID,
      m_axi_awvalid(1) => xbar_to_m01_couplers_AWVALID,
      m_axi_awvalid(0) => xbar_to_m00_couplers_AWVALID,
      m_axi_bready(2) => xbar_to_m02_couplers_BREADY,
      m_axi_bready(1) => xbar_to_m01_couplers_BREADY,
      m_axi_bready(0) => xbar_to_m00_couplers_BREADY,
      m_axi_bresp(5 downto 4) => xbar_to_m02_couplers_BRESP(1 downto 0),
      m_axi_bresp(3 downto 2) => xbar_to_m01_couplers_BRESP(1 downto 0),
      m_axi_bresp(1 downto 0) => xbar_to_m00_couplers_BRESP(1 downto 0),
      m_axi_bvalid(2) => xbar_to_m02_couplers_BVALID,
      m_axi_bvalid(1) => xbar_to_m01_couplers_BVALID,
      m_axi_bvalid(0) => xbar_to_m00_couplers_BVALID,
      m_axi_rdata(95 downto 64) => xbar_to_m02_couplers_RDATA(31 downto 0),
      m_axi_rdata(63 downto 32) => xbar_to_m01_couplers_RDATA(31 downto 0),
      m_axi_rdata(31 downto 0) => xbar_to_m00_couplers_RDATA(31 downto 0),
      m_axi_rready(2) => xbar_to_m02_couplers_RREADY,
      m_axi_rready(1) => xbar_to_m01_couplers_RREADY,
      m_axi_rready(0) => xbar_to_m00_couplers_RREADY,
      m_axi_rresp(5 downto 4) => xbar_to_m02_couplers_RRESP(1 downto 0),
      m_axi_rresp(3 downto 2) => xbar_to_m01_couplers_RRESP(1 downto 0),
      m_axi_rresp(1 downto 0) => xbar_to_m00_couplers_RRESP(1 downto 0),
      m_axi_rvalid(2) => xbar_to_m02_couplers_RVALID,
      m_axi_rvalid(1) => xbar_to_m01_couplers_RVALID,
      m_axi_rvalid(0) => xbar_to_m00_couplers_RVALID,
      m_axi_wdata(95 downto 64) => xbar_to_m02_couplers_WDATA(95 downto 64),
      m_axi_wdata(63 downto 32) => xbar_to_m01_couplers_WDATA(63 downto 32),
      m_axi_wdata(31 downto 0) => xbar_to_m00_couplers_WDATA(31 downto 0),
      m_axi_wready(2) => xbar_to_m02_couplers_WREADY,
      m_axi_wready(1) => xbar_to_m01_couplers_WREADY,
      m_axi_wready(0) => xbar_to_m00_couplers_WREADY,
      m_axi_wstrb(11 downto 8) => xbar_to_m02_couplers_WSTRB(11 downto 8),
      m_axi_wstrb(7 downto 4) => xbar_to_m01_couplers_WSTRB(7 downto 4),
      m_axi_wstrb(3 downto 0) => xbar_to_m00_couplers_WSTRB(3 downto 0),
      m_axi_wvalid(2) => xbar_to_m02_couplers_WVALID,
      m_axi_wvalid(1) => xbar_to_m01_couplers_WVALID,
      m_axi_wvalid(0) => xbar_to_m00_couplers_WVALID,
      s_axi_araddr(31 downto 0) => S00_AXI_araddr(31 downto 0),
      s_axi_arprot(2 downto 0) => S00_AXI_arprot(2 downto 0),
      s_axi_arready(0) => S00_AXI_arready,
      s_axi_arvalid(0) => S00_AXI_arvalid,
      s_axi_awaddr(31 downto 0) => S00_AXI_awaddr(31 downto 0),
      s_axi_awprot(2 downto 0) => S00_AXI_awprot(2 downto 0),
      s_axi_awready(0) => S00_AXI_awready,
      s_axi_awvalid(0) => S00_AXI_awvalid,
      s_axi_bready(0) => S00_AXI_bready,
      s_axi_bresp(1 downto 0) => S00_AXI_bresp(1 downto 0),
      s_axi_bvalid(0) => S00_AXI_bvalid,
      s_axi_rdata(31 downto 0) => S00_AXI_rdata(31 downto 0),
      s_axi_rready(0) => S00_AXI_rready,
      s_axi_rresp(1 downto 0) => S00_AXI_rresp(1 downto 0),
      s_axi_rvalid(0) => S00_AXI_rvalid,
      s_axi_wdata(31 downto 0) => S00_AXI_wdata(31 downto 0),
      s_axi_wready(0) => S00_AXI_wready,
      s_axi_wstrb(3 downto 0) => S00_AXI_wstrb(3 downto 0),
      s_axi_wvalid(0) => S00_AXI_wvalid
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity pfm_dynamic_axil_intc_0 is
  port (
    ACLK : in STD_LOGIC;
    ARESETN : in STD_LOGIC;
    M00_ACLK : in STD_LOGIC;
    M00_ARESETN : in STD_LOGIC;
    M00_AXI_araddr : out STD_LOGIC_VECTOR ( 11 downto 0 );
    M00_AXI_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_arready : in STD_LOGIC;
    M00_AXI_arvalid : out STD_LOGIC;
    M00_AXI_awaddr : out STD_LOGIC_VECTOR ( 11 downto 0 );
    M00_AXI_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_awready : in STD_LOGIC;
    M00_AXI_awvalid : out STD_LOGIC;
    M00_AXI_bready : out STD_LOGIC;
    M00_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_bvalid : in STD_LOGIC;
    M00_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_rready : out STD_LOGIC;
    M00_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_rvalid : in STD_LOGIC;
    M00_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_wready : in STD_LOGIC;
    M00_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_wvalid : out STD_LOGIC;
    M01_ACLK : in STD_LOGIC;
    M01_ARESETN : in STD_LOGIC;
    M01_AXI_araddr : out STD_LOGIC_VECTOR ( 11 downto 0 );
    M01_AXI_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M01_AXI_arready : in STD_LOGIC;
    M01_AXI_arvalid : out STD_LOGIC;
    M01_AXI_awaddr : out STD_LOGIC_VECTOR ( 11 downto 0 );
    M01_AXI_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M01_AXI_awready : in STD_LOGIC;
    M01_AXI_awvalid : out STD_LOGIC;
    M01_AXI_bready : out STD_LOGIC;
    M01_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M01_AXI_bvalid : in STD_LOGIC;
    M01_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M01_AXI_rready : out STD_LOGIC;
    M01_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M01_AXI_rvalid : in STD_LOGIC;
    M01_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M01_AXI_wready : in STD_LOGIC;
    M01_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M01_AXI_wvalid : out STD_LOGIC;
    M02_ACLK : in STD_LOGIC;
    M02_ARESETN : in STD_LOGIC;
    M02_AXI_araddr : out STD_LOGIC_VECTOR ( 11 downto 0 );
    M02_AXI_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M02_AXI_arready : in STD_LOGIC;
    M02_AXI_arvalid : out STD_LOGIC;
    M02_AXI_awaddr : out STD_LOGIC_VECTOR ( 11 downto 0 );
    M02_AXI_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M02_AXI_awready : in STD_LOGIC;
    M02_AXI_awvalid : out STD_LOGIC;
    M02_AXI_bready : out STD_LOGIC;
    M02_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M02_AXI_bvalid : in STD_LOGIC;
    M02_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M02_AXI_rready : out STD_LOGIC;
    M02_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M02_AXI_rvalid : in STD_LOGIC;
    M02_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M02_AXI_wready : in STD_LOGIC;
    M02_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M02_AXI_wvalid : out STD_LOGIC;
    M03_ACLK : in STD_LOGIC;
    M03_ARESETN : in STD_LOGIC;
    M03_AXI_araddr : out STD_LOGIC_VECTOR ( 11 downto 0 );
    M03_AXI_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M03_AXI_arready : in STD_LOGIC;
    M03_AXI_arvalid : out STD_LOGIC;
    M03_AXI_awaddr : out STD_LOGIC_VECTOR ( 11 downto 0 );
    M03_AXI_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M03_AXI_awready : in STD_LOGIC;
    M03_AXI_awvalid : out STD_LOGIC;
    M03_AXI_bready : out STD_LOGIC;
    M03_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M03_AXI_bvalid : in STD_LOGIC;
    M03_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M03_AXI_rready : out STD_LOGIC;
    M03_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M03_AXI_rvalid : in STD_LOGIC;
    M03_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M03_AXI_wready : in STD_LOGIC;
    M03_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M03_AXI_wvalid : out STD_LOGIC;
    M04_ACLK : in STD_LOGIC;
    M04_ARESETN : in STD_LOGIC;
    M04_AXI_araddr : out STD_LOGIC_VECTOR ( 11 downto 0 );
    M04_AXI_arready : in STD_LOGIC;
    M04_AXI_arvalid : out STD_LOGIC;
    M04_AXI_awaddr : out STD_LOGIC_VECTOR ( 11 downto 0 );
    M04_AXI_awready : in STD_LOGIC;
    M04_AXI_awvalid : out STD_LOGIC;
    M04_AXI_bready : out STD_LOGIC;
    M04_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M04_AXI_bvalid : in STD_LOGIC;
    M04_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M04_AXI_rready : out STD_LOGIC;
    M04_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M04_AXI_rvalid : in STD_LOGIC;
    M04_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M04_AXI_wready : in STD_LOGIC;
    M04_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M04_AXI_wvalid : out STD_LOGIC;
    M05_ACLK : in STD_LOGIC;
    M05_ARESETN : in STD_LOGIC;
    M05_AXI_araddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M05_AXI_arready : in STD_LOGIC;
    M05_AXI_arvalid : out STD_LOGIC;
    M05_AXI_awaddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M05_AXI_awready : in STD_LOGIC;
    M05_AXI_awvalid : out STD_LOGIC;
    M05_AXI_bready : out STD_LOGIC;
    M05_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M05_AXI_bvalid : in STD_LOGIC;
    M05_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M05_AXI_rready : out STD_LOGIC;
    M05_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M05_AXI_rvalid : in STD_LOGIC;
    M05_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M05_AXI_wready : in STD_LOGIC;
    M05_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M05_AXI_wvalid : out STD_LOGIC;
    M06_ACLK : in STD_LOGIC;
    M06_ARESETN : in STD_LOGIC;
    M06_AXI_araddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M06_AXI_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M06_AXI_arready : in STD_LOGIC;
    M06_AXI_arvalid : out STD_LOGIC;
    M06_AXI_awaddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M06_AXI_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M06_AXI_awready : in STD_LOGIC;
    M06_AXI_awvalid : out STD_LOGIC;
    M06_AXI_bready : out STD_LOGIC;
    M06_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M06_AXI_bvalid : in STD_LOGIC;
    M06_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M06_AXI_rready : out STD_LOGIC;
    M06_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M06_AXI_rvalid : in STD_LOGIC;
    M06_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M06_AXI_wready : in STD_LOGIC;
    M06_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M06_AXI_wvalid : out STD_LOGIC;
    M07_ACLK : in STD_LOGIC;
    M07_ARESETN : in STD_LOGIC;
    M07_AXI_araddr : out STD_LOGIC_VECTOR ( 11 downto 0 );
    M07_AXI_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M07_AXI_arready : in STD_LOGIC;
    M07_AXI_arvalid : out STD_LOGIC;
    M07_AXI_awaddr : out STD_LOGIC_VECTOR ( 11 downto 0 );
    M07_AXI_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M07_AXI_awready : in STD_LOGIC;
    M07_AXI_awvalid : out STD_LOGIC;
    M07_AXI_bready : out STD_LOGIC;
    M07_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M07_AXI_bvalid : in STD_LOGIC;
    M07_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M07_AXI_rready : out STD_LOGIC;
    M07_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M07_AXI_rvalid : in STD_LOGIC;
    M07_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M07_AXI_wready : in STD_LOGIC;
    M07_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M07_AXI_wvalid : out STD_LOGIC;
    M08_ACLK : in STD_LOGIC;
    M08_ARESETN : in STD_LOGIC;
    M08_AXI_araddr : out STD_LOGIC_VECTOR ( 11 downto 0 );
    M08_AXI_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M08_AXI_arready : in STD_LOGIC;
    M08_AXI_arvalid : out STD_LOGIC;
    M08_AXI_awaddr : out STD_LOGIC_VECTOR ( 11 downto 0 );
    M08_AXI_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M08_AXI_awready : in STD_LOGIC;
    M08_AXI_awvalid : out STD_LOGIC;
    M08_AXI_bready : out STD_LOGIC;
    M08_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M08_AXI_bvalid : in STD_LOGIC;
    M08_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M08_AXI_rready : out STD_LOGIC;
    M08_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M08_AXI_rvalid : in STD_LOGIC;
    M08_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M08_AXI_wready : in STD_LOGIC;
    M08_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M08_AXI_wvalid : out STD_LOGIC;
    S00_ACLK : in STD_LOGIC;
    S00_ARESETN : in STD_LOGIC;
    S00_AXI_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_arready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_arvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_awready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_awvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_bready : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_bvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_rready : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_rvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_wready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_wvalid : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
end pfm_dynamic_axil_intc_0;

architecture STRUCTURE of pfm_dynamic_axil_intc_0 is
  component pfm_dynamic_xbar_0 is
  port (
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_awready : out STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_wvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_wready : out STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_bready : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_arready : out STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_rready : in STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_awaddr : out STD_LOGIC_VECTOR ( 287 downto 0 );
    m_axi_awprot : out STD_LOGIC_VECTOR ( 26 downto 0 );
    m_axi_awvalid : out STD_LOGIC_VECTOR ( 8 downto 0 );
    m_axi_awready : in STD_LOGIC_VECTOR ( 8 downto 0 );
    m_axi_wdata : out STD_LOGIC_VECTOR ( 287 downto 0 );
    m_axi_wstrb : out STD_LOGIC_VECTOR ( 35 downto 0 );
    m_axi_wvalid : out STD_LOGIC_VECTOR ( 8 downto 0 );
    m_axi_wready : in STD_LOGIC_VECTOR ( 8 downto 0 );
    m_axi_bresp : in STD_LOGIC_VECTOR ( 17 downto 0 );
    m_axi_bvalid : in STD_LOGIC_VECTOR ( 8 downto 0 );
    m_axi_bready : out STD_LOGIC_VECTOR ( 8 downto 0 );
    m_axi_araddr : out STD_LOGIC_VECTOR ( 287 downto 0 );
    m_axi_arprot : out STD_LOGIC_VECTOR ( 26 downto 0 );
    m_axi_arvalid : out STD_LOGIC_VECTOR ( 8 downto 0 );
    m_axi_arready : in STD_LOGIC_VECTOR ( 8 downto 0 );
    m_axi_rdata : in STD_LOGIC_VECTOR ( 287 downto 0 );
    m_axi_rresp : in STD_LOGIC_VECTOR ( 17 downto 0 );
    m_axi_rvalid : in STD_LOGIC_VECTOR ( 8 downto 0 );
    m_axi_rready : out STD_LOGIC_VECTOR ( 8 downto 0 )
  );
  end component pfm_dynamic_xbar_0;
  signal \<const0>\ : STD_LOGIC;
  signal \^m05_axi_araddr\ : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal \^m05_axi_awaddr\ : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal xbar_n_137 : STD_LOGIC;
  signal xbar_n_138 : STD_LOGIC;
  signal xbar_n_139 : STD_LOGIC;
  signal xbar_n_140 : STD_LOGIC;
  signal xbar_n_141 : STD_LOGIC;
  signal xbar_n_142 : STD_LOGIC;
  signal xbar_n_143 : STD_LOGIC;
  signal xbar_n_144 : STD_LOGIC;
  signal xbar_n_145 : STD_LOGIC;
  signal xbar_n_146 : STD_LOGIC;
  signal xbar_n_147 : STD_LOGIC;
  signal xbar_n_148 : STD_LOGIC;
  signal xbar_n_149 : STD_LOGIC;
  signal xbar_n_150 : STD_LOGIC;
  signal xbar_n_151 : STD_LOGIC;
  signal xbar_n_152 : STD_LOGIC;
  signal xbar_n_153 : STD_LOGIC;
  signal xbar_n_154 : STD_LOGIC;
  signal xbar_n_155 : STD_LOGIC;
  signal xbar_n_156 : STD_LOGIC;
  signal xbar_n_803 : STD_LOGIC;
  signal xbar_n_804 : STD_LOGIC;
  signal xbar_n_805 : STD_LOGIC;
  signal xbar_n_806 : STD_LOGIC;
  signal xbar_n_807 : STD_LOGIC;
  signal xbar_n_808 : STD_LOGIC;
  signal xbar_n_809 : STD_LOGIC;
  signal xbar_n_810 : STD_LOGIC;
  signal xbar_n_811 : STD_LOGIC;
  signal xbar_n_812 : STD_LOGIC;
  signal xbar_n_813 : STD_LOGIC;
  signal xbar_n_814 : STD_LOGIC;
  signal xbar_n_815 : STD_LOGIC;
  signal xbar_n_816 : STD_LOGIC;
  signal xbar_n_817 : STD_LOGIC;
  signal xbar_n_818 : STD_LOGIC;
  signal xbar_n_819 : STD_LOGIC;
  signal xbar_n_820 : STD_LOGIC;
  signal xbar_n_821 : STD_LOGIC;
  signal xbar_n_822 : STD_LOGIC;
  signal xbar_to_m00_couplers_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal xbar_to_m00_couplers_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal xbar_to_m00_couplers_ARREADY : STD_LOGIC;
  signal xbar_to_m00_couplers_ARVALID : STD_LOGIC;
  signal xbar_to_m00_couplers_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal xbar_to_m00_couplers_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal xbar_to_m00_couplers_AWREADY : STD_LOGIC;
  signal xbar_to_m00_couplers_AWVALID : STD_LOGIC;
  signal xbar_to_m00_couplers_BREADY : STD_LOGIC;
  signal xbar_to_m00_couplers_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal xbar_to_m00_couplers_BVALID : STD_LOGIC;
  signal xbar_to_m00_couplers_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal xbar_to_m00_couplers_RREADY : STD_LOGIC;
  signal xbar_to_m00_couplers_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal xbar_to_m00_couplers_RVALID : STD_LOGIC;
  signal xbar_to_m00_couplers_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal xbar_to_m00_couplers_WREADY : STD_LOGIC;
  signal xbar_to_m00_couplers_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal xbar_to_m00_couplers_WVALID : STD_LOGIC;
  signal xbar_to_m01_couplers_ARADDR : STD_LOGIC_VECTOR ( 63 downto 32 );
  signal xbar_to_m01_couplers_ARPROT : STD_LOGIC_VECTOR ( 5 downto 3 );
  signal xbar_to_m01_couplers_ARREADY : STD_LOGIC;
  signal xbar_to_m01_couplers_ARVALID : STD_LOGIC;
  signal xbar_to_m01_couplers_AWADDR : STD_LOGIC_VECTOR ( 63 downto 32 );
  signal xbar_to_m01_couplers_AWPROT : STD_LOGIC_VECTOR ( 5 downto 3 );
  signal xbar_to_m01_couplers_AWREADY : STD_LOGIC;
  signal xbar_to_m01_couplers_AWVALID : STD_LOGIC;
  signal xbar_to_m01_couplers_BREADY : STD_LOGIC;
  signal xbar_to_m01_couplers_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal xbar_to_m01_couplers_BVALID : STD_LOGIC;
  signal xbar_to_m01_couplers_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal xbar_to_m01_couplers_RREADY : STD_LOGIC;
  signal xbar_to_m01_couplers_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal xbar_to_m01_couplers_RVALID : STD_LOGIC;
  signal xbar_to_m01_couplers_WDATA : STD_LOGIC_VECTOR ( 63 downto 32 );
  signal xbar_to_m01_couplers_WREADY : STD_LOGIC;
  signal xbar_to_m01_couplers_WSTRB : STD_LOGIC_VECTOR ( 7 downto 4 );
  signal xbar_to_m01_couplers_WVALID : STD_LOGIC;
  signal xbar_to_m02_couplers_ARADDR : STD_LOGIC_VECTOR ( 95 downto 64 );
  signal xbar_to_m02_couplers_ARPROT : STD_LOGIC_VECTOR ( 8 downto 6 );
  signal xbar_to_m02_couplers_ARREADY : STD_LOGIC;
  signal xbar_to_m02_couplers_ARVALID : STD_LOGIC;
  signal xbar_to_m02_couplers_AWADDR : STD_LOGIC_VECTOR ( 95 downto 64 );
  signal xbar_to_m02_couplers_AWPROT : STD_LOGIC_VECTOR ( 8 downto 6 );
  signal xbar_to_m02_couplers_AWREADY : STD_LOGIC;
  signal xbar_to_m02_couplers_AWVALID : STD_LOGIC;
  signal xbar_to_m02_couplers_BREADY : STD_LOGIC;
  signal xbar_to_m02_couplers_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal xbar_to_m02_couplers_BVALID : STD_LOGIC;
  signal xbar_to_m02_couplers_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal xbar_to_m02_couplers_RREADY : STD_LOGIC;
  signal xbar_to_m02_couplers_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal xbar_to_m02_couplers_RVALID : STD_LOGIC;
  signal xbar_to_m02_couplers_WDATA : STD_LOGIC_VECTOR ( 95 downto 64 );
  signal xbar_to_m02_couplers_WREADY : STD_LOGIC;
  signal xbar_to_m02_couplers_WSTRB : STD_LOGIC_VECTOR ( 11 downto 8 );
  signal xbar_to_m02_couplers_WVALID : STD_LOGIC;
  signal xbar_to_m03_couplers_ARADDR : STD_LOGIC_VECTOR ( 127 downto 96 );
  signal xbar_to_m03_couplers_ARPROT : STD_LOGIC_VECTOR ( 11 downto 9 );
  signal xbar_to_m03_couplers_ARREADY : STD_LOGIC;
  signal xbar_to_m03_couplers_ARVALID : STD_LOGIC;
  signal xbar_to_m03_couplers_AWADDR : STD_LOGIC_VECTOR ( 127 downto 96 );
  signal xbar_to_m03_couplers_AWPROT : STD_LOGIC_VECTOR ( 11 downto 9 );
  signal xbar_to_m03_couplers_AWREADY : STD_LOGIC;
  signal xbar_to_m03_couplers_AWVALID : STD_LOGIC;
  signal xbar_to_m03_couplers_BREADY : STD_LOGIC;
  signal xbar_to_m03_couplers_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal xbar_to_m03_couplers_BVALID : STD_LOGIC;
  signal xbar_to_m03_couplers_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal xbar_to_m03_couplers_RREADY : STD_LOGIC;
  signal xbar_to_m03_couplers_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal xbar_to_m03_couplers_RVALID : STD_LOGIC;
  signal xbar_to_m03_couplers_WDATA : STD_LOGIC_VECTOR ( 127 downto 96 );
  signal xbar_to_m03_couplers_WREADY : STD_LOGIC;
  signal xbar_to_m03_couplers_WSTRB : STD_LOGIC_VECTOR ( 15 downto 12 );
  signal xbar_to_m03_couplers_WVALID : STD_LOGIC;
  signal xbar_to_m04_couplers_ARADDR : STD_LOGIC_VECTOR ( 159 downto 128 );
  signal xbar_to_m04_couplers_ARPROT : STD_LOGIC_VECTOR ( 14 downto 12 );
  signal xbar_to_m04_couplers_ARREADY : STD_LOGIC;
  signal xbar_to_m04_couplers_ARVALID : STD_LOGIC;
  signal xbar_to_m04_couplers_AWADDR : STD_LOGIC_VECTOR ( 159 downto 128 );
  signal xbar_to_m04_couplers_AWPROT : STD_LOGIC_VECTOR ( 14 downto 12 );
  signal xbar_to_m04_couplers_AWREADY : STD_LOGIC;
  signal xbar_to_m04_couplers_AWVALID : STD_LOGIC;
  signal xbar_to_m04_couplers_BREADY : STD_LOGIC;
  signal xbar_to_m04_couplers_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal xbar_to_m04_couplers_BVALID : STD_LOGIC;
  signal xbar_to_m04_couplers_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal xbar_to_m04_couplers_RREADY : STD_LOGIC;
  signal xbar_to_m04_couplers_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal xbar_to_m04_couplers_RVALID : STD_LOGIC;
  signal xbar_to_m04_couplers_WDATA : STD_LOGIC_VECTOR ( 159 downto 128 );
  signal xbar_to_m04_couplers_WREADY : STD_LOGIC;
  signal xbar_to_m04_couplers_WSTRB : STD_LOGIC_VECTOR ( 19 downto 16 );
  signal xbar_to_m04_couplers_WVALID : STD_LOGIC;
  signal xbar_to_m07_couplers_ARADDR : STD_LOGIC_VECTOR ( 255 downto 224 );
  signal xbar_to_m07_couplers_ARPROT : STD_LOGIC_VECTOR ( 23 downto 21 );
  signal xbar_to_m07_couplers_ARREADY : STD_LOGIC;
  signal xbar_to_m07_couplers_ARVALID : STD_LOGIC;
  signal xbar_to_m07_couplers_AWADDR : STD_LOGIC_VECTOR ( 255 downto 224 );
  signal xbar_to_m07_couplers_AWPROT : STD_LOGIC_VECTOR ( 23 downto 21 );
  signal xbar_to_m07_couplers_AWREADY : STD_LOGIC;
  signal xbar_to_m07_couplers_AWVALID : STD_LOGIC;
  signal xbar_to_m07_couplers_BREADY : STD_LOGIC;
  signal xbar_to_m07_couplers_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal xbar_to_m07_couplers_BVALID : STD_LOGIC;
  signal xbar_to_m07_couplers_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal xbar_to_m07_couplers_RREADY : STD_LOGIC;
  signal xbar_to_m07_couplers_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal xbar_to_m07_couplers_RVALID : STD_LOGIC;
  signal xbar_to_m07_couplers_WDATA : STD_LOGIC_VECTOR ( 255 downto 224 );
  signal xbar_to_m07_couplers_WREADY : STD_LOGIC;
  signal xbar_to_m07_couplers_WSTRB : STD_LOGIC_VECTOR ( 31 downto 28 );
  signal xbar_to_m07_couplers_WVALID : STD_LOGIC;
  signal xbar_to_m08_couplers_ARADDR : STD_LOGIC_VECTOR ( 287 downto 256 );
  signal xbar_to_m08_couplers_ARPROT : STD_LOGIC_VECTOR ( 26 downto 24 );
  signal xbar_to_m08_couplers_ARREADY : STD_LOGIC;
  signal xbar_to_m08_couplers_ARVALID : STD_LOGIC;
  signal xbar_to_m08_couplers_AWADDR : STD_LOGIC_VECTOR ( 287 downto 256 );
  signal xbar_to_m08_couplers_AWPROT : STD_LOGIC_VECTOR ( 26 downto 24 );
  signal xbar_to_m08_couplers_AWREADY : STD_LOGIC;
  signal xbar_to_m08_couplers_AWVALID : STD_LOGIC;
  signal xbar_to_m08_couplers_BREADY : STD_LOGIC;
  signal xbar_to_m08_couplers_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal xbar_to_m08_couplers_BVALID : STD_LOGIC;
  signal xbar_to_m08_couplers_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal xbar_to_m08_couplers_RREADY : STD_LOGIC;
  signal xbar_to_m08_couplers_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal xbar_to_m08_couplers_RVALID : STD_LOGIC;
  signal xbar_to_m08_couplers_WDATA : STD_LOGIC_VECTOR ( 287 downto 256 );
  signal xbar_to_m08_couplers_WREADY : STD_LOGIC;
  signal xbar_to_m08_couplers_WSTRB : STD_LOGIC_VECTOR ( 35 downto 32 );
  signal xbar_to_m08_couplers_WVALID : STD_LOGIC;
  signal NLW_xbar_m_axi_arprot_UNCONNECTED : STD_LOGIC_VECTOR ( 17 downto 15 );
  signal NLW_xbar_m_axi_awprot_UNCONNECTED : STD_LOGIC_VECTOR ( 17 downto 15 );
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of xbar : label is "axi_crossbar_v2_1_25_axi_crossbar,Vivado 2021.1";
begin
  M05_AXI_araddr(31) <= \<const0>\;
  M05_AXI_araddr(30) <= \<const0>\;
  M05_AXI_araddr(29) <= \<const0>\;
  M05_AXI_araddr(28) <= \<const0>\;
  M05_AXI_araddr(27) <= \<const0>\;
  M05_AXI_araddr(26) <= \<const0>\;
  M05_AXI_araddr(25) <= \<const0>\;
  M05_AXI_araddr(24) <= \<const0>\;
  M05_AXI_araddr(23) <= \<const0>\;
  M05_AXI_araddr(22) <= \<const0>\;
  M05_AXI_araddr(21) <= \<const0>\;
  M05_AXI_araddr(20) <= \<const0>\;
  M05_AXI_araddr(19) <= \<const0>\;
  M05_AXI_araddr(18) <= \<const0>\;
  M05_AXI_araddr(17) <= \<const0>\;
  M05_AXI_araddr(16) <= \<const0>\;
  M05_AXI_araddr(15) <= \<const0>\;
  M05_AXI_araddr(14) <= \<const0>\;
  M05_AXI_araddr(13) <= \<const0>\;
  M05_AXI_araddr(12) <= \<const0>\;
  M05_AXI_araddr(11 downto 0) <= \^m05_axi_araddr\(11 downto 0);
  M05_AXI_awaddr(31) <= \<const0>\;
  M05_AXI_awaddr(30) <= \<const0>\;
  M05_AXI_awaddr(29) <= \<const0>\;
  M05_AXI_awaddr(28) <= \<const0>\;
  M05_AXI_awaddr(27) <= \<const0>\;
  M05_AXI_awaddr(26) <= \<const0>\;
  M05_AXI_awaddr(25) <= \<const0>\;
  M05_AXI_awaddr(24) <= \<const0>\;
  M05_AXI_awaddr(23) <= \<const0>\;
  M05_AXI_awaddr(22) <= \<const0>\;
  M05_AXI_awaddr(21) <= \<const0>\;
  M05_AXI_awaddr(20) <= \<const0>\;
  M05_AXI_awaddr(19) <= \<const0>\;
  M05_AXI_awaddr(18) <= \<const0>\;
  M05_AXI_awaddr(17) <= \<const0>\;
  M05_AXI_awaddr(16) <= \<const0>\;
  M05_AXI_awaddr(15) <= \<const0>\;
  M05_AXI_awaddr(14) <= \<const0>\;
  M05_AXI_awaddr(13) <= \<const0>\;
  M05_AXI_awaddr(12) <= \<const0>\;
  M05_AXI_awaddr(11 downto 0) <= \^m05_axi_awaddr\(11 downto 0);
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
m00_couplers: entity work.pfm_dynamic_m00_couplers_imp_39WDH8
     port map (
      ACLK => ACLK,
      ARESETN => ARESETN,
      M00_ACLK => M00_ACLK,
      M00_ARESETN => M00_ARESETN,
      M00_AXI_araddr(11 downto 0) => M00_AXI_araddr(11 downto 0),
      M00_AXI_arprot(2 downto 0) => M00_AXI_arprot(2 downto 0),
      M00_AXI_arready => M00_AXI_arready,
      M00_AXI_arvalid => M00_AXI_arvalid,
      M00_AXI_awaddr(11 downto 0) => M00_AXI_awaddr(11 downto 0),
      M00_AXI_awprot(2 downto 0) => M00_AXI_awprot(2 downto 0),
      M00_AXI_awready => M00_AXI_awready,
      M00_AXI_awvalid => M00_AXI_awvalid,
      M00_AXI_bready => M00_AXI_bready,
      M00_AXI_bresp(1 downto 0) => M00_AXI_bresp(1 downto 0),
      M00_AXI_bvalid => M00_AXI_bvalid,
      M00_AXI_rdata(31 downto 0) => M00_AXI_rdata(31 downto 0),
      M00_AXI_rready => M00_AXI_rready,
      M00_AXI_rresp(1 downto 0) => M00_AXI_rresp(1 downto 0),
      M00_AXI_rvalid => M00_AXI_rvalid,
      M00_AXI_wdata(31 downto 0) => M00_AXI_wdata(31 downto 0),
      M00_AXI_wready => M00_AXI_wready,
      M00_AXI_wstrb(3 downto 0) => M00_AXI_wstrb(3 downto 0),
      M00_AXI_wvalid => M00_AXI_wvalid,
      m_axi_araddr(11 downto 0) => xbar_to_m00_couplers_ARADDR(11 downto 0),
      m_axi_arprot(2 downto 0) => xbar_to_m00_couplers_ARPROT(2 downto 0),
      m_axi_arvalid(0) => xbar_to_m00_couplers_ARVALID,
      m_axi_awaddr(11 downto 0) => xbar_to_m00_couplers_AWADDR(11 downto 0),
      m_axi_awprot(2 downto 0) => xbar_to_m00_couplers_AWPROT(2 downto 0),
      m_axi_awvalid(0) => xbar_to_m00_couplers_AWVALID,
      m_axi_bready(0) => xbar_to_m00_couplers_BREADY,
      m_axi_rready(0) => xbar_to_m00_couplers_RREADY,
      m_axi_wdata(31 downto 0) => xbar_to_m00_couplers_WDATA(31 downto 0),
      m_axi_wstrb(3 downto 0) => xbar_to_m00_couplers_WSTRB(3 downto 0),
      m_axi_wvalid(0) => xbar_to_m00_couplers_WVALID,
      s_axi_arready => xbar_to_m00_couplers_ARREADY,
      s_axi_awready => xbar_to_m00_couplers_AWREADY,
      s_axi_bresp(1 downto 0) => xbar_to_m00_couplers_BRESP(1 downto 0),
      s_axi_bvalid => xbar_to_m00_couplers_BVALID,
      s_axi_rdata(31 downto 0) => xbar_to_m00_couplers_RDATA(31 downto 0),
      s_axi_rresp(1 downto 0) => xbar_to_m00_couplers_RRESP(1 downto 0),
      s_axi_rvalid => xbar_to_m00_couplers_RVALID,
      s_axi_wready => xbar_to_m00_couplers_WREADY
    );
m01_couplers: entity work.pfm_dynamic_m01_couplers_imp_1538EJM
     port map (
      ACLK => ACLK,
      ARESETN => ARESETN,
      M00_ACLK => M00_ACLK,
      M00_ARESETN => M00_ARESETN,
      M01_AXI_araddr(11 downto 0) => M01_AXI_araddr(11 downto 0),
      M01_AXI_arprot(2 downto 0) => M01_AXI_arprot(2 downto 0),
      M01_AXI_arready => M01_AXI_arready,
      M01_AXI_arvalid => M01_AXI_arvalid,
      M01_AXI_awaddr(11 downto 0) => M01_AXI_awaddr(11 downto 0),
      M01_AXI_awprot(2 downto 0) => M01_AXI_awprot(2 downto 0),
      M01_AXI_awready => M01_AXI_awready,
      M01_AXI_awvalid => M01_AXI_awvalid,
      M01_AXI_bready => M01_AXI_bready,
      M01_AXI_bresp(1 downto 0) => M01_AXI_bresp(1 downto 0),
      M01_AXI_bvalid => M01_AXI_bvalid,
      M01_AXI_rdata(31 downto 0) => M01_AXI_rdata(31 downto 0),
      M01_AXI_rready => M01_AXI_rready,
      M01_AXI_rresp(1 downto 0) => M01_AXI_rresp(1 downto 0),
      M01_AXI_rvalid => M01_AXI_rvalid,
      M01_AXI_wdata(31 downto 0) => M01_AXI_wdata(31 downto 0),
      M01_AXI_wready => M01_AXI_wready,
      M01_AXI_wstrb(3 downto 0) => M01_AXI_wstrb(3 downto 0),
      M01_AXI_wvalid => M01_AXI_wvalid,
      m_axi_araddr(11 downto 0) => xbar_to_m01_couplers_ARADDR(43 downto 32),
      m_axi_arprot(2 downto 0) => xbar_to_m01_couplers_ARPROT(5 downto 3),
      m_axi_arvalid(0) => xbar_to_m01_couplers_ARVALID,
      m_axi_awaddr(11 downto 0) => xbar_to_m01_couplers_AWADDR(43 downto 32),
      m_axi_awprot(2 downto 0) => xbar_to_m01_couplers_AWPROT(5 downto 3),
      m_axi_awvalid(0) => xbar_to_m01_couplers_AWVALID,
      m_axi_bready(0) => xbar_to_m01_couplers_BREADY,
      m_axi_rready(0) => xbar_to_m01_couplers_RREADY,
      m_axi_wdata(31 downto 0) => xbar_to_m01_couplers_WDATA(63 downto 32),
      m_axi_wstrb(3 downto 0) => xbar_to_m01_couplers_WSTRB(7 downto 4),
      m_axi_wvalid(0) => xbar_to_m01_couplers_WVALID,
      s_axi_arready => xbar_to_m01_couplers_ARREADY,
      s_axi_awready => xbar_to_m01_couplers_AWREADY,
      s_axi_bresp(1 downto 0) => xbar_to_m01_couplers_BRESP(1 downto 0),
      s_axi_bvalid => xbar_to_m01_couplers_BVALID,
      s_axi_rdata(31 downto 0) => xbar_to_m01_couplers_RDATA(31 downto 0),
      s_axi_rresp(1 downto 0) => xbar_to_m01_couplers_RRESP(1 downto 0),
      s_axi_rvalid => xbar_to_m01_couplers_RVALID,
      s_axi_wready => xbar_to_m01_couplers_WREADY
    );
m02_couplers: entity work.pfm_dynamic_m02_couplers_imp_1UBOH8H
     port map (
      ACLK => ACLK,
      ARESETN => ARESETN,
      M00_ACLK => M00_ACLK,
      M00_ARESETN => M00_ARESETN,
      M02_AXI_araddr(11 downto 0) => M02_AXI_araddr(11 downto 0),
      M02_AXI_arprot(2 downto 0) => M02_AXI_arprot(2 downto 0),
      M02_AXI_arready => M02_AXI_arready,
      M02_AXI_arvalid => M02_AXI_arvalid,
      M02_AXI_awaddr(11 downto 0) => M02_AXI_awaddr(11 downto 0),
      M02_AXI_awprot(2 downto 0) => M02_AXI_awprot(2 downto 0),
      M02_AXI_awready => M02_AXI_awready,
      M02_AXI_awvalid => M02_AXI_awvalid,
      M02_AXI_bready => M02_AXI_bready,
      M02_AXI_bresp(1 downto 0) => M02_AXI_bresp(1 downto 0),
      M02_AXI_bvalid => M02_AXI_bvalid,
      M02_AXI_rdata(31 downto 0) => M02_AXI_rdata(31 downto 0),
      M02_AXI_rready => M02_AXI_rready,
      M02_AXI_rresp(1 downto 0) => M02_AXI_rresp(1 downto 0),
      M02_AXI_rvalid => M02_AXI_rvalid,
      M02_AXI_wdata(31 downto 0) => M02_AXI_wdata(31 downto 0),
      M02_AXI_wready => M02_AXI_wready,
      M02_AXI_wstrb(3 downto 0) => M02_AXI_wstrb(3 downto 0),
      M02_AXI_wvalid => M02_AXI_wvalid,
      m_axi_araddr(11 downto 0) => xbar_to_m02_couplers_ARADDR(75 downto 64),
      m_axi_arprot(2 downto 0) => xbar_to_m02_couplers_ARPROT(8 downto 6),
      m_axi_arvalid(0) => xbar_to_m02_couplers_ARVALID,
      m_axi_awaddr(11 downto 0) => xbar_to_m02_couplers_AWADDR(75 downto 64),
      m_axi_awprot(2 downto 0) => xbar_to_m02_couplers_AWPROT(8 downto 6),
      m_axi_awvalid(0) => xbar_to_m02_couplers_AWVALID,
      m_axi_bready(0) => xbar_to_m02_couplers_BREADY,
      m_axi_rready(0) => xbar_to_m02_couplers_RREADY,
      m_axi_wdata(31 downto 0) => xbar_to_m02_couplers_WDATA(95 downto 64),
      m_axi_wstrb(3 downto 0) => xbar_to_m02_couplers_WSTRB(11 downto 8),
      m_axi_wvalid(0) => xbar_to_m02_couplers_WVALID,
      s_axi_arready => xbar_to_m02_couplers_ARREADY,
      s_axi_awready => xbar_to_m02_couplers_AWREADY,
      s_axi_bresp(1 downto 0) => xbar_to_m02_couplers_BRESP(1 downto 0),
      s_axi_bvalid => xbar_to_m02_couplers_BVALID,
      s_axi_rdata(31 downto 0) => xbar_to_m02_couplers_RDATA(31 downto 0),
      s_axi_rresp(1 downto 0) => xbar_to_m02_couplers_RRESP(1 downto 0),
      s_axi_rvalid => xbar_to_m02_couplers_RVALID,
      s_axi_wready => xbar_to_m02_couplers_WREADY
    );
m03_couplers: entity work.pfm_dynamic_m03_couplers_imp_VAZ3RZ
     port map (
      ACLK => ACLK,
      ARESETN => ARESETN,
      M00_ACLK => M00_ACLK,
      M00_ARESETN => M00_ARESETN,
      M03_AXI_araddr(11 downto 0) => M03_AXI_araddr(11 downto 0),
      M03_AXI_arprot(2 downto 0) => M03_AXI_arprot(2 downto 0),
      M03_AXI_arready => M03_AXI_arready,
      M03_AXI_arvalid => M03_AXI_arvalid,
      M03_AXI_awaddr(11 downto 0) => M03_AXI_awaddr(11 downto 0),
      M03_AXI_awprot(2 downto 0) => M03_AXI_awprot(2 downto 0),
      M03_AXI_awready => M03_AXI_awready,
      M03_AXI_awvalid => M03_AXI_awvalid,
      M03_AXI_bready => M03_AXI_bready,
      M03_AXI_bresp(1 downto 0) => M03_AXI_bresp(1 downto 0),
      M03_AXI_bvalid => M03_AXI_bvalid,
      M03_AXI_rdata(31 downto 0) => M03_AXI_rdata(31 downto 0),
      M03_AXI_rready => M03_AXI_rready,
      M03_AXI_rresp(1 downto 0) => M03_AXI_rresp(1 downto 0),
      M03_AXI_rvalid => M03_AXI_rvalid,
      M03_AXI_wdata(31 downto 0) => M03_AXI_wdata(31 downto 0),
      M03_AXI_wready => M03_AXI_wready,
      M03_AXI_wstrb(3 downto 0) => M03_AXI_wstrb(3 downto 0),
      M03_AXI_wvalid => M03_AXI_wvalid,
      m_axi_araddr(11 downto 0) => xbar_to_m03_couplers_ARADDR(107 downto 96),
      m_axi_arprot(2 downto 0) => xbar_to_m03_couplers_ARPROT(11 downto 9),
      m_axi_arvalid(0) => xbar_to_m03_couplers_ARVALID,
      m_axi_awaddr(11 downto 0) => xbar_to_m03_couplers_AWADDR(107 downto 96),
      m_axi_awprot(2 downto 0) => xbar_to_m03_couplers_AWPROT(11 downto 9),
      m_axi_awvalid(0) => xbar_to_m03_couplers_AWVALID,
      m_axi_bready(0) => xbar_to_m03_couplers_BREADY,
      m_axi_rready(0) => xbar_to_m03_couplers_RREADY,
      m_axi_wdata(31 downto 0) => xbar_to_m03_couplers_WDATA(127 downto 96),
      m_axi_wstrb(3 downto 0) => xbar_to_m03_couplers_WSTRB(15 downto 12),
      m_axi_wvalid(0) => xbar_to_m03_couplers_WVALID,
      s_axi_arready => xbar_to_m03_couplers_ARREADY,
      s_axi_awready => xbar_to_m03_couplers_AWREADY,
      s_axi_bresp(1 downto 0) => xbar_to_m03_couplers_BRESP(1 downto 0),
      s_axi_bvalid => xbar_to_m03_couplers_BVALID,
      s_axi_rdata(31 downto 0) => xbar_to_m03_couplers_RDATA(31 downto 0),
      s_axi_rresp(1 downto 0) => xbar_to_m03_couplers_RRESP(1 downto 0),
      s_axi_rvalid => xbar_to_m03_couplers_RVALID,
      s_axi_wready => xbar_to_m03_couplers_WREADY
    );
m04_couplers: entity work.pfm_dynamic_m04_couplers_imp_6ZRSSN
     port map (
      ACLK => ACLK,
      ARESETN => ARESETN,
      M04_ACLK => M04_ACLK,
      M04_ARESETN => M04_ARESETN,
      M04_AXI_araddr(11 downto 0) => M04_AXI_araddr(11 downto 0),
      M04_AXI_arready => M04_AXI_arready,
      M04_AXI_arvalid => M04_AXI_arvalid,
      M04_AXI_awaddr(11 downto 0) => M04_AXI_awaddr(11 downto 0),
      M04_AXI_awready => M04_AXI_awready,
      M04_AXI_awvalid => M04_AXI_awvalid,
      M04_AXI_bready => M04_AXI_bready,
      M04_AXI_bresp(1 downto 0) => M04_AXI_bresp(1 downto 0),
      M04_AXI_bvalid => M04_AXI_bvalid,
      M04_AXI_rdata(31 downto 0) => M04_AXI_rdata(31 downto 0),
      M04_AXI_rready => M04_AXI_rready,
      M04_AXI_rresp(1 downto 0) => M04_AXI_rresp(1 downto 0),
      M04_AXI_rvalid => M04_AXI_rvalid,
      M04_AXI_wdata(31 downto 0) => M04_AXI_wdata(31 downto 0),
      M04_AXI_wready => M04_AXI_wready,
      M04_AXI_wstrb(3 downto 0) => M04_AXI_wstrb(3 downto 0),
      M04_AXI_wvalid => M04_AXI_wvalid,
      m_axi_araddr(11 downto 0) => xbar_to_m04_couplers_ARADDR(139 downto 128),
      m_axi_arprot(2 downto 0) => xbar_to_m04_couplers_ARPROT(14 downto 12),
      m_axi_arvalid(0) => xbar_to_m04_couplers_ARVALID,
      m_axi_awaddr(11 downto 0) => xbar_to_m04_couplers_AWADDR(139 downto 128),
      m_axi_awprot(2 downto 0) => xbar_to_m04_couplers_AWPROT(14 downto 12),
      m_axi_awvalid(0) => xbar_to_m04_couplers_AWVALID,
      m_axi_bready(0) => xbar_to_m04_couplers_BREADY,
      m_axi_rready(0) => xbar_to_m04_couplers_RREADY,
      m_axi_wdata(31 downto 0) => xbar_to_m04_couplers_WDATA(159 downto 128),
      m_axi_wstrb(3 downto 0) => xbar_to_m04_couplers_WSTRB(19 downto 16),
      m_axi_wvalid(0) => xbar_to_m04_couplers_WVALID,
      s_axi_arready => xbar_to_m04_couplers_ARREADY,
      s_axi_awready => xbar_to_m04_couplers_AWREADY,
      s_axi_bresp(1 downto 0) => xbar_to_m04_couplers_BRESP(1 downto 0),
      s_axi_bvalid => xbar_to_m04_couplers_BVALID,
      s_axi_rdata(31 downto 0) => xbar_to_m04_couplers_RDATA(31 downto 0),
      s_axi_rresp(1 downto 0) => xbar_to_m04_couplers_RRESP(1 downto 0),
      s_axi_rvalid => xbar_to_m04_couplers_RVALID,
      s_axi_wready => xbar_to_m04_couplers_WREADY
    );
m07_couplers: entity work.pfm_dynamic_m07_couplers_imp_R8JF50
     port map (
      ACLK => ACLK,
      ARESETN => ARESETN,
      M00_ACLK => M00_ACLK,
      M00_ARESETN => M00_ARESETN,
      M07_AXI_araddr(11 downto 0) => M07_AXI_araddr(11 downto 0),
      M07_AXI_arprot(2 downto 0) => M07_AXI_arprot(2 downto 0),
      M07_AXI_arready => M07_AXI_arready,
      M07_AXI_arvalid => M07_AXI_arvalid,
      M07_AXI_awaddr(11 downto 0) => M07_AXI_awaddr(11 downto 0),
      M07_AXI_awprot(2 downto 0) => M07_AXI_awprot(2 downto 0),
      M07_AXI_awready => M07_AXI_awready,
      M07_AXI_awvalid => M07_AXI_awvalid,
      M07_AXI_bready => M07_AXI_bready,
      M07_AXI_bresp(1 downto 0) => M07_AXI_bresp(1 downto 0),
      M07_AXI_bvalid => M07_AXI_bvalid,
      M07_AXI_rdata(31 downto 0) => M07_AXI_rdata(31 downto 0),
      M07_AXI_rready => M07_AXI_rready,
      M07_AXI_rresp(1 downto 0) => M07_AXI_rresp(1 downto 0),
      M07_AXI_rvalid => M07_AXI_rvalid,
      M07_AXI_wdata(31 downto 0) => M07_AXI_wdata(31 downto 0),
      M07_AXI_wready => M07_AXI_wready,
      M07_AXI_wstrb(3 downto 0) => M07_AXI_wstrb(3 downto 0),
      M07_AXI_wvalid => M07_AXI_wvalid,
      m_axi_araddr(11 downto 0) => xbar_to_m07_couplers_ARADDR(235 downto 224),
      m_axi_arprot(2 downto 0) => xbar_to_m07_couplers_ARPROT(23 downto 21),
      m_axi_arvalid(0) => xbar_to_m07_couplers_ARVALID,
      m_axi_awaddr(11 downto 0) => xbar_to_m07_couplers_AWADDR(235 downto 224),
      m_axi_awprot(2 downto 0) => xbar_to_m07_couplers_AWPROT(23 downto 21),
      m_axi_awvalid(0) => xbar_to_m07_couplers_AWVALID,
      m_axi_bready(0) => xbar_to_m07_couplers_BREADY,
      m_axi_rready(0) => xbar_to_m07_couplers_RREADY,
      m_axi_wdata(31 downto 0) => xbar_to_m07_couplers_WDATA(255 downto 224),
      m_axi_wstrb(3 downto 0) => xbar_to_m07_couplers_WSTRB(31 downto 28),
      m_axi_wvalid(0) => xbar_to_m07_couplers_WVALID,
      s_axi_arready => xbar_to_m07_couplers_ARREADY,
      s_axi_awready => xbar_to_m07_couplers_AWREADY,
      s_axi_bresp(1 downto 0) => xbar_to_m07_couplers_BRESP(1 downto 0),
      s_axi_bvalid => xbar_to_m07_couplers_BVALID,
      s_axi_rdata(31 downto 0) => xbar_to_m07_couplers_RDATA(31 downto 0),
      s_axi_rresp(1 downto 0) => xbar_to_m07_couplers_RRESP(1 downto 0),
      s_axi_rvalid => xbar_to_m07_couplers_RVALID,
      s_axi_wready => xbar_to_m07_couplers_WREADY
    );
m08_couplers: entity work.pfm_dynamic_m08_couplers_imp_CTYQMI
     port map (
      ACLK => ACLK,
      ARESETN => ARESETN,
      M00_ACLK => M00_ACLK,
      M00_ARESETN => M00_ARESETN,
      M08_AXI_araddr(11 downto 0) => M08_AXI_araddr(11 downto 0),
      M08_AXI_arprot(2 downto 0) => M08_AXI_arprot(2 downto 0),
      M08_AXI_arready => M08_AXI_arready,
      M08_AXI_arvalid => M08_AXI_arvalid,
      M08_AXI_awaddr(11 downto 0) => M08_AXI_awaddr(11 downto 0),
      M08_AXI_awprot(2 downto 0) => M08_AXI_awprot(2 downto 0),
      M08_AXI_awready => M08_AXI_awready,
      M08_AXI_awvalid => M08_AXI_awvalid,
      M08_AXI_bready => M08_AXI_bready,
      M08_AXI_bresp(1 downto 0) => M08_AXI_bresp(1 downto 0),
      M08_AXI_bvalid => M08_AXI_bvalid,
      M08_AXI_rdata(31 downto 0) => M08_AXI_rdata(31 downto 0),
      M08_AXI_rready => M08_AXI_rready,
      M08_AXI_rresp(1 downto 0) => M08_AXI_rresp(1 downto 0),
      M08_AXI_rvalid => M08_AXI_rvalid,
      M08_AXI_wdata(31 downto 0) => M08_AXI_wdata(31 downto 0),
      M08_AXI_wready => M08_AXI_wready,
      M08_AXI_wstrb(3 downto 0) => M08_AXI_wstrb(3 downto 0),
      M08_AXI_wvalid => M08_AXI_wvalid,
      m_axi_araddr(11 downto 0) => xbar_to_m08_couplers_ARADDR(267 downto 256),
      m_axi_arprot(2 downto 0) => xbar_to_m08_couplers_ARPROT(26 downto 24),
      m_axi_arvalid(0) => xbar_to_m08_couplers_ARVALID,
      m_axi_awaddr(11 downto 0) => xbar_to_m08_couplers_AWADDR(267 downto 256),
      m_axi_awprot(2 downto 0) => xbar_to_m08_couplers_AWPROT(26 downto 24),
      m_axi_awvalid(0) => xbar_to_m08_couplers_AWVALID,
      m_axi_bready(0) => xbar_to_m08_couplers_BREADY,
      m_axi_rready(0) => xbar_to_m08_couplers_RREADY,
      m_axi_wdata(31 downto 0) => xbar_to_m08_couplers_WDATA(287 downto 256),
      m_axi_wstrb(3 downto 0) => xbar_to_m08_couplers_WSTRB(35 downto 32),
      m_axi_wvalid(0) => xbar_to_m08_couplers_WVALID,
      s_axi_arready => xbar_to_m08_couplers_ARREADY,
      s_axi_awready => xbar_to_m08_couplers_AWREADY,
      s_axi_bresp(1 downto 0) => xbar_to_m08_couplers_BRESP(1 downto 0),
      s_axi_bvalid => xbar_to_m08_couplers_BVALID,
      s_axi_rdata(31 downto 0) => xbar_to_m08_couplers_RDATA(31 downto 0),
      s_axi_rresp(1 downto 0) => xbar_to_m08_couplers_RRESP(1 downto 0),
      s_axi_rvalid => xbar_to_m08_couplers_RVALID,
      s_axi_wready => xbar_to_m08_couplers_WREADY
    );
xbar: component pfm_dynamic_xbar_0
     port map (
      aclk => ACLK,
      aresetn => ARESETN,
      m_axi_araddr(287 downto 256) => xbar_to_m08_couplers_ARADDR(287 downto 256),
      m_axi_araddr(255 downto 224) => xbar_to_m07_couplers_ARADDR(255 downto 224),
      m_axi_araddr(223 downto 192) => M06_AXI_araddr(31 downto 0),
      m_axi_araddr(191) => xbar_n_803,
      m_axi_araddr(190) => xbar_n_804,
      m_axi_araddr(189) => xbar_n_805,
      m_axi_araddr(188) => xbar_n_806,
      m_axi_araddr(187) => xbar_n_807,
      m_axi_araddr(186) => xbar_n_808,
      m_axi_araddr(185) => xbar_n_809,
      m_axi_araddr(184) => xbar_n_810,
      m_axi_araddr(183) => xbar_n_811,
      m_axi_araddr(182) => xbar_n_812,
      m_axi_araddr(181) => xbar_n_813,
      m_axi_araddr(180) => xbar_n_814,
      m_axi_araddr(179) => xbar_n_815,
      m_axi_araddr(178) => xbar_n_816,
      m_axi_araddr(177) => xbar_n_817,
      m_axi_araddr(176) => xbar_n_818,
      m_axi_araddr(175) => xbar_n_819,
      m_axi_araddr(174) => xbar_n_820,
      m_axi_araddr(173) => xbar_n_821,
      m_axi_araddr(172) => xbar_n_822,
      m_axi_araddr(171 downto 160) => \^m05_axi_araddr\(11 downto 0),
      m_axi_araddr(159 downto 128) => xbar_to_m04_couplers_ARADDR(159 downto 128),
      m_axi_araddr(127 downto 96) => xbar_to_m03_couplers_ARADDR(127 downto 96),
      m_axi_araddr(95 downto 64) => xbar_to_m02_couplers_ARADDR(95 downto 64),
      m_axi_araddr(63 downto 32) => xbar_to_m01_couplers_ARADDR(63 downto 32),
      m_axi_araddr(31 downto 0) => xbar_to_m00_couplers_ARADDR(31 downto 0),
      m_axi_arprot(26 downto 24) => xbar_to_m08_couplers_ARPROT(26 downto 24),
      m_axi_arprot(23 downto 21) => xbar_to_m07_couplers_ARPROT(23 downto 21),
      m_axi_arprot(20 downto 18) => M06_AXI_arprot(2 downto 0),
      m_axi_arprot(17 downto 15) => NLW_xbar_m_axi_arprot_UNCONNECTED(17 downto 15),
      m_axi_arprot(14 downto 12) => xbar_to_m04_couplers_ARPROT(14 downto 12),
      m_axi_arprot(11 downto 9) => xbar_to_m03_couplers_ARPROT(11 downto 9),
      m_axi_arprot(8 downto 6) => xbar_to_m02_couplers_ARPROT(8 downto 6),
      m_axi_arprot(5 downto 3) => xbar_to_m01_couplers_ARPROT(5 downto 3),
      m_axi_arprot(2 downto 0) => xbar_to_m00_couplers_ARPROT(2 downto 0),
      m_axi_arready(8) => xbar_to_m08_couplers_ARREADY,
      m_axi_arready(7) => xbar_to_m07_couplers_ARREADY,
      m_axi_arready(6) => M06_AXI_arready,
      m_axi_arready(5) => M05_AXI_arready,
      m_axi_arready(4) => xbar_to_m04_couplers_ARREADY,
      m_axi_arready(3) => xbar_to_m03_couplers_ARREADY,
      m_axi_arready(2) => xbar_to_m02_couplers_ARREADY,
      m_axi_arready(1) => xbar_to_m01_couplers_ARREADY,
      m_axi_arready(0) => xbar_to_m00_couplers_ARREADY,
      m_axi_arvalid(8) => xbar_to_m08_couplers_ARVALID,
      m_axi_arvalid(7) => xbar_to_m07_couplers_ARVALID,
      m_axi_arvalid(6) => M06_AXI_arvalid,
      m_axi_arvalid(5) => M05_AXI_arvalid,
      m_axi_arvalid(4) => xbar_to_m04_couplers_ARVALID,
      m_axi_arvalid(3) => xbar_to_m03_couplers_ARVALID,
      m_axi_arvalid(2) => xbar_to_m02_couplers_ARVALID,
      m_axi_arvalid(1) => xbar_to_m01_couplers_ARVALID,
      m_axi_arvalid(0) => xbar_to_m00_couplers_ARVALID,
      m_axi_awaddr(287 downto 256) => xbar_to_m08_couplers_AWADDR(287 downto 256),
      m_axi_awaddr(255 downto 224) => xbar_to_m07_couplers_AWADDR(255 downto 224),
      m_axi_awaddr(223 downto 192) => M06_AXI_awaddr(31 downto 0),
      m_axi_awaddr(191) => xbar_n_137,
      m_axi_awaddr(190) => xbar_n_138,
      m_axi_awaddr(189) => xbar_n_139,
      m_axi_awaddr(188) => xbar_n_140,
      m_axi_awaddr(187) => xbar_n_141,
      m_axi_awaddr(186) => xbar_n_142,
      m_axi_awaddr(185) => xbar_n_143,
      m_axi_awaddr(184) => xbar_n_144,
      m_axi_awaddr(183) => xbar_n_145,
      m_axi_awaddr(182) => xbar_n_146,
      m_axi_awaddr(181) => xbar_n_147,
      m_axi_awaddr(180) => xbar_n_148,
      m_axi_awaddr(179) => xbar_n_149,
      m_axi_awaddr(178) => xbar_n_150,
      m_axi_awaddr(177) => xbar_n_151,
      m_axi_awaddr(176) => xbar_n_152,
      m_axi_awaddr(175) => xbar_n_153,
      m_axi_awaddr(174) => xbar_n_154,
      m_axi_awaddr(173) => xbar_n_155,
      m_axi_awaddr(172) => xbar_n_156,
      m_axi_awaddr(171 downto 160) => \^m05_axi_awaddr\(11 downto 0),
      m_axi_awaddr(159 downto 128) => xbar_to_m04_couplers_AWADDR(159 downto 128),
      m_axi_awaddr(127 downto 96) => xbar_to_m03_couplers_AWADDR(127 downto 96),
      m_axi_awaddr(95 downto 64) => xbar_to_m02_couplers_AWADDR(95 downto 64),
      m_axi_awaddr(63 downto 32) => xbar_to_m01_couplers_AWADDR(63 downto 32),
      m_axi_awaddr(31 downto 0) => xbar_to_m00_couplers_AWADDR(31 downto 0),
      m_axi_awprot(26 downto 24) => xbar_to_m08_couplers_AWPROT(26 downto 24),
      m_axi_awprot(23 downto 21) => xbar_to_m07_couplers_AWPROT(23 downto 21),
      m_axi_awprot(20 downto 18) => M06_AXI_awprot(2 downto 0),
      m_axi_awprot(17 downto 15) => NLW_xbar_m_axi_awprot_UNCONNECTED(17 downto 15),
      m_axi_awprot(14 downto 12) => xbar_to_m04_couplers_AWPROT(14 downto 12),
      m_axi_awprot(11 downto 9) => xbar_to_m03_couplers_AWPROT(11 downto 9),
      m_axi_awprot(8 downto 6) => xbar_to_m02_couplers_AWPROT(8 downto 6),
      m_axi_awprot(5 downto 3) => xbar_to_m01_couplers_AWPROT(5 downto 3),
      m_axi_awprot(2 downto 0) => xbar_to_m00_couplers_AWPROT(2 downto 0),
      m_axi_awready(8) => xbar_to_m08_couplers_AWREADY,
      m_axi_awready(7) => xbar_to_m07_couplers_AWREADY,
      m_axi_awready(6) => M06_AXI_awready,
      m_axi_awready(5) => M05_AXI_awready,
      m_axi_awready(4) => xbar_to_m04_couplers_AWREADY,
      m_axi_awready(3) => xbar_to_m03_couplers_AWREADY,
      m_axi_awready(2) => xbar_to_m02_couplers_AWREADY,
      m_axi_awready(1) => xbar_to_m01_couplers_AWREADY,
      m_axi_awready(0) => xbar_to_m00_couplers_AWREADY,
      m_axi_awvalid(8) => xbar_to_m08_couplers_AWVALID,
      m_axi_awvalid(7) => xbar_to_m07_couplers_AWVALID,
      m_axi_awvalid(6) => M06_AXI_awvalid,
      m_axi_awvalid(5) => M05_AXI_awvalid,
      m_axi_awvalid(4) => xbar_to_m04_couplers_AWVALID,
      m_axi_awvalid(3) => xbar_to_m03_couplers_AWVALID,
      m_axi_awvalid(2) => xbar_to_m02_couplers_AWVALID,
      m_axi_awvalid(1) => xbar_to_m01_couplers_AWVALID,
      m_axi_awvalid(0) => xbar_to_m00_couplers_AWVALID,
      m_axi_bready(8) => xbar_to_m08_couplers_BREADY,
      m_axi_bready(7) => xbar_to_m07_couplers_BREADY,
      m_axi_bready(6) => M06_AXI_bready,
      m_axi_bready(5) => M05_AXI_bready,
      m_axi_bready(4) => xbar_to_m04_couplers_BREADY,
      m_axi_bready(3) => xbar_to_m03_couplers_BREADY,
      m_axi_bready(2) => xbar_to_m02_couplers_BREADY,
      m_axi_bready(1) => xbar_to_m01_couplers_BREADY,
      m_axi_bready(0) => xbar_to_m00_couplers_BREADY,
      m_axi_bresp(17 downto 16) => xbar_to_m08_couplers_BRESP(1 downto 0),
      m_axi_bresp(15 downto 14) => xbar_to_m07_couplers_BRESP(1 downto 0),
      m_axi_bresp(13 downto 12) => M06_AXI_bresp(1 downto 0),
      m_axi_bresp(11 downto 10) => M05_AXI_bresp(1 downto 0),
      m_axi_bresp(9 downto 8) => xbar_to_m04_couplers_BRESP(1 downto 0),
      m_axi_bresp(7 downto 6) => xbar_to_m03_couplers_BRESP(1 downto 0),
      m_axi_bresp(5 downto 4) => xbar_to_m02_couplers_BRESP(1 downto 0),
      m_axi_bresp(3 downto 2) => xbar_to_m01_couplers_BRESP(1 downto 0),
      m_axi_bresp(1 downto 0) => xbar_to_m00_couplers_BRESP(1 downto 0),
      m_axi_bvalid(8) => xbar_to_m08_couplers_BVALID,
      m_axi_bvalid(7) => xbar_to_m07_couplers_BVALID,
      m_axi_bvalid(6) => M06_AXI_bvalid,
      m_axi_bvalid(5) => M05_AXI_bvalid,
      m_axi_bvalid(4) => xbar_to_m04_couplers_BVALID,
      m_axi_bvalid(3) => xbar_to_m03_couplers_BVALID,
      m_axi_bvalid(2) => xbar_to_m02_couplers_BVALID,
      m_axi_bvalid(1) => xbar_to_m01_couplers_BVALID,
      m_axi_bvalid(0) => xbar_to_m00_couplers_BVALID,
      m_axi_rdata(287 downto 256) => xbar_to_m08_couplers_RDATA(31 downto 0),
      m_axi_rdata(255 downto 224) => xbar_to_m07_couplers_RDATA(31 downto 0),
      m_axi_rdata(223 downto 192) => M06_AXI_rdata(31 downto 0),
      m_axi_rdata(191 downto 160) => M05_AXI_rdata(31 downto 0),
      m_axi_rdata(159 downto 128) => xbar_to_m04_couplers_RDATA(31 downto 0),
      m_axi_rdata(127 downto 96) => xbar_to_m03_couplers_RDATA(31 downto 0),
      m_axi_rdata(95 downto 64) => xbar_to_m02_couplers_RDATA(31 downto 0),
      m_axi_rdata(63 downto 32) => xbar_to_m01_couplers_RDATA(31 downto 0),
      m_axi_rdata(31 downto 0) => xbar_to_m00_couplers_RDATA(31 downto 0),
      m_axi_rready(8) => xbar_to_m08_couplers_RREADY,
      m_axi_rready(7) => xbar_to_m07_couplers_RREADY,
      m_axi_rready(6) => M06_AXI_rready,
      m_axi_rready(5) => M05_AXI_rready,
      m_axi_rready(4) => xbar_to_m04_couplers_RREADY,
      m_axi_rready(3) => xbar_to_m03_couplers_RREADY,
      m_axi_rready(2) => xbar_to_m02_couplers_RREADY,
      m_axi_rready(1) => xbar_to_m01_couplers_RREADY,
      m_axi_rready(0) => xbar_to_m00_couplers_RREADY,
      m_axi_rresp(17 downto 16) => xbar_to_m08_couplers_RRESP(1 downto 0),
      m_axi_rresp(15 downto 14) => xbar_to_m07_couplers_RRESP(1 downto 0),
      m_axi_rresp(13 downto 12) => M06_AXI_rresp(1 downto 0),
      m_axi_rresp(11 downto 10) => M05_AXI_rresp(1 downto 0),
      m_axi_rresp(9 downto 8) => xbar_to_m04_couplers_RRESP(1 downto 0),
      m_axi_rresp(7 downto 6) => xbar_to_m03_couplers_RRESP(1 downto 0),
      m_axi_rresp(5 downto 4) => xbar_to_m02_couplers_RRESP(1 downto 0),
      m_axi_rresp(3 downto 2) => xbar_to_m01_couplers_RRESP(1 downto 0),
      m_axi_rresp(1 downto 0) => xbar_to_m00_couplers_RRESP(1 downto 0),
      m_axi_rvalid(8) => xbar_to_m08_couplers_RVALID,
      m_axi_rvalid(7) => xbar_to_m07_couplers_RVALID,
      m_axi_rvalid(6) => M06_AXI_rvalid,
      m_axi_rvalid(5) => M05_AXI_rvalid,
      m_axi_rvalid(4) => xbar_to_m04_couplers_RVALID,
      m_axi_rvalid(3) => xbar_to_m03_couplers_RVALID,
      m_axi_rvalid(2) => xbar_to_m02_couplers_RVALID,
      m_axi_rvalid(1) => xbar_to_m01_couplers_RVALID,
      m_axi_rvalid(0) => xbar_to_m00_couplers_RVALID,
      m_axi_wdata(287 downto 256) => xbar_to_m08_couplers_WDATA(287 downto 256),
      m_axi_wdata(255 downto 224) => xbar_to_m07_couplers_WDATA(255 downto 224),
      m_axi_wdata(223 downto 192) => M06_AXI_wdata(31 downto 0),
      m_axi_wdata(191 downto 160) => M05_AXI_wdata(31 downto 0),
      m_axi_wdata(159 downto 128) => xbar_to_m04_couplers_WDATA(159 downto 128),
      m_axi_wdata(127 downto 96) => xbar_to_m03_couplers_WDATA(127 downto 96),
      m_axi_wdata(95 downto 64) => xbar_to_m02_couplers_WDATA(95 downto 64),
      m_axi_wdata(63 downto 32) => xbar_to_m01_couplers_WDATA(63 downto 32),
      m_axi_wdata(31 downto 0) => xbar_to_m00_couplers_WDATA(31 downto 0),
      m_axi_wready(8) => xbar_to_m08_couplers_WREADY,
      m_axi_wready(7) => xbar_to_m07_couplers_WREADY,
      m_axi_wready(6) => M06_AXI_wready,
      m_axi_wready(5) => M05_AXI_wready,
      m_axi_wready(4) => xbar_to_m04_couplers_WREADY,
      m_axi_wready(3) => xbar_to_m03_couplers_WREADY,
      m_axi_wready(2) => xbar_to_m02_couplers_WREADY,
      m_axi_wready(1) => xbar_to_m01_couplers_WREADY,
      m_axi_wready(0) => xbar_to_m00_couplers_WREADY,
      m_axi_wstrb(35 downto 32) => xbar_to_m08_couplers_WSTRB(35 downto 32),
      m_axi_wstrb(31 downto 28) => xbar_to_m07_couplers_WSTRB(31 downto 28),
      m_axi_wstrb(27 downto 24) => M06_AXI_wstrb(3 downto 0),
      m_axi_wstrb(23 downto 20) => M05_AXI_wstrb(3 downto 0),
      m_axi_wstrb(19 downto 16) => xbar_to_m04_couplers_WSTRB(19 downto 16),
      m_axi_wstrb(15 downto 12) => xbar_to_m03_couplers_WSTRB(15 downto 12),
      m_axi_wstrb(11 downto 8) => xbar_to_m02_couplers_WSTRB(11 downto 8),
      m_axi_wstrb(7 downto 4) => xbar_to_m01_couplers_WSTRB(7 downto 4),
      m_axi_wstrb(3 downto 0) => xbar_to_m00_couplers_WSTRB(3 downto 0),
      m_axi_wvalid(8) => xbar_to_m08_couplers_WVALID,
      m_axi_wvalid(7) => xbar_to_m07_couplers_WVALID,
      m_axi_wvalid(6) => M06_AXI_wvalid,
      m_axi_wvalid(5) => M05_AXI_wvalid,
      m_axi_wvalid(4) => xbar_to_m04_couplers_WVALID,
      m_axi_wvalid(3) => xbar_to_m03_couplers_WVALID,
      m_axi_wvalid(2) => xbar_to_m02_couplers_WVALID,
      m_axi_wvalid(1) => xbar_to_m01_couplers_WVALID,
      m_axi_wvalid(0) => xbar_to_m00_couplers_WVALID,
      s_axi_araddr(31 downto 0) => S00_AXI_araddr(31 downto 0),
      s_axi_arprot(2 downto 0) => S00_AXI_arprot(2 downto 0),
      s_axi_arready(0) => S00_AXI_arready(0),
      s_axi_arvalid(0) => S00_AXI_arvalid(0),
      s_axi_awaddr(31 downto 0) => S00_AXI_awaddr(31 downto 0),
      s_axi_awprot(2 downto 0) => S00_AXI_awprot(2 downto 0),
      s_axi_awready(0) => S00_AXI_awready(0),
      s_axi_awvalid(0) => S00_AXI_awvalid(0),
      s_axi_bready(0) => S00_AXI_bready(0),
      s_axi_bresp(1 downto 0) => S00_AXI_bresp(1 downto 0),
      s_axi_bvalid(0) => S00_AXI_bvalid(0),
      s_axi_rdata(31 downto 0) => S00_AXI_rdata(31 downto 0),
      s_axi_rready(0) => S00_AXI_rready(0),
      s_axi_rresp(1 downto 0) => S00_AXI_rresp(1 downto 0),
      s_axi_rvalid(0) => S00_AXI_rvalid(0),
      s_axi_wdata(31 downto 0) => S00_AXI_wdata(31 downto 0),
      s_axi_wready(0) => S00_AXI_wready(0),
      s_axi_wstrb(3 downto 0) => S00_AXI_wstrb(3 downto 0),
      s_axi_wvalid(0) => S00_AXI_wvalid(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity pfm_dynamic is
  port (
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
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of pfm_dynamic : entity is true;
  attribute HW_HANDOFF : string;
  attribute HW_HANDOFF of pfm_dynamic : entity is "pfm_dynamic.hwdef";
end pfm_dynamic;

architecture STRUCTURE of pfm_dynamic is
  component pfm_dynamic_axi_clock_converter_0_0 is
  port (
    s_axi_aclk : in STD_LOGIC;
    s_axi_aresetn : in STD_LOGIC;
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 511 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 63 downto 0 );
    s_axi_wlast : in STD_LOGIC;
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 511 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rlast : out STD_LOGIC;
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    m_axi_aclk : in STD_LOGIC;
    m_axi_aresetn : in STD_LOGIC;
    m_axi_awaddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_awlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_awsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_awburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_awlock : out STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_awcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_awregion : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_awqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_awvalid : out STD_LOGIC;
    m_axi_awready : in STD_LOGIC;
    m_axi_wdata : out STD_LOGIC_VECTOR ( 511 downto 0 );
    m_axi_wstrb : out STD_LOGIC_VECTOR ( 63 downto 0 );
    m_axi_wlast : out STD_LOGIC;
    m_axi_wvalid : out STD_LOGIC;
    m_axi_wready : in STD_LOGIC;
    m_axi_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_bvalid : in STD_LOGIC;
    m_axi_bready : out STD_LOGIC;
    m_axi_araddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_arlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_arsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_arburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_arlock : out STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_arcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_arregion : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_arqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_arvalid : out STD_LOGIC;
    m_axi_arready : in STD_LOGIC;
    m_axi_rdata : in STD_LOGIC_VECTOR ( 511 downto 0 );
    m_axi_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_rlast : in STD_LOGIC;
    m_axi_rvalid : in STD_LOGIC;
    m_axi_rready : out STD_LOGIC
  );
  end component pfm_dynamic_axi_clock_converter_0_0;
  component pfm_dynamic_axi_vip_2_0 is
  port (
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC
  );
  end component pfm_dynamic_axi_vip_2_0;
  component pfm_dynamic_aximm_master_0_0 is
  port (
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
  end component pfm_dynamic_aximm_master_0_0;
  component pfm_dynamic_debug_hub_0 is
  port (
    clk : in STD_LOGIC;
    S_BSCAN_bscanid_en : in STD_LOGIC;
    S_BSCAN_capture : in STD_LOGIC;
    S_BSCAN_drck : in STD_LOGIC;
    S_BSCAN_reset : in STD_LOGIC;
    S_BSCAN_runtest : in STD_LOGIC;
    S_BSCAN_sel : in STD_LOGIC;
    S_BSCAN_shift : in STD_LOGIC;
    S_BSCAN_tck : in STD_LOGIC;
    S_BSCAN_tdi : in STD_LOGIC;
    S_BSCAN_tdo : out STD_LOGIC;
    S_BSCAN_tms : in STD_LOGIC;
    S_BSCAN_update : in STD_LOGIC
  );
  end component pfm_dynamic_debug_hub_0;
  component pfm_dynamic_dummy_ila_0 is
  port (
    clk : in STD_LOGIC;
    probe0 : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  end component pfm_dynamic_dummy_ila_0;
  component pfm_dynamic_mae2p_0 is
  port (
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
  end component pfm_dynamic_mae2p_0;
  component pfm_dynamic_memory_subsystem_0 is
  port (
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    S00_AXI_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S00_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_awvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_awready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_wdata : in STD_LOGIC_VECTOR ( 511 downto 0 );
    S00_AXI_wstrb : in STD_LOGIC_VECTOR ( 63 downto 0 );
    S00_AXI_wlast : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_wvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_wready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_bvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_bready : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S00_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_arvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_arready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_rdata : out STD_LOGIC_VECTOR ( 511 downto 0 );
    S00_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_rlast : out STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_rvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_rready : in STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_awid : out STD_LOGIC;
    M00_AXI_awaddr : out STD_LOGIC;
    M00_AXI_awlen : out STD_LOGIC;
    M00_AXI_awsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_awburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_awlock : out STD_LOGIC;
    M00_AXI_awcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_awregion : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_awqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_awuser : out STD_LOGIC;
    M00_AXI_awvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_awready : in STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_wid : out STD_LOGIC;
    M00_AXI_wdata : out STD_LOGIC;
    M00_AXI_wstrb : out STD_LOGIC;
    M00_AXI_wlast : out STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_wuser : out STD_LOGIC;
    M00_AXI_wvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_wready : in STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_bid : in STD_LOGIC;
    M00_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_buser : in STD_LOGIC;
    M00_AXI_bvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_bready : out STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_arid : out STD_LOGIC;
    M00_AXI_araddr : out STD_LOGIC;
    M00_AXI_arlen : out STD_LOGIC;
    M00_AXI_arsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_arburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_arlock : out STD_LOGIC;
    M00_AXI_arcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_arregion : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_arqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_aruser : out STD_LOGIC;
    M00_AXI_arvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_arready : in STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_rid : in STD_LOGIC;
    M00_AXI_rdata : in STD_LOGIC;
    M00_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_rlast : in STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_ruser : in STD_LOGIC;
    M00_AXI_rvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_rready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_buser : out STD_LOGIC_VECTOR ( 0 to 0 )
  );
  end component pfm_dynamic_memory_subsystem_0;
  component pfm_dynamic_p2mae_0 is
  port (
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
    icsb_af : in STD_LOGIC_VECTOR ( 0 to 0 );
    icsb_vld : out STD_LOGIC;
    icsb_chan : out STD_LOGIC_VECTOR ( 0 to 0 );
    icsb_err : out STD_LOGIC_VECTOR ( 1 downto 0 );
    icsb_eop_mty : out STD_LOGIC_VECTOR ( 6 downto 0 );
    icsb_eop : out STD_LOGIC;
    icsb_sop : out STD_LOGIC;
    icsb_data : out STD_LOGIC_VECTOR ( 1023 downto 0 );
    wr_notify_vld : out STD_LOGIC;
    wr_notify_msg : out STD_LOGIC_VECTOR ( 19 downto 0 );
    rd_notify_vld : in STD_LOGIC;
    rd_notify_msg : in STD_LOGIC_VECTOR ( 5 downto 0 );
    kernel0_tready : out STD_LOGIC;
    kernel0_tvalid : in STD_LOGIC;
    kernel0_tdata : in STD_LOGIC_VECTOR ( 511 downto 0 );
    kernel0_tkeep : in STD_LOGIC_VECTOR ( 63 downto 0 );
    kernel0_tlast : in STD_LOGIC
  );
  end component pfm_dynamic_p2mae_0;
  component pfm_dynamic_p2vnr_0 is
  port (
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
    icsb_af : in STD_LOGIC_VECTOR ( 1 downto 0 );
    icsb_vld : out STD_LOGIC;
    icsb_chan : out STD_LOGIC_VECTOR ( 0 to 0 );
    icsb_err : out STD_LOGIC_VECTOR ( 1 downto 0 );
    icsb_eop_mty : out STD_LOGIC_VECTOR ( 5 downto 0 );
    icsb_eop : out STD_LOGIC;
    icsb_sop : out STD_LOGIC;
    icsb_data : out STD_LOGIC_VECTOR ( 511 downto 0 );
    wr_notify_vld : out STD_LOGIC;
    wr_notify_msg : out STD_LOGIC_VECTOR ( 19 downto 0 );
    rd_notify_vld : in STD_LOGIC;
    rd_notify_msg : in STD_LOGIC_VECTOR ( 5 downto 0 );
    kernel0_tready : out STD_LOGIC;
    kernel0_tvalid : in STD_LOGIC;
    kernel0_tdata : in STD_LOGIC_VECTOR ( 511 downto 0 );
    kernel0_tkeep : in STD_LOGIC_VECTOR ( 63 downto 0 );
    kernel0_tlast : in STD_LOGIC
  );
  end component pfm_dynamic_p2vnr_0;
  component pfm_dynamic_p2vnt_0 is
  port (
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
    icsb_af : in STD_LOGIC_VECTOR ( 0 to 0 );
    icsb_vld : out STD_LOGIC;
    icsb_chan : out STD_LOGIC_VECTOR ( 0 to 0 );
    icsb_err : out STD_LOGIC_VECTOR ( 1 downto 0 );
    icsb_eop_mty : out STD_LOGIC_VECTOR ( 5 downto 0 );
    icsb_eop : out STD_LOGIC;
    icsb_sop : out STD_LOGIC;
    icsb_data : out STD_LOGIC_VECTOR ( 511 downto 0 );
    wr_notify_vld : out STD_LOGIC;
    wr_notify_msg : out STD_LOGIC_VECTOR ( 19 downto 0 );
    rd_notify_vld : in STD_LOGIC;
    rd_notify_msg : in STD_LOGIC_VECTOR ( 5 downto 0 );
    kernel0_tready : out STD_LOGIC;
    kernel0_tvalid : in STD_LOGIC;
    kernel0_tdata : in STD_LOGIC_VECTOR ( 511 downto 0 );
    kernel0_tkeep : in STD_LOGIC_VECTOR ( 63 downto 0 );
    kernel0_tlast : in STD_LOGIC
  );
  end component pfm_dynamic_p2vnt_0;
  component pfm_dynamic_plugin_firewall_0 is
  port (
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    m_axi_awaddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_awvalid : out STD_LOGIC;
    m_axi_awready : in STD_LOGIC;
    m_axi_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_wvalid : out STD_LOGIC;
    m_axi_wready : in STD_LOGIC;
    m_axi_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_bvalid : in STD_LOGIC;
    m_axi_bready : out STD_LOGIC;
    m_axi_araddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_arvalid : out STD_LOGIC;
    m_axi_arready : in STD_LOGIC;
    m_axi_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_rvalid : in STD_LOGIC;
    m_axi_rready : out STD_LOGIC;
    s_axi_ctl_awaddr : in STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_ctl_awvalid : in STD_LOGIC;
    s_axi_ctl_awready : out STD_LOGIC;
    s_axi_ctl_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_ctl_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_ctl_wvalid : in STD_LOGIC;
    s_axi_ctl_wready : out STD_LOGIC;
    s_axi_ctl_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_ctl_bvalid : out STD_LOGIC;
    s_axi_ctl_bready : in STD_LOGIC;
    s_axi_ctl_araddr : in STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_ctl_arvalid : in STD_LOGIC;
    s_axi_ctl_arready : out STD_LOGIC;
    s_axi_ctl_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_ctl_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_ctl_rvalid : out STD_LOGIC;
    s_axi_ctl_rready : in STD_LOGIC;
    mi_w_error : out STD_LOGIC;
    mi_r_error : out STD_LOGIC;
    ip2intc_irpt : out STD_LOGIC
  );
  end component pfm_dynamic_plugin_firewall_0;
  component pfm_dynamic_psreset_gate_pr_axil_0 is
  port (
    slowest_sync_clk : in STD_LOGIC;
    ext_reset_in : in STD_LOGIC;
    aux_reset_in : in STD_LOGIC;
    mb_debug_sys_rst : in STD_LOGIC;
    dcm_locked : in STD_LOGIC;
    mb_reset : out STD_LOGIC;
    bus_struct_reset : out STD_LOGIC_VECTOR ( 0 to 0 );
    peripheral_reset : out STD_LOGIC_VECTOR ( 0 to 0 );
    interconnect_aresetn : out STD_LOGIC_VECTOR ( 0 to 0 );
    peripheral_aresetn : out STD_LOGIC_VECTOR ( 0 to 0 )
  );
  end component pfm_dynamic_psreset_gate_pr_axil_0;
  component pfm_dynamic_psreset_gate_pr_kernel_0 is
  port (
    slowest_sync_clk : in STD_LOGIC;
    ext_reset_in : in STD_LOGIC;
    aux_reset_in : in STD_LOGIC;
    mb_debug_sys_rst : in STD_LOGIC;
    dcm_locked : in STD_LOGIC;
    mb_reset : out STD_LOGIC;
    bus_struct_reset : out STD_LOGIC_VECTOR ( 0 to 0 );
    peripheral_reset : out STD_LOGIC_VECTOR ( 0 to 0 );
    interconnect_aresetn : out STD_LOGIC_VECTOR ( 0 to 0 );
    peripheral_aresetn : out STD_LOGIC_VECTOR ( 0 to 0 )
  );
  end component pfm_dynamic_psreset_gate_pr_kernel_0;
  component pfm_dynamic_psreset_gate_pr_shell_ddr_0 is
  port (
    slowest_sync_clk : in STD_LOGIC;
    ext_reset_in : in STD_LOGIC;
    aux_reset_in : in STD_LOGIC;
    mb_debug_sys_rst : in STD_LOGIC;
    dcm_locked : in STD_LOGIC;
    mb_reset : out STD_LOGIC;
    bus_struct_reset : out STD_LOGIC_VECTOR ( 0 to 0 );
    peripheral_reset : out STD_LOGIC_VECTOR ( 0 to 0 );
    interconnect_aresetn : out STD_LOGIC_VECTOR ( 0 to 0 );
    peripheral_aresetn : out STD_LOGIC_VECTOR ( 0 to 0 )
  );
  end component pfm_dynamic_psreset_gate_pr_shell_ddr_0;
  component pfm_dynamic_psreset_gate_pr_softhub_0 is
  port (
    slowest_sync_clk : in STD_LOGIC;
    ext_reset_in : in STD_LOGIC;
    aux_reset_in : in STD_LOGIC;
    mb_debug_sys_rst : in STD_LOGIC;
    dcm_locked : in STD_LOGIC;
    mb_reset : out STD_LOGIC;
    bus_struct_reset : out STD_LOGIC_VECTOR ( 0 to 0 );
    peripheral_reset : out STD_LOGIC_VECTOR ( 0 to 0 );
    interconnect_aresetn : out STD_LOGIC_VECTOR ( 0 to 0 );
    peripheral_aresetn : out STD_LOGIC_VECTOR ( 0 to 0 )
  );
  end component pfm_dynamic_psreset_gate_pr_softhub_0;
  component pfm_dynamic_shell_ddr_firewall_reg_0 is
  port (
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 511 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 63 downto 0 );
    s_axi_wlast : in STD_LOGIC;
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 511 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rlast : out STD_LOGIC;
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    m_axi_awaddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_awlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_awsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_awburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_awlock : out STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_awcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_awregion : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_awqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_awvalid : out STD_LOGIC;
    m_axi_awready : in STD_LOGIC;
    m_axi_wdata : out STD_LOGIC_VECTOR ( 511 downto 0 );
    m_axi_wstrb : out STD_LOGIC_VECTOR ( 63 downto 0 );
    m_axi_wlast : out STD_LOGIC;
    m_axi_wvalid : out STD_LOGIC;
    m_axi_wready : in STD_LOGIC;
    m_axi_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_bvalid : in STD_LOGIC;
    m_axi_bready : out STD_LOGIC;
    m_axi_araddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_arlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_arsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_arburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_arlock : out STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_arcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_arregion : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_arqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_arvalid : out STD_LOGIC;
    m_axi_arready : in STD_LOGIC;
    m_axi_rdata : in STD_LOGIC_VECTOR ( 511 downto 0 );
    m_axi_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_rlast : in STD_LOGIC;
    m_axi_rvalid : in STD_LOGIC;
    m_axi_rready : out STD_LOGIC
  );
  end component pfm_dynamic_shell_ddr_firewall_reg_0;
  component pfm_dynamic_shell_ddr_reverse_firewall_0 is
  port (
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 511 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 63 downto 0 );
    s_axi_wlast : in STD_LOGIC;
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 511 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rlast : out STD_LOGIC;
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    m_axi_awaddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_awlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_awsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_awburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_awlock : out STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_awcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_awqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_awregion : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_awvalid : out STD_LOGIC;
    m_axi_awready : in STD_LOGIC;
    m_axi_wdata : out STD_LOGIC_VECTOR ( 511 downto 0 );
    m_axi_wstrb : out STD_LOGIC_VECTOR ( 63 downto 0 );
    m_axi_wlast : out STD_LOGIC;
    m_axi_wvalid : out STD_LOGIC;
    m_axi_wready : in STD_LOGIC;
    m_axi_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_bvalid : in STD_LOGIC;
    m_axi_bready : out STD_LOGIC;
    m_axi_araddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_arlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_arsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_arburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_arlock : out STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_arcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_arqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_arregion : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_arvalid : out STD_LOGIC;
    m_axi_arready : in STD_LOGIC;
    m_axi_rdata : in STD_LOGIC_VECTOR ( 511 downto 0 );
    m_axi_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_rlast : in STD_LOGIC;
    m_axi_rvalid : in STD_LOGIC;
    m_axi_rready : out STD_LOGIC;
    s_axi_ctl_awaddr : in STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_ctl_awvalid : in STD_LOGIC;
    s_axi_ctl_awready : out STD_LOGIC;
    s_axi_ctl_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_ctl_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_ctl_wvalid : in STD_LOGIC;
    s_axi_ctl_wready : out STD_LOGIC;
    s_axi_ctl_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_ctl_bvalid : out STD_LOGIC;
    s_axi_ctl_bready : in STD_LOGIC;
    s_axi_ctl_araddr : in STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_ctl_arvalid : in STD_LOGIC;
    s_axi_ctl_arready : out STD_LOGIC;
    s_axi_ctl_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_ctl_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_ctl_rvalid : out STD_LOGIC;
    s_axi_ctl_rready : in STD_LOGIC;
    si_w_error : out STD_LOGIC;
    si_r_error : out STD_LOGIC;
    ip2intc_irpt : out STD_LOGIC
  );
  end component pfm_dynamic_shell_ddr_reverse_firewall_0;
  component pfm_dynamic_uninet_rx_0 is
  port (
    cam_mem_aclk : in STD_LOGIC;
    cam_mem_aresetn : in STD_LOGIC;
    m_axis_tdata : out STD_LOGIC_VECTOR ( 511 downto 0 );
    m_axis_tkeep : out STD_LOGIC_VECTOR ( 63 downto 0 );
    m_axis_tlast : out STD_LOGIC;
    m_axis_tready : in STD_LOGIC;
    m_axis_tvalid : out STD_LOGIC;
    s_axi_aclk : in STD_LOGIC;
    s_axi_araddr : in STD_LOGIC_VECTOR ( 12 downto 0 );
    s_axi_aresetn : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_arvalid : in STD_LOGIC;
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 12 downto 0 );
    s_axi_awready : out STD_LOGIC;
    s_axi_awvalid : in STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rready : in STD_LOGIC;
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rvalid : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wready : out STD_LOGIC;
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_wvalid : in STD_LOGIC;
    s_axis_aclk : in STD_LOGIC;
    s_axis_aresetn : in STD_LOGIC;
    s_axis_tdata : in STD_LOGIC_VECTOR ( 511 downto 0 );
    s_axis_tkeep : in STD_LOGIC_VECTOR ( 63 downto 0 );
    s_axis_tlast : in STD_LOGIC;
    s_axis_tready : out STD_LOGIC;
    s_axis_tvalid : in STD_LOGIC
  );
  end component pfm_dynamic_uninet_rx_0;
  component pfm_dynamic_uninet_tx_0 is
  port (
    cam_mem_aclk : in STD_LOGIC;
    cam_mem_aresetn : in STD_LOGIC;
    m_axis_tdata : out STD_LOGIC_VECTOR ( 511 downto 0 );
    m_axis_tkeep : out STD_LOGIC_VECTOR ( 63 downto 0 );
    m_axis_tlast : out STD_LOGIC;
    m_axis_tready : in STD_LOGIC;
    m_axis_tvalid : out STD_LOGIC;
    s_axi_aclk : in STD_LOGIC;
    s_axi_araddr : in STD_LOGIC_VECTOR ( 12 downto 0 );
    s_axi_aresetn : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_arvalid : in STD_LOGIC;
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 12 downto 0 );
    s_axi_awready : out STD_LOGIC;
    s_axi_awvalid : in STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rready : in STD_LOGIC;
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rvalid : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wready : out STD_LOGIC;
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_wvalid : in STD_LOGIC;
    s_axis_aclk : in STD_LOGIC;
    s_axis_aresetn : in STD_LOGIC;
    s_axis_tdata : in STD_LOGIC_VECTOR ( 511 downto 0 );
    s_axis_tkeep : in STD_LOGIC_VECTOR ( 63 downto 0 );
    s_axis_tlast : in STD_LOGIC;
    s_axis_tready : out STD_LOGIC;
    s_axis_tvalid : in STD_LOGIC
  );
  end component pfm_dynamic_uninet_tx_0;
  component pfm_dynamic_util_reduced_logic_0_0 is
  port (
    Op1 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    Res : out STD_LOGIC
  );
  end component pfm_dynamic_util_reduced_logic_0_0;
  component pfm_dynamic_util_reduced_logic_1_0 is
  port (
    Op1 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    Res : out STD_LOGIC
  );
  end component pfm_dynamic_util_reduced_logic_1_0;
  component pfm_dynamic_vnr2p_0 is
  port (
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
    icsb_eop_mty : in STD_LOGIC_VECTOR ( 5 downto 0 );
    icsb_eop : in STD_LOGIC;
    icsb_sop : in STD_LOGIC;
    icsb_data : in STD_LOGIC_VECTOR ( 511 downto 0 );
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
  end component pfm_dynamic_vnr2p_0;
  component pfm_dynamic_vnt2p_0 is
  port (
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
    icsb_eop_mty : in STD_LOGIC_VECTOR ( 5 downto 0 );
    icsb_eop : in STD_LOGIC;
    icsb_sop : in STD_LOGIC;
    icsb_data : in STD_LOGIC_VECTOR ( 511 downto 0 );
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
  end component pfm_dynamic_vnt2p_0;
  signal ARESETN_1 : STD_LOGIC;
  attribute MARK_DEBUG : boolean;
  attribute MARK_DEBUG of ARESETN_1 : signal is std.standard.true;
  signal axi_clock_converter_0_M_AXI_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axi_clock_converter_0_M_AXI_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_clock_converter_0_M_AXI_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal axi_clock_converter_0_M_AXI_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal axi_clock_converter_0_M_AXI_ARLOCK : STD_LOGIC;
  signal axi_clock_converter_0_M_AXI_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal axi_clock_converter_0_M_AXI_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal axi_clock_converter_0_M_AXI_ARREADY : STD_LOGIC;
  signal axi_clock_converter_0_M_AXI_ARREGION : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal axi_clock_converter_0_M_AXI_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal axi_clock_converter_0_M_AXI_ARVALID : STD_LOGIC;
  signal axi_clock_converter_0_M_AXI_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axi_clock_converter_0_M_AXI_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_clock_converter_0_M_AXI_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal axi_clock_converter_0_M_AXI_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal axi_clock_converter_0_M_AXI_AWLOCK : STD_LOGIC;
  signal axi_clock_converter_0_M_AXI_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal axi_clock_converter_0_M_AXI_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal axi_clock_converter_0_M_AXI_AWREADY : STD_LOGIC;
  signal axi_clock_converter_0_M_AXI_AWREGION : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal axi_clock_converter_0_M_AXI_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal axi_clock_converter_0_M_AXI_AWVALID : STD_LOGIC;
  signal axi_clock_converter_0_M_AXI_BREADY : STD_LOGIC;
  signal axi_clock_converter_0_M_AXI_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_clock_converter_0_M_AXI_BVALID : STD_LOGIC;
  signal axi_clock_converter_0_M_AXI_RDATA : STD_LOGIC_VECTOR ( 511 downto 0 );
  signal axi_clock_converter_0_M_AXI_RLAST : STD_LOGIC;
  signal axi_clock_converter_0_M_AXI_RREADY : STD_LOGIC;
  signal axi_clock_converter_0_M_AXI_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_clock_converter_0_M_AXI_RVALID : STD_LOGIC;
  signal axi_clock_converter_0_M_AXI_WDATA : STD_LOGIC_VECTOR ( 511 downto 0 );
  signal axi_clock_converter_0_M_AXI_WLAST : STD_LOGIC;
  signal axi_clock_converter_0_M_AXI_WREADY : STD_LOGIC;
  signal axi_clock_converter_0_M_AXI_WSTRB : STD_LOGIC_VECTOR ( 63 downto 0 );
  signal axi_clock_converter_0_M_AXI_WVALID : STD_LOGIC;
  signal axi_firewall_0_M_AXI_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axi_firewall_0_M_AXI_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal axi_firewall_0_M_AXI_ARREADY : STD_LOGIC;
  signal axi_firewall_0_M_AXI_ARVALID : STD_LOGIC;
  signal axi_firewall_0_M_AXI_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axi_firewall_0_M_AXI_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal axi_firewall_0_M_AXI_AWREADY : STD_LOGIC;
  signal axi_firewall_0_M_AXI_AWVALID : STD_LOGIC;
  signal axi_firewall_0_M_AXI_BREADY : STD_LOGIC;
  signal axi_firewall_0_M_AXI_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_firewall_0_M_AXI_BVALID : STD_LOGIC;
  signal axi_firewall_0_M_AXI_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axi_firewall_0_M_AXI_RREADY : STD_LOGIC;
  signal axi_firewall_0_M_AXI_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_firewall_0_M_AXI_RVALID : STD_LOGIC;
  signal axi_firewall_0_M_AXI_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axi_firewall_0_M_AXI_WREADY : STD_LOGIC;
  signal axi_firewall_0_M_AXI_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal axi_firewall_0_M_AXI_WVALID : STD_LOGIC;
  signal axi_firewall_1_ip2intc_irpt : STD_LOGIC;
  signal axi_interconnect_0_M00_AXI_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axi_interconnect_0_M00_AXI_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal axi_interconnect_0_M00_AXI_ARREADY : STD_LOGIC;
  signal axi_interconnect_0_M00_AXI_ARVALID : STD_LOGIC;
  signal axi_interconnect_0_M00_AXI_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axi_interconnect_0_M00_AXI_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal axi_interconnect_0_M00_AXI_AWREADY : STD_LOGIC;
  signal axi_interconnect_0_M00_AXI_AWVALID : STD_LOGIC;
  signal axi_interconnect_0_M00_AXI_BREADY : STD_LOGIC;
  signal axi_interconnect_0_M00_AXI_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_interconnect_0_M00_AXI_BVALID : STD_LOGIC;
  signal axi_interconnect_0_M00_AXI_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axi_interconnect_0_M00_AXI_RREADY : STD_LOGIC;
  signal axi_interconnect_0_M00_AXI_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_interconnect_0_M00_AXI_RVALID : STD_LOGIC;
  signal axi_interconnect_0_M00_AXI_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axi_interconnect_0_M00_AXI_WREADY : STD_LOGIC;
  signal axi_interconnect_0_M00_AXI_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal axi_interconnect_0_M00_AXI_WVALID : STD_LOGIC;
  signal axi_interconnect_0_M01_AXI_ARADDR : STD_LOGIC_VECTOR ( 12 downto 0 );
  signal axi_interconnect_0_M01_AXI_ARREADY : STD_LOGIC;
  signal axi_interconnect_0_M01_AXI_ARVALID : STD_LOGIC;
  signal axi_interconnect_0_M01_AXI_AWADDR : STD_LOGIC_VECTOR ( 12 downto 0 );
  signal axi_interconnect_0_M01_AXI_AWREADY : STD_LOGIC;
  signal axi_interconnect_0_M01_AXI_AWVALID : STD_LOGIC;
  signal axi_interconnect_0_M01_AXI_BREADY : STD_LOGIC;
  signal axi_interconnect_0_M01_AXI_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_interconnect_0_M01_AXI_BVALID : STD_LOGIC;
  signal axi_interconnect_0_M01_AXI_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axi_interconnect_0_M01_AXI_RREADY : STD_LOGIC;
  signal axi_interconnect_0_M01_AXI_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_interconnect_0_M01_AXI_RVALID : STD_LOGIC;
  signal axi_interconnect_0_M01_AXI_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axi_interconnect_0_M01_AXI_WREADY : STD_LOGIC;
  signal axi_interconnect_0_M01_AXI_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal axi_interconnect_0_M01_AXI_WVALID : STD_LOGIC;
  signal axi_interconnect_0_M02_AXI_ARADDR : STD_LOGIC_VECTOR ( 12 downto 0 );
  signal axi_interconnect_0_M02_AXI_ARREADY : STD_LOGIC;
  signal axi_interconnect_0_M02_AXI_ARVALID : STD_LOGIC;
  signal axi_interconnect_0_M02_AXI_AWADDR : STD_LOGIC_VECTOR ( 12 downto 0 );
  signal axi_interconnect_0_M02_AXI_AWREADY : STD_LOGIC;
  signal axi_interconnect_0_M02_AXI_AWVALID : STD_LOGIC;
  signal axi_interconnect_0_M02_AXI_BREADY : STD_LOGIC;
  signal axi_interconnect_0_M02_AXI_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_interconnect_0_M02_AXI_BVALID : STD_LOGIC;
  signal axi_interconnect_0_M02_AXI_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axi_interconnect_0_M02_AXI_RREADY : STD_LOGIC;
  signal axi_interconnect_0_M02_AXI_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_interconnect_0_M02_AXI_RVALID : STD_LOGIC;
  signal axi_interconnect_0_M02_AXI_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axi_interconnect_0_M02_AXI_WREADY : STD_LOGIC;
  signal axi_interconnect_0_M02_AXI_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal axi_interconnect_0_M02_AXI_WVALID : STD_LOGIC;
  signal axil_intc_M00_AXI_ARADDR : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal axil_intc_M00_AXI_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal axil_intc_M00_AXI_ARREADY : STD_LOGIC;
  signal axil_intc_M00_AXI_ARVALID : STD_LOGIC;
  signal axil_intc_M00_AXI_AWADDR : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal axil_intc_M00_AXI_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal axil_intc_M00_AXI_AWREADY : STD_LOGIC;
  signal axil_intc_M00_AXI_AWVALID : STD_LOGIC;
  signal axil_intc_M00_AXI_BREADY : STD_LOGIC;
  signal axil_intc_M00_AXI_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axil_intc_M00_AXI_BVALID : STD_LOGIC;
  signal axil_intc_M00_AXI_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axil_intc_M00_AXI_RREADY : STD_LOGIC;
  signal axil_intc_M00_AXI_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axil_intc_M00_AXI_RVALID : STD_LOGIC;
  signal axil_intc_M00_AXI_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axil_intc_M00_AXI_WREADY : STD_LOGIC;
  signal axil_intc_M00_AXI_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal axil_intc_M00_AXI_WVALID : STD_LOGIC;
  signal axil_intc_M01_AXI_ARADDR : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal axil_intc_M01_AXI_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal axil_intc_M01_AXI_ARREADY : STD_LOGIC;
  signal axil_intc_M01_AXI_ARVALID : STD_LOGIC;
  signal axil_intc_M01_AXI_AWADDR : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal axil_intc_M01_AXI_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal axil_intc_M01_AXI_AWREADY : STD_LOGIC;
  signal axil_intc_M01_AXI_AWVALID : STD_LOGIC;
  signal axil_intc_M01_AXI_BREADY : STD_LOGIC;
  signal axil_intc_M01_AXI_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axil_intc_M01_AXI_BVALID : STD_LOGIC;
  signal axil_intc_M01_AXI_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axil_intc_M01_AXI_RREADY : STD_LOGIC;
  signal axil_intc_M01_AXI_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axil_intc_M01_AXI_RVALID : STD_LOGIC;
  signal axil_intc_M01_AXI_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axil_intc_M01_AXI_WREADY : STD_LOGIC;
  signal axil_intc_M01_AXI_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal axil_intc_M01_AXI_WVALID : STD_LOGIC;
  signal axil_intc_M02_AXI_ARADDR : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal axil_intc_M02_AXI_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal axil_intc_M02_AXI_ARREADY : STD_LOGIC;
  signal axil_intc_M02_AXI_ARVALID : STD_LOGIC;
  signal axil_intc_M02_AXI_AWADDR : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal axil_intc_M02_AXI_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal axil_intc_M02_AXI_AWREADY : STD_LOGIC;
  signal axil_intc_M02_AXI_AWVALID : STD_LOGIC;
  signal axil_intc_M02_AXI_BREADY : STD_LOGIC;
  signal axil_intc_M02_AXI_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axil_intc_M02_AXI_BVALID : STD_LOGIC;
  signal axil_intc_M02_AXI_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axil_intc_M02_AXI_RREADY : STD_LOGIC;
  signal axil_intc_M02_AXI_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axil_intc_M02_AXI_RVALID : STD_LOGIC;
  signal axil_intc_M02_AXI_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axil_intc_M02_AXI_WREADY : STD_LOGIC;
  signal axil_intc_M02_AXI_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal axil_intc_M02_AXI_WVALID : STD_LOGIC;
  signal axil_intc_M03_AXI_ARADDR : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal axil_intc_M03_AXI_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal axil_intc_M03_AXI_ARREADY : STD_LOGIC;
  signal axil_intc_M03_AXI_ARVALID : STD_LOGIC;
  signal axil_intc_M03_AXI_AWADDR : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal axil_intc_M03_AXI_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal axil_intc_M03_AXI_AWREADY : STD_LOGIC;
  signal axil_intc_M03_AXI_AWVALID : STD_LOGIC;
  signal axil_intc_M03_AXI_BREADY : STD_LOGIC;
  signal axil_intc_M03_AXI_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axil_intc_M03_AXI_BVALID : STD_LOGIC;
  signal axil_intc_M03_AXI_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axil_intc_M03_AXI_RREADY : STD_LOGIC;
  signal axil_intc_M03_AXI_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axil_intc_M03_AXI_RVALID : STD_LOGIC;
  signal axil_intc_M03_AXI_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axil_intc_M03_AXI_WREADY : STD_LOGIC;
  signal axil_intc_M03_AXI_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal axil_intc_M03_AXI_WVALID : STD_LOGIC;
  signal axil_intc_M04_AXI_ARADDR : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal axil_intc_M04_AXI_ARREADY : STD_LOGIC;
  signal axil_intc_M04_AXI_ARVALID : STD_LOGIC;
  signal axil_intc_M04_AXI_AWADDR : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal axil_intc_M04_AXI_AWREADY : STD_LOGIC;
  signal axil_intc_M04_AXI_AWVALID : STD_LOGIC;
  signal axil_intc_M04_AXI_BREADY : STD_LOGIC;
  signal axil_intc_M04_AXI_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axil_intc_M04_AXI_BVALID : STD_LOGIC;
  signal axil_intc_M04_AXI_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axil_intc_M04_AXI_RREADY : STD_LOGIC;
  signal axil_intc_M04_AXI_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axil_intc_M04_AXI_RVALID : STD_LOGIC;
  signal axil_intc_M04_AXI_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axil_intc_M04_AXI_WREADY : STD_LOGIC;
  signal axil_intc_M04_AXI_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal axil_intc_M04_AXI_WVALID : STD_LOGIC;
  signal axil_intc_M05_AXI_ARADDR : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal axil_intc_M05_AXI_ARREADY : STD_LOGIC;
  signal axil_intc_M05_AXI_ARVALID : STD_LOGIC;
  signal axil_intc_M05_AXI_AWADDR : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal axil_intc_M05_AXI_AWREADY : STD_LOGIC;
  signal axil_intc_M05_AXI_AWVALID : STD_LOGIC;
  signal axil_intc_M05_AXI_BREADY : STD_LOGIC;
  signal axil_intc_M05_AXI_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axil_intc_M05_AXI_BVALID : STD_LOGIC;
  signal axil_intc_M05_AXI_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axil_intc_M05_AXI_RREADY : STD_LOGIC;
  signal axil_intc_M05_AXI_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axil_intc_M05_AXI_RVALID : STD_LOGIC;
  signal axil_intc_M05_AXI_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axil_intc_M05_AXI_WREADY : STD_LOGIC;
  signal axil_intc_M05_AXI_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal axil_intc_M05_AXI_WVALID : STD_LOGIC;
  signal axil_intc_M06_AXI_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axil_intc_M06_AXI_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal axil_intc_M06_AXI_ARREADY : STD_LOGIC;
  signal axil_intc_M06_AXI_ARVALID : STD_LOGIC;
  signal axil_intc_M06_AXI_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axil_intc_M06_AXI_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal axil_intc_M06_AXI_AWREADY : STD_LOGIC;
  signal axil_intc_M06_AXI_AWVALID : STD_LOGIC;
  signal axil_intc_M06_AXI_BREADY : STD_LOGIC;
  signal axil_intc_M06_AXI_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axil_intc_M06_AXI_BVALID : STD_LOGIC;
  signal axil_intc_M06_AXI_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axil_intc_M06_AXI_RREADY : STD_LOGIC;
  signal axil_intc_M06_AXI_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axil_intc_M06_AXI_RVALID : STD_LOGIC;
  signal axil_intc_M06_AXI_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axil_intc_M06_AXI_WREADY : STD_LOGIC;
  signal axil_intc_M06_AXI_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal axil_intc_M06_AXI_WVALID : STD_LOGIC;
  signal axil_intc_M07_AXI_ARADDR : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal axil_intc_M07_AXI_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal axil_intc_M07_AXI_ARREADY : STD_LOGIC;
  signal axil_intc_M07_AXI_ARVALID : STD_LOGIC;
  signal axil_intc_M07_AXI_AWADDR : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal axil_intc_M07_AXI_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal axil_intc_M07_AXI_AWREADY : STD_LOGIC;
  signal axil_intc_M07_AXI_AWVALID : STD_LOGIC;
  signal axil_intc_M07_AXI_BREADY : STD_LOGIC;
  signal axil_intc_M07_AXI_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axil_intc_M07_AXI_BVALID : STD_LOGIC;
  signal axil_intc_M07_AXI_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axil_intc_M07_AXI_RREADY : STD_LOGIC;
  signal axil_intc_M07_AXI_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axil_intc_M07_AXI_RVALID : STD_LOGIC;
  signal axil_intc_M07_AXI_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axil_intc_M07_AXI_WREADY : STD_LOGIC;
  signal axil_intc_M07_AXI_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal axil_intc_M07_AXI_WVALID : STD_LOGIC;
  signal axil_intc_M08_AXI_ARADDR : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal axil_intc_M08_AXI_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal axil_intc_M08_AXI_ARREADY : STD_LOGIC;
  signal axil_intc_M08_AXI_ARVALID : STD_LOGIC;
  signal axil_intc_M08_AXI_AWADDR : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal axil_intc_M08_AXI_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal axil_intc_M08_AXI_AWREADY : STD_LOGIC;
  signal axil_intc_M08_AXI_AWVALID : STD_LOGIC;
  signal axil_intc_M08_AXI_BREADY : STD_LOGIC;
  signal axil_intc_M08_AXI_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axil_intc_M08_AXI_BVALID : STD_LOGIC;
  signal axil_intc_M08_AXI_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axil_intc_M08_AXI_RREADY : STD_LOGIC;
  signal axil_intc_M08_AXI_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axil_intc_M08_AXI_RVALID : STD_LOGIC;
  signal axil_intc_M08_AXI_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axil_intc_M08_AXI_WREADY : STD_LOGIC;
  signal axil_intc_M08_AXI_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal axil_intc_M08_AXI_WVALID : STD_LOGIC;
  signal aximm_master_0_M_AXIMM_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal aximm_master_0_M_AXIMM_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal aximm_master_0_M_AXIMM_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal aximm_master_0_M_AXIMM_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal aximm_master_0_M_AXIMM_ARLOCK : STD_LOGIC;
  signal aximm_master_0_M_AXIMM_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal aximm_master_0_M_AXIMM_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal aximm_master_0_M_AXIMM_ARREADY : STD_LOGIC;
  signal aximm_master_0_M_AXIMM_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal aximm_master_0_M_AXIMM_ARVALID : STD_LOGIC;
  signal aximm_master_0_M_AXIMM_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal aximm_master_0_M_AXIMM_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal aximm_master_0_M_AXIMM_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal aximm_master_0_M_AXIMM_AWLEN : STD_LOGIC;
  signal aximm_master_0_M_AXIMM_AWLOCK : STD_LOGIC;
  signal aximm_master_0_M_AXIMM_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal aximm_master_0_M_AXIMM_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal aximm_master_0_M_AXIMM_AWREADY : STD_LOGIC;
  signal aximm_master_0_M_AXIMM_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal aximm_master_0_M_AXIMM_AWVALID : STD_LOGIC;
  signal aximm_master_0_M_AXIMM_BREADY : STD_LOGIC;
  signal aximm_master_0_M_AXIMM_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal aximm_master_0_M_AXIMM_BUSER : STD_LOGIC;
  signal aximm_master_0_M_AXIMM_BVALID : STD_LOGIC;
  signal aximm_master_0_M_AXIMM_RDATA : STD_LOGIC_VECTOR ( 511 downto 0 );
  signal aximm_master_0_M_AXIMM_RLAST : STD_LOGIC;
  signal aximm_master_0_M_AXIMM_RREADY : STD_LOGIC;
  signal aximm_master_0_M_AXIMM_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal aximm_master_0_M_AXIMM_RVALID : STD_LOGIC;
  signal aximm_master_0_M_AXIMM_WDATA : STD_LOGIC_VECTOR ( 511 downto 0 );
  signal aximm_master_0_M_AXIMM_WLAST : STD_LOGIC;
  signal aximm_master_0_M_AXIMM_WREADY : STD_LOGIC;
  signal aximm_master_0_M_AXIMM_WSTRB : STD_LOGIC;
  signal aximm_master_0_M_AXIMM_WVALID : STD_LOGIC;
  signal mae2p_kernel0_TDATA : STD_LOGIC_VECTOR ( 511 downto 0 );
  signal mae2p_kernel0_TKEEP : STD_LOGIC_VECTOR ( 63 downto 0 );
  signal mae2p_kernel0_TLAST : STD_LOGIC;
  signal mae2p_kernel0_TREADY : STD_LOGIC;
  signal mae2p_kernel0_TVALID : STD_LOGIC;
  signal memory_subsystem_M00_AXI_ARADDR : STD_LOGIC;
  signal memory_subsystem_M00_AXI_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal memory_subsystem_M00_AXI_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal memory_subsystem_M00_AXI_ARLEN : STD_LOGIC;
  signal memory_subsystem_M00_AXI_ARLOCK : STD_LOGIC;
  signal memory_subsystem_M00_AXI_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal memory_subsystem_M00_AXI_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal memory_subsystem_M00_AXI_ARREADY : STD_LOGIC;
  signal memory_subsystem_M00_AXI_ARREGION : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal memory_subsystem_M00_AXI_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal memory_subsystem_M00_AXI_ARVALID : STD_LOGIC;
  signal memory_subsystem_M00_AXI_AWADDR : STD_LOGIC;
  signal memory_subsystem_M00_AXI_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal memory_subsystem_M00_AXI_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal memory_subsystem_M00_AXI_AWLEN : STD_LOGIC;
  signal memory_subsystem_M00_AXI_AWLOCK : STD_LOGIC;
  signal memory_subsystem_M00_AXI_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal memory_subsystem_M00_AXI_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal memory_subsystem_M00_AXI_AWREADY : STD_LOGIC;
  signal memory_subsystem_M00_AXI_AWREGION : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal memory_subsystem_M00_AXI_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal memory_subsystem_M00_AXI_AWVALID : STD_LOGIC;
  signal memory_subsystem_M00_AXI_BREADY : STD_LOGIC;
  signal memory_subsystem_M00_AXI_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal memory_subsystem_M00_AXI_BVALID : STD_LOGIC;
  signal memory_subsystem_M00_AXI_RDATA : STD_LOGIC_VECTOR ( 0 to 0 );
  signal memory_subsystem_M00_AXI_RLAST : STD_LOGIC;
  signal memory_subsystem_M00_AXI_RREADY : STD_LOGIC;
  signal memory_subsystem_M00_AXI_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal memory_subsystem_M00_AXI_RVALID : STD_LOGIC;
  signal memory_subsystem_M00_AXI_WDATA : STD_LOGIC;
  signal memory_subsystem_M00_AXI_WLAST : STD_LOGIC;
  signal memory_subsystem_M00_AXI_WREADY : STD_LOGIC;
  signal memory_subsystem_M00_AXI_WSTRB : STD_LOGIC;
  signal memory_subsystem_M00_AXI_WVALID : STD_LOGIC;
  signal plugin_firewall_ip2intc_irpt : STD_LOGIC;
  signal plugin_firewall_mi_r_error : STD_LOGIC;
  signal plugin_firewall_mi_w_error : STD_LOGIC;
  signal psreset_gate_pr_kernel_peripheral_aresetn : STD_LOGIC;
  signal psreset_gate_pr_shell_ddr_interconnect_aresetn : STD_LOGIC;
  signal reset_kernel_pr_plugin_rstn : STD_LOGIC;
  signal shell_ddr_reverse_firewall_M_AXI_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal shell_ddr_reverse_firewall_M_AXI_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal shell_ddr_reverse_firewall_M_AXI_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal shell_ddr_reverse_firewall_M_AXI_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal shell_ddr_reverse_firewall_M_AXI_ARLOCK : STD_LOGIC;
  signal shell_ddr_reverse_firewall_M_AXI_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal shell_ddr_reverse_firewall_M_AXI_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal shell_ddr_reverse_firewall_M_AXI_ARREADY : STD_LOGIC;
  signal shell_ddr_reverse_firewall_M_AXI_ARREGION : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal shell_ddr_reverse_firewall_M_AXI_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal shell_ddr_reverse_firewall_M_AXI_ARVALID : STD_LOGIC;
  signal shell_ddr_reverse_firewall_M_AXI_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal shell_ddr_reverse_firewall_M_AXI_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal shell_ddr_reverse_firewall_M_AXI_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal shell_ddr_reverse_firewall_M_AXI_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal shell_ddr_reverse_firewall_M_AXI_AWLOCK : STD_LOGIC;
  signal shell_ddr_reverse_firewall_M_AXI_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal shell_ddr_reverse_firewall_M_AXI_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal shell_ddr_reverse_firewall_M_AXI_AWREADY : STD_LOGIC;
  signal shell_ddr_reverse_firewall_M_AXI_AWREGION : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal shell_ddr_reverse_firewall_M_AXI_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal shell_ddr_reverse_firewall_M_AXI_AWVALID : STD_LOGIC;
  signal shell_ddr_reverse_firewall_M_AXI_BREADY : STD_LOGIC;
  signal shell_ddr_reverse_firewall_M_AXI_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal shell_ddr_reverse_firewall_M_AXI_BVALID : STD_LOGIC;
  signal shell_ddr_reverse_firewall_M_AXI_RDATA : STD_LOGIC_VECTOR ( 511 downto 0 );
  signal shell_ddr_reverse_firewall_M_AXI_RLAST : STD_LOGIC;
  signal shell_ddr_reverse_firewall_M_AXI_RREADY : STD_LOGIC;
  signal shell_ddr_reverse_firewall_M_AXI_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal shell_ddr_reverse_firewall_M_AXI_RVALID : STD_LOGIC;
  signal shell_ddr_reverse_firewall_M_AXI_WDATA : STD_LOGIC_VECTOR ( 511 downto 0 );
  signal shell_ddr_reverse_firewall_M_AXI_WLAST : STD_LOGIC;
  signal shell_ddr_reverse_firewall_M_AXI_WREADY : STD_LOGIC;
  signal shell_ddr_reverse_firewall_M_AXI_WSTRB : STD_LOGIC_VECTOR ( 63 downto 0 );
  signal shell_ddr_reverse_firewall_M_AXI_WVALID : STD_LOGIC;
  signal shell_ddr_reverse_firewall_si_r_error : STD_LOGIC;
  signal shell_ddr_reverse_firewall_si_w_error : STD_LOGIC;
  signal slice_rstn_1 : STD_LOGIC;
  signal uninet_rx_m_axis_TDATA : STD_LOGIC_VECTOR ( 511 downto 0 );
  signal uninet_rx_m_axis_TKEEP : STD_LOGIC_VECTOR ( 63 downto 0 );
  signal uninet_rx_m_axis_TLAST : STD_LOGIC;
  signal uninet_rx_m_axis_TREADY : STD_LOGIC;
  signal uninet_rx_m_axis_TVALID : STD_LOGIC;
  signal uninet_tx_m_axis_TDATA : STD_LOGIC_VECTOR ( 511 downto 0 );
  signal uninet_tx_m_axis_TKEEP : STD_LOGIC_VECTOR ( 63 downto 0 );
  signal uninet_tx_m_axis_TLAST : STD_LOGIC;
  signal uninet_tx_m_axis_TREADY : STD_LOGIC;
  signal uninet_tx_m_axis_TVALID : STD_LOGIC;
  signal vnt2p_kernel0_TDATA : STD_LOGIC_VECTOR ( 511 downto 0 );
  signal vnt2p_kernel0_TKEEP : STD_LOGIC_VECTOR ( 63 downto 0 );
  signal vnt2p_kernel0_TLAST : STD_LOGIC;
  signal vnt2p_kernel0_TREADY : STD_LOGIC;
  signal vnt2p_kernel0_TVALID : STD_LOGIC;
  signal xlconcat_0_dout : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal xlconcat_1_dout : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal NLW_axi_clock_converter_0_s_axi_rdata_UNCONNECTED : STD_LOGIC_VECTOR ( 511 downto 1 );
  signal NLW_axil_intc_M05_AXI_araddr_UNCONNECTED : STD_LOGIC_VECTOR ( 31 downto 12 );
  signal NLW_axil_intc_M05_AXI_awaddr_UNCONNECTED : STD_LOGIC_VECTOR ( 31 downto 12 );
  signal NLW_aximm_master_0_m_arregion_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_aximm_master_0_m_awregion_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_memory_subsystem_M00_AXI_arid_UNCONNECTED : STD_LOGIC;
  signal NLW_memory_subsystem_M00_AXI_aruser_UNCONNECTED : STD_LOGIC;
  signal NLW_memory_subsystem_M00_AXI_awid_UNCONNECTED : STD_LOGIC;
  signal NLW_memory_subsystem_M00_AXI_awuser_UNCONNECTED : STD_LOGIC;
  signal NLW_memory_subsystem_M00_AXI_wid_UNCONNECTED : STD_LOGIC;
  signal NLW_memory_subsystem_M00_AXI_wuser_UNCONNECTED : STD_LOGIC;
  signal NLW_p2vnt_kernel0_tready_UNCONNECTED : STD_LOGIC;
  signal NLW_psreset_gate_pr_axil_mb_reset_UNCONNECTED : STD_LOGIC;
  signal NLW_psreset_gate_pr_axil_bus_struct_reset_UNCONNECTED : STD_LOGIC_VECTOR ( 0 to 0 );
  signal NLW_psreset_gate_pr_axil_peripheral_aresetn_UNCONNECTED : STD_LOGIC_VECTOR ( 0 to 0 );
  signal NLW_psreset_gate_pr_axil_peripheral_reset_UNCONNECTED : STD_LOGIC_VECTOR ( 0 to 0 );
  signal NLW_psreset_gate_pr_kernel_mb_reset_UNCONNECTED : STD_LOGIC;
  signal NLW_psreset_gate_pr_kernel_bus_struct_reset_UNCONNECTED : STD_LOGIC_VECTOR ( 0 to 0 );
  signal NLW_psreset_gate_pr_kernel_peripheral_reset_UNCONNECTED : STD_LOGIC_VECTOR ( 0 to 0 );
  signal NLW_psreset_gate_pr_shell_ddr_mb_reset_UNCONNECTED : STD_LOGIC;
  signal NLW_psreset_gate_pr_shell_ddr_bus_struct_reset_UNCONNECTED : STD_LOGIC_VECTOR ( 0 to 0 );
  signal NLW_psreset_gate_pr_shell_ddr_peripheral_aresetn_UNCONNECTED : STD_LOGIC_VECTOR ( 0 to 0 );
  signal NLW_psreset_gate_pr_shell_ddr_peripheral_reset_UNCONNECTED : STD_LOGIC_VECTOR ( 0 to 0 );
  signal NLW_psreset_gate_pr_softhub_mb_reset_UNCONNECTED : STD_LOGIC;
  signal NLW_psreset_gate_pr_softhub_bus_struct_reset_UNCONNECTED : STD_LOGIC_VECTOR ( 0 to 0 );
  signal NLW_psreset_gate_pr_softhub_interconnect_aresetn_UNCONNECTED : STD_LOGIC_VECTOR ( 0 to 0 );
  signal NLW_psreset_gate_pr_softhub_peripheral_reset_UNCONNECTED : STD_LOGIC_VECTOR ( 0 to 0 );
  signal NLW_vnr2p_kernel0_tlast_UNCONNECTED : STD_LOGIC;
  signal NLW_vnr2p_kernel0_tvalid_UNCONNECTED : STD_LOGIC;
  signal NLW_vnr2p_kernel0_tdata_UNCONNECTED : STD_LOGIC_VECTOR ( 511 downto 0 );
  signal NLW_vnr2p_kernel0_tkeep_UNCONNECTED : STD_LOGIC_VECTOR ( 63 downto 0 );
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of axi_clock_converter_0 : label is "axi_clock_converter_v2_1_23_axi_clock_converter,Vivado 2021.1";
  attribute X_CORE_INFO of axi_vip_2 : label is "axi_vip_v1_1_10_top,Vivado 2021.1";
  attribute X_CORE_INFO of aximm_master_0 : label is "aximm_master,Vivado 2020.2.2";
  attribute X_CORE_INFO of debug_hub : label is "bd_002e,Vivado 2020.2.2";
  attribute X_CORE_INFO of dummy_ila : label is "ila,Vivado 2020.2.2";
  attribute X_CORE_INFO of mae2p : label is "softhub_egress,Vivado 2021.1";
  attribute X_CORE_INFO of memory_subsystem : label is "bd_d216,Vivado 2021.1";
  attribute X_CORE_INFO of p2mae : label is "softhub_ingress,Vivado 2021.1";
  attribute X_CORE_INFO of p2vnr : label is "softhub_ingress,Vivado 2021.1";
  attribute X_CORE_INFO of p2vnt : label is "softhub_ingress,Vivado 2021.1";
  attribute X_CORE_INFO of plugin_firewall : label is "axi_firewall_v1_1_3_top,Vivado 2021.1";
  attribute X_CORE_INFO of psreset_gate_pr_axil : label is "proc_sys_reset,Vivado 2020.2.2";
  attribute X_CORE_INFO of psreset_gate_pr_kernel : label is "proc_sys_reset,Vivado 2020.2.2";
  attribute X_CORE_INFO of psreset_gate_pr_shell_ddr : label is "proc_sys_reset,Vivado 2020.2.2";
  attribute X_CORE_INFO of psreset_gate_pr_softhub : label is "proc_sys_reset,Vivado 2020.2.2";
  attribute X_CORE_INFO of shell_ddr_firewall_reg : label is "axi_register_slice_v2_1_24_axi_register_slice,Vivado 2021.1";
  attribute X_CORE_INFO of shell_ddr_reverse_firewall : label is "axi_firewall_v1_1_3_top,Vivado 2021.1";
  attribute X_CORE_INFO of uninet_rx : label is "design_1,Vivado 2021.1";
  attribute X_CORE_INFO of uninet_tx : label is "design_1,Vivado 2021.1";
  attribute X_CORE_INFO of util_reduced_logic_0 : label is "util_reduced_logic_v2_0_4_util_reduced_logic,Vivado 2020.2.2";
  attribute X_CORE_INFO of util_reduced_logic_1 : label is "util_reduced_logic_v2_0_4_util_reduced_logic,Vivado 2020.2.2";
  attribute X_CORE_INFO of vnr2p : label is "softhub_egress,Vivado 2021.1";
  attribute X_CORE_INFO of vnt2p : label is "softhub_egress,Vivado 2021.1";
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of xlconcat_0 : label is "pfm_dynamic_xlconcat_0_0,xlconcat_v2_1_4_xlconcat,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of xlconcat_0 : label is "yes";
  attribute X_CORE_INFO of xlconcat_0 : label is "xlconcat_v2_1_4_xlconcat,Vivado 2020.2.2";
  attribute CHECK_LICENSE_TYPE of xlconcat_1 : label is "pfm_dynamic_xlconcat_1_0,xlconcat_v2_1_4_xlconcat,{}";
  attribute DowngradeIPIdentifiedWarnings of xlconcat_1 : label is "yes";
  attribute X_CORE_INFO of xlconcat_1 : label is "xlconcat_v2_1_4_xlconcat,Vivado 2020.2.2";
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of clkwiz_kernel_clk_out1 : signal is "xilinx.com:signal:clock:1.0 CLK.CLKWIZ_KERNEL_CLK_OUT1 CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of clkwiz_kernel_clk_out1 : signal is "XIL_INTERFACENAME CLK.CLKWIZ_KERNEL_CLK_OUT1, CLK_DOMAIN pfm_dynamic_clkwiz_kernel_clk_out1, FREQ_HZ 250000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.000";
  attribute X_INTERFACE_INFO of ddr0_clk : signal is "xilinx.com:signal:clock:1.0 CLK.DDR0_CLK CLK";
  attribute X_INTERFACE_PARAMETER of ddr0_clk : signal is "XIL_INTERFACENAME CLK.DDR0_CLK, ASSOCIATED_BUSIF shell_ddr_M00_AXI, CLK_DOMAIN pfm_dynamic_ddr0_clk, FREQ_HZ 300000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.000";
  attribute X_INTERFACE_INFO of ddr0_resetn : signal is "xilinx.com:signal:reset:1.0 RST.DDR0_RESETN RST";
  attribute X_INTERFACE_PARAMETER of ddr0_resetn : signal is "XIL_INTERFACENAME RST.DDR0_RESETN, INSERT_VIP 0, POLARITY ACTIVE_LOW";
  attribute X_INTERFACE_INFO of m0_bscan_bscanid_en : signal is "xilinx.com:interface:bscan:1.0 m0_bscan BSCANID_EN";
  attribute X_INTERFACE_INFO of m0_bscan_capture : signal is "xilinx.com:interface:bscan:1.0 m0_bscan CAPTURE";
  attribute X_INTERFACE_INFO of m0_bscan_drck : signal is "xilinx.com:interface:bscan:1.0 m0_bscan DRCK";
  attribute X_INTERFACE_INFO of m0_bscan_reset : signal is "xilinx.com:interface:bscan:1.0 m0_bscan RESET";
  attribute X_INTERFACE_INFO of m0_bscan_runtest : signal is "xilinx.com:interface:bscan:1.0 m0_bscan RUNTEST";
  attribute X_INTERFACE_INFO of m0_bscan_sel : signal is "xilinx.com:interface:bscan:1.0 m0_bscan SEL";
  attribute X_INTERFACE_INFO of m0_bscan_shift : signal is "xilinx.com:interface:bscan:1.0 m0_bscan SHIFT";
  attribute X_INTERFACE_INFO of m0_bscan_tck : signal is "xilinx.com:interface:bscan:1.0 m0_bscan TCK";
  attribute X_INTERFACE_INFO of m0_bscan_tdi : signal is "xilinx.com:interface:bscan:1.0 m0_bscan TDI";
  attribute X_INTERFACE_INFO of m0_bscan_tdo : signal is "xilinx.com:interface:bscan:1.0 m0_bscan TDO";
  attribute X_INTERFACE_INFO of m0_bscan_tms : signal is "xilinx.com:interface:bscan:1.0 m0_bscan TMS";
  attribute X_INTERFACE_INFO of m0_bscan_update : signal is "xilinx.com:interface:bscan:1.0 m0_bscan UPDATE";
  attribute X_INTERFACE_INFO of mae2p_dcm_dcm_af : signal is "xilinx:interface:dcm:1.0 mae2p_dcm dcm_af";
  attribute X_INTERFACE_INFO of mae2p_dcm_dcm_meop : signal is "xilinx:interface:dcm:1.0 mae2p_dcm dcm_meop";
  attribute X_INTERFACE_INFO of mae2p_dcm_dcm_msop : signal is "xilinx:interface:dcm:1.0 mae2p_dcm dcm_msop";
  attribute X_INTERFACE_INFO of mae2p_dcm_dcm_vld : signal is "xilinx:interface:dcm:1.0 mae2p_dcm dcm_vld";
  attribute X_INTERFACE_INFO of mae2p_icsb_icsb_eop : signal is "xilinx:interface:icsb:1.0 mae2p_icsb icsb_eop";
  attribute X_INTERFACE_INFO of mae2p_icsb_icsb_sop : signal is "xilinx:interface:icsb:1.0 mae2p_icsb icsb_sop";
  attribute X_INTERFACE_INFO of mae2p_icsb_icsb_vld : signal is "xilinx:interface:icsb:1.0 mae2p_icsb icsb_vld";
  attribute X_INTERFACE_INFO of p2mae_icsb_icsb_eop : signal is "xilinx:interface:icsb:1.0 p2mae_icsb icsb_eop";
  attribute X_INTERFACE_INFO of p2mae_icsb_icsb_sop : signal is "xilinx:interface:icsb:1.0 p2mae_icsb icsb_sop";
  attribute X_INTERFACE_INFO of p2mae_icsb_icsb_vld : signal is "xilinx:interface:icsb:1.0 p2mae_icsb icsb_vld";
  attribute X_INTERFACE_INFO of p2mae_rd_notify_notify_vld : signal is "xilinx:interface:notify:1.0 p2mae_rd_notify notify_vld";
  attribute X_INTERFACE_INFO of p2mae_wr_notify_notify_vld : signal is "xilinx:interface:notify:1.0 p2mae_wr_notify notify_vld";
  attribute X_INTERFACE_INFO of p2vnr_icsb_icsb_eop : signal is "xilinx:interface:icsb:1.0 p2vnr_icsb icsb_eop";
  attribute X_INTERFACE_INFO of p2vnr_icsb_icsb_sop : signal is "xilinx:interface:icsb:1.0 p2vnr_icsb icsb_sop";
  attribute X_INTERFACE_INFO of p2vnr_icsb_icsb_vld : signal is "xilinx:interface:icsb:1.0 p2vnr_icsb icsb_vld";
  attribute X_INTERFACE_INFO of p2vnr_rd_notify_notify_vld : signal is "xilinx:interface:notify:1.0 p2vnr_rd_notify notify_vld";
  attribute X_INTERFACE_INFO of p2vnr_wr_notify_notify_vld : signal is "xilinx:interface:notify:1.0 p2vnr_wr_notify notify_vld";
  attribute X_INTERFACE_INFO of p2vnt_icsb_icsb_eop : signal is "xilinx:interface:icsb:1.0 p2vnt_icsb icsb_eop";
  attribute X_INTERFACE_INFO of p2vnt_icsb_icsb_sop : signal is "xilinx:interface:icsb:1.0 p2vnt_icsb icsb_sop";
  attribute X_INTERFACE_INFO of p2vnt_icsb_icsb_vld : signal is "xilinx:interface:icsb:1.0 p2vnt_icsb icsb_vld";
  attribute X_INTERFACE_INFO of p2vnt_rd_notify_notify_vld : signal is "xilinx:interface:notify:1.0 p2vnt_rd_notify notify_vld";
  attribute X_INTERFACE_INFO of p2vnt_wr_notify_notify_vld : signal is "xilinx:interface:notify:1.0 p2vnt_wr_notify notify_vld";
  attribute X_INTERFACE_INFO of plugin_axil_aclk : signal is "xilinx.com:signal:clock:1.0 CLK.PLUGIN_AXIL_ACLK CLK";
  attribute X_INTERFACE_PARAMETER of plugin_axil_aclk : signal is "XIL_INTERFACENAME CLK.PLUGIN_AXIL_ACLK, ASSOCIATED_BUSIF plugin_cfg_axil, CLK_DOMAIN pfm_dynamic_plugin_axil_aclk, FREQ_HZ 50000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.000";
  attribute X_INTERFACE_INFO of reset_kernel_pr : signal is "xilinx.com:signal:reset:1.0 RST.RESET_KERNEL_PR RST";
  attribute X_INTERFACE_PARAMETER of reset_kernel_pr : signal is "XIL_INTERFACENAME RST.RESET_KERNEL_PR, INSERT_VIP 0, POLARITY ACTIVE_LOW";
  attribute X_INTERFACE_INFO of shell_ddr_M00_AXI_arready : signal is "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI ARREADY";
  attribute X_INTERFACE_INFO of shell_ddr_M00_AXI_arvalid : signal is "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI ARVALID";
  attribute X_INTERFACE_INFO of shell_ddr_M00_AXI_awready : signal is "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI AWREADY";
  attribute X_INTERFACE_INFO of shell_ddr_M00_AXI_awvalid : signal is "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI AWVALID";
  attribute X_INTERFACE_INFO of shell_ddr_M00_AXI_bready : signal is "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI BREADY";
  attribute X_INTERFACE_INFO of shell_ddr_M00_AXI_bvalid : signal is "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI BVALID";
  attribute X_INTERFACE_INFO of shell_ddr_M00_AXI_rlast : signal is "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI RLAST";
  attribute X_INTERFACE_INFO of shell_ddr_M00_AXI_rready : signal is "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI RREADY";
  attribute X_INTERFACE_INFO of shell_ddr_M00_AXI_rvalid : signal is "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI RVALID";
  attribute X_INTERFACE_INFO of shell_ddr_M00_AXI_wlast : signal is "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI WLAST";
  attribute X_INTERFACE_INFO of shell_ddr_M00_AXI_wready : signal is "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI WREADY";
  attribute X_INTERFACE_INFO of shell_ddr_M00_AXI_wvalid : signal is "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI WVALID";
  attribute X_INTERFACE_INFO of slice_clk : signal is "xilinx.com:signal:clock:1.0 CLK.SLICE_CLK CLK";
  attribute X_INTERFACE_PARAMETER of slice_clk : signal is "XIL_INTERFACENAME CLK.SLICE_CLK, ASSOCIATED_RESET slice_clk_locked, CLK_DOMAIN pfm_dynamic_slice_clk, FREQ_HZ 250000000.0, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.000";
  attribute X_INTERFACE_INFO of slice_clk_locked : signal is "xilinx.com:signal:reset:1.0 RST.SLICE_CLK_LOCKED RST";
  attribute X_INTERFACE_PARAMETER of slice_clk_locked : signal is "XIL_INTERFACENAME RST.SLICE_CLK_LOCKED, INSERT_VIP 0, POLARITY ACTIVE_LOW";
  attribute X_INTERFACE_INFO of softhub_rst_n : signal is "xilinx.com:signal:reset:1.0 RST.SOFTHUB_RST_N RST";
  attribute X_INTERFACE_PARAMETER of softhub_rst_n : signal is "XIL_INTERFACENAME RST.SOFTHUB_RST_N, INSERT_VIP 0, POLARITY ACTIVE_LOW";
  attribute X_INTERFACE_INFO of vnr2p_dcm_dcm_af : signal is "xilinx:interface:dcm:1.0 vnr2p_dcm dcm_af";
  attribute X_INTERFACE_INFO of vnr2p_dcm_dcm_meop : signal is "xilinx:interface:dcm:1.0 vnr2p_dcm dcm_meop";
  attribute X_INTERFACE_INFO of vnr2p_dcm_dcm_msop : signal is "xilinx:interface:dcm:1.0 vnr2p_dcm dcm_msop";
  attribute X_INTERFACE_INFO of vnr2p_dcm_dcm_vld : signal is "xilinx:interface:dcm:1.0 vnr2p_dcm dcm_vld";
  attribute X_INTERFACE_INFO of vnr2p_icsb_icsb_eop : signal is "xilinx:interface:icsb:1.0 vnr2p_icsb icsb_eop";
  attribute X_INTERFACE_INFO of vnr2p_icsb_icsb_sop : signal is "xilinx:interface:icsb:1.0 vnr2p_icsb icsb_sop";
  attribute X_INTERFACE_INFO of vnr2p_icsb_icsb_vld : signal is "xilinx:interface:icsb:1.0 vnr2p_icsb icsb_vld";
  attribute X_INTERFACE_INFO of vnt2p_dcm_dcm_af : signal is "xilinx:interface:dcm:1.0 vnt2p_dcm dcm_af";
  attribute X_INTERFACE_INFO of vnt2p_dcm_dcm_meop : signal is "xilinx:interface:dcm:1.0 vnt2p_dcm dcm_meop";
  attribute X_INTERFACE_INFO of vnt2p_dcm_dcm_msop : signal is "xilinx:interface:dcm:1.0 vnt2p_dcm dcm_msop";
  attribute X_INTERFACE_INFO of vnt2p_dcm_dcm_vld : signal is "xilinx:interface:dcm:1.0 vnt2p_dcm dcm_vld";
  attribute X_INTERFACE_INFO of vnt2p_icsb_icsb_eop : signal is "xilinx:interface:icsb:1.0 vnt2p_icsb icsb_eop";
  attribute X_INTERFACE_INFO of vnt2p_icsb_icsb_sop : signal is "xilinx:interface:icsb:1.0 vnt2p_icsb icsb_sop";
  attribute X_INTERFACE_INFO of vnt2p_icsb_icsb_vld : signal is "xilinx:interface:icsb:1.0 vnt2p_icsb icsb_vld";
  attribute X_INTERFACE_INFO of mae2p_dcm_dcm_mdata : signal is "xilinx:interface:dcm:1.0 mae2p_dcm dcm_mdata";
  attribute X_INTERFACE_INFO of mae2p_dcm_dcm_mtype : signal is "xilinx:interface:dcm:1.0 mae2p_dcm dcm_mtype";
  attribute X_INTERFACE_INFO of mae2p_icsb_icsb_af : signal is "xilinx:interface:icsb:1.0 mae2p_icsb icsb_af";
  attribute X_INTERFACE_INFO of mae2p_icsb_icsb_chan : signal is "xilinx:interface:icsb:1.0 mae2p_icsb icsb_chan";
  attribute X_INTERFACE_INFO of mae2p_icsb_icsb_data : signal is "xilinx:interface:icsb:1.0 mae2p_icsb icsb_data";
  attribute X_INTERFACE_INFO of mae2p_icsb_icsb_eop_mty : signal is "xilinx:interface:icsb:1.0 mae2p_icsb icsb_eop_mty";
  attribute X_INTERFACE_INFO of mae2p_icsb_icsb_err : signal is "xilinx:interface:icsb:1.0 mae2p_icsb icsb_err";
  attribute X_INTERFACE_INFO of p2mae_icsb_icsb_af : signal is "xilinx:interface:icsb:1.0 p2mae_icsb icsb_af";
  attribute X_INTERFACE_INFO of p2mae_icsb_icsb_chan : signal is "xilinx:interface:icsb:1.0 p2mae_icsb icsb_chan";
  attribute X_INTERFACE_INFO of p2mae_icsb_icsb_data : signal is "xilinx:interface:icsb:1.0 p2mae_icsb icsb_data";
  attribute X_INTERFACE_INFO of p2mae_icsb_icsb_eop_mty : signal is "xilinx:interface:icsb:1.0 p2mae_icsb icsb_eop_mty";
  attribute X_INTERFACE_INFO of p2mae_icsb_icsb_err : signal is "xilinx:interface:icsb:1.0 p2mae_icsb icsb_err";
  attribute X_INTERFACE_INFO of p2mae_rd_notify_notify_msg : signal is "xilinx:interface:notify:1.0 p2mae_rd_notify notify_msg";
  attribute X_INTERFACE_INFO of p2mae_wr_notify_notify_msg : signal is "xilinx:interface:notify:1.0 p2mae_wr_notify notify_msg";
  attribute X_INTERFACE_INFO of p2vnr_icsb_icsb_af : signal is "xilinx:interface:icsb:1.0 p2vnr_icsb icsb_af";
  attribute X_INTERFACE_INFO of p2vnr_icsb_icsb_chan : signal is "xilinx:interface:icsb:1.0 p2vnr_icsb icsb_chan";
  attribute X_INTERFACE_INFO of p2vnr_icsb_icsb_data : signal is "xilinx:interface:icsb:1.0 p2vnr_icsb icsb_data";
  attribute X_INTERFACE_INFO of p2vnr_icsb_icsb_eop_mty : signal is "xilinx:interface:icsb:1.0 p2vnr_icsb icsb_eop_mty";
  attribute X_INTERFACE_INFO of p2vnr_icsb_icsb_err : signal is "xilinx:interface:icsb:1.0 p2vnr_icsb icsb_err";
  attribute X_INTERFACE_INFO of p2vnr_rd_notify_notify_msg : signal is "xilinx:interface:notify:1.0 p2vnr_rd_notify notify_msg";
  attribute X_INTERFACE_INFO of p2vnr_wr_notify_notify_msg : signal is "xilinx:interface:notify:1.0 p2vnr_wr_notify notify_msg";
  attribute X_INTERFACE_INFO of p2vnt_icsb_icsb_af : signal is "xilinx:interface:icsb:1.0 p2vnt_icsb icsb_af";
  attribute X_INTERFACE_INFO of p2vnt_icsb_icsb_chan : signal is "xilinx:interface:icsb:1.0 p2vnt_icsb icsb_chan";
  attribute X_INTERFACE_INFO of p2vnt_icsb_icsb_data : signal is "xilinx:interface:icsb:1.0 p2vnt_icsb icsb_data";
  attribute X_INTERFACE_INFO of p2vnt_icsb_icsb_eop_mty : signal is "xilinx:interface:icsb:1.0 p2vnt_icsb icsb_eop_mty";
  attribute X_INTERFACE_INFO of p2vnt_icsb_icsb_err : signal is "xilinx:interface:icsb:1.0 p2vnt_icsb icsb_err";
  attribute X_INTERFACE_INFO of p2vnt_rd_notify_notify_msg : signal is "xilinx:interface:notify:1.0 p2vnt_rd_notify notify_msg";
  attribute X_INTERFACE_INFO of p2vnt_wr_notify_notify_msg : signal is "xilinx:interface:notify:1.0 p2vnt_wr_notify notify_msg";
  attribute X_INTERFACE_INFO of plugin_cfg_axil_araddr : signal is "xilinx.com:interface:aximm:1.0 plugin_cfg_axil ARADDR";
  attribute X_INTERFACE_PARAMETER of plugin_cfg_axil_araddr : signal is "XIL_INTERFACENAME plugin_cfg_axil, ADDR_WIDTH 32, ARUSER_WIDTH 0, AWUSER_WIDTH 0, BUSER_WIDTH 0, CLK_DOMAIN pfm_dynamic_plugin_axil_aclk, DATA_WIDTH 32, FREQ_HZ 50000000, HAS_BRESP 1, HAS_BURST 0, HAS_CACHE 0, HAS_LOCK 0, HAS_PROT 1, HAS_QOS 0, HAS_REGION 0, HAS_RRESP 1, HAS_WSTRB 1, ID_WIDTH 0, INSERT_VIP 0, MAX_BURST_LENGTH 1, NUM_READ_OUTSTANDING 1, NUM_READ_THREADS 1, NUM_WRITE_OUTSTANDING 1, NUM_WRITE_THREADS 1, PHASE 0.000, PROTOCOL AXI4LITE, READ_WRITE_MODE READ_WRITE, RUSER_BITS_PER_BYTE 0, RUSER_WIDTH 0, SUPPORTS_NARROW_BURST 0, WUSER_BITS_PER_BYTE 0, WUSER_WIDTH 0";
  attribute X_INTERFACE_INFO of plugin_cfg_axil_arprot : signal is "xilinx.com:interface:aximm:1.0 plugin_cfg_axil ARPROT";
  attribute X_INTERFACE_INFO of plugin_cfg_axil_arready : signal is "xilinx.com:interface:aximm:1.0 plugin_cfg_axil ARREADY";
  attribute X_INTERFACE_INFO of plugin_cfg_axil_arvalid : signal is "xilinx.com:interface:aximm:1.0 plugin_cfg_axil ARVALID";
  attribute X_INTERFACE_INFO of plugin_cfg_axil_awaddr : signal is "xilinx.com:interface:aximm:1.0 plugin_cfg_axil AWADDR";
  attribute X_INTERFACE_INFO of plugin_cfg_axil_awprot : signal is "xilinx.com:interface:aximm:1.0 plugin_cfg_axil AWPROT";
  attribute X_INTERFACE_INFO of plugin_cfg_axil_awready : signal is "xilinx.com:interface:aximm:1.0 plugin_cfg_axil AWREADY";
  attribute X_INTERFACE_INFO of plugin_cfg_axil_awvalid : signal is "xilinx.com:interface:aximm:1.0 plugin_cfg_axil AWVALID";
  attribute X_INTERFACE_INFO of plugin_cfg_axil_bready : signal is "xilinx.com:interface:aximm:1.0 plugin_cfg_axil BREADY";
  attribute X_INTERFACE_INFO of plugin_cfg_axil_bresp : signal is "xilinx.com:interface:aximm:1.0 plugin_cfg_axil BRESP";
  attribute X_INTERFACE_INFO of plugin_cfg_axil_bvalid : signal is "xilinx.com:interface:aximm:1.0 plugin_cfg_axil BVALID";
  attribute X_INTERFACE_INFO of plugin_cfg_axil_rdata : signal is "xilinx.com:interface:aximm:1.0 plugin_cfg_axil RDATA";
  attribute X_INTERFACE_INFO of plugin_cfg_axil_rready : signal is "xilinx.com:interface:aximm:1.0 plugin_cfg_axil RREADY";
  attribute X_INTERFACE_INFO of plugin_cfg_axil_rresp : signal is "xilinx.com:interface:aximm:1.0 plugin_cfg_axil RRESP";
  attribute X_INTERFACE_INFO of plugin_cfg_axil_rvalid : signal is "xilinx.com:interface:aximm:1.0 plugin_cfg_axil RVALID";
  attribute X_INTERFACE_INFO of plugin_cfg_axil_wdata : signal is "xilinx.com:interface:aximm:1.0 plugin_cfg_axil WDATA";
  attribute X_INTERFACE_INFO of plugin_cfg_axil_wready : signal is "xilinx.com:interface:aximm:1.0 plugin_cfg_axil WREADY";
  attribute X_INTERFACE_INFO of plugin_cfg_axil_wstrb : signal is "xilinx.com:interface:aximm:1.0 plugin_cfg_axil WSTRB";
  attribute X_INTERFACE_INFO of plugin_cfg_axil_wvalid : signal is "xilinx.com:interface:aximm:1.0 plugin_cfg_axil WVALID";
  attribute X_INTERFACE_INFO of shell_ddr_M00_AXI_araddr : signal is "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI ARADDR";
  attribute X_INTERFACE_PARAMETER of shell_ddr_M00_AXI_araddr : signal is "XIL_INTERFACENAME shell_ddr_M00_AXI, ADDR_WIDTH 32, ARUSER_WIDTH 0, AWUSER_WIDTH 0, BUSER_WIDTH 0, CLK_DOMAIN pfm_dynamic_ddr0_clk, DATA_WIDTH 512, FREQ_HZ 300000000, HAS_BRESP 1, HAS_BURST 1, HAS_CACHE 1, HAS_LOCK 1, HAS_PROT 1, HAS_QOS 1, HAS_REGION 1, HAS_RRESP 1, HAS_WSTRB 1, ID_WIDTH 0, INSERT_VIP 0, MAX_BURST_LENGTH 256, NUM_READ_OUTSTANDING 2, NUM_READ_THREADS 1, NUM_WRITE_OUTSTANDING 2, NUM_WRITE_THREADS 1, PHASE 0.000, PROTOCOL AXI4, READ_WRITE_MODE READ_WRITE, RUSER_BITS_PER_BYTE 0, RUSER_WIDTH 0, SUPPORTS_NARROW_BURST 1, WUSER_BITS_PER_BYTE 0, WUSER_WIDTH 0";
  attribute X_INTERFACE_INFO of shell_ddr_M00_AXI_arburst : signal is "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI ARBURST";
  attribute X_INTERFACE_INFO of shell_ddr_M00_AXI_arcache : signal is "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI ARCACHE";
  attribute X_INTERFACE_INFO of shell_ddr_M00_AXI_arlen : signal is "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI ARLEN";
  attribute X_INTERFACE_INFO of shell_ddr_M00_AXI_arlock : signal is "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI ARLOCK";
  attribute X_INTERFACE_INFO of shell_ddr_M00_AXI_arprot : signal is "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI ARPROT";
  attribute X_INTERFACE_INFO of shell_ddr_M00_AXI_arqos : signal is "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI ARQOS";
  attribute X_INTERFACE_INFO of shell_ddr_M00_AXI_arregion : signal is "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI ARREGION";
  attribute X_INTERFACE_INFO of shell_ddr_M00_AXI_arsize : signal is "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI ARSIZE";
  attribute X_INTERFACE_INFO of shell_ddr_M00_AXI_awaddr : signal is "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI AWADDR";
  attribute X_INTERFACE_INFO of shell_ddr_M00_AXI_awburst : signal is "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI AWBURST";
  attribute X_INTERFACE_INFO of shell_ddr_M00_AXI_awcache : signal is "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI AWCACHE";
  attribute X_INTERFACE_INFO of shell_ddr_M00_AXI_awlen : signal is "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI AWLEN";
  attribute X_INTERFACE_INFO of shell_ddr_M00_AXI_awlock : signal is "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI AWLOCK";
  attribute X_INTERFACE_INFO of shell_ddr_M00_AXI_awprot : signal is "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI AWPROT";
  attribute X_INTERFACE_INFO of shell_ddr_M00_AXI_awqos : signal is "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI AWQOS";
  attribute X_INTERFACE_INFO of shell_ddr_M00_AXI_awregion : signal is "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI AWREGION";
  attribute X_INTERFACE_INFO of shell_ddr_M00_AXI_awsize : signal is "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI AWSIZE";
  attribute X_INTERFACE_INFO of shell_ddr_M00_AXI_bresp : signal is "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI BRESP";
  attribute X_INTERFACE_INFO of shell_ddr_M00_AXI_rdata : signal is "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI RDATA";
  attribute X_INTERFACE_INFO of shell_ddr_M00_AXI_rresp : signal is "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI RRESP";
  attribute X_INTERFACE_INFO of shell_ddr_M00_AXI_wdata : signal is "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI WDATA";
  attribute X_INTERFACE_INFO of shell_ddr_M00_AXI_wstrb : signal is "xilinx.com:interface:aximm:1.0 shell_ddr_M00_AXI WSTRB";
  attribute X_INTERFACE_INFO of vnr2p_dcm_dcm_mdata : signal is "xilinx:interface:dcm:1.0 vnr2p_dcm dcm_mdata";
  attribute X_INTERFACE_INFO of vnr2p_dcm_dcm_mtype : signal is "xilinx:interface:dcm:1.0 vnr2p_dcm dcm_mtype";
  attribute X_INTERFACE_INFO of vnr2p_icsb_icsb_af : signal is "xilinx:interface:icsb:1.0 vnr2p_icsb icsb_af";
  attribute X_INTERFACE_INFO of vnr2p_icsb_icsb_chan : signal is "xilinx:interface:icsb:1.0 vnr2p_icsb icsb_chan";
  attribute X_INTERFACE_INFO of vnr2p_icsb_icsb_data : signal is "xilinx:interface:icsb:1.0 vnr2p_icsb icsb_data";
  attribute X_INTERFACE_INFO of vnr2p_icsb_icsb_eop_mty : signal is "xilinx:interface:icsb:1.0 vnr2p_icsb icsb_eop_mty";
  attribute X_INTERFACE_INFO of vnr2p_icsb_icsb_err : signal is "xilinx:interface:icsb:1.0 vnr2p_icsb icsb_err";
  attribute X_INTERFACE_INFO of vnt2p_dcm_dcm_mdata : signal is "xilinx:interface:dcm:1.0 vnt2p_dcm dcm_mdata";
  attribute X_INTERFACE_INFO of vnt2p_dcm_dcm_mtype : signal is "xilinx:interface:dcm:1.0 vnt2p_dcm dcm_mtype";
  attribute X_INTERFACE_INFO of vnt2p_icsb_icsb_af : signal is "xilinx:interface:icsb:1.0 vnt2p_icsb icsb_af";
  attribute X_INTERFACE_INFO of vnt2p_icsb_icsb_chan : signal is "xilinx:interface:icsb:1.0 vnt2p_icsb icsb_chan";
  attribute X_INTERFACE_INFO of vnt2p_icsb_icsb_data : signal is "xilinx:interface:icsb:1.0 vnt2p_icsb icsb_data";
  attribute X_INTERFACE_INFO of vnt2p_icsb_icsb_eop_mty : signal is "xilinx:interface:icsb:1.0 vnt2p_icsb icsb_eop_mty";
  attribute X_INTERFACE_INFO of vnt2p_icsb_icsb_err : signal is "xilinx:interface:icsb:1.0 vnt2p_icsb icsb_err";
begin
axi_clock_converter_0: component pfm_dynamic_axi_clock_converter_0_0
     port map (
      m_axi_aclk => ddr0_clk,
      m_axi_araddr(31 downto 0) => axi_clock_converter_0_M_AXI_ARADDR(31 downto 0),
      m_axi_arburst(1 downto 0) => axi_clock_converter_0_M_AXI_ARBURST(1 downto 0),
      m_axi_arcache(3 downto 0) => axi_clock_converter_0_M_AXI_ARCACHE(3 downto 0),
      m_axi_aresetn => psreset_gate_pr_shell_ddr_interconnect_aresetn,
      m_axi_arlen(7 downto 0) => axi_clock_converter_0_M_AXI_ARLEN(7 downto 0),
      m_axi_arlock(0) => axi_clock_converter_0_M_AXI_ARLOCK,
      m_axi_arprot(2 downto 0) => axi_clock_converter_0_M_AXI_ARPROT(2 downto 0),
      m_axi_arqos(3 downto 0) => axi_clock_converter_0_M_AXI_ARQOS(3 downto 0),
      m_axi_arready => axi_clock_converter_0_M_AXI_ARREADY,
      m_axi_arregion(3 downto 0) => axi_clock_converter_0_M_AXI_ARREGION(3 downto 0),
      m_axi_arsize(2 downto 0) => axi_clock_converter_0_M_AXI_ARSIZE(2 downto 0),
      m_axi_arvalid => axi_clock_converter_0_M_AXI_ARVALID,
      m_axi_awaddr(31 downto 0) => axi_clock_converter_0_M_AXI_AWADDR(31 downto 0),
      m_axi_awburst(1 downto 0) => axi_clock_converter_0_M_AXI_AWBURST(1 downto 0),
      m_axi_awcache(3 downto 0) => axi_clock_converter_0_M_AXI_AWCACHE(3 downto 0),
      m_axi_awlen(7 downto 0) => axi_clock_converter_0_M_AXI_AWLEN(7 downto 0),
      m_axi_awlock(0) => axi_clock_converter_0_M_AXI_AWLOCK,
      m_axi_awprot(2 downto 0) => axi_clock_converter_0_M_AXI_AWPROT(2 downto 0),
      m_axi_awqos(3 downto 0) => axi_clock_converter_0_M_AXI_AWQOS(3 downto 0),
      m_axi_awready => axi_clock_converter_0_M_AXI_AWREADY,
      m_axi_awregion(3 downto 0) => axi_clock_converter_0_M_AXI_AWREGION(3 downto 0),
      m_axi_awsize(2 downto 0) => axi_clock_converter_0_M_AXI_AWSIZE(2 downto 0),
      m_axi_awvalid => axi_clock_converter_0_M_AXI_AWVALID,
      m_axi_bready => axi_clock_converter_0_M_AXI_BREADY,
      m_axi_bresp(1 downto 0) => axi_clock_converter_0_M_AXI_BRESP(1 downto 0),
      m_axi_bvalid => axi_clock_converter_0_M_AXI_BVALID,
      m_axi_rdata(511 downto 0) => axi_clock_converter_0_M_AXI_RDATA(511 downto 0),
      m_axi_rlast => axi_clock_converter_0_M_AXI_RLAST,
      m_axi_rready => axi_clock_converter_0_M_AXI_RREADY,
      m_axi_rresp(1 downto 0) => axi_clock_converter_0_M_AXI_RRESP(1 downto 0),
      m_axi_rvalid => axi_clock_converter_0_M_AXI_RVALID,
      m_axi_wdata(511 downto 0) => axi_clock_converter_0_M_AXI_WDATA(511 downto 0),
      m_axi_wlast => axi_clock_converter_0_M_AXI_WLAST,
      m_axi_wready => axi_clock_converter_0_M_AXI_WREADY,
      m_axi_wstrb(63 downto 0) => axi_clock_converter_0_M_AXI_WSTRB(63 downto 0),
      m_axi_wvalid => axi_clock_converter_0_M_AXI_WVALID,
      s_axi_aclk => clkwiz_kernel_clk_out1,
      s_axi_araddr(31) => memory_subsystem_M00_AXI_ARADDR,
      s_axi_araddr(30) => memory_subsystem_M00_AXI_ARADDR,
      s_axi_araddr(29) => memory_subsystem_M00_AXI_ARADDR,
      s_axi_araddr(28) => memory_subsystem_M00_AXI_ARADDR,
      s_axi_araddr(27) => memory_subsystem_M00_AXI_ARADDR,
      s_axi_araddr(26) => memory_subsystem_M00_AXI_ARADDR,
      s_axi_araddr(25) => memory_subsystem_M00_AXI_ARADDR,
      s_axi_araddr(24) => memory_subsystem_M00_AXI_ARADDR,
      s_axi_araddr(23) => memory_subsystem_M00_AXI_ARADDR,
      s_axi_araddr(22) => memory_subsystem_M00_AXI_ARADDR,
      s_axi_araddr(21) => memory_subsystem_M00_AXI_ARADDR,
      s_axi_araddr(20) => memory_subsystem_M00_AXI_ARADDR,
      s_axi_araddr(19) => memory_subsystem_M00_AXI_ARADDR,
      s_axi_araddr(18) => memory_subsystem_M00_AXI_ARADDR,
      s_axi_araddr(17) => memory_subsystem_M00_AXI_ARADDR,
      s_axi_araddr(16) => memory_subsystem_M00_AXI_ARADDR,
      s_axi_araddr(15) => memory_subsystem_M00_AXI_ARADDR,
      s_axi_araddr(14) => memory_subsystem_M00_AXI_ARADDR,
      s_axi_araddr(13) => memory_subsystem_M00_AXI_ARADDR,
      s_axi_araddr(12) => memory_subsystem_M00_AXI_ARADDR,
      s_axi_araddr(11) => memory_subsystem_M00_AXI_ARADDR,
      s_axi_araddr(10) => memory_subsystem_M00_AXI_ARADDR,
      s_axi_araddr(9) => memory_subsystem_M00_AXI_ARADDR,
      s_axi_araddr(8) => memory_subsystem_M00_AXI_ARADDR,
      s_axi_araddr(7) => memory_subsystem_M00_AXI_ARADDR,
      s_axi_araddr(6) => memory_subsystem_M00_AXI_ARADDR,
      s_axi_araddr(5) => memory_subsystem_M00_AXI_ARADDR,
      s_axi_araddr(4) => memory_subsystem_M00_AXI_ARADDR,
      s_axi_araddr(3) => memory_subsystem_M00_AXI_ARADDR,
      s_axi_araddr(2) => memory_subsystem_M00_AXI_ARADDR,
      s_axi_araddr(1) => memory_subsystem_M00_AXI_ARADDR,
      s_axi_araddr(0) => memory_subsystem_M00_AXI_ARADDR,
      s_axi_arburst(1 downto 0) => memory_subsystem_M00_AXI_ARBURST(1 downto 0),
      s_axi_arcache(3 downto 0) => memory_subsystem_M00_AXI_ARCACHE(3 downto 0),
      s_axi_aresetn => reset_kernel_pr_plugin_rstn,
      s_axi_arlen(7) => memory_subsystem_M00_AXI_ARLEN,
      s_axi_arlen(6) => memory_subsystem_M00_AXI_ARLEN,
      s_axi_arlen(5) => memory_subsystem_M00_AXI_ARLEN,
      s_axi_arlen(4) => memory_subsystem_M00_AXI_ARLEN,
      s_axi_arlen(3) => memory_subsystem_M00_AXI_ARLEN,
      s_axi_arlen(2) => memory_subsystem_M00_AXI_ARLEN,
      s_axi_arlen(1) => memory_subsystem_M00_AXI_ARLEN,
      s_axi_arlen(0) => memory_subsystem_M00_AXI_ARLEN,
      s_axi_arlock(0) => memory_subsystem_M00_AXI_ARLOCK,
      s_axi_arprot(2 downto 0) => memory_subsystem_M00_AXI_ARPROT(2 downto 0),
      s_axi_arqos(3 downto 0) => memory_subsystem_M00_AXI_ARQOS(3 downto 0),
      s_axi_arready => memory_subsystem_M00_AXI_ARREADY,
      s_axi_arregion(3 downto 0) => memory_subsystem_M00_AXI_ARREGION(3 downto 0),
      s_axi_arsize(2 downto 0) => memory_subsystem_M00_AXI_ARSIZE(2 downto 0),
      s_axi_arvalid => memory_subsystem_M00_AXI_ARVALID,
      s_axi_awaddr(31) => memory_subsystem_M00_AXI_AWADDR,
      s_axi_awaddr(30) => memory_subsystem_M00_AXI_AWADDR,
      s_axi_awaddr(29) => memory_subsystem_M00_AXI_AWADDR,
      s_axi_awaddr(28) => memory_subsystem_M00_AXI_AWADDR,
      s_axi_awaddr(27) => memory_subsystem_M00_AXI_AWADDR,
      s_axi_awaddr(26) => memory_subsystem_M00_AXI_AWADDR,
      s_axi_awaddr(25) => memory_subsystem_M00_AXI_AWADDR,
      s_axi_awaddr(24) => memory_subsystem_M00_AXI_AWADDR,
      s_axi_awaddr(23) => memory_subsystem_M00_AXI_AWADDR,
      s_axi_awaddr(22) => memory_subsystem_M00_AXI_AWADDR,
      s_axi_awaddr(21) => memory_subsystem_M00_AXI_AWADDR,
      s_axi_awaddr(20) => memory_subsystem_M00_AXI_AWADDR,
      s_axi_awaddr(19) => memory_subsystem_M00_AXI_AWADDR,
      s_axi_awaddr(18) => memory_subsystem_M00_AXI_AWADDR,
      s_axi_awaddr(17) => memory_subsystem_M00_AXI_AWADDR,
      s_axi_awaddr(16) => memory_subsystem_M00_AXI_AWADDR,
      s_axi_awaddr(15) => memory_subsystem_M00_AXI_AWADDR,
      s_axi_awaddr(14) => memory_subsystem_M00_AXI_AWADDR,
      s_axi_awaddr(13) => memory_subsystem_M00_AXI_AWADDR,
      s_axi_awaddr(12) => memory_subsystem_M00_AXI_AWADDR,
      s_axi_awaddr(11) => memory_subsystem_M00_AXI_AWADDR,
      s_axi_awaddr(10) => memory_subsystem_M00_AXI_AWADDR,
      s_axi_awaddr(9) => memory_subsystem_M00_AXI_AWADDR,
      s_axi_awaddr(8) => memory_subsystem_M00_AXI_AWADDR,
      s_axi_awaddr(7) => memory_subsystem_M00_AXI_AWADDR,
      s_axi_awaddr(6) => memory_subsystem_M00_AXI_AWADDR,
      s_axi_awaddr(5) => memory_subsystem_M00_AXI_AWADDR,
      s_axi_awaddr(4) => memory_subsystem_M00_AXI_AWADDR,
      s_axi_awaddr(3) => memory_subsystem_M00_AXI_AWADDR,
      s_axi_awaddr(2) => memory_subsystem_M00_AXI_AWADDR,
      s_axi_awaddr(1) => memory_subsystem_M00_AXI_AWADDR,
      s_axi_awaddr(0) => memory_subsystem_M00_AXI_AWADDR,
      s_axi_awburst(1 downto 0) => memory_subsystem_M00_AXI_AWBURST(1 downto 0),
      s_axi_awcache(3 downto 0) => memory_subsystem_M00_AXI_AWCACHE(3 downto 0),
      s_axi_awlen(7) => memory_subsystem_M00_AXI_AWLEN,
      s_axi_awlen(6) => memory_subsystem_M00_AXI_AWLEN,
      s_axi_awlen(5) => memory_subsystem_M00_AXI_AWLEN,
      s_axi_awlen(4) => memory_subsystem_M00_AXI_AWLEN,
      s_axi_awlen(3) => memory_subsystem_M00_AXI_AWLEN,
      s_axi_awlen(2) => memory_subsystem_M00_AXI_AWLEN,
      s_axi_awlen(1) => memory_subsystem_M00_AXI_AWLEN,
      s_axi_awlen(0) => memory_subsystem_M00_AXI_AWLEN,
      s_axi_awlock(0) => memory_subsystem_M00_AXI_AWLOCK,
      s_axi_awprot(2 downto 0) => memory_subsystem_M00_AXI_AWPROT(2 downto 0),
      s_axi_awqos(3 downto 0) => memory_subsystem_M00_AXI_AWQOS(3 downto 0),
      s_axi_awready => memory_subsystem_M00_AXI_AWREADY,
      s_axi_awregion(3 downto 0) => memory_subsystem_M00_AXI_AWREGION(3 downto 0),
      s_axi_awsize(2 downto 0) => memory_subsystem_M00_AXI_AWSIZE(2 downto 0),
      s_axi_awvalid => memory_subsystem_M00_AXI_AWVALID,
      s_axi_bready => memory_subsystem_M00_AXI_BREADY,
      s_axi_bresp(1 downto 0) => memory_subsystem_M00_AXI_BRESP(1 downto 0),
      s_axi_bvalid => memory_subsystem_M00_AXI_BVALID,
      s_axi_rdata(511 downto 1) => NLW_axi_clock_converter_0_s_axi_rdata_UNCONNECTED(511 downto 1),
      s_axi_rdata(0) => memory_subsystem_M00_AXI_RDATA(0),
      s_axi_rlast => memory_subsystem_M00_AXI_RLAST,
      s_axi_rready => memory_subsystem_M00_AXI_RREADY,
      s_axi_rresp(1 downto 0) => memory_subsystem_M00_AXI_RRESP(1 downto 0),
      s_axi_rvalid => memory_subsystem_M00_AXI_RVALID,
      s_axi_wdata(511) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(510) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(509) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(508) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(507) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(506) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(505) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(504) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(503) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(502) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(501) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(500) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(499) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(498) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(497) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(496) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(495) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(494) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(493) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(492) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(491) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(490) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(489) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(488) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(487) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(486) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(485) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(484) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(483) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(482) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(481) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(480) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(479) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(478) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(477) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(476) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(475) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(474) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(473) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(472) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(471) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(470) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(469) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(468) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(467) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(466) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(465) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(464) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(463) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(462) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(461) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(460) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(459) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(458) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(457) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(456) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(455) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(454) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(453) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(452) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(451) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(450) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(449) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(448) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(447) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(446) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(445) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(444) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(443) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(442) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(441) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(440) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(439) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(438) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(437) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(436) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(435) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(434) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(433) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(432) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(431) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(430) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(429) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(428) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(427) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(426) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(425) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(424) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(423) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(422) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(421) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(420) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(419) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(418) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(417) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(416) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(415) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(414) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(413) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(412) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(411) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(410) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(409) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(408) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(407) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(406) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(405) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(404) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(403) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(402) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(401) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(400) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(399) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(398) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(397) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(396) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(395) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(394) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(393) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(392) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(391) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(390) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(389) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(388) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(387) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(386) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(385) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(384) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(383) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(382) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(381) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(380) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(379) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(378) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(377) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(376) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(375) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(374) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(373) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(372) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(371) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(370) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(369) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(368) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(367) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(366) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(365) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(364) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(363) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(362) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(361) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(360) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(359) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(358) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(357) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(356) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(355) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(354) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(353) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(352) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(351) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(350) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(349) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(348) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(347) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(346) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(345) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(344) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(343) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(342) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(341) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(340) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(339) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(338) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(337) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(336) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(335) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(334) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(333) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(332) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(331) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(330) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(329) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(328) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(327) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(326) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(325) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(324) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(323) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(322) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(321) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(320) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(319) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(318) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(317) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(316) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(315) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(314) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(313) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(312) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(311) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(310) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(309) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(308) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(307) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(306) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(305) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(304) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(303) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(302) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(301) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(300) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(299) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(298) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(297) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(296) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(295) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(294) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(293) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(292) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(291) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(290) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(289) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(288) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(287) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(286) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(285) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(284) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(283) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(282) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(281) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(280) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(279) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(278) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(277) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(276) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(275) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(274) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(273) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(272) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(271) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(270) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(269) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(268) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(267) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(266) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(265) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(264) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(263) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(262) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(261) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(260) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(259) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(258) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(257) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(256) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(255) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(254) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(253) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(252) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(251) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(250) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(249) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(248) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(247) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(246) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(245) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(244) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(243) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(242) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(241) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(240) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(239) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(238) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(237) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(236) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(235) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(234) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(233) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(232) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(231) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(230) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(229) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(228) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(227) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(226) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(225) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(224) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(223) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(222) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(221) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(220) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(219) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(218) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(217) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(216) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(215) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(214) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(213) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(212) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(211) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(210) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(209) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(208) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(207) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(206) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(205) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(204) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(203) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(202) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(201) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(200) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(199) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(198) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(197) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(196) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(195) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(194) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(193) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(192) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(191) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(190) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(189) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(188) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(187) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(186) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(185) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(184) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(183) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(182) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(181) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(180) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(179) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(178) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(177) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(176) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(175) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(174) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(173) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(172) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(171) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(170) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(169) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(168) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(167) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(166) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(165) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(164) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(163) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(162) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(161) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(160) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(159) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(158) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(157) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(156) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(155) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(154) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(153) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(152) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(151) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(150) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(149) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(148) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(147) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(146) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(145) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(144) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(143) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(142) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(141) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(140) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(139) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(138) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(137) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(136) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(135) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(134) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(133) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(132) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(131) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(130) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(129) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(128) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(127) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(126) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(125) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(124) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(123) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(122) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(121) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(120) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(119) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(118) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(117) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(116) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(115) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(114) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(113) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(112) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(111) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(110) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(109) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(108) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(107) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(106) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(105) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(104) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(103) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(102) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(101) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(100) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(99) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(98) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(97) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(96) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(95) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(94) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(93) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(92) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(91) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(90) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(89) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(88) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(87) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(86) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(85) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(84) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(83) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(82) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(81) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(80) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(79) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(78) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(77) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(76) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(75) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(74) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(73) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(72) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(71) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(70) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(69) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(68) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(67) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(66) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(65) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(64) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(63) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(62) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(61) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(60) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(59) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(58) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(57) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(56) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(55) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(54) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(53) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(52) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(51) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(50) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(49) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(48) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(47) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(46) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(45) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(44) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(43) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(42) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(41) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(40) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(39) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(38) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(37) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(36) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(35) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(34) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(33) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(32) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(31) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(30) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(29) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(28) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(27) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(26) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(25) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(24) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(23) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(22) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(21) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(20) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(19) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(18) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(17) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(16) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(15) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(14) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(13) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(12) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(11) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(10) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(9) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(8) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(7) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(6) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(5) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(4) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(3) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(2) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(1) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wdata(0) => memory_subsystem_M00_AXI_WDATA,
      s_axi_wlast => memory_subsystem_M00_AXI_WLAST,
      s_axi_wready => memory_subsystem_M00_AXI_WREADY,
      s_axi_wstrb(63) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(62) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(61) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(60) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(59) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(58) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(57) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(56) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(55) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(54) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(53) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(52) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(51) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(50) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(49) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(48) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(47) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(46) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(45) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(44) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(43) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(42) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(41) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(40) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(39) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(38) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(37) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(36) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(35) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(34) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(33) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(32) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(31) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(30) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(29) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(28) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(27) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(26) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(25) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(24) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(23) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(22) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(21) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(20) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(19) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(18) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(17) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(16) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(15) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(14) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(13) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(12) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(11) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(10) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(9) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(8) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(7) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(6) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(5) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(4) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(3) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(2) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(1) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wstrb(0) => memory_subsystem_M00_AXI_WSTRB,
      s_axi_wvalid => memory_subsystem_M00_AXI_WVALID
    );
axi_interconnect_0: entity work.pfm_dynamic_axi_interconnect_0_0
     port map (
      ACLK => plugin_axil_aclk,
      ARESETN => ARESETN_1,
      M00_ACLK => '0',
      M00_ARESETN => '0',
      M00_AXI_araddr(31 downto 0) => axi_interconnect_0_M00_AXI_ARADDR(31 downto 0),
      M00_AXI_arprot(2 downto 0) => axi_interconnect_0_M00_AXI_ARPROT(2 downto 0),
      M00_AXI_arready => axi_interconnect_0_M00_AXI_ARREADY,
      M00_AXI_arvalid => axi_interconnect_0_M00_AXI_ARVALID,
      M00_AXI_awaddr(31 downto 0) => axi_interconnect_0_M00_AXI_AWADDR(31 downto 0),
      M00_AXI_awprot(2 downto 0) => axi_interconnect_0_M00_AXI_AWPROT(2 downto 0),
      M00_AXI_awready => axi_interconnect_0_M00_AXI_AWREADY,
      M00_AXI_awvalid => axi_interconnect_0_M00_AXI_AWVALID,
      M00_AXI_bready => axi_interconnect_0_M00_AXI_BREADY,
      M00_AXI_bresp(1 downto 0) => axi_interconnect_0_M00_AXI_BRESP(1 downto 0),
      M00_AXI_bvalid => axi_interconnect_0_M00_AXI_BVALID,
      M00_AXI_rdata(31 downto 0) => axi_interconnect_0_M00_AXI_RDATA(31 downto 0),
      M00_AXI_rready => axi_interconnect_0_M00_AXI_RREADY,
      M00_AXI_rresp(1 downto 0) => axi_interconnect_0_M00_AXI_RRESP(1 downto 0),
      M00_AXI_rvalid => axi_interconnect_0_M00_AXI_RVALID,
      M00_AXI_wdata(31 downto 0) => axi_interconnect_0_M00_AXI_WDATA(31 downto 0),
      M00_AXI_wready => axi_interconnect_0_M00_AXI_WREADY,
      M00_AXI_wstrb(3 downto 0) => axi_interconnect_0_M00_AXI_WSTRB(3 downto 0),
      M00_AXI_wvalid => axi_interconnect_0_M00_AXI_WVALID,
      M01_ACLK => '0',
      M01_ARESETN => '0',
      M01_AXI_araddr(12 downto 0) => axi_interconnect_0_M01_AXI_ARADDR(12 downto 0),
      M01_AXI_arready => axi_interconnect_0_M01_AXI_ARREADY,
      M01_AXI_arvalid => axi_interconnect_0_M01_AXI_ARVALID,
      M01_AXI_awaddr(12 downto 0) => axi_interconnect_0_M01_AXI_AWADDR(12 downto 0),
      M01_AXI_awready => axi_interconnect_0_M01_AXI_AWREADY,
      M01_AXI_awvalid => axi_interconnect_0_M01_AXI_AWVALID,
      M01_AXI_bready => axi_interconnect_0_M01_AXI_BREADY,
      M01_AXI_bresp(1 downto 0) => axi_interconnect_0_M01_AXI_BRESP(1 downto 0),
      M01_AXI_bvalid => axi_interconnect_0_M01_AXI_BVALID,
      M01_AXI_rdata(31 downto 0) => axi_interconnect_0_M01_AXI_RDATA(31 downto 0),
      M01_AXI_rready => axi_interconnect_0_M01_AXI_RREADY,
      M01_AXI_rresp(1 downto 0) => axi_interconnect_0_M01_AXI_RRESP(1 downto 0),
      M01_AXI_rvalid => axi_interconnect_0_M01_AXI_RVALID,
      M01_AXI_wdata(31 downto 0) => axi_interconnect_0_M01_AXI_WDATA(31 downto 0),
      M01_AXI_wready => axi_interconnect_0_M01_AXI_WREADY,
      M01_AXI_wstrb(3 downto 0) => axi_interconnect_0_M01_AXI_WSTRB(3 downto 0),
      M01_AXI_wvalid => axi_interconnect_0_M01_AXI_WVALID,
      M02_ACLK => clkwiz_kernel_clk_out1,
      M02_ARESETN => reset_kernel_pr_plugin_rstn,
      M02_AXI_araddr(12 downto 0) => axi_interconnect_0_M02_AXI_ARADDR(12 downto 0),
      M02_AXI_arready => axi_interconnect_0_M02_AXI_ARREADY,
      M02_AXI_arvalid => axi_interconnect_0_M02_AXI_ARVALID,
      M02_AXI_awaddr(12 downto 0) => axi_interconnect_0_M02_AXI_AWADDR(12 downto 0),
      M02_AXI_awready => axi_interconnect_0_M02_AXI_AWREADY,
      M02_AXI_awvalid => axi_interconnect_0_M02_AXI_AWVALID,
      M02_AXI_bready => axi_interconnect_0_M02_AXI_BREADY,
      M02_AXI_bresp(1 downto 0) => axi_interconnect_0_M02_AXI_BRESP(1 downto 0),
      M02_AXI_bvalid => axi_interconnect_0_M02_AXI_BVALID,
      M02_AXI_rdata(31 downto 0) => axi_interconnect_0_M02_AXI_RDATA(31 downto 0),
      M02_AXI_rready => axi_interconnect_0_M02_AXI_RREADY,
      M02_AXI_rresp(1 downto 0) => axi_interconnect_0_M02_AXI_RRESP(1 downto 0),
      M02_AXI_rvalid => axi_interconnect_0_M02_AXI_RVALID,
      M02_AXI_wdata(31 downto 0) => axi_interconnect_0_M02_AXI_WDATA(31 downto 0),
      M02_AXI_wready => axi_interconnect_0_M02_AXI_WREADY,
      M02_AXI_wstrb(3 downto 0) => axi_interconnect_0_M02_AXI_WSTRB(3 downto 0),
      M02_AXI_wvalid => axi_interconnect_0_M02_AXI_WVALID,
      S00_ACLK => '0',
      S00_ARESETN => '0',
      S00_AXI_araddr(31 downto 0) => axi_firewall_0_M_AXI_ARADDR(31 downto 0),
      S00_AXI_arprot(2 downto 0) => axi_firewall_0_M_AXI_ARPROT(2 downto 0),
      S00_AXI_arready => axi_firewall_0_M_AXI_ARREADY,
      S00_AXI_arvalid => axi_firewall_0_M_AXI_ARVALID,
      S00_AXI_awaddr(31 downto 0) => axi_firewall_0_M_AXI_AWADDR(31 downto 0),
      S00_AXI_awprot(2 downto 0) => axi_firewall_0_M_AXI_AWPROT(2 downto 0),
      S00_AXI_awready => axi_firewall_0_M_AXI_AWREADY,
      S00_AXI_awvalid => axi_firewall_0_M_AXI_AWVALID,
      S00_AXI_bready => axi_firewall_0_M_AXI_BREADY,
      S00_AXI_bresp(1 downto 0) => axi_firewall_0_M_AXI_BRESP(1 downto 0),
      S00_AXI_bvalid => axi_firewall_0_M_AXI_BVALID,
      S00_AXI_rdata(31 downto 0) => axi_firewall_0_M_AXI_RDATA(31 downto 0),
      S00_AXI_rready => axi_firewall_0_M_AXI_RREADY,
      S00_AXI_rresp(1 downto 0) => axi_firewall_0_M_AXI_RRESP(1 downto 0),
      S00_AXI_rvalid => axi_firewall_0_M_AXI_RVALID,
      S00_AXI_wdata(31 downto 0) => axi_firewall_0_M_AXI_WDATA(31 downto 0),
      S00_AXI_wready => axi_firewall_0_M_AXI_WREADY,
      S00_AXI_wstrb(3 downto 0) => axi_firewall_0_M_AXI_WSTRB(3 downto 0),
      S00_AXI_wvalid => axi_firewall_0_M_AXI_WVALID
    );
axi_vip_2: component pfm_dynamic_axi_vip_2_0
     port map (
      aclk => clkwiz_kernel_clk_out1,
      aresetn => reset_kernel_pr_plugin_rstn,
      s_axi_araddr(31 downto 0) => axi_interconnect_0_M00_AXI_ARADDR(31 downto 0),
      s_axi_arprot(2 downto 0) => axi_interconnect_0_M00_AXI_ARPROT(2 downto 0),
      s_axi_arready => axi_interconnect_0_M00_AXI_ARREADY,
      s_axi_arvalid => axi_interconnect_0_M00_AXI_ARVALID,
      s_axi_awaddr(31 downto 0) => axi_interconnect_0_M00_AXI_AWADDR(31 downto 0),
      s_axi_awprot(2 downto 0) => axi_interconnect_0_M00_AXI_AWPROT(2 downto 0),
      s_axi_awready => axi_interconnect_0_M00_AXI_AWREADY,
      s_axi_awvalid => axi_interconnect_0_M00_AXI_AWVALID,
      s_axi_bready => axi_interconnect_0_M00_AXI_BREADY,
      s_axi_bresp(1 downto 0) => axi_interconnect_0_M00_AXI_BRESP(1 downto 0),
      s_axi_bvalid => axi_interconnect_0_M00_AXI_BVALID,
      s_axi_rdata(31 downto 0) => axi_interconnect_0_M00_AXI_RDATA(31 downto 0),
      s_axi_rready => axi_interconnect_0_M00_AXI_RREADY,
      s_axi_rresp(1 downto 0) => axi_interconnect_0_M00_AXI_RRESP(1 downto 0),
      s_axi_rvalid => axi_interconnect_0_M00_AXI_RVALID,
      s_axi_wdata(31 downto 0) => axi_interconnect_0_M00_AXI_WDATA(31 downto 0),
      s_axi_wready => axi_interconnect_0_M00_AXI_WREADY,
      s_axi_wstrb(3 downto 0) => axi_interconnect_0_M00_AXI_WSTRB(3 downto 0),
      s_axi_wvalid => axi_interconnect_0_M00_AXI_WVALID
    );
axil_intc: entity work.pfm_dynamic_axil_intc_0
     port map (
      ACLK => plugin_axil_aclk,
      ARESETN => ARESETN_1,
      M00_ACLK => slice_clk,
      M00_ARESETN => slice_rstn_1,
      M00_AXI_araddr(11 downto 0) => axil_intc_M00_AXI_ARADDR(11 downto 0),
      M00_AXI_arprot(2 downto 0) => axil_intc_M00_AXI_ARPROT(2 downto 0),
      M00_AXI_arready => axil_intc_M00_AXI_ARREADY,
      M00_AXI_arvalid => axil_intc_M00_AXI_ARVALID,
      M00_AXI_awaddr(11 downto 0) => axil_intc_M00_AXI_AWADDR(11 downto 0),
      M00_AXI_awprot(2 downto 0) => axil_intc_M00_AXI_AWPROT(2 downto 0),
      M00_AXI_awready => axil_intc_M00_AXI_AWREADY,
      M00_AXI_awvalid => axil_intc_M00_AXI_AWVALID,
      M00_AXI_bready => axil_intc_M00_AXI_BREADY,
      M00_AXI_bresp(1 downto 0) => axil_intc_M00_AXI_BRESP(1 downto 0),
      M00_AXI_bvalid => axil_intc_M00_AXI_BVALID,
      M00_AXI_rdata(31 downto 0) => axil_intc_M00_AXI_RDATA(31 downto 0),
      M00_AXI_rready => axil_intc_M00_AXI_RREADY,
      M00_AXI_rresp(1 downto 0) => axil_intc_M00_AXI_RRESP(1 downto 0),
      M00_AXI_rvalid => axil_intc_M00_AXI_RVALID,
      M00_AXI_wdata(31 downto 0) => axil_intc_M00_AXI_WDATA(31 downto 0),
      M00_AXI_wready => axil_intc_M00_AXI_WREADY,
      M00_AXI_wstrb(3 downto 0) => axil_intc_M00_AXI_WSTRB(3 downto 0),
      M00_AXI_wvalid => axil_intc_M00_AXI_WVALID,
      M01_ACLK => '0',
      M01_ARESETN => '0',
      M01_AXI_araddr(11 downto 0) => axil_intc_M01_AXI_ARADDR(11 downto 0),
      M01_AXI_arprot(2 downto 0) => axil_intc_M01_AXI_ARPROT(2 downto 0),
      M01_AXI_arready => axil_intc_M01_AXI_ARREADY,
      M01_AXI_arvalid => axil_intc_M01_AXI_ARVALID,
      M01_AXI_awaddr(11 downto 0) => axil_intc_M01_AXI_AWADDR(11 downto 0),
      M01_AXI_awprot(2 downto 0) => axil_intc_M01_AXI_AWPROT(2 downto 0),
      M01_AXI_awready => axil_intc_M01_AXI_AWREADY,
      M01_AXI_awvalid => axil_intc_M01_AXI_AWVALID,
      M01_AXI_bready => axil_intc_M01_AXI_BREADY,
      M01_AXI_bresp(1 downto 0) => axil_intc_M01_AXI_BRESP(1 downto 0),
      M01_AXI_bvalid => axil_intc_M01_AXI_BVALID,
      M01_AXI_rdata(31 downto 0) => axil_intc_M01_AXI_RDATA(31 downto 0),
      M01_AXI_rready => axil_intc_M01_AXI_RREADY,
      M01_AXI_rresp(1 downto 0) => axil_intc_M01_AXI_RRESP(1 downto 0),
      M01_AXI_rvalid => axil_intc_M01_AXI_RVALID,
      M01_AXI_wdata(31 downto 0) => axil_intc_M01_AXI_WDATA(31 downto 0),
      M01_AXI_wready => axil_intc_M01_AXI_WREADY,
      M01_AXI_wstrb(3 downto 0) => axil_intc_M01_AXI_WSTRB(3 downto 0),
      M01_AXI_wvalid => axil_intc_M01_AXI_WVALID,
      M02_ACLK => '0',
      M02_ARESETN => '0',
      M02_AXI_araddr(11 downto 0) => axil_intc_M02_AXI_ARADDR(11 downto 0),
      M02_AXI_arprot(2 downto 0) => axil_intc_M02_AXI_ARPROT(2 downto 0),
      M02_AXI_arready => axil_intc_M02_AXI_ARREADY,
      M02_AXI_arvalid => axil_intc_M02_AXI_ARVALID,
      M02_AXI_awaddr(11 downto 0) => axil_intc_M02_AXI_AWADDR(11 downto 0),
      M02_AXI_awprot(2 downto 0) => axil_intc_M02_AXI_AWPROT(2 downto 0),
      M02_AXI_awready => axil_intc_M02_AXI_AWREADY,
      M02_AXI_awvalid => axil_intc_M02_AXI_AWVALID,
      M02_AXI_bready => axil_intc_M02_AXI_BREADY,
      M02_AXI_bresp(1 downto 0) => axil_intc_M02_AXI_BRESP(1 downto 0),
      M02_AXI_bvalid => axil_intc_M02_AXI_BVALID,
      M02_AXI_rdata(31 downto 0) => axil_intc_M02_AXI_RDATA(31 downto 0),
      M02_AXI_rready => axil_intc_M02_AXI_RREADY,
      M02_AXI_rresp(1 downto 0) => axil_intc_M02_AXI_RRESP(1 downto 0),
      M02_AXI_rvalid => axil_intc_M02_AXI_RVALID,
      M02_AXI_wdata(31 downto 0) => axil_intc_M02_AXI_WDATA(31 downto 0),
      M02_AXI_wready => axil_intc_M02_AXI_WREADY,
      M02_AXI_wstrb(3 downto 0) => axil_intc_M02_AXI_WSTRB(3 downto 0),
      M02_AXI_wvalid => axil_intc_M02_AXI_WVALID,
      M03_ACLK => '0',
      M03_ARESETN => '0',
      M03_AXI_araddr(11 downto 0) => axil_intc_M03_AXI_ARADDR(11 downto 0),
      M03_AXI_arprot(2 downto 0) => axil_intc_M03_AXI_ARPROT(2 downto 0),
      M03_AXI_arready => axil_intc_M03_AXI_ARREADY,
      M03_AXI_arvalid => axil_intc_M03_AXI_ARVALID,
      M03_AXI_awaddr(11 downto 0) => axil_intc_M03_AXI_AWADDR(11 downto 0),
      M03_AXI_awprot(2 downto 0) => axil_intc_M03_AXI_AWPROT(2 downto 0),
      M03_AXI_awready => axil_intc_M03_AXI_AWREADY,
      M03_AXI_awvalid => axil_intc_M03_AXI_AWVALID,
      M03_AXI_bready => axil_intc_M03_AXI_BREADY,
      M03_AXI_bresp(1 downto 0) => axil_intc_M03_AXI_BRESP(1 downto 0),
      M03_AXI_bvalid => axil_intc_M03_AXI_BVALID,
      M03_AXI_rdata(31 downto 0) => axil_intc_M03_AXI_RDATA(31 downto 0),
      M03_AXI_rready => axil_intc_M03_AXI_RREADY,
      M03_AXI_rresp(1 downto 0) => axil_intc_M03_AXI_RRESP(1 downto 0),
      M03_AXI_rvalid => axil_intc_M03_AXI_RVALID,
      M03_AXI_wdata(31 downto 0) => axil_intc_M03_AXI_WDATA(31 downto 0),
      M03_AXI_wready => axil_intc_M03_AXI_WREADY,
      M03_AXI_wstrb(3 downto 0) => axil_intc_M03_AXI_WSTRB(3 downto 0),
      M03_AXI_wvalid => axil_intc_M03_AXI_WVALID,
      M04_ACLK => ddr0_clk,
      M04_ARESETN => psreset_gate_pr_shell_ddr_interconnect_aresetn,
      M04_AXI_araddr(11 downto 0) => axil_intc_M04_AXI_ARADDR(11 downto 0),
      M04_AXI_arready => axil_intc_M04_AXI_ARREADY,
      M04_AXI_arvalid => axil_intc_M04_AXI_ARVALID,
      M04_AXI_awaddr(11 downto 0) => axil_intc_M04_AXI_AWADDR(11 downto 0),
      M04_AXI_awready => axil_intc_M04_AXI_AWREADY,
      M04_AXI_awvalid => axil_intc_M04_AXI_AWVALID,
      M04_AXI_bready => axil_intc_M04_AXI_BREADY,
      M04_AXI_bresp(1 downto 0) => axil_intc_M04_AXI_BRESP(1 downto 0),
      M04_AXI_bvalid => axil_intc_M04_AXI_BVALID,
      M04_AXI_rdata(31 downto 0) => axil_intc_M04_AXI_RDATA(31 downto 0),
      M04_AXI_rready => axil_intc_M04_AXI_RREADY,
      M04_AXI_rresp(1 downto 0) => axil_intc_M04_AXI_RRESP(1 downto 0),
      M04_AXI_rvalid => axil_intc_M04_AXI_RVALID,
      M04_AXI_wdata(31 downto 0) => axil_intc_M04_AXI_WDATA(31 downto 0),
      M04_AXI_wready => axil_intc_M04_AXI_WREADY,
      M04_AXI_wstrb(3 downto 0) => axil_intc_M04_AXI_WSTRB(3 downto 0),
      M04_AXI_wvalid => axil_intc_M04_AXI_WVALID,
      M05_ACLK => '0',
      M05_ARESETN => '0',
      M05_AXI_araddr(31 downto 12) => NLW_axil_intc_M05_AXI_araddr_UNCONNECTED(31 downto 12),
      M05_AXI_araddr(11 downto 0) => axil_intc_M05_AXI_ARADDR(11 downto 0),
      M05_AXI_arready => axil_intc_M05_AXI_ARREADY,
      M05_AXI_arvalid => axil_intc_M05_AXI_ARVALID,
      M05_AXI_awaddr(31 downto 12) => NLW_axil_intc_M05_AXI_awaddr_UNCONNECTED(31 downto 12),
      M05_AXI_awaddr(11 downto 0) => axil_intc_M05_AXI_AWADDR(11 downto 0),
      M05_AXI_awready => axil_intc_M05_AXI_AWREADY,
      M05_AXI_awvalid => axil_intc_M05_AXI_AWVALID,
      M05_AXI_bready => axil_intc_M05_AXI_BREADY,
      M05_AXI_bresp(1 downto 0) => axil_intc_M05_AXI_BRESP(1 downto 0),
      M05_AXI_bvalid => axil_intc_M05_AXI_BVALID,
      M05_AXI_rdata(31 downto 0) => axil_intc_M05_AXI_RDATA(31 downto 0),
      M05_AXI_rready => axil_intc_M05_AXI_RREADY,
      M05_AXI_rresp(1 downto 0) => axil_intc_M05_AXI_RRESP(1 downto 0),
      M05_AXI_rvalid => axil_intc_M05_AXI_RVALID,
      M05_AXI_wdata(31 downto 0) => axil_intc_M05_AXI_WDATA(31 downto 0),
      M05_AXI_wready => axil_intc_M05_AXI_WREADY,
      M05_AXI_wstrb(3 downto 0) => axil_intc_M05_AXI_WSTRB(3 downto 0),
      M05_AXI_wvalid => axil_intc_M05_AXI_WVALID,
      M06_ACLK => '0',
      M06_ARESETN => '0',
      M06_AXI_araddr(31 downto 0) => axil_intc_M06_AXI_ARADDR(31 downto 0),
      M06_AXI_arprot(2 downto 0) => axil_intc_M06_AXI_ARPROT(2 downto 0),
      M06_AXI_arready => axil_intc_M06_AXI_ARREADY,
      M06_AXI_arvalid => axil_intc_M06_AXI_ARVALID,
      M06_AXI_awaddr(31 downto 0) => axil_intc_M06_AXI_AWADDR(31 downto 0),
      M06_AXI_awprot(2 downto 0) => axil_intc_M06_AXI_AWPROT(2 downto 0),
      M06_AXI_awready => axil_intc_M06_AXI_AWREADY,
      M06_AXI_awvalid => axil_intc_M06_AXI_AWVALID,
      M06_AXI_bready => axil_intc_M06_AXI_BREADY,
      M06_AXI_bresp(1 downto 0) => axil_intc_M06_AXI_BRESP(1 downto 0),
      M06_AXI_bvalid => axil_intc_M06_AXI_BVALID,
      M06_AXI_rdata(31 downto 0) => axil_intc_M06_AXI_RDATA(31 downto 0),
      M06_AXI_rready => axil_intc_M06_AXI_RREADY,
      M06_AXI_rresp(1 downto 0) => axil_intc_M06_AXI_RRESP(1 downto 0),
      M06_AXI_rvalid => axil_intc_M06_AXI_RVALID,
      M06_AXI_wdata(31 downto 0) => axil_intc_M06_AXI_WDATA(31 downto 0),
      M06_AXI_wready => axil_intc_M06_AXI_WREADY,
      M06_AXI_wstrb(3 downto 0) => axil_intc_M06_AXI_WSTRB(3 downto 0),
      M06_AXI_wvalid => axil_intc_M06_AXI_WVALID,
      M07_ACLK => '0',
      M07_ARESETN => '0',
      M07_AXI_araddr(11 downto 0) => axil_intc_M07_AXI_ARADDR(11 downto 0),
      M07_AXI_arprot(2 downto 0) => axil_intc_M07_AXI_ARPROT(2 downto 0),
      M07_AXI_arready => axil_intc_M07_AXI_ARREADY,
      M07_AXI_arvalid => axil_intc_M07_AXI_ARVALID,
      M07_AXI_awaddr(11 downto 0) => axil_intc_M07_AXI_AWADDR(11 downto 0),
      M07_AXI_awprot(2 downto 0) => axil_intc_M07_AXI_AWPROT(2 downto 0),
      M07_AXI_awready => axil_intc_M07_AXI_AWREADY,
      M07_AXI_awvalid => axil_intc_M07_AXI_AWVALID,
      M07_AXI_bready => axil_intc_M07_AXI_BREADY,
      M07_AXI_bresp(1 downto 0) => axil_intc_M07_AXI_BRESP(1 downto 0),
      M07_AXI_bvalid => axil_intc_M07_AXI_BVALID,
      M07_AXI_rdata(31 downto 0) => axil_intc_M07_AXI_RDATA(31 downto 0),
      M07_AXI_rready => axil_intc_M07_AXI_RREADY,
      M07_AXI_rresp(1 downto 0) => axil_intc_M07_AXI_RRESP(1 downto 0),
      M07_AXI_rvalid => axil_intc_M07_AXI_RVALID,
      M07_AXI_wdata(31 downto 0) => axil_intc_M07_AXI_WDATA(31 downto 0),
      M07_AXI_wready => axil_intc_M07_AXI_WREADY,
      M07_AXI_wstrb(3 downto 0) => axil_intc_M07_AXI_WSTRB(3 downto 0),
      M07_AXI_wvalid => axil_intc_M07_AXI_WVALID,
      M08_ACLK => '0',
      M08_ARESETN => '0',
      M08_AXI_araddr(11 downto 0) => axil_intc_M08_AXI_ARADDR(11 downto 0),
      M08_AXI_arprot(2 downto 0) => axil_intc_M08_AXI_ARPROT(2 downto 0),
      M08_AXI_arready => axil_intc_M08_AXI_ARREADY,
      M08_AXI_arvalid => axil_intc_M08_AXI_ARVALID,
      M08_AXI_awaddr(11 downto 0) => axil_intc_M08_AXI_AWADDR(11 downto 0),
      M08_AXI_awprot(2 downto 0) => axil_intc_M08_AXI_AWPROT(2 downto 0),
      M08_AXI_awready => axil_intc_M08_AXI_AWREADY,
      M08_AXI_awvalid => axil_intc_M08_AXI_AWVALID,
      M08_AXI_bready => axil_intc_M08_AXI_BREADY,
      M08_AXI_bresp(1 downto 0) => axil_intc_M08_AXI_BRESP(1 downto 0),
      M08_AXI_bvalid => axil_intc_M08_AXI_BVALID,
      M08_AXI_rdata(31 downto 0) => axil_intc_M08_AXI_RDATA(31 downto 0),
      M08_AXI_rready => axil_intc_M08_AXI_RREADY,
      M08_AXI_rresp(1 downto 0) => axil_intc_M08_AXI_RRESP(1 downto 0),
      M08_AXI_rvalid => axil_intc_M08_AXI_RVALID,
      M08_AXI_wdata(31 downto 0) => axil_intc_M08_AXI_WDATA(31 downto 0),
      M08_AXI_wready => axil_intc_M08_AXI_WREADY,
      M08_AXI_wstrb(3 downto 0) => axil_intc_M08_AXI_WSTRB(3 downto 0),
      M08_AXI_wvalid => axil_intc_M08_AXI_WVALID,
      S00_ACLK => '0',
      S00_ARESETN => '0',
      S00_AXI_araddr(31 downto 0) => plugin_cfg_axil_araddr(31 downto 0),
      S00_AXI_arprot(2 downto 0) => plugin_cfg_axil_arprot(2 downto 0),
      S00_AXI_arready(0) => plugin_cfg_axil_arready(0),
      S00_AXI_arvalid(0) => plugin_cfg_axil_arvalid(0),
      S00_AXI_awaddr(31 downto 0) => plugin_cfg_axil_awaddr(31 downto 0),
      S00_AXI_awprot(2 downto 0) => plugin_cfg_axil_awprot(2 downto 0),
      S00_AXI_awready(0) => plugin_cfg_axil_awready(0),
      S00_AXI_awvalid(0) => plugin_cfg_axil_awvalid(0),
      S00_AXI_bready(0) => plugin_cfg_axil_bready(0),
      S00_AXI_bresp(1 downto 0) => plugin_cfg_axil_bresp(1 downto 0),
      S00_AXI_bvalid(0) => plugin_cfg_axil_bvalid(0),
      S00_AXI_rdata(31 downto 0) => plugin_cfg_axil_rdata(31 downto 0),
      S00_AXI_rready(0) => plugin_cfg_axil_rready(0),
      S00_AXI_rresp(1 downto 0) => plugin_cfg_axil_rresp(1 downto 0),
      S00_AXI_rvalid(0) => plugin_cfg_axil_rvalid(0),
      S00_AXI_wdata(31 downto 0) => plugin_cfg_axil_wdata(31 downto 0),
      S00_AXI_wready(0) => plugin_cfg_axil_wready(0),
      S00_AXI_wstrb(3 downto 0) => plugin_cfg_axil_wstrb(3 downto 0),
      S00_AXI_wvalid(0) => plugin_cfg_axil_wvalid(0)
    );
aximm_master_0: component pfm_dynamic_aximm_master_0_0
     port map (
      m_araddr(31 downto 0) => aximm_master_0_M_AXIMM_ARADDR(31 downto 0),
      m_arburst(1 downto 0) => aximm_master_0_M_AXIMM_ARBURST(1 downto 0),
      m_arcache(3 downto 0) => aximm_master_0_M_AXIMM_ARCACHE(3 downto 0),
      m_arlen(7 downto 0) => aximm_master_0_M_AXIMM_ARLEN(7 downto 0),
      m_arlock(0) => aximm_master_0_M_AXIMM_ARLOCK,
      m_arprot(2 downto 0) => aximm_master_0_M_AXIMM_ARPROT(2 downto 0),
      m_arqos(3 downto 0) => aximm_master_0_M_AXIMM_ARQOS(3 downto 0),
      m_arready(0) => aximm_master_0_M_AXIMM_ARREADY,
      m_arregion(3 downto 0) => NLW_aximm_master_0_m_arregion_UNCONNECTED(3 downto 0),
      m_arsize(2 downto 0) => aximm_master_0_M_AXIMM_ARSIZE(2 downto 0),
      m_arvalid(0) => aximm_master_0_M_AXIMM_ARVALID,
      m_awaddr(31 downto 0) => aximm_master_0_M_AXIMM_AWADDR(31 downto 0),
      m_awburst(1 downto 0) => aximm_master_0_M_AXIMM_AWBURST(1 downto 0),
      m_awcache(3 downto 0) => aximm_master_0_M_AXIMM_AWCACHE(3 downto 0),
      m_awlen(0) => aximm_master_0_M_AXIMM_AWLEN,
      m_awlock(0) => aximm_master_0_M_AXIMM_AWLOCK,
      m_awprot(2 downto 0) => aximm_master_0_M_AXIMM_AWPROT(2 downto 0),
      m_awqos(3 downto 0) => aximm_master_0_M_AXIMM_AWQOS(3 downto 0),
      m_awready(0) => aximm_master_0_M_AXIMM_AWREADY,
      m_awregion(3 downto 0) => NLW_aximm_master_0_m_awregion_UNCONNECTED(3 downto 0),
      m_awsize(2 downto 0) => aximm_master_0_M_AXIMM_AWSIZE(2 downto 0),
      m_awvalid(0) => aximm_master_0_M_AXIMM_AWVALID,
      m_bready(0) => aximm_master_0_M_AXIMM_BREADY,
      m_bresp(1 downto 0) => aximm_master_0_M_AXIMM_BRESP(1 downto 0),
      m_buser(0) => aximm_master_0_M_AXIMM_BUSER,
      m_bvalid(0) => aximm_master_0_M_AXIMM_BVALID,
      m_rdata(511 downto 0) => aximm_master_0_M_AXIMM_RDATA(511 downto 0),
      m_rlast(0) => aximm_master_0_M_AXIMM_RLAST,
      m_rready(0) => aximm_master_0_M_AXIMM_RREADY,
      m_rresp(1 downto 0) => aximm_master_0_M_AXIMM_RRESP(1 downto 0),
      m_rvalid(0) => aximm_master_0_M_AXIMM_RVALID,
      m_wdata(511 downto 0) => aximm_master_0_M_AXIMM_WDATA(511 downto 0),
      m_wlast(0) => aximm_master_0_M_AXIMM_WLAST,
      m_wready(0) => aximm_master_0_M_AXIMM_WREADY,
      m_wstrb(0) => aximm_master_0_M_AXIMM_WSTRB,
      m_wvalid(0) => aximm_master_0_M_AXIMM_WVALID,
      preserve_aclk => clkwiz_kernel_clk_out1
    );
debug_hub: component pfm_dynamic_debug_hub_0
     port map (
      S_BSCAN_bscanid_en => m0_bscan_bscanid_en,
      S_BSCAN_capture => m0_bscan_capture,
      S_BSCAN_drck => m0_bscan_drck,
      S_BSCAN_reset => m0_bscan_reset,
      S_BSCAN_runtest => m0_bscan_runtest,
      S_BSCAN_sel => m0_bscan_sel,
      S_BSCAN_shift => m0_bscan_shift,
      S_BSCAN_tck => m0_bscan_tck,
      S_BSCAN_tdi => m0_bscan_tdi,
      S_BSCAN_tdo => m0_bscan_tdo,
      S_BSCAN_tms => m0_bscan_tms,
      S_BSCAN_update => m0_bscan_update,
      clk => plugin_axil_aclk
    );
dummy_ila: component pfm_dynamic_dummy_ila_0
     port map (
      clk => plugin_axil_aclk,
      probe0(0) => ARESETN_1
    );
mae2p: component pfm_dynamic_mae2p_0
     port map (
      axil_aclk => slice_clk,
      axil_araddr(11 downto 0) => axil_intc_M00_AXI_ARADDR(11 downto 0),
      axil_aresetn => slice_rstn_1,
      axil_arprot(2 downto 0) => axil_intc_M00_AXI_ARPROT(2 downto 0),
      axil_arready => axil_intc_M00_AXI_ARREADY,
      axil_arvalid => axil_intc_M00_AXI_ARVALID,
      axil_awaddr(11 downto 0) => axil_intc_M00_AXI_AWADDR(11 downto 0),
      axil_awprot(2 downto 0) => axil_intc_M00_AXI_AWPROT(2 downto 0),
      axil_awready => axil_intc_M00_AXI_AWREADY,
      axil_awvalid => axil_intc_M00_AXI_AWVALID,
      axil_bready => axil_intc_M00_AXI_BREADY,
      axil_bresp(1 downto 0) => axil_intc_M00_AXI_BRESP(1 downto 0),
      axil_bvalid => axil_intc_M00_AXI_BVALID,
      axil_rdata(31 downto 0) => axil_intc_M00_AXI_RDATA(31 downto 0),
      axil_rready => axil_intc_M00_AXI_RREADY,
      axil_rresp(1 downto 0) => axil_intc_M00_AXI_RRESP(1 downto 0),
      axil_rvalid => axil_intc_M00_AXI_RVALID,
      axil_wdata(31 downto 0) => axil_intc_M00_AXI_WDATA(31 downto 0),
      axil_wready => axil_intc_M00_AXI_WREADY,
      axil_wstrb(3 downto 0) => axil_intc_M00_AXI_WSTRB(3 downto 0),
      axil_wvalid => axil_intc_M00_AXI_WVALID,
      clk_plugin => clkwiz_kernel_clk_out1,
      clk_slice => slice_clk,
      dcm_af => mae2p_dcm_dcm_af,
      dcm_mdata(15 downto 0) => mae2p_dcm_dcm_mdata(15 downto 0),
      dcm_meop => mae2p_dcm_dcm_meop,
      dcm_msop => mae2p_dcm_dcm_msop,
      dcm_mtype(3 downto 0) => mae2p_dcm_dcm_mtype(3 downto 0),
      dcm_vld => mae2p_dcm_dcm_vld,
      icsb_af(0) => mae2p_icsb_icsb_af(0),
      icsb_chan(0) => mae2p_icsb_icsb_chan(0),
      icsb_data(1023 downto 0) => mae2p_icsb_icsb_data(1023 downto 0),
      icsb_eop => mae2p_icsb_icsb_eop,
      icsb_eop_mty(6 downto 0) => mae2p_icsb_icsb_eop_mty(6 downto 0),
      icsb_err(1 downto 0) => mae2p_icsb_icsb_err(1 downto 0),
      icsb_sop => mae2p_icsb_icsb_sop,
      icsb_vld => mae2p_icsb_icsb_vld,
      kernel0_tdata(511 downto 0) => mae2p_kernel0_TDATA(511 downto 0),
      kernel0_tkeep(63 downto 0) => mae2p_kernel0_TKEEP(63 downto 0),
      kernel0_tlast => mae2p_kernel0_TLAST,
      kernel0_tready => mae2p_kernel0_TREADY,
      kernel0_tvalid => mae2p_kernel0_TVALID,
      rst_plugin_n => reset_kernel_pr_plugin_rstn,
      rst_slice_n => slice_rstn_1
    );
memory_subsystem: component pfm_dynamic_memory_subsystem_0
     port map (
      M00_AXI_araddr => memory_subsystem_M00_AXI_ARADDR,
      M00_AXI_arburst(1 downto 0) => memory_subsystem_M00_AXI_ARBURST(1 downto 0),
      M00_AXI_arcache(3 downto 0) => memory_subsystem_M00_AXI_ARCACHE(3 downto 0),
      M00_AXI_arid => NLW_memory_subsystem_M00_AXI_arid_UNCONNECTED,
      M00_AXI_arlen => memory_subsystem_M00_AXI_ARLEN,
      M00_AXI_arlock => memory_subsystem_M00_AXI_ARLOCK,
      M00_AXI_arprot(2 downto 0) => memory_subsystem_M00_AXI_ARPROT(2 downto 0),
      M00_AXI_arqos(3 downto 0) => memory_subsystem_M00_AXI_ARQOS(3 downto 0),
      M00_AXI_arready(0) => memory_subsystem_M00_AXI_ARREADY,
      M00_AXI_arregion(3 downto 0) => memory_subsystem_M00_AXI_ARREGION(3 downto 0),
      M00_AXI_arsize(2 downto 0) => memory_subsystem_M00_AXI_ARSIZE(2 downto 0),
      M00_AXI_aruser => NLW_memory_subsystem_M00_AXI_aruser_UNCONNECTED,
      M00_AXI_arvalid(0) => memory_subsystem_M00_AXI_ARVALID,
      M00_AXI_awaddr => memory_subsystem_M00_AXI_AWADDR,
      M00_AXI_awburst(1 downto 0) => memory_subsystem_M00_AXI_AWBURST(1 downto 0),
      M00_AXI_awcache(3 downto 0) => memory_subsystem_M00_AXI_AWCACHE(3 downto 0),
      M00_AXI_awid => NLW_memory_subsystem_M00_AXI_awid_UNCONNECTED,
      M00_AXI_awlen => memory_subsystem_M00_AXI_AWLEN,
      M00_AXI_awlock => memory_subsystem_M00_AXI_AWLOCK,
      M00_AXI_awprot(2 downto 0) => memory_subsystem_M00_AXI_AWPROT(2 downto 0),
      M00_AXI_awqos(3 downto 0) => memory_subsystem_M00_AXI_AWQOS(3 downto 0),
      M00_AXI_awready(0) => memory_subsystem_M00_AXI_AWREADY,
      M00_AXI_awregion(3 downto 0) => memory_subsystem_M00_AXI_AWREGION(3 downto 0),
      M00_AXI_awsize(2 downto 0) => memory_subsystem_M00_AXI_AWSIZE(2 downto 0),
      M00_AXI_awuser => NLW_memory_subsystem_M00_AXI_awuser_UNCONNECTED,
      M00_AXI_awvalid(0) => memory_subsystem_M00_AXI_AWVALID,
      M00_AXI_bid => '0',
      M00_AXI_bready(0) => memory_subsystem_M00_AXI_BREADY,
      M00_AXI_bresp(1 downto 0) => memory_subsystem_M00_AXI_BRESP(1 downto 0),
      M00_AXI_buser => '0',
      M00_AXI_bvalid(0) => memory_subsystem_M00_AXI_BVALID,
      M00_AXI_rdata => memory_subsystem_M00_AXI_RDATA(0),
      M00_AXI_rid => '0',
      M00_AXI_rlast(0) => memory_subsystem_M00_AXI_RLAST,
      M00_AXI_rready(0) => memory_subsystem_M00_AXI_RREADY,
      M00_AXI_rresp(1 downto 0) => memory_subsystem_M00_AXI_RRESP(1 downto 0),
      M00_AXI_ruser => '0',
      M00_AXI_rvalid(0) => memory_subsystem_M00_AXI_RVALID,
      M00_AXI_wdata => memory_subsystem_M00_AXI_WDATA,
      M00_AXI_wid => NLW_memory_subsystem_M00_AXI_wid_UNCONNECTED,
      M00_AXI_wlast(0) => memory_subsystem_M00_AXI_WLAST,
      M00_AXI_wready(0) => memory_subsystem_M00_AXI_WREADY,
      M00_AXI_wstrb => memory_subsystem_M00_AXI_WSTRB,
      M00_AXI_wuser => NLW_memory_subsystem_M00_AXI_wuser_UNCONNECTED,
      M00_AXI_wvalid(0) => memory_subsystem_M00_AXI_WVALID,
      S00_AXI_araddr(31 downto 0) => aximm_master_0_M_AXIMM_ARADDR(31 downto 0),
      S00_AXI_arburst(1 downto 0) => aximm_master_0_M_AXIMM_ARBURST(1 downto 0),
      S00_AXI_arcache(3 downto 0) => aximm_master_0_M_AXIMM_ARCACHE(3 downto 0),
      S00_AXI_arlen(7 downto 0) => aximm_master_0_M_AXIMM_ARLEN(7 downto 0),
      S00_AXI_arlock(0) => aximm_master_0_M_AXIMM_ARLOCK,
      S00_AXI_arprot(2 downto 0) => aximm_master_0_M_AXIMM_ARPROT(2 downto 0),
      S00_AXI_arqos(3 downto 0) => aximm_master_0_M_AXIMM_ARQOS(3 downto 0),
      S00_AXI_arready(0) => aximm_master_0_M_AXIMM_ARREADY,
      S00_AXI_arsize(2 downto 0) => aximm_master_0_M_AXIMM_ARSIZE(2 downto 0),
      S00_AXI_arvalid(0) => aximm_master_0_M_AXIMM_ARVALID,
      S00_AXI_awaddr(31 downto 0) => aximm_master_0_M_AXIMM_AWADDR(31 downto 0),
      S00_AXI_awburst(1 downto 0) => aximm_master_0_M_AXIMM_AWBURST(1 downto 0),
      S00_AXI_awcache(3 downto 0) => aximm_master_0_M_AXIMM_AWCACHE(3 downto 0),
      S00_AXI_awlen(7 downto 1) => B"0000000",
      S00_AXI_awlen(0) => aximm_master_0_M_AXIMM_AWLEN,
      S00_AXI_awlock(0) => aximm_master_0_M_AXIMM_AWLOCK,
      S00_AXI_awprot(2 downto 0) => aximm_master_0_M_AXIMM_AWPROT(2 downto 0),
      S00_AXI_awqos(3 downto 0) => aximm_master_0_M_AXIMM_AWQOS(3 downto 0),
      S00_AXI_awready(0) => aximm_master_0_M_AXIMM_AWREADY,
      S00_AXI_awsize(2 downto 0) => aximm_master_0_M_AXIMM_AWSIZE(2 downto 0),
      S00_AXI_awvalid(0) => aximm_master_0_M_AXIMM_AWVALID,
      S00_AXI_bready(0) => aximm_master_0_M_AXIMM_BREADY,
      S00_AXI_bresp(1 downto 0) => aximm_master_0_M_AXIMM_BRESP(1 downto 0),
      S00_AXI_buser(0) => aximm_master_0_M_AXIMM_BUSER,
      S00_AXI_bvalid(0) => aximm_master_0_M_AXIMM_BVALID,
      S00_AXI_rdata(511 downto 0) => aximm_master_0_M_AXIMM_RDATA(511 downto 0),
      S00_AXI_rlast(0) => aximm_master_0_M_AXIMM_RLAST,
      S00_AXI_rready(0) => aximm_master_0_M_AXIMM_RREADY,
      S00_AXI_rresp(1 downto 0) => aximm_master_0_M_AXIMM_RRESP(1 downto 0),
      S00_AXI_rvalid(0) => aximm_master_0_M_AXIMM_RVALID,
      S00_AXI_wdata(511 downto 0) => aximm_master_0_M_AXIMM_WDATA(511 downto 0),
      S00_AXI_wlast(0) => aximm_master_0_M_AXIMM_WLAST,
      S00_AXI_wready(0) => aximm_master_0_M_AXIMM_WREADY,
      S00_AXI_wstrb(63 downto 1) => B"111111111111111111111111111111111111111111111111111111111111111",
      S00_AXI_wstrb(0) => aximm_master_0_M_AXIMM_WSTRB,
      S00_AXI_wvalid(0) => aximm_master_0_M_AXIMM_WVALID,
      aclk => clkwiz_kernel_clk_out1,
      aresetn => reset_kernel_pr_plugin_rstn
    );
p2mae: component pfm_dynamic_p2mae_0
     port map (
      axil_aclk => slice_clk,
      axil_araddr(11 downto 0) => axil_intc_M02_AXI_ARADDR(11 downto 0),
      axil_aresetn => slice_rstn_1,
      axil_arprot(2 downto 0) => axil_intc_M02_AXI_ARPROT(2 downto 0),
      axil_arready => axil_intc_M02_AXI_ARREADY,
      axil_arvalid => axil_intc_M02_AXI_ARVALID,
      axil_awaddr(11 downto 0) => axil_intc_M02_AXI_AWADDR(11 downto 0),
      axil_awprot(2 downto 0) => axil_intc_M02_AXI_AWPROT(2 downto 0),
      axil_awready => axil_intc_M02_AXI_AWREADY,
      axil_awvalid => axil_intc_M02_AXI_AWVALID,
      axil_bready => axil_intc_M02_AXI_BREADY,
      axil_bresp(1 downto 0) => axil_intc_M02_AXI_BRESP(1 downto 0),
      axil_bvalid => axil_intc_M02_AXI_BVALID,
      axil_rdata(31 downto 0) => axil_intc_M02_AXI_RDATA(31 downto 0),
      axil_rready => axil_intc_M02_AXI_RREADY,
      axil_rresp(1 downto 0) => axil_intc_M02_AXI_RRESP(1 downto 0),
      axil_rvalid => axil_intc_M02_AXI_RVALID,
      axil_wdata(31 downto 0) => axil_intc_M02_AXI_WDATA(31 downto 0),
      axil_wready => axil_intc_M02_AXI_WREADY,
      axil_wstrb(3 downto 0) => axil_intc_M02_AXI_WSTRB(3 downto 0),
      axil_wvalid => axil_intc_M02_AXI_WVALID,
      clk_plugin => clkwiz_kernel_clk_out1,
      clk_slice => slice_clk,
      icsb_af(0) => p2mae_icsb_icsb_af(0),
      icsb_chan(0) => p2mae_icsb_icsb_chan(0),
      icsb_data(1023 downto 0) => p2mae_icsb_icsb_data(1023 downto 0),
      icsb_eop => p2mae_icsb_icsb_eop,
      icsb_eop_mty(6 downto 0) => p2mae_icsb_icsb_eop_mty(6 downto 0),
      icsb_err(1 downto 0) => p2mae_icsb_icsb_err(1 downto 0),
      icsb_sop => p2mae_icsb_icsb_sop,
      icsb_vld => p2mae_icsb_icsb_vld,
      kernel0_tdata(511 downto 0) => uninet_tx_m_axis_TDATA(511 downto 0),
      kernel0_tkeep(63 downto 0) => uninet_tx_m_axis_TKEEP(63 downto 0),
      kernel0_tlast => uninet_tx_m_axis_TLAST,
      kernel0_tready => uninet_tx_m_axis_TREADY,
      kernel0_tvalid => uninet_tx_m_axis_TVALID,
      rd_notify_msg(5 downto 0) => p2mae_rd_notify_notify_msg(5 downto 0),
      rd_notify_vld => p2mae_rd_notify_notify_vld,
      rst_plugin_n => reset_kernel_pr_plugin_rstn,
      rst_slice_n => slice_rstn_1,
      wr_notify_msg(19 downto 0) => p2mae_wr_notify_notify_msg(19 downto 0),
      wr_notify_vld => p2mae_wr_notify_notify_vld
    );
p2vnr: component pfm_dynamic_p2vnr_0
     port map (
      axil_aclk => slice_clk,
      axil_araddr(11 downto 0) => axil_intc_M03_AXI_ARADDR(11 downto 0),
      axil_aresetn => slice_rstn_1,
      axil_arprot(2 downto 0) => axil_intc_M03_AXI_ARPROT(2 downto 0),
      axil_arready => axil_intc_M03_AXI_ARREADY,
      axil_arvalid => axil_intc_M03_AXI_ARVALID,
      axil_awaddr(11 downto 0) => axil_intc_M03_AXI_AWADDR(11 downto 0),
      axil_awprot(2 downto 0) => axil_intc_M03_AXI_AWPROT(2 downto 0),
      axil_awready => axil_intc_M03_AXI_AWREADY,
      axil_awvalid => axil_intc_M03_AXI_AWVALID,
      axil_bready => axil_intc_M03_AXI_BREADY,
      axil_bresp(1 downto 0) => axil_intc_M03_AXI_BRESP(1 downto 0),
      axil_bvalid => axil_intc_M03_AXI_BVALID,
      axil_rdata(31 downto 0) => axil_intc_M03_AXI_RDATA(31 downto 0),
      axil_rready => axil_intc_M03_AXI_RREADY,
      axil_rresp(1 downto 0) => axil_intc_M03_AXI_RRESP(1 downto 0),
      axil_rvalid => axil_intc_M03_AXI_RVALID,
      axil_wdata(31 downto 0) => axil_intc_M03_AXI_WDATA(31 downto 0),
      axil_wready => axil_intc_M03_AXI_WREADY,
      axil_wstrb(3 downto 0) => axil_intc_M03_AXI_WSTRB(3 downto 0),
      axil_wvalid => axil_intc_M03_AXI_WVALID,
      clk_plugin => clkwiz_kernel_clk_out1,
      clk_slice => slice_clk,
      icsb_af(1 downto 0) => p2vnr_icsb_icsb_af(1 downto 0),
      icsb_chan(0) => p2vnr_icsb_icsb_chan(0),
      icsb_data(511 downto 0) => p2vnr_icsb_icsb_data(511 downto 0),
      icsb_eop => p2vnr_icsb_icsb_eop,
      icsb_eop_mty(5 downto 0) => p2vnr_icsb_icsb_eop_mty(5 downto 0),
      icsb_err(1 downto 0) => p2vnr_icsb_icsb_err(1 downto 0),
      icsb_sop => p2vnr_icsb_icsb_sop,
      icsb_vld => p2vnr_icsb_icsb_vld,
      kernel0_tdata(511 downto 0) => uninet_rx_m_axis_TDATA(511 downto 0),
      kernel0_tkeep(63 downto 0) => uninet_rx_m_axis_TKEEP(63 downto 0),
      kernel0_tlast => uninet_rx_m_axis_TLAST,
      kernel0_tready => uninet_rx_m_axis_TREADY,
      kernel0_tvalid => uninet_rx_m_axis_TVALID,
      rd_notify_msg(5 downto 0) => p2vnr_rd_notify_notify_msg(5 downto 0),
      rd_notify_vld => p2vnr_rd_notify_notify_vld,
      rst_plugin_n => reset_kernel_pr_plugin_rstn,
      rst_slice_n => slice_rstn_1,
      wr_notify_msg(19 downto 0) => p2vnr_wr_notify_notify_msg(19 downto 0),
      wr_notify_vld => p2vnr_wr_notify_notify_vld
    );
p2vnt: component pfm_dynamic_p2vnt_0
     port map (
      axil_aclk => slice_clk,
      axil_araddr(11 downto 0) => axil_intc_M07_AXI_ARADDR(11 downto 0),
      axil_aresetn => slice_rstn_1,
      axil_arprot(2 downto 0) => axil_intc_M07_AXI_ARPROT(2 downto 0),
      axil_arready => axil_intc_M07_AXI_ARREADY,
      axil_arvalid => axil_intc_M07_AXI_ARVALID,
      axil_awaddr(11 downto 0) => axil_intc_M07_AXI_AWADDR(11 downto 0),
      axil_awprot(2 downto 0) => axil_intc_M07_AXI_AWPROT(2 downto 0),
      axil_awready => axil_intc_M07_AXI_AWREADY,
      axil_awvalid => axil_intc_M07_AXI_AWVALID,
      axil_bready => axil_intc_M07_AXI_BREADY,
      axil_bresp(1 downto 0) => axil_intc_M07_AXI_BRESP(1 downto 0),
      axil_bvalid => axil_intc_M07_AXI_BVALID,
      axil_rdata(31 downto 0) => axil_intc_M07_AXI_RDATA(31 downto 0),
      axil_rready => axil_intc_M07_AXI_RREADY,
      axil_rresp(1 downto 0) => axil_intc_M07_AXI_RRESP(1 downto 0),
      axil_rvalid => axil_intc_M07_AXI_RVALID,
      axil_wdata(31 downto 0) => axil_intc_M07_AXI_WDATA(31 downto 0),
      axil_wready => axil_intc_M07_AXI_WREADY,
      axil_wstrb(3 downto 0) => axil_intc_M07_AXI_WSTRB(3 downto 0),
      axil_wvalid => axil_intc_M07_AXI_WVALID,
      clk_plugin => clkwiz_kernel_clk_out1,
      clk_slice => slice_clk,
      icsb_af(0) => p2vnt_icsb_icsb_af(0),
      icsb_chan(0) => p2vnt_icsb_icsb_chan(0),
      icsb_data(511 downto 0) => p2vnt_icsb_icsb_data(511 downto 0),
      icsb_eop => p2vnt_icsb_icsb_eop,
      icsb_eop_mty(5 downto 0) => p2vnt_icsb_icsb_eop_mty(5 downto 0),
      icsb_err(1 downto 0) => p2vnt_icsb_icsb_err(1 downto 0),
      icsb_sop => p2vnt_icsb_icsb_sop,
      icsb_vld => p2vnt_icsb_icsb_vld,
      kernel0_tdata(511 downto 0) => B"00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000",
      kernel0_tkeep(63 downto 0) => B"1111111111111111111111111111111111111111111111111111111111111111",
      kernel0_tlast => '0',
      kernel0_tready => NLW_p2vnt_kernel0_tready_UNCONNECTED,
      kernel0_tvalid => '0',
      rd_notify_msg(5 downto 0) => p2vnt_rd_notify_notify_msg(5 downto 0),
      rd_notify_vld => p2vnt_rd_notify_notify_vld,
      rst_plugin_n => reset_kernel_pr_plugin_rstn,
      rst_slice_n => slice_rstn_1,
      wr_notify_msg(19 downto 0) => p2vnt_wr_notify_notify_msg(19 downto 0),
      wr_notify_vld => p2vnt_wr_notify_notify_vld
    );
plugin_firewall: component pfm_dynamic_plugin_firewall_0
     port map (
      aclk => plugin_axil_aclk,
      aresetn => ARESETN_1,
      ip2intc_irpt => plugin_firewall_ip2intc_irpt,
      m_axi_araddr(31 downto 0) => axi_firewall_0_M_AXI_ARADDR(31 downto 0),
      m_axi_arprot(2 downto 0) => axi_firewall_0_M_AXI_ARPROT(2 downto 0),
      m_axi_arready => axi_firewall_0_M_AXI_ARREADY,
      m_axi_arvalid => axi_firewall_0_M_AXI_ARVALID,
      m_axi_awaddr(31 downto 0) => axi_firewall_0_M_AXI_AWADDR(31 downto 0),
      m_axi_awprot(2 downto 0) => axi_firewall_0_M_AXI_AWPROT(2 downto 0),
      m_axi_awready => axi_firewall_0_M_AXI_AWREADY,
      m_axi_awvalid => axi_firewall_0_M_AXI_AWVALID,
      m_axi_bready => axi_firewall_0_M_AXI_BREADY,
      m_axi_bresp(1 downto 0) => axi_firewall_0_M_AXI_BRESP(1 downto 0),
      m_axi_bvalid => axi_firewall_0_M_AXI_BVALID,
      m_axi_rdata(31 downto 0) => axi_firewall_0_M_AXI_RDATA(31 downto 0),
      m_axi_rready => axi_firewall_0_M_AXI_RREADY,
      m_axi_rresp(1 downto 0) => axi_firewall_0_M_AXI_RRESP(1 downto 0),
      m_axi_rvalid => axi_firewall_0_M_AXI_RVALID,
      m_axi_wdata(31 downto 0) => axi_firewall_0_M_AXI_WDATA(31 downto 0),
      m_axi_wready => axi_firewall_0_M_AXI_WREADY,
      m_axi_wstrb(3 downto 0) => axi_firewall_0_M_AXI_WSTRB(3 downto 0),
      m_axi_wvalid => axi_firewall_0_M_AXI_WVALID,
      mi_r_error => plugin_firewall_mi_r_error,
      mi_w_error => plugin_firewall_mi_w_error,
      s_axi_araddr(31 downto 0) => axil_intc_M06_AXI_ARADDR(31 downto 0),
      s_axi_arprot(2 downto 0) => axil_intc_M06_AXI_ARPROT(2 downto 0),
      s_axi_arready => axil_intc_M06_AXI_ARREADY,
      s_axi_arvalid => axil_intc_M06_AXI_ARVALID,
      s_axi_awaddr(31 downto 0) => axil_intc_M06_AXI_AWADDR(31 downto 0),
      s_axi_awprot(2 downto 0) => axil_intc_M06_AXI_AWPROT(2 downto 0),
      s_axi_awready => axil_intc_M06_AXI_AWREADY,
      s_axi_awvalid => axil_intc_M06_AXI_AWVALID,
      s_axi_bready => axil_intc_M06_AXI_BREADY,
      s_axi_bresp(1 downto 0) => axil_intc_M06_AXI_BRESP(1 downto 0),
      s_axi_bvalid => axil_intc_M06_AXI_BVALID,
      s_axi_ctl_araddr(11 downto 0) => axil_intc_M05_AXI_ARADDR(11 downto 0),
      s_axi_ctl_arready => axil_intc_M05_AXI_ARREADY,
      s_axi_ctl_arvalid => axil_intc_M05_AXI_ARVALID,
      s_axi_ctl_awaddr(11 downto 0) => axil_intc_M05_AXI_AWADDR(11 downto 0),
      s_axi_ctl_awready => axil_intc_M05_AXI_AWREADY,
      s_axi_ctl_awvalid => axil_intc_M05_AXI_AWVALID,
      s_axi_ctl_bready => axil_intc_M05_AXI_BREADY,
      s_axi_ctl_bresp(1 downto 0) => axil_intc_M05_AXI_BRESP(1 downto 0),
      s_axi_ctl_bvalid => axil_intc_M05_AXI_BVALID,
      s_axi_ctl_rdata(31 downto 0) => axil_intc_M05_AXI_RDATA(31 downto 0),
      s_axi_ctl_rready => axil_intc_M05_AXI_RREADY,
      s_axi_ctl_rresp(1 downto 0) => axil_intc_M05_AXI_RRESP(1 downto 0),
      s_axi_ctl_rvalid => axil_intc_M05_AXI_RVALID,
      s_axi_ctl_wdata(31 downto 0) => axil_intc_M05_AXI_WDATA(31 downto 0),
      s_axi_ctl_wready => axil_intc_M05_AXI_WREADY,
      s_axi_ctl_wstrb(3 downto 0) => axil_intc_M05_AXI_WSTRB(3 downto 0),
      s_axi_ctl_wvalid => axil_intc_M05_AXI_WVALID,
      s_axi_rdata(31 downto 0) => axil_intc_M06_AXI_RDATA(31 downto 0),
      s_axi_rready => axil_intc_M06_AXI_RREADY,
      s_axi_rresp(1 downto 0) => axil_intc_M06_AXI_RRESP(1 downto 0),
      s_axi_rvalid => axil_intc_M06_AXI_RVALID,
      s_axi_wdata(31 downto 0) => axil_intc_M06_AXI_WDATA(31 downto 0),
      s_axi_wready => axil_intc_M06_AXI_WREADY,
      s_axi_wstrb(3 downto 0) => axil_intc_M06_AXI_WSTRB(3 downto 0),
      s_axi_wvalid => axil_intc_M06_AXI_WVALID
    );
psreset_gate_pr_axil: component pfm_dynamic_psreset_gate_pr_axil_0
     port map (
      aux_reset_in => '1',
      bus_struct_reset(0) => NLW_psreset_gate_pr_axil_bus_struct_reset_UNCONNECTED(0),
      dcm_locked => axil_clk_locked,
      ext_reset_in => softhub_rst_n,
      interconnect_aresetn(0) => ARESETN_1,
      mb_debug_sys_rst => '0',
      mb_reset => NLW_psreset_gate_pr_axil_mb_reset_UNCONNECTED,
      peripheral_aresetn(0) => NLW_psreset_gate_pr_axil_peripheral_aresetn_UNCONNECTED(0),
      peripheral_reset(0) => NLW_psreset_gate_pr_axil_peripheral_reset_UNCONNECTED(0),
      slowest_sync_clk => plugin_axil_aclk
    );
psreset_gate_pr_kernel: component pfm_dynamic_psreset_gate_pr_kernel_0
     port map (
      aux_reset_in => '1',
      bus_struct_reset(0) => NLW_psreset_gate_pr_kernel_bus_struct_reset_UNCONNECTED(0),
      dcm_locked => plugin_clk_locked,
      ext_reset_in => reset_kernel_pr,
      interconnect_aresetn(0) => reset_kernel_pr_plugin_rstn,
      mb_debug_sys_rst => '0',
      mb_reset => NLW_psreset_gate_pr_kernel_mb_reset_UNCONNECTED,
      peripheral_aresetn(0) => psreset_gate_pr_kernel_peripheral_aresetn,
      peripheral_reset(0) => NLW_psreset_gate_pr_kernel_peripheral_reset_UNCONNECTED(0),
      slowest_sync_clk => clkwiz_kernel_clk_out1
    );
psreset_gate_pr_shell_ddr: component pfm_dynamic_psreset_gate_pr_shell_ddr_0
     port map (
      aux_reset_in => '1',
      bus_struct_reset(0) => NLW_psreset_gate_pr_shell_ddr_bus_struct_reset_UNCONNECTED(0),
      dcm_locked => '1',
      ext_reset_in => ddr0_resetn,
      interconnect_aresetn(0) => psreset_gate_pr_shell_ddr_interconnect_aresetn,
      mb_debug_sys_rst => '0',
      mb_reset => NLW_psreset_gate_pr_shell_ddr_mb_reset_UNCONNECTED,
      peripheral_aresetn(0) => NLW_psreset_gate_pr_shell_ddr_peripheral_aresetn_UNCONNECTED(0),
      peripheral_reset(0) => NLW_psreset_gate_pr_shell_ddr_peripheral_reset_UNCONNECTED(0),
      slowest_sync_clk => ddr0_clk
    );
psreset_gate_pr_softhub: component pfm_dynamic_psreset_gate_pr_softhub_0
     port map (
      aux_reset_in => '1',
      bus_struct_reset(0) => NLW_psreset_gate_pr_softhub_bus_struct_reset_UNCONNECTED(0),
      dcm_locked => slice_clk_locked,
      ext_reset_in => softhub_rst_n,
      interconnect_aresetn(0) => NLW_psreset_gate_pr_softhub_interconnect_aresetn_UNCONNECTED(0),
      mb_debug_sys_rst => '0',
      mb_reset => NLW_psreset_gate_pr_softhub_mb_reset_UNCONNECTED,
      peripheral_aresetn(0) => slice_rstn_1,
      peripheral_reset(0) => NLW_psreset_gate_pr_softhub_peripheral_reset_UNCONNECTED(0),
      slowest_sync_clk => slice_clk
    );
shell_ddr_firewall_reg: component pfm_dynamic_shell_ddr_firewall_reg_0
     port map (
      aclk => ddr0_clk,
      aresetn => psreset_gate_pr_shell_ddr_interconnect_aresetn,
      m_axi_araddr(31 downto 0) => shell_ddr_M00_AXI_araddr(31 downto 0),
      m_axi_arburst(1 downto 0) => shell_ddr_M00_AXI_arburst(1 downto 0),
      m_axi_arcache(3 downto 0) => shell_ddr_M00_AXI_arcache(3 downto 0),
      m_axi_arlen(7 downto 0) => shell_ddr_M00_AXI_arlen(7 downto 0),
      m_axi_arlock(0) => shell_ddr_M00_AXI_arlock(0),
      m_axi_arprot(2 downto 0) => shell_ddr_M00_AXI_arprot(2 downto 0),
      m_axi_arqos(3 downto 0) => shell_ddr_M00_AXI_arqos(3 downto 0),
      m_axi_arready => shell_ddr_M00_AXI_arready,
      m_axi_arregion(3 downto 0) => shell_ddr_M00_AXI_arregion(3 downto 0),
      m_axi_arsize(2 downto 0) => shell_ddr_M00_AXI_arsize(2 downto 0),
      m_axi_arvalid => shell_ddr_M00_AXI_arvalid,
      m_axi_awaddr(31 downto 0) => shell_ddr_M00_AXI_awaddr(31 downto 0),
      m_axi_awburst(1 downto 0) => shell_ddr_M00_AXI_awburst(1 downto 0),
      m_axi_awcache(3 downto 0) => shell_ddr_M00_AXI_awcache(3 downto 0),
      m_axi_awlen(7 downto 0) => shell_ddr_M00_AXI_awlen(7 downto 0),
      m_axi_awlock(0) => shell_ddr_M00_AXI_awlock(0),
      m_axi_awprot(2 downto 0) => shell_ddr_M00_AXI_awprot(2 downto 0),
      m_axi_awqos(3 downto 0) => shell_ddr_M00_AXI_awqos(3 downto 0),
      m_axi_awready => shell_ddr_M00_AXI_awready,
      m_axi_awregion(3 downto 0) => shell_ddr_M00_AXI_awregion(3 downto 0),
      m_axi_awsize(2 downto 0) => shell_ddr_M00_AXI_awsize(2 downto 0),
      m_axi_awvalid => shell_ddr_M00_AXI_awvalid,
      m_axi_bready => shell_ddr_M00_AXI_bready,
      m_axi_bresp(1 downto 0) => shell_ddr_M00_AXI_bresp(1 downto 0),
      m_axi_bvalid => shell_ddr_M00_AXI_bvalid,
      m_axi_rdata(511 downto 0) => shell_ddr_M00_AXI_rdata(511 downto 0),
      m_axi_rlast => shell_ddr_M00_AXI_rlast,
      m_axi_rready => shell_ddr_M00_AXI_rready,
      m_axi_rresp(1 downto 0) => shell_ddr_M00_AXI_rresp(1 downto 0),
      m_axi_rvalid => shell_ddr_M00_AXI_rvalid,
      m_axi_wdata(511 downto 0) => shell_ddr_M00_AXI_wdata(511 downto 0),
      m_axi_wlast => shell_ddr_M00_AXI_wlast,
      m_axi_wready => shell_ddr_M00_AXI_wready,
      m_axi_wstrb(63 downto 0) => shell_ddr_M00_AXI_wstrb(63 downto 0),
      m_axi_wvalid => shell_ddr_M00_AXI_wvalid,
      s_axi_araddr(31 downto 0) => shell_ddr_reverse_firewall_M_AXI_ARADDR(31 downto 0),
      s_axi_arburst(1 downto 0) => shell_ddr_reverse_firewall_M_AXI_ARBURST(1 downto 0),
      s_axi_arcache(3 downto 0) => shell_ddr_reverse_firewall_M_AXI_ARCACHE(3 downto 0),
      s_axi_arlen(7 downto 0) => shell_ddr_reverse_firewall_M_AXI_ARLEN(7 downto 0),
      s_axi_arlock(0) => shell_ddr_reverse_firewall_M_AXI_ARLOCK,
      s_axi_arprot(2 downto 0) => shell_ddr_reverse_firewall_M_AXI_ARPROT(2 downto 0),
      s_axi_arqos(3 downto 0) => shell_ddr_reverse_firewall_M_AXI_ARQOS(3 downto 0),
      s_axi_arready => shell_ddr_reverse_firewall_M_AXI_ARREADY,
      s_axi_arregion(3 downto 0) => shell_ddr_reverse_firewall_M_AXI_ARREGION(3 downto 0),
      s_axi_arsize(2 downto 0) => shell_ddr_reverse_firewall_M_AXI_ARSIZE(2 downto 0),
      s_axi_arvalid => shell_ddr_reverse_firewall_M_AXI_ARVALID,
      s_axi_awaddr(31 downto 0) => shell_ddr_reverse_firewall_M_AXI_AWADDR(31 downto 0),
      s_axi_awburst(1 downto 0) => shell_ddr_reverse_firewall_M_AXI_AWBURST(1 downto 0),
      s_axi_awcache(3 downto 0) => shell_ddr_reverse_firewall_M_AXI_AWCACHE(3 downto 0),
      s_axi_awlen(7 downto 0) => shell_ddr_reverse_firewall_M_AXI_AWLEN(7 downto 0),
      s_axi_awlock(0) => shell_ddr_reverse_firewall_M_AXI_AWLOCK,
      s_axi_awprot(2 downto 0) => shell_ddr_reverse_firewall_M_AXI_AWPROT(2 downto 0),
      s_axi_awqos(3 downto 0) => shell_ddr_reverse_firewall_M_AXI_AWQOS(3 downto 0),
      s_axi_awready => shell_ddr_reverse_firewall_M_AXI_AWREADY,
      s_axi_awregion(3 downto 0) => shell_ddr_reverse_firewall_M_AXI_AWREGION(3 downto 0),
      s_axi_awsize(2 downto 0) => shell_ddr_reverse_firewall_M_AXI_AWSIZE(2 downto 0),
      s_axi_awvalid => shell_ddr_reverse_firewall_M_AXI_AWVALID,
      s_axi_bready => shell_ddr_reverse_firewall_M_AXI_BREADY,
      s_axi_bresp(1 downto 0) => shell_ddr_reverse_firewall_M_AXI_BRESP(1 downto 0),
      s_axi_bvalid => shell_ddr_reverse_firewall_M_AXI_BVALID,
      s_axi_rdata(511 downto 0) => shell_ddr_reverse_firewall_M_AXI_RDATA(511 downto 0),
      s_axi_rlast => shell_ddr_reverse_firewall_M_AXI_RLAST,
      s_axi_rready => shell_ddr_reverse_firewall_M_AXI_RREADY,
      s_axi_rresp(1 downto 0) => shell_ddr_reverse_firewall_M_AXI_RRESP(1 downto 0),
      s_axi_rvalid => shell_ddr_reverse_firewall_M_AXI_RVALID,
      s_axi_wdata(511 downto 0) => shell_ddr_reverse_firewall_M_AXI_WDATA(511 downto 0),
      s_axi_wlast => shell_ddr_reverse_firewall_M_AXI_WLAST,
      s_axi_wready => shell_ddr_reverse_firewall_M_AXI_WREADY,
      s_axi_wstrb(63 downto 0) => shell_ddr_reverse_firewall_M_AXI_WSTRB(63 downto 0),
      s_axi_wvalid => shell_ddr_reverse_firewall_M_AXI_WVALID
    );
shell_ddr_reverse_firewall: component pfm_dynamic_shell_ddr_reverse_firewall_0
     port map (
      aclk => ddr0_clk,
      aresetn => psreset_gate_pr_shell_ddr_interconnect_aresetn,
      ip2intc_irpt => axi_firewall_1_ip2intc_irpt,
      m_axi_araddr(31 downto 0) => shell_ddr_reverse_firewall_M_AXI_ARADDR(31 downto 0),
      m_axi_arburst(1 downto 0) => shell_ddr_reverse_firewall_M_AXI_ARBURST(1 downto 0),
      m_axi_arcache(3 downto 0) => shell_ddr_reverse_firewall_M_AXI_ARCACHE(3 downto 0),
      m_axi_arlen(7 downto 0) => shell_ddr_reverse_firewall_M_AXI_ARLEN(7 downto 0),
      m_axi_arlock(0) => shell_ddr_reverse_firewall_M_AXI_ARLOCK,
      m_axi_arprot(2 downto 0) => shell_ddr_reverse_firewall_M_AXI_ARPROT(2 downto 0),
      m_axi_arqos(3 downto 0) => shell_ddr_reverse_firewall_M_AXI_ARQOS(3 downto 0),
      m_axi_arready => shell_ddr_reverse_firewall_M_AXI_ARREADY,
      m_axi_arregion(3 downto 0) => shell_ddr_reverse_firewall_M_AXI_ARREGION(3 downto 0),
      m_axi_arsize(2 downto 0) => shell_ddr_reverse_firewall_M_AXI_ARSIZE(2 downto 0),
      m_axi_arvalid => shell_ddr_reverse_firewall_M_AXI_ARVALID,
      m_axi_awaddr(31 downto 0) => shell_ddr_reverse_firewall_M_AXI_AWADDR(31 downto 0),
      m_axi_awburst(1 downto 0) => shell_ddr_reverse_firewall_M_AXI_AWBURST(1 downto 0),
      m_axi_awcache(3 downto 0) => shell_ddr_reverse_firewall_M_AXI_AWCACHE(3 downto 0),
      m_axi_awlen(7 downto 0) => shell_ddr_reverse_firewall_M_AXI_AWLEN(7 downto 0),
      m_axi_awlock(0) => shell_ddr_reverse_firewall_M_AXI_AWLOCK,
      m_axi_awprot(2 downto 0) => shell_ddr_reverse_firewall_M_AXI_AWPROT(2 downto 0),
      m_axi_awqos(3 downto 0) => shell_ddr_reverse_firewall_M_AXI_AWQOS(3 downto 0),
      m_axi_awready => shell_ddr_reverse_firewall_M_AXI_AWREADY,
      m_axi_awregion(3 downto 0) => shell_ddr_reverse_firewall_M_AXI_AWREGION(3 downto 0),
      m_axi_awsize(2 downto 0) => shell_ddr_reverse_firewall_M_AXI_AWSIZE(2 downto 0),
      m_axi_awvalid => shell_ddr_reverse_firewall_M_AXI_AWVALID,
      m_axi_bready => shell_ddr_reverse_firewall_M_AXI_BREADY,
      m_axi_bresp(1 downto 0) => shell_ddr_reverse_firewall_M_AXI_BRESP(1 downto 0),
      m_axi_bvalid => shell_ddr_reverse_firewall_M_AXI_BVALID,
      m_axi_rdata(511 downto 0) => shell_ddr_reverse_firewall_M_AXI_RDATA(511 downto 0),
      m_axi_rlast => shell_ddr_reverse_firewall_M_AXI_RLAST,
      m_axi_rready => shell_ddr_reverse_firewall_M_AXI_RREADY,
      m_axi_rresp(1 downto 0) => shell_ddr_reverse_firewall_M_AXI_RRESP(1 downto 0),
      m_axi_rvalid => shell_ddr_reverse_firewall_M_AXI_RVALID,
      m_axi_wdata(511 downto 0) => shell_ddr_reverse_firewall_M_AXI_WDATA(511 downto 0),
      m_axi_wlast => shell_ddr_reverse_firewall_M_AXI_WLAST,
      m_axi_wready => shell_ddr_reverse_firewall_M_AXI_WREADY,
      m_axi_wstrb(63 downto 0) => shell_ddr_reverse_firewall_M_AXI_WSTRB(63 downto 0),
      m_axi_wvalid => shell_ddr_reverse_firewall_M_AXI_WVALID,
      s_axi_araddr(31 downto 0) => axi_clock_converter_0_M_AXI_ARADDR(31 downto 0),
      s_axi_arburst(1 downto 0) => axi_clock_converter_0_M_AXI_ARBURST(1 downto 0),
      s_axi_arcache(3 downto 0) => axi_clock_converter_0_M_AXI_ARCACHE(3 downto 0),
      s_axi_arlen(7 downto 0) => axi_clock_converter_0_M_AXI_ARLEN(7 downto 0),
      s_axi_arlock(0) => axi_clock_converter_0_M_AXI_ARLOCK,
      s_axi_arprot(2 downto 0) => axi_clock_converter_0_M_AXI_ARPROT(2 downto 0),
      s_axi_arqos(3 downto 0) => axi_clock_converter_0_M_AXI_ARQOS(3 downto 0),
      s_axi_arready => axi_clock_converter_0_M_AXI_ARREADY,
      s_axi_arregion(3 downto 0) => axi_clock_converter_0_M_AXI_ARREGION(3 downto 0),
      s_axi_arsize(2 downto 0) => axi_clock_converter_0_M_AXI_ARSIZE(2 downto 0),
      s_axi_arvalid => axi_clock_converter_0_M_AXI_ARVALID,
      s_axi_awaddr(31 downto 0) => axi_clock_converter_0_M_AXI_AWADDR(31 downto 0),
      s_axi_awburst(1 downto 0) => axi_clock_converter_0_M_AXI_AWBURST(1 downto 0),
      s_axi_awcache(3 downto 0) => axi_clock_converter_0_M_AXI_AWCACHE(3 downto 0),
      s_axi_awlen(7 downto 0) => axi_clock_converter_0_M_AXI_AWLEN(7 downto 0),
      s_axi_awlock(0) => axi_clock_converter_0_M_AXI_AWLOCK,
      s_axi_awprot(2 downto 0) => axi_clock_converter_0_M_AXI_AWPROT(2 downto 0),
      s_axi_awqos(3 downto 0) => axi_clock_converter_0_M_AXI_AWQOS(3 downto 0),
      s_axi_awready => axi_clock_converter_0_M_AXI_AWREADY,
      s_axi_awregion(3 downto 0) => axi_clock_converter_0_M_AXI_AWREGION(3 downto 0),
      s_axi_awsize(2 downto 0) => axi_clock_converter_0_M_AXI_AWSIZE(2 downto 0),
      s_axi_awvalid => axi_clock_converter_0_M_AXI_AWVALID,
      s_axi_bready => axi_clock_converter_0_M_AXI_BREADY,
      s_axi_bresp(1 downto 0) => axi_clock_converter_0_M_AXI_BRESP(1 downto 0),
      s_axi_bvalid => axi_clock_converter_0_M_AXI_BVALID,
      s_axi_ctl_araddr(11 downto 0) => axil_intc_M04_AXI_ARADDR(11 downto 0),
      s_axi_ctl_arready => axil_intc_M04_AXI_ARREADY,
      s_axi_ctl_arvalid => axil_intc_M04_AXI_ARVALID,
      s_axi_ctl_awaddr(11 downto 0) => axil_intc_M04_AXI_AWADDR(11 downto 0),
      s_axi_ctl_awready => axil_intc_M04_AXI_AWREADY,
      s_axi_ctl_awvalid => axil_intc_M04_AXI_AWVALID,
      s_axi_ctl_bready => axil_intc_M04_AXI_BREADY,
      s_axi_ctl_bresp(1 downto 0) => axil_intc_M04_AXI_BRESP(1 downto 0),
      s_axi_ctl_bvalid => axil_intc_M04_AXI_BVALID,
      s_axi_ctl_rdata(31 downto 0) => axil_intc_M04_AXI_RDATA(31 downto 0),
      s_axi_ctl_rready => axil_intc_M04_AXI_RREADY,
      s_axi_ctl_rresp(1 downto 0) => axil_intc_M04_AXI_RRESP(1 downto 0),
      s_axi_ctl_rvalid => axil_intc_M04_AXI_RVALID,
      s_axi_ctl_wdata(31 downto 0) => axil_intc_M04_AXI_WDATA(31 downto 0),
      s_axi_ctl_wready => axil_intc_M04_AXI_WREADY,
      s_axi_ctl_wstrb(3 downto 0) => axil_intc_M04_AXI_WSTRB(3 downto 0),
      s_axi_ctl_wvalid => axil_intc_M04_AXI_WVALID,
      s_axi_rdata(511 downto 0) => axi_clock_converter_0_M_AXI_RDATA(511 downto 0),
      s_axi_rlast => axi_clock_converter_0_M_AXI_RLAST,
      s_axi_rready => axi_clock_converter_0_M_AXI_RREADY,
      s_axi_rresp(1 downto 0) => axi_clock_converter_0_M_AXI_RRESP(1 downto 0),
      s_axi_rvalid => axi_clock_converter_0_M_AXI_RVALID,
      s_axi_wdata(511 downto 0) => axi_clock_converter_0_M_AXI_WDATA(511 downto 0),
      s_axi_wlast => axi_clock_converter_0_M_AXI_WLAST,
      s_axi_wready => axi_clock_converter_0_M_AXI_WREADY,
      s_axi_wstrb(63 downto 0) => axi_clock_converter_0_M_AXI_WSTRB(63 downto 0),
      s_axi_wvalid => axi_clock_converter_0_M_AXI_WVALID,
      si_r_error => shell_ddr_reverse_firewall_si_r_error,
      si_w_error => shell_ddr_reverse_firewall_si_w_error
    );
uninet_rx: component pfm_dynamic_uninet_rx_0
     port map (
      cam_mem_aclk => clkwiz_kernel_clk_out1,
      cam_mem_aresetn => psreset_gate_pr_kernel_peripheral_aresetn,
      m_axis_tdata(511 downto 0) => uninet_rx_m_axis_TDATA(511 downto 0),
      m_axis_tkeep(63 downto 0) => uninet_rx_m_axis_TKEEP(63 downto 0),
      m_axis_tlast => uninet_rx_m_axis_TLAST,
      m_axis_tready => uninet_rx_m_axis_TREADY,
      m_axis_tvalid => uninet_rx_m_axis_TVALID,
      s_axi_aclk => clkwiz_kernel_clk_out1,
      s_axi_araddr(12 downto 0) => axi_interconnect_0_M02_AXI_ARADDR(12 downto 0),
      s_axi_aresetn => psreset_gate_pr_kernel_peripheral_aresetn,
      s_axi_arready => axi_interconnect_0_M02_AXI_ARREADY,
      s_axi_arvalid => axi_interconnect_0_M02_AXI_ARVALID,
      s_axi_awaddr(12 downto 0) => axi_interconnect_0_M02_AXI_AWADDR(12 downto 0),
      s_axi_awready => axi_interconnect_0_M02_AXI_AWREADY,
      s_axi_awvalid => axi_interconnect_0_M02_AXI_AWVALID,
      s_axi_bready => axi_interconnect_0_M02_AXI_BREADY,
      s_axi_bresp(1 downto 0) => axi_interconnect_0_M02_AXI_BRESP(1 downto 0),
      s_axi_bvalid => axi_interconnect_0_M02_AXI_BVALID,
      s_axi_rdata(31 downto 0) => axi_interconnect_0_M02_AXI_RDATA(31 downto 0),
      s_axi_rready => axi_interconnect_0_M02_AXI_RREADY,
      s_axi_rresp(1 downto 0) => axi_interconnect_0_M02_AXI_RRESP(1 downto 0),
      s_axi_rvalid => axi_interconnect_0_M02_AXI_RVALID,
      s_axi_wdata(31 downto 0) => axi_interconnect_0_M02_AXI_WDATA(31 downto 0),
      s_axi_wready => axi_interconnect_0_M02_AXI_WREADY,
      s_axi_wstrb(3 downto 0) => axi_interconnect_0_M02_AXI_WSTRB(3 downto 0),
      s_axi_wvalid => axi_interconnect_0_M02_AXI_WVALID,
      s_axis_aclk => clkwiz_kernel_clk_out1,
      s_axis_aresetn => psreset_gate_pr_kernel_peripheral_aresetn,
      s_axis_tdata(511 downto 0) => mae2p_kernel0_TDATA(511 downto 0),
      s_axis_tkeep(63 downto 0) => mae2p_kernel0_TKEEP(63 downto 0),
      s_axis_tlast => mae2p_kernel0_TLAST,
      s_axis_tready => mae2p_kernel0_TREADY,
      s_axis_tvalid => mae2p_kernel0_TVALID
    );
uninet_tx: component pfm_dynamic_uninet_tx_0
     port map (
      cam_mem_aclk => clkwiz_kernel_clk_out1,
      cam_mem_aresetn => psreset_gate_pr_kernel_peripheral_aresetn,
      m_axis_tdata(511 downto 0) => uninet_tx_m_axis_TDATA(511 downto 0),
      m_axis_tkeep(63 downto 0) => uninet_tx_m_axis_TKEEP(63 downto 0),
      m_axis_tlast => uninet_tx_m_axis_TLAST,
      m_axis_tready => uninet_tx_m_axis_TREADY,
      m_axis_tvalid => uninet_tx_m_axis_TVALID,
      s_axi_aclk => clkwiz_kernel_clk_out1,
      s_axi_araddr(12 downto 0) => axi_interconnect_0_M01_AXI_ARADDR(12 downto 0),
      s_axi_aresetn => psreset_gate_pr_kernel_peripheral_aresetn,
      s_axi_arready => axi_interconnect_0_M01_AXI_ARREADY,
      s_axi_arvalid => axi_interconnect_0_M01_AXI_ARVALID,
      s_axi_awaddr(12 downto 0) => axi_interconnect_0_M01_AXI_AWADDR(12 downto 0),
      s_axi_awready => axi_interconnect_0_M01_AXI_AWREADY,
      s_axi_awvalid => axi_interconnect_0_M01_AXI_AWVALID,
      s_axi_bready => axi_interconnect_0_M01_AXI_BREADY,
      s_axi_bresp(1 downto 0) => axi_interconnect_0_M01_AXI_BRESP(1 downto 0),
      s_axi_bvalid => axi_interconnect_0_M01_AXI_BVALID,
      s_axi_rdata(31 downto 0) => axi_interconnect_0_M01_AXI_RDATA(31 downto 0),
      s_axi_rready => axi_interconnect_0_M01_AXI_RREADY,
      s_axi_rresp(1 downto 0) => axi_interconnect_0_M01_AXI_RRESP(1 downto 0),
      s_axi_rvalid => axi_interconnect_0_M01_AXI_RVALID,
      s_axi_wdata(31 downto 0) => axi_interconnect_0_M01_AXI_WDATA(31 downto 0),
      s_axi_wready => axi_interconnect_0_M01_AXI_WREADY,
      s_axi_wstrb(3 downto 0) => axi_interconnect_0_M01_AXI_WSTRB(3 downto 0),
      s_axi_wvalid => axi_interconnect_0_M01_AXI_WVALID,
      s_axis_aclk => clkwiz_kernel_clk_out1,
      s_axis_aresetn => psreset_gate_pr_kernel_peripheral_aresetn,
      s_axis_tdata(511 downto 0) => vnt2p_kernel0_TDATA(511 downto 0),
      s_axis_tkeep(63 downto 0) => vnt2p_kernel0_TKEEP(63 downto 0),
      s_axis_tlast => vnt2p_kernel0_TLAST,
      s_axis_tready => vnt2p_kernel0_TREADY,
      s_axis_tvalid => vnt2p_kernel0_TVALID
    );
util_reduced_logic_0: component pfm_dynamic_util_reduced_logic_0_0
     port map (
      Op1(2 downto 0) => xlconcat_0_dout(2 downto 0),
      Res => shell_ddr_reverse_fw_intr
    );
util_reduced_logic_1: component pfm_dynamic_util_reduced_logic_1_0
     port map (
      Op1(2 downto 0) => xlconcat_1_dout(2 downto 0),
      Res => plugin_fw_intr
    );
vnr2p: component pfm_dynamic_vnr2p_0
     port map (
      axil_aclk => slice_clk,
      axil_araddr(11 downto 0) => axil_intc_M08_AXI_ARADDR(11 downto 0),
      axil_aresetn => slice_rstn_1,
      axil_arprot(2 downto 0) => axil_intc_M08_AXI_ARPROT(2 downto 0),
      axil_arready => axil_intc_M08_AXI_ARREADY,
      axil_arvalid => axil_intc_M08_AXI_ARVALID,
      axil_awaddr(11 downto 0) => axil_intc_M08_AXI_AWADDR(11 downto 0),
      axil_awprot(2 downto 0) => axil_intc_M08_AXI_AWPROT(2 downto 0),
      axil_awready => axil_intc_M08_AXI_AWREADY,
      axil_awvalid => axil_intc_M08_AXI_AWVALID,
      axil_bready => axil_intc_M08_AXI_BREADY,
      axil_bresp(1 downto 0) => axil_intc_M08_AXI_BRESP(1 downto 0),
      axil_bvalid => axil_intc_M08_AXI_BVALID,
      axil_rdata(31 downto 0) => axil_intc_M08_AXI_RDATA(31 downto 0),
      axil_rready => axil_intc_M08_AXI_RREADY,
      axil_rresp(1 downto 0) => axil_intc_M08_AXI_RRESP(1 downto 0),
      axil_rvalid => axil_intc_M08_AXI_RVALID,
      axil_wdata(31 downto 0) => axil_intc_M08_AXI_WDATA(31 downto 0),
      axil_wready => axil_intc_M08_AXI_WREADY,
      axil_wstrb(3 downto 0) => axil_intc_M08_AXI_WSTRB(3 downto 0),
      axil_wvalid => axil_intc_M08_AXI_WVALID,
      clk_plugin => clkwiz_kernel_clk_out1,
      clk_slice => slice_clk,
      dcm_af => vnr2p_dcm_dcm_af,
      dcm_mdata(15 downto 0) => vnr2p_dcm_dcm_mdata(15 downto 0),
      dcm_meop => vnr2p_dcm_dcm_meop,
      dcm_msop => vnr2p_dcm_dcm_msop,
      dcm_mtype(3 downto 0) => vnr2p_dcm_dcm_mtype(3 downto 0),
      dcm_vld => vnr2p_dcm_dcm_vld,
      icsb_af(0) => vnr2p_icsb_icsb_af(0),
      icsb_chan(0) => vnr2p_icsb_icsb_chan(0),
      icsb_data(511 downto 0) => vnr2p_icsb_icsb_data(511 downto 0),
      icsb_eop => vnr2p_icsb_icsb_eop,
      icsb_eop_mty(5 downto 0) => vnr2p_icsb_icsb_eop_mty(5 downto 0),
      icsb_err(1 downto 0) => vnr2p_icsb_icsb_err(1 downto 0),
      icsb_sop => vnr2p_icsb_icsb_sop,
      icsb_vld => vnr2p_icsb_icsb_vld,
      kernel0_tdata(511 downto 0) => NLW_vnr2p_kernel0_tdata_UNCONNECTED(511 downto 0),
      kernel0_tkeep(63 downto 0) => NLW_vnr2p_kernel0_tkeep_UNCONNECTED(63 downto 0),
      kernel0_tlast => NLW_vnr2p_kernel0_tlast_UNCONNECTED,
      kernel0_tready => '1',
      kernel0_tvalid => NLW_vnr2p_kernel0_tvalid_UNCONNECTED,
      rst_plugin_n => reset_kernel_pr_plugin_rstn,
      rst_slice_n => slice_rstn_1
    );
vnt2p: component pfm_dynamic_vnt2p_0
     port map (
      axil_aclk => slice_clk,
      axil_araddr(11 downto 0) => axil_intc_M01_AXI_ARADDR(11 downto 0),
      axil_aresetn => slice_rstn_1,
      axil_arprot(2 downto 0) => axil_intc_M01_AXI_ARPROT(2 downto 0),
      axil_arready => axil_intc_M01_AXI_ARREADY,
      axil_arvalid => axil_intc_M01_AXI_ARVALID,
      axil_awaddr(11 downto 0) => axil_intc_M01_AXI_AWADDR(11 downto 0),
      axil_awprot(2 downto 0) => axil_intc_M01_AXI_AWPROT(2 downto 0),
      axil_awready => axil_intc_M01_AXI_AWREADY,
      axil_awvalid => axil_intc_M01_AXI_AWVALID,
      axil_bready => axil_intc_M01_AXI_BREADY,
      axil_bresp(1 downto 0) => axil_intc_M01_AXI_BRESP(1 downto 0),
      axil_bvalid => axil_intc_M01_AXI_BVALID,
      axil_rdata(31 downto 0) => axil_intc_M01_AXI_RDATA(31 downto 0),
      axil_rready => axil_intc_M01_AXI_RREADY,
      axil_rresp(1 downto 0) => axil_intc_M01_AXI_RRESP(1 downto 0),
      axil_rvalid => axil_intc_M01_AXI_RVALID,
      axil_wdata(31 downto 0) => axil_intc_M01_AXI_WDATA(31 downto 0),
      axil_wready => axil_intc_M01_AXI_WREADY,
      axil_wstrb(3 downto 0) => axil_intc_M01_AXI_WSTRB(3 downto 0),
      axil_wvalid => axil_intc_M01_AXI_WVALID,
      clk_plugin => clkwiz_kernel_clk_out1,
      clk_slice => slice_clk,
      dcm_af => vnt2p_dcm_dcm_af,
      dcm_mdata(15 downto 0) => vnt2p_dcm_dcm_mdata(15 downto 0),
      dcm_meop => vnt2p_dcm_dcm_meop,
      dcm_msop => vnt2p_dcm_dcm_msop,
      dcm_mtype(3 downto 0) => vnt2p_dcm_dcm_mtype(3 downto 0),
      dcm_vld => vnt2p_dcm_dcm_vld,
      icsb_af(0) => vnt2p_icsb_icsb_af(0),
      icsb_chan(0) => vnt2p_icsb_icsb_chan(0),
      icsb_data(511 downto 0) => vnt2p_icsb_icsb_data(511 downto 0),
      icsb_eop => vnt2p_icsb_icsb_eop,
      icsb_eop_mty(5 downto 0) => vnt2p_icsb_icsb_eop_mty(5 downto 0),
      icsb_err(1 downto 0) => vnt2p_icsb_icsb_err(1 downto 0),
      icsb_sop => vnt2p_icsb_icsb_sop,
      icsb_vld => vnt2p_icsb_icsb_vld,
      kernel0_tdata(511 downto 0) => vnt2p_kernel0_TDATA(511 downto 0),
      kernel0_tkeep(63 downto 0) => vnt2p_kernel0_TKEEP(63 downto 0),
      kernel0_tlast => vnt2p_kernel0_TLAST,
      kernel0_tready => vnt2p_kernel0_TREADY,
      kernel0_tvalid => vnt2p_kernel0_TVALID,
      rst_plugin_n => reset_kernel_pr_plugin_rstn,
      rst_slice_n => slice_rstn_1
    );
xlconcat_0: entity work.pfm_dynamic_xlconcat_0_0
     port map (
      In0(0) => shell_ddr_reverse_firewall_si_w_error,
      In1(0) => shell_ddr_reverse_firewall_si_r_error,
      In2(0) => axi_firewall_1_ip2intc_irpt,
      dout(2 downto 0) => xlconcat_0_dout(2 downto 0)
    );
xlconcat_1: entity work.pfm_dynamic_xlconcat_1_0
     port map (
      In0(0) => plugin_firewall_mi_w_error,
      In1(0) => plugin_firewall_mi_r_error,
      In2(0) => plugin_firewall_ip2intc_irpt,
      dout(2 downto 0) => xlconcat_1_dout(2 downto 0)
    );
end STRUCTURE;
