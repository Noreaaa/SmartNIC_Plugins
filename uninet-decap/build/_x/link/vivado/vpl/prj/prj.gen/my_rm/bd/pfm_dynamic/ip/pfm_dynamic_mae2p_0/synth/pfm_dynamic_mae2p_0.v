// (c) Copyright 1995-2023 Xilinx, Inc. All rights reserved.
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


// IP VLNV: xilinx.com:user:softhub_egress:1.0
// IP Revision: 1

(* X_CORE_INFO = "softhub_egress,Vivado 2021.1" *)
(* CHECK_LICENSE_TYPE = "pfm_dynamic_mae2p_0,softhub_egress,{}" *)
(* CORE_GENERATION_INFO = "pfm_dynamic_mae2p_0,softhub_egress,{x_ipProduct=Vivado 2021.1,x_ipVendor=xilinx.com,x_ipLibrary=user,x_ipName=softhub_egress,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED,C_EN=true,C_REG_IO=true,C_MSG_NUM_WORD=2,C_NUM_PORTS=1,C_NUM_CHAN_PER_PORT=1,C_FIFO_DEPTH=256,C_AXIL_ADDR_W=12,C_AXIL_DATA_W=32,C_KERNEL_DATA_W=512,C_SLICE_DATA_W=1024,C_CREDIT_UNITS=1024,C_NUM_PIPELINE=8}" *)
(* IP_DEFINITION_SOURCE = "package_project" *)
(* DowngradeIPIdentifiedWarnings = "yes" *)
module pfm_dynamic_mae2p_0 (
  clk_plugin,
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
  kernel0_tlast
);

(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk_plugin, ASSOCIATED_BUSIF kernel0, ASSOCIATED_RESET rst_plugin_n, FREQ_HZ 250000000, FREQ_TOLERANCE_HZ 0, PHASE 0.000, CLK_DOMAIN pfm_dynamic_clkwiz_kernel_clk_out1, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk_plugin CLK" *)
input wire clk_plugin;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME rst_plugin_n, POLARITY ACTIVE_LOW, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 rst_plugin_n RST" *)
input wire rst_plugin_n;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk_slice, ASSOCIATED_BUSIF icsb, ASSOCIATED_RESET rst_slice_n, FREQ_HZ 250000000.0, FREQ_TOLERANCE_HZ 0, PHASE 0.000, CLK_DOMAIN pfm_dynamic_slice_clk, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk_slice CLK" *)
input wire clk_slice;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME rst_slice_n, POLARITY ACTIVE_LOW, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 rst_slice_n RST" *)
input wire rst_slice_n;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME axil_aclk, ASSOCIATED_BUSIF axil, ASSOCIATED_RESET axil_aresetn:axil_areset_n, FREQ_HZ 250000000.0, FREQ_TOLERANCE_HZ 0, PHASE 0.000, CLK_DOMAIN pfm_dynamic_slice_clk, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 axil_aclk CLK" *)
input wire axil_aclk;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME axil_aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 axil_aresetn RST" *)
input wire axil_aresetn;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axil AWADDR" *)
input wire [11 : 0] axil_awaddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axil AWPROT" *)
input wire [2 : 0] axil_awprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axil AWVALID" *)
input wire axil_awvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axil AWREADY" *)
output wire axil_awready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axil WDATA" *)
input wire [31 : 0] axil_wdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axil WSTRB" *)
input wire [3 : 0] axil_wstrb;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axil WVALID" *)
input wire axil_wvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axil WREADY" *)
output wire axil_wready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axil BRESP" *)
output wire [1 : 0] axil_bresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axil BVALID" *)
output wire axil_bvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axil BREADY" *)
input wire axil_bready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axil ARADDR" *)
input wire [11 : 0] axil_araddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axil ARPROT" *)
input wire [2 : 0] axil_arprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axil ARVALID" *)
input wire axil_arvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axil ARREADY" *)
output wire axil_arready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axil RDATA" *)
output wire [31 : 0] axil_rdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axil RRESP" *)
output wire [1 : 0] axil_rresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axil RVALID" *)
output wire axil_rvalid;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME axil, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 250000000.0, ID_WIDTH 0, ADDR_WIDTH 12, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.000, CLK_DOMAIN pfm_dynamic_slice_clk, NUM_READ_THREADS 1, NUM_WRITE_THRE\
ADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axil RREADY" *)
input wire axil_rready;
(* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 icsb icsb_af" *)
output wire [0 : 0] icsb_af;
(* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 icsb icsb_vld" *)
input wire icsb_vld;
(* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 icsb icsb_chan" *)
input wire [0 : 0] icsb_chan;
(* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 icsb icsb_err" *)
input wire [1 : 0] icsb_err;
(* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 icsb icsb_eop_mty" *)
input wire [6 : 0] icsb_eop_mty;
(* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 icsb icsb_eop" *)
input wire icsb_eop;
(* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 icsb icsb_sop" *)
input wire icsb_sop;
(* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 icsb icsb_data" *)
input wire [1023 : 0] icsb_data;
(* X_INTERFACE_INFO = "xilinx:interface:dcm:1.0 dcm dcm_af" *)
input wire dcm_af;
(* X_INTERFACE_INFO = "xilinx:interface:dcm:1.0 dcm dcm_vld" *)
output wire dcm_vld;
(* X_INTERFACE_INFO = "xilinx:interface:dcm:1.0 dcm dcm_mtype" *)
output wire [3 : 0] dcm_mtype;
(* X_INTERFACE_INFO = "xilinx:interface:dcm:1.0 dcm dcm_meop" *)
output wire dcm_meop;
(* X_INTERFACE_INFO = "xilinx:interface:dcm:1.0 dcm dcm_msop" *)
output wire dcm_msop;
(* X_INTERFACE_INFO = "xilinx:interface:dcm:1.0 dcm dcm_mdata" *)
output wire [15 : 0] dcm_mdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 kernel0 TREADY" *)
input wire kernel0_tready;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 kernel0 TVALID" *)
output wire kernel0_tvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 kernel0 TDATA" *)
output wire [511 : 0] kernel0_tdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 kernel0 TKEEP" *)
output wire [63 : 0] kernel0_tkeep;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME kernel0, TDATA_NUM_BYTES 64, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 250000000, PHASE 0.000, CLK_DOMAIN pfm_dynamic_clkwiz_kernel_clk_out1, LAYERED_METADATA undef, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 kernel0 TLAST" *)
output wire kernel0_tlast;

  softhub_egress #(
    .C_EN(1'B1),
    .C_REG_IO(1'B1),
    .C_MSG_NUM_WORD(2),
    .C_NUM_PORTS(1),
    .C_NUM_CHAN_PER_PORT(1),
    .C_FIFO_DEPTH(256),
    .C_AXIL_ADDR_W(12),
    .C_AXIL_DATA_W(32),
    .C_KERNEL_DATA_W(512),
    .C_SLICE_DATA_W(1024),
    .C_CREDIT_UNITS(1024),
    .C_NUM_PIPELINE(8)
  ) inst (
    .clk_plugin(clk_plugin),
    .rst_plugin_n(rst_plugin_n),
    .clk_slice(clk_slice),
    .rst_slice_n(rst_slice_n),
    .axil_aclk(axil_aclk),
    .axil_aresetn(axil_aresetn),
    .axil_awaddr(axil_awaddr),
    .axil_awprot(axil_awprot),
    .axil_awvalid(axil_awvalid),
    .axil_awready(axil_awready),
    .axil_wdata(axil_wdata),
    .axil_wstrb(axil_wstrb),
    .axil_wvalid(axil_wvalid),
    .axil_wready(axil_wready),
    .axil_bresp(axil_bresp),
    .axil_bvalid(axil_bvalid),
    .axil_bready(axil_bready),
    .axil_araddr(axil_araddr),
    .axil_arprot(axil_arprot),
    .axil_arvalid(axil_arvalid),
    .axil_arready(axil_arready),
    .axil_rdata(axil_rdata),
    .axil_rresp(axil_rresp),
    .axil_rvalid(axil_rvalid),
    .axil_rready(axil_rready),
    .icsb_af(icsb_af),
    .icsb_vld(icsb_vld),
    .icsb_chan(icsb_chan),
    .icsb_err(icsb_err),
    .icsb_eop_mty(icsb_eop_mty),
    .icsb_eop(icsb_eop),
    .icsb_sop(icsb_sop),
    .icsb_data(icsb_data),
    .dcm_af(dcm_af),
    .dcm_vld(dcm_vld),
    .dcm_mtype(dcm_mtype),
    .dcm_meop(dcm_meop),
    .dcm_msop(dcm_msop),
    .dcm_mdata(dcm_mdata),
    .kernel0_tready(kernel0_tready),
    .kernel0_tvalid(kernel0_tvalid),
    .kernel0_tdata(kernel0_tdata),
    .kernel0_tkeep(kernel0_tkeep),
    .kernel0_tlast(kernel0_tlast)
  );
endmodule
