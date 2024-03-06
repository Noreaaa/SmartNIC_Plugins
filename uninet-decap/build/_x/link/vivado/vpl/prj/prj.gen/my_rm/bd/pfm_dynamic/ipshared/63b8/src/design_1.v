//Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2021.1 (lin64) Build 3247384 Thu Jun 10 19:36:07 MDT 2021
//Date        : Tue Jan 17 23:53:35 2023
//Host        : escad-smartnic-000 running 64-bit Ubuntu 20.04.5 LTS
//Command     : generate_target design_1.bd
//Design      : design_1
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "design_1,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=design_1,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=1,numReposBlks=1,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=0,numPkgbdBlks=0,bdsource=USER,synth_mode=OOC_per_IP}" *) (* HW_HANDOFF = "design_1.hwdef" *) 
module design_1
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
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.CAM_MEM_ACLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.CAM_MEM_ACLK, ASSOCIATED_RESET cam_mem_aresetn, CLK_DOMAIN design_1_cam_mem_aclk_0, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input cam_mem_aclk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.CAM_MEM_ARESETN RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.CAM_MEM_ARESETN, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input cam_mem_aresetn;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis " *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME m_axis, CLK_DOMAIN design_1_s_axis_aclk_0, FREQ_HZ 100000000, HAS_TKEEP 1, HAS_TLAST 1, HAS_TREADY 1, HAS_TSTRB 0, INSERT_VIP 0, LAYERED_METADATA undef, PHASE 0.0, TDATA_NUM_BYTES 64, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0" *) output [511:0]m_axis_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis " *) output [63:0]m_axis_tkeep;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis " *) output m_axis_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis " *) input m_axis_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis " *) output m_axis_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.S_AXI_ACLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.S_AXI_ACLK, ASSOCIATED_BUSIF s_axi, ASSOCIATED_RESET s_axi_aresetn, CLK_DOMAIN design_1_s_axi_aclk_0, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input s_axi_aclk;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi " *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s_axi, ADDR_WIDTH 13, ARUSER_WIDTH 0, AWUSER_WIDTH 0, BUSER_WIDTH 0, CLK_DOMAIN design_1_s_axi_aclk_0, DATA_WIDTH 32, FREQ_HZ 100000000, HAS_BRESP 1, HAS_BURST 0, HAS_CACHE 0, HAS_LOCK 0, HAS_PROT 0, HAS_QOS 0, HAS_REGION 0, HAS_RRESP 1, HAS_WSTRB 1, ID_WIDTH 0, INSERT_VIP 0, MAX_BURST_LENGTH 1, NUM_READ_OUTSTANDING 1, NUM_READ_THREADS 1, NUM_WRITE_OUTSTANDING 1, NUM_WRITE_THREADS 1, PHASE 0.0, PROTOCOL AXI4LITE, READ_WRITE_MODE READ_WRITE, RUSER_BITS_PER_BYTE 0, RUSER_WIDTH 0, SUPPORTS_NARROW_BURST 0, WUSER_BITS_PER_BYTE 0, WUSER_WIDTH 0" *) input [12:0]s_axi_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.S_AXI_ARESETN RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.S_AXI_ARESETN, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input s_axi_aresetn;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi " *) output s_axi_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi " *) input s_axi_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi " *) input [12:0]s_axi_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi " *) output s_axi_awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi " *) input s_axi_awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi " *) input s_axi_bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi " *) output [1:0]s_axi_bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi " *) output s_axi_bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi " *) output [31:0]s_axi_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi " *) input s_axi_rready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi " *) output [1:0]s_axi_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi " *) output s_axi_rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi " *) input [31:0]s_axi_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi " *) output s_axi_wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi " *) input [3:0]s_axi_wstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi " *) input s_axi_wvalid;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.S_AXIS_ACLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.S_AXIS_ACLK, ASSOCIATED_BUSIF m_axis:s_axis, ASSOCIATED_RESET s_axis_aresetn, CLK_DOMAIN design_1_s_axis_aclk_0, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input s_axis_aclk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.S_AXIS_ARESETN RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.S_AXIS_ARESETN, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input s_axis_aresetn;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis " *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s_axis, CLK_DOMAIN design_1_s_axis_aclk_0, FREQ_HZ 100000000, HAS_TKEEP 1, HAS_TLAST 1, HAS_TREADY 1, HAS_TSTRB 0, INSERT_VIP 0, LAYERED_METADATA undef, PHASE 0.0, TDATA_NUM_BYTES 64, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0" *) input [511:0]s_axis_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis " *) input [63:0]s_axis_tkeep;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis " *) input s_axis_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis " *) output s_axis_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis " *) input s_axis_tvalid;

  wire cam_mem_aclk_0_1;
  wire cam_mem_aresetn_0_1;
  wire [12:0]s_axi_0_1_ARADDR;
  wire s_axi_0_1_ARREADY;
  wire s_axi_0_1_ARVALID;
  wire [12:0]s_axi_0_1_AWADDR;
  wire s_axi_0_1_AWREADY;
  wire s_axi_0_1_AWVALID;
  wire s_axi_0_1_BREADY;
  wire [1:0]s_axi_0_1_BRESP;
  wire s_axi_0_1_BVALID;
  wire [31:0]s_axi_0_1_RDATA;
  wire s_axi_0_1_RREADY;
  wire [1:0]s_axi_0_1_RRESP;
  wire s_axi_0_1_RVALID;
  wire [31:0]s_axi_0_1_WDATA;
  wire s_axi_0_1_WREADY;
  wire [3:0]s_axi_0_1_WSTRB;
  wire s_axi_0_1_WVALID;
  wire s_axi_aclk_0_1;
  wire s_axi_aresetn_0_1;
  wire [511:0]s_axis_0_1_TDATA;
  wire [63:0]s_axis_0_1_TKEEP;
  wire s_axis_0_1_TLAST;
  wire s_axis_0_1_TREADY;
  wire s_axis_0_1_TVALID;
  wire s_axis_aclk_0_1;
  wire s_axis_aresetn_0_1;
  wire [511:0]vitis_net_p4_m_axis_TDATA;
  wire [63:0]vitis_net_p4_m_axis_TKEEP;
  wire vitis_net_p4_m_axis_TLAST;
  wire vitis_net_p4_m_axis_TREADY;
  wire vitis_net_p4_m_axis_TVALID;

  assign cam_mem_aclk_0_1 = cam_mem_aclk;
  assign cam_mem_aresetn_0_1 = cam_mem_aresetn;
  assign m_axis_tdata[511:0] = vitis_net_p4_m_axis_TDATA;
  assign m_axis_tkeep[63:0] = vitis_net_p4_m_axis_TKEEP;
  assign m_axis_tlast = vitis_net_p4_m_axis_TLAST;
  assign m_axis_tvalid = vitis_net_p4_m_axis_TVALID;
  assign s_axi_0_1_ARADDR = s_axi_araddr[12:0];
  assign s_axi_0_1_ARVALID = s_axi_arvalid;
  assign s_axi_0_1_AWADDR = s_axi_awaddr[12:0];
  assign s_axi_0_1_AWVALID = s_axi_awvalid;
  assign s_axi_0_1_BREADY = s_axi_bready;
  assign s_axi_0_1_RREADY = s_axi_rready;
  assign s_axi_0_1_WDATA = s_axi_wdata[31:0];
  assign s_axi_0_1_WSTRB = s_axi_wstrb[3:0];
  assign s_axi_0_1_WVALID = s_axi_wvalid;
  assign s_axi_aclk_0_1 = s_axi_aclk;
  assign s_axi_aresetn_0_1 = s_axi_aresetn;
  assign s_axi_arready = s_axi_0_1_ARREADY;
  assign s_axi_awready = s_axi_0_1_AWREADY;
  assign s_axi_bresp[1:0] = s_axi_0_1_BRESP;
  assign s_axi_bvalid = s_axi_0_1_BVALID;
  assign s_axi_rdata[31:0] = s_axi_0_1_RDATA;
  assign s_axi_rresp[1:0] = s_axi_0_1_RRESP;
  assign s_axi_rvalid = s_axi_0_1_RVALID;
  assign s_axi_wready = s_axi_0_1_WREADY;
  assign s_axis_0_1_TDATA = s_axis_tdata[511:0];
  assign s_axis_0_1_TKEEP = s_axis_tkeep[63:0];
  assign s_axis_0_1_TLAST = s_axis_tlast;
  assign s_axis_0_1_TVALID = s_axis_tvalid;
  assign s_axis_aclk_0_1 = s_axis_aclk;
  assign s_axis_aresetn_0_1 = s_axis_aresetn;
  assign s_axis_tready = s_axis_0_1_TREADY;
  assign vitis_net_p4_m_axis_TREADY = m_axis_tready;
  design_1_vitis_net_p4_0 vitis_net_p4
       (.cam_mem_aclk(cam_mem_aclk_0_1),
        .cam_mem_aresetn(cam_mem_aresetn_0_1),
        .m_axis_tdata(vitis_net_p4_m_axis_TDATA),
        .m_axis_tkeep(vitis_net_p4_m_axis_TKEEP),
        .m_axis_tlast(vitis_net_p4_m_axis_TLAST),
        .m_axis_tready(vitis_net_p4_m_axis_TREADY),
        .m_axis_tvalid(vitis_net_p4_m_axis_TVALID),
        .s_axi_aclk(s_axi_aclk_0_1),
        .s_axi_araddr(s_axi_0_1_ARADDR),
        .s_axi_aresetn(s_axi_aresetn_0_1),
        .s_axi_arready(s_axi_0_1_ARREADY),
        .s_axi_arvalid(s_axi_0_1_ARVALID),
        .s_axi_awaddr(s_axi_0_1_AWADDR),
        .s_axi_awready(s_axi_0_1_AWREADY),
        .s_axi_awvalid(s_axi_0_1_AWVALID),
        .s_axi_bready(s_axi_0_1_BREADY),
        .s_axi_bresp(s_axi_0_1_BRESP),
        .s_axi_bvalid(s_axi_0_1_BVALID),
        .s_axi_rdata(s_axi_0_1_RDATA),
        .s_axi_rready(s_axi_0_1_RREADY),
        .s_axi_rresp(s_axi_0_1_RRESP),
        .s_axi_rvalid(s_axi_0_1_RVALID),
        .s_axi_wdata(s_axi_0_1_WDATA),
        .s_axi_wready(s_axi_0_1_WREADY),
        .s_axi_wstrb(s_axi_0_1_WSTRB),
        .s_axi_wvalid(s_axi_0_1_WVALID),
        .s_axis_aclk(s_axis_aclk_0_1),
        .s_axis_aresetn(s_axis_aresetn_0_1),
        .s_axis_tdata(s_axis_0_1_TDATA),
        .s_axis_tkeep(s_axis_0_1_TKEEP),
        .s_axis_tlast(s_axis_0_1_TLAST),
        .s_axis_tready(s_axis_0_1_TREADY),
        .s_axis_tvalid(s_axis_0_1_TVALID),
        .user_metadata_in(1'b0),
        .user_metadata_in_valid(1'b0));
endmodule

