// (c) Copyright 1995-2021 Xilinx, Inc. All rights reserved.
// 
// This file contains confidential and proprietary information
// of Xilinx, Inc. and is protected under U.S. and
// international copyright and other intellectual property
// laws.
// 
// DISCLAIMER
// This disclaimer is not a license and does not grant any
// rights to the materials distributed herewith. Except as
// otherwise provided in a valid license issued to you by
// Xilinx, and to the maximum extent permitted by applicable
// law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
// WITH ALL FAULTS, AND XILINX HEREBY DISCLAIMS ALL WARRANTIES
// AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
// BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
// INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
// (2) Xilinx shall not be liable (whether in contract or tort,
// including negligence, or under any other theory of
// liability) for any loss or damage of any kind or nature
// related to, arising under or in connection with these
// materials, including for any direct, or any indirect,
// special, incidental, or consequential loss or damage
// (including loss of data, profits, goodwill, or any type of
// loss or damage suffered as a result of any action brought
// by a third party) even if such damage or loss was
// reasonably foreseeable or Xilinx had been advised of the
// possibility of the same.
// 
// CRITICAL APPLICATIONS
// Xilinx products are not designed or intended to be fail-
// safe, or for use in any application requiring fail-safe
// performance, such as life-support or safety devices or
// systems, Class III medical devices, nuclear facilities,
// applications related to the deployment of airbags, or any
// other applications that could lead to death, personal
// injury, or severe property or environmental damage
// (individually and collectively, "Critical
// Applications"). Customer assumes the sole risk and
// liability of any use of Xilinx products in Critical
// Applications, subject only to applicable laws and
// regulations governing limitations on product liability.
// 
// THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
// PART OF THIS FILE AT ALL TIMES.
// 
// DO NOT MODIFY THIS FILE.


// IP VLNV: xilinx.com:ip:aximm_master:1.0
// IP Revision: 3

(* X_CORE_INFO = "aximm_master,Vivado 2020.2.2" *)
(* CHECK_LICENSE_TYPE = "pfm_dynamic_aximm_master_0_0,aximm_master,{}" *)
(* CORE_GENERATION_INFO = "pfm_dynamic_aximm_master_0_0,aximm_master,{x_ipProduct=Vivado 2020.2.2,x_ipVendor=xilinx.com,x_ipLibrary=ip,x_ipName=aximm_master,x_ipVersion=1.0,x_ipCoreRevision=3,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED,C_AWID_WIDTH=1,C_HAS_AWID=0,C_AWADDR_WIDTH=32,C_HAS_AWADDR=1,C_AWLEN_WIDTH=1,C_HAS_AWLEN=1,C_AWSIZE_WIDTH=3,C_HAS_AWSIZE=1,C_AWBURST_WIDTH=2,C_HAS_AWBURST=1,C_AWLOCK_WIDTH=1,C_HAS_AWLOCK=1,C_AWCACHE_WIDTH=4,C_HAS_AWCACHE=1,C_AWPROT_WIDTH=3,C_HAS_AWPROT=1,C_AWREGION_WIDTH=4,C_HAS_AWREGION=1,C\
_AWQOS_WIDTH=4,C_HAS_AWQOS=1,C_AWUSER_WIDTH=1,C_HAS_AWUSER=0,C_AWVALID_WIDTH=1,C_HAS_AWVALID=1,C_AWREADY_WIDTH=1,C_HAS_AWREADY=1,C_WID_WIDTH=1,C_HAS_WID=0,C_WDATA_WIDTH=512,C_HAS_WDATA=1,C_WSTRB_WIDTH=1,C_HAS_WSTRB=1,C_WLAST_WIDTH=1,C_HAS_WLAST=1,C_WUSER_WIDTH=1,C_HAS_WUSER=0,C_WVALID_WIDTH=1,C_HAS_WVALID=1,C_WREADY_WIDTH=1,C_HAS_WREADY=1,C_BID_WIDTH=1,C_HAS_BID=0,C_BRESP_WIDTH=2,C_HAS_BRESP=1,C_BUSER_WIDTH=1,C_HAS_BUSER=1,C_BVALID_WIDTH=1,C_HAS_BVALID=1,C_BREADY_WIDTH=1,C_HAS_BREADY=1,C_ARID_WI\
DTH=1,C_HAS_ARID=0,C_ARADDR_WIDTH=32,C_HAS_ARADDR=1,C_ARLEN_WIDTH=8,C_HAS_ARLEN=1,C_ARSIZE_WIDTH=3,C_HAS_ARSIZE=1,C_ARBURST_WIDTH=2,C_HAS_ARBURST=1,C_ARLOCK_WIDTH=1,C_HAS_ARLOCK=1,C_ARCACHE_WIDTH=4,C_HAS_ARCACHE=1,C_ARPROT_WIDTH=3,C_HAS_ARPROT=1,C_ARREGION_WIDTH=4,C_HAS_ARREGION=1,C_ARQOS_WIDTH=4,C_HAS_ARQOS=1,C_ARUSER_WIDTH=1,C_HAS_ARUSER=0,C_ARVALID_WIDTH=1,C_HAS_ARVALID=1,C_ARREADY_WIDTH=1,C_HAS_ARREADY=1,C_RID_WIDTH=1,C_HAS_RID=0,C_RDATA_WIDTH=512,C_HAS_RDATA=1,C_RRESP_WIDTH=2,C_HAS_RRESP=1,\
C_RLAST_WIDTH=1,C_HAS_RLAST=1,C_RUSER_WIDTH=1,C_HAS_RUSER=0,C_RVALID_WIDTH=1,C_HAS_RVALID=1,C_RREADY_WIDTH=1,C_HAS_RREADY=1}" *)
(* IP_DEFINITION_SOURCE = "package_project" *)
(* DowngradeIPIdentifiedWarnings = "yes" *)
module pfm_dynamic_aximm_master_0_0 (
  m_awaddr,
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
  preserve_aclk
);

(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXIMM AWADDR" *)
output wire [31 : 0] m_awaddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXIMM AWLEN" *)
output wire [0 : 0] m_awlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXIMM AWSIZE" *)
output wire [2 : 0] m_awsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXIMM AWBURST" *)
output wire [1 : 0] m_awburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXIMM AWLOCK" *)
output wire [0 : 0] m_awlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXIMM AWCACHE" *)
output wire [3 : 0] m_awcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXIMM AWPROT" *)
output wire [2 : 0] m_awprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXIMM AWREGION" *)
output wire [3 : 0] m_awregion;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXIMM AWQOS" *)
output wire [3 : 0] m_awqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXIMM AWVALID" *)
output wire [0 : 0] m_awvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXIMM AWREADY" *)
input wire [0 : 0] m_awready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXIMM WDATA" *)
output wire [511 : 0] m_wdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXIMM WSTRB" *)
output wire [0 : 0] m_wstrb;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXIMM WLAST" *)
output wire [0 : 0] m_wlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXIMM WVALID" *)
output wire [0 : 0] m_wvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXIMM WREADY" *)
input wire [0 : 0] m_wready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXIMM BRESP" *)
input wire [1 : 0] m_bresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXIMM BUSER" *)
input wire [0 : 0] m_buser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXIMM BVALID" *)
input wire [0 : 0] m_bvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXIMM BREADY" *)
output wire [0 : 0] m_bready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXIMM ARADDR" *)
output wire [31 : 0] m_araddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXIMM ARLEN" *)
output wire [7 : 0] m_arlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXIMM ARSIZE" *)
output wire [2 : 0] m_arsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXIMM ARBURST" *)
output wire [1 : 0] m_arburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXIMM ARLOCK" *)
output wire [0 : 0] m_arlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXIMM ARCACHE" *)
output wire [3 : 0] m_arcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXIMM ARPROT" *)
output wire [2 : 0] m_arprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXIMM ARREGION" *)
output wire [3 : 0] m_arregion;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXIMM ARQOS" *)
output wire [3 : 0] m_arqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXIMM ARVALID" *)
output wire [0 : 0] m_arvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXIMM ARREADY" *)
input wire [0 : 0] m_arready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXIMM RDATA" *)
input wire [511 : 0] m_rdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXIMM RRESP" *)
input wire [1 : 0] m_rresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXIMM RLAST" *)
input wire [0 : 0] m_rlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXIMM RVALID" *)
input wire [0 : 0] m_rvalid;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME M_AXIMM, DATA_WIDTH 512, PROTOCOL AXI4, FREQ_HZ 250000000, ID_WIDTH 0, ADDR_WIDTH 32, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 1, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 1, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 2, NUM_WRITE_OUTSTANDING 2, MAX_BURST_LENGTH 256, PHASE 0.000, CLK_DOMAIN pfm_dynamic_clkwiz_kernel_clk_out1, NUM_READ_THREADS 1, N\
UM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXIMM RREADY" *)
output wire [0 : 0] m_rready;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME preserve_aclk, ASSOCIATED_BUSIF M_AXIMM, FREQ_HZ 250000000, FREQ_TOLERANCE_HZ 0, PHASE 0.000, CLK_DOMAIN pfm_dynamic_clkwiz_kernel_clk_out1, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 preserve_aclk CLK" *)
input wire preserve_aclk;

  aximm_master #(
    .C_AWID_WIDTH(1),
    .C_HAS_AWID(0),
    .C_AWADDR_WIDTH(32),
    .C_HAS_AWADDR(1),
    .C_AWLEN_WIDTH(1),
    .C_HAS_AWLEN(1),
    .C_AWSIZE_WIDTH(3),
    .C_HAS_AWSIZE(1),
    .C_AWBURST_WIDTH(2),
    .C_HAS_AWBURST(1),
    .C_AWLOCK_WIDTH(1),
    .C_HAS_AWLOCK(1),
    .C_AWCACHE_WIDTH(4),
    .C_HAS_AWCACHE(1),
    .C_AWPROT_WIDTH(3),
    .C_HAS_AWPROT(1),
    .C_AWREGION_WIDTH(4),
    .C_HAS_AWREGION(1),
    .C_AWQOS_WIDTH(4),
    .C_HAS_AWQOS(1),
    .C_AWUSER_WIDTH(1),
    .C_HAS_AWUSER(0),
    .C_AWVALID_WIDTH(1),
    .C_HAS_AWVALID(1),
    .C_AWREADY_WIDTH(1),
    .C_HAS_AWREADY(1),
    .C_WID_WIDTH(1),
    .C_HAS_WID(0),
    .C_WDATA_WIDTH(512),
    .C_HAS_WDATA(1),
    .C_WSTRB_WIDTH(1),
    .C_HAS_WSTRB(1),
    .C_WLAST_WIDTH(1),
    .C_HAS_WLAST(1),
    .C_WUSER_WIDTH(1),
    .C_HAS_WUSER(0),
    .C_WVALID_WIDTH(1),
    .C_HAS_WVALID(1),
    .C_WREADY_WIDTH(1),
    .C_HAS_WREADY(1),
    .C_BID_WIDTH(1),
    .C_HAS_BID(0),
    .C_BRESP_WIDTH(2),
    .C_HAS_BRESP(1),
    .C_BUSER_WIDTH(1),
    .C_HAS_BUSER(1),
    .C_BVALID_WIDTH(1),
    .C_HAS_BVALID(1),
    .C_BREADY_WIDTH(1),
    .C_HAS_BREADY(1),
    .C_ARID_WIDTH(1),
    .C_HAS_ARID(0),
    .C_ARADDR_WIDTH(32),
    .C_HAS_ARADDR(1),
    .C_ARLEN_WIDTH(8),
    .C_HAS_ARLEN(1),
    .C_ARSIZE_WIDTH(3),
    .C_HAS_ARSIZE(1),
    .C_ARBURST_WIDTH(2),
    .C_HAS_ARBURST(1),
    .C_ARLOCK_WIDTH(1),
    .C_HAS_ARLOCK(1),
    .C_ARCACHE_WIDTH(4),
    .C_HAS_ARCACHE(1),
    .C_ARPROT_WIDTH(3),
    .C_HAS_ARPROT(1),
    .C_ARREGION_WIDTH(4),
    .C_HAS_ARREGION(1),
    .C_ARQOS_WIDTH(4),
    .C_HAS_ARQOS(1),
    .C_ARUSER_WIDTH(1),
    .C_HAS_ARUSER(0),
    .C_ARVALID_WIDTH(1),
    .C_HAS_ARVALID(1),
    .C_ARREADY_WIDTH(1),
    .C_HAS_ARREADY(1),
    .C_RID_WIDTH(1),
    .C_HAS_RID(0),
    .C_RDATA_WIDTH(512),
    .C_HAS_RDATA(1),
    .C_RRESP_WIDTH(2),
    .C_HAS_RRESP(1),
    .C_RLAST_WIDTH(1),
    .C_HAS_RLAST(1),
    .C_RUSER_WIDTH(1),
    .C_HAS_RUSER(0),
    .C_RVALID_WIDTH(1),
    .C_HAS_RVALID(1),
    .C_RREADY_WIDTH(1),
    .C_HAS_RREADY(1)
  ) inst (
    .m_awid(),
    .m_awaddr(m_awaddr),
    .m_awlen(m_awlen),
    .m_awsize(m_awsize),
    .m_awburst(m_awburst),
    .m_awlock(m_awlock),
    .m_awcache(m_awcache),
    .m_awprot(m_awprot),
    .m_awregion(m_awregion),
    .m_awqos(m_awqos),
    .m_awuser(),
    .m_awvalid(m_awvalid),
    .m_awready(m_awready),
    .m_wid(),
    .m_wdata(m_wdata),
    .m_wstrb(m_wstrb),
    .m_wlast(m_wlast),
    .m_wuser(),
    .m_wvalid(m_wvalid),
    .m_wready(m_wready),
    .m_bid(1'B0),
    .m_bresp(m_bresp),
    .m_buser(m_buser),
    .m_bvalid(m_bvalid),
    .m_bready(m_bready),
    .m_arid(),
    .m_araddr(m_araddr),
    .m_arlen(m_arlen),
    .m_arsize(m_arsize),
    .m_arburst(m_arburst),
    .m_arlock(m_arlock),
    .m_arcache(m_arcache),
    .m_arprot(m_arprot),
    .m_arregion(m_arregion),
    .m_arqos(m_arqos),
    .m_aruser(),
    .m_arvalid(m_arvalid),
    .m_arready(m_arready),
    .m_rid(1'B0),
    .m_rdata(m_rdata),
    .m_rresp(m_rresp),
    .m_rlast(m_rlast),
    .m_ruser(1'B0),
    .m_rvalid(m_rvalid),
    .m_rready(m_rready),
    .preserve_aclk(preserve_aclk)
  );
endmodule
