//Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2021.1 (lin64) Build 3247384 Thu Jun 10 19:36:07 MDT 2021
//Date        : Wed Jan 18 02:54:44 2023
//Host        : escad-smartnic-000 running 64-bit Ubuntu 20.04.5 LTS
//Command     : generate_target pfm_dynamic.bd
//Design      : pfm_dynamic
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module m00_couplers_imp_39WDH8
   (M_ACLK,
    M_ARESETN,
    M_AXI_araddr,
    M_AXI_arprot,
    M_AXI_arready,
    M_AXI_arvalid,
    M_AXI_awaddr,
    M_AXI_awprot,
    M_AXI_awready,
    M_AXI_awvalid,
    M_AXI_bready,
    M_AXI_bresp,
    M_AXI_bvalid,
    M_AXI_rdata,
    M_AXI_rready,
    M_AXI_rresp,
    M_AXI_rvalid,
    M_AXI_wdata,
    M_AXI_wready,
    M_AXI_wstrb,
    M_AXI_wvalid,
    S_ACLK,
    S_ARESETN,
    S_AXI_araddr,
    S_AXI_arprot,
    S_AXI_arready,
    S_AXI_arvalid,
    S_AXI_awaddr,
    S_AXI_awprot,
    S_AXI_awready,
    S_AXI_awvalid,
    S_AXI_bready,
    S_AXI_bresp,
    S_AXI_bvalid,
    S_AXI_rdata,
    S_AXI_rready,
    S_AXI_rresp,
    S_AXI_rvalid,
    S_AXI_wdata,
    S_AXI_wready,
    S_AXI_wstrb,
    S_AXI_wvalid);
  input M_ACLK;
  input M_ARESETN;
  output [11:0]M_AXI_araddr;
  output [2:0]M_AXI_arprot;
  input M_AXI_arready;
  output M_AXI_arvalid;
  output [11:0]M_AXI_awaddr;
  output [2:0]M_AXI_awprot;
  input M_AXI_awready;
  output M_AXI_awvalid;
  output M_AXI_bready;
  input [1:0]M_AXI_bresp;
  input M_AXI_bvalid;
  input [31:0]M_AXI_rdata;
  output M_AXI_rready;
  input [1:0]M_AXI_rresp;
  input M_AXI_rvalid;
  output [31:0]M_AXI_wdata;
  input M_AXI_wready;
  output [3:0]M_AXI_wstrb;
  output M_AXI_wvalid;
  input S_ACLK;
  input S_ARESETN;
  input [31:0]S_AXI_araddr;
  input [2:0]S_AXI_arprot;
  output S_AXI_arready;
  input S_AXI_arvalid;
  input [31:0]S_AXI_awaddr;
  input [2:0]S_AXI_awprot;
  output S_AXI_awready;
  input S_AXI_awvalid;
  input S_AXI_bready;
  output [1:0]S_AXI_bresp;
  output S_AXI_bvalid;
  output [31:0]S_AXI_rdata;
  input S_AXI_rready;
  output [1:0]S_AXI_rresp;
  output S_AXI_rvalid;
  input [31:0]S_AXI_wdata;
  output S_AXI_wready;
  input [3:0]S_AXI_wstrb;
  input S_AXI_wvalid;

  wire M_ACLK_1;
  wire M_ARESETN_1;
  wire S_ACLK_1;
  wire S_ARESETN_1;
  wire [11:0]auto_cc_to_m00_couplers_ARADDR;
  wire [2:0]auto_cc_to_m00_couplers_ARPROT;
  wire auto_cc_to_m00_couplers_ARREADY;
  wire auto_cc_to_m00_couplers_ARVALID;
  wire [11:0]auto_cc_to_m00_couplers_AWADDR;
  wire [2:0]auto_cc_to_m00_couplers_AWPROT;
  wire auto_cc_to_m00_couplers_AWREADY;
  wire auto_cc_to_m00_couplers_AWVALID;
  wire auto_cc_to_m00_couplers_BREADY;
  wire [1:0]auto_cc_to_m00_couplers_BRESP;
  wire auto_cc_to_m00_couplers_BVALID;
  wire [31:0]auto_cc_to_m00_couplers_RDATA;
  wire auto_cc_to_m00_couplers_RREADY;
  wire [1:0]auto_cc_to_m00_couplers_RRESP;
  wire auto_cc_to_m00_couplers_RVALID;
  wire [31:0]auto_cc_to_m00_couplers_WDATA;
  wire auto_cc_to_m00_couplers_WREADY;
  wire [3:0]auto_cc_to_m00_couplers_WSTRB;
  wire auto_cc_to_m00_couplers_WVALID;
  wire [31:0]m00_couplers_to_auto_cc_ARADDR;
  wire [2:0]m00_couplers_to_auto_cc_ARPROT;
  wire m00_couplers_to_auto_cc_ARREADY;
  wire m00_couplers_to_auto_cc_ARVALID;
  wire [31:0]m00_couplers_to_auto_cc_AWADDR;
  wire [2:0]m00_couplers_to_auto_cc_AWPROT;
  wire m00_couplers_to_auto_cc_AWREADY;
  wire m00_couplers_to_auto_cc_AWVALID;
  wire m00_couplers_to_auto_cc_BREADY;
  wire [1:0]m00_couplers_to_auto_cc_BRESP;
  wire m00_couplers_to_auto_cc_BVALID;
  wire [31:0]m00_couplers_to_auto_cc_RDATA;
  wire m00_couplers_to_auto_cc_RREADY;
  wire [1:0]m00_couplers_to_auto_cc_RRESP;
  wire m00_couplers_to_auto_cc_RVALID;
  wire [31:0]m00_couplers_to_auto_cc_WDATA;
  wire m00_couplers_to_auto_cc_WREADY;
  wire [3:0]m00_couplers_to_auto_cc_WSTRB;
  wire m00_couplers_to_auto_cc_WVALID;

  assign M_ACLK_1 = M_ACLK;
  assign M_ARESETN_1 = M_ARESETN;
  assign M_AXI_araddr[11:0] = auto_cc_to_m00_couplers_ARADDR;
  assign M_AXI_arprot[2:0] = auto_cc_to_m00_couplers_ARPROT;
  assign M_AXI_arvalid = auto_cc_to_m00_couplers_ARVALID;
  assign M_AXI_awaddr[11:0] = auto_cc_to_m00_couplers_AWADDR;
  assign M_AXI_awprot[2:0] = auto_cc_to_m00_couplers_AWPROT;
  assign M_AXI_awvalid = auto_cc_to_m00_couplers_AWVALID;
  assign M_AXI_bready = auto_cc_to_m00_couplers_BREADY;
  assign M_AXI_rready = auto_cc_to_m00_couplers_RREADY;
  assign M_AXI_wdata[31:0] = auto_cc_to_m00_couplers_WDATA;
  assign M_AXI_wstrb[3:0] = auto_cc_to_m00_couplers_WSTRB;
  assign M_AXI_wvalid = auto_cc_to_m00_couplers_WVALID;
  assign S_ACLK_1 = S_ACLK;
  assign S_ARESETN_1 = S_ARESETN;
  assign S_AXI_arready = m00_couplers_to_auto_cc_ARREADY;
  assign S_AXI_awready = m00_couplers_to_auto_cc_AWREADY;
  assign S_AXI_bresp[1:0] = m00_couplers_to_auto_cc_BRESP;
  assign S_AXI_bvalid = m00_couplers_to_auto_cc_BVALID;
  assign S_AXI_rdata[31:0] = m00_couplers_to_auto_cc_RDATA;
  assign S_AXI_rresp[1:0] = m00_couplers_to_auto_cc_RRESP;
  assign S_AXI_rvalid = m00_couplers_to_auto_cc_RVALID;
  assign S_AXI_wready = m00_couplers_to_auto_cc_WREADY;
  assign auto_cc_to_m00_couplers_ARREADY = M_AXI_arready;
  assign auto_cc_to_m00_couplers_AWREADY = M_AXI_awready;
  assign auto_cc_to_m00_couplers_BRESP = M_AXI_bresp[1:0];
  assign auto_cc_to_m00_couplers_BVALID = M_AXI_bvalid;
  assign auto_cc_to_m00_couplers_RDATA = M_AXI_rdata[31:0];
  assign auto_cc_to_m00_couplers_RRESP = M_AXI_rresp[1:0];
  assign auto_cc_to_m00_couplers_RVALID = M_AXI_rvalid;
  assign auto_cc_to_m00_couplers_WREADY = M_AXI_wready;
  assign m00_couplers_to_auto_cc_ARADDR = S_AXI_araddr[31:0];
  assign m00_couplers_to_auto_cc_ARPROT = S_AXI_arprot[2:0];
  assign m00_couplers_to_auto_cc_ARVALID = S_AXI_arvalid;
  assign m00_couplers_to_auto_cc_AWADDR = S_AXI_awaddr[31:0];
  assign m00_couplers_to_auto_cc_AWPROT = S_AXI_awprot[2:0];
  assign m00_couplers_to_auto_cc_AWVALID = S_AXI_awvalid;
  assign m00_couplers_to_auto_cc_BREADY = S_AXI_bready;
  assign m00_couplers_to_auto_cc_RREADY = S_AXI_rready;
  assign m00_couplers_to_auto_cc_WDATA = S_AXI_wdata[31:0];
  assign m00_couplers_to_auto_cc_WSTRB = S_AXI_wstrb[3:0];
  assign m00_couplers_to_auto_cc_WVALID = S_AXI_wvalid;
  pfm_dynamic_auto_cc_3 auto_cc
       (.m_axi_aclk(M_ACLK_1),
        .m_axi_araddr(auto_cc_to_m00_couplers_ARADDR),
        .m_axi_aresetn(M_ARESETN_1),
        .m_axi_arprot(auto_cc_to_m00_couplers_ARPROT),
        .m_axi_arready(auto_cc_to_m00_couplers_ARREADY),
        .m_axi_arvalid(auto_cc_to_m00_couplers_ARVALID),
        .m_axi_awaddr(auto_cc_to_m00_couplers_AWADDR),
        .m_axi_awprot(auto_cc_to_m00_couplers_AWPROT),
        .m_axi_awready(auto_cc_to_m00_couplers_AWREADY),
        .m_axi_awvalid(auto_cc_to_m00_couplers_AWVALID),
        .m_axi_bready(auto_cc_to_m00_couplers_BREADY),
        .m_axi_bresp(auto_cc_to_m00_couplers_BRESP),
        .m_axi_bvalid(auto_cc_to_m00_couplers_BVALID),
        .m_axi_rdata(auto_cc_to_m00_couplers_RDATA),
        .m_axi_rready(auto_cc_to_m00_couplers_RREADY),
        .m_axi_rresp(auto_cc_to_m00_couplers_RRESP),
        .m_axi_rvalid(auto_cc_to_m00_couplers_RVALID),
        .m_axi_wdata(auto_cc_to_m00_couplers_WDATA),
        .m_axi_wready(auto_cc_to_m00_couplers_WREADY),
        .m_axi_wstrb(auto_cc_to_m00_couplers_WSTRB),
        .m_axi_wvalid(auto_cc_to_m00_couplers_WVALID),
        .s_axi_aclk(S_ACLK_1),
        .s_axi_araddr(m00_couplers_to_auto_cc_ARADDR[11:0]),
        .s_axi_aresetn(S_ARESETN_1),
        .s_axi_arprot(m00_couplers_to_auto_cc_ARPROT),
        .s_axi_arready(m00_couplers_to_auto_cc_ARREADY),
        .s_axi_arvalid(m00_couplers_to_auto_cc_ARVALID),
        .s_axi_awaddr(m00_couplers_to_auto_cc_AWADDR[11:0]),
        .s_axi_awprot(m00_couplers_to_auto_cc_AWPROT),
        .s_axi_awready(m00_couplers_to_auto_cc_AWREADY),
        .s_axi_awvalid(m00_couplers_to_auto_cc_AWVALID),
        .s_axi_bready(m00_couplers_to_auto_cc_BREADY),
        .s_axi_bresp(m00_couplers_to_auto_cc_BRESP),
        .s_axi_bvalid(m00_couplers_to_auto_cc_BVALID),
        .s_axi_rdata(m00_couplers_to_auto_cc_RDATA),
        .s_axi_rready(m00_couplers_to_auto_cc_RREADY),
        .s_axi_rresp(m00_couplers_to_auto_cc_RRESP),
        .s_axi_rvalid(m00_couplers_to_auto_cc_RVALID),
        .s_axi_wdata(m00_couplers_to_auto_cc_WDATA),
        .s_axi_wready(m00_couplers_to_auto_cc_WREADY),
        .s_axi_wstrb(m00_couplers_to_auto_cc_WSTRB),
        .s_axi_wvalid(m00_couplers_to_auto_cc_WVALID));
endmodule

module m00_couplers_imp_R2G0XH
   (M_ACLK,
    M_ARESETN,
    M_AXI_araddr,
    M_AXI_arprot,
    M_AXI_arready,
    M_AXI_arvalid,
    M_AXI_awaddr,
    M_AXI_awprot,
    M_AXI_awready,
    M_AXI_awvalid,
    M_AXI_bready,
    M_AXI_bresp,
    M_AXI_bvalid,
    M_AXI_rdata,
    M_AXI_rready,
    M_AXI_rresp,
    M_AXI_rvalid,
    M_AXI_wdata,
    M_AXI_wready,
    M_AXI_wstrb,
    M_AXI_wvalid,
    S_ACLK,
    S_ARESETN,
    S_AXI_araddr,
    S_AXI_arprot,
    S_AXI_arready,
    S_AXI_arvalid,
    S_AXI_awaddr,
    S_AXI_awprot,
    S_AXI_awready,
    S_AXI_awvalid,
    S_AXI_bready,
    S_AXI_bresp,
    S_AXI_bvalid,
    S_AXI_rdata,
    S_AXI_rready,
    S_AXI_rresp,
    S_AXI_rvalid,
    S_AXI_wdata,
    S_AXI_wready,
    S_AXI_wstrb,
    S_AXI_wvalid);
  input M_ACLK;
  input M_ARESETN;
  output [31:0]M_AXI_araddr;
  output [2:0]M_AXI_arprot;
  input M_AXI_arready;
  output M_AXI_arvalid;
  output [31:0]M_AXI_awaddr;
  output [2:0]M_AXI_awprot;
  input M_AXI_awready;
  output M_AXI_awvalid;
  output M_AXI_bready;
  input [1:0]M_AXI_bresp;
  input M_AXI_bvalid;
  input [31:0]M_AXI_rdata;
  output M_AXI_rready;
  input [1:0]M_AXI_rresp;
  input M_AXI_rvalid;
  output [31:0]M_AXI_wdata;
  input M_AXI_wready;
  output [3:0]M_AXI_wstrb;
  output M_AXI_wvalid;
  input S_ACLK;
  input S_ARESETN;
  input [31:0]S_AXI_araddr;
  input [2:0]S_AXI_arprot;
  output S_AXI_arready;
  input S_AXI_arvalid;
  input [31:0]S_AXI_awaddr;
  input [2:0]S_AXI_awprot;
  output S_AXI_awready;
  input S_AXI_awvalid;
  input S_AXI_bready;
  output [1:0]S_AXI_bresp;
  output S_AXI_bvalid;
  output [31:0]S_AXI_rdata;
  input S_AXI_rready;
  output [1:0]S_AXI_rresp;
  output S_AXI_rvalid;
  input [31:0]S_AXI_wdata;
  output S_AXI_wready;
  input [3:0]S_AXI_wstrb;
  input S_AXI_wvalid;

  wire M_ACLK_1;
  wire M_ARESETN_1;
  wire S_ACLK_1;
  wire S_ARESETN_1;
  wire [31:0]auto_cc_to_m00_couplers_ARADDR;
  wire [2:0]auto_cc_to_m00_couplers_ARPROT;
  wire auto_cc_to_m00_couplers_ARREADY;
  wire auto_cc_to_m00_couplers_ARVALID;
  wire [31:0]auto_cc_to_m00_couplers_AWADDR;
  wire [2:0]auto_cc_to_m00_couplers_AWPROT;
  wire auto_cc_to_m00_couplers_AWREADY;
  wire auto_cc_to_m00_couplers_AWVALID;
  wire auto_cc_to_m00_couplers_BREADY;
  wire [1:0]auto_cc_to_m00_couplers_BRESP;
  wire auto_cc_to_m00_couplers_BVALID;
  wire [31:0]auto_cc_to_m00_couplers_RDATA;
  wire auto_cc_to_m00_couplers_RREADY;
  wire [1:0]auto_cc_to_m00_couplers_RRESP;
  wire auto_cc_to_m00_couplers_RVALID;
  wire [31:0]auto_cc_to_m00_couplers_WDATA;
  wire auto_cc_to_m00_couplers_WREADY;
  wire [3:0]auto_cc_to_m00_couplers_WSTRB;
  wire auto_cc_to_m00_couplers_WVALID;
  wire [31:0]m00_couplers_to_auto_cc_ARADDR;
  wire [2:0]m00_couplers_to_auto_cc_ARPROT;
  wire m00_couplers_to_auto_cc_ARREADY;
  wire m00_couplers_to_auto_cc_ARVALID;
  wire [31:0]m00_couplers_to_auto_cc_AWADDR;
  wire [2:0]m00_couplers_to_auto_cc_AWPROT;
  wire m00_couplers_to_auto_cc_AWREADY;
  wire m00_couplers_to_auto_cc_AWVALID;
  wire m00_couplers_to_auto_cc_BREADY;
  wire [1:0]m00_couplers_to_auto_cc_BRESP;
  wire m00_couplers_to_auto_cc_BVALID;
  wire [31:0]m00_couplers_to_auto_cc_RDATA;
  wire m00_couplers_to_auto_cc_RREADY;
  wire [1:0]m00_couplers_to_auto_cc_RRESP;
  wire m00_couplers_to_auto_cc_RVALID;
  wire [31:0]m00_couplers_to_auto_cc_WDATA;
  wire m00_couplers_to_auto_cc_WREADY;
  wire [3:0]m00_couplers_to_auto_cc_WSTRB;
  wire m00_couplers_to_auto_cc_WVALID;

  assign M_ACLK_1 = M_ACLK;
  assign M_ARESETN_1 = M_ARESETN;
  assign M_AXI_araddr[31:0] = auto_cc_to_m00_couplers_ARADDR;
  assign M_AXI_arprot[2:0] = auto_cc_to_m00_couplers_ARPROT;
  assign M_AXI_arvalid = auto_cc_to_m00_couplers_ARVALID;
  assign M_AXI_awaddr[31:0] = auto_cc_to_m00_couplers_AWADDR;
  assign M_AXI_awprot[2:0] = auto_cc_to_m00_couplers_AWPROT;
  assign M_AXI_awvalid = auto_cc_to_m00_couplers_AWVALID;
  assign M_AXI_bready = auto_cc_to_m00_couplers_BREADY;
  assign M_AXI_rready = auto_cc_to_m00_couplers_RREADY;
  assign M_AXI_wdata[31:0] = auto_cc_to_m00_couplers_WDATA;
  assign M_AXI_wstrb[3:0] = auto_cc_to_m00_couplers_WSTRB;
  assign M_AXI_wvalid = auto_cc_to_m00_couplers_WVALID;
  assign S_ACLK_1 = S_ACLK;
  assign S_ARESETN_1 = S_ARESETN;
  assign S_AXI_arready = m00_couplers_to_auto_cc_ARREADY;
  assign S_AXI_awready = m00_couplers_to_auto_cc_AWREADY;
  assign S_AXI_bresp[1:0] = m00_couplers_to_auto_cc_BRESP;
  assign S_AXI_bvalid = m00_couplers_to_auto_cc_BVALID;
  assign S_AXI_rdata[31:0] = m00_couplers_to_auto_cc_RDATA;
  assign S_AXI_rresp[1:0] = m00_couplers_to_auto_cc_RRESP;
  assign S_AXI_rvalid = m00_couplers_to_auto_cc_RVALID;
  assign S_AXI_wready = m00_couplers_to_auto_cc_WREADY;
  assign auto_cc_to_m00_couplers_ARREADY = M_AXI_arready;
  assign auto_cc_to_m00_couplers_AWREADY = M_AXI_awready;
  assign auto_cc_to_m00_couplers_BRESP = M_AXI_bresp[1:0];
  assign auto_cc_to_m00_couplers_BVALID = M_AXI_bvalid;
  assign auto_cc_to_m00_couplers_RDATA = M_AXI_rdata[31:0];
  assign auto_cc_to_m00_couplers_RRESP = M_AXI_rresp[1:0];
  assign auto_cc_to_m00_couplers_RVALID = M_AXI_rvalid;
  assign auto_cc_to_m00_couplers_WREADY = M_AXI_wready;
  assign m00_couplers_to_auto_cc_ARADDR = S_AXI_araddr[31:0];
  assign m00_couplers_to_auto_cc_ARPROT = S_AXI_arprot[2:0];
  assign m00_couplers_to_auto_cc_ARVALID = S_AXI_arvalid;
  assign m00_couplers_to_auto_cc_AWADDR = S_AXI_awaddr[31:0];
  assign m00_couplers_to_auto_cc_AWPROT = S_AXI_awprot[2:0];
  assign m00_couplers_to_auto_cc_AWVALID = S_AXI_awvalid;
  assign m00_couplers_to_auto_cc_BREADY = S_AXI_bready;
  assign m00_couplers_to_auto_cc_RREADY = S_AXI_rready;
  assign m00_couplers_to_auto_cc_WDATA = S_AXI_wdata[31:0];
  assign m00_couplers_to_auto_cc_WSTRB = S_AXI_wstrb[3:0];
  assign m00_couplers_to_auto_cc_WVALID = S_AXI_wvalid;
  pfm_dynamic_auto_cc_0 auto_cc
       (.m_axi_aclk(M_ACLK_1),
        .m_axi_araddr(auto_cc_to_m00_couplers_ARADDR),
        .m_axi_aresetn(M_ARESETN_1),
        .m_axi_arprot(auto_cc_to_m00_couplers_ARPROT),
        .m_axi_arready(auto_cc_to_m00_couplers_ARREADY),
        .m_axi_arvalid(auto_cc_to_m00_couplers_ARVALID),
        .m_axi_awaddr(auto_cc_to_m00_couplers_AWADDR),
        .m_axi_awprot(auto_cc_to_m00_couplers_AWPROT),
        .m_axi_awready(auto_cc_to_m00_couplers_AWREADY),
        .m_axi_awvalid(auto_cc_to_m00_couplers_AWVALID),
        .m_axi_bready(auto_cc_to_m00_couplers_BREADY),
        .m_axi_bresp(auto_cc_to_m00_couplers_BRESP),
        .m_axi_bvalid(auto_cc_to_m00_couplers_BVALID),
        .m_axi_rdata(auto_cc_to_m00_couplers_RDATA),
        .m_axi_rready(auto_cc_to_m00_couplers_RREADY),
        .m_axi_rresp(auto_cc_to_m00_couplers_RRESP),
        .m_axi_rvalid(auto_cc_to_m00_couplers_RVALID),
        .m_axi_wdata(auto_cc_to_m00_couplers_WDATA),
        .m_axi_wready(auto_cc_to_m00_couplers_WREADY),
        .m_axi_wstrb(auto_cc_to_m00_couplers_WSTRB),
        .m_axi_wvalid(auto_cc_to_m00_couplers_WVALID),
        .s_axi_aclk(S_ACLK_1),
        .s_axi_araddr(m00_couplers_to_auto_cc_ARADDR),
        .s_axi_aresetn(S_ARESETN_1),
        .s_axi_arprot(m00_couplers_to_auto_cc_ARPROT),
        .s_axi_arready(m00_couplers_to_auto_cc_ARREADY),
        .s_axi_arvalid(m00_couplers_to_auto_cc_ARVALID),
        .s_axi_awaddr(m00_couplers_to_auto_cc_AWADDR),
        .s_axi_awprot(m00_couplers_to_auto_cc_AWPROT),
        .s_axi_awready(m00_couplers_to_auto_cc_AWREADY),
        .s_axi_awvalid(m00_couplers_to_auto_cc_AWVALID),
        .s_axi_bready(m00_couplers_to_auto_cc_BREADY),
        .s_axi_bresp(m00_couplers_to_auto_cc_BRESP),
        .s_axi_bvalid(m00_couplers_to_auto_cc_BVALID),
        .s_axi_rdata(m00_couplers_to_auto_cc_RDATA),
        .s_axi_rready(m00_couplers_to_auto_cc_RREADY),
        .s_axi_rresp(m00_couplers_to_auto_cc_RRESP),
        .s_axi_rvalid(m00_couplers_to_auto_cc_RVALID),
        .s_axi_wdata(m00_couplers_to_auto_cc_WDATA),
        .s_axi_wready(m00_couplers_to_auto_cc_WREADY),
        .s_axi_wstrb(m00_couplers_to_auto_cc_WSTRB),
        .s_axi_wvalid(m00_couplers_to_auto_cc_WVALID));
endmodule

module m01_couplers_imp_1538EJM
   (M_ACLK,
    M_ARESETN,
    M_AXI_araddr,
    M_AXI_arprot,
    M_AXI_arready,
    M_AXI_arvalid,
    M_AXI_awaddr,
    M_AXI_awprot,
    M_AXI_awready,
    M_AXI_awvalid,
    M_AXI_bready,
    M_AXI_bresp,
    M_AXI_bvalid,
    M_AXI_rdata,
    M_AXI_rready,
    M_AXI_rresp,
    M_AXI_rvalid,
    M_AXI_wdata,
    M_AXI_wready,
    M_AXI_wstrb,
    M_AXI_wvalid,
    S_ACLK,
    S_ARESETN,
    S_AXI_araddr,
    S_AXI_arprot,
    S_AXI_arready,
    S_AXI_arvalid,
    S_AXI_awaddr,
    S_AXI_awprot,
    S_AXI_awready,
    S_AXI_awvalid,
    S_AXI_bready,
    S_AXI_bresp,
    S_AXI_bvalid,
    S_AXI_rdata,
    S_AXI_rready,
    S_AXI_rresp,
    S_AXI_rvalid,
    S_AXI_wdata,
    S_AXI_wready,
    S_AXI_wstrb,
    S_AXI_wvalid);
  input M_ACLK;
  input M_ARESETN;
  output [11:0]M_AXI_araddr;
  output [2:0]M_AXI_arprot;
  input M_AXI_arready;
  output M_AXI_arvalid;
  output [11:0]M_AXI_awaddr;
  output [2:0]M_AXI_awprot;
  input M_AXI_awready;
  output M_AXI_awvalid;
  output M_AXI_bready;
  input [1:0]M_AXI_bresp;
  input M_AXI_bvalid;
  input [31:0]M_AXI_rdata;
  output M_AXI_rready;
  input [1:0]M_AXI_rresp;
  input M_AXI_rvalid;
  output [31:0]M_AXI_wdata;
  input M_AXI_wready;
  output [3:0]M_AXI_wstrb;
  output M_AXI_wvalid;
  input S_ACLK;
  input S_ARESETN;
  input [31:0]S_AXI_araddr;
  input [2:0]S_AXI_arprot;
  output S_AXI_arready;
  input S_AXI_arvalid;
  input [31:0]S_AXI_awaddr;
  input [2:0]S_AXI_awprot;
  output S_AXI_awready;
  input S_AXI_awvalid;
  input S_AXI_bready;
  output [1:0]S_AXI_bresp;
  output S_AXI_bvalid;
  output [31:0]S_AXI_rdata;
  input S_AXI_rready;
  output [1:0]S_AXI_rresp;
  output S_AXI_rvalid;
  input [31:0]S_AXI_wdata;
  output S_AXI_wready;
  input [3:0]S_AXI_wstrb;
  input S_AXI_wvalid;

  wire M_ACLK_1;
  wire M_ARESETN_1;
  wire S_ACLK_1;
  wire S_ARESETN_1;
  wire [11:0]auto_cc_to_m01_couplers_ARADDR;
  wire [2:0]auto_cc_to_m01_couplers_ARPROT;
  wire auto_cc_to_m01_couplers_ARREADY;
  wire auto_cc_to_m01_couplers_ARVALID;
  wire [11:0]auto_cc_to_m01_couplers_AWADDR;
  wire [2:0]auto_cc_to_m01_couplers_AWPROT;
  wire auto_cc_to_m01_couplers_AWREADY;
  wire auto_cc_to_m01_couplers_AWVALID;
  wire auto_cc_to_m01_couplers_BREADY;
  wire [1:0]auto_cc_to_m01_couplers_BRESP;
  wire auto_cc_to_m01_couplers_BVALID;
  wire [31:0]auto_cc_to_m01_couplers_RDATA;
  wire auto_cc_to_m01_couplers_RREADY;
  wire [1:0]auto_cc_to_m01_couplers_RRESP;
  wire auto_cc_to_m01_couplers_RVALID;
  wire [31:0]auto_cc_to_m01_couplers_WDATA;
  wire auto_cc_to_m01_couplers_WREADY;
  wire [3:0]auto_cc_to_m01_couplers_WSTRB;
  wire auto_cc_to_m01_couplers_WVALID;
  wire [31:0]m01_couplers_to_auto_cc_ARADDR;
  wire [2:0]m01_couplers_to_auto_cc_ARPROT;
  wire m01_couplers_to_auto_cc_ARREADY;
  wire m01_couplers_to_auto_cc_ARVALID;
  wire [31:0]m01_couplers_to_auto_cc_AWADDR;
  wire [2:0]m01_couplers_to_auto_cc_AWPROT;
  wire m01_couplers_to_auto_cc_AWREADY;
  wire m01_couplers_to_auto_cc_AWVALID;
  wire m01_couplers_to_auto_cc_BREADY;
  wire [1:0]m01_couplers_to_auto_cc_BRESP;
  wire m01_couplers_to_auto_cc_BVALID;
  wire [31:0]m01_couplers_to_auto_cc_RDATA;
  wire m01_couplers_to_auto_cc_RREADY;
  wire [1:0]m01_couplers_to_auto_cc_RRESP;
  wire m01_couplers_to_auto_cc_RVALID;
  wire [31:0]m01_couplers_to_auto_cc_WDATA;
  wire m01_couplers_to_auto_cc_WREADY;
  wire [3:0]m01_couplers_to_auto_cc_WSTRB;
  wire m01_couplers_to_auto_cc_WVALID;

  assign M_ACLK_1 = M_ACLK;
  assign M_ARESETN_1 = M_ARESETN;
  assign M_AXI_araddr[11:0] = auto_cc_to_m01_couplers_ARADDR;
  assign M_AXI_arprot[2:0] = auto_cc_to_m01_couplers_ARPROT;
  assign M_AXI_arvalid = auto_cc_to_m01_couplers_ARVALID;
  assign M_AXI_awaddr[11:0] = auto_cc_to_m01_couplers_AWADDR;
  assign M_AXI_awprot[2:0] = auto_cc_to_m01_couplers_AWPROT;
  assign M_AXI_awvalid = auto_cc_to_m01_couplers_AWVALID;
  assign M_AXI_bready = auto_cc_to_m01_couplers_BREADY;
  assign M_AXI_rready = auto_cc_to_m01_couplers_RREADY;
  assign M_AXI_wdata[31:0] = auto_cc_to_m01_couplers_WDATA;
  assign M_AXI_wstrb[3:0] = auto_cc_to_m01_couplers_WSTRB;
  assign M_AXI_wvalid = auto_cc_to_m01_couplers_WVALID;
  assign S_ACLK_1 = S_ACLK;
  assign S_ARESETN_1 = S_ARESETN;
  assign S_AXI_arready = m01_couplers_to_auto_cc_ARREADY;
  assign S_AXI_awready = m01_couplers_to_auto_cc_AWREADY;
  assign S_AXI_bresp[1:0] = m01_couplers_to_auto_cc_BRESP;
  assign S_AXI_bvalid = m01_couplers_to_auto_cc_BVALID;
  assign S_AXI_rdata[31:0] = m01_couplers_to_auto_cc_RDATA;
  assign S_AXI_rresp[1:0] = m01_couplers_to_auto_cc_RRESP;
  assign S_AXI_rvalid = m01_couplers_to_auto_cc_RVALID;
  assign S_AXI_wready = m01_couplers_to_auto_cc_WREADY;
  assign auto_cc_to_m01_couplers_ARREADY = M_AXI_arready;
  assign auto_cc_to_m01_couplers_AWREADY = M_AXI_awready;
  assign auto_cc_to_m01_couplers_BRESP = M_AXI_bresp[1:0];
  assign auto_cc_to_m01_couplers_BVALID = M_AXI_bvalid;
  assign auto_cc_to_m01_couplers_RDATA = M_AXI_rdata[31:0];
  assign auto_cc_to_m01_couplers_RRESP = M_AXI_rresp[1:0];
  assign auto_cc_to_m01_couplers_RVALID = M_AXI_rvalid;
  assign auto_cc_to_m01_couplers_WREADY = M_AXI_wready;
  assign m01_couplers_to_auto_cc_ARADDR = S_AXI_araddr[31:0];
  assign m01_couplers_to_auto_cc_ARPROT = S_AXI_arprot[2:0];
  assign m01_couplers_to_auto_cc_ARVALID = S_AXI_arvalid;
  assign m01_couplers_to_auto_cc_AWADDR = S_AXI_awaddr[31:0];
  assign m01_couplers_to_auto_cc_AWPROT = S_AXI_awprot[2:0];
  assign m01_couplers_to_auto_cc_AWVALID = S_AXI_awvalid;
  assign m01_couplers_to_auto_cc_BREADY = S_AXI_bready;
  assign m01_couplers_to_auto_cc_RREADY = S_AXI_rready;
  assign m01_couplers_to_auto_cc_WDATA = S_AXI_wdata[31:0];
  assign m01_couplers_to_auto_cc_WSTRB = S_AXI_wstrb[3:0];
  assign m01_couplers_to_auto_cc_WVALID = S_AXI_wvalid;
  pfm_dynamic_auto_cc_4 auto_cc
       (.m_axi_aclk(M_ACLK_1),
        .m_axi_araddr(auto_cc_to_m01_couplers_ARADDR),
        .m_axi_aresetn(M_ARESETN_1),
        .m_axi_arprot(auto_cc_to_m01_couplers_ARPROT),
        .m_axi_arready(auto_cc_to_m01_couplers_ARREADY),
        .m_axi_arvalid(auto_cc_to_m01_couplers_ARVALID),
        .m_axi_awaddr(auto_cc_to_m01_couplers_AWADDR),
        .m_axi_awprot(auto_cc_to_m01_couplers_AWPROT),
        .m_axi_awready(auto_cc_to_m01_couplers_AWREADY),
        .m_axi_awvalid(auto_cc_to_m01_couplers_AWVALID),
        .m_axi_bready(auto_cc_to_m01_couplers_BREADY),
        .m_axi_bresp(auto_cc_to_m01_couplers_BRESP),
        .m_axi_bvalid(auto_cc_to_m01_couplers_BVALID),
        .m_axi_rdata(auto_cc_to_m01_couplers_RDATA),
        .m_axi_rready(auto_cc_to_m01_couplers_RREADY),
        .m_axi_rresp(auto_cc_to_m01_couplers_RRESP),
        .m_axi_rvalid(auto_cc_to_m01_couplers_RVALID),
        .m_axi_wdata(auto_cc_to_m01_couplers_WDATA),
        .m_axi_wready(auto_cc_to_m01_couplers_WREADY),
        .m_axi_wstrb(auto_cc_to_m01_couplers_WSTRB),
        .m_axi_wvalid(auto_cc_to_m01_couplers_WVALID),
        .s_axi_aclk(S_ACLK_1),
        .s_axi_araddr(m01_couplers_to_auto_cc_ARADDR[11:0]),
        .s_axi_aresetn(S_ARESETN_1),
        .s_axi_arprot(m01_couplers_to_auto_cc_ARPROT),
        .s_axi_arready(m01_couplers_to_auto_cc_ARREADY),
        .s_axi_arvalid(m01_couplers_to_auto_cc_ARVALID),
        .s_axi_awaddr(m01_couplers_to_auto_cc_AWADDR[11:0]),
        .s_axi_awprot(m01_couplers_to_auto_cc_AWPROT),
        .s_axi_awready(m01_couplers_to_auto_cc_AWREADY),
        .s_axi_awvalid(m01_couplers_to_auto_cc_AWVALID),
        .s_axi_bready(m01_couplers_to_auto_cc_BREADY),
        .s_axi_bresp(m01_couplers_to_auto_cc_BRESP),
        .s_axi_bvalid(m01_couplers_to_auto_cc_BVALID),
        .s_axi_rdata(m01_couplers_to_auto_cc_RDATA),
        .s_axi_rready(m01_couplers_to_auto_cc_RREADY),
        .s_axi_rresp(m01_couplers_to_auto_cc_RRESP),
        .s_axi_rvalid(m01_couplers_to_auto_cc_RVALID),
        .s_axi_wdata(m01_couplers_to_auto_cc_WDATA),
        .s_axi_wready(m01_couplers_to_auto_cc_WREADY),
        .s_axi_wstrb(m01_couplers_to_auto_cc_WSTRB),
        .s_axi_wvalid(m01_couplers_to_auto_cc_WVALID));
endmodule

module m01_couplers_imp_1YKJPRF
   (M_ACLK,
    M_ARESETN,
    M_AXI_araddr,
    M_AXI_arready,
    M_AXI_arvalid,
    M_AXI_awaddr,
    M_AXI_awready,
    M_AXI_awvalid,
    M_AXI_bready,
    M_AXI_bresp,
    M_AXI_bvalid,
    M_AXI_rdata,
    M_AXI_rready,
    M_AXI_rresp,
    M_AXI_rvalid,
    M_AXI_wdata,
    M_AXI_wready,
    M_AXI_wstrb,
    M_AXI_wvalid,
    S_ACLK,
    S_ARESETN,
    S_AXI_araddr,
    S_AXI_arprot,
    S_AXI_arready,
    S_AXI_arvalid,
    S_AXI_awaddr,
    S_AXI_awprot,
    S_AXI_awready,
    S_AXI_awvalid,
    S_AXI_bready,
    S_AXI_bresp,
    S_AXI_bvalid,
    S_AXI_rdata,
    S_AXI_rready,
    S_AXI_rresp,
    S_AXI_rvalid,
    S_AXI_wdata,
    S_AXI_wready,
    S_AXI_wstrb,
    S_AXI_wvalid);
  input M_ACLK;
  input M_ARESETN;
  output [12:0]M_AXI_araddr;
  input M_AXI_arready;
  output M_AXI_arvalid;
  output [12:0]M_AXI_awaddr;
  input M_AXI_awready;
  output M_AXI_awvalid;
  output M_AXI_bready;
  input [1:0]M_AXI_bresp;
  input M_AXI_bvalid;
  input [31:0]M_AXI_rdata;
  output M_AXI_rready;
  input [1:0]M_AXI_rresp;
  input M_AXI_rvalid;
  output [31:0]M_AXI_wdata;
  input M_AXI_wready;
  output [3:0]M_AXI_wstrb;
  output M_AXI_wvalid;
  input S_ACLK;
  input S_ARESETN;
  input [31:0]S_AXI_araddr;
  input [2:0]S_AXI_arprot;
  output S_AXI_arready;
  input S_AXI_arvalid;
  input [31:0]S_AXI_awaddr;
  input [2:0]S_AXI_awprot;
  output S_AXI_awready;
  input S_AXI_awvalid;
  input S_AXI_bready;
  output [1:0]S_AXI_bresp;
  output S_AXI_bvalid;
  output [31:0]S_AXI_rdata;
  input S_AXI_rready;
  output [1:0]S_AXI_rresp;
  output S_AXI_rvalid;
  input [31:0]S_AXI_wdata;
  output S_AXI_wready;
  input [3:0]S_AXI_wstrb;
  input S_AXI_wvalid;

  wire M_ACLK_1;
  wire M_ARESETN_1;
  wire S_ACLK_1;
  wire S_ARESETN_1;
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
  wire [31:0]m01_couplers_to_auto_cc_ARADDR;
  wire [2:0]m01_couplers_to_auto_cc_ARPROT;
  wire m01_couplers_to_auto_cc_ARREADY;
  wire m01_couplers_to_auto_cc_ARVALID;
  wire [31:0]m01_couplers_to_auto_cc_AWADDR;
  wire [2:0]m01_couplers_to_auto_cc_AWPROT;
  wire m01_couplers_to_auto_cc_AWREADY;
  wire m01_couplers_to_auto_cc_AWVALID;
  wire m01_couplers_to_auto_cc_BREADY;
  wire [1:0]m01_couplers_to_auto_cc_BRESP;
  wire m01_couplers_to_auto_cc_BVALID;
  wire [31:0]m01_couplers_to_auto_cc_RDATA;
  wire m01_couplers_to_auto_cc_RREADY;
  wire [1:0]m01_couplers_to_auto_cc_RRESP;
  wire m01_couplers_to_auto_cc_RVALID;
  wire [31:0]m01_couplers_to_auto_cc_WDATA;
  wire m01_couplers_to_auto_cc_WREADY;
  wire [3:0]m01_couplers_to_auto_cc_WSTRB;
  wire m01_couplers_to_auto_cc_WVALID;
  wire [12:0]m01_regslice_to_m01_couplers_ARADDR;
  wire m01_regslice_to_m01_couplers_ARREADY;
  wire m01_regslice_to_m01_couplers_ARVALID;
  wire [12:0]m01_regslice_to_m01_couplers_AWADDR;
  wire m01_regslice_to_m01_couplers_AWREADY;
  wire m01_regslice_to_m01_couplers_AWVALID;
  wire m01_regslice_to_m01_couplers_BREADY;
  wire [1:0]m01_regslice_to_m01_couplers_BRESP;
  wire m01_regslice_to_m01_couplers_BVALID;
  wire [31:0]m01_regslice_to_m01_couplers_RDATA;
  wire m01_regslice_to_m01_couplers_RREADY;
  wire [1:0]m01_regslice_to_m01_couplers_RRESP;
  wire m01_regslice_to_m01_couplers_RVALID;
  wire [31:0]m01_regslice_to_m01_couplers_WDATA;
  wire m01_regslice_to_m01_couplers_WREADY;
  wire [3:0]m01_regslice_to_m01_couplers_WSTRB;
  wire m01_regslice_to_m01_couplers_WVALID;

  assign M_ACLK_1 = M_ACLK;
  assign M_ARESETN_1 = M_ARESETN;
  assign M_AXI_araddr[12:0] = m01_regslice_to_m01_couplers_ARADDR;
  assign M_AXI_arvalid = m01_regslice_to_m01_couplers_ARVALID;
  assign M_AXI_awaddr[12:0] = m01_regslice_to_m01_couplers_AWADDR;
  assign M_AXI_awvalid = m01_regslice_to_m01_couplers_AWVALID;
  assign M_AXI_bready = m01_regslice_to_m01_couplers_BREADY;
  assign M_AXI_rready = m01_regslice_to_m01_couplers_RREADY;
  assign M_AXI_wdata[31:0] = m01_regslice_to_m01_couplers_WDATA;
  assign M_AXI_wstrb[3:0] = m01_regslice_to_m01_couplers_WSTRB;
  assign M_AXI_wvalid = m01_regslice_to_m01_couplers_WVALID;
  assign S_ACLK_1 = S_ACLK;
  assign S_ARESETN_1 = S_ARESETN;
  assign S_AXI_arready = m01_couplers_to_auto_cc_ARREADY;
  assign S_AXI_awready = m01_couplers_to_auto_cc_AWREADY;
  assign S_AXI_bresp[1:0] = m01_couplers_to_auto_cc_BRESP;
  assign S_AXI_bvalid = m01_couplers_to_auto_cc_BVALID;
  assign S_AXI_rdata[31:0] = m01_couplers_to_auto_cc_RDATA;
  assign S_AXI_rresp[1:0] = m01_couplers_to_auto_cc_RRESP;
  assign S_AXI_rvalid = m01_couplers_to_auto_cc_RVALID;
  assign S_AXI_wready = m01_couplers_to_auto_cc_WREADY;
  assign m01_couplers_to_auto_cc_ARADDR = S_AXI_araddr[31:0];
  assign m01_couplers_to_auto_cc_ARPROT = S_AXI_arprot[2:0];
  assign m01_couplers_to_auto_cc_ARVALID = S_AXI_arvalid;
  assign m01_couplers_to_auto_cc_AWADDR = S_AXI_awaddr[31:0];
  assign m01_couplers_to_auto_cc_AWPROT = S_AXI_awprot[2:0];
  assign m01_couplers_to_auto_cc_AWVALID = S_AXI_awvalid;
  assign m01_couplers_to_auto_cc_BREADY = S_AXI_bready;
  assign m01_couplers_to_auto_cc_RREADY = S_AXI_rready;
  assign m01_couplers_to_auto_cc_WDATA = S_AXI_wdata[31:0];
  assign m01_couplers_to_auto_cc_WSTRB = S_AXI_wstrb[3:0];
  assign m01_couplers_to_auto_cc_WVALID = S_AXI_wvalid;
  assign m01_regslice_to_m01_couplers_ARREADY = M_AXI_arready;
  assign m01_regslice_to_m01_couplers_AWREADY = M_AXI_awready;
  assign m01_regslice_to_m01_couplers_BRESP = M_AXI_bresp[1:0];
  assign m01_regslice_to_m01_couplers_BVALID = M_AXI_bvalid;
  assign m01_regslice_to_m01_couplers_RDATA = M_AXI_rdata[31:0];
  assign m01_regslice_to_m01_couplers_RRESP = M_AXI_rresp[1:0];
  assign m01_regslice_to_m01_couplers_RVALID = M_AXI_rvalid;
  assign m01_regslice_to_m01_couplers_WREADY = M_AXI_wready;
  pfm_dynamic_auto_cc_1 auto_cc
       (.m_axi_aclk(M_ACLK_1),
        .m_axi_araddr(auto_cc_to_m01_regslice_ARADDR),
        .m_axi_aresetn(M_ARESETN_1),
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
        .s_axi_aclk(S_ACLK_1),
        .s_axi_araddr(m01_couplers_to_auto_cc_ARADDR[12:0]),
        .s_axi_aresetn(S_ARESETN_1),
        .s_axi_arprot(m01_couplers_to_auto_cc_ARPROT),
        .s_axi_arready(m01_couplers_to_auto_cc_ARREADY),
        .s_axi_arvalid(m01_couplers_to_auto_cc_ARVALID),
        .s_axi_awaddr(m01_couplers_to_auto_cc_AWADDR[12:0]),
        .s_axi_awprot(m01_couplers_to_auto_cc_AWPROT),
        .s_axi_awready(m01_couplers_to_auto_cc_AWREADY),
        .s_axi_awvalid(m01_couplers_to_auto_cc_AWVALID),
        .s_axi_bready(m01_couplers_to_auto_cc_BREADY),
        .s_axi_bresp(m01_couplers_to_auto_cc_BRESP),
        .s_axi_bvalid(m01_couplers_to_auto_cc_BVALID),
        .s_axi_rdata(m01_couplers_to_auto_cc_RDATA),
        .s_axi_rready(m01_couplers_to_auto_cc_RREADY),
        .s_axi_rresp(m01_couplers_to_auto_cc_RRESP),
        .s_axi_rvalid(m01_couplers_to_auto_cc_RVALID),
        .s_axi_wdata(m01_couplers_to_auto_cc_WDATA),
        .s_axi_wready(m01_couplers_to_auto_cc_WREADY),
        .s_axi_wstrb(m01_couplers_to_auto_cc_WSTRB),
        .s_axi_wvalid(m01_couplers_to_auto_cc_WVALID));
  pfm_dynamic_m01_regslice_0 m01_regslice
       (.aclk(M_ACLK_1),
        .aresetn(M_ARESETN_1),
        .m_axi_araddr(m01_regslice_to_m01_couplers_ARADDR),
        .m_axi_arready(m01_regslice_to_m01_couplers_ARREADY),
        .m_axi_arvalid(m01_regslice_to_m01_couplers_ARVALID),
        .m_axi_awaddr(m01_regslice_to_m01_couplers_AWADDR),
        .m_axi_awready(m01_regslice_to_m01_couplers_AWREADY),
        .m_axi_awvalid(m01_regslice_to_m01_couplers_AWVALID),
        .m_axi_bready(m01_regslice_to_m01_couplers_BREADY),
        .m_axi_bresp(m01_regslice_to_m01_couplers_BRESP),
        .m_axi_bvalid(m01_regslice_to_m01_couplers_BVALID),
        .m_axi_rdata(m01_regslice_to_m01_couplers_RDATA),
        .m_axi_rready(m01_regslice_to_m01_couplers_RREADY),
        .m_axi_rresp(m01_regslice_to_m01_couplers_RRESP),
        .m_axi_rvalid(m01_regslice_to_m01_couplers_RVALID),
        .m_axi_wdata(m01_regslice_to_m01_couplers_WDATA),
        .m_axi_wready(m01_regslice_to_m01_couplers_WREADY),
        .m_axi_wstrb(m01_regslice_to_m01_couplers_WSTRB),
        .m_axi_wvalid(m01_regslice_to_m01_couplers_WVALID),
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

module m02_couplers_imp_10ZDWAW
   (M_ACLK,
    M_ARESETN,
    M_AXI_araddr,
    M_AXI_arready,
    M_AXI_arvalid,
    M_AXI_awaddr,
    M_AXI_awready,
    M_AXI_awvalid,
    M_AXI_bready,
    M_AXI_bresp,
    M_AXI_bvalid,
    M_AXI_rdata,
    M_AXI_rready,
    M_AXI_rresp,
    M_AXI_rvalid,
    M_AXI_wdata,
    M_AXI_wready,
    M_AXI_wstrb,
    M_AXI_wvalid,
    S_ACLK,
    S_ARESETN,
    S_AXI_araddr,
    S_AXI_arprot,
    S_AXI_arready,
    S_AXI_arvalid,
    S_AXI_awaddr,
    S_AXI_awprot,
    S_AXI_awready,
    S_AXI_awvalid,
    S_AXI_bready,
    S_AXI_bresp,
    S_AXI_bvalid,
    S_AXI_rdata,
    S_AXI_rready,
    S_AXI_rresp,
    S_AXI_rvalid,
    S_AXI_wdata,
    S_AXI_wready,
    S_AXI_wstrb,
    S_AXI_wvalid);
  input M_ACLK;
  input M_ARESETN;
  output [12:0]M_AXI_araddr;
  input M_AXI_arready;
  output M_AXI_arvalid;
  output [12:0]M_AXI_awaddr;
  input M_AXI_awready;
  output M_AXI_awvalid;
  output M_AXI_bready;
  input [1:0]M_AXI_bresp;
  input M_AXI_bvalid;
  input [31:0]M_AXI_rdata;
  output M_AXI_rready;
  input [1:0]M_AXI_rresp;
  input M_AXI_rvalid;
  output [31:0]M_AXI_wdata;
  input M_AXI_wready;
  output [3:0]M_AXI_wstrb;
  output M_AXI_wvalid;
  input S_ACLK;
  input S_ARESETN;
  input [31:0]S_AXI_araddr;
  input [2:0]S_AXI_arprot;
  output S_AXI_arready;
  input S_AXI_arvalid;
  input [31:0]S_AXI_awaddr;
  input [2:0]S_AXI_awprot;
  output S_AXI_awready;
  input S_AXI_awvalid;
  input S_AXI_bready;
  output [1:0]S_AXI_bresp;
  output S_AXI_bvalid;
  output [31:0]S_AXI_rdata;
  input S_AXI_rready;
  output [1:0]S_AXI_rresp;
  output S_AXI_rvalid;
  input [31:0]S_AXI_wdata;
  output S_AXI_wready;
  input [3:0]S_AXI_wstrb;
  input S_AXI_wvalid;

  wire M_ACLK_1;
  wire M_ARESETN_1;
  wire S_ACLK_1;
  wire S_ARESETN_1;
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
  wire [31:0]m02_couplers_to_auto_cc_ARADDR;
  wire [2:0]m02_couplers_to_auto_cc_ARPROT;
  wire m02_couplers_to_auto_cc_ARREADY;
  wire m02_couplers_to_auto_cc_ARVALID;
  wire [31:0]m02_couplers_to_auto_cc_AWADDR;
  wire [2:0]m02_couplers_to_auto_cc_AWPROT;
  wire m02_couplers_to_auto_cc_AWREADY;
  wire m02_couplers_to_auto_cc_AWVALID;
  wire m02_couplers_to_auto_cc_BREADY;
  wire [1:0]m02_couplers_to_auto_cc_BRESP;
  wire m02_couplers_to_auto_cc_BVALID;
  wire [31:0]m02_couplers_to_auto_cc_RDATA;
  wire m02_couplers_to_auto_cc_RREADY;
  wire [1:0]m02_couplers_to_auto_cc_RRESP;
  wire m02_couplers_to_auto_cc_RVALID;
  wire [31:0]m02_couplers_to_auto_cc_WDATA;
  wire m02_couplers_to_auto_cc_WREADY;
  wire [3:0]m02_couplers_to_auto_cc_WSTRB;
  wire m02_couplers_to_auto_cc_WVALID;
  wire [12:0]m02_regslice_to_m02_couplers_ARADDR;
  wire m02_regslice_to_m02_couplers_ARREADY;
  wire m02_regslice_to_m02_couplers_ARVALID;
  wire [12:0]m02_regslice_to_m02_couplers_AWADDR;
  wire m02_regslice_to_m02_couplers_AWREADY;
  wire m02_regslice_to_m02_couplers_AWVALID;
  wire m02_regslice_to_m02_couplers_BREADY;
  wire [1:0]m02_regslice_to_m02_couplers_BRESP;
  wire m02_regslice_to_m02_couplers_BVALID;
  wire [31:0]m02_regslice_to_m02_couplers_RDATA;
  wire m02_regslice_to_m02_couplers_RREADY;
  wire [1:0]m02_regslice_to_m02_couplers_RRESP;
  wire m02_regslice_to_m02_couplers_RVALID;
  wire [31:0]m02_regslice_to_m02_couplers_WDATA;
  wire m02_regslice_to_m02_couplers_WREADY;
  wire [3:0]m02_regslice_to_m02_couplers_WSTRB;
  wire m02_regslice_to_m02_couplers_WVALID;

  assign M_ACLK_1 = M_ACLK;
  assign M_ARESETN_1 = M_ARESETN;
  assign M_AXI_araddr[12:0] = m02_regslice_to_m02_couplers_ARADDR;
  assign M_AXI_arvalid = m02_regslice_to_m02_couplers_ARVALID;
  assign M_AXI_awaddr[12:0] = m02_regslice_to_m02_couplers_AWADDR;
  assign M_AXI_awvalid = m02_regslice_to_m02_couplers_AWVALID;
  assign M_AXI_bready = m02_regslice_to_m02_couplers_BREADY;
  assign M_AXI_rready = m02_regslice_to_m02_couplers_RREADY;
  assign M_AXI_wdata[31:0] = m02_regslice_to_m02_couplers_WDATA;
  assign M_AXI_wstrb[3:0] = m02_regslice_to_m02_couplers_WSTRB;
  assign M_AXI_wvalid = m02_regslice_to_m02_couplers_WVALID;
  assign S_ACLK_1 = S_ACLK;
  assign S_ARESETN_1 = S_ARESETN;
  assign S_AXI_arready = m02_couplers_to_auto_cc_ARREADY;
  assign S_AXI_awready = m02_couplers_to_auto_cc_AWREADY;
  assign S_AXI_bresp[1:0] = m02_couplers_to_auto_cc_BRESP;
  assign S_AXI_bvalid = m02_couplers_to_auto_cc_BVALID;
  assign S_AXI_rdata[31:0] = m02_couplers_to_auto_cc_RDATA;
  assign S_AXI_rresp[1:0] = m02_couplers_to_auto_cc_RRESP;
  assign S_AXI_rvalid = m02_couplers_to_auto_cc_RVALID;
  assign S_AXI_wready = m02_couplers_to_auto_cc_WREADY;
  assign m02_couplers_to_auto_cc_ARADDR = S_AXI_araddr[31:0];
  assign m02_couplers_to_auto_cc_ARPROT = S_AXI_arprot[2:0];
  assign m02_couplers_to_auto_cc_ARVALID = S_AXI_arvalid;
  assign m02_couplers_to_auto_cc_AWADDR = S_AXI_awaddr[31:0];
  assign m02_couplers_to_auto_cc_AWPROT = S_AXI_awprot[2:0];
  assign m02_couplers_to_auto_cc_AWVALID = S_AXI_awvalid;
  assign m02_couplers_to_auto_cc_BREADY = S_AXI_bready;
  assign m02_couplers_to_auto_cc_RREADY = S_AXI_rready;
  assign m02_couplers_to_auto_cc_WDATA = S_AXI_wdata[31:0];
  assign m02_couplers_to_auto_cc_WSTRB = S_AXI_wstrb[3:0];
  assign m02_couplers_to_auto_cc_WVALID = S_AXI_wvalid;
  assign m02_regslice_to_m02_couplers_ARREADY = M_AXI_arready;
  assign m02_regslice_to_m02_couplers_AWREADY = M_AXI_awready;
  assign m02_regslice_to_m02_couplers_BRESP = M_AXI_bresp[1:0];
  assign m02_regslice_to_m02_couplers_BVALID = M_AXI_bvalid;
  assign m02_regslice_to_m02_couplers_RDATA = M_AXI_rdata[31:0];
  assign m02_regslice_to_m02_couplers_RRESP = M_AXI_rresp[1:0];
  assign m02_regslice_to_m02_couplers_RVALID = M_AXI_rvalid;
  assign m02_regslice_to_m02_couplers_WREADY = M_AXI_wready;
  pfm_dynamic_auto_cc_2 auto_cc
       (.m_axi_aclk(M_ACLK_1),
        .m_axi_araddr(auto_cc_to_m02_regslice_ARADDR),
        .m_axi_aresetn(M_ARESETN_1),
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
        .s_axi_aclk(S_ACLK_1),
        .s_axi_araddr(m02_couplers_to_auto_cc_ARADDR[12:0]),
        .s_axi_aresetn(S_ARESETN_1),
        .s_axi_arprot(m02_couplers_to_auto_cc_ARPROT),
        .s_axi_arready(m02_couplers_to_auto_cc_ARREADY),
        .s_axi_arvalid(m02_couplers_to_auto_cc_ARVALID),
        .s_axi_awaddr(m02_couplers_to_auto_cc_AWADDR[12:0]),
        .s_axi_awprot(m02_couplers_to_auto_cc_AWPROT),
        .s_axi_awready(m02_couplers_to_auto_cc_AWREADY),
        .s_axi_awvalid(m02_couplers_to_auto_cc_AWVALID),
        .s_axi_bready(m02_couplers_to_auto_cc_BREADY),
        .s_axi_bresp(m02_couplers_to_auto_cc_BRESP),
        .s_axi_bvalid(m02_couplers_to_auto_cc_BVALID),
        .s_axi_rdata(m02_couplers_to_auto_cc_RDATA),
        .s_axi_rready(m02_couplers_to_auto_cc_RREADY),
        .s_axi_rresp(m02_couplers_to_auto_cc_RRESP),
        .s_axi_rvalid(m02_couplers_to_auto_cc_RVALID),
        .s_axi_wdata(m02_couplers_to_auto_cc_WDATA),
        .s_axi_wready(m02_couplers_to_auto_cc_WREADY),
        .s_axi_wstrb(m02_couplers_to_auto_cc_WSTRB),
        .s_axi_wvalid(m02_couplers_to_auto_cc_WVALID));
  pfm_dynamic_m02_regslice_0 m02_regslice
       (.aclk(M_ACLK_1),
        .aresetn(M_ARESETN_1),
        .m_axi_araddr(m02_regslice_to_m02_couplers_ARADDR),
        .m_axi_arready(m02_regslice_to_m02_couplers_ARREADY),
        .m_axi_arvalid(m02_regslice_to_m02_couplers_ARVALID),
        .m_axi_awaddr(m02_regslice_to_m02_couplers_AWADDR),
        .m_axi_awready(m02_regslice_to_m02_couplers_AWREADY),
        .m_axi_awvalid(m02_regslice_to_m02_couplers_AWVALID),
        .m_axi_bready(m02_regslice_to_m02_couplers_BREADY),
        .m_axi_bresp(m02_regslice_to_m02_couplers_BRESP),
        .m_axi_bvalid(m02_regslice_to_m02_couplers_BVALID),
        .m_axi_rdata(m02_regslice_to_m02_couplers_RDATA),
        .m_axi_rready(m02_regslice_to_m02_couplers_RREADY),
        .m_axi_rresp(m02_regslice_to_m02_couplers_RRESP),
        .m_axi_rvalid(m02_regslice_to_m02_couplers_RVALID),
        .m_axi_wdata(m02_regslice_to_m02_couplers_WDATA),
        .m_axi_wready(m02_regslice_to_m02_couplers_WREADY),
        .m_axi_wstrb(m02_regslice_to_m02_couplers_WSTRB),
        .m_axi_wvalid(m02_regslice_to_m02_couplers_WVALID),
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

module m02_couplers_imp_1UBOH8H
   (M_ACLK,
    M_ARESETN,
    M_AXI_araddr,
    M_AXI_arprot,
    M_AXI_arready,
    M_AXI_arvalid,
    M_AXI_awaddr,
    M_AXI_awprot,
    M_AXI_awready,
    M_AXI_awvalid,
    M_AXI_bready,
    M_AXI_bresp,
    M_AXI_bvalid,
    M_AXI_rdata,
    M_AXI_rready,
    M_AXI_rresp,
    M_AXI_rvalid,
    M_AXI_wdata,
    M_AXI_wready,
    M_AXI_wstrb,
    M_AXI_wvalid,
    S_ACLK,
    S_ARESETN,
    S_AXI_araddr,
    S_AXI_arprot,
    S_AXI_arready,
    S_AXI_arvalid,
    S_AXI_awaddr,
    S_AXI_awprot,
    S_AXI_awready,
    S_AXI_awvalid,
    S_AXI_bready,
    S_AXI_bresp,
    S_AXI_bvalid,
    S_AXI_rdata,
    S_AXI_rready,
    S_AXI_rresp,
    S_AXI_rvalid,
    S_AXI_wdata,
    S_AXI_wready,
    S_AXI_wstrb,
    S_AXI_wvalid);
  input M_ACLK;
  input M_ARESETN;
  output [11:0]M_AXI_araddr;
  output [2:0]M_AXI_arprot;
  input M_AXI_arready;
  output M_AXI_arvalid;
  output [11:0]M_AXI_awaddr;
  output [2:0]M_AXI_awprot;
  input M_AXI_awready;
  output M_AXI_awvalid;
  output M_AXI_bready;
  input [1:0]M_AXI_bresp;
  input M_AXI_bvalid;
  input [31:0]M_AXI_rdata;
  output M_AXI_rready;
  input [1:0]M_AXI_rresp;
  input M_AXI_rvalid;
  output [31:0]M_AXI_wdata;
  input M_AXI_wready;
  output [3:0]M_AXI_wstrb;
  output M_AXI_wvalid;
  input S_ACLK;
  input S_ARESETN;
  input [31:0]S_AXI_araddr;
  input [2:0]S_AXI_arprot;
  output S_AXI_arready;
  input S_AXI_arvalid;
  input [31:0]S_AXI_awaddr;
  input [2:0]S_AXI_awprot;
  output S_AXI_awready;
  input S_AXI_awvalid;
  input S_AXI_bready;
  output [1:0]S_AXI_bresp;
  output S_AXI_bvalid;
  output [31:0]S_AXI_rdata;
  input S_AXI_rready;
  output [1:0]S_AXI_rresp;
  output S_AXI_rvalid;
  input [31:0]S_AXI_wdata;
  output S_AXI_wready;
  input [3:0]S_AXI_wstrb;
  input S_AXI_wvalid;

  wire M_ACLK_1;
  wire M_ARESETN_1;
  wire S_ACLK_1;
  wire S_ARESETN_1;
  wire [11:0]auto_cc_to_m02_couplers_ARADDR;
  wire [2:0]auto_cc_to_m02_couplers_ARPROT;
  wire auto_cc_to_m02_couplers_ARREADY;
  wire auto_cc_to_m02_couplers_ARVALID;
  wire [11:0]auto_cc_to_m02_couplers_AWADDR;
  wire [2:0]auto_cc_to_m02_couplers_AWPROT;
  wire auto_cc_to_m02_couplers_AWREADY;
  wire auto_cc_to_m02_couplers_AWVALID;
  wire auto_cc_to_m02_couplers_BREADY;
  wire [1:0]auto_cc_to_m02_couplers_BRESP;
  wire auto_cc_to_m02_couplers_BVALID;
  wire [31:0]auto_cc_to_m02_couplers_RDATA;
  wire auto_cc_to_m02_couplers_RREADY;
  wire [1:0]auto_cc_to_m02_couplers_RRESP;
  wire auto_cc_to_m02_couplers_RVALID;
  wire [31:0]auto_cc_to_m02_couplers_WDATA;
  wire auto_cc_to_m02_couplers_WREADY;
  wire [3:0]auto_cc_to_m02_couplers_WSTRB;
  wire auto_cc_to_m02_couplers_WVALID;
  wire [31:0]m02_couplers_to_auto_cc_ARADDR;
  wire [2:0]m02_couplers_to_auto_cc_ARPROT;
  wire m02_couplers_to_auto_cc_ARREADY;
  wire m02_couplers_to_auto_cc_ARVALID;
  wire [31:0]m02_couplers_to_auto_cc_AWADDR;
  wire [2:0]m02_couplers_to_auto_cc_AWPROT;
  wire m02_couplers_to_auto_cc_AWREADY;
  wire m02_couplers_to_auto_cc_AWVALID;
  wire m02_couplers_to_auto_cc_BREADY;
  wire [1:0]m02_couplers_to_auto_cc_BRESP;
  wire m02_couplers_to_auto_cc_BVALID;
  wire [31:0]m02_couplers_to_auto_cc_RDATA;
  wire m02_couplers_to_auto_cc_RREADY;
  wire [1:0]m02_couplers_to_auto_cc_RRESP;
  wire m02_couplers_to_auto_cc_RVALID;
  wire [31:0]m02_couplers_to_auto_cc_WDATA;
  wire m02_couplers_to_auto_cc_WREADY;
  wire [3:0]m02_couplers_to_auto_cc_WSTRB;
  wire m02_couplers_to_auto_cc_WVALID;

  assign M_ACLK_1 = M_ACLK;
  assign M_ARESETN_1 = M_ARESETN;
  assign M_AXI_araddr[11:0] = auto_cc_to_m02_couplers_ARADDR;
  assign M_AXI_arprot[2:0] = auto_cc_to_m02_couplers_ARPROT;
  assign M_AXI_arvalid = auto_cc_to_m02_couplers_ARVALID;
  assign M_AXI_awaddr[11:0] = auto_cc_to_m02_couplers_AWADDR;
  assign M_AXI_awprot[2:0] = auto_cc_to_m02_couplers_AWPROT;
  assign M_AXI_awvalid = auto_cc_to_m02_couplers_AWVALID;
  assign M_AXI_bready = auto_cc_to_m02_couplers_BREADY;
  assign M_AXI_rready = auto_cc_to_m02_couplers_RREADY;
  assign M_AXI_wdata[31:0] = auto_cc_to_m02_couplers_WDATA;
  assign M_AXI_wstrb[3:0] = auto_cc_to_m02_couplers_WSTRB;
  assign M_AXI_wvalid = auto_cc_to_m02_couplers_WVALID;
  assign S_ACLK_1 = S_ACLK;
  assign S_ARESETN_1 = S_ARESETN;
  assign S_AXI_arready = m02_couplers_to_auto_cc_ARREADY;
  assign S_AXI_awready = m02_couplers_to_auto_cc_AWREADY;
  assign S_AXI_bresp[1:0] = m02_couplers_to_auto_cc_BRESP;
  assign S_AXI_bvalid = m02_couplers_to_auto_cc_BVALID;
  assign S_AXI_rdata[31:0] = m02_couplers_to_auto_cc_RDATA;
  assign S_AXI_rresp[1:0] = m02_couplers_to_auto_cc_RRESP;
  assign S_AXI_rvalid = m02_couplers_to_auto_cc_RVALID;
  assign S_AXI_wready = m02_couplers_to_auto_cc_WREADY;
  assign auto_cc_to_m02_couplers_ARREADY = M_AXI_arready;
  assign auto_cc_to_m02_couplers_AWREADY = M_AXI_awready;
  assign auto_cc_to_m02_couplers_BRESP = M_AXI_bresp[1:0];
  assign auto_cc_to_m02_couplers_BVALID = M_AXI_bvalid;
  assign auto_cc_to_m02_couplers_RDATA = M_AXI_rdata[31:0];
  assign auto_cc_to_m02_couplers_RRESP = M_AXI_rresp[1:0];
  assign auto_cc_to_m02_couplers_RVALID = M_AXI_rvalid;
  assign auto_cc_to_m02_couplers_WREADY = M_AXI_wready;
  assign m02_couplers_to_auto_cc_ARADDR = S_AXI_araddr[31:0];
  assign m02_couplers_to_auto_cc_ARPROT = S_AXI_arprot[2:0];
  assign m02_couplers_to_auto_cc_ARVALID = S_AXI_arvalid;
  assign m02_couplers_to_auto_cc_AWADDR = S_AXI_awaddr[31:0];
  assign m02_couplers_to_auto_cc_AWPROT = S_AXI_awprot[2:0];
  assign m02_couplers_to_auto_cc_AWVALID = S_AXI_awvalid;
  assign m02_couplers_to_auto_cc_BREADY = S_AXI_bready;
  assign m02_couplers_to_auto_cc_RREADY = S_AXI_rready;
  assign m02_couplers_to_auto_cc_WDATA = S_AXI_wdata[31:0];
  assign m02_couplers_to_auto_cc_WSTRB = S_AXI_wstrb[3:0];
  assign m02_couplers_to_auto_cc_WVALID = S_AXI_wvalid;
  pfm_dynamic_auto_cc_5 auto_cc
       (.m_axi_aclk(M_ACLK_1),
        .m_axi_araddr(auto_cc_to_m02_couplers_ARADDR),
        .m_axi_aresetn(M_ARESETN_1),
        .m_axi_arprot(auto_cc_to_m02_couplers_ARPROT),
        .m_axi_arready(auto_cc_to_m02_couplers_ARREADY),
        .m_axi_arvalid(auto_cc_to_m02_couplers_ARVALID),
        .m_axi_awaddr(auto_cc_to_m02_couplers_AWADDR),
        .m_axi_awprot(auto_cc_to_m02_couplers_AWPROT),
        .m_axi_awready(auto_cc_to_m02_couplers_AWREADY),
        .m_axi_awvalid(auto_cc_to_m02_couplers_AWVALID),
        .m_axi_bready(auto_cc_to_m02_couplers_BREADY),
        .m_axi_bresp(auto_cc_to_m02_couplers_BRESP),
        .m_axi_bvalid(auto_cc_to_m02_couplers_BVALID),
        .m_axi_rdata(auto_cc_to_m02_couplers_RDATA),
        .m_axi_rready(auto_cc_to_m02_couplers_RREADY),
        .m_axi_rresp(auto_cc_to_m02_couplers_RRESP),
        .m_axi_rvalid(auto_cc_to_m02_couplers_RVALID),
        .m_axi_wdata(auto_cc_to_m02_couplers_WDATA),
        .m_axi_wready(auto_cc_to_m02_couplers_WREADY),
        .m_axi_wstrb(auto_cc_to_m02_couplers_WSTRB),
        .m_axi_wvalid(auto_cc_to_m02_couplers_WVALID),
        .s_axi_aclk(S_ACLK_1),
        .s_axi_araddr(m02_couplers_to_auto_cc_ARADDR[11:0]),
        .s_axi_aresetn(S_ARESETN_1),
        .s_axi_arprot(m02_couplers_to_auto_cc_ARPROT),
        .s_axi_arready(m02_couplers_to_auto_cc_ARREADY),
        .s_axi_arvalid(m02_couplers_to_auto_cc_ARVALID),
        .s_axi_awaddr(m02_couplers_to_auto_cc_AWADDR[11:0]),
        .s_axi_awprot(m02_couplers_to_auto_cc_AWPROT),
        .s_axi_awready(m02_couplers_to_auto_cc_AWREADY),
        .s_axi_awvalid(m02_couplers_to_auto_cc_AWVALID),
        .s_axi_bready(m02_couplers_to_auto_cc_BREADY),
        .s_axi_bresp(m02_couplers_to_auto_cc_BRESP),
        .s_axi_bvalid(m02_couplers_to_auto_cc_BVALID),
        .s_axi_rdata(m02_couplers_to_auto_cc_RDATA),
        .s_axi_rready(m02_couplers_to_auto_cc_RREADY),
        .s_axi_rresp(m02_couplers_to_auto_cc_RRESP),
        .s_axi_rvalid(m02_couplers_to_auto_cc_RVALID),
        .s_axi_wdata(m02_couplers_to_auto_cc_WDATA),
        .s_axi_wready(m02_couplers_to_auto_cc_WREADY),
        .s_axi_wstrb(m02_couplers_to_auto_cc_WSTRB),
        .s_axi_wvalid(m02_couplers_to_auto_cc_WVALID));
endmodule

module m03_couplers_imp_VAZ3RZ
   (M_ACLK,
    M_ARESETN,
    M_AXI_araddr,
    M_AXI_arprot,
    M_AXI_arready,
    M_AXI_arvalid,
    M_AXI_awaddr,
    M_AXI_awprot,
    M_AXI_awready,
    M_AXI_awvalid,
    M_AXI_bready,
    M_AXI_bresp,
    M_AXI_bvalid,
    M_AXI_rdata,
    M_AXI_rready,
    M_AXI_rresp,
    M_AXI_rvalid,
    M_AXI_wdata,
    M_AXI_wready,
    M_AXI_wstrb,
    M_AXI_wvalid,
    S_ACLK,
    S_ARESETN,
    S_AXI_araddr,
    S_AXI_arprot,
    S_AXI_arready,
    S_AXI_arvalid,
    S_AXI_awaddr,
    S_AXI_awprot,
    S_AXI_awready,
    S_AXI_awvalid,
    S_AXI_bready,
    S_AXI_bresp,
    S_AXI_bvalid,
    S_AXI_rdata,
    S_AXI_rready,
    S_AXI_rresp,
    S_AXI_rvalid,
    S_AXI_wdata,
    S_AXI_wready,
    S_AXI_wstrb,
    S_AXI_wvalid);
  input M_ACLK;
  input M_ARESETN;
  output [11:0]M_AXI_araddr;
  output [2:0]M_AXI_arprot;
  input M_AXI_arready;
  output M_AXI_arvalid;
  output [11:0]M_AXI_awaddr;
  output [2:0]M_AXI_awprot;
  input M_AXI_awready;
  output M_AXI_awvalid;
  output M_AXI_bready;
  input [1:0]M_AXI_bresp;
  input M_AXI_bvalid;
  input [31:0]M_AXI_rdata;
  output M_AXI_rready;
  input [1:0]M_AXI_rresp;
  input M_AXI_rvalid;
  output [31:0]M_AXI_wdata;
  input M_AXI_wready;
  output [3:0]M_AXI_wstrb;
  output M_AXI_wvalid;
  input S_ACLK;
  input S_ARESETN;
  input [31:0]S_AXI_araddr;
  input [2:0]S_AXI_arprot;
  output S_AXI_arready;
  input S_AXI_arvalid;
  input [31:0]S_AXI_awaddr;
  input [2:0]S_AXI_awprot;
  output S_AXI_awready;
  input S_AXI_awvalid;
  input S_AXI_bready;
  output [1:0]S_AXI_bresp;
  output S_AXI_bvalid;
  output [31:0]S_AXI_rdata;
  input S_AXI_rready;
  output [1:0]S_AXI_rresp;
  output S_AXI_rvalid;
  input [31:0]S_AXI_wdata;
  output S_AXI_wready;
  input [3:0]S_AXI_wstrb;
  input S_AXI_wvalid;

  wire M_ACLK_1;
  wire M_ARESETN_1;
  wire S_ACLK_1;
  wire S_ARESETN_1;
  wire [11:0]auto_cc_to_m03_couplers_ARADDR;
  wire [2:0]auto_cc_to_m03_couplers_ARPROT;
  wire auto_cc_to_m03_couplers_ARREADY;
  wire auto_cc_to_m03_couplers_ARVALID;
  wire [11:0]auto_cc_to_m03_couplers_AWADDR;
  wire [2:0]auto_cc_to_m03_couplers_AWPROT;
  wire auto_cc_to_m03_couplers_AWREADY;
  wire auto_cc_to_m03_couplers_AWVALID;
  wire auto_cc_to_m03_couplers_BREADY;
  wire [1:0]auto_cc_to_m03_couplers_BRESP;
  wire auto_cc_to_m03_couplers_BVALID;
  wire [31:0]auto_cc_to_m03_couplers_RDATA;
  wire auto_cc_to_m03_couplers_RREADY;
  wire [1:0]auto_cc_to_m03_couplers_RRESP;
  wire auto_cc_to_m03_couplers_RVALID;
  wire [31:0]auto_cc_to_m03_couplers_WDATA;
  wire auto_cc_to_m03_couplers_WREADY;
  wire [3:0]auto_cc_to_m03_couplers_WSTRB;
  wire auto_cc_to_m03_couplers_WVALID;
  wire [31:0]m03_couplers_to_auto_cc_ARADDR;
  wire [2:0]m03_couplers_to_auto_cc_ARPROT;
  wire m03_couplers_to_auto_cc_ARREADY;
  wire m03_couplers_to_auto_cc_ARVALID;
  wire [31:0]m03_couplers_to_auto_cc_AWADDR;
  wire [2:0]m03_couplers_to_auto_cc_AWPROT;
  wire m03_couplers_to_auto_cc_AWREADY;
  wire m03_couplers_to_auto_cc_AWVALID;
  wire m03_couplers_to_auto_cc_BREADY;
  wire [1:0]m03_couplers_to_auto_cc_BRESP;
  wire m03_couplers_to_auto_cc_BVALID;
  wire [31:0]m03_couplers_to_auto_cc_RDATA;
  wire m03_couplers_to_auto_cc_RREADY;
  wire [1:0]m03_couplers_to_auto_cc_RRESP;
  wire m03_couplers_to_auto_cc_RVALID;
  wire [31:0]m03_couplers_to_auto_cc_WDATA;
  wire m03_couplers_to_auto_cc_WREADY;
  wire [3:0]m03_couplers_to_auto_cc_WSTRB;
  wire m03_couplers_to_auto_cc_WVALID;

  assign M_ACLK_1 = M_ACLK;
  assign M_ARESETN_1 = M_ARESETN;
  assign M_AXI_araddr[11:0] = auto_cc_to_m03_couplers_ARADDR;
  assign M_AXI_arprot[2:0] = auto_cc_to_m03_couplers_ARPROT;
  assign M_AXI_arvalid = auto_cc_to_m03_couplers_ARVALID;
  assign M_AXI_awaddr[11:0] = auto_cc_to_m03_couplers_AWADDR;
  assign M_AXI_awprot[2:0] = auto_cc_to_m03_couplers_AWPROT;
  assign M_AXI_awvalid = auto_cc_to_m03_couplers_AWVALID;
  assign M_AXI_bready = auto_cc_to_m03_couplers_BREADY;
  assign M_AXI_rready = auto_cc_to_m03_couplers_RREADY;
  assign M_AXI_wdata[31:0] = auto_cc_to_m03_couplers_WDATA;
  assign M_AXI_wstrb[3:0] = auto_cc_to_m03_couplers_WSTRB;
  assign M_AXI_wvalid = auto_cc_to_m03_couplers_WVALID;
  assign S_ACLK_1 = S_ACLK;
  assign S_ARESETN_1 = S_ARESETN;
  assign S_AXI_arready = m03_couplers_to_auto_cc_ARREADY;
  assign S_AXI_awready = m03_couplers_to_auto_cc_AWREADY;
  assign S_AXI_bresp[1:0] = m03_couplers_to_auto_cc_BRESP;
  assign S_AXI_bvalid = m03_couplers_to_auto_cc_BVALID;
  assign S_AXI_rdata[31:0] = m03_couplers_to_auto_cc_RDATA;
  assign S_AXI_rresp[1:0] = m03_couplers_to_auto_cc_RRESP;
  assign S_AXI_rvalid = m03_couplers_to_auto_cc_RVALID;
  assign S_AXI_wready = m03_couplers_to_auto_cc_WREADY;
  assign auto_cc_to_m03_couplers_ARREADY = M_AXI_arready;
  assign auto_cc_to_m03_couplers_AWREADY = M_AXI_awready;
  assign auto_cc_to_m03_couplers_BRESP = M_AXI_bresp[1:0];
  assign auto_cc_to_m03_couplers_BVALID = M_AXI_bvalid;
  assign auto_cc_to_m03_couplers_RDATA = M_AXI_rdata[31:0];
  assign auto_cc_to_m03_couplers_RRESP = M_AXI_rresp[1:0];
  assign auto_cc_to_m03_couplers_RVALID = M_AXI_rvalid;
  assign auto_cc_to_m03_couplers_WREADY = M_AXI_wready;
  assign m03_couplers_to_auto_cc_ARADDR = S_AXI_araddr[31:0];
  assign m03_couplers_to_auto_cc_ARPROT = S_AXI_arprot[2:0];
  assign m03_couplers_to_auto_cc_ARVALID = S_AXI_arvalid;
  assign m03_couplers_to_auto_cc_AWADDR = S_AXI_awaddr[31:0];
  assign m03_couplers_to_auto_cc_AWPROT = S_AXI_awprot[2:0];
  assign m03_couplers_to_auto_cc_AWVALID = S_AXI_awvalid;
  assign m03_couplers_to_auto_cc_BREADY = S_AXI_bready;
  assign m03_couplers_to_auto_cc_RREADY = S_AXI_rready;
  assign m03_couplers_to_auto_cc_WDATA = S_AXI_wdata[31:0];
  assign m03_couplers_to_auto_cc_WSTRB = S_AXI_wstrb[3:0];
  assign m03_couplers_to_auto_cc_WVALID = S_AXI_wvalid;
  pfm_dynamic_auto_cc_6 auto_cc
       (.m_axi_aclk(M_ACLK_1),
        .m_axi_araddr(auto_cc_to_m03_couplers_ARADDR),
        .m_axi_aresetn(M_ARESETN_1),
        .m_axi_arprot(auto_cc_to_m03_couplers_ARPROT),
        .m_axi_arready(auto_cc_to_m03_couplers_ARREADY),
        .m_axi_arvalid(auto_cc_to_m03_couplers_ARVALID),
        .m_axi_awaddr(auto_cc_to_m03_couplers_AWADDR),
        .m_axi_awprot(auto_cc_to_m03_couplers_AWPROT),
        .m_axi_awready(auto_cc_to_m03_couplers_AWREADY),
        .m_axi_awvalid(auto_cc_to_m03_couplers_AWVALID),
        .m_axi_bready(auto_cc_to_m03_couplers_BREADY),
        .m_axi_bresp(auto_cc_to_m03_couplers_BRESP),
        .m_axi_bvalid(auto_cc_to_m03_couplers_BVALID),
        .m_axi_rdata(auto_cc_to_m03_couplers_RDATA),
        .m_axi_rready(auto_cc_to_m03_couplers_RREADY),
        .m_axi_rresp(auto_cc_to_m03_couplers_RRESP),
        .m_axi_rvalid(auto_cc_to_m03_couplers_RVALID),
        .m_axi_wdata(auto_cc_to_m03_couplers_WDATA),
        .m_axi_wready(auto_cc_to_m03_couplers_WREADY),
        .m_axi_wstrb(auto_cc_to_m03_couplers_WSTRB),
        .m_axi_wvalid(auto_cc_to_m03_couplers_WVALID),
        .s_axi_aclk(S_ACLK_1),
        .s_axi_araddr(m03_couplers_to_auto_cc_ARADDR[11:0]),
        .s_axi_aresetn(S_ARESETN_1),
        .s_axi_arprot(m03_couplers_to_auto_cc_ARPROT),
        .s_axi_arready(m03_couplers_to_auto_cc_ARREADY),
        .s_axi_arvalid(m03_couplers_to_auto_cc_ARVALID),
        .s_axi_awaddr(m03_couplers_to_auto_cc_AWADDR[11:0]),
        .s_axi_awprot(m03_couplers_to_auto_cc_AWPROT),
        .s_axi_awready(m03_couplers_to_auto_cc_AWREADY),
        .s_axi_awvalid(m03_couplers_to_auto_cc_AWVALID),
        .s_axi_bready(m03_couplers_to_auto_cc_BREADY),
        .s_axi_bresp(m03_couplers_to_auto_cc_BRESP),
        .s_axi_bvalid(m03_couplers_to_auto_cc_BVALID),
        .s_axi_rdata(m03_couplers_to_auto_cc_RDATA),
        .s_axi_rready(m03_couplers_to_auto_cc_RREADY),
        .s_axi_rresp(m03_couplers_to_auto_cc_RRESP),
        .s_axi_rvalid(m03_couplers_to_auto_cc_RVALID),
        .s_axi_wdata(m03_couplers_to_auto_cc_WDATA),
        .s_axi_wready(m03_couplers_to_auto_cc_WREADY),
        .s_axi_wstrb(m03_couplers_to_auto_cc_WSTRB),
        .s_axi_wvalid(m03_couplers_to_auto_cc_WVALID));
endmodule

module m04_couplers_imp_6ZRSSN
   (M_ACLK,
    M_ARESETN,
    M_AXI_araddr,
    M_AXI_arready,
    M_AXI_arvalid,
    M_AXI_awaddr,
    M_AXI_awready,
    M_AXI_awvalid,
    M_AXI_bready,
    M_AXI_bresp,
    M_AXI_bvalid,
    M_AXI_rdata,
    M_AXI_rready,
    M_AXI_rresp,
    M_AXI_rvalid,
    M_AXI_wdata,
    M_AXI_wready,
    M_AXI_wstrb,
    M_AXI_wvalid,
    S_ACLK,
    S_ARESETN,
    S_AXI_araddr,
    S_AXI_arprot,
    S_AXI_arready,
    S_AXI_arvalid,
    S_AXI_awaddr,
    S_AXI_awprot,
    S_AXI_awready,
    S_AXI_awvalid,
    S_AXI_bready,
    S_AXI_bresp,
    S_AXI_bvalid,
    S_AXI_rdata,
    S_AXI_rready,
    S_AXI_rresp,
    S_AXI_rvalid,
    S_AXI_wdata,
    S_AXI_wready,
    S_AXI_wstrb,
    S_AXI_wvalid);
  input M_ACLK;
  input M_ARESETN;
  output [11:0]M_AXI_araddr;
  input M_AXI_arready;
  output M_AXI_arvalid;
  output [11:0]M_AXI_awaddr;
  input M_AXI_awready;
  output M_AXI_awvalid;
  output M_AXI_bready;
  input [1:0]M_AXI_bresp;
  input M_AXI_bvalid;
  input [31:0]M_AXI_rdata;
  output M_AXI_rready;
  input [1:0]M_AXI_rresp;
  input M_AXI_rvalid;
  output [31:0]M_AXI_wdata;
  input M_AXI_wready;
  output [3:0]M_AXI_wstrb;
  output M_AXI_wvalid;
  input S_ACLK;
  input S_ARESETN;
  input [31:0]S_AXI_araddr;
  input [2:0]S_AXI_arprot;
  output S_AXI_arready;
  input S_AXI_arvalid;
  input [31:0]S_AXI_awaddr;
  input [2:0]S_AXI_awprot;
  output S_AXI_awready;
  input S_AXI_awvalid;
  input S_AXI_bready;
  output [1:0]S_AXI_bresp;
  output S_AXI_bvalid;
  output [31:0]S_AXI_rdata;
  input S_AXI_rready;
  output [1:0]S_AXI_rresp;
  output S_AXI_rvalid;
  input [31:0]S_AXI_wdata;
  output S_AXI_wready;
  input [3:0]S_AXI_wstrb;
  input S_AXI_wvalid;

  wire M_ACLK_1;
  wire M_ARESETN_1;
  wire S_ACLK_1;
  wire S_ARESETN_1;
  wire [11:0]auto_cc_to_m04_couplers_ARADDR;
  wire auto_cc_to_m04_couplers_ARREADY;
  wire auto_cc_to_m04_couplers_ARVALID;
  wire [11:0]auto_cc_to_m04_couplers_AWADDR;
  wire auto_cc_to_m04_couplers_AWREADY;
  wire auto_cc_to_m04_couplers_AWVALID;
  wire auto_cc_to_m04_couplers_BREADY;
  wire [1:0]auto_cc_to_m04_couplers_BRESP;
  wire auto_cc_to_m04_couplers_BVALID;
  wire [31:0]auto_cc_to_m04_couplers_RDATA;
  wire auto_cc_to_m04_couplers_RREADY;
  wire [1:0]auto_cc_to_m04_couplers_RRESP;
  wire auto_cc_to_m04_couplers_RVALID;
  wire [31:0]auto_cc_to_m04_couplers_WDATA;
  wire auto_cc_to_m04_couplers_WREADY;
  wire [3:0]auto_cc_to_m04_couplers_WSTRB;
  wire auto_cc_to_m04_couplers_WVALID;
  wire [31:0]m04_couplers_to_auto_cc_ARADDR;
  wire [2:0]m04_couplers_to_auto_cc_ARPROT;
  wire m04_couplers_to_auto_cc_ARREADY;
  wire m04_couplers_to_auto_cc_ARVALID;
  wire [31:0]m04_couplers_to_auto_cc_AWADDR;
  wire [2:0]m04_couplers_to_auto_cc_AWPROT;
  wire m04_couplers_to_auto_cc_AWREADY;
  wire m04_couplers_to_auto_cc_AWVALID;
  wire m04_couplers_to_auto_cc_BREADY;
  wire [1:0]m04_couplers_to_auto_cc_BRESP;
  wire m04_couplers_to_auto_cc_BVALID;
  wire [31:0]m04_couplers_to_auto_cc_RDATA;
  wire m04_couplers_to_auto_cc_RREADY;
  wire [1:0]m04_couplers_to_auto_cc_RRESP;
  wire m04_couplers_to_auto_cc_RVALID;
  wire [31:0]m04_couplers_to_auto_cc_WDATA;
  wire m04_couplers_to_auto_cc_WREADY;
  wire [3:0]m04_couplers_to_auto_cc_WSTRB;
  wire m04_couplers_to_auto_cc_WVALID;

  assign M_ACLK_1 = M_ACLK;
  assign M_ARESETN_1 = M_ARESETN;
  assign M_AXI_araddr[11:0] = auto_cc_to_m04_couplers_ARADDR;
  assign M_AXI_arvalid = auto_cc_to_m04_couplers_ARVALID;
  assign M_AXI_awaddr[11:0] = auto_cc_to_m04_couplers_AWADDR;
  assign M_AXI_awvalid = auto_cc_to_m04_couplers_AWVALID;
  assign M_AXI_bready = auto_cc_to_m04_couplers_BREADY;
  assign M_AXI_rready = auto_cc_to_m04_couplers_RREADY;
  assign M_AXI_wdata[31:0] = auto_cc_to_m04_couplers_WDATA;
  assign M_AXI_wstrb[3:0] = auto_cc_to_m04_couplers_WSTRB;
  assign M_AXI_wvalid = auto_cc_to_m04_couplers_WVALID;
  assign S_ACLK_1 = S_ACLK;
  assign S_ARESETN_1 = S_ARESETN;
  assign S_AXI_arready = m04_couplers_to_auto_cc_ARREADY;
  assign S_AXI_awready = m04_couplers_to_auto_cc_AWREADY;
  assign S_AXI_bresp[1:0] = m04_couplers_to_auto_cc_BRESP;
  assign S_AXI_bvalid = m04_couplers_to_auto_cc_BVALID;
  assign S_AXI_rdata[31:0] = m04_couplers_to_auto_cc_RDATA;
  assign S_AXI_rresp[1:0] = m04_couplers_to_auto_cc_RRESP;
  assign S_AXI_rvalid = m04_couplers_to_auto_cc_RVALID;
  assign S_AXI_wready = m04_couplers_to_auto_cc_WREADY;
  assign auto_cc_to_m04_couplers_ARREADY = M_AXI_arready;
  assign auto_cc_to_m04_couplers_AWREADY = M_AXI_awready;
  assign auto_cc_to_m04_couplers_BRESP = M_AXI_bresp[1:0];
  assign auto_cc_to_m04_couplers_BVALID = M_AXI_bvalid;
  assign auto_cc_to_m04_couplers_RDATA = M_AXI_rdata[31:0];
  assign auto_cc_to_m04_couplers_RRESP = M_AXI_rresp[1:0];
  assign auto_cc_to_m04_couplers_RVALID = M_AXI_rvalid;
  assign auto_cc_to_m04_couplers_WREADY = M_AXI_wready;
  assign m04_couplers_to_auto_cc_ARADDR = S_AXI_araddr[31:0];
  assign m04_couplers_to_auto_cc_ARPROT = S_AXI_arprot[2:0];
  assign m04_couplers_to_auto_cc_ARVALID = S_AXI_arvalid;
  assign m04_couplers_to_auto_cc_AWADDR = S_AXI_awaddr[31:0];
  assign m04_couplers_to_auto_cc_AWPROT = S_AXI_awprot[2:0];
  assign m04_couplers_to_auto_cc_AWVALID = S_AXI_awvalid;
  assign m04_couplers_to_auto_cc_BREADY = S_AXI_bready;
  assign m04_couplers_to_auto_cc_RREADY = S_AXI_rready;
  assign m04_couplers_to_auto_cc_WDATA = S_AXI_wdata[31:0];
  assign m04_couplers_to_auto_cc_WSTRB = S_AXI_wstrb[3:0];
  assign m04_couplers_to_auto_cc_WVALID = S_AXI_wvalid;
  pfm_dynamic_auto_cc_7 auto_cc
       (.m_axi_aclk(M_ACLK_1),
        .m_axi_araddr(auto_cc_to_m04_couplers_ARADDR),
        .m_axi_aresetn(M_ARESETN_1),
        .m_axi_arready(auto_cc_to_m04_couplers_ARREADY),
        .m_axi_arvalid(auto_cc_to_m04_couplers_ARVALID),
        .m_axi_awaddr(auto_cc_to_m04_couplers_AWADDR),
        .m_axi_awready(auto_cc_to_m04_couplers_AWREADY),
        .m_axi_awvalid(auto_cc_to_m04_couplers_AWVALID),
        .m_axi_bready(auto_cc_to_m04_couplers_BREADY),
        .m_axi_bresp(auto_cc_to_m04_couplers_BRESP),
        .m_axi_bvalid(auto_cc_to_m04_couplers_BVALID),
        .m_axi_rdata(auto_cc_to_m04_couplers_RDATA),
        .m_axi_rready(auto_cc_to_m04_couplers_RREADY),
        .m_axi_rresp(auto_cc_to_m04_couplers_RRESP),
        .m_axi_rvalid(auto_cc_to_m04_couplers_RVALID),
        .m_axi_wdata(auto_cc_to_m04_couplers_WDATA),
        .m_axi_wready(auto_cc_to_m04_couplers_WREADY),
        .m_axi_wstrb(auto_cc_to_m04_couplers_WSTRB),
        .m_axi_wvalid(auto_cc_to_m04_couplers_WVALID),
        .s_axi_aclk(S_ACLK_1),
        .s_axi_araddr(m04_couplers_to_auto_cc_ARADDR[11:0]),
        .s_axi_aresetn(S_ARESETN_1),
        .s_axi_arprot(m04_couplers_to_auto_cc_ARPROT),
        .s_axi_arready(m04_couplers_to_auto_cc_ARREADY),
        .s_axi_arvalid(m04_couplers_to_auto_cc_ARVALID),
        .s_axi_awaddr(m04_couplers_to_auto_cc_AWADDR[11:0]),
        .s_axi_awprot(m04_couplers_to_auto_cc_AWPROT),
        .s_axi_awready(m04_couplers_to_auto_cc_AWREADY),
        .s_axi_awvalid(m04_couplers_to_auto_cc_AWVALID),
        .s_axi_bready(m04_couplers_to_auto_cc_BREADY),
        .s_axi_bresp(m04_couplers_to_auto_cc_BRESP),
        .s_axi_bvalid(m04_couplers_to_auto_cc_BVALID),
        .s_axi_rdata(m04_couplers_to_auto_cc_RDATA),
        .s_axi_rready(m04_couplers_to_auto_cc_RREADY),
        .s_axi_rresp(m04_couplers_to_auto_cc_RRESP),
        .s_axi_rvalid(m04_couplers_to_auto_cc_RVALID),
        .s_axi_wdata(m04_couplers_to_auto_cc_WDATA),
        .s_axi_wready(m04_couplers_to_auto_cc_WREADY),
        .s_axi_wstrb(m04_couplers_to_auto_cc_WSTRB),
        .s_axi_wvalid(m04_couplers_to_auto_cc_WVALID));
endmodule

module m05_couplers_imp_11FS3YX
   (M_ACLK,
    M_ARESETN,
    M_AXI_araddr,
    M_AXI_arready,
    M_AXI_arvalid,
    M_AXI_awaddr,
    M_AXI_awready,
    M_AXI_awvalid,
    M_AXI_bready,
    M_AXI_bresp,
    M_AXI_bvalid,
    M_AXI_rdata,
    M_AXI_rready,
    M_AXI_rresp,
    M_AXI_rvalid,
    M_AXI_wdata,
    M_AXI_wready,
    M_AXI_wstrb,
    M_AXI_wvalid,
    S_ACLK,
    S_ARESETN,
    S_AXI_araddr,
    S_AXI_arready,
    S_AXI_arvalid,
    S_AXI_awaddr,
    S_AXI_awready,
    S_AXI_awvalid,
    S_AXI_bready,
    S_AXI_bresp,
    S_AXI_bvalid,
    S_AXI_rdata,
    S_AXI_rready,
    S_AXI_rresp,
    S_AXI_rvalid,
    S_AXI_wdata,
    S_AXI_wready,
    S_AXI_wstrb,
    S_AXI_wvalid);
  input M_ACLK;
  input M_ARESETN;
  output [31:0]M_AXI_araddr;
  input M_AXI_arready;
  output M_AXI_arvalid;
  output [31:0]M_AXI_awaddr;
  input M_AXI_awready;
  output M_AXI_awvalid;
  output M_AXI_bready;
  input [1:0]M_AXI_bresp;
  input M_AXI_bvalid;
  input [31:0]M_AXI_rdata;
  output M_AXI_rready;
  input [1:0]M_AXI_rresp;
  input M_AXI_rvalid;
  output [31:0]M_AXI_wdata;
  input M_AXI_wready;
  output [3:0]M_AXI_wstrb;
  output M_AXI_wvalid;
  input S_ACLK;
  input S_ARESETN;
  input [31:0]S_AXI_araddr;
  output S_AXI_arready;
  input S_AXI_arvalid;
  input [31:0]S_AXI_awaddr;
  output S_AXI_awready;
  input S_AXI_awvalid;
  input S_AXI_bready;
  output [1:0]S_AXI_bresp;
  output S_AXI_bvalid;
  output [31:0]S_AXI_rdata;
  input S_AXI_rready;
  output [1:0]S_AXI_rresp;
  output S_AXI_rvalid;
  input [31:0]S_AXI_wdata;
  output S_AXI_wready;
  input [3:0]S_AXI_wstrb;
  input S_AXI_wvalid;

  wire [31:0]m05_couplers_to_m05_couplers_ARADDR;
  wire m05_couplers_to_m05_couplers_ARREADY;
  wire m05_couplers_to_m05_couplers_ARVALID;
  wire [31:0]m05_couplers_to_m05_couplers_AWADDR;
  wire m05_couplers_to_m05_couplers_AWREADY;
  wire m05_couplers_to_m05_couplers_AWVALID;
  wire m05_couplers_to_m05_couplers_BREADY;
  wire [1:0]m05_couplers_to_m05_couplers_BRESP;
  wire m05_couplers_to_m05_couplers_BVALID;
  wire [31:0]m05_couplers_to_m05_couplers_RDATA;
  wire m05_couplers_to_m05_couplers_RREADY;
  wire [1:0]m05_couplers_to_m05_couplers_RRESP;
  wire m05_couplers_to_m05_couplers_RVALID;
  wire [31:0]m05_couplers_to_m05_couplers_WDATA;
  wire m05_couplers_to_m05_couplers_WREADY;
  wire [3:0]m05_couplers_to_m05_couplers_WSTRB;
  wire m05_couplers_to_m05_couplers_WVALID;

  assign M_AXI_araddr[31:0] = m05_couplers_to_m05_couplers_ARADDR;
  assign M_AXI_arvalid = m05_couplers_to_m05_couplers_ARVALID;
  assign M_AXI_awaddr[31:0] = m05_couplers_to_m05_couplers_AWADDR;
  assign M_AXI_awvalid = m05_couplers_to_m05_couplers_AWVALID;
  assign M_AXI_bready = m05_couplers_to_m05_couplers_BREADY;
  assign M_AXI_rready = m05_couplers_to_m05_couplers_RREADY;
  assign M_AXI_wdata[31:0] = m05_couplers_to_m05_couplers_WDATA;
  assign M_AXI_wstrb[3:0] = m05_couplers_to_m05_couplers_WSTRB;
  assign M_AXI_wvalid = m05_couplers_to_m05_couplers_WVALID;
  assign S_AXI_arready = m05_couplers_to_m05_couplers_ARREADY;
  assign S_AXI_awready = m05_couplers_to_m05_couplers_AWREADY;
  assign S_AXI_bresp[1:0] = m05_couplers_to_m05_couplers_BRESP;
  assign S_AXI_bvalid = m05_couplers_to_m05_couplers_BVALID;
  assign S_AXI_rdata[31:0] = m05_couplers_to_m05_couplers_RDATA;
  assign S_AXI_rresp[1:0] = m05_couplers_to_m05_couplers_RRESP;
  assign S_AXI_rvalid = m05_couplers_to_m05_couplers_RVALID;
  assign S_AXI_wready = m05_couplers_to_m05_couplers_WREADY;
  assign m05_couplers_to_m05_couplers_ARADDR = S_AXI_araddr[31:0];
  assign m05_couplers_to_m05_couplers_ARREADY = M_AXI_arready;
  assign m05_couplers_to_m05_couplers_ARVALID = S_AXI_arvalid;
  assign m05_couplers_to_m05_couplers_AWADDR = S_AXI_awaddr[31:0];
  assign m05_couplers_to_m05_couplers_AWREADY = M_AXI_awready;
  assign m05_couplers_to_m05_couplers_AWVALID = S_AXI_awvalid;
  assign m05_couplers_to_m05_couplers_BREADY = S_AXI_bready;
  assign m05_couplers_to_m05_couplers_BRESP = M_AXI_bresp[1:0];
  assign m05_couplers_to_m05_couplers_BVALID = M_AXI_bvalid;
  assign m05_couplers_to_m05_couplers_RDATA = M_AXI_rdata[31:0];
  assign m05_couplers_to_m05_couplers_RREADY = S_AXI_rready;
  assign m05_couplers_to_m05_couplers_RRESP = M_AXI_rresp[1:0];
  assign m05_couplers_to_m05_couplers_RVALID = M_AXI_rvalid;
  assign m05_couplers_to_m05_couplers_WDATA = S_AXI_wdata[31:0];
  assign m05_couplers_to_m05_couplers_WREADY = M_AXI_wready;
  assign m05_couplers_to_m05_couplers_WSTRB = S_AXI_wstrb[3:0];
  assign m05_couplers_to_m05_couplers_WVALID = S_AXI_wvalid;
endmodule

module m06_couplers_imp_1YGJAPM
   (M_ACLK,
    M_ARESETN,
    M_AXI_araddr,
    M_AXI_arprot,
    M_AXI_arready,
    M_AXI_arvalid,
    M_AXI_awaddr,
    M_AXI_awprot,
    M_AXI_awready,
    M_AXI_awvalid,
    M_AXI_bready,
    M_AXI_bresp,
    M_AXI_bvalid,
    M_AXI_rdata,
    M_AXI_rready,
    M_AXI_rresp,
    M_AXI_rvalid,
    M_AXI_wdata,
    M_AXI_wready,
    M_AXI_wstrb,
    M_AXI_wvalid,
    S_ACLK,
    S_ARESETN,
    S_AXI_araddr,
    S_AXI_arprot,
    S_AXI_arready,
    S_AXI_arvalid,
    S_AXI_awaddr,
    S_AXI_awprot,
    S_AXI_awready,
    S_AXI_awvalid,
    S_AXI_bready,
    S_AXI_bresp,
    S_AXI_bvalid,
    S_AXI_rdata,
    S_AXI_rready,
    S_AXI_rresp,
    S_AXI_rvalid,
    S_AXI_wdata,
    S_AXI_wready,
    S_AXI_wstrb,
    S_AXI_wvalid);
  input M_ACLK;
  input M_ARESETN;
  output [31:0]M_AXI_araddr;
  output [2:0]M_AXI_arprot;
  input M_AXI_arready;
  output M_AXI_arvalid;
  output [31:0]M_AXI_awaddr;
  output [2:0]M_AXI_awprot;
  input M_AXI_awready;
  output M_AXI_awvalid;
  output M_AXI_bready;
  input [1:0]M_AXI_bresp;
  input M_AXI_bvalid;
  input [31:0]M_AXI_rdata;
  output M_AXI_rready;
  input [1:0]M_AXI_rresp;
  input M_AXI_rvalid;
  output [31:0]M_AXI_wdata;
  input M_AXI_wready;
  output [3:0]M_AXI_wstrb;
  output M_AXI_wvalid;
  input S_ACLK;
  input S_ARESETN;
  input [31:0]S_AXI_araddr;
  input [2:0]S_AXI_arprot;
  output S_AXI_arready;
  input S_AXI_arvalid;
  input [31:0]S_AXI_awaddr;
  input [2:0]S_AXI_awprot;
  output S_AXI_awready;
  input S_AXI_awvalid;
  input S_AXI_bready;
  output [1:0]S_AXI_bresp;
  output S_AXI_bvalid;
  output [31:0]S_AXI_rdata;
  input S_AXI_rready;
  output [1:0]S_AXI_rresp;
  output S_AXI_rvalid;
  input [31:0]S_AXI_wdata;
  output S_AXI_wready;
  input [3:0]S_AXI_wstrb;
  input S_AXI_wvalid;

  wire [31:0]m06_couplers_to_m06_couplers_ARADDR;
  wire [2:0]m06_couplers_to_m06_couplers_ARPROT;
  wire m06_couplers_to_m06_couplers_ARREADY;
  wire m06_couplers_to_m06_couplers_ARVALID;
  wire [31:0]m06_couplers_to_m06_couplers_AWADDR;
  wire [2:0]m06_couplers_to_m06_couplers_AWPROT;
  wire m06_couplers_to_m06_couplers_AWREADY;
  wire m06_couplers_to_m06_couplers_AWVALID;
  wire m06_couplers_to_m06_couplers_BREADY;
  wire [1:0]m06_couplers_to_m06_couplers_BRESP;
  wire m06_couplers_to_m06_couplers_BVALID;
  wire [31:0]m06_couplers_to_m06_couplers_RDATA;
  wire m06_couplers_to_m06_couplers_RREADY;
  wire [1:0]m06_couplers_to_m06_couplers_RRESP;
  wire m06_couplers_to_m06_couplers_RVALID;
  wire [31:0]m06_couplers_to_m06_couplers_WDATA;
  wire m06_couplers_to_m06_couplers_WREADY;
  wire [3:0]m06_couplers_to_m06_couplers_WSTRB;
  wire m06_couplers_to_m06_couplers_WVALID;

  assign M_AXI_araddr[31:0] = m06_couplers_to_m06_couplers_ARADDR;
  assign M_AXI_arprot[2:0] = m06_couplers_to_m06_couplers_ARPROT;
  assign M_AXI_arvalid = m06_couplers_to_m06_couplers_ARVALID;
  assign M_AXI_awaddr[31:0] = m06_couplers_to_m06_couplers_AWADDR;
  assign M_AXI_awprot[2:0] = m06_couplers_to_m06_couplers_AWPROT;
  assign M_AXI_awvalid = m06_couplers_to_m06_couplers_AWVALID;
  assign M_AXI_bready = m06_couplers_to_m06_couplers_BREADY;
  assign M_AXI_rready = m06_couplers_to_m06_couplers_RREADY;
  assign M_AXI_wdata[31:0] = m06_couplers_to_m06_couplers_WDATA;
  assign M_AXI_wstrb[3:0] = m06_couplers_to_m06_couplers_WSTRB;
  assign M_AXI_wvalid = m06_couplers_to_m06_couplers_WVALID;
  assign S_AXI_arready = m06_couplers_to_m06_couplers_ARREADY;
  assign S_AXI_awready = m06_couplers_to_m06_couplers_AWREADY;
  assign S_AXI_bresp[1:0] = m06_couplers_to_m06_couplers_BRESP;
  assign S_AXI_bvalid = m06_couplers_to_m06_couplers_BVALID;
  assign S_AXI_rdata[31:0] = m06_couplers_to_m06_couplers_RDATA;
  assign S_AXI_rresp[1:0] = m06_couplers_to_m06_couplers_RRESP;
  assign S_AXI_rvalid = m06_couplers_to_m06_couplers_RVALID;
  assign S_AXI_wready = m06_couplers_to_m06_couplers_WREADY;
  assign m06_couplers_to_m06_couplers_ARADDR = S_AXI_araddr[31:0];
  assign m06_couplers_to_m06_couplers_ARPROT = S_AXI_arprot[2:0];
  assign m06_couplers_to_m06_couplers_ARREADY = M_AXI_arready;
  assign m06_couplers_to_m06_couplers_ARVALID = S_AXI_arvalid;
  assign m06_couplers_to_m06_couplers_AWADDR = S_AXI_awaddr[31:0];
  assign m06_couplers_to_m06_couplers_AWPROT = S_AXI_awprot[2:0];
  assign m06_couplers_to_m06_couplers_AWREADY = M_AXI_awready;
  assign m06_couplers_to_m06_couplers_AWVALID = S_AXI_awvalid;
  assign m06_couplers_to_m06_couplers_BREADY = S_AXI_bready;
  assign m06_couplers_to_m06_couplers_BRESP = M_AXI_bresp[1:0];
  assign m06_couplers_to_m06_couplers_BVALID = M_AXI_bvalid;
  assign m06_couplers_to_m06_couplers_RDATA = M_AXI_rdata[31:0];
  assign m06_couplers_to_m06_couplers_RREADY = S_AXI_rready;
  assign m06_couplers_to_m06_couplers_RRESP = M_AXI_rresp[1:0];
  assign m06_couplers_to_m06_couplers_RVALID = M_AXI_rvalid;
  assign m06_couplers_to_m06_couplers_WDATA = S_AXI_wdata[31:0];
  assign m06_couplers_to_m06_couplers_WREADY = M_AXI_wready;
  assign m06_couplers_to_m06_couplers_WSTRB = S_AXI_wstrb[3:0];
  assign m06_couplers_to_m06_couplers_WVALID = S_AXI_wvalid;
endmodule

module m07_couplers_imp_R8JF50
   (M_ACLK,
    M_ARESETN,
    M_AXI_araddr,
    M_AXI_arprot,
    M_AXI_arready,
    M_AXI_arvalid,
    M_AXI_awaddr,
    M_AXI_awprot,
    M_AXI_awready,
    M_AXI_awvalid,
    M_AXI_bready,
    M_AXI_bresp,
    M_AXI_bvalid,
    M_AXI_rdata,
    M_AXI_rready,
    M_AXI_rresp,
    M_AXI_rvalid,
    M_AXI_wdata,
    M_AXI_wready,
    M_AXI_wstrb,
    M_AXI_wvalid,
    S_ACLK,
    S_ARESETN,
    S_AXI_araddr,
    S_AXI_arprot,
    S_AXI_arready,
    S_AXI_arvalid,
    S_AXI_awaddr,
    S_AXI_awprot,
    S_AXI_awready,
    S_AXI_awvalid,
    S_AXI_bready,
    S_AXI_bresp,
    S_AXI_bvalid,
    S_AXI_rdata,
    S_AXI_rready,
    S_AXI_rresp,
    S_AXI_rvalid,
    S_AXI_wdata,
    S_AXI_wready,
    S_AXI_wstrb,
    S_AXI_wvalid);
  input M_ACLK;
  input M_ARESETN;
  output [11:0]M_AXI_araddr;
  output [2:0]M_AXI_arprot;
  input M_AXI_arready;
  output M_AXI_arvalid;
  output [11:0]M_AXI_awaddr;
  output [2:0]M_AXI_awprot;
  input M_AXI_awready;
  output M_AXI_awvalid;
  output M_AXI_bready;
  input [1:0]M_AXI_bresp;
  input M_AXI_bvalid;
  input [31:0]M_AXI_rdata;
  output M_AXI_rready;
  input [1:0]M_AXI_rresp;
  input M_AXI_rvalid;
  output [31:0]M_AXI_wdata;
  input M_AXI_wready;
  output [3:0]M_AXI_wstrb;
  output M_AXI_wvalid;
  input S_ACLK;
  input S_ARESETN;
  input [31:0]S_AXI_araddr;
  input [2:0]S_AXI_arprot;
  output S_AXI_arready;
  input S_AXI_arvalid;
  input [31:0]S_AXI_awaddr;
  input [2:0]S_AXI_awprot;
  output S_AXI_awready;
  input S_AXI_awvalid;
  input S_AXI_bready;
  output [1:0]S_AXI_bresp;
  output S_AXI_bvalid;
  output [31:0]S_AXI_rdata;
  input S_AXI_rready;
  output [1:0]S_AXI_rresp;
  output S_AXI_rvalid;
  input [31:0]S_AXI_wdata;
  output S_AXI_wready;
  input [3:0]S_AXI_wstrb;
  input S_AXI_wvalid;

  wire M_ACLK_1;
  wire M_ARESETN_1;
  wire S_ACLK_1;
  wire S_ARESETN_1;
  wire [11:0]auto_cc_to_m07_couplers_ARADDR;
  wire [2:0]auto_cc_to_m07_couplers_ARPROT;
  wire auto_cc_to_m07_couplers_ARREADY;
  wire auto_cc_to_m07_couplers_ARVALID;
  wire [11:0]auto_cc_to_m07_couplers_AWADDR;
  wire [2:0]auto_cc_to_m07_couplers_AWPROT;
  wire auto_cc_to_m07_couplers_AWREADY;
  wire auto_cc_to_m07_couplers_AWVALID;
  wire auto_cc_to_m07_couplers_BREADY;
  wire [1:0]auto_cc_to_m07_couplers_BRESP;
  wire auto_cc_to_m07_couplers_BVALID;
  wire [31:0]auto_cc_to_m07_couplers_RDATA;
  wire auto_cc_to_m07_couplers_RREADY;
  wire [1:0]auto_cc_to_m07_couplers_RRESP;
  wire auto_cc_to_m07_couplers_RVALID;
  wire [31:0]auto_cc_to_m07_couplers_WDATA;
  wire auto_cc_to_m07_couplers_WREADY;
  wire [3:0]auto_cc_to_m07_couplers_WSTRB;
  wire auto_cc_to_m07_couplers_WVALID;
  wire [31:0]m07_couplers_to_auto_cc_ARADDR;
  wire [2:0]m07_couplers_to_auto_cc_ARPROT;
  wire m07_couplers_to_auto_cc_ARREADY;
  wire m07_couplers_to_auto_cc_ARVALID;
  wire [31:0]m07_couplers_to_auto_cc_AWADDR;
  wire [2:0]m07_couplers_to_auto_cc_AWPROT;
  wire m07_couplers_to_auto_cc_AWREADY;
  wire m07_couplers_to_auto_cc_AWVALID;
  wire m07_couplers_to_auto_cc_BREADY;
  wire [1:0]m07_couplers_to_auto_cc_BRESP;
  wire m07_couplers_to_auto_cc_BVALID;
  wire [31:0]m07_couplers_to_auto_cc_RDATA;
  wire m07_couplers_to_auto_cc_RREADY;
  wire [1:0]m07_couplers_to_auto_cc_RRESP;
  wire m07_couplers_to_auto_cc_RVALID;
  wire [31:0]m07_couplers_to_auto_cc_WDATA;
  wire m07_couplers_to_auto_cc_WREADY;
  wire [3:0]m07_couplers_to_auto_cc_WSTRB;
  wire m07_couplers_to_auto_cc_WVALID;

  assign M_ACLK_1 = M_ACLK;
  assign M_ARESETN_1 = M_ARESETN;
  assign M_AXI_araddr[11:0] = auto_cc_to_m07_couplers_ARADDR;
  assign M_AXI_arprot[2:0] = auto_cc_to_m07_couplers_ARPROT;
  assign M_AXI_arvalid = auto_cc_to_m07_couplers_ARVALID;
  assign M_AXI_awaddr[11:0] = auto_cc_to_m07_couplers_AWADDR;
  assign M_AXI_awprot[2:0] = auto_cc_to_m07_couplers_AWPROT;
  assign M_AXI_awvalid = auto_cc_to_m07_couplers_AWVALID;
  assign M_AXI_bready = auto_cc_to_m07_couplers_BREADY;
  assign M_AXI_rready = auto_cc_to_m07_couplers_RREADY;
  assign M_AXI_wdata[31:0] = auto_cc_to_m07_couplers_WDATA;
  assign M_AXI_wstrb[3:0] = auto_cc_to_m07_couplers_WSTRB;
  assign M_AXI_wvalid = auto_cc_to_m07_couplers_WVALID;
  assign S_ACLK_1 = S_ACLK;
  assign S_ARESETN_1 = S_ARESETN;
  assign S_AXI_arready = m07_couplers_to_auto_cc_ARREADY;
  assign S_AXI_awready = m07_couplers_to_auto_cc_AWREADY;
  assign S_AXI_bresp[1:0] = m07_couplers_to_auto_cc_BRESP;
  assign S_AXI_bvalid = m07_couplers_to_auto_cc_BVALID;
  assign S_AXI_rdata[31:0] = m07_couplers_to_auto_cc_RDATA;
  assign S_AXI_rresp[1:0] = m07_couplers_to_auto_cc_RRESP;
  assign S_AXI_rvalid = m07_couplers_to_auto_cc_RVALID;
  assign S_AXI_wready = m07_couplers_to_auto_cc_WREADY;
  assign auto_cc_to_m07_couplers_ARREADY = M_AXI_arready;
  assign auto_cc_to_m07_couplers_AWREADY = M_AXI_awready;
  assign auto_cc_to_m07_couplers_BRESP = M_AXI_bresp[1:0];
  assign auto_cc_to_m07_couplers_BVALID = M_AXI_bvalid;
  assign auto_cc_to_m07_couplers_RDATA = M_AXI_rdata[31:0];
  assign auto_cc_to_m07_couplers_RRESP = M_AXI_rresp[1:0];
  assign auto_cc_to_m07_couplers_RVALID = M_AXI_rvalid;
  assign auto_cc_to_m07_couplers_WREADY = M_AXI_wready;
  assign m07_couplers_to_auto_cc_ARADDR = S_AXI_araddr[31:0];
  assign m07_couplers_to_auto_cc_ARPROT = S_AXI_arprot[2:0];
  assign m07_couplers_to_auto_cc_ARVALID = S_AXI_arvalid;
  assign m07_couplers_to_auto_cc_AWADDR = S_AXI_awaddr[31:0];
  assign m07_couplers_to_auto_cc_AWPROT = S_AXI_awprot[2:0];
  assign m07_couplers_to_auto_cc_AWVALID = S_AXI_awvalid;
  assign m07_couplers_to_auto_cc_BREADY = S_AXI_bready;
  assign m07_couplers_to_auto_cc_RREADY = S_AXI_rready;
  assign m07_couplers_to_auto_cc_WDATA = S_AXI_wdata[31:0];
  assign m07_couplers_to_auto_cc_WSTRB = S_AXI_wstrb[3:0];
  assign m07_couplers_to_auto_cc_WVALID = S_AXI_wvalid;
  pfm_dynamic_auto_cc_8 auto_cc
       (.m_axi_aclk(M_ACLK_1),
        .m_axi_araddr(auto_cc_to_m07_couplers_ARADDR),
        .m_axi_aresetn(M_ARESETN_1),
        .m_axi_arprot(auto_cc_to_m07_couplers_ARPROT),
        .m_axi_arready(auto_cc_to_m07_couplers_ARREADY),
        .m_axi_arvalid(auto_cc_to_m07_couplers_ARVALID),
        .m_axi_awaddr(auto_cc_to_m07_couplers_AWADDR),
        .m_axi_awprot(auto_cc_to_m07_couplers_AWPROT),
        .m_axi_awready(auto_cc_to_m07_couplers_AWREADY),
        .m_axi_awvalid(auto_cc_to_m07_couplers_AWVALID),
        .m_axi_bready(auto_cc_to_m07_couplers_BREADY),
        .m_axi_bresp(auto_cc_to_m07_couplers_BRESP),
        .m_axi_bvalid(auto_cc_to_m07_couplers_BVALID),
        .m_axi_rdata(auto_cc_to_m07_couplers_RDATA),
        .m_axi_rready(auto_cc_to_m07_couplers_RREADY),
        .m_axi_rresp(auto_cc_to_m07_couplers_RRESP),
        .m_axi_rvalid(auto_cc_to_m07_couplers_RVALID),
        .m_axi_wdata(auto_cc_to_m07_couplers_WDATA),
        .m_axi_wready(auto_cc_to_m07_couplers_WREADY),
        .m_axi_wstrb(auto_cc_to_m07_couplers_WSTRB),
        .m_axi_wvalid(auto_cc_to_m07_couplers_WVALID),
        .s_axi_aclk(S_ACLK_1),
        .s_axi_araddr(m07_couplers_to_auto_cc_ARADDR[11:0]),
        .s_axi_aresetn(S_ARESETN_1),
        .s_axi_arprot(m07_couplers_to_auto_cc_ARPROT),
        .s_axi_arready(m07_couplers_to_auto_cc_ARREADY),
        .s_axi_arvalid(m07_couplers_to_auto_cc_ARVALID),
        .s_axi_awaddr(m07_couplers_to_auto_cc_AWADDR[11:0]),
        .s_axi_awprot(m07_couplers_to_auto_cc_AWPROT),
        .s_axi_awready(m07_couplers_to_auto_cc_AWREADY),
        .s_axi_awvalid(m07_couplers_to_auto_cc_AWVALID),
        .s_axi_bready(m07_couplers_to_auto_cc_BREADY),
        .s_axi_bresp(m07_couplers_to_auto_cc_BRESP),
        .s_axi_bvalid(m07_couplers_to_auto_cc_BVALID),
        .s_axi_rdata(m07_couplers_to_auto_cc_RDATA),
        .s_axi_rready(m07_couplers_to_auto_cc_RREADY),
        .s_axi_rresp(m07_couplers_to_auto_cc_RRESP),
        .s_axi_rvalid(m07_couplers_to_auto_cc_RVALID),
        .s_axi_wdata(m07_couplers_to_auto_cc_WDATA),
        .s_axi_wready(m07_couplers_to_auto_cc_WREADY),
        .s_axi_wstrb(m07_couplers_to_auto_cc_WSTRB),
        .s_axi_wvalid(m07_couplers_to_auto_cc_WVALID));
endmodule

module m08_couplers_imp_CTYQMI
   (M_ACLK,
    M_ARESETN,
    M_AXI_araddr,
    M_AXI_arprot,
    M_AXI_arready,
    M_AXI_arvalid,
    M_AXI_awaddr,
    M_AXI_awprot,
    M_AXI_awready,
    M_AXI_awvalid,
    M_AXI_bready,
    M_AXI_bresp,
    M_AXI_bvalid,
    M_AXI_rdata,
    M_AXI_rready,
    M_AXI_rresp,
    M_AXI_rvalid,
    M_AXI_wdata,
    M_AXI_wready,
    M_AXI_wstrb,
    M_AXI_wvalid,
    S_ACLK,
    S_ARESETN,
    S_AXI_araddr,
    S_AXI_arprot,
    S_AXI_arready,
    S_AXI_arvalid,
    S_AXI_awaddr,
    S_AXI_awprot,
    S_AXI_awready,
    S_AXI_awvalid,
    S_AXI_bready,
    S_AXI_bresp,
    S_AXI_bvalid,
    S_AXI_rdata,
    S_AXI_rready,
    S_AXI_rresp,
    S_AXI_rvalid,
    S_AXI_wdata,
    S_AXI_wready,
    S_AXI_wstrb,
    S_AXI_wvalid);
  input M_ACLK;
  input M_ARESETN;
  output [11:0]M_AXI_araddr;
  output [2:0]M_AXI_arprot;
  input M_AXI_arready;
  output M_AXI_arvalid;
  output [11:0]M_AXI_awaddr;
  output [2:0]M_AXI_awprot;
  input M_AXI_awready;
  output M_AXI_awvalid;
  output M_AXI_bready;
  input [1:0]M_AXI_bresp;
  input M_AXI_bvalid;
  input [31:0]M_AXI_rdata;
  output M_AXI_rready;
  input [1:0]M_AXI_rresp;
  input M_AXI_rvalid;
  output [31:0]M_AXI_wdata;
  input M_AXI_wready;
  output [3:0]M_AXI_wstrb;
  output M_AXI_wvalid;
  input S_ACLK;
  input S_ARESETN;
  input [31:0]S_AXI_araddr;
  input [2:0]S_AXI_arprot;
  output S_AXI_arready;
  input S_AXI_arvalid;
  input [31:0]S_AXI_awaddr;
  input [2:0]S_AXI_awprot;
  output S_AXI_awready;
  input S_AXI_awvalid;
  input S_AXI_bready;
  output [1:0]S_AXI_bresp;
  output S_AXI_bvalid;
  output [31:0]S_AXI_rdata;
  input S_AXI_rready;
  output [1:0]S_AXI_rresp;
  output S_AXI_rvalid;
  input [31:0]S_AXI_wdata;
  output S_AXI_wready;
  input [3:0]S_AXI_wstrb;
  input S_AXI_wvalid;

  wire M_ACLK_1;
  wire M_ARESETN_1;
  wire S_ACLK_1;
  wire S_ARESETN_1;
  wire [11:0]auto_cc_to_m08_couplers_ARADDR;
  wire [2:0]auto_cc_to_m08_couplers_ARPROT;
  wire auto_cc_to_m08_couplers_ARREADY;
  wire auto_cc_to_m08_couplers_ARVALID;
  wire [11:0]auto_cc_to_m08_couplers_AWADDR;
  wire [2:0]auto_cc_to_m08_couplers_AWPROT;
  wire auto_cc_to_m08_couplers_AWREADY;
  wire auto_cc_to_m08_couplers_AWVALID;
  wire auto_cc_to_m08_couplers_BREADY;
  wire [1:0]auto_cc_to_m08_couplers_BRESP;
  wire auto_cc_to_m08_couplers_BVALID;
  wire [31:0]auto_cc_to_m08_couplers_RDATA;
  wire auto_cc_to_m08_couplers_RREADY;
  wire [1:0]auto_cc_to_m08_couplers_RRESP;
  wire auto_cc_to_m08_couplers_RVALID;
  wire [31:0]auto_cc_to_m08_couplers_WDATA;
  wire auto_cc_to_m08_couplers_WREADY;
  wire [3:0]auto_cc_to_m08_couplers_WSTRB;
  wire auto_cc_to_m08_couplers_WVALID;
  wire [31:0]m08_couplers_to_auto_cc_ARADDR;
  wire [2:0]m08_couplers_to_auto_cc_ARPROT;
  wire m08_couplers_to_auto_cc_ARREADY;
  wire m08_couplers_to_auto_cc_ARVALID;
  wire [31:0]m08_couplers_to_auto_cc_AWADDR;
  wire [2:0]m08_couplers_to_auto_cc_AWPROT;
  wire m08_couplers_to_auto_cc_AWREADY;
  wire m08_couplers_to_auto_cc_AWVALID;
  wire m08_couplers_to_auto_cc_BREADY;
  wire [1:0]m08_couplers_to_auto_cc_BRESP;
  wire m08_couplers_to_auto_cc_BVALID;
  wire [31:0]m08_couplers_to_auto_cc_RDATA;
  wire m08_couplers_to_auto_cc_RREADY;
  wire [1:0]m08_couplers_to_auto_cc_RRESP;
  wire m08_couplers_to_auto_cc_RVALID;
  wire [31:0]m08_couplers_to_auto_cc_WDATA;
  wire m08_couplers_to_auto_cc_WREADY;
  wire [3:0]m08_couplers_to_auto_cc_WSTRB;
  wire m08_couplers_to_auto_cc_WVALID;

  assign M_ACLK_1 = M_ACLK;
  assign M_ARESETN_1 = M_ARESETN;
  assign M_AXI_araddr[11:0] = auto_cc_to_m08_couplers_ARADDR;
  assign M_AXI_arprot[2:0] = auto_cc_to_m08_couplers_ARPROT;
  assign M_AXI_arvalid = auto_cc_to_m08_couplers_ARVALID;
  assign M_AXI_awaddr[11:0] = auto_cc_to_m08_couplers_AWADDR;
  assign M_AXI_awprot[2:0] = auto_cc_to_m08_couplers_AWPROT;
  assign M_AXI_awvalid = auto_cc_to_m08_couplers_AWVALID;
  assign M_AXI_bready = auto_cc_to_m08_couplers_BREADY;
  assign M_AXI_rready = auto_cc_to_m08_couplers_RREADY;
  assign M_AXI_wdata[31:0] = auto_cc_to_m08_couplers_WDATA;
  assign M_AXI_wstrb[3:0] = auto_cc_to_m08_couplers_WSTRB;
  assign M_AXI_wvalid = auto_cc_to_m08_couplers_WVALID;
  assign S_ACLK_1 = S_ACLK;
  assign S_ARESETN_1 = S_ARESETN;
  assign S_AXI_arready = m08_couplers_to_auto_cc_ARREADY;
  assign S_AXI_awready = m08_couplers_to_auto_cc_AWREADY;
  assign S_AXI_bresp[1:0] = m08_couplers_to_auto_cc_BRESP;
  assign S_AXI_bvalid = m08_couplers_to_auto_cc_BVALID;
  assign S_AXI_rdata[31:0] = m08_couplers_to_auto_cc_RDATA;
  assign S_AXI_rresp[1:0] = m08_couplers_to_auto_cc_RRESP;
  assign S_AXI_rvalid = m08_couplers_to_auto_cc_RVALID;
  assign S_AXI_wready = m08_couplers_to_auto_cc_WREADY;
  assign auto_cc_to_m08_couplers_ARREADY = M_AXI_arready;
  assign auto_cc_to_m08_couplers_AWREADY = M_AXI_awready;
  assign auto_cc_to_m08_couplers_BRESP = M_AXI_bresp[1:0];
  assign auto_cc_to_m08_couplers_BVALID = M_AXI_bvalid;
  assign auto_cc_to_m08_couplers_RDATA = M_AXI_rdata[31:0];
  assign auto_cc_to_m08_couplers_RRESP = M_AXI_rresp[1:0];
  assign auto_cc_to_m08_couplers_RVALID = M_AXI_rvalid;
  assign auto_cc_to_m08_couplers_WREADY = M_AXI_wready;
  assign m08_couplers_to_auto_cc_ARADDR = S_AXI_araddr[31:0];
  assign m08_couplers_to_auto_cc_ARPROT = S_AXI_arprot[2:0];
  assign m08_couplers_to_auto_cc_ARVALID = S_AXI_arvalid;
  assign m08_couplers_to_auto_cc_AWADDR = S_AXI_awaddr[31:0];
  assign m08_couplers_to_auto_cc_AWPROT = S_AXI_awprot[2:0];
  assign m08_couplers_to_auto_cc_AWVALID = S_AXI_awvalid;
  assign m08_couplers_to_auto_cc_BREADY = S_AXI_bready;
  assign m08_couplers_to_auto_cc_RREADY = S_AXI_rready;
  assign m08_couplers_to_auto_cc_WDATA = S_AXI_wdata[31:0];
  assign m08_couplers_to_auto_cc_WSTRB = S_AXI_wstrb[3:0];
  assign m08_couplers_to_auto_cc_WVALID = S_AXI_wvalid;
  pfm_dynamic_auto_cc_9 auto_cc
       (.m_axi_aclk(M_ACLK_1),
        .m_axi_araddr(auto_cc_to_m08_couplers_ARADDR),
        .m_axi_aresetn(M_ARESETN_1),
        .m_axi_arprot(auto_cc_to_m08_couplers_ARPROT),
        .m_axi_arready(auto_cc_to_m08_couplers_ARREADY),
        .m_axi_arvalid(auto_cc_to_m08_couplers_ARVALID),
        .m_axi_awaddr(auto_cc_to_m08_couplers_AWADDR),
        .m_axi_awprot(auto_cc_to_m08_couplers_AWPROT),
        .m_axi_awready(auto_cc_to_m08_couplers_AWREADY),
        .m_axi_awvalid(auto_cc_to_m08_couplers_AWVALID),
        .m_axi_bready(auto_cc_to_m08_couplers_BREADY),
        .m_axi_bresp(auto_cc_to_m08_couplers_BRESP),
        .m_axi_bvalid(auto_cc_to_m08_couplers_BVALID),
        .m_axi_rdata(auto_cc_to_m08_couplers_RDATA),
        .m_axi_rready(auto_cc_to_m08_couplers_RREADY),
        .m_axi_rresp(auto_cc_to_m08_couplers_RRESP),
        .m_axi_rvalid(auto_cc_to_m08_couplers_RVALID),
        .m_axi_wdata(auto_cc_to_m08_couplers_WDATA),
        .m_axi_wready(auto_cc_to_m08_couplers_WREADY),
        .m_axi_wstrb(auto_cc_to_m08_couplers_WSTRB),
        .m_axi_wvalid(auto_cc_to_m08_couplers_WVALID),
        .s_axi_aclk(S_ACLK_1),
        .s_axi_araddr(m08_couplers_to_auto_cc_ARADDR[11:0]),
        .s_axi_aresetn(S_ARESETN_1),
        .s_axi_arprot(m08_couplers_to_auto_cc_ARPROT),
        .s_axi_arready(m08_couplers_to_auto_cc_ARREADY),
        .s_axi_arvalid(m08_couplers_to_auto_cc_ARVALID),
        .s_axi_awaddr(m08_couplers_to_auto_cc_AWADDR[11:0]),
        .s_axi_awprot(m08_couplers_to_auto_cc_AWPROT),
        .s_axi_awready(m08_couplers_to_auto_cc_AWREADY),
        .s_axi_awvalid(m08_couplers_to_auto_cc_AWVALID),
        .s_axi_bready(m08_couplers_to_auto_cc_BREADY),
        .s_axi_bresp(m08_couplers_to_auto_cc_BRESP),
        .s_axi_bvalid(m08_couplers_to_auto_cc_BVALID),
        .s_axi_rdata(m08_couplers_to_auto_cc_RDATA),
        .s_axi_rready(m08_couplers_to_auto_cc_RREADY),
        .s_axi_rresp(m08_couplers_to_auto_cc_RRESP),
        .s_axi_rvalid(m08_couplers_to_auto_cc_RVALID),
        .s_axi_wdata(m08_couplers_to_auto_cc_WDATA),
        .s_axi_wready(m08_couplers_to_auto_cc_WREADY),
        .s_axi_wstrb(m08_couplers_to_auto_cc_WSTRB),
        .s_axi_wvalid(m08_couplers_to_auto_cc_WVALID));
endmodule

(* CORE_GENERATION_INFO = "pfm_dynamic,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=pfm_dynamic,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=55,numReposBlks=39,numNonXlnxBlks=0,numHierBlks=16,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=0,numPkgbdBlks=2,bdsource=Vitis,synth_mode=OOC_per_IP}" *) (* HW_HANDOFF = "pfm_dynamic.hwdef" *) 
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

  wire [0:0]ARESETN_1;
  wire [31:0]axi_clock_converter_0_M_AXI_ARADDR;
  wire [1:0]axi_clock_converter_0_M_AXI_ARBURST;
  wire [3:0]axi_clock_converter_0_M_AXI_ARCACHE;
  wire [7:0]axi_clock_converter_0_M_AXI_ARLEN;
  wire [0:0]axi_clock_converter_0_M_AXI_ARLOCK;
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
  wire [0:0]axi_clock_converter_0_M_AXI_AWLOCK;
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
  wire [31:0]axi_register_slice_0_M_AXI_ARADDR;
  wire [1:0]axi_register_slice_0_M_AXI_ARBURST;
  wire [3:0]axi_register_slice_0_M_AXI_ARCACHE;
  wire [7:0]axi_register_slice_0_M_AXI_ARLEN;
  wire [0:0]axi_register_slice_0_M_AXI_ARLOCK;
  wire [2:0]axi_register_slice_0_M_AXI_ARPROT;
  wire [3:0]axi_register_slice_0_M_AXI_ARQOS;
  wire axi_register_slice_0_M_AXI_ARREADY;
  wire [3:0]axi_register_slice_0_M_AXI_ARREGION;
  wire [2:0]axi_register_slice_0_M_AXI_ARSIZE;
  wire axi_register_slice_0_M_AXI_ARVALID;
  wire [31:0]axi_register_slice_0_M_AXI_AWADDR;
  wire [1:0]axi_register_slice_0_M_AXI_AWBURST;
  wire [3:0]axi_register_slice_0_M_AXI_AWCACHE;
  wire [7:0]axi_register_slice_0_M_AXI_AWLEN;
  wire [0:0]axi_register_slice_0_M_AXI_AWLOCK;
  wire [2:0]axi_register_slice_0_M_AXI_AWPROT;
  wire [3:0]axi_register_slice_0_M_AXI_AWQOS;
  wire axi_register_slice_0_M_AXI_AWREADY;
  wire [3:0]axi_register_slice_0_M_AXI_AWREGION;
  wire [2:0]axi_register_slice_0_M_AXI_AWSIZE;
  wire axi_register_slice_0_M_AXI_AWVALID;
  wire axi_register_slice_0_M_AXI_BREADY;
  wire [1:0]axi_register_slice_0_M_AXI_BRESP;
  wire axi_register_slice_0_M_AXI_BVALID;
  wire [511:0]axi_register_slice_0_M_AXI_RDATA;
  wire axi_register_slice_0_M_AXI_RLAST;
  wire axi_register_slice_0_M_AXI_RREADY;
  wire [1:0]axi_register_slice_0_M_AXI_RRESP;
  wire axi_register_slice_0_M_AXI_RVALID;
  wire [511:0]axi_register_slice_0_M_AXI_WDATA;
  wire axi_register_slice_0_M_AXI_WLAST;
  wire axi_register_slice_0_M_AXI_WREADY;
  wire [63:0]axi_register_slice_0_M_AXI_WSTRB;
  wire axi_register_slice_0_M_AXI_WVALID;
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
  wire [31:0]axil_intc_M05_AXI_ARADDR;
  wire axil_intc_M05_AXI_ARREADY;
  wire axil_intc_M05_AXI_ARVALID;
  wire [31:0]axil_intc_M05_AXI_AWADDR;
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
  wire [0:0]aximm_master_0_M_AXIMM_ARLOCK;
  wire [2:0]aximm_master_0_M_AXIMM_ARPROT;
  wire [3:0]aximm_master_0_M_AXIMM_ARQOS;
  wire [0:0]aximm_master_0_M_AXIMM_ARREADY;
  wire [2:0]aximm_master_0_M_AXIMM_ARSIZE;
  wire [0:0]aximm_master_0_M_AXIMM_ARVALID;
  wire [31:0]aximm_master_0_M_AXIMM_AWADDR;
  wire [1:0]aximm_master_0_M_AXIMM_AWBURST;
  wire [3:0]aximm_master_0_M_AXIMM_AWCACHE;
  wire [0:0]aximm_master_0_M_AXIMM_AWLEN;
  wire [0:0]aximm_master_0_M_AXIMM_AWLOCK;
  wire [2:0]aximm_master_0_M_AXIMM_AWPROT;
  wire [3:0]aximm_master_0_M_AXIMM_AWQOS;
  wire [0:0]aximm_master_0_M_AXIMM_AWREADY;
  wire [2:0]aximm_master_0_M_AXIMM_AWSIZE;
  wire [0:0]aximm_master_0_M_AXIMM_AWVALID;
  wire [0:0]aximm_master_0_M_AXIMM_BREADY;
  wire [1:0]aximm_master_0_M_AXIMM_BRESP;
  wire [0:0]aximm_master_0_M_AXIMM_BUSER;
  wire [0:0]aximm_master_0_M_AXIMM_BVALID;
  wire [511:0]aximm_master_0_M_AXIMM_RDATA;
  wire [0:0]aximm_master_0_M_AXIMM_RLAST;
  wire [0:0]aximm_master_0_M_AXIMM_RREADY;
  wire [1:0]aximm_master_0_M_AXIMM_RRESP;
  wire [0:0]aximm_master_0_M_AXIMM_RVALID;
  wire [511:0]aximm_master_0_M_AXIMM_WDATA;
  wire [0:0]aximm_master_0_M_AXIMM_WLAST;
  wire [0:0]aximm_master_0_M_AXIMM_WREADY;
  wire [0:0]aximm_master_0_M_AXIMM_WSTRB;
  wire [0:0]aximm_master_0_M_AXIMM_WVALID;
  wire bscan_BSCANID_EN;
  wire bscan_CAPTURE;
  wire bscan_DRCK;
  wire bscan_RESET;
  wire bscan_RUNTEST;
  wire bscan_SEL;
  wire bscan_SHIFT;
  wire bscan_TCK;
  wire bscan_TDI;
  wire bscan_TDO;
  wire bscan_TMS;
  wire bscan_UPDATE;
  wire clkwiz_kernel_clk_out1_1_1;
  wire ddr0_resetn_1;
  wire ddr_clk_1;
  wire mae2p_dcm1_dcm_af;
  wire [15:0]mae2p_dcm1_dcm_mdata;
  wire mae2p_dcm1_dcm_meop;
  wire mae2p_dcm1_dcm_msop;
  wire [3:0]mae2p_dcm1_dcm_mtype;
  wire mae2p_dcm1_dcm_vld;
  wire [0:0]mae2p_icsb_1_icsb_af;
  wire [0:0]mae2p_icsb_1_icsb_chan;
  wire [1023:0]mae2p_icsb_1_icsb_data;
  wire mae2p_icsb_1_icsb_eop;
  wire [6:0]mae2p_icsb_1_icsb_eop_mty;
  wire [1:0]mae2p_icsb_1_icsb_err;
  wire mae2p_icsb_1_icsb_sop;
  wire mae2p_icsb_1_icsb_vld;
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
  wire [0:0]memory_subsystem_M00_AXI_ARVALID;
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
  wire [0:0]memory_subsystem_M00_AXI_AWVALID;
  wire [0:0]memory_subsystem_M00_AXI_BREADY;
  wire [1:0]memory_subsystem_M00_AXI_BRESP;
  wire memory_subsystem_M00_AXI_BVALID;
  wire [511:0]memory_subsystem_M00_AXI_RDATA;
  wire memory_subsystem_M00_AXI_RLAST;
  wire [0:0]memory_subsystem_M00_AXI_RREADY;
  wire [1:0]memory_subsystem_M00_AXI_RRESP;
  wire memory_subsystem_M00_AXI_RVALID;
  wire memory_subsystem_M00_AXI_WDATA;
  wire [0:0]memory_subsystem_M00_AXI_WLAST;
  wire memory_subsystem_M00_AXI_WREADY;
  wire memory_subsystem_M00_AXI_WSTRB;
  wire [0:0]memory_subsystem_M00_AXI_WVALID;
  wire [31:0]mgmt_cfg_axil_1_ARADDR;
  wire [2:0]mgmt_cfg_axil_1_ARPROT;
  wire [0:0]mgmt_cfg_axil_1_ARREADY;
  wire [0:0]mgmt_cfg_axil_1_ARVALID;
  wire [31:0]mgmt_cfg_axil_1_AWADDR;
  wire [2:0]mgmt_cfg_axil_1_AWPROT;
  wire [0:0]mgmt_cfg_axil_1_AWREADY;
  wire [0:0]mgmt_cfg_axil_1_AWVALID;
  wire [0:0]mgmt_cfg_axil_1_BREADY;
  wire [1:0]mgmt_cfg_axil_1_BRESP;
  wire [0:0]mgmt_cfg_axil_1_BVALID;
  wire [31:0]mgmt_cfg_axil_1_RDATA;
  wire [0:0]mgmt_cfg_axil_1_RREADY;
  wire [1:0]mgmt_cfg_axil_1_RRESP;
  wire [0:0]mgmt_cfg_axil_1_RVALID;
  wire [31:0]mgmt_cfg_axil_1_WDATA;
  wire [0:0]mgmt_cfg_axil_1_WREADY;
  wire [3:0]mgmt_cfg_axil_1_WSTRB;
  wire [0:0]mgmt_cfg_axil_1_WVALID;
  wire [0:0]p2mae_icsb1_icsb_af;
  wire [0:0]p2mae_icsb1_icsb_chan;
  wire [1023:0]p2mae_icsb1_icsb_data;
  wire p2mae_icsb1_icsb_eop;
  wire [6:0]p2mae_icsb1_icsb_eop_mty;
  wire [1:0]p2mae_icsb1_icsb_err;
  wire p2mae_icsb1_icsb_sop;
  wire p2mae_icsb1_icsb_vld;
  wire [5:0]p2mae_rd_notify_1_notify_msg;
  wire p2mae_rd_notify_1_notify_vld;
  wire [19:0]p2mae_wr_notify1_notify_msg;
  wire p2mae_wr_notify1_notify_vld;
  wire [1:0]p2vnr_icsb1_icsb_af;
  wire [0:0]p2vnr_icsb1_icsb_chan;
  wire [511:0]p2vnr_icsb1_icsb_data;
  wire p2vnr_icsb1_icsb_eop;
  wire [5:0]p2vnr_icsb1_icsb_eop_mty;
  wire [1:0]p2vnr_icsb1_icsb_err;
  wire p2vnr_icsb1_icsb_sop;
  wire p2vnr_icsb1_icsb_vld;
  wire [5:0]p2vnr_rd_notify_1_notify_msg;
  wire p2vnr_rd_notify_1_notify_vld;
  wire [19:0]p2vnr_wr_notify1_notify_msg;
  wire p2vnr_wr_notify1_notify_vld;
  wire [0:0]p2vnt_icsb1_icsb_af;
  wire [0:0]p2vnt_icsb1_icsb_chan;
  wire [511:0]p2vnt_icsb1_icsb_data;
  wire p2vnt_icsb1_icsb_eop;
  wire [5:0]p2vnt_icsb1_icsb_eop_mty;
  wire [1:0]p2vnt_icsb1_icsb_err;
  wire p2vnt_icsb1_icsb_sop;
  wire p2vnt_icsb1_icsb_vld;
  wire [5:0]p2vnt_rd_notify_1_notify_msg;
  wire p2vnt_rd_notify_1_notify_vld;
  wire [19:0]p2vnt_wr_notify1_notify_msg;
  wire p2vnt_wr_notify1_notify_vld;
  wire plugin_cfg_aclk_1;
  wire plugin_clk_locked_1;
  wire plugin_clk_locked_2;
  wire plugin_firewall_ip2intc_irpt;
  wire plugin_firewall_mi_r_error;
  wire plugin_firewall_mi_w_error;
  wire [0:0]psreset_gate_pr_kernel_peripheral_aresetn;
  wire [0:0]psreset_gate_pr_shell_ddr_interconnect_aresetn;
  wire reset_kernel_pr_1;
  wire [0:0]reset_kernel_pr_plugin_rstn;
  wire [31:0]shell_ddr_reverse_firewall_M_AXI_ARADDR;
  wire [1:0]shell_ddr_reverse_firewall_M_AXI_ARBURST;
  wire [3:0]shell_ddr_reverse_firewall_M_AXI_ARCACHE;
  wire [7:0]shell_ddr_reverse_firewall_M_AXI_ARLEN;
  wire [0:0]shell_ddr_reverse_firewall_M_AXI_ARLOCK;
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
  wire [0:0]shell_ddr_reverse_firewall_M_AXI_AWLOCK;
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
  wire slice_clk_1;
  wire slice_clk_locked_1;
  wire [0:0]slice_rstn_1;
  wire softhub_rst_n_1;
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
  wire util_reduced_logic_0_Res;
  wire util_reduced_logic_1_Res;
  wire vnr2p_dcm1_dcm_af;
  wire [15:0]vnr2p_dcm1_dcm_mdata;
  wire vnr2p_dcm1_dcm_meop;
  wire vnr2p_dcm1_dcm_msop;
  wire [3:0]vnr2p_dcm1_dcm_mtype;
  wire vnr2p_dcm1_dcm_vld;
  wire [0:0]vnr2p_icsb_1_icsb_af;
  wire [0:0]vnr2p_icsb_1_icsb_chan;
  wire [511:0]vnr2p_icsb_1_icsb_data;
  wire vnr2p_icsb_1_icsb_eop;
  wire [5:0]vnr2p_icsb_1_icsb_eop_mty;
  wire [1:0]vnr2p_icsb_1_icsb_err;
  wire vnr2p_icsb_1_icsb_sop;
  wire vnr2p_icsb_1_icsb_vld;
  wire vnt2p_dcm1_dcm_af;
  wire [15:0]vnt2p_dcm1_dcm_mdata;
  wire vnt2p_dcm1_dcm_meop;
  wire vnt2p_dcm1_dcm_msop;
  wire [3:0]vnt2p_dcm1_dcm_mtype;
  wire vnt2p_dcm1_dcm_vld;
  wire [0:0]vnt2p_icsb_1_icsb_af;
  wire [0:0]vnt2p_icsb_1_icsb_chan;
  wire [511:0]vnt2p_icsb_1_icsb_data;
  wire vnt2p_icsb_1_icsb_eop;
  wire [5:0]vnt2p_icsb_1_icsb_eop_mty;
  wire [1:0]vnt2p_icsb_1_icsb_err;
  wire vnt2p_icsb_1_icsb_sop;
  wire vnt2p_icsb_1_icsb_vld;
  wire [511:0]vnt2p_kernel0_TDATA;
  wire [63:0]vnt2p_kernel0_TKEEP;
  wire vnt2p_kernel0_TLAST;
  wire vnt2p_kernel0_TREADY;
  wire vnt2p_kernel0_TVALID;
  wire [2:0]xlconcat_0_dout;
  wire [2:0]xlconcat_1_dout;

  assign axi_register_slice_0_M_AXI_ARREADY = shell_ddr_M00_AXI_arready;
  assign axi_register_slice_0_M_AXI_AWREADY = shell_ddr_M00_AXI_awready;
  assign axi_register_slice_0_M_AXI_BRESP = shell_ddr_M00_AXI_bresp[1:0];
  assign axi_register_slice_0_M_AXI_BVALID = shell_ddr_M00_AXI_bvalid;
  assign axi_register_slice_0_M_AXI_RDATA = shell_ddr_M00_AXI_rdata[511:0];
  assign axi_register_slice_0_M_AXI_RLAST = shell_ddr_M00_AXI_rlast;
  assign axi_register_slice_0_M_AXI_RRESP = shell_ddr_M00_AXI_rresp[1:0];
  assign axi_register_slice_0_M_AXI_RVALID = shell_ddr_M00_AXI_rvalid;
  assign axi_register_slice_0_M_AXI_WREADY = shell_ddr_M00_AXI_wready;
  assign bscan_BSCANID_EN = m0_bscan_bscanid_en;
  assign bscan_CAPTURE = m0_bscan_capture;
  assign bscan_DRCK = m0_bscan_drck;
  assign bscan_RESET = m0_bscan_reset;
  assign bscan_RUNTEST = m0_bscan_runtest;
  assign bscan_SEL = m0_bscan_sel;
  assign bscan_SHIFT = m0_bscan_shift;
  assign bscan_TCK = m0_bscan_tck;
  assign bscan_TDI = m0_bscan_tdi;
  assign bscan_TMS = m0_bscan_tms;
  assign bscan_UPDATE = m0_bscan_update;
  assign clkwiz_kernel_clk_out1_1_1 = clkwiz_kernel_clk_out1;
  assign ddr0_resetn_1 = ddr0_resetn;
  assign ddr_clk_1 = ddr0_clk;
  assign m0_bscan_tdo = bscan_TDO;
  assign mae2p_dcm1_dcm_af = mae2p_dcm_dcm_af;
  assign mae2p_dcm_dcm_mdata[15:0] = mae2p_dcm1_dcm_mdata;
  assign mae2p_dcm_dcm_meop = mae2p_dcm1_dcm_meop;
  assign mae2p_dcm_dcm_msop = mae2p_dcm1_dcm_msop;
  assign mae2p_dcm_dcm_mtype[3:0] = mae2p_dcm1_dcm_mtype;
  assign mae2p_dcm_dcm_vld = mae2p_dcm1_dcm_vld;
  assign mae2p_icsb_1_icsb_chan = mae2p_icsb_icsb_chan[0];
  assign mae2p_icsb_1_icsb_data = mae2p_icsb_icsb_data[1023:0];
  assign mae2p_icsb_1_icsb_eop = mae2p_icsb_icsb_eop;
  assign mae2p_icsb_1_icsb_eop_mty = mae2p_icsb_icsb_eop_mty[6:0];
  assign mae2p_icsb_1_icsb_err = mae2p_icsb_icsb_err[1:0];
  assign mae2p_icsb_1_icsb_sop = mae2p_icsb_icsb_sop;
  assign mae2p_icsb_1_icsb_vld = mae2p_icsb_icsb_vld;
  assign mae2p_icsb_icsb_af[0] = mae2p_icsb_1_icsb_af;
  assign mgmt_cfg_axil_1_ARADDR = plugin_cfg_axil_araddr[31:0];
  assign mgmt_cfg_axil_1_ARPROT = plugin_cfg_axil_arprot[2:0];
  assign mgmt_cfg_axil_1_ARVALID = plugin_cfg_axil_arvalid[0];
  assign mgmt_cfg_axil_1_AWADDR = plugin_cfg_axil_awaddr[31:0];
  assign mgmt_cfg_axil_1_AWPROT = plugin_cfg_axil_awprot[2:0];
  assign mgmt_cfg_axil_1_AWVALID = plugin_cfg_axil_awvalid[0];
  assign mgmt_cfg_axil_1_BREADY = plugin_cfg_axil_bready[0];
  assign mgmt_cfg_axil_1_RREADY = plugin_cfg_axil_rready[0];
  assign mgmt_cfg_axil_1_WDATA = plugin_cfg_axil_wdata[31:0];
  assign mgmt_cfg_axil_1_WSTRB = plugin_cfg_axil_wstrb[3:0];
  assign mgmt_cfg_axil_1_WVALID = plugin_cfg_axil_wvalid[0];
  assign p2mae_icsb1_icsb_af = p2mae_icsb_icsb_af[0];
  assign p2mae_icsb_icsb_chan[0] = p2mae_icsb1_icsb_chan;
  assign p2mae_icsb_icsb_data[1023:0] = p2mae_icsb1_icsb_data;
  assign p2mae_icsb_icsb_eop = p2mae_icsb1_icsb_eop;
  assign p2mae_icsb_icsb_eop_mty[6:0] = p2mae_icsb1_icsb_eop_mty;
  assign p2mae_icsb_icsb_err[1:0] = p2mae_icsb1_icsb_err;
  assign p2mae_icsb_icsb_sop = p2mae_icsb1_icsb_sop;
  assign p2mae_icsb_icsb_vld = p2mae_icsb1_icsb_vld;
  assign p2mae_rd_notify_1_notify_msg = p2mae_rd_notify_notify_msg[5:0];
  assign p2mae_rd_notify_1_notify_vld = p2mae_rd_notify_notify_vld;
  assign p2mae_wr_notify_notify_msg[19:0] = p2mae_wr_notify1_notify_msg;
  assign p2mae_wr_notify_notify_vld = p2mae_wr_notify1_notify_vld;
  assign p2vnr_icsb1_icsb_af = p2vnr_icsb_icsb_af[1:0];
  assign p2vnr_icsb_icsb_chan[0] = p2vnr_icsb1_icsb_chan;
  assign p2vnr_icsb_icsb_data[511:0] = p2vnr_icsb1_icsb_data;
  assign p2vnr_icsb_icsb_eop = p2vnr_icsb1_icsb_eop;
  assign p2vnr_icsb_icsb_eop_mty[5:0] = p2vnr_icsb1_icsb_eop_mty;
  assign p2vnr_icsb_icsb_err[1:0] = p2vnr_icsb1_icsb_err;
  assign p2vnr_icsb_icsb_sop = p2vnr_icsb1_icsb_sop;
  assign p2vnr_icsb_icsb_vld = p2vnr_icsb1_icsb_vld;
  assign p2vnr_rd_notify_1_notify_msg = p2vnr_rd_notify_notify_msg[5:0];
  assign p2vnr_rd_notify_1_notify_vld = p2vnr_rd_notify_notify_vld;
  assign p2vnr_wr_notify_notify_msg[19:0] = p2vnr_wr_notify1_notify_msg;
  assign p2vnr_wr_notify_notify_vld = p2vnr_wr_notify1_notify_vld;
  assign p2vnt_icsb1_icsb_af = p2vnt_icsb_icsb_af[0];
  assign p2vnt_icsb_icsb_chan[0] = p2vnt_icsb1_icsb_chan;
  assign p2vnt_icsb_icsb_data[511:0] = p2vnt_icsb1_icsb_data;
  assign p2vnt_icsb_icsb_eop = p2vnt_icsb1_icsb_eop;
  assign p2vnt_icsb_icsb_eop_mty[5:0] = p2vnt_icsb1_icsb_eop_mty;
  assign p2vnt_icsb_icsb_err[1:0] = p2vnt_icsb1_icsb_err;
  assign p2vnt_icsb_icsb_sop = p2vnt_icsb1_icsb_sop;
  assign p2vnt_icsb_icsb_vld = p2vnt_icsb1_icsb_vld;
  assign p2vnt_rd_notify_1_notify_msg = p2vnt_rd_notify_notify_msg[5:0];
  assign p2vnt_rd_notify_1_notify_vld = p2vnt_rd_notify_notify_vld;
  assign p2vnt_wr_notify_notify_msg[19:0] = p2vnt_wr_notify1_notify_msg;
  assign p2vnt_wr_notify_notify_vld = p2vnt_wr_notify1_notify_vld;
  assign plugin_cfg_aclk_1 = plugin_axil_aclk;
  assign plugin_cfg_axil_arready[0] = mgmt_cfg_axil_1_ARREADY;
  assign plugin_cfg_axil_awready[0] = mgmt_cfg_axil_1_AWREADY;
  assign plugin_cfg_axil_bresp[1:0] = mgmt_cfg_axil_1_BRESP;
  assign plugin_cfg_axil_bvalid[0] = mgmt_cfg_axil_1_BVALID;
  assign plugin_cfg_axil_rdata[31:0] = mgmt_cfg_axil_1_RDATA;
  assign plugin_cfg_axil_rresp[1:0] = mgmt_cfg_axil_1_RRESP;
  assign plugin_cfg_axil_rvalid[0] = mgmt_cfg_axil_1_RVALID;
  assign plugin_cfg_axil_wready[0] = mgmt_cfg_axil_1_WREADY;
  assign plugin_clk_locked_1 = axil_clk_locked;
  assign plugin_clk_locked_2 = plugin_clk_locked;
  assign plugin_fw_intr = util_reduced_logic_1_Res;
  assign reset_kernel_pr_1 = reset_kernel_pr;
  assign shell_ddr_M00_AXI_araddr[31:0] = axi_register_slice_0_M_AXI_ARADDR;
  assign shell_ddr_M00_AXI_arburst[1:0] = axi_register_slice_0_M_AXI_ARBURST;
  assign shell_ddr_M00_AXI_arcache[3:0] = axi_register_slice_0_M_AXI_ARCACHE;
  assign shell_ddr_M00_AXI_arlen[7:0] = axi_register_slice_0_M_AXI_ARLEN;
  assign shell_ddr_M00_AXI_arlock[0] = axi_register_slice_0_M_AXI_ARLOCK;
  assign shell_ddr_M00_AXI_arprot[2:0] = axi_register_slice_0_M_AXI_ARPROT;
  assign shell_ddr_M00_AXI_arqos[3:0] = axi_register_slice_0_M_AXI_ARQOS;
  assign shell_ddr_M00_AXI_arregion[3:0] = axi_register_slice_0_M_AXI_ARREGION;
  assign shell_ddr_M00_AXI_arsize[2:0] = axi_register_slice_0_M_AXI_ARSIZE;
  assign shell_ddr_M00_AXI_arvalid = axi_register_slice_0_M_AXI_ARVALID;
  assign shell_ddr_M00_AXI_awaddr[31:0] = axi_register_slice_0_M_AXI_AWADDR;
  assign shell_ddr_M00_AXI_awburst[1:0] = axi_register_slice_0_M_AXI_AWBURST;
  assign shell_ddr_M00_AXI_awcache[3:0] = axi_register_slice_0_M_AXI_AWCACHE;
  assign shell_ddr_M00_AXI_awlen[7:0] = axi_register_slice_0_M_AXI_AWLEN;
  assign shell_ddr_M00_AXI_awlock[0] = axi_register_slice_0_M_AXI_AWLOCK;
  assign shell_ddr_M00_AXI_awprot[2:0] = axi_register_slice_0_M_AXI_AWPROT;
  assign shell_ddr_M00_AXI_awqos[3:0] = axi_register_slice_0_M_AXI_AWQOS;
  assign shell_ddr_M00_AXI_awregion[3:0] = axi_register_slice_0_M_AXI_AWREGION;
  assign shell_ddr_M00_AXI_awsize[2:0] = axi_register_slice_0_M_AXI_AWSIZE;
  assign shell_ddr_M00_AXI_awvalid = axi_register_slice_0_M_AXI_AWVALID;
  assign shell_ddr_M00_AXI_bready = axi_register_slice_0_M_AXI_BREADY;
  assign shell_ddr_M00_AXI_rready = axi_register_slice_0_M_AXI_RREADY;
  assign shell_ddr_M00_AXI_wdata[511:0] = axi_register_slice_0_M_AXI_WDATA;
  assign shell_ddr_M00_AXI_wlast = axi_register_slice_0_M_AXI_WLAST;
  assign shell_ddr_M00_AXI_wstrb[63:0] = axi_register_slice_0_M_AXI_WSTRB;
  assign shell_ddr_M00_AXI_wvalid = axi_register_slice_0_M_AXI_WVALID;
  assign shell_ddr_reverse_fw_intr = util_reduced_logic_0_Res;
  assign slice_clk_1 = slice_clk;
  assign slice_clk_locked_1 = slice_clk_locked;
  assign softhub_rst_n_1 = softhub_rst_n;
  assign vnr2p_dcm1_dcm_af = vnr2p_dcm_dcm_af;
  assign vnr2p_dcm_dcm_mdata[15:0] = vnr2p_dcm1_dcm_mdata;
  assign vnr2p_dcm_dcm_meop = vnr2p_dcm1_dcm_meop;
  assign vnr2p_dcm_dcm_msop = vnr2p_dcm1_dcm_msop;
  assign vnr2p_dcm_dcm_mtype[3:0] = vnr2p_dcm1_dcm_mtype;
  assign vnr2p_dcm_dcm_vld = vnr2p_dcm1_dcm_vld;
  assign vnr2p_icsb_1_icsb_chan = vnr2p_icsb_icsb_chan[0];
  assign vnr2p_icsb_1_icsb_data = vnr2p_icsb_icsb_data[511:0];
  assign vnr2p_icsb_1_icsb_eop = vnr2p_icsb_icsb_eop;
  assign vnr2p_icsb_1_icsb_eop_mty = vnr2p_icsb_icsb_eop_mty[5:0];
  assign vnr2p_icsb_1_icsb_err = vnr2p_icsb_icsb_err[1:0];
  assign vnr2p_icsb_1_icsb_sop = vnr2p_icsb_icsb_sop;
  assign vnr2p_icsb_1_icsb_vld = vnr2p_icsb_icsb_vld;
  assign vnr2p_icsb_icsb_af[0] = vnr2p_icsb_1_icsb_af;
  assign vnt2p_dcm1_dcm_af = vnt2p_dcm_dcm_af;
  assign vnt2p_dcm_dcm_mdata[15:0] = vnt2p_dcm1_dcm_mdata;
  assign vnt2p_dcm_dcm_meop = vnt2p_dcm1_dcm_meop;
  assign vnt2p_dcm_dcm_msop = vnt2p_dcm1_dcm_msop;
  assign vnt2p_dcm_dcm_mtype[3:0] = vnt2p_dcm1_dcm_mtype;
  assign vnt2p_dcm_dcm_vld = vnt2p_dcm1_dcm_vld;
  assign vnt2p_icsb_1_icsb_chan = vnt2p_icsb_icsb_chan[0];
  assign vnt2p_icsb_1_icsb_data = vnt2p_icsb_icsb_data[511:0];
  assign vnt2p_icsb_1_icsb_eop = vnt2p_icsb_icsb_eop;
  assign vnt2p_icsb_1_icsb_eop_mty = vnt2p_icsb_icsb_eop_mty[5:0];
  assign vnt2p_icsb_1_icsb_err = vnt2p_icsb_icsb_err[1:0];
  assign vnt2p_icsb_1_icsb_sop = vnt2p_icsb_icsb_sop;
  assign vnt2p_icsb_1_icsb_vld = vnt2p_icsb_icsb_vld;
  assign vnt2p_icsb_icsb_af[0] = vnt2p_icsb_1_icsb_af;
  pfm_dynamic_axi_clock_converter_0_0 axi_clock_converter_0
       (.m_axi_aclk(ddr_clk_1),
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
        .s_axi_aclk(clkwiz_kernel_clk_out1_1_1),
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
        .s_axi_rdata(memory_subsystem_M00_AXI_RDATA),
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
       (.ACLK(plugin_cfg_aclk_1),
        .ARESETN(ARESETN_1),
        .M00_ACLK(clkwiz_kernel_clk_out1_1_1),
        .M00_ARESETN(reset_kernel_pr_plugin_rstn),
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
        .M01_ACLK(clkwiz_kernel_clk_out1_1_1),
        .M01_ARESETN(reset_kernel_pr_plugin_rstn),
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
        .M02_ACLK(clkwiz_kernel_clk_out1_1_1),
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
        .S00_ACLK(plugin_cfg_aclk_1),
        .S00_ARESETN(ARESETN_1),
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
  pfm_dynamic_axi_vip_2_0 axi_vip_2
       (.aclk(clkwiz_kernel_clk_out1_1_1),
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
       (.ACLK(plugin_cfg_aclk_1),
        .ARESETN(ARESETN_1),
        .M00_ACLK(slice_clk_1),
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
        .M01_ACLK(slice_clk_1),
        .M01_ARESETN(slice_rstn_1),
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
        .M02_ACLK(slice_clk_1),
        .M02_ARESETN(slice_rstn_1),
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
        .M03_ACLK(slice_clk_1),
        .M03_ARESETN(slice_rstn_1),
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
        .M04_ACLK(ddr_clk_1),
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
        .M05_ACLK(plugin_cfg_aclk_1),
        .M05_ARESETN(ARESETN_1),
        .M05_AXI_araddr(axil_intc_M05_AXI_ARADDR),
        .M05_AXI_arready(axil_intc_M05_AXI_ARREADY),
        .M05_AXI_arvalid(axil_intc_M05_AXI_ARVALID),
        .M05_AXI_awaddr(axil_intc_M05_AXI_AWADDR),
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
        .M06_ACLK(plugin_cfg_aclk_1),
        .M06_ARESETN(ARESETN_1),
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
        .M07_ACLK(slice_clk_1),
        .M07_ARESETN(slice_rstn_1),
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
        .M08_ACLK(slice_clk_1),
        .M08_ARESETN(slice_rstn_1),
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
        .S00_ACLK(plugin_cfg_aclk_1),
        .S00_ARESETN(ARESETN_1),
        .S00_AXI_araddr(mgmt_cfg_axil_1_ARADDR),
        .S00_AXI_arprot(mgmt_cfg_axil_1_ARPROT),
        .S00_AXI_arready(mgmt_cfg_axil_1_ARREADY),
        .S00_AXI_arvalid(mgmt_cfg_axil_1_ARVALID),
        .S00_AXI_awaddr(mgmt_cfg_axil_1_AWADDR),
        .S00_AXI_awprot(mgmt_cfg_axil_1_AWPROT),
        .S00_AXI_awready(mgmt_cfg_axil_1_AWREADY),
        .S00_AXI_awvalid(mgmt_cfg_axil_1_AWVALID),
        .S00_AXI_bready(mgmt_cfg_axil_1_BREADY),
        .S00_AXI_bresp(mgmt_cfg_axil_1_BRESP),
        .S00_AXI_bvalid(mgmt_cfg_axil_1_BVALID),
        .S00_AXI_rdata(mgmt_cfg_axil_1_RDATA),
        .S00_AXI_rready(mgmt_cfg_axil_1_RREADY),
        .S00_AXI_rresp(mgmt_cfg_axil_1_RRESP),
        .S00_AXI_rvalid(mgmt_cfg_axil_1_RVALID),
        .S00_AXI_wdata(mgmt_cfg_axil_1_WDATA),
        .S00_AXI_wready(mgmt_cfg_axil_1_WREADY),
        .S00_AXI_wstrb(mgmt_cfg_axil_1_WSTRB),
        .S00_AXI_wvalid(mgmt_cfg_axil_1_WVALID));
  pfm_dynamic_aximm_master_0_0 aximm_master_0
       (.m_araddr(aximm_master_0_M_AXIMM_ARADDR),
        .m_arburst(aximm_master_0_M_AXIMM_ARBURST),
        .m_arcache(aximm_master_0_M_AXIMM_ARCACHE),
        .m_arlen(aximm_master_0_M_AXIMM_ARLEN),
        .m_arlock(aximm_master_0_M_AXIMM_ARLOCK),
        .m_arprot(aximm_master_0_M_AXIMM_ARPROT),
        .m_arqos(aximm_master_0_M_AXIMM_ARQOS),
        .m_arready(aximm_master_0_M_AXIMM_ARREADY),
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
        .preserve_aclk(clkwiz_kernel_clk_out1_1_1));
  pfm_dynamic_debug_hub_0 debug_hub
       (.S_BSCAN_bscanid_en(bscan_BSCANID_EN),
        .S_BSCAN_capture(bscan_CAPTURE),
        .S_BSCAN_drck(bscan_DRCK),
        .S_BSCAN_reset(bscan_RESET),
        .S_BSCAN_runtest(bscan_RUNTEST),
        .S_BSCAN_sel(bscan_SEL),
        .S_BSCAN_shift(bscan_SHIFT),
        .S_BSCAN_tck(bscan_TCK),
        .S_BSCAN_tdi(bscan_TDI),
        .S_BSCAN_tdo(bscan_TDO),
        .S_BSCAN_tms(bscan_TMS),
        .S_BSCAN_update(bscan_UPDATE),
        .clk(plugin_cfg_aclk_1));
  pfm_dynamic_dummy_ila_0 dummy_ila
       (.clk(plugin_cfg_aclk_1),
        .probe0(ARESETN_1));
  pfm_dynamic_mae2p_0 mae2p
       (.axil_aclk(slice_clk_1),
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
        .clk_plugin(clkwiz_kernel_clk_out1_1_1),
        .clk_slice(slice_clk_1),
        .dcm_af(mae2p_dcm1_dcm_af),
        .dcm_mdata(mae2p_dcm1_dcm_mdata),
        .dcm_meop(mae2p_dcm1_dcm_meop),
        .dcm_msop(mae2p_dcm1_dcm_msop),
        .dcm_mtype(mae2p_dcm1_dcm_mtype),
        .dcm_vld(mae2p_dcm1_dcm_vld),
        .icsb_af(mae2p_icsb_1_icsb_af),
        .icsb_chan(mae2p_icsb_1_icsb_chan),
        .icsb_data(mae2p_icsb_1_icsb_data),
        .icsb_eop(mae2p_icsb_1_icsb_eop),
        .icsb_eop_mty(mae2p_icsb_1_icsb_eop_mty),
        .icsb_err(mae2p_icsb_1_icsb_err),
        .icsb_sop(mae2p_icsb_1_icsb_sop),
        .icsb_vld(mae2p_icsb_1_icsb_vld),
        .kernel0_tdata(mae2p_kernel0_TDATA),
        .kernel0_tkeep(mae2p_kernel0_TKEEP),
        .kernel0_tlast(mae2p_kernel0_TLAST),
        .kernel0_tready(mae2p_kernel0_TREADY),
        .kernel0_tvalid(mae2p_kernel0_TVALID),
        .rst_plugin_n(reset_kernel_pr_plugin_rstn),
        .rst_slice_n(slice_rstn_1));
  pfm_dynamic_memory_subsystem_0 memory_subsystem
       (.M00_AXI_araddr(memory_subsystem_M00_AXI_ARADDR),
        .M00_AXI_arburst(memory_subsystem_M00_AXI_ARBURST),
        .M00_AXI_arcache(memory_subsystem_M00_AXI_ARCACHE),
        .M00_AXI_arlen(memory_subsystem_M00_AXI_ARLEN),
        .M00_AXI_arlock(memory_subsystem_M00_AXI_ARLOCK),
        .M00_AXI_arprot(memory_subsystem_M00_AXI_ARPROT),
        .M00_AXI_arqos(memory_subsystem_M00_AXI_ARQOS),
        .M00_AXI_arready(memory_subsystem_M00_AXI_ARREADY),
        .M00_AXI_arregion(memory_subsystem_M00_AXI_ARREGION),
        .M00_AXI_arsize(memory_subsystem_M00_AXI_ARSIZE),
        .M00_AXI_arvalid(memory_subsystem_M00_AXI_ARVALID),
        .M00_AXI_awaddr(memory_subsystem_M00_AXI_AWADDR),
        .M00_AXI_awburst(memory_subsystem_M00_AXI_AWBURST),
        .M00_AXI_awcache(memory_subsystem_M00_AXI_AWCACHE),
        .M00_AXI_awlen(memory_subsystem_M00_AXI_AWLEN),
        .M00_AXI_awlock(memory_subsystem_M00_AXI_AWLOCK),
        .M00_AXI_awprot(memory_subsystem_M00_AXI_AWPROT),
        .M00_AXI_awqos(memory_subsystem_M00_AXI_AWQOS),
        .M00_AXI_awready(memory_subsystem_M00_AXI_AWREADY),
        .M00_AXI_awregion(memory_subsystem_M00_AXI_AWREGION),
        .M00_AXI_awsize(memory_subsystem_M00_AXI_AWSIZE),
        .M00_AXI_awvalid(memory_subsystem_M00_AXI_AWVALID),
        .M00_AXI_bid(1'b0),
        .M00_AXI_bready(memory_subsystem_M00_AXI_BREADY),
        .M00_AXI_bresp(memory_subsystem_M00_AXI_BRESP),
        .M00_AXI_buser(1'b0),
        .M00_AXI_bvalid(memory_subsystem_M00_AXI_BVALID),
        .M00_AXI_rdata(memory_subsystem_M00_AXI_RDATA[0]),
        .M00_AXI_rid(1'b0),
        .M00_AXI_rlast(memory_subsystem_M00_AXI_RLAST),
        .M00_AXI_rready(memory_subsystem_M00_AXI_RREADY),
        .M00_AXI_rresp(memory_subsystem_M00_AXI_RRESP),
        .M00_AXI_ruser(1'b0),
        .M00_AXI_rvalid(memory_subsystem_M00_AXI_RVALID),
        .M00_AXI_wdata(memory_subsystem_M00_AXI_WDATA),
        .M00_AXI_wlast(memory_subsystem_M00_AXI_WLAST),
        .M00_AXI_wready(memory_subsystem_M00_AXI_WREADY),
        .M00_AXI_wstrb(memory_subsystem_M00_AXI_WSTRB),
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
        .aclk(clkwiz_kernel_clk_out1_1_1),
        .aresetn(reset_kernel_pr_plugin_rstn));
  pfm_dynamic_p2mae_0 p2mae
       (.axil_aclk(slice_clk_1),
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
        .clk_plugin(clkwiz_kernel_clk_out1_1_1),
        .clk_slice(slice_clk_1),
        .icsb_af(p2mae_icsb1_icsb_af),
        .icsb_chan(p2mae_icsb1_icsb_chan),
        .icsb_data(p2mae_icsb1_icsb_data),
        .icsb_eop(p2mae_icsb1_icsb_eop),
        .icsb_eop_mty(p2mae_icsb1_icsb_eop_mty),
        .icsb_err(p2mae_icsb1_icsb_err),
        .icsb_sop(p2mae_icsb1_icsb_sop),
        .icsb_vld(p2mae_icsb1_icsb_vld),
        .kernel0_tdata(uninet_tx_m_axis_TDATA),
        .kernel0_tkeep(uninet_tx_m_axis_TKEEP),
        .kernel0_tlast(uninet_tx_m_axis_TLAST),
        .kernel0_tready(uninet_tx_m_axis_TREADY),
        .kernel0_tvalid(uninet_tx_m_axis_TVALID),
        .rd_notify_msg(p2mae_rd_notify_1_notify_msg),
        .rd_notify_vld(p2mae_rd_notify_1_notify_vld),
        .rst_plugin_n(reset_kernel_pr_plugin_rstn),
        .rst_slice_n(slice_rstn_1),
        .wr_notify_msg(p2mae_wr_notify1_notify_msg),
        .wr_notify_vld(p2mae_wr_notify1_notify_vld));
  pfm_dynamic_p2vnr_0 p2vnr
       (.axil_aclk(slice_clk_1),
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
        .clk_plugin(clkwiz_kernel_clk_out1_1_1),
        .clk_slice(slice_clk_1),
        .icsb_af(p2vnr_icsb1_icsb_af),
        .icsb_chan(p2vnr_icsb1_icsb_chan),
        .icsb_data(p2vnr_icsb1_icsb_data),
        .icsb_eop(p2vnr_icsb1_icsb_eop),
        .icsb_eop_mty(p2vnr_icsb1_icsb_eop_mty),
        .icsb_err(p2vnr_icsb1_icsb_err),
        .icsb_sop(p2vnr_icsb1_icsb_sop),
        .icsb_vld(p2vnr_icsb1_icsb_vld),
        .kernel0_tdata(uninet_rx_m_axis_TDATA),
        .kernel0_tkeep(uninet_rx_m_axis_TKEEP),
        .kernel0_tlast(uninet_rx_m_axis_TLAST),
        .kernel0_tready(uninet_rx_m_axis_TREADY),
        .kernel0_tvalid(uninet_rx_m_axis_TVALID),
        .rd_notify_msg(p2vnr_rd_notify_1_notify_msg),
        .rd_notify_vld(p2vnr_rd_notify_1_notify_vld),
        .rst_plugin_n(reset_kernel_pr_plugin_rstn),
        .rst_slice_n(slice_rstn_1),
        .wr_notify_msg(p2vnr_wr_notify1_notify_msg),
        .wr_notify_vld(p2vnr_wr_notify1_notify_vld));
  pfm_dynamic_p2vnt_0 p2vnt
       (.axil_aclk(slice_clk_1),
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
        .clk_plugin(clkwiz_kernel_clk_out1_1_1),
        .clk_slice(slice_clk_1),
        .icsb_af(p2vnt_icsb1_icsb_af),
        .icsb_chan(p2vnt_icsb1_icsb_chan),
        .icsb_data(p2vnt_icsb1_icsb_data),
        .icsb_eop(p2vnt_icsb1_icsb_eop),
        .icsb_eop_mty(p2vnt_icsb1_icsb_eop_mty),
        .icsb_err(p2vnt_icsb1_icsb_err),
        .icsb_sop(p2vnt_icsb1_icsb_sop),
        .icsb_vld(p2vnt_icsb1_icsb_vld),
        .kernel0_tdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .kernel0_tkeep({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .kernel0_tlast(1'b0),
        .kernel0_tvalid(1'b0),
        .rd_notify_msg(p2vnt_rd_notify_1_notify_msg),
        .rd_notify_vld(p2vnt_rd_notify_1_notify_vld),
        .rst_plugin_n(reset_kernel_pr_plugin_rstn),
        .rst_slice_n(slice_rstn_1),
        .wr_notify_msg(p2vnt_wr_notify1_notify_msg),
        .wr_notify_vld(p2vnt_wr_notify1_notify_vld));
  pfm_dynamic_plugin_firewall_0 plugin_firewall
       (.aclk(plugin_cfg_aclk_1),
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
        .s_axi_ctl_araddr(axil_intc_M05_AXI_ARADDR[11:0]),
        .s_axi_ctl_arready(axil_intc_M05_AXI_ARREADY),
        .s_axi_ctl_arvalid(axil_intc_M05_AXI_ARVALID),
        .s_axi_ctl_awaddr(axil_intc_M05_AXI_AWADDR[11:0]),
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
  pfm_dynamic_psreset_gate_pr_axil_0 psreset_gate_pr_axil
       (.aux_reset_in(1'b1),
        .dcm_locked(plugin_clk_locked_1),
        .ext_reset_in(softhub_rst_n_1),
        .interconnect_aresetn(ARESETN_1),
        .mb_debug_sys_rst(1'b0),
        .slowest_sync_clk(plugin_cfg_aclk_1));
  pfm_dynamic_psreset_gate_pr_kernel_0 psreset_gate_pr_kernel
       (.aux_reset_in(1'b1),
        .dcm_locked(plugin_clk_locked_2),
        .ext_reset_in(reset_kernel_pr_1),
        .interconnect_aresetn(reset_kernel_pr_plugin_rstn),
        .mb_debug_sys_rst(1'b0),
        .peripheral_aresetn(psreset_gate_pr_kernel_peripheral_aresetn),
        .slowest_sync_clk(clkwiz_kernel_clk_out1_1_1));
  pfm_dynamic_psreset_gate_pr_shell_ddr_0 psreset_gate_pr_shell_ddr
       (.aux_reset_in(1'b1),
        .dcm_locked(1'b1),
        .ext_reset_in(ddr0_resetn_1),
        .interconnect_aresetn(psreset_gate_pr_shell_ddr_interconnect_aresetn),
        .mb_debug_sys_rst(1'b0),
        .slowest_sync_clk(ddr_clk_1));
  pfm_dynamic_psreset_gate_pr_softhub_0 psreset_gate_pr_softhub
       (.aux_reset_in(1'b1),
        .dcm_locked(slice_clk_locked_1),
        .ext_reset_in(softhub_rst_n_1),
        .mb_debug_sys_rst(1'b0),
        .peripheral_aresetn(slice_rstn_1),
        .slowest_sync_clk(slice_clk_1));
  pfm_dynamic_shell_ddr_firewall_reg_0 shell_ddr_firewall_reg
       (.aclk(ddr_clk_1),
        .aresetn(psreset_gate_pr_shell_ddr_interconnect_aresetn),
        .m_axi_araddr(axi_register_slice_0_M_AXI_ARADDR),
        .m_axi_arburst(axi_register_slice_0_M_AXI_ARBURST),
        .m_axi_arcache(axi_register_slice_0_M_AXI_ARCACHE),
        .m_axi_arlen(axi_register_slice_0_M_AXI_ARLEN),
        .m_axi_arlock(axi_register_slice_0_M_AXI_ARLOCK),
        .m_axi_arprot(axi_register_slice_0_M_AXI_ARPROT),
        .m_axi_arqos(axi_register_slice_0_M_AXI_ARQOS),
        .m_axi_arready(axi_register_slice_0_M_AXI_ARREADY),
        .m_axi_arregion(axi_register_slice_0_M_AXI_ARREGION),
        .m_axi_arsize(axi_register_slice_0_M_AXI_ARSIZE),
        .m_axi_arvalid(axi_register_slice_0_M_AXI_ARVALID),
        .m_axi_awaddr(axi_register_slice_0_M_AXI_AWADDR),
        .m_axi_awburst(axi_register_slice_0_M_AXI_AWBURST),
        .m_axi_awcache(axi_register_slice_0_M_AXI_AWCACHE),
        .m_axi_awlen(axi_register_slice_0_M_AXI_AWLEN),
        .m_axi_awlock(axi_register_slice_0_M_AXI_AWLOCK),
        .m_axi_awprot(axi_register_slice_0_M_AXI_AWPROT),
        .m_axi_awqos(axi_register_slice_0_M_AXI_AWQOS),
        .m_axi_awready(axi_register_slice_0_M_AXI_AWREADY),
        .m_axi_awregion(axi_register_slice_0_M_AXI_AWREGION),
        .m_axi_awsize(axi_register_slice_0_M_AXI_AWSIZE),
        .m_axi_awvalid(axi_register_slice_0_M_AXI_AWVALID),
        .m_axi_bready(axi_register_slice_0_M_AXI_BREADY),
        .m_axi_bresp(axi_register_slice_0_M_AXI_BRESP),
        .m_axi_bvalid(axi_register_slice_0_M_AXI_BVALID),
        .m_axi_rdata(axi_register_slice_0_M_AXI_RDATA),
        .m_axi_rlast(axi_register_slice_0_M_AXI_RLAST),
        .m_axi_rready(axi_register_slice_0_M_AXI_RREADY),
        .m_axi_rresp(axi_register_slice_0_M_AXI_RRESP),
        .m_axi_rvalid(axi_register_slice_0_M_AXI_RVALID),
        .m_axi_wdata(axi_register_slice_0_M_AXI_WDATA),
        .m_axi_wlast(axi_register_slice_0_M_AXI_WLAST),
        .m_axi_wready(axi_register_slice_0_M_AXI_WREADY),
        .m_axi_wstrb(axi_register_slice_0_M_AXI_WSTRB),
        .m_axi_wvalid(axi_register_slice_0_M_AXI_WVALID),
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
  pfm_dynamic_shell_ddr_reverse_firewall_0 shell_ddr_reverse_firewall
       (.aclk(ddr_clk_1),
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
  pfm_dynamic_uninet_rx_0 uninet_rx
       (.cam_mem_aclk(clkwiz_kernel_clk_out1_1_1),
        .cam_mem_aresetn(psreset_gate_pr_kernel_peripheral_aresetn),
        .m_axis_tdata(uninet_rx_m_axis_TDATA),
        .m_axis_tkeep(uninet_rx_m_axis_TKEEP),
        .m_axis_tlast(uninet_rx_m_axis_TLAST),
        .m_axis_tready(uninet_rx_m_axis_TREADY),
        .m_axis_tvalid(uninet_rx_m_axis_TVALID),
        .s_axi_aclk(clkwiz_kernel_clk_out1_1_1),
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
        .s_axis_aclk(clkwiz_kernel_clk_out1_1_1),
        .s_axis_aresetn(psreset_gate_pr_kernel_peripheral_aresetn),
        .s_axis_tdata(mae2p_kernel0_TDATA),
        .s_axis_tkeep(mae2p_kernel0_TKEEP),
        .s_axis_tlast(mae2p_kernel0_TLAST),
        .s_axis_tready(mae2p_kernel0_TREADY),
        .s_axis_tvalid(mae2p_kernel0_TVALID));
  pfm_dynamic_uninet_tx_0 uninet_tx
       (.cam_mem_aclk(clkwiz_kernel_clk_out1_1_1),
        .cam_mem_aresetn(psreset_gate_pr_kernel_peripheral_aresetn),
        .m_axis_tdata(uninet_tx_m_axis_TDATA),
        .m_axis_tkeep(uninet_tx_m_axis_TKEEP),
        .m_axis_tlast(uninet_tx_m_axis_TLAST),
        .m_axis_tready(uninet_tx_m_axis_TREADY),
        .m_axis_tvalid(uninet_tx_m_axis_TVALID),
        .s_axi_aclk(clkwiz_kernel_clk_out1_1_1),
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
        .s_axis_aclk(clkwiz_kernel_clk_out1_1_1),
        .s_axis_aresetn(psreset_gate_pr_kernel_peripheral_aresetn),
        .s_axis_tdata(vnt2p_kernel0_TDATA),
        .s_axis_tkeep(vnt2p_kernel0_TKEEP),
        .s_axis_tlast(vnt2p_kernel0_TLAST),
        .s_axis_tready(vnt2p_kernel0_TREADY),
        .s_axis_tvalid(vnt2p_kernel0_TVALID));
  pfm_dynamic_util_reduced_logic_0_0 util_reduced_logic_0
       (.Op1(xlconcat_0_dout),
        .Res(util_reduced_logic_0_Res));
  pfm_dynamic_util_reduced_logic_1_0 util_reduced_logic_1
       (.Op1(xlconcat_1_dout),
        .Res(util_reduced_logic_1_Res));
  pfm_dynamic_vnr2p_0 vnr2p
       (.axil_aclk(slice_clk_1),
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
        .clk_plugin(clkwiz_kernel_clk_out1_1_1),
        .clk_slice(slice_clk_1),
        .dcm_af(vnr2p_dcm1_dcm_af),
        .dcm_mdata(vnr2p_dcm1_dcm_mdata),
        .dcm_meop(vnr2p_dcm1_dcm_meop),
        .dcm_msop(vnr2p_dcm1_dcm_msop),
        .dcm_mtype(vnr2p_dcm1_dcm_mtype),
        .dcm_vld(vnr2p_dcm1_dcm_vld),
        .icsb_af(vnr2p_icsb_1_icsb_af),
        .icsb_chan(vnr2p_icsb_1_icsb_chan),
        .icsb_data(vnr2p_icsb_1_icsb_data),
        .icsb_eop(vnr2p_icsb_1_icsb_eop),
        .icsb_eop_mty(vnr2p_icsb_1_icsb_eop_mty),
        .icsb_err(vnr2p_icsb_1_icsb_err),
        .icsb_sop(vnr2p_icsb_1_icsb_sop),
        .icsb_vld(vnr2p_icsb_1_icsb_vld),
        .kernel0_tready(1'b1),
        .rst_plugin_n(reset_kernel_pr_plugin_rstn),
        .rst_slice_n(slice_rstn_1));
  pfm_dynamic_vnt2p_0 vnt2p
       (.axil_aclk(slice_clk_1),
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
        .clk_plugin(clkwiz_kernel_clk_out1_1_1),
        .clk_slice(slice_clk_1),
        .dcm_af(vnt2p_dcm1_dcm_af),
        .dcm_mdata(vnt2p_dcm1_dcm_mdata),
        .dcm_meop(vnt2p_dcm1_dcm_meop),
        .dcm_msop(vnt2p_dcm1_dcm_msop),
        .dcm_mtype(vnt2p_dcm1_dcm_mtype),
        .dcm_vld(vnt2p_dcm1_dcm_vld),
        .icsb_af(vnt2p_icsb_1_icsb_af),
        .icsb_chan(vnt2p_icsb_1_icsb_chan),
        .icsb_data(vnt2p_icsb_1_icsb_data),
        .icsb_eop(vnt2p_icsb_1_icsb_eop),
        .icsb_eop_mty(vnt2p_icsb_1_icsb_eop_mty),
        .icsb_err(vnt2p_icsb_1_icsb_err),
        .icsb_sop(vnt2p_icsb_1_icsb_sop),
        .icsb_vld(vnt2p_icsb_1_icsb_vld),
        .kernel0_tdata(vnt2p_kernel0_TDATA),
        .kernel0_tkeep(vnt2p_kernel0_TKEEP),
        .kernel0_tlast(vnt2p_kernel0_TLAST),
        .kernel0_tready(vnt2p_kernel0_TREADY),
        .kernel0_tvalid(vnt2p_kernel0_TVALID),
        .rst_plugin_n(reset_kernel_pr_plugin_rstn),
        .rst_slice_n(slice_rstn_1));
  pfm_dynamic_xlconcat_0_0 xlconcat_0
       (.In0(shell_ddr_reverse_firewall_si_w_error),
        .In1(shell_ddr_reverse_firewall_si_r_error),
        .In2(axi_firewall_1_ip2intc_irpt),
        .dout(xlconcat_0_dout));
  pfm_dynamic_xlconcat_1_0 xlconcat_1
       (.In0(plugin_firewall_mi_w_error),
        .In1(plugin_firewall_mi_r_error),
        .In2(plugin_firewall_ip2intc_irpt),
        .dout(xlconcat_1_dout));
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

  wire M00_ACLK_1;
  wire M00_ARESETN_1;
  wire M01_ACLK_1;
  wire M01_ARESETN_1;
  wire M02_ACLK_1;
  wire M02_ARESETN_1;
  wire S00_ACLK_1;
  wire S00_ARESETN_1;
  wire axi_interconnect_0_ACLK_net;
  wire axi_interconnect_0_ARESETN_net;
  wire [31:0]axi_interconnect_0_to_s00_couplers_ARADDR;
  wire [2:0]axi_interconnect_0_to_s00_couplers_ARPROT;
  wire axi_interconnect_0_to_s00_couplers_ARREADY;
  wire axi_interconnect_0_to_s00_couplers_ARVALID;
  wire [31:0]axi_interconnect_0_to_s00_couplers_AWADDR;
  wire [2:0]axi_interconnect_0_to_s00_couplers_AWPROT;
  wire axi_interconnect_0_to_s00_couplers_AWREADY;
  wire axi_interconnect_0_to_s00_couplers_AWVALID;
  wire axi_interconnect_0_to_s00_couplers_BREADY;
  wire [1:0]axi_interconnect_0_to_s00_couplers_BRESP;
  wire axi_interconnect_0_to_s00_couplers_BVALID;
  wire [31:0]axi_interconnect_0_to_s00_couplers_RDATA;
  wire axi_interconnect_0_to_s00_couplers_RREADY;
  wire [1:0]axi_interconnect_0_to_s00_couplers_RRESP;
  wire axi_interconnect_0_to_s00_couplers_RVALID;
  wire [31:0]axi_interconnect_0_to_s00_couplers_WDATA;
  wire axi_interconnect_0_to_s00_couplers_WREADY;
  wire [3:0]axi_interconnect_0_to_s00_couplers_WSTRB;
  wire axi_interconnect_0_to_s00_couplers_WVALID;
  wire [31:0]m00_couplers_to_axi_interconnect_0_ARADDR;
  wire [2:0]m00_couplers_to_axi_interconnect_0_ARPROT;
  wire m00_couplers_to_axi_interconnect_0_ARREADY;
  wire m00_couplers_to_axi_interconnect_0_ARVALID;
  wire [31:0]m00_couplers_to_axi_interconnect_0_AWADDR;
  wire [2:0]m00_couplers_to_axi_interconnect_0_AWPROT;
  wire m00_couplers_to_axi_interconnect_0_AWREADY;
  wire m00_couplers_to_axi_interconnect_0_AWVALID;
  wire m00_couplers_to_axi_interconnect_0_BREADY;
  wire [1:0]m00_couplers_to_axi_interconnect_0_BRESP;
  wire m00_couplers_to_axi_interconnect_0_BVALID;
  wire [31:0]m00_couplers_to_axi_interconnect_0_RDATA;
  wire m00_couplers_to_axi_interconnect_0_RREADY;
  wire [1:0]m00_couplers_to_axi_interconnect_0_RRESP;
  wire m00_couplers_to_axi_interconnect_0_RVALID;
  wire [31:0]m00_couplers_to_axi_interconnect_0_WDATA;
  wire m00_couplers_to_axi_interconnect_0_WREADY;
  wire [3:0]m00_couplers_to_axi_interconnect_0_WSTRB;
  wire m00_couplers_to_axi_interconnect_0_WVALID;
  wire [12:0]m01_couplers_to_axi_interconnect_0_ARADDR;
  wire m01_couplers_to_axi_interconnect_0_ARREADY;
  wire m01_couplers_to_axi_interconnect_0_ARVALID;
  wire [12:0]m01_couplers_to_axi_interconnect_0_AWADDR;
  wire m01_couplers_to_axi_interconnect_0_AWREADY;
  wire m01_couplers_to_axi_interconnect_0_AWVALID;
  wire m01_couplers_to_axi_interconnect_0_BREADY;
  wire [1:0]m01_couplers_to_axi_interconnect_0_BRESP;
  wire m01_couplers_to_axi_interconnect_0_BVALID;
  wire [31:0]m01_couplers_to_axi_interconnect_0_RDATA;
  wire m01_couplers_to_axi_interconnect_0_RREADY;
  wire [1:0]m01_couplers_to_axi_interconnect_0_RRESP;
  wire m01_couplers_to_axi_interconnect_0_RVALID;
  wire [31:0]m01_couplers_to_axi_interconnect_0_WDATA;
  wire m01_couplers_to_axi_interconnect_0_WREADY;
  wire [3:0]m01_couplers_to_axi_interconnect_0_WSTRB;
  wire m01_couplers_to_axi_interconnect_0_WVALID;
  wire [12:0]m02_couplers_to_axi_interconnect_0_ARADDR;
  wire m02_couplers_to_axi_interconnect_0_ARREADY;
  wire m02_couplers_to_axi_interconnect_0_ARVALID;
  wire [12:0]m02_couplers_to_axi_interconnect_0_AWADDR;
  wire m02_couplers_to_axi_interconnect_0_AWREADY;
  wire m02_couplers_to_axi_interconnect_0_AWVALID;
  wire m02_couplers_to_axi_interconnect_0_BREADY;
  wire [1:0]m02_couplers_to_axi_interconnect_0_BRESP;
  wire m02_couplers_to_axi_interconnect_0_BVALID;
  wire [31:0]m02_couplers_to_axi_interconnect_0_RDATA;
  wire m02_couplers_to_axi_interconnect_0_RREADY;
  wire [1:0]m02_couplers_to_axi_interconnect_0_RRESP;
  wire m02_couplers_to_axi_interconnect_0_RVALID;
  wire [31:0]m02_couplers_to_axi_interconnect_0_WDATA;
  wire m02_couplers_to_axi_interconnect_0_WREADY;
  wire [3:0]m02_couplers_to_axi_interconnect_0_WSTRB;
  wire m02_couplers_to_axi_interconnect_0_WVALID;
  wire [31:0]s00_couplers_to_xbar_ARADDR;
  wire [2:0]s00_couplers_to_xbar_ARPROT;
  wire [0:0]s00_couplers_to_xbar_ARREADY;
  wire s00_couplers_to_xbar_ARVALID;
  wire [31:0]s00_couplers_to_xbar_AWADDR;
  wire [2:0]s00_couplers_to_xbar_AWPROT;
  wire [0:0]s00_couplers_to_xbar_AWREADY;
  wire s00_couplers_to_xbar_AWVALID;
  wire s00_couplers_to_xbar_BREADY;
  wire [1:0]s00_couplers_to_xbar_BRESP;
  wire [0:0]s00_couplers_to_xbar_BVALID;
  wire [31:0]s00_couplers_to_xbar_RDATA;
  wire s00_couplers_to_xbar_RREADY;
  wire [1:0]s00_couplers_to_xbar_RRESP;
  wire [0:0]s00_couplers_to_xbar_RVALID;
  wire [31:0]s00_couplers_to_xbar_WDATA;
  wire [0:0]s00_couplers_to_xbar_WREADY;
  wire [3:0]s00_couplers_to_xbar_WSTRB;
  wire s00_couplers_to_xbar_WVALID;
  wire [31:0]xbar_to_m00_couplers_ARADDR;
  wire [2:0]xbar_to_m00_couplers_ARPROT;
  wire xbar_to_m00_couplers_ARREADY;
  wire [0:0]xbar_to_m00_couplers_ARVALID;
  wire [31:0]xbar_to_m00_couplers_AWADDR;
  wire [2:0]xbar_to_m00_couplers_AWPROT;
  wire xbar_to_m00_couplers_AWREADY;
  wire [0:0]xbar_to_m00_couplers_AWVALID;
  wire [0:0]xbar_to_m00_couplers_BREADY;
  wire [1:0]xbar_to_m00_couplers_BRESP;
  wire xbar_to_m00_couplers_BVALID;
  wire [31:0]xbar_to_m00_couplers_RDATA;
  wire [0:0]xbar_to_m00_couplers_RREADY;
  wire [1:0]xbar_to_m00_couplers_RRESP;
  wire xbar_to_m00_couplers_RVALID;
  wire [31:0]xbar_to_m00_couplers_WDATA;
  wire xbar_to_m00_couplers_WREADY;
  wire [3:0]xbar_to_m00_couplers_WSTRB;
  wire [0:0]xbar_to_m00_couplers_WVALID;
  wire [63:32]xbar_to_m01_couplers_ARADDR;
  wire [5:3]xbar_to_m01_couplers_ARPROT;
  wire xbar_to_m01_couplers_ARREADY;
  wire [1:1]xbar_to_m01_couplers_ARVALID;
  wire [63:32]xbar_to_m01_couplers_AWADDR;
  wire [5:3]xbar_to_m01_couplers_AWPROT;
  wire xbar_to_m01_couplers_AWREADY;
  wire [1:1]xbar_to_m01_couplers_AWVALID;
  wire [1:1]xbar_to_m01_couplers_BREADY;
  wire [1:0]xbar_to_m01_couplers_BRESP;
  wire xbar_to_m01_couplers_BVALID;
  wire [31:0]xbar_to_m01_couplers_RDATA;
  wire [1:1]xbar_to_m01_couplers_RREADY;
  wire [1:0]xbar_to_m01_couplers_RRESP;
  wire xbar_to_m01_couplers_RVALID;
  wire [63:32]xbar_to_m01_couplers_WDATA;
  wire xbar_to_m01_couplers_WREADY;
  wire [7:4]xbar_to_m01_couplers_WSTRB;
  wire [1:1]xbar_to_m01_couplers_WVALID;
  wire [95:64]xbar_to_m02_couplers_ARADDR;
  wire [8:6]xbar_to_m02_couplers_ARPROT;
  wire xbar_to_m02_couplers_ARREADY;
  wire [2:2]xbar_to_m02_couplers_ARVALID;
  wire [95:64]xbar_to_m02_couplers_AWADDR;
  wire [8:6]xbar_to_m02_couplers_AWPROT;
  wire xbar_to_m02_couplers_AWREADY;
  wire [2:2]xbar_to_m02_couplers_AWVALID;
  wire [2:2]xbar_to_m02_couplers_BREADY;
  wire [1:0]xbar_to_m02_couplers_BRESP;
  wire xbar_to_m02_couplers_BVALID;
  wire [31:0]xbar_to_m02_couplers_RDATA;
  wire [2:2]xbar_to_m02_couplers_RREADY;
  wire [1:0]xbar_to_m02_couplers_RRESP;
  wire xbar_to_m02_couplers_RVALID;
  wire [95:64]xbar_to_m02_couplers_WDATA;
  wire xbar_to_m02_couplers_WREADY;
  wire [11:8]xbar_to_m02_couplers_WSTRB;
  wire [2:2]xbar_to_m02_couplers_WVALID;

  assign M00_ACLK_1 = M00_ACLK;
  assign M00_ARESETN_1 = M00_ARESETN;
  assign M00_AXI_araddr[31:0] = m00_couplers_to_axi_interconnect_0_ARADDR;
  assign M00_AXI_arprot[2:0] = m00_couplers_to_axi_interconnect_0_ARPROT;
  assign M00_AXI_arvalid = m00_couplers_to_axi_interconnect_0_ARVALID;
  assign M00_AXI_awaddr[31:0] = m00_couplers_to_axi_interconnect_0_AWADDR;
  assign M00_AXI_awprot[2:0] = m00_couplers_to_axi_interconnect_0_AWPROT;
  assign M00_AXI_awvalid = m00_couplers_to_axi_interconnect_0_AWVALID;
  assign M00_AXI_bready = m00_couplers_to_axi_interconnect_0_BREADY;
  assign M00_AXI_rready = m00_couplers_to_axi_interconnect_0_RREADY;
  assign M00_AXI_wdata[31:0] = m00_couplers_to_axi_interconnect_0_WDATA;
  assign M00_AXI_wstrb[3:0] = m00_couplers_to_axi_interconnect_0_WSTRB;
  assign M00_AXI_wvalid = m00_couplers_to_axi_interconnect_0_WVALID;
  assign M01_ACLK_1 = M01_ACLK;
  assign M01_ARESETN_1 = M01_ARESETN;
  assign M01_AXI_araddr[12:0] = m01_couplers_to_axi_interconnect_0_ARADDR;
  assign M01_AXI_arvalid = m01_couplers_to_axi_interconnect_0_ARVALID;
  assign M01_AXI_awaddr[12:0] = m01_couplers_to_axi_interconnect_0_AWADDR;
  assign M01_AXI_awvalid = m01_couplers_to_axi_interconnect_0_AWVALID;
  assign M01_AXI_bready = m01_couplers_to_axi_interconnect_0_BREADY;
  assign M01_AXI_rready = m01_couplers_to_axi_interconnect_0_RREADY;
  assign M01_AXI_wdata[31:0] = m01_couplers_to_axi_interconnect_0_WDATA;
  assign M01_AXI_wstrb[3:0] = m01_couplers_to_axi_interconnect_0_WSTRB;
  assign M01_AXI_wvalid = m01_couplers_to_axi_interconnect_0_WVALID;
  assign M02_ACLK_1 = M02_ACLK;
  assign M02_ARESETN_1 = M02_ARESETN;
  assign M02_AXI_araddr[12:0] = m02_couplers_to_axi_interconnect_0_ARADDR;
  assign M02_AXI_arvalid = m02_couplers_to_axi_interconnect_0_ARVALID;
  assign M02_AXI_awaddr[12:0] = m02_couplers_to_axi_interconnect_0_AWADDR;
  assign M02_AXI_awvalid = m02_couplers_to_axi_interconnect_0_AWVALID;
  assign M02_AXI_bready = m02_couplers_to_axi_interconnect_0_BREADY;
  assign M02_AXI_rready = m02_couplers_to_axi_interconnect_0_RREADY;
  assign M02_AXI_wdata[31:0] = m02_couplers_to_axi_interconnect_0_WDATA;
  assign M02_AXI_wstrb[3:0] = m02_couplers_to_axi_interconnect_0_WSTRB;
  assign M02_AXI_wvalid = m02_couplers_to_axi_interconnect_0_WVALID;
  assign S00_ACLK_1 = S00_ACLK;
  assign S00_ARESETN_1 = S00_ARESETN;
  assign S00_AXI_arready = axi_interconnect_0_to_s00_couplers_ARREADY;
  assign S00_AXI_awready = axi_interconnect_0_to_s00_couplers_AWREADY;
  assign S00_AXI_bresp[1:0] = axi_interconnect_0_to_s00_couplers_BRESP;
  assign S00_AXI_bvalid = axi_interconnect_0_to_s00_couplers_BVALID;
  assign S00_AXI_rdata[31:0] = axi_interconnect_0_to_s00_couplers_RDATA;
  assign S00_AXI_rresp[1:0] = axi_interconnect_0_to_s00_couplers_RRESP;
  assign S00_AXI_rvalid = axi_interconnect_0_to_s00_couplers_RVALID;
  assign S00_AXI_wready = axi_interconnect_0_to_s00_couplers_WREADY;
  assign axi_interconnect_0_ACLK_net = ACLK;
  assign axi_interconnect_0_ARESETN_net = ARESETN;
  assign axi_interconnect_0_to_s00_couplers_ARADDR = S00_AXI_araddr[31:0];
  assign axi_interconnect_0_to_s00_couplers_ARPROT = S00_AXI_arprot[2:0];
  assign axi_interconnect_0_to_s00_couplers_ARVALID = S00_AXI_arvalid;
  assign axi_interconnect_0_to_s00_couplers_AWADDR = S00_AXI_awaddr[31:0];
  assign axi_interconnect_0_to_s00_couplers_AWPROT = S00_AXI_awprot[2:0];
  assign axi_interconnect_0_to_s00_couplers_AWVALID = S00_AXI_awvalid;
  assign axi_interconnect_0_to_s00_couplers_BREADY = S00_AXI_bready;
  assign axi_interconnect_0_to_s00_couplers_RREADY = S00_AXI_rready;
  assign axi_interconnect_0_to_s00_couplers_WDATA = S00_AXI_wdata[31:0];
  assign axi_interconnect_0_to_s00_couplers_WSTRB = S00_AXI_wstrb[3:0];
  assign axi_interconnect_0_to_s00_couplers_WVALID = S00_AXI_wvalid;
  assign m00_couplers_to_axi_interconnect_0_ARREADY = M00_AXI_arready;
  assign m00_couplers_to_axi_interconnect_0_AWREADY = M00_AXI_awready;
  assign m00_couplers_to_axi_interconnect_0_BRESP = M00_AXI_bresp[1:0];
  assign m00_couplers_to_axi_interconnect_0_BVALID = M00_AXI_bvalid;
  assign m00_couplers_to_axi_interconnect_0_RDATA = M00_AXI_rdata[31:0];
  assign m00_couplers_to_axi_interconnect_0_RRESP = M00_AXI_rresp[1:0];
  assign m00_couplers_to_axi_interconnect_0_RVALID = M00_AXI_rvalid;
  assign m00_couplers_to_axi_interconnect_0_WREADY = M00_AXI_wready;
  assign m01_couplers_to_axi_interconnect_0_ARREADY = M01_AXI_arready;
  assign m01_couplers_to_axi_interconnect_0_AWREADY = M01_AXI_awready;
  assign m01_couplers_to_axi_interconnect_0_BRESP = M01_AXI_bresp[1:0];
  assign m01_couplers_to_axi_interconnect_0_BVALID = M01_AXI_bvalid;
  assign m01_couplers_to_axi_interconnect_0_RDATA = M01_AXI_rdata[31:0];
  assign m01_couplers_to_axi_interconnect_0_RRESP = M01_AXI_rresp[1:0];
  assign m01_couplers_to_axi_interconnect_0_RVALID = M01_AXI_rvalid;
  assign m01_couplers_to_axi_interconnect_0_WREADY = M01_AXI_wready;
  assign m02_couplers_to_axi_interconnect_0_ARREADY = M02_AXI_arready;
  assign m02_couplers_to_axi_interconnect_0_AWREADY = M02_AXI_awready;
  assign m02_couplers_to_axi_interconnect_0_BRESP = M02_AXI_bresp[1:0];
  assign m02_couplers_to_axi_interconnect_0_BVALID = M02_AXI_bvalid;
  assign m02_couplers_to_axi_interconnect_0_RDATA = M02_AXI_rdata[31:0];
  assign m02_couplers_to_axi_interconnect_0_RRESP = M02_AXI_rresp[1:0];
  assign m02_couplers_to_axi_interconnect_0_RVALID = M02_AXI_rvalid;
  assign m02_couplers_to_axi_interconnect_0_WREADY = M02_AXI_wready;
  m00_couplers_imp_R2G0XH m00_couplers
       (.M_ACLK(M00_ACLK_1),
        .M_ARESETN(M00_ARESETN_1),
        .M_AXI_araddr(m00_couplers_to_axi_interconnect_0_ARADDR),
        .M_AXI_arprot(m00_couplers_to_axi_interconnect_0_ARPROT),
        .M_AXI_arready(m00_couplers_to_axi_interconnect_0_ARREADY),
        .M_AXI_arvalid(m00_couplers_to_axi_interconnect_0_ARVALID),
        .M_AXI_awaddr(m00_couplers_to_axi_interconnect_0_AWADDR),
        .M_AXI_awprot(m00_couplers_to_axi_interconnect_0_AWPROT),
        .M_AXI_awready(m00_couplers_to_axi_interconnect_0_AWREADY),
        .M_AXI_awvalid(m00_couplers_to_axi_interconnect_0_AWVALID),
        .M_AXI_bready(m00_couplers_to_axi_interconnect_0_BREADY),
        .M_AXI_bresp(m00_couplers_to_axi_interconnect_0_BRESP),
        .M_AXI_bvalid(m00_couplers_to_axi_interconnect_0_BVALID),
        .M_AXI_rdata(m00_couplers_to_axi_interconnect_0_RDATA),
        .M_AXI_rready(m00_couplers_to_axi_interconnect_0_RREADY),
        .M_AXI_rresp(m00_couplers_to_axi_interconnect_0_RRESP),
        .M_AXI_rvalid(m00_couplers_to_axi_interconnect_0_RVALID),
        .M_AXI_wdata(m00_couplers_to_axi_interconnect_0_WDATA),
        .M_AXI_wready(m00_couplers_to_axi_interconnect_0_WREADY),
        .M_AXI_wstrb(m00_couplers_to_axi_interconnect_0_WSTRB),
        .M_AXI_wvalid(m00_couplers_to_axi_interconnect_0_WVALID),
        .S_ACLK(axi_interconnect_0_ACLK_net),
        .S_ARESETN(axi_interconnect_0_ARESETN_net),
        .S_AXI_araddr(xbar_to_m00_couplers_ARADDR),
        .S_AXI_arprot(xbar_to_m00_couplers_ARPROT),
        .S_AXI_arready(xbar_to_m00_couplers_ARREADY),
        .S_AXI_arvalid(xbar_to_m00_couplers_ARVALID),
        .S_AXI_awaddr(xbar_to_m00_couplers_AWADDR),
        .S_AXI_awprot(xbar_to_m00_couplers_AWPROT),
        .S_AXI_awready(xbar_to_m00_couplers_AWREADY),
        .S_AXI_awvalid(xbar_to_m00_couplers_AWVALID),
        .S_AXI_bready(xbar_to_m00_couplers_BREADY),
        .S_AXI_bresp(xbar_to_m00_couplers_BRESP),
        .S_AXI_bvalid(xbar_to_m00_couplers_BVALID),
        .S_AXI_rdata(xbar_to_m00_couplers_RDATA),
        .S_AXI_rready(xbar_to_m00_couplers_RREADY),
        .S_AXI_rresp(xbar_to_m00_couplers_RRESP),
        .S_AXI_rvalid(xbar_to_m00_couplers_RVALID),
        .S_AXI_wdata(xbar_to_m00_couplers_WDATA),
        .S_AXI_wready(xbar_to_m00_couplers_WREADY),
        .S_AXI_wstrb(xbar_to_m00_couplers_WSTRB),
        .S_AXI_wvalid(xbar_to_m00_couplers_WVALID));
  m01_couplers_imp_1YKJPRF m01_couplers
       (.M_ACLK(M01_ACLK_1),
        .M_ARESETN(M01_ARESETN_1),
        .M_AXI_araddr(m01_couplers_to_axi_interconnect_0_ARADDR),
        .M_AXI_arready(m01_couplers_to_axi_interconnect_0_ARREADY),
        .M_AXI_arvalid(m01_couplers_to_axi_interconnect_0_ARVALID),
        .M_AXI_awaddr(m01_couplers_to_axi_interconnect_0_AWADDR),
        .M_AXI_awready(m01_couplers_to_axi_interconnect_0_AWREADY),
        .M_AXI_awvalid(m01_couplers_to_axi_interconnect_0_AWVALID),
        .M_AXI_bready(m01_couplers_to_axi_interconnect_0_BREADY),
        .M_AXI_bresp(m01_couplers_to_axi_interconnect_0_BRESP),
        .M_AXI_bvalid(m01_couplers_to_axi_interconnect_0_BVALID),
        .M_AXI_rdata(m01_couplers_to_axi_interconnect_0_RDATA),
        .M_AXI_rready(m01_couplers_to_axi_interconnect_0_RREADY),
        .M_AXI_rresp(m01_couplers_to_axi_interconnect_0_RRESP),
        .M_AXI_rvalid(m01_couplers_to_axi_interconnect_0_RVALID),
        .M_AXI_wdata(m01_couplers_to_axi_interconnect_0_WDATA),
        .M_AXI_wready(m01_couplers_to_axi_interconnect_0_WREADY),
        .M_AXI_wstrb(m01_couplers_to_axi_interconnect_0_WSTRB),
        .M_AXI_wvalid(m01_couplers_to_axi_interconnect_0_WVALID),
        .S_ACLK(axi_interconnect_0_ACLK_net),
        .S_ARESETN(axi_interconnect_0_ARESETN_net),
        .S_AXI_araddr(xbar_to_m01_couplers_ARADDR),
        .S_AXI_arprot(xbar_to_m01_couplers_ARPROT),
        .S_AXI_arready(xbar_to_m01_couplers_ARREADY),
        .S_AXI_arvalid(xbar_to_m01_couplers_ARVALID),
        .S_AXI_awaddr(xbar_to_m01_couplers_AWADDR),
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
  m02_couplers_imp_10ZDWAW m02_couplers
       (.M_ACLK(M02_ACLK_1),
        .M_ARESETN(M02_ARESETN_1),
        .M_AXI_araddr(m02_couplers_to_axi_interconnect_0_ARADDR),
        .M_AXI_arready(m02_couplers_to_axi_interconnect_0_ARREADY),
        .M_AXI_arvalid(m02_couplers_to_axi_interconnect_0_ARVALID),
        .M_AXI_awaddr(m02_couplers_to_axi_interconnect_0_AWADDR),
        .M_AXI_awready(m02_couplers_to_axi_interconnect_0_AWREADY),
        .M_AXI_awvalid(m02_couplers_to_axi_interconnect_0_AWVALID),
        .M_AXI_bready(m02_couplers_to_axi_interconnect_0_BREADY),
        .M_AXI_bresp(m02_couplers_to_axi_interconnect_0_BRESP),
        .M_AXI_bvalid(m02_couplers_to_axi_interconnect_0_BVALID),
        .M_AXI_rdata(m02_couplers_to_axi_interconnect_0_RDATA),
        .M_AXI_rready(m02_couplers_to_axi_interconnect_0_RREADY),
        .M_AXI_rresp(m02_couplers_to_axi_interconnect_0_RRESP),
        .M_AXI_rvalid(m02_couplers_to_axi_interconnect_0_RVALID),
        .M_AXI_wdata(m02_couplers_to_axi_interconnect_0_WDATA),
        .M_AXI_wready(m02_couplers_to_axi_interconnect_0_WREADY),
        .M_AXI_wstrb(m02_couplers_to_axi_interconnect_0_WSTRB),
        .M_AXI_wvalid(m02_couplers_to_axi_interconnect_0_WVALID),
        .S_ACLK(axi_interconnect_0_ACLK_net),
        .S_ARESETN(axi_interconnect_0_ARESETN_net),
        .S_AXI_araddr(xbar_to_m02_couplers_ARADDR),
        .S_AXI_arprot(xbar_to_m02_couplers_ARPROT),
        .S_AXI_arready(xbar_to_m02_couplers_ARREADY),
        .S_AXI_arvalid(xbar_to_m02_couplers_ARVALID),
        .S_AXI_awaddr(xbar_to_m02_couplers_AWADDR),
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
  s00_couplers_imp_139VRFP s00_couplers
       (.M_ACLK(axi_interconnect_0_ACLK_net),
        .M_ARESETN(axi_interconnect_0_ARESETN_net),
        .M_AXI_araddr(s00_couplers_to_xbar_ARADDR),
        .M_AXI_arprot(s00_couplers_to_xbar_ARPROT),
        .M_AXI_arready(s00_couplers_to_xbar_ARREADY),
        .M_AXI_arvalid(s00_couplers_to_xbar_ARVALID),
        .M_AXI_awaddr(s00_couplers_to_xbar_AWADDR),
        .M_AXI_awprot(s00_couplers_to_xbar_AWPROT),
        .M_AXI_awready(s00_couplers_to_xbar_AWREADY),
        .M_AXI_awvalid(s00_couplers_to_xbar_AWVALID),
        .M_AXI_bready(s00_couplers_to_xbar_BREADY),
        .M_AXI_bresp(s00_couplers_to_xbar_BRESP),
        .M_AXI_bvalid(s00_couplers_to_xbar_BVALID),
        .M_AXI_rdata(s00_couplers_to_xbar_RDATA),
        .M_AXI_rready(s00_couplers_to_xbar_RREADY),
        .M_AXI_rresp(s00_couplers_to_xbar_RRESP),
        .M_AXI_rvalid(s00_couplers_to_xbar_RVALID),
        .M_AXI_wdata(s00_couplers_to_xbar_WDATA),
        .M_AXI_wready(s00_couplers_to_xbar_WREADY),
        .M_AXI_wstrb(s00_couplers_to_xbar_WSTRB),
        .M_AXI_wvalid(s00_couplers_to_xbar_WVALID),
        .S_ACLK(S00_ACLK_1),
        .S_ARESETN(S00_ARESETN_1),
        .S_AXI_araddr(axi_interconnect_0_to_s00_couplers_ARADDR),
        .S_AXI_arprot(axi_interconnect_0_to_s00_couplers_ARPROT),
        .S_AXI_arready(axi_interconnect_0_to_s00_couplers_ARREADY),
        .S_AXI_arvalid(axi_interconnect_0_to_s00_couplers_ARVALID),
        .S_AXI_awaddr(axi_interconnect_0_to_s00_couplers_AWADDR),
        .S_AXI_awprot(axi_interconnect_0_to_s00_couplers_AWPROT),
        .S_AXI_awready(axi_interconnect_0_to_s00_couplers_AWREADY),
        .S_AXI_awvalid(axi_interconnect_0_to_s00_couplers_AWVALID),
        .S_AXI_bready(axi_interconnect_0_to_s00_couplers_BREADY),
        .S_AXI_bresp(axi_interconnect_0_to_s00_couplers_BRESP),
        .S_AXI_bvalid(axi_interconnect_0_to_s00_couplers_BVALID),
        .S_AXI_rdata(axi_interconnect_0_to_s00_couplers_RDATA),
        .S_AXI_rready(axi_interconnect_0_to_s00_couplers_RREADY),
        .S_AXI_rresp(axi_interconnect_0_to_s00_couplers_RRESP),
        .S_AXI_rvalid(axi_interconnect_0_to_s00_couplers_RVALID),
        .S_AXI_wdata(axi_interconnect_0_to_s00_couplers_WDATA),
        .S_AXI_wready(axi_interconnect_0_to_s00_couplers_WREADY),
        .S_AXI_wstrb(axi_interconnect_0_to_s00_couplers_WSTRB),
        .S_AXI_wvalid(axi_interconnect_0_to_s00_couplers_WVALID));
  pfm_dynamic_xbar_1 xbar
       (.aclk(axi_interconnect_0_ACLK_net),
        .aresetn(axi_interconnect_0_ARESETN_net),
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
        .s_axi_araddr(s00_couplers_to_xbar_ARADDR),
        .s_axi_arprot(s00_couplers_to_xbar_ARPROT),
        .s_axi_arready(s00_couplers_to_xbar_ARREADY),
        .s_axi_arvalid(s00_couplers_to_xbar_ARVALID),
        .s_axi_awaddr(s00_couplers_to_xbar_AWADDR),
        .s_axi_awprot(s00_couplers_to_xbar_AWPROT),
        .s_axi_awready(s00_couplers_to_xbar_AWREADY),
        .s_axi_awvalid(s00_couplers_to_xbar_AWVALID),
        .s_axi_bready(s00_couplers_to_xbar_BREADY),
        .s_axi_bresp(s00_couplers_to_xbar_BRESP),
        .s_axi_bvalid(s00_couplers_to_xbar_BVALID),
        .s_axi_rdata(s00_couplers_to_xbar_RDATA),
        .s_axi_rready(s00_couplers_to_xbar_RREADY),
        .s_axi_rresp(s00_couplers_to_xbar_RRESP),
        .s_axi_rvalid(s00_couplers_to_xbar_RVALID),
        .s_axi_wdata(s00_couplers_to_xbar_WDATA),
        .s_axi_wready(s00_couplers_to_xbar_WREADY),
        .s_axi_wstrb(s00_couplers_to_xbar_WSTRB),
        .s_axi_wvalid(s00_couplers_to_xbar_WVALID));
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

  wire M00_ACLK_1;
  wire M00_ARESETN_1;
  wire M01_ACLK_1;
  wire M01_ARESETN_1;
  wire M02_ACLK_1;
  wire M02_ARESETN_1;
  wire M03_ACLK_1;
  wire M03_ARESETN_1;
  wire M04_ACLK_1;
  wire M04_ARESETN_1;
  wire M05_ACLK_1;
  wire M05_ARESETN_1;
  wire M06_ACLK_1;
  wire M06_ARESETN_1;
  wire M07_ACLK_1;
  wire M07_ARESETN_1;
  wire M08_ACLK_1;
  wire M08_ARESETN_1;
  wire S00_ACLK_1;
  wire S00_ARESETN_1;
  wire axil_intc_ACLK_net;
  wire axil_intc_ARESETN_net;
  wire [31:0]axil_intc_to_s00_couplers_ARADDR;
  wire [2:0]axil_intc_to_s00_couplers_ARPROT;
  wire [0:0]axil_intc_to_s00_couplers_ARREADY;
  wire [0:0]axil_intc_to_s00_couplers_ARVALID;
  wire [31:0]axil_intc_to_s00_couplers_AWADDR;
  wire [2:0]axil_intc_to_s00_couplers_AWPROT;
  wire [0:0]axil_intc_to_s00_couplers_AWREADY;
  wire [0:0]axil_intc_to_s00_couplers_AWVALID;
  wire [0:0]axil_intc_to_s00_couplers_BREADY;
  wire [1:0]axil_intc_to_s00_couplers_BRESP;
  wire [0:0]axil_intc_to_s00_couplers_BVALID;
  wire [31:0]axil_intc_to_s00_couplers_RDATA;
  wire [0:0]axil_intc_to_s00_couplers_RREADY;
  wire [1:0]axil_intc_to_s00_couplers_RRESP;
  wire [0:0]axil_intc_to_s00_couplers_RVALID;
  wire [31:0]axil_intc_to_s00_couplers_WDATA;
  wire [0:0]axil_intc_to_s00_couplers_WREADY;
  wire [3:0]axil_intc_to_s00_couplers_WSTRB;
  wire [0:0]axil_intc_to_s00_couplers_WVALID;
  wire [11:0]m00_couplers_to_axil_intc_ARADDR;
  wire [2:0]m00_couplers_to_axil_intc_ARPROT;
  wire m00_couplers_to_axil_intc_ARREADY;
  wire m00_couplers_to_axil_intc_ARVALID;
  wire [11:0]m00_couplers_to_axil_intc_AWADDR;
  wire [2:0]m00_couplers_to_axil_intc_AWPROT;
  wire m00_couplers_to_axil_intc_AWREADY;
  wire m00_couplers_to_axil_intc_AWVALID;
  wire m00_couplers_to_axil_intc_BREADY;
  wire [1:0]m00_couplers_to_axil_intc_BRESP;
  wire m00_couplers_to_axil_intc_BVALID;
  wire [31:0]m00_couplers_to_axil_intc_RDATA;
  wire m00_couplers_to_axil_intc_RREADY;
  wire [1:0]m00_couplers_to_axil_intc_RRESP;
  wire m00_couplers_to_axil_intc_RVALID;
  wire [31:0]m00_couplers_to_axil_intc_WDATA;
  wire m00_couplers_to_axil_intc_WREADY;
  wire [3:0]m00_couplers_to_axil_intc_WSTRB;
  wire m00_couplers_to_axil_intc_WVALID;
  wire [11:0]m01_couplers_to_axil_intc_ARADDR;
  wire [2:0]m01_couplers_to_axil_intc_ARPROT;
  wire m01_couplers_to_axil_intc_ARREADY;
  wire m01_couplers_to_axil_intc_ARVALID;
  wire [11:0]m01_couplers_to_axil_intc_AWADDR;
  wire [2:0]m01_couplers_to_axil_intc_AWPROT;
  wire m01_couplers_to_axil_intc_AWREADY;
  wire m01_couplers_to_axil_intc_AWVALID;
  wire m01_couplers_to_axil_intc_BREADY;
  wire [1:0]m01_couplers_to_axil_intc_BRESP;
  wire m01_couplers_to_axil_intc_BVALID;
  wire [31:0]m01_couplers_to_axil_intc_RDATA;
  wire m01_couplers_to_axil_intc_RREADY;
  wire [1:0]m01_couplers_to_axil_intc_RRESP;
  wire m01_couplers_to_axil_intc_RVALID;
  wire [31:0]m01_couplers_to_axil_intc_WDATA;
  wire m01_couplers_to_axil_intc_WREADY;
  wire [3:0]m01_couplers_to_axil_intc_WSTRB;
  wire m01_couplers_to_axil_intc_WVALID;
  wire [11:0]m02_couplers_to_axil_intc_ARADDR;
  wire [2:0]m02_couplers_to_axil_intc_ARPROT;
  wire m02_couplers_to_axil_intc_ARREADY;
  wire m02_couplers_to_axil_intc_ARVALID;
  wire [11:0]m02_couplers_to_axil_intc_AWADDR;
  wire [2:0]m02_couplers_to_axil_intc_AWPROT;
  wire m02_couplers_to_axil_intc_AWREADY;
  wire m02_couplers_to_axil_intc_AWVALID;
  wire m02_couplers_to_axil_intc_BREADY;
  wire [1:0]m02_couplers_to_axil_intc_BRESP;
  wire m02_couplers_to_axil_intc_BVALID;
  wire [31:0]m02_couplers_to_axil_intc_RDATA;
  wire m02_couplers_to_axil_intc_RREADY;
  wire [1:0]m02_couplers_to_axil_intc_RRESP;
  wire m02_couplers_to_axil_intc_RVALID;
  wire [31:0]m02_couplers_to_axil_intc_WDATA;
  wire m02_couplers_to_axil_intc_WREADY;
  wire [3:0]m02_couplers_to_axil_intc_WSTRB;
  wire m02_couplers_to_axil_intc_WVALID;
  wire [11:0]m03_couplers_to_axil_intc_ARADDR;
  wire [2:0]m03_couplers_to_axil_intc_ARPROT;
  wire m03_couplers_to_axil_intc_ARREADY;
  wire m03_couplers_to_axil_intc_ARVALID;
  wire [11:0]m03_couplers_to_axil_intc_AWADDR;
  wire [2:0]m03_couplers_to_axil_intc_AWPROT;
  wire m03_couplers_to_axil_intc_AWREADY;
  wire m03_couplers_to_axil_intc_AWVALID;
  wire m03_couplers_to_axil_intc_BREADY;
  wire [1:0]m03_couplers_to_axil_intc_BRESP;
  wire m03_couplers_to_axil_intc_BVALID;
  wire [31:0]m03_couplers_to_axil_intc_RDATA;
  wire m03_couplers_to_axil_intc_RREADY;
  wire [1:0]m03_couplers_to_axil_intc_RRESP;
  wire m03_couplers_to_axil_intc_RVALID;
  wire [31:0]m03_couplers_to_axil_intc_WDATA;
  wire m03_couplers_to_axil_intc_WREADY;
  wire [3:0]m03_couplers_to_axil_intc_WSTRB;
  wire m03_couplers_to_axil_intc_WVALID;
  wire [11:0]m04_couplers_to_axil_intc_ARADDR;
  wire m04_couplers_to_axil_intc_ARREADY;
  wire m04_couplers_to_axil_intc_ARVALID;
  wire [11:0]m04_couplers_to_axil_intc_AWADDR;
  wire m04_couplers_to_axil_intc_AWREADY;
  wire m04_couplers_to_axil_intc_AWVALID;
  wire m04_couplers_to_axil_intc_BREADY;
  wire [1:0]m04_couplers_to_axil_intc_BRESP;
  wire m04_couplers_to_axil_intc_BVALID;
  wire [31:0]m04_couplers_to_axil_intc_RDATA;
  wire m04_couplers_to_axil_intc_RREADY;
  wire [1:0]m04_couplers_to_axil_intc_RRESP;
  wire m04_couplers_to_axil_intc_RVALID;
  wire [31:0]m04_couplers_to_axil_intc_WDATA;
  wire m04_couplers_to_axil_intc_WREADY;
  wire [3:0]m04_couplers_to_axil_intc_WSTRB;
  wire m04_couplers_to_axil_intc_WVALID;
  wire [31:0]m05_couplers_to_axil_intc_ARADDR;
  wire m05_couplers_to_axil_intc_ARREADY;
  wire m05_couplers_to_axil_intc_ARVALID;
  wire [31:0]m05_couplers_to_axil_intc_AWADDR;
  wire m05_couplers_to_axil_intc_AWREADY;
  wire m05_couplers_to_axil_intc_AWVALID;
  wire m05_couplers_to_axil_intc_BREADY;
  wire [1:0]m05_couplers_to_axil_intc_BRESP;
  wire m05_couplers_to_axil_intc_BVALID;
  wire [31:0]m05_couplers_to_axil_intc_RDATA;
  wire m05_couplers_to_axil_intc_RREADY;
  wire [1:0]m05_couplers_to_axil_intc_RRESP;
  wire m05_couplers_to_axil_intc_RVALID;
  wire [31:0]m05_couplers_to_axil_intc_WDATA;
  wire m05_couplers_to_axil_intc_WREADY;
  wire [3:0]m05_couplers_to_axil_intc_WSTRB;
  wire m05_couplers_to_axil_intc_WVALID;
  wire [31:0]m06_couplers_to_axil_intc_ARADDR;
  wire [2:0]m06_couplers_to_axil_intc_ARPROT;
  wire m06_couplers_to_axil_intc_ARREADY;
  wire m06_couplers_to_axil_intc_ARVALID;
  wire [31:0]m06_couplers_to_axil_intc_AWADDR;
  wire [2:0]m06_couplers_to_axil_intc_AWPROT;
  wire m06_couplers_to_axil_intc_AWREADY;
  wire m06_couplers_to_axil_intc_AWVALID;
  wire m06_couplers_to_axil_intc_BREADY;
  wire [1:0]m06_couplers_to_axil_intc_BRESP;
  wire m06_couplers_to_axil_intc_BVALID;
  wire [31:0]m06_couplers_to_axil_intc_RDATA;
  wire m06_couplers_to_axil_intc_RREADY;
  wire [1:0]m06_couplers_to_axil_intc_RRESP;
  wire m06_couplers_to_axil_intc_RVALID;
  wire [31:0]m06_couplers_to_axil_intc_WDATA;
  wire m06_couplers_to_axil_intc_WREADY;
  wire [3:0]m06_couplers_to_axil_intc_WSTRB;
  wire m06_couplers_to_axil_intc_WVALID;
  wire [11:0]m07_couplers_to_axil_intc_ARADDR;
  wire [2:0]m07_couplers_to_axil_intc_ARPROT;
  wire m07_couplers_to_axil_intc_ARREADY;
  wire m07_couplers_to_axil_intc_ARVALID;
  wire [11:0]m07_couplers_to_axil_intc_AWADDR;
  wire [2:0]m07_couplers_to_axil_intc_AWPROT;
  wire m07_couplers_to_axil_intc_AWREADY;
  wire m07_couplers_to_axil_intc_AWVALID;
  wire m07_couplers_to_axil_intc_BREADY;
  wire [1:0]m07_couplers_to_axil_intc_BRESP;
  wire m07_couplers_to_axil_intc_BVALID;
  wire [31:0]m07_couplers_to_axil_intc_RDATA;
  wire m07_couplers_to_axil_intc_RREADY;
  wire [1:0]m07_couplers_to_axil_intc_RRESP;
  wire m07_couplers_to_axil_intc_RVALID;
  wire [31:0]m07_couplers_to_axil_intc_WDATA;
  wire m07_couplers_to_axil_intc_WREADY;
  wire [3:0]m07_couplers_to_axil_intc_WSTRB;
  wire m07_couplers_to_axil_intc_WVALID;
  wire [11:0]m08_couplers_to_axil_intc_ARADDR;
  wire [2:0]m08_couplers_to_axil_intc_ARPROT;
  wire m08_couplers_to_axil_intc_ARREADY;
  wire m08_couplers_to_axil_intc_ARVALID;
  wire [11:0]m08_couplers_to_axil_intc_AWADDR;
  wire [2:0]m08_couplers_to_axil_intc_AWPROT;
  wire m08_couplers_to_axil_intc_AWREADY;
  wire m08_couplers_to_axil_intc_AWVALID;
  wire m08_couplers_to_axil_intc_BREADY;
  wire [1:0]m08_couplers_to_axil_intc_BRESP;
  wire m08_couplers_to_axil_intc_BVALID;
  wire [31:0]m08_couplers_to_axil_intc_RDATA;
  wire m08_couplers_to_axil_intc_RREADY;
  wire [1:0]m08_couplers_to_axil_intc_RRESP;
  wire m08_couplers_to_axil_intc_RVALID;
  wire [31:0]m08_couplers_to_axil_intc_WDATA;
  wire m08_couplers_to_axil_intc_WREADY;
  wire [3:0]m08_couplers_to_axil_intc_WSTRB;
  wire m08_couplers_to_axil_intc_WVALID;
  wire [31:0]s00_couplers_to_xbar_ARADDR;
  wire [2:0]s00_couplers_to_xbar_ARPROT;
  wire [0:0]s00_couplers_to_xbar_ARREADY;
  wire [0:0]s00_couplers_to_xbar_ARVALID;
  wire [31:0]s00_couplers_to_xbar_AWADDR;
  wire [2:0]s00_couplers_to_xbar_AWPROT;
  wire [0:0]s00_couplers_to_xbar_AWREADY;
  wire [0:0]s00_couplers_to_xbar_AWVALID;
  wire [0:0]s00_couplers_to_xbar_BREADY;
  wire [1:0]s00_couplers_to_xbar_BRESP;
  wire [0:0]s00_couplers_to_xbar_BVALID;
  wire [31:0]s00_couplers_to_xbar_RDATA;
  wire [0:0]s00_couplers_to_xbar_RREADY;
  wire [1:0]s00_couplers_to_xbar_RRESP;
  wire [0:0]s00_couplers_to_xbar_RVALID;
  wire [31:0]s00_couplers_to_xbar_WDATA;
  wire [0:0]s00_couplers_to_xbar_WREADY;
  wire [3:0]s00_couplers_to_xbar_WSTRB;
  wire [0:0]s00_couplers_to_xbar_WVALID;
  wire [31:0]xbar_to_m00_couplers_ARADDR;
  wire [2:0]xbar_to_m00_couplers_ARPROT;
  wire xbar_to_m00_couplers_ARREADY;
  wire [0:0]xbar_to_m00_couplers_ARVALID;
  wire [31:0]xbar_to_m00_couplers_AWADDR;
  wire [2:0]xbar_to_m00_couplers_AWPROT;
  wire xbar_to_m00_couplers_AWREADY;
  wire [0:0]xbar_to_m00_couplers_AWVALID;
  wire [0:0]xbar_to_m00_couplers_BREADY;
  wire [1:0]xbar_to_m00_couplers_BRESP;
  wire xbar_to_m00_couplers_BVALID;
  wire [31:0]xbar_to_m00_couplers_RDATA;
  wire [0:0]xbar_to_m00_couplers_RREADY;
  wire [1:0]xbar_to_m00_couplers_RRESP;
  wire xbar_to_m00_couplers_RVALID;
  wire [31:0]xbar_to_m00_couplers_WDATA;
  wire xbar_to_m00_couplers_WREADY;
  wire [3:0]xbar_to_m00_couplers_WSTRB;
  wire [0:0]xbar_to_m00_couplers_WVALID;
  wire [63:32]xbar_to_m01_couplers_ARADDR;
  wire [5:3]xbar_to_m01_couplers_ARPROT;
  wire xbar_to_m01_couplers_ARREADY;
  wire [1:1]xbar_to_m01_couplers_ARVALID;
  wire [63:32]xbar_to_m01_couplers_AWADDR;
  wire [5:3]xbar_to_m01_couplers_AWPROT;
  wire xbar_to_m01_couplers_AWREADY;
  wire [1:1]xbar_to_m01_couplers_AWVALID;
  wire [1:1]xbar_to_m01_couplers_BREADY;
  wire [1:0]xbar_to_m01_couplers_BRESP;
  wire xbar_to_m01_couplers_BVALID;
  wire [31:0]xbar_to_m01_couplers_RDATA;
  wire [1:1]xbar_to_m01_couplers_RREADY;
  wire [1:0]xbar_to_m01_couplers_RRESP;
  wire xbar_to_m01_couplers_RVALID;
  wire [63:32]xbar_to_m01_couplers_WDATA;
  wire xbar_to_m01_couplers_WREADY;
  wire [7:4]xbar_to_m01_couplers_WSTRB;
  wire [1:1]xbar_to_m01_couplers_WVALID;
  wire [95:64]xbar_to_m02_couplers_ARADDR;
  wire [8:6]xbar_to_m02_couplers_ARPROT;
  wire xbar_to_m02_couplers_ARREADY;
  wire [2:2]xbar_to_m02_couplers_ARVALID;
  wire [95:64]xbar_to_m02_couplers_AWADDR;
  wire [8:6]xbar_to_m02_couplers_AWPROT;
  wire xbar_to_m02_couplers_AWREADY;
  wire [2:2]xbar_to_m02_couplers_AWVALID;
  wire [2:2]xbar_to_m02_couplers_BREADY;
  wire [1:0]xbar_to_m02_couplers_BRESP;
  wire xbar_to_m02_couplers_BVALID;
  wire [31:0]xbar_to_m02_couplers_RDATA;
  wire [2:2]xbar_to_m02_couplers_RREADY;
  wire [1:0]xbar_to_m02_couplers_RRESP;
  wire xbar_to_m02_couplers_RVALID;
  wire [95:64]xbar_to_m02_couplers_WDATA;
  wire xbar_to_m02_couplers_WREADY;
  wire [11:8]xbar_to_m02_couplers_WSTRB;
  wire [2:2]xbar_to_m02_couplers_WVALID;
  wire [127:96]xbar_to_m03_couplers_ARADDR;
  wire [11:9]xbar_to_m03_couplers_ARPROT;
  wire xbar_to_m03_couplers_ARREADY;
  wire [3:3]xbar_to_m03_couplers_ARVALID;
  wire [127:96]xbar_to_m03_couplers_AWADDR;
  wire [11:9]xbar_to_m03_couplers_AWPROT;
  wire xbar_to_m03_couplers_AWREADY;
  wire [3:3]xbar_to_m03_couplers_AWVALID;
  wire [3:3]xbar_to_m03_couplers_BREADY;
  wire [1:0]xbar_to_m03_couplers_BRESP;
  wire xbar_to_m03_couplers_BVALID;
  wire [31:0]xbar_to_m03_couplers_RDATA;
  wire [3:3]xbar_to_m03_couplers_RREADY;
  wire [1:0]xbar_to_m03_couplers_RRESP;
  wire xbar_to_m03_couplers_RVALID;
  wire [127:96]xbar_to_m03_couplers_WDATA;
  wire xbar_to_m03_couplers_WREADY;
  wire [15:12]xbar_to_m03_couplers_WSTRB;
  wire [3:3]xbar_to_m03_couplers_WVALID;
  wire [159:128]xbar_to_m04_couplers_ARADDR;
  wire [14:12]xbar_to_m04_couplers_ARPROT;
  wire xbar_to_m04_couplers_ARREADY;
  wire [4:4]xbar_to_m04_couplers_ARVALID;
  wire [159:128]xbar_to_m04_couplers_AWADDR;
  wire [14:12]xbar_to_m04_couplers_AWPROT;
  wire xbar_to_m04_couplers_AWREADY;
  wire [4:4]xbar_to_m04_couplers_AWVALID;
  wire [4:4]xbar_to_m04_couplers_BREADY;
  wire [1:0]xbar_to_m04_couplers_BRESP;
  wire xbar_to_m04_couplers_BVALID;
  wire [31:0]xbar_to_m04_couplers_RDATA;
  wire [4:4]xbar_to_m04_couplers_RREADY;
  wire [1:0]xbar_to_m04_couplers_RRESP;
  wire xbar_to_m04_couplers_RVALID;
  wire [159:128]xbar_to_m04_couplers_WDATA;
  wire xbar_to_m04_couplers_WREADY;
  wire [19:16]xbar_to_m04_couplers_WSTRB;
  wire [4:4]xbar_to_m04_couplers_WVALID;
  wire [191:160]xbar_to_m05_couplers_ARADDR;
  wire xbar_to_m05_couplers_ARREADY;
  wire [5:5]xbar_to_m05_couplers_ARVALID;
  wire [191:160]xbar_to_m05_couplers_AWADDR;
  wire xbar_to_m05_couplers_AWREADY;
  wire [5:5]xbar_to_m05_couplers_AWVALID;
  wire [5:5]xbar_to_m05_couplers_BREADY;
  wire [1:0]xbar_to_m05_couplers_BRESP;
  wire xbar_to_m05_couplers_BVALID;
  wire [31:0]xbar_to_m05_couplers_RDATA;
  wire [5:5]xbar_to_m05_couplers_RREADY;
  wire [1:0]xbar_to_m05_couplers_RRESP;
  wire xbar_to_m05_couplers_RVALID;
  wire [191:160]xbar_to_m05_couplers_WDATA;
  wire xbar_to_m05_couplers_WREADY;
  wire [23:20]xbar_to_m05_couplers_WSTRB;
  wire [5:5]xbar_to_m05_couplers_WVALID;
  wire [223:192]xbar_to_m06_couplers_ARADDR;
  wire [20:18]xbar_to_m06_couplers_ARPROT;
  wire xbar_to_m06_couplers_ARREADY;
  wire [6:6]xbar_to_m06_couplers_ARVALID;
  wire [223:192]xbar_to_m06_couplers_AWADDR;
  wire [20:18]xbar_to_m06_couplers_AWPROT;
  wire xbar_to_m06_couplers_AWREADY;
  wire [6:6]xbar_to_m06_couplers_AWVALID;
  wire [6:6]xbar_to_m06_couplers_BREADY;
  wire [1:0]xbar_to_m06_couplers_BRESP;
  wire xbar_to_m06_couplers_BVALID;
  wire [31:0]xbar_to_m06_couplers_RDATA;
  wire [6:6]xbar_to_m06_couplers_RREADY;
  wire [1:0]xbar_to_m06_couplers_RRESP;
  wire xbar_to_m06_couplers_RVALID;
  wire [223:192]xbar_to_m06_couplers_WDATA;
  wire xbar_to_m06_couplers_WREADY;
  wire [27:24]xbar_to_m06_couplers_WSTRB;
  wire [6:6]xbar_to_m06_couplers_WVALID;
  wire [255:224]xbar_to_m07_couplers_ARADDR;
  wire [23:21]xbar_to_m07_couplers_ARPROT;
  wire xbar_to_m07_couplers_ARREADY;
  wire [7:7]xbar_to_m07_couplers_ARVALID;
  wire [255:224]xbar_to_m07_couplers_AWADDR;
  wire [23:21]xbar_to_m07_couplers_AWPROT;
  wire xbar_to_m07_couplers_AWREADY;
  wire [7:7]xbar_to_m07_couplers_AWVALID;
  wire [7:7]xbar_to_m07_couplers_BREADY;
  wire [1:0]xbar_to_m07_couplers_BRESP;
  wire xbar_to_m07_couplers_BVALID;
  wire [31:0]xbar_to_m07_couplers_RDATA;
  wire [7:7]xbar_to_m07_couplers_RREADY;
  wire [1:0]xbar_to_m07_couplers_RRESP;
  wire xbar_to_m07_couplers_RVALID;
  wire [255:224]xbar_to_m07_couplers_WDATA;
  wire xbar_to_m07_couplers_WREADY;
  wire [31:28]xbar_to_m07_couplers_WSTRB;
  wire [7:7]xbar_to_m07_couplers_WVALID;
  wire [287:256]xbar_to_m08_couplers_ARADDR;
  wire [26:24]xbar_to_m08_couplers_ARPROT;
  wire xbar_to_m08_couplers_ARREADY;
  wire [8:8]xbar_to_m08_couplers_ARVALID;
  wire [287:256]xbar_to_m08_couplers_AWADDR;
  wire [26:24]xbar_to_m08_couplers_AWPROT;
  wire xbar_to_m08_couplers_AWREADY;
  wire [8:8]xbar_to_m08_couplers_AWVALID;
  wire [8:8]xbar_to_m08_couplers_BREADY;
  wire [1:0]xbar_to_m08_couplers_BRESP;
  wire xbar_to_m08_couplers_BVALID;
  wire [31:0]xbar_to_m08_couplers_RDATA;
  wire [8:8]xbar_to_m08_couplers_RREADY;
  wire [1:0]xbar_to_m08_couplers_RRESP;
  wire xbar_to_m08_couplers_RVALID;
  wire [287:256]xbar_to_m08_couplers_WDATA;
  wire xbar_to_m08_couplers_WREADY;
  wire [35:32]xbar_to_m08_couplers_WSTRB;
  wire [8:8]xbar_to_m08_couplers_WVALID;
  wire [26:0]NLW_xbar_m_axi_arprot_UNCONNECTED;
  wire [26:0]NLW_xbar_m_axi_awprot_UNCONNECTED;

  assign M00_ACLK_1 = M00_ACLK;
  assign M00_ARESETN_1 = M00_ARESETN;
  assign M00_AXI_araddr[11:0] = m00_couplers_to_axil_intc_ARADDR;
  assign M00_AXI_arprot[2:0] = m00_couplers_to_axil_intc_ARPROT;
  assign M00_AXI_arvalid = m00_couplers_to_axil_intc_ARVALID;
  assign M00_AXI_awaddr[11:0] = m00_couplers_to_axil_intc_AWADDR;
  assign M00_AXI_awprot[2:0] = m00_couplers_to_axil_intc_AWPROT;
  assign M00_AXI_awvalid = m00_couplers_to_axil_intc_AWVALID;
  assign M00_AXI_bready = m00_couplers_to_axil_intc_BREADY;
  assign M00_AXI_rready = m00_couplers_to_axil_intc_RREADY;
  assign M00_AXI_wdata[31:0] = m00_couplers_to_axil_intc_WDATA;
  assign M00_AXI_wstrb[3:0] = m00_couplers_to_axil_intc_WSTRB;
  assign M00_AXI_wvalid = m00_couplers_to_axil_intc_WVALID;
  assign M01_ACLK_1 = M01_ACLK;
  assign M01_ARESETN_1 = M01_ARESETN;
  assign M01_AXI_araddr[11:0] = m01_couplers_to_axil_intc_ARADDR;
  assign M01_AXI_arprot[2:0] = m01_couplers_to_axil_intc_ARPROT;
  assign M01_AXI_arvalid = m01_couplers_to_axil_intc_ARVALID;
  assign M01_AXI_awaddr[11:0] = m01_couplers_to_axil_intc_AWADDR;
  assign M01_AXI_awprot[2:0] = m01_couplers_to_axil_intc_AWPROT;
  assign M01_AXI_awvalid = m01_couplers_to_axil_intc_AWVALID;
  assign M01_AXI_bready = m01_couplers_to_axil_intc_BREADY;
  assign M01_AXI_rready = m01_couplers_to_axil_intc_RREADY;
  assign M01_AXI_wdata[31:0] = m01_couplers_to_axil_intc_WDATA;
  assign M01_AXI_wstrb[3:0] = m01_couplers_to_axil_intc_WSTRB;
  assign M01_AXI_wvalid = m01_couplers_to_axil_intc_WVALID;
  assign M02_ACLK_1 = M02_ACLK;
  assign M02_ARESETN_1 = M02_ARESETN;
  assign M02_AXI_araddr[11:0] = m02_couplers_to_axil_intc_ARADDR;
  assign M02_AXI_arprot[2:0] = m02_couplers_to_axil_intc_ARPROT;
  assign M02_AXI_arvalid = m02_couplers_to_axil_intc_ARVALID;
  assign M02_AXI_awaddr[11:0] = m02_couplers_to_axil_intc_AWADDR;
  assign M02_AXI_awprot[2:0] = m02_couplers_to_axil_intc_AWPROT;
  assign M02_AXI_awvalid = m02_couplers_to_axil_intc_AWVALID;
  assign M02_AXI_bready = m02_couplers_to_axil_intc_BREADY;
  assign M02_AXI_rready = m02_couplers_to_axil_intc_RREADY;
  assign M02_AXI_wdata[31:0] = m02_couplers_to_axil_intc_WDATA;
  assign M02_AXI_wstrb[3:0] = m02_couplers_to_axil_intc_WSTRB;
  assign M02_AXI_wvalid = m02_couplers_to_axil_intc_WVALID;
  assign M03_ACLK_1 = M03_ACLK;
  assign M03_ARESETN_1 = M03_ARESETN;
  assign M03_AXI_araddr[11:0] = m03_couplers_to_axil_intc_ARADDR;
  assign M03_AXI_arprot[2:0] = m03_couplers_to_axil_intc_ARPROT;
  assign M03_AXI_arvalid = m03_couplers_to_axil_intc_ARVALID;
  assign M03_AXI_awaddr[11:0] = m03_couplers_to_axil_intc_AWADDR;
  assign M03_AXI_awprot[2:0] = m03_couplers_to_axil_intc_AWPROT;
  assign M03_AXI_awvalid = m03_couplers_to_axil_intc_AWVALID;
  assign M03_AXI_bready = m03_couplers_to_axil_intc_BREADY;
  assign M03_AXI_rready = m03_couplers_to_axil_intc_RREADY;
  assign M03_AXI_wdata[31:0] = m03_couplers_to_axil_intc_WDATA;
  assign M03_AXI_wstrb[3:0] = m03_couplers_to_axil_intc_WSTRB;
  assign M03_AXI_wvalid = m03_couplers_to_axil_intc_WVALID;
  assign M04_ACLK_1 = M04_ACLK;
  assign M04_ARESETN_1 = M04_ARESETN;
  assign M04_AXI_araddr[11:0] = m04_couplers_to_axil_intc_ARADDR;
  assign M04_AXI_arvalid = m04_couplers_to_axil_intc_ARVALID;
  assign M04_AXI_awaddr[11:0] = m04_couplers_to_axil_intc_AWADDR;
  assign M04_AXI_awvalid = m04_couplers_to_axil_intc_AWVALID;
  assign M04_AXI_bready = m04_couplers_to_axil_intc_BREADY;
  assign M04_AXI_rready = m04_couplers_to_axil_intc_RREADY;
  assign M04_AXI_wdata[31:0] = m04_couplers_to_axil_intc_WDATA;
  assign M04_AXI_wstrb[3:0] = m04_couplers_to_axil_intc_WSTRB;
  assign M04_AXI_wvalid = m04_couplers_to_axil_intc_WVALID;
  assign M05_ACLK_1 = M05_ACLK;
  assign M05_ARESETN_1 = M05_ARESETN;
  assign M05_AXI_araddr[31:0] = m05_couplers_to_axil_intc_ARADDR;
  assign M05_AXI_arvalid = m05_couplers_to_axil_intc_ARVALID;
  assign M05_AXI_awaddr[31:0] = m05_couplers_to_axil_intc_AWADDR;
  assign M05_AXI_awvalid = m05_couplers_to_axil_intc_AWVALID;
  assign M05_AXI_bready = m05_couplers_to_axil_intc_BREADY;
  assign M05_AXI_rready = m05_couplers_to_axil_intc_RREADY;
  assign M05_AXI_wdata[31:0] = m05_couplers_to_axil_intc_WDATA;
  assign M05_AXI_wstrb[3:0] = m05_couplers_to_axil_intc_WSTRB;
  assign M05_AXI_wvalid = m05_couplers_to_axil_intc_WVALID;
  assign M06_ACLK_1 = M06_ACLK;
  assign M06_ARESETN_1 = M06_ARESETN;
  assign M06_AXI_araddr[31:0] = m06_couplers_to_axil_intc_ARADDR;
  assign M06_AXI_arprot[2:0] = m06_couplers_to_axil_intc_ARPROT;
  assign M06_AXI_arvalid = m06_couplers_to_axil_intc_ARVALID;
  assign M06_AXI_awaddr[31:0] = m06_couplers_to_axil_intc_AWADDR;
  assign M06_AXI_awprot[2:0] = m06_couplers_to_axil_intc_AWPROT;
  assign M06_AXI_awvalid = m06_couplers_to_axil_intc_AWVALID;
  assign M06_AXI_bready = m06_couplers_to_axil_intc_BREADY;
  assign M06_AXI_rready = m06_couplers_to_axil_intc_RREADY;
  assign M06_AXI_wdata[31:0] = m06_couplers_to_axil_intc_WDATA;
  assign M06_AXI_wstrb[3:0] = m06_couplers_to_axil_intc_WSTRB;
  assign M06_AXI_wvalid = m06_couplers_to_axil_intc_WVALID;
  assign M07_ACLK_1 = M07_ACLK;
  assign M07_ARESETN_1 = M07_ARESETN;
  assign M07_AXI_araddr[11:0] = m07_couplers_to_axil_intc_ARADDR;
  assign M07_AXI_arprot[2:0] = m07_couplers_to_axil_intc_ARPROT;
  assign M07_AXI_arvalid = m07_couplers_to_axil_intc_ARVALID;
  assign M07_AXI_awaddr[11:0] = m07_couplers_to_axil_intc_AWADDR;
  assign M07_AXI_awprot[2:0] = m07_couplers_to_axil_intc_AWPROT;
  assign M07_AXI_awvalid = m07_couplers_to_axil_intc_AWVALID;
  assign M07_AXI_bready = m07_couplers_to_axil_intc_BREADY;
  assign M07_AXI_rready = m07_couplers_to_axil_intc_RREADY;
  assign M07_AXI_wdata[31:0] = m07_couplers_to_axil_intc_WDATA;
  assign M07_AXI_wstrb[3:0] = m07_couplers_to_axil_intc_WSTRB;
  assign M07_AXI_wvalid = m07_couplers_to_axil_intc_WVALID;
  assign M08_ACLK_1 = M08_ACLK;
  assign M08_ARESETN_1 = M08_ARESETN;
  assign M08_AXI_araddr[11:0] = m08_couplers_to_axil_intc_ARADDR;
  assign M08_AXI_arprot[2:0] = m08_couplers_to_axil_intc_ARPROT;
  assign M08_AXI_arvalid = m08_couplers_to_axil_intc_ARVALID;
  assign M08_AXI_awaddr[11:0] = m08_couplers_to_axil_intc_AWADDR;
  assign M08_AXI_awprot[2:0] = m08_couplers_to_axil_intc_AWPROT;
  assign M08_AXI_awvalid = m08_couplers_to_axil_intc_AWVALID;
  assign M08_AXI_bready = m08_couplers_to_axil_intc_BREADY;
  assign M08_AXI_rready = m08_couplers_to_axil_intc_RREADY;
  assign M08_AXI_wdata[31:0] = m08_couplers_to_axil_intc_WDATA;
  assign M08_AXI_wstrb[3:0] = m08_couplers_to_axil_intc_WSTRB;
  assign M08_AXI_wvalid = m08_couplers_to_axil_intc_WVALID;
  assign S00_ACLK_1 = S00_ACLK;
  assign S00_ARESETN_1 = S00_ARESETN;
  assign S00_AXI_arready[0] = axil_intc_to_s00_couplers_ARREADY;
  assign S00_AXI_awready[0] = axil_intc_to_s00_couplers_AWREADY;
  assign S00_AXI_bresp[1:0] = axil_intc_to_s00_couplers_BRESP;
  assign S00_AXI_bvalid[0] = axil_intc_to_s00_couplers_BVALID;
  assign S00_AXI_rdata[31:0] = axil_intc_to_s00_couplers_RDATA;
  assign S00_AXI_rresp[1:0] = axil_intc_to_s00_couplers_RRESP;
  assign S00_AXI_rvalid[0] = axil_intc_to_s00_couplers_RVALID;
  assign S00_AXI_wready[0] = axil_intc_to_s00_couplers_WREADY;
  assign axil_intc_ACLK_net = ACLK;
  assign axil_intc_ARESETN_net = ARESETN;
  assign axil_intc_to_s00_couplers_ARADDR = S00_AXI_araddr[31:0];
  assign axil_intc_to_s00_couplers_ARPROT = S00_AXI_arprot[2:0];
  assign axil_intc_to_s00_couplers_ARVALID = S00_AXI_arvalid[0];
  assign axil_intc_to_s00_couplers_AWADDR = S00_AXI_awaddr[31:0];
  assign axil_intc_to_s00_couplers_AWPROT = S00_AXI_awprot[2:0];
  assign axil_intc_to_s00_couplers_AWVALID = S00_AXI_awvalid[0];
  assign axil_intc_to_s00_couplers_BREADY = S00_AXI_bready[0];
  assign axil_intc_to_s00_couplers_RREADY = S00_AXI_rready[0];
  assign axil_intc_to_s00_couplers_WDATA = S00_AXI_wdata[31:0];
  assign axil_intc_to_s00_couplers_WSTRB = S00_AXI_wstrb[3:0];
  assign axil_intc_to_s00_couplers_WVALID = S00_AXI_wvalid[0];
  assign m00_couplers_to_axil_intc_ARREADY = M00_AXI_arready;
  assign m00_couplers_to_axil_intc_AWREADY = M00_AXI_awready;
  assign m00_couplers_to_axil_intc_BRESP = M00_AXI_bresp[1:0];
  assign m00_couplers_to_axil_intc_BVALID = M00_AXI_bvalid;
  assign m00_couplers_to_axil_intc_RDATA = M00_AXI_rdata[31:0];
  assign m00_couplers_to_axil_intc_RRESP = M00_AXI_rresp[1:0];
  assign m00_couplers_to_axil_intc_RVALID = M00_AXI_rvalid;
  assign m00_couplers_to_axil_intc_WREADY = M00_AXI_wready;
  assign m01_couplers_to_axil_intc_ARREADY = M01_AXI_arready;
  assign m01_couplers_to_axil_intc_AWREADY = M01_AXI_awready;
  assign m01_couplers_to_axil_intc_BRESP = M01_AXI_bresp[1:0];
  assign m01_couplers_to_axil_intc_BVALID = M01_AXI_bvalid;
  assign m01_couplers_to_axil_intc_RDATA = M01_AXI_rdata[31:0];
  assign m01_couplers_to_axil_intc_RRESP = M01_AXI_rresp[1:0];
  assign m01_couplers_to_axil_intc_RVALID = M01_AXI_rvalid;
  assign m01_couplers_to_axil_intc_WREADY = M01_AXI_wready;
  assign m02_couplers_to_axil_intc_ARREADY = M02_AXI_arready;
  assign m02_couplers_to_axil_intc_AWREADY = M02_AXI_awready;
  assign m02_couplers_to_axil_intc_BRESP = M02_AXI_bresp[1:0];
  assign m02_couplers_to_axil_intc_BVALID = M02_AXI_bvalid;
  assign m02_couplers_to_axil_intc_RDATA = M02_AXI_rdata[31:0];
  assign m02_couplers_to_axil_intc_RRESP = M02_AXI_rresp[1:0];
  assign m02_couplers_to_axil_intc_RVALID = M02_AXI_rvalid;
  assign m02_couplers_to_axil_intc_WREADY = M02_AXI_wready;
  assign m03_couplers_to_axil_intc_ARREADY = M03_AXI_arready;
  assign m03_couplers_to_axil_intc_AWREADY = M03_AXI_awready;
  assign m03_couplers_to_axil_intc_BRESP = M03_AXI_bresp[1:0];
  assign m03_couplers_to_axil_intc_BVALID = M03_AXI_bvalid;
  assign m03_couplers_to_axil_intc_RDATA = M03_AXI_rdata[31:0];
  assign m03_couplers_to_axil_intc_RRESP = M03_AXI_rresp[1:0];
  assign m03_couplers_to_axil_intc_RVALID = M03_AXI_rvalid;
  assign m03_couplers_to_axil_intc_WREADY = M03_AXI_wready;
  assign m04_couplers_to_axil_intc_ARREADY = M04_AXI_arready;
  assign m04_couplers_to_axil_intc_AWREADY = M04_AXI_awready;
  assign m04_couplers_to_axil_intc_BRESP = M04_AXI_bresp[1:0];
  assign m04_couplers_to_axil_intc_BVALID = M04_AXI_bvalid;
  assign m04_couplers_to_axil_intc_RDATA = M04_AXI_rdata[31:0];
  assign m04_couplers_to_axil_intc_RRESP = M04_AXI_rresp[1:0];
  assign m04_couplers_to_axil_intc_RVALID = M04_AXI_rvalid;
  assign m04_couplers_to_axil_intc_WREADY = M04_AXI_wready;
  assign m05_couplers_to_axil_intc_ARREADY = M05_AXI_arready;
  assign m05_couplers_to_axil_intc_AWREADY = M05_AXI_awready;
  assign m05_couplers_to_axil_intc_BRESP = M05_AXI_bresp[1:0];
  assign m05_couplers_to_axil_intc_BVALID = M05_AXI_bvalid;
  assign m05_couplers_to_axil_intc_RDATA = M05_AXI_rdata[31:0];
  assign m05_couplers_to_axil_intc_RRESP = M05_AXI_rresp[1:0];
  assign m05_couplers_to_axil_intc_RVALID = M05_AXI_rvalid;
  assign m05_couplers_to_axil_intc_WREADY = M05_AXI_wready;
  assign m06_couplers_to_axil_intc_ARREADY = M06_AXI_arready;
  assign m06_couplers_to_axil_intc_AWREADY = M06_AXI_awready;
  assign m06_couplers_to_axil_intc_BRESP = M06_AXI_bresp[1:0];
  assign m06_couplers_to_axil_intc_BVALID = M06_AXI_bvalid;
  assign m06_couplers_to_axil_intc_RDATA = M06_AXI_rdata[31:0];
  assign m06_couplers_to_axil_intc_RRESP = M06_AXI_rresp[1:0];
  assign m06_couplers_to_axil_intc_RVALID = M06_AXI_rvalid;
  assign m06_couplers_to_axil_intc_WREADY = M06_AXI_wready;
  assign m07_couplers_to_axil_intc_ARREADY = M07_AXI_arready;
  assign m07_couplers_to_axil_intc_AWREADY = M07_AXI_awready;
  assign m07_couplers_to_axil_intc_BRESP = M07_AXI_bresp[1:0];
  assign m07_couplers_to_axil_intc_BVALID = M07_AXI_bvalid;
  assign m07_couplers_to_axil_intc_RDATA = M07_AXI_rdata[31:0];
  assign m07_couplers_to_axil_intc_RRESP = M07_AXI_rresp[1:0];
  assign m07_couplers_to_axil_intc_RVALID = M07_AXI_rvalid;
  assign m07_couplers_to_axil_intc_WREADY = M07_AXI_wready;
  assign m08_couplers_to_axil_intc_ARREADY = M08_AXI_arready;
  assign m08_couplers_to_axil_intc_AWREADY = M08_AXI_awready;
  assign m08_couplers_to_axil_intc_BRESP = M08_AXI_bresp[1:0];
  assign m08_couplers_to_axil_intc_BVALID = M08_AXI_bvalid;
  assign m08_couplers_to_axil_intc_RDATA = M08_AXI_rdata[31:0];
  assign m08_couplers_to_axil_intc_RRESP = M08_AXI_rresp[1:0];
  assign m08_couplers_to_axil_intc_RVALID = M08_AXI_rvalid;
  assign m08_couplers_to_axil_intc_WREADY = M08_AXI_wready;
  m00_couplers_imp_39WDH8 m00_couplers
       (.M_ACLK(M00_ACLK_1),
        .M_ARESETN(M00_ARESETN_1),
        .M_AXI_araddr(m00_couplers_to_axil_intc_ARADDR),
        .M_AXI_arprot(m00_couplers_to_axil_intc_ARPROT),
        .M_AXI_arready(m00_couplers_to_axil_intc_ARREADY),
        .M_AXI_arvalid(m00_couplers_to_axil_intc_ARVALID),
        .M_AXI_awaddr(m00_couplers_to_axil_intc_AWADDR),
        .M_AXI_awprot(m00_couplers_to_axil_intc_AWPROT),
        .M_AXI_awready(m00_couplers_to_axil_intc_AWREADY),
        .M_AXI_awvalid(m00_couplers_to_axil_intc_AWVALID),
        .M_AXI_bready(m00_couplers_to_axil_intc_BREADY),
        .M_AXI_bresp(m00_couplers_to_axil_intc_BRESP),
        .M_AXI_bvalid(m00_couplers_to_axil_intc_BVALID),
        .M_AXI_rdata(m00_couplers_to_axil_intc_RDATA),
        .M_AXI_rready(m00_couplers_to_axil_intc_RREADY),
        .M_AXI_rresp(m00_couplers_to_axil_intc_RRESP),
        .M_AXI_rvalid(m00_couplers_to_axil_intc_RVALID),
        .M_AXI_wdata(m00_couplers_to_axil_intc_WDATA),
        .M_AXI_wready(m00_couplers_to_axil_intc_WREADY),
        .M_AXI_wstrb(m00_couplers_to_axil_intc_WSTRB),
        .M_AXI_wvalid(m00_couplers_to_axil_intc_WVALID),
        .S_ACLK(axil_intc_ACLK_net),
        .S_ARESETN(axil_intc_ARESETN_net),
        .S_AXI_araddr(xbar_to_m00_couplers_ARADDR),
        .S_AXI_arprot(xbar_to_m00_couplers_ARPROT),
        .S_AXI_arready(xbar_to_m00_couplers_ARREADY),
        .S_AXI_arvalid(xbar_to_m00_couplers_ARVALID),
        .S_AXI_awaddr(xbar_to_m00_couplers_AWADDR),
        .S_AXI_awprot(xbar_to_m00_couplers_AWPROT),
        .S_AXI_awready(xbar_to_m00_couplers_AWREADY),
        .S_AXI_awvalid(xbar_to_m00_couplers_AWVALID),
        .S_AXI_bready(xbar_to_m00_couplers_BREADY),
        .S_AXI_bresp(xbar_to_m00_couplers_BRESP),
        .S_AXI_bvalid(xbar_to_m00_couplers_BVALID),
        .S_AXI_rdata(xbar_to_m00_couplers_RDATA),
        .S_AXI_rready(xbar_to_m00_couplers_RREADY),
        .S_AXI_rresp(xbar_to_m00_couplers_RRESP),
        .S_AXI_rvalid(xbar_to_m00_couplers_RVALID),
        .S_AXI_wdata(xbar_to_m00_couplers_WDATA),
        .S_AXI_wready(xbar_to_m00_couplers_WREADY),
        .S_AXI_wstrb(xbar_to_m00_couplers_WSTRB),
        .S_AXI_wvalid(xbar_to_m00_couplers_WVALID));
  m01_couplers_imp_1538EJM m01_couplers
       (.M_ACLK(M01_ACLK_1),
        .M_ARESETN(M01_ARESETN_1),
        .M_AXI_araddr(m01_couplers_to_axil_intc_ARADDR),
        .M_AXI_arprot(m01_couplers_to_axil_intc_ARPROT),
        .M_AXI_arready(m01_couplers_to_axil_intc_ARREADY),
        .M_AXI_arvalid(m01_couplers_to_axil_intc_ARVALID),
        .M_AXI_awaddr(m01_couplers_to_axil_intc_AWADDR),
        .M_AXI_awprot(m01_couplers_to_axil_intc_AWPROT),
        .M_AXI_awready(m01_couplers_to_axil_intc_AWREADY),
        .M_AXI_awvalid(m01_couplers_to_axil_intc_AWVALID),
        .M_AXI_bready(m01_couplers_to_axil_intc_BREADY),
        .M_AXI_bresp(m01_couplers_to_axil_intc_BRESP),
        .M_AXI_bvalid(m01_couplers_to_axil_intc_BVALID),
        .M_AXI_rdata(m01_couplers_to_axil_intc_RDATA),
        .M_AXI_rready(m01_couplers_to_axil_intc_RREADY),
        .M_AXI_rresp(m01_couplers_to_axil_intc_RRESP),
        .M_AXI_rvalid(m01_couplers_to_axil_intc_RVALID),
        .M_AXI_wdata(m01_couplers_to_axil_intc_WDATA),
        .M_AXI_wready(m01_couplers_to_axil_intc_WREADY),
        .M_AXI_wstrb(m01_couplers_to_axil_intc_WSTRB),
        .M_AXI_wvalid(m01_couplers_to_axil_intc_WVALID),
        .S_ACLK(axil_intc_ACLK_net),
        .S_ARESETN(axil_intc_ARESETN_net),
        .S_AXI_araddr(xbar_to_m01_couplers_ARADDR),
        .S_AXI_arprot(xbar_to_m01_couplers_ARPROT),
        .S_AXI_arready(xbar_to_m01_couplers_ARREADY),
        .S_AXI_arvalid(xbar_to_m01_couplers_ARVALID),
        .S_AXI_awaddr(xbar_to_m01_couplers_AWADDR),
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
  m02_couplers_imp_1UBOH8H m02_couplers
       (.M_ACLK(M02_ACLK_1),
        .M_ARESETN(M02_ARESETN_1),
        .M_AXI_araddr(m02_couplers_to_axil_intc_ARADDR),
        .M_AXI_arprot(m02_couplers_to_axil_intc_ARPROT),
        .M_AXI_arready(m02_couplers_to_axil_intc_ARREADY),
        .M_AXI_arvalid(m02_couplers_to_axil_intc_ARVALID),
        .M_AXI_awaddr(m02_couplers_to_axil_intc_AWADDR),
        .M_AXI_awprot(m02_couplers_to_axil_intc_AWPROT),
        .M_AXI_awready(m02_couplers_to_axil_intc_AWREADY),
        .M_AXI_awvalid(m02_couplers_to_axil_intc_AWVALID),
        .M_AXI_bready(m02_couplers_to_axil_intc_BREADY),
        .M_AXI_bresp(m02_couplers_to_axil_intc_BRESP),
        .M_AXI_bvalid(m02_couplers_to_axil_intc_BVALID),
        .M_AXI_rdata(m02_couplers_to_axil_intc_RDATA),
        .M_AXI_rready(m02_couplers_to_axil_intc_RREADY),
        .M_AXI_rresp(m02_couplers_to_axil_intc_RRESP),
        .M_AXI_rvalid(m02_couplers_to_axil_intc_RVALID),
        .M_AXI_wdata(m02_couplers_to_axil_intc_WDATA),
        .M_AXI_wready(m02_couplers_to_axil_intc_WREADY),
        .M_AXI_wstrb(m02_couplers_to_axil_intc_WSTRB),
        .M_AXI_wvalid(m02_couplers_to_axil_intc_WVALID),
        .S_ACLK(axil_intc_ACLK_net),
        .S_ARESETN(axil_intc_ARESETN_net),
        .S_AXI_araddr(xbar_to_m02_couplers_ARADDR),
        .S_AXI_arprot(xbar_to_m02_couplers_ARPROT),
        .S_AXI_arready(xbar_to_m02_couplers_ARREADY),
        .S_AXI_arvalid(xbar_to_m02_couplers_ARVALID),
        .S_AXI_awaddr(xbar_to_m02_couplers_AWADDR),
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
  m03_couplers_imp_VAZ3RZ m03_couplers
       (.M_ACLK(M03_ACLK_1),
        .M_ARESETN(M03_ARESETN_1),
        .M_AXI_araddr(m03_couplers_to_axil_intc_ARADDR),
        .M_AXI_arprot(m03_couplers_to_axil_intc_ARPROT),
        .M_AXI_arready(m03_couplers_to_axil_intc_ARREADY),
        .M_AXI_arvalid(m03_couplers_to_axil_intc_ARVALID),
        .M_AXI_awaddr(m03_couplers_to_axil_intc_AWADDR),
        .M_AXI_awprot(m03_couplers_to_axil_intc_AWPROT),
        .M_AXI_awready(m03_couplers_to_axil_intc_AWREADY),
        .M_AXI_awvalid(m03_couplers_to_axil_intc_AWVALID),
        .M_AXI_bready(m03_couplers_to_axil_intc_BREADY),
        .M_AXI_bresp(m03_couplers_to_axil_intc_BRESP),
        .M_AXI_bvalid(m03_couplers_to_axil_intc_BVALID),
        .M_AXI_rdata(m03_couplers_to_axil_intc_RDATA),
        .M_AXI_rready(m03_couplers_to_axil_intc_RREADY),
        .M_AXI_rresp(m03_couplers_to_axil_intc_RRESP),
        .M_AXI_rvalid(m03_couplers_to_axil_intc_RVALID),
        .M_AXI_wdata(m03_couplers_to_axil_intc_WDATA),
        .M_AXI_wready(m03_couplers_to_axil_intc_WREADY),
        .M_AXI_wstrb(m03_couplers_to_axil_intc_WSTRB),
        .M_AXI_wvalid(m03_couplers_to_axil_intc_WVALID),
        .S_ACLK(axil_intc_ACLK_net),
        .S_ARESETN(axil_intc_ARESETN_net),
        .S_AXI_araddr(xbar_to_m03_couplers_ARADDR),
        .S_AXI_arprot(xbar_to_m03_couplers_ARPROT),
        .S_AXI_arready(xbar_to_m03_couplers_ARREADY),
        .S_AXI_arvalid(xbar_to_m03_couplers_ARVALID),
        .S_AXI_awaddr(xbar_to_m03_couplers_AWADDR),
        .S_AXI_awprot(xbar_to_m03_couplers_AWPROT),
        .S_AXI_awready(xbar_to_m03_couplers_AWREADY),
        .S_AXI_awvalid(xbar_to_m03_couplers_AWVALID),
        .S_AXI_bready(xbar_to_m03_couplers_BREADY),
        .S_AXI_bresp(xbar_to_m03_couplers_BRESP),
        .S_AXI_bvalid(xbar_to_m03_couplers_BVALID),
        .S_AXI_rdata(xbar_to_m03_couplers_RDATA),
        .S_AXI_rready(xbar_to_m03_couplers_RREADY),
        .S_AXI_rresp(xbar_to_m03_couplers_RRESP),
        .S_AXI_rvalid(xbar_to_m03_couplers_RVALID),
        .S_AXI_wdata(xbar_to_m03_couplers_WDATA),
        .S_AXI_wready(xbar_to_m03_couplers_WREADY),
        .S_AXI_wstrb(xbar_to_m03_couplers_WSTRB),
        .S_AXI_wvalid(xbar_to_m03_couplers_WVALID));
  m04_couplers_imp_6ZRSSN m04_couplers
       (.M_ACLK(M04_ACLK_1),
        .M_ARESETN(M04_ARESETN_1),
        .M_AXI_araddr(m04_couplers_to_axil_intc_ARADDR),
        .M_AXI_arready(m04_couplers_to_axil_intc_ARREADY),
        .M_AXI_arvalid(m04_couplers_to_axil_intc_ARVALID),
        .M_AXI_awaddr(m04_couplers_to_axil_intc_AWADDR),
        .M_AXI_awready(m04_couplers_to_axil_intc_AWREADY),
        .M_AXI_awvalid(m04_couplers_to_axil_intc_AWVALID),
        .M_AXI_bready(m04_couplers_to_axil_intc_BREADY),
        .M_AXI_bresp(m04_couplers_to_axil_intc_BRESP),
        .M_AXI_bvalid(m04_couplers_to_axil_intc_BVALID),
        .M_AXI_rdata(m04_couplers_to_axil_intc_RDATA),
        .M_AXI_rready(m04_couplers_to_axil_intc_RREADY),
        .M_AXI_rresp(m04_couplers_to_axil_intc_RRESP),
        .M_AXI_rvalid(m04_couplers_to_axil_intc_RVALID),
        .M_AXI_wdata(m04_couplers_to_axil_intc_WDATA),
        .M_AXI_wready(m04_couplers_to_axil_intc_WREADY),
        .M_AXI_wstrb(m04_couplers_to_axil_intc_WSTRB),
        .M_AXI_wvalid(m04_couplers_to_axil_intc_WVALID),
        .S_ACLK(axil_intc_ACLK_net),
        .S_ARESETN(axil_intc_ARESETN_net),
        .S_AXI_araddr(xbar_to_m04_couplers_ARADDR),
        .S_AXI_arprot(xbar_to_m04_couplers_ARPROT),
        .S_AXI_arready(xbar_to_m04_couplers_ARREADY),
        .S_AXI_arvalid(xbar_to_m04_couplers_ARVALID),
        .S_AXI_awaddr(xbar_to_m04_couplers_AWADDR),
        .S_AXI_awprot(xbar_to_m04_couplers_AWPROT),
        .S_AXI_awready(xbar_to_m04_couplers_AWREADY),
        .S_AXI_awvalid(xbar_to_m04_couplers_AWVALID),
        .S_AXI_bready(xbar_to_m04_couplers_BREADY),
        .S_AXI_bresp(xbar_to_m04_couplers_BRESP),
        .S_AXI_bvalid(xbar_to_m04_couplers_BVALID),
        .S_AXI_rdata(xbar_to_m04_couplers_RDATA),
        .S_AXI_rready(xbar_to_m04_couplers_RREADY),
        .S_AXI_rresp(xbar_to_m04_couplers_RRESP),
        .S_AXI_rvalid(xbar_to_m04_couplers_RVALID),
        .S_AXI_wdata(xbar_to_m04_couplers_WDATA),
        .S_AXI_wready(xbar_to_m04_couplers_WREADY),
        .S_AXI_wstrb(xbar_to_m04_couplers_WSTRB),
        .S_AXI_wvalid(xbar_to_m04_couplers_WVALID));
  m05_couplers_imp_11FS3YX m05_couplers
       (.M_ACLK(M05_ACLK_1),
        .M_ARESETN(M05_ARESETN_1),
        .M_AXI_araddr(m05_couplers_to_axil_intc_ARADDR),
        .M_AXI_arready(m05_couplers_to_axil_intc_ARREADY),
        .M_AXI_arvalid(m05_couplers_to_axil_intc_ARVALID),
        .M_AXI_awaddr(m05_couplers_to_axil_intc_AWADDR),
        .M_AXI_awready(m05_couplers_to_axil_intc_AWREADY),
        .M_AXI_awvalid(m05_couplers_to_axil_intc_AWVALID),
        .M_AXI_bready(m05_couplers_to_axil_intc_BREADY),
        .M_AXI_bresp(m05_couplers_to_axil_intc_BRESP),
        .M_AXI_bvalid(m05_couplers_to_axil_intc_BVALID),
        .M_AXI_rdata(m05_couplers_to_axil_intc_RDATA),
        .M_AXI_rready(m05_couplers_to_axil_intc_RREADY),
        .M_AXI_rresp(m05_couplers_to_axil_intc_RRESP),
        .M_AXI_rvalid(m05_couplers_to_axil_intc_RVALID),
        .M_AXI_wdata(m05_couplers_to_axil_intc_WDATA),
        .M_AXI_wready(m05_couplers_to_axil_intc_WREADY),
        .M_AXI_wstrb(m05_couplers_to_axil_intc_WSTRB),
        .M_AXI_wvalid(m05_couplers_to_axil_intc_WVALID),
        .S_ACLK(axil_intc_ACLK_net),
        .S_ARESETN(axil_intc_ARESETN_net),
        .S_AXI_araddr(xbar_to_m05_couplers_ARADDR),
        .S_AXI_arready(xbar_to_m05_couplers_ARREADY),
        .S_AXI_arvalid(xbar_to_m05_couplers_ARVALID),
        .S_AXI_awaddr(xbar_to_m05_couplers_AWADDR),
        .S_AXI_awready(xbar_to_m05_couplers_AWREADY),
        .S_AXI_awvalid(xbar_to_m05_couplers_AWVALID),
        .S_AXI_bready(xbar_to_m05_couplers_BREADY),
        .S_AXI_bresp(xbar_to_m05_couplers_BRESP),
        .S_AXI_bvalid(xbar_to_m05_couplers_BVALID),
        .S_AXI_rdata(xbar_to_m05_couplers_RDATA),
        .S_AXI_rready(xbar_to_m05_couplers_RREADY),
        .S_AXI_rresp(xbar_to_m05_couplers_RRESP),
        .S_AXI_rvalid(xbar_to_m05_couplers_RVALID),
        .S_AXI_wdata(xbar_to_m05_couplers_WDATA),
        .S_AXI_wready(xbar_to_m05_couplers_WREADY),
        .S_AXI_wstrb(xbar_to_m05_couplers_WSTRB),
        .S_AXI_wvalid(xbar_to_m05_couplers_WVALID));
  m06_couplers_imp_1YGJAPM m06_couplers
       (.M_ACLK(M06_ACLK_1),
        .M_ARESETN(M06_ARESETN_1),
        .M_AXI_araddr(m06_couplers_to_axil_intc_ARADDR),
        .M_AXI_arprot(m06_couplers_to_axil_intc_ARPROT),
        .M_AXI_arready(m06_couplers_to_axil_intc_ARREADY),
        .M_AXI_arvalid(m06_couplers_to_axil_intc_ARVALID),
        .M_AXI_awaddr(m06_couplers_to_axil_intc_AWADDR),
        .M_AXI_awprot(m06_couplers_to_axil_intc_AWPROT),
        .M_AXI_awready(m06_couplers_to_axil_intc_AWREADY),
        .M_AXI_awvalid(m06_couplers_to_axil_intc_AWVALID),
        .M_AXI_bready(m06_couplers_to_axil_intc_BREADY),
        .M_AXI_bresp(m06_couplers_to_axil_intc_BRESP),
        .M_AXI_bvalid(m06_couplers_to_axil_intc_BVALID),
        .M_AXI_rdata(m06_couplers_to_axil_intc_RDATA),
        .M_AXI_rready(m06_couplers_to_axil_intc_RREADY),
        .M_AXI_rresp(m06_couplers_to_axil_intc_RRESP),
        .M_AXI_rvalid(m06_couplers_to_axil_intc_RVALID),
        .M_AXI_wdata(m06_couplers_to_axil_intc_WDATA),
        .M_AXI_wready(m06_couplers_to_axil_intc_WREADY),
        .M_AXI_wstrb(m06_couplers_to_axil_intc_WSTRB),
        .M_AXI_wvalid(m06_couplers_to_axil_intc_WVALID),
        .S_ACLK(axil_intc_ACLK_net),
        .S_ARESETN(axil_intc_ARESETN_net),
        .S_AXI_araddr(xbar_to_m06_couplers_ARADDR),
        .S_AXI_arprot(xbar_to_m06_couplers_ARPROT),
        .S_AXI_arready(xbar_to_m06_couplers_ARREADY),
        .S_AXI_arvalid(xbar_to_m06_couplers_ARVALID),
        .S_AXI_awaddr(xbar_to_m06_couplers_AWADDR),
        .S_AXI_awprot(xbar_to_m06_couplers_AWPROT),
        .S_AXI_awready(xbar_to_m06_couplers_AWREADY),
        .S_AXI_awvalid(xbar_to_m06_couplers_AWVALID),
        .S_AXI_bready(xbar_to_m06_couplers_BREADY),
        .S_AXI_bresp(xbar_to_m06_couplers_BRESP),
        .S_AXI_bvalid(xbar_to_m06_couplers_BVALID),
        .S_AXI_rdata(xbar_to_m06_couplers_RDATA),
        .S_AXI_rready(xbar_to_m06_couplers_RREADY),
        .S_AXI_rresp(xbar_to_m06_couplers_RRESP),
        .S_AXI_rvalid(xbar_to_m06_couplers_RVALID),
        .S_AXI_wdata(xbar_to_m06_couplers_WDATA),
        .S_AXI_wready(xbar_to_m06_couplers_WREADY),
        .S_AXI_wstrb(xbar_to_m06_couplers_WSTRB),
        .S_AXI_wvalid(xbar_to_m06_couplers_WVALID));
  m07_couplers_imp_R8JF50 m07_couplers
       (.M_ACLK(M07_ACLK_1),
        .M_ARESETN(M07_ARESETN_1),
        .M_AXI_araddr(m07_couplers_to_axil_intc_ARADDR),
        .M_AXI_arprot(m07_couplers_to_axil_intc_ARPROT),
        .M_AXI_arready(m07_couplers_to_axil_intc_ARREADY),
        .M_AXI_arvalid(m07_couplers_to_axil_intc_ARVALID),
        .M_AXI_awaddr(m07_couplers_to_axil_intc_AWADDR),
        .M_AXI_awprot(m07_couplers_to_axil_intc_AWPROT),
        .M_AXI_awready(m07_couplers_to_axil_intc_AWREADY),
        .M_AXI_awvalid(m07_couplers_to_axil_intc_AWVALID),
        .M_AXI_bready(m07_couplers_to_axil_intc_BREADY),
        .M_AXI_bresp(m07_couplers_to_axil_intc_BRESP),
        .M_AXI_bvalid(m07_couplers_to_axil_intc_BVALID),
        .M_AXI_rdata(m07_couplers_to_axil_intc_RDATA),
        .M_AXI_rready(m07_couplers_to_axil_intc_RREADY),
        .M_AXI_rresp(m07_couplers_to_axil_intc_RRESP),
        .M_AXI_rvalid(m07_couplers_to_axil_intc_RVALID),
        .M_AXI_wdata(m07_couplers_to_axil_intc_WDATA),
        .M_AXI_wready(m07_couplers_to_axil_intc_WREADY),
        .M_AXI_wstrb(m07_couplers_to_axil_intc_WSTRB),
        .M_AXI_wvalid(m07_couplers_to_axil_intc_WVALID),
        .S_ACLK(axil_intc_ACLK_net),
        .S_ARESETN(axil_intc_ARESETN_net),
        .S_AXI_araddr(xbar_to_m07_couplers_ARADDR),
        .S_AXI_arprot(xbar_to_m07_couplers_ARPROT),
        .S_AXI_arready(xbar_to_m07_couplers_ARREADY),
        .S_AXI_arvalid(xbar_to_m07_couplers_ARVALID),
        .S_AXI_awaddr(xbar_to_m07_couplers_AWADDR),
        .S_AXI_awprot(xbar_to_m07_couplers_AWPROT),
        .S_AXI_awready(xbar_to_m07_couplers_AWREADY),
        .S_AXI_awvalid(xbar_to_m07_couplers_AWVALID),
        .S_AXI_bready(xbar_to_m07_couplers_BREADY),
        .S_AXI_bresp(xbar_to_m07_couplers_BRESP),
        .S_AXI_bvalid(xbar_to_m07_couplers_BVALID),
        .S_AXI_rdata(xbar_to_m07_couplers_RDATA),
        .S_AXI_rready(xbar_to_m07_couplers_RREADY),
        .S_AXI_rresp(xbar_to_m07_couplers_RRESP),
        .S_AXI_rvalid(xbar_to_m07_couplers_RVALID),
        .S_AXI_wdata(xbar_to_m07_couplers_WDATA),
        .S_AXI_wready(xbar_to_m07_couplers_WREADY),
        .S_AXI_wstrb(xbar_to_m07_couplers_WSTRB),
        .S_AXI_wvalid(xbar_to_m07_couplers_WVALID));
  m08_couplers_imp_CTYQMI m08_couplers
       (.M_ACLK(M08_ACLK_1),
        .M_ARESETN(M08_ARESETN_1),
        .M_AXI_araddr(m08_couplers_to_axil_intc_ARADDR),
        .M_AXI_arprot(m08_couplers_to_axil_intc_ARPROT),
        .M_AXI_arready(m08_couplers_to_axil_intc_ARREADY),
        .M_AXI_arvalid(m08_couplers_to_axil_intc_ARVALID),
        .M_AXI_awaddr(m08_couplers_to_axil_intc_AWADDR),
        .M_AXI_awprot(m08_couplers_to_axil_intc_AWPROT),
        .M_AXI_awready(m08_couplers_to_axil_intc_AWREADY),
        .M_AXI_awvalid(m08_couplers_to_axil_intc_AWVALID),
        .M_AXI_bready(m08_couplers_to_axil_intc_BREADY),
        .M_AXI_bresp(m08_couplers_to_axil_intc_BRESP),
        .M_AXI_bvalid(m08_couplers_to_axil_intc_BVALID),
        .M_AXI_rdata(m08_couplers_to_axil_intc_RDATA),
        .M_AXI_rready(m08_couplers_to_axil_intc_RREADY),
        .M_AXI_rresp(m08_couplers_to_axil_intc_RRESP),
        .M_AXI_rvalid(m08_couplers_to_axil_intc_RVALID),
        .M_AXI_wdata(m08_couplers_to_axil_intc_WDATA),
        .M_AXI_wready(m08_couplers_to_axil_intc_WREADY),
        .M_AXI_wstrb(m08_couplers_to_axil_intc_WSTRB),
        .M_AXI_wvalid(m08_couplers_to_axil_intc_WVALID),
        .S_ACLK(axil_intc_ACLK_net),
        .S_ARESETN(axil_intc_ARESETN_net),
        .S_AXI_araddr(xbar_to_m08_couplers_ARADDR),
        .S_AXI_arprot(xbar_to_m08_couplers_ARPROT),
        .S_AXI_arready(xbar_to_m08_couplers_ARREADY),
        .S_AXI_arvalid(xbar_to_m08_couplers_ARVALID),
        .S_AXI_awaddr(xbar_to_m08_couplers_AWADDR),
        .S_AXI_awprot(xbar_to_m08_couplers_AWPROT),
        .S_AXI_awready(xbar_to_m08_couplers_AWREADY),
        .S_AXI_awvalid(xbar_to_m08_couplers_AWVALID),
        .S_AXI_bready(xbar_to_m08_couplers_BREADY),
        .S_AXI_bresp(xbar_to_m08_couplers_BRESP),
        .S_AXI_bvalid(xbar_to_m08_couplers_BVALID),
        .S_AXI_rdata(xbar_to_m08_couplers_RDATA),
        .S_AXI_rready(xbar_to_m08_couplers_RREADY),
        .S_AXI_rresp(xbar_to_m08_couplers_RRESP),
        .S_AXI_rvalid(xbar_to_m08_couplers_RVALID),
        .S_AXI_wdata(xbar_to_m08_couplers_WDATA),
        .S_AXI_wready(xbar_to_m08_couplers_WREADY),
        .S_AXI_wstrb(xbar_to_m08_couplers_WSTRB),
        .S_AXI_wvalid(xbar_to_m08_couplers_WVALID));
  s00_couplers_imp_1SBCVN0 s00_couplers
       (.M_ACLK(axil_intc_ACLK_net),
        .M_ARESETN(axil_intc_ARESETN_net),
        .M_AXI_araddr(s00_couplers_to_xbar_ARADDR),
        .M_AXI_arprot(s00_couplers_to_xbar_ARPROT),
        .M_AXI_arready(s00_couplers_to_xbar_ARREADY),
        .M_AXI_arvalid(s00_couplers_to_xbar_ARVALID),
        .M_AXI_awaddr(s00_couplers_to_xbar_AWADDR),
        .M_AXI_awprot(s00_couplers_to_xbar_AWPROT),
        .M_AXI_awready(s00_couplers_to_xbar_AWREADY),
        .M_AXI_awvalid(s00_couplers_to_xbar_AWVALID),
        .M_AXI_bready(s00_couplers_to_xbar_BREADY),
        .M_AXI_bresp(s00_couplers_to_xbar_BRESP),
        .M_AXI_bvalid(s00_couplers_to_xbar_BVALID),
        .M_AXI_rdata(s00_couplers_to_xbar_RDATA),
        .M_AXI_rready(s00_couplers_to_xbar_RREADY),
        .M_AXI_rresp(s00_couplers_to_xbar_RRESP),
        .M_AXI_rvalid(s00_couplers_to_xbar_RVALID),
        .M_AXI_wdata(s00_couplers_to_xbar_WDATA),
        .M_AXI_wready(s00_couplers_to_xbar_WREADY),
        .M_AXI_wstrb(s00_couplers_to_xbar_WSTRB),
        .M_AXI_wvalid(s00_couplers_to_xbar_WVALID),
        .S_ACLK(S00_ACLK_1),
        .S_ARESETN(S00_ARESETN_1),
        .S_AXI_araddr(axil_intc_to_s00_couplers_ARADDR),
        .S_AXI_arprot(axil_intc_to_s00_couplers_ARPROT),
        .S_AXI_arready(axil_intc_to_s00_couplers_ARREADY),
        .S_AXI_arvalid(axil_intc_to_s00_couplers_ARVALID),
        .S_AXI_awaddr(axil_intc_to_s00_couplers_AWADDR),
        .S_AXI_awprot(axil_intc_to_s00_couplers_AWPROT),
        .S_AXI_awready(axil_intc_to_s00_couplers_AWREADY),
        .S_AXI_awvalid(axil_intc_to_s00_couplers_AWVALID),
        .S_AXI_bready(axil_intc_to_s00_couplers_BREADY),
        .S_AXI_bresp(axil_intc_to_s00_couplers_BRESP),
        .S_AXI_bvalid(axil_intc_to_s00_couplers_BVALID),
        .S_AXI_rdata(axil_intc_to_s00_couplers_RDATA),
        .S_AXI_rready(axil_intc_to_s00_couplers_RREADY),
        .S_AXI_rresp(axil_intc_to_s00_couplers_RRESP),
        .S_AXI_rvalid(axil_intc_to_s00_couplers_RVALID),
        .S_AXI_wdata(axil_intc_to_s00_couplers_WDATA),
        .S_AXI_wready(axil_intc_to_s00_couplers_WREADY),
        .S_AXI_wstrb(axil_intc_to_s00_couplers_WSTRB),
        .S_AXI_wvalid(axil_intc_to_s00_couplers_WVALID));
  pfm_dynamic_xbar_0 xbar
       (.aclk(axil_intc_ACLK_net),
        .aresetn(axil_intc_ARESETN_net),
        .m_axi_araddr({xbar_to_m08_couplers_ARADDR,xbar_to_m07_couplers_ARADDR,xbar_to_m06_couplers_ARADDR,xbar_to_m05_couplers_ARADDR,xbar_to_m04_couplers_ARADDR,xbar_to_m03_couplers_ARADDR,xbar_to_m02_couplers_ARADDR,xbar_to_m01_couplers_ARADDR,xbar_to_m00_couplers_ARADDR}),
        .m_axi_arprot({xbar_to_m08_couplers_ARPROT,xbar_to_m07_couplers_ARPROT,xbar_to_m06_couplers_ARPROT,NLW_xbar_m_axi_arprot_UNCONNECTED[17:15],xbar_to_m04_couplers_ARPROT,xbar_to_m03_couplers_ARPROT,xbar_to_m02_couplers_ARPROT,xbar_to_m01_couplers_ARPROT,xbar_to_m00_couplers_ARPROT}),
        .m_axi_arready({xbar_to_m08_couplers_ARREADY,xbar_to_m07_couplers_ARREADY,xbar_to_m06_couplers_ARREADY,xbar_to_m05_couplers_ARREADY,xbar_to_m04_couplers_ARREADY,xbar_to_m03_couplers_ARREADY,xbar_to_m02_couplers_ARREADY,xbar_to_m01_couplers_ARREADY,xbar_to_m00_couplers_ARREADY}),
        .m_axi_arvalid({xbar_to_m08_couplers_ARVALID,xbar_to_m07_couplers_ARVALID,xbar_to_m06_couplers_ARVALID,xbar_to_m05_couplers_ARVALID,xbar_to_m04_couplers_ARVALID,xbar_to_m03_couplers_ARVALID,xbar_to_m02_couplers_ARVALID,xbar_to_m01_couplers_ARVALID,xbar_to_m00_couplers_ARVALID}),
        .m_axi_awaddr({xbar_to_m08_couplers_AWADDR,xbar_to_m07_couplers_AWADDR,xbar_to_m06_couplers_AWADDR,xbar_to_m05_couplers_AWADDR,xbar_to_m04_couplers_AWADDR,xbar_to_m03_couplers_AWADDR,xbar_to_m02_couplers_AWADDR,xbar_to_m01_couplers_AWADDR,xbar_to_m00_couplers_AWADDR}),
        .m_axi_awprot({xbar_to_m08_couplers_AWPROT,xbar_to_m07_couplers_AWPROT,xbar_to_m06_couplers_AWPROT,NLW_xbar_m_axi_awprot_UNCONNECTED[17:15],xbar_to_m04_couplers_AWPROT,xbar_to_m03_couplers_AWPROT,xbar_to_m02_couplers_AWPROT,xbar_to_m01_couplers_AWPROT,xbar_to_m00_couplers_AWPROT}),
        .m_axi_awready({xbar_to_m08_couplers_AWREADY,xbar_to_m07_couplers_AWREADY,xbar_to_m06_couplers_AWREADY,xbar_to_m05_couplers_AWREADY,xbar_to_m04_couplers_AWREADY,xbar_to_m03_couplers_AWREADY,xbar_to_m02_couplers_AWREADY,xbar_to_m01_couplers_AWREADY,xbar_to_m00_couplers_AWREADY}),
        .m_axi_awvalid({xbar_to_m08_couplers_AWVALID,xbar_to_m07_couplers_AWVALID,xbar_to_m06_couplers_AWVALID,xbar_to_m05_couplers_AWVALID,xbar_to_m04_couplers_AWVALID,xbar_to_m03_couplers_AWVALID,xbar_to_m02_couplers_AWVALID,xbar_to_m01_couplers_AWVALID,xbar_to_m00_couplers_AWVALID}),
        .m_axi_bready({xbar_to_m08_couplers_BREADY,xbar_to_m07_couplers_BREADY,xbar_to_m06_couplers_BREADY,xbar_to_m05_couplers_BREADY,xbar_to_m04_couplers_BREADY,xbar_to_m03_couplers_BREADY,xbar_to_m02_couplers_BREADY,xbar_to_m01_couplers_BREADY,xbar_to_m00_couplers_BREADY}),
        .m_axi_bresp({xbar_to_m08_couplers_BRESP,xbar_to_m07_couplers_BRESP,xbar_to_m06_couplers_BRESP,xbar_to_m05_couplers_BRESP,xbar_to_m04_couplers_BRESP,xbar_to_m03_couplers_BRESP,xbar_to_m02_couplers_BRESP,xbar_to_m01_couplers_BRESP,xbar_to_m00_couplers_BRESP}),
        .m_axi_bvalid({xbar_to_m08_couplers_BVALID,xbar_to_m07_couplers_BVALID,xbar_to_m06_couplers_BVALID,xbar_to_m05_couplers_BVALID,xbar_to_m04_couplers_BVALID,xbar_to_m03_couplers_BVALID,xbar_to_m02_couplers_BVALID,xbar_to_m01_couplers_BVALID,xbar_to_m00_couplers_BVALID}),
        .m_axi_rdata({xbar_to_m08_couplers_RDATA,xbar_to_m07_couplers_RDATA,xbar_to_m06_couplers_RDATA,xbar_to_m05_couplers_RDATA,xbar_to_m04_couplers_RDATA,xbar_to_m03_couplers_RDATA,xbar_to_m02_couplers_RDATA,xbar_to_m01_couplers_RDATA,xbar_to_m00_couplers_RDATA}),
        .m_axi_rready({xbar_to_m08_couplers_RREADY,xbar_to_m07_couplers_RREADY,xbar_to_m06_couplers_RREADY,xbar_to_m05_couplers_RREADY,xbar_to_m04_couplers_RREADY,xbar_to_m03_couplers_RREADY,xbar_to_m02_couplers_RREADY,xbar_to_m01_couplers_RREADY,xbar_to_m00_couplers_RREADY}),
        .m_axi_rresp({xbar_to_m08_couplers_RRESP,xbar_to_m07_couplers_RRESP,xbar_to_m06_couplers_RRESP,xbar_to_m05_couplers_RRESP,xbar_to_m04_couplers_RRESP,xbar_to_m03_couplers_RRESP,xbar_to_m02_couplers_RRESP,xbar_to_m01_couplers_RRESP,xbar_to_m00_couplers_RRESP}),
        .m_axi_rvalid({xbar_to_m08_couplers_RVALID,xbar_to_m07_couplers_RVALID,xbar_to_m06_couplers_RVALID,xbar_to_m05_couplers_RVALID,xbar_to_m04_couplers_RVALID,xbar_to_m03_couplers_RVALID,xbar_to_m02_couplers_RVALID,xbar_to_m01_couplers_RVALID,xbar_to_m00_couplers_RVALID}),
        .m_axi_wdata({xbar_to_m08_couplers_WDATA,xbar_to_m07_couplers_WDATA,xbar_to_m06_couplers_WDATA,xbar_to_m05_couplers_WDATA,xbar_to_m04_couplers_WDATA,xbar_to_m03_couplers_WDATA,xbar_to_m02_couplers_WDATA,xbar_to_m01_couplers_WDATA,xbar_to_m00_couplers_WDATA}),
        .m_axi_wready({xbar_to_m08_couplers_WREADY,xbar_to_m07_couplers_WREADY,xbar_to_m06_couplers_WREADY,xbar_to_m05_couplers_WREADY,xbar_to_m04_couplers_WREADY,xbar_to_m03_couplers_WREADY,xbar_to_m02_couplers_WREADY,xbar_to_m01_couplers_WREADY,xbar_to_m00_couplers_WREADY}),
        .m_axi_wstrb({xbar_to_m08_couplers_WSTRB,xbar_to_m07_couplers_WSTRB,xbar_to_m06_couplers_WSTRB,xbar_to_m05_couplers_WSTRB,xbar_to_m04_couplers_WSTRB,xbar_to_m03_couplers_WSTRB,xbar_to_m02_couplers_WSTRB,xbar_to_m01_couplers_WSTRB,xbar_to_m00_couplers_WSTRB}),
        .m_axi_wvalid({xbar_to_m08_couplers_WVALID,xbar_to_m07_couplers_WVALID,xbar_to_m06_couplers_WVALID,xbar_to_m05_couplers_WVALID,xbar_to_m04_couplers_WVALID,xbar_to_m03_couplers_WVALID,xbar_to_m02_couplers_WVALID,xbar_to_m01_couplers_WVALID,xbar_to_m00_couplers_WVALID}),
        .s_axi_araddr(s00_couplers_to_xbar_ARADDR),
        .s_axi_arprot(s00_couplers_to_xbar_ARPROT),
        .s_axi_arready(s00_couplers_to_xbar_ARREADY),
        .s_axi_arvalid(s00_couplers_to_xbar_ARVALID),
        .s_axi_awaddr(s00_couplers_to_xbar_AWADDR),
        .s_axi_awprot(s00_couplers_to_xbar_AWPROT),
        .s_axi_awready(s00_couplers_to_xbar_AWREADY),
        .s_axi_awvalid(s00_couplers_to_xbar_AWVALID),
        .s_axi_bready(s00_couplers_to_xbar_BREADY),
        .s_axi_bresp(s00_couplers_to_xbar_BRESP),
        .s_axi_bvalid(s00_couplers_to_xbar_BVALID),
        .s_axi_rdata(s00_couplers_to_xbar_RDATA),
        .s_axi_rready(s00_couplers_to_xbar_RREADY),
        .s_axi_rresp(s00_couplers_to_xbar_RRESP),
        .s_axi_rvalid(s00_couplers_to_xbar_RVALID),
        .s_axi_wdata(s00_couplers_to_xbar_WDATA),
        .s_axi_wready(s00_couplers_to_xbar_WREADY),
        .s_axi_wstrb(s00_couplers_to_xbar_WSTRB),
        .s_axi_wvalid(s00_couplers_to_xbar_WVALID));
endmodule

module s00_couplers_imp_139VRFP
   (M_ACLK,
    M_ARESETN,
    M_AXI_araddr,
    M_AXI_arprot,
    M_AXI_arready,
    M_AXI_arvalid,
    M_AXI_awaddr,
    M_AXI_awprot,
    M_AXI_awready,
    M_AXI_awvalid,
    M_AXI_bready,
    M_AXI_bresp,
    M_AXI_bvalid,
    M_AXI_rdata,
    M_AXI_rready,
    M_AXI_rresp,
    M_AXI_rvalid,
    M_AXI_wdata,
    M_AXI_wready,
    M_AXI_wstrb,
    M_AXI_wvalid,
    S_ACLK,
    S_ARESETN,
    S_AXI_araddr,
    S_AXI_arprot,
    S_AXI_arready,
    S_AXI_arvalid,
    S_AXI_awaddr,
    S_AXI_awprot,
    S_AXI_awready,
    S_AXI_awvalid,
    S_AXI_bready,
    S_AXI_bresp,
    S_AXI_bvalid,
    S_AXI_rdata,
    S_AXI_rready,
    S_AXI_rresp,
    S_AXI_rvalid,
    S_AXI_wdata,
    S_AXI_wready,
    S_AXI_wstrb,
    S_AXI_wvalid);
  input M_ACLK;
  input M_ARESETN;
  output [31:0]M_AXI_araddr;
  output [2:0]M_AXI_arprot;
  input M_AXI_arready;
  output M_AXI_arvalid;
  output [31:0]M_AXI_awaddr;
  output [2:0]M_AXI_awprot;
  input M_AXI_awready;
  output M_AXI_awvalid;
  output M_AXI_bready;
  input [1:0]M_AXI_bresp;
  input M_AXI_bvalid;
  input [31:0]M_AXI_rdata;
  output M_AXI_rready;
  input [1:0]M_AXI_rresp;
  input M_AXI_rvalid;
  output [31:0]M_AXI_wdata;
  input M_AXI_wready;
  output [3:0]M_AXI_wstrb;
  output M_AXI_wvalid;
  input S_ACLK;
  input S_ARESETN;
  input [31:0]S_AXI_araddr;
  input [2:0]S_AXI_arprot;
  output S_AXI_arready;
  input S_AXI_arvalid;
  input [31:0]S_AXI_awaddr;
  input [2:0]S_AXI_awprot;
  output S_AXI_awready;
  input S_AXI_awvalid;
  input S_AXI_bready;
  output [1:0]S_AXI_bresp;
  output S_AXI_bvalid;
  output [31:0]S_AXI_rdata;
  input S_AXI_rready;
  output [1:0]S_AXI_rresp;
  output S_AXI_rvalid;
  input [31:0]S_AXI_wdata;
  output S_AXI_wready;
  input [3:0]S_AXI_wstrb;
  input S_AXI_wvalid;

  wire [31:0]s00_couplers_to_s00_couplers_ARADDR;
  wire [2:0]s00_couplers_to_s00_couplers_ARPROT;
  wire s00_couplers_to_s00_couplers_ARREADY;
  wire s00_couplers_to_s00_couplers_ARVALID;
  wire [31:0]s00_couplers_to_s00_couplers_AWADDR;
  wire [2:0]s00_couplers_to_s00_couplers_AWPROT;
  wire s00_couplers_to_s00_couplers_AWREADY;
  wire s00_couplers_to_s00_couplers_AWVALID;
  wire s00_couplers_to_s00_couplers_BREADY;
  wire [1:0]s00_couplers_to_s00_couplers_BRESP;
  wire s00_couplers_to_s00_couplers_BVALID;
  wire [31:0]s00_couplers_to_s00_couplers_RDATA;
  wire s00_couplers_to_s00_couplers_RREADY;
  wire [1:0]s00_couplers_to_s00_couplers_RRESP;
  wire s00_couplers_to_s00_couplers_RVALID;
  wire [31:0]s00_couplers_to_s00_couplers_WDATA;
  wire s00_couplers_to_s00_couplers_WREADY;
  wire [3:0]s00_couplers_to_s00_couplers_WSTRB;
  wire s00_couplers_to_s00_couplers_WVALID;

  assign M_AXI_araddr[31:0] = s00_couplers_to_s00_couplers_ARADDR;
  assign M_AXI_arprot[2:0] = s00_couplers_to_s00_couplers_ARPROT;
  assign M_AXI_arvalid = s00_couplers_to_s00_couplers_ARVALID;
  assign M_AXI_awaddr[31:0] = s00_couplers_to_s00_couplers_AWADDR;
  assign M_AXI_awprot[2:0] = s00_couplers_to_s00_couplers_AWPROT;
  assign M_AXI_awvalid = s00_couplers_to_s00_couplers_AWVALID;
  assign M_AXI_bready = s00_couplers_to_s00_couplers_BREADY;
  assign M_AXI_rready = s00_couplers_to_s00_couplers_RREADY;
  assign M_AXI_wdata[31:0] = s00_couplers_to_s00_couplers_WDATA;
  assign M_AXI_wstrb[3:0] = s00_couplers_to_s00_couplers_WSTRB;
  assign M_AXI_wvalid = s00_couplers_to_s00_couplers_WVALID;
  assign S_AXI_arready = s00_couplers_to_s00_couplers_ARREADY;
  assign S_AXI_awready = s00_couplers_to_s00_couplers_AWREADY;
  assign S_AXI_bresp[1:0] = s00_couplers_to_s00_couplers_BRESP;
  assign S_AXI_bvalid = s00_couplers_to_s00_couplers_BVALID;
  assign S_AXI_rdata[31:0] = s00_couplers_to_s00_couplers_RDATA;
  assign S_AXI_rresp[1:0] = s00_couplers_to_s00_couplers_RRESP;
  assign S_AXI_rvalid = s00_couplers_to_s00_couplers_RVALID;
  assign S_AXI_wready = s00_couplers_to_s00_couplers_WREADY;
  assign s00_couplers_to_s00_couplers_ARADDR = S_AXI_araddr[31:0];
  assign s00_couplers_to_s00_couplers_ARPROT = S_AXI_arprot[2:0];
  assign s00_couplers_to_s00_couplers_ARREADY = M_AXI_arready;
  assign s00_couplers_to_s00_couplers_ARVALID = S_AXI_arvalid;
  assign s00_couplers_to_s00_couplers_AWADDR = S_AXI_awaddr[31:0];
  assign s00_couplers_to_s00_couplers_AWPROT = S_AXI_awprot[2:0];
  assign s00_couplers_to_s00_couplers_AWREADY = M_AXI_awready;
  assign s00_couplers_to_s00_couplers_AWVALID = S_AXI_awvalid;
  assign s00_couplers_to_s00_couplers_BREADY = S_AXI_bready;
  assign s00_couplers_to_s00_couplers_BRESP = M_AXI_bresp[1:0];
  assign s00_couplers_to_s00_couplers_BVALID = M_AXI_bvalid;
  assign s00_couplers_to_s00_couplers_RDATA = M_AXI_rdata[31:0];
  assign s00_couplers_to_s00_couplers_RREADY = S_AXI_rready;
  assign s00_couplers_to_s00_couplers_RRESP = M_AXI_rresp[1:0];
  assign s00_couplers_to_s00_couplers_RVALID = M_AXI_rvalid;
  assign s00_couplers_to_s00_couplers_WDATA = S_AXI_wdata[31:0];
  assign s00_couplers_to_s00_couplers_WREADY = M_AXI_wready;
  assign s00_couplers_to_s00_couplers_WSTRB = S_AXI_wstrb[3:0];
  assign s00_couplers_to_s00_couplers_WVALID = S_AXI_wvalid;
endmodule

module s00_couplers_imp_1SBCVN0
   (M_ACLK,
    M_ARESETN,
    M_AXI_araddr,
    M_AXI_arprot,
    M_AXI_arready,
    M_AXI_arvalid,
    M_AXI_awaddr,
    M_AXI_awprot,
    M_AXI_awready,
    M_AXI_awvalid,
    M_AXI_bready,
    M_AXI_bresp,
    M_AXI_bvalid,
    M_AXI_rdata,
    M_AXI_rready,
    M_AXI_rresp,
    M_AXI_rvalid,
    M_AXI_wdata,
    M_AXI_wready,
    M_AXI_wstrb,
    M_AXI_wvalid,
    S_ACLK,
    S_ARESETN,
    S_AXI_araddr,
    S_AXI_arprot,
    S_AXI_arready,
    S_AXI_arvalid,
    S_AXI_awaddr,
    S_AXI_awprot,
    S_AXI_awready,
    S_AXI_awvalid,
    S_AXI_bready,
    S_AXI_bresp,
    S_AXI_bvalid,
    S_AXI_rdata,
    S_AXI_rready,
    S_AXI_rresp,
    S_AXI_rvalid,
    S_AXI_wdata,
    S_AXI_wready,
    S_AXI_wstrb,
    S_AXI_wvalid);
  input M_ACLK;
  input M_ARESETN;
  output [31:0]M_AXI_araddr;
  output [2:0]M_AXI_arprot;
  input [0:0]M_AXI_arready;
  output [0:0]M_AXI_arvalid;
  output [31:0]M_AXI_awaddr;
  output [2:0]M_AXI_awprot;
  input [0:0]M_AXI_awready;
  output [0:0]M_AXI_awvalid;
  output [0:0]M_AXI_bready;
  input [1:0]M_AXI_bresp;
  input [0:0]M_AXI_bvalid;
  input [31:0]M_AXI_rdata;
  output [0:0]M_AXI_rready;
  input [1:0]M_AXI_rresp;
  input [0:0]M_AXI_rvalid;
  output [31:0]M_AXI_wdata;
  input [0:0]M_AXI_wready;
  output [3:0]M_AXI_wstrb;
  output [0:0]M_AXI_wvalid;
  input S_ACLK;
  input S_ARESETN;
  input [31:0]S_AXI_araddr;
  input [2:0]S_AXI_arprot;
  output [0:0]S_AXI_arready;
  input [0:0]S_AXI_arvalid;
  input [31:0]S_AXI_awaddr;
  input [2:0]S_AXI_awprot;
  output [0:0]S_AXI_awready;
  input [0:0]S_AXI_awvalid;
  input [0:0]S_AXI_bready;
  output [1:0]S_AXI_bresp;
  output [0:0]S_AXI_bvalid;
  output [31:0]S_AXI_rdata;
  input [0:0]S_AXI_rready;
  output [1:0]S_AXI_rresp;
  output [0:0]S_AXI_rvalid;
  input [31:0]S_AXI_wdata;
  output [0:0]S_AXI_wready;
  input [3:0]S_AXI_wstrb;
  input [0:0]S_AXI_wvalid;

  wire [31:0]s00_couplers_to_s00_couplers_ARADDR;
  wire [2:0]s00_couplers_to_s00_couplers_ARPROT;
  wire [0:0]s00_couplers_to_s00_couplers_ARREADY;
  wire [0:0]s00_couplers_to_s00_couplers_ARVALID;
  wire [31:0]s00_couplers_to_s00_couplers_AWADDR;
  wire [2:0]s00_couplers_to_s00_couplers_AWPROT;
  wire [0:0]s00_couplers_to_s00_couplers_AWREADY;
  wire [0:0]s00_couplers_to_s00_couplers_AWVALID;
  wire [0:0]s00_couplers_to_s00_couplers_BREADY;
  wire [1:0]s00_couplers_to_s00_couplers_BRESP;
  wire [0:0]s00_couplers_to_s00_couplers_BVALID;
  wire [31:0]s00_couplers_to_s00_couplers_RDATA;
  wire [0:0]s00_couplers_to_s00_couplers_RREADY;
  wire [1:0]s00_couplers_to_s00_couplers_RRESP;
  wire [0:0]s00_couplers_to_s00_couplers_RVALID;
  wire [31:0]s00_couplers_to_s00_couplers_WDATA;
  wire [0:0]s00_couplers_to_s00_couplers_WREADY;
  wire [3:0]s00_couplers_to_s00_couplers_WSTRB;
  wire [0:0]s00_couplers_to_s00_couplers_WVALID;

  assign M_AXI_araddr[31:0] = s00_couplers_to_s00_couplers_ARADDR;
  assign M_AXI_arprot[2:0] = s00_couplers_to_s00_couplers_ARPROT;
  assign M_AXI_arvalid[0] = s00_couplers_to_s00_couplers_ARVALID;
  assign M_AXI_awaddr[31:0] = s00_couplers_to_s00_couplers_AWADDR;
  assign M_AXI_awprot[2:0] = s00_couplers_to_s00_couplers_AWPROT;
  assign M_AXI_awvalid[0] = s00_couplers_to_s00_couplers_AWVALID;
  assign M_AXI_bready[0] = s00_couplers_to_s00_couplers_BREADY;
  assign M_AXI_rready[0] = s00_couplers_to_s00_couplers_RREADY;
  assign M_AXI_wdata[31:0] = s00_couplers_to_s00_couplers_WDATA;
  assign M_AXI_wstrb[3:0] = s00_couplers_to_s00_couplers_WSTRB;
  assign M_AXI_wvalid[0] = s00_couplers_to_s00_couplers_WVALID;
  assign S_AXI_arready[0] = s00_couplers_to_s00_couplers_ARREADY;
  assign S_AXI_awready[0] = s00_couplers_to_s00_couplers_AWREADY;
  assign S_AXI_bresp[1:0] = s00_couplers_to_s00_couplers_BRESP;
  assign S_AXI_bvalid[0] = s00_couplers_to_s00_couplers_BVALID;
  assign S_AXI_rdata[31:0] = s00_couplers_to_s00_couplers_RDATA;
  assign S_AXI_rresp[1:0] = s00_couplers_to_s00_couplers_RRESP;
  assign S_AXI_rvalid[0] = s00_couplers_to_s00_couplers_RVALID;
  assign S_AXI_wready[0] = s00_couplers_to_s00_couplers_WREADY;
  assign s00_couplers_to_s00_couplers_ARADDR = S_AXI_araddr[31:0];
  assign s00_couplers_to_s00_couplers_ARPROT = S_AXI_arprot[2:0];
  assign s00_couplers_to_s00_couplers_ARREADY = M_AXI_arready[0];
  assign s00_couplers_to_s00_couplers_ARVALID = S_AXI_arvalid[0];
  assign s00_couplers_to_s00_couplers_AWADDR = S_AXI_awaddr[31:0];
  assign s00_couplers_to_s00_couplers_AWPROT = S_AXI_awprot[2:0];
  assign s00_couplers_to_s00_couplers_AWREADY = M_AXI_awready[0];
  assign s00_couplers_to_s00_couplers_AWVALID = S_AXI_awvalid[0];
  assign s00_couplers_to_s00_couplers_BREADY = S_AXI_bready[0];
  assign s00_couplers_to_s00_couplers_BRESP = M_AXI_bresp[1:0];
  assign s00_couplers_to_s00_couplers_BVALID = M_AXI_bvalid[0];
  assign s00_couplers_to_s00_couplers_RDATA = M_AXI_rdata[31:0];
  assign s00_couplers_to_s00_couplers_RREADY = S_AXI_rready[0];
  assign s00_couplers_to_s00_couplers_RRESP = M_AXI_rresp[1:0];
  assign s00_couplers_to_s00_couplers_RVALID = M_AXI_rvalid[0];
  assign s00_couplers_to_s00_couplers_WDATA = S_AXI_wdata[31:0];
  assign s00_couplers_to_s00_couplers_WREADY = M_AXI_wready[0];
  assign s00_couplers_to_s00_couplers_WSTRB = S_AXI_wstrb[3:0];
  assign s00_couplers_to_s00_couplers_WVALID = S_AXI_wvalid[0];
endmodule
