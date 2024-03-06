// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.1 (lin64) Build 3247384 Thu Jun 10 19:36:07 MDT 2021
// Date        : Wed Jan 18 02:55:38 2023
// Host        : escad-smartnic-000 running 64-bit Ubuntu 20.04.5 LTS
// Command     : write_verilog -force -mode funcsim
//               /home/yuanm2/project/smartnic_plugin_developer_kit-v1.0.0-7.213/example_plugins/uninet-encap/build/_x/link/vivado/vpl/prj/prj.gen/my_rm/bd/pfm_dynamic/ip/pfm_dynamic_p2vnt_0/pfm_dynamic_p2vnt_0_sim_netlist.v
// Design      : pfm_dynamic_p2vnt_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xcu26-vsva1365-2LV-e
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "pfm_dynamic_p2vnt_0,softhub_ingress,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "package_project" *) 
(* X_CORE_INFO = "softhub_ingress,Vivado 2021.1" *) 
(* NotValidForBitStream *)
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
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk_plugin CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk_plugin, ASSOCIATED_BUSIF kernel0, ASSOCIATED_RESET rst_plugin_n, FREQ_HZ 250000000, FREQ_TOLERANCE_HZ 0, PHASE 0.000, CLK_DOMAIN pfm_dynamic_clkwiz_kernel_clk_out1, INSERT_VIP 0" *) input clk_plugin;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 rst_plugin_n RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME rst_plugin_n, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input rst_plugin_n;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk_slice CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk_slice, ASSOCIATED_BUSIF icsb, ASSOCIATED_RESET rst_slice_n, FREQ_HZ 250000000.0, FREQ_TOLERANCE_HZ 0, PHASE 0.000, CLK_DOMAIN pfm_dynamic_slice_clk, INSERT_VIP 0" *) input clk_slice;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 rst_slice_n RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME rst_slice_n, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input rst_slice_n;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 axil_aclk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME axil_aclk, ASSOCIATED_BUSIF axil, ASSOCIATED_RESET axil_aresetn:axil_areset_n, FREQ_HZ 250000000.0, FREQ_TOLERANCE_HZ 0, PHASE 0.000, CLK_DOMAIN pfm_dynamic_slice_clk, INSERT_VIP 0" *) input axil_aclk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 axil_aresetn RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME axil_aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input axil_aresetn;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axil AWADDR" *) input [11:0]axil_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axil AWPROT" *) input [2:0]axil_awprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axil AWVALID" *) input axil_awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axil AWREADY" *) output axil_awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axil WDATA" *) input [31:0]axil_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axil WSTRB" *) input [3:0]axil_wstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axil WVALID" *) input axil_wvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axil WREADY" *) output axil_wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axil BRESP" *) output [1:0]axil_bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axil BVALID" *) output axil_bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axil BREADY" *) input axil_bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axil ARADDR" *) input [11:0]axil_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axil ARPROT" *) input [2:0]axil_arprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axil ARVALID" *) input axil_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axil ARREADY" *) output axil_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axil RDATA" *) output [31:0]axil_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axil RRESP" *) output [1:0]axil_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axil RVALID" *) output axil_rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 axil RREADY" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME axil, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 250000000.0, ID_WIDTH 0, ADDR_WIDTH 12, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.000, CLK_DOMAIN pfm_dynamic_slice_clk, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *) input axil_rready;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 icsb icsb_af" *) input [0:0]icsb_af;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 icsb icsb_vld" *) output icsb_vld;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 icsb icsb_chan" *) output [0:0]icsb_chan;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 icsb icsb_err" *) output [1:0]icsb_err;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 icsb icsb_eop_mty" *) output [5:0]icsb_eop_mty;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 icsb icsb_eop" *) output icsb_eop;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 icsb icsb_sop" *) output icsb_sop;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 icsb icsb_data" *) output [511:0]icsb_data;
  (* X_INTERFACE_INFO = "xilinx:interface:notify:1.0 wr_notify notify_vld" *) output wr_notify_vld;
  (* X_INTERFACE_INFO = "xilinx:interface:notify:1.0 wr_notify notify_msg" *) output [19:0]wr_notify_msg;
  (* X_INTERFACE_INFO = "xilinx:interface:notify:1.0 rd_notify notify_vld" *) input rd_notify_vld;
  (* X_INTERFACE_INFO = "xilinx:interface:notify:1.0 rd_notify notify_msg" *) input [5:0]rd_notify_msg;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 kernel0 TREADY" *) output kernel0_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 kernel0 TVALID" *) input kernel0_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 kernel0 TDATA" *) input [511:0]kernel0_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 kernel0 TKEEP" *) input [63:0]kernel0_tkeep;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 kernel0 TLAST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME kernel0, TDATA_NUM_BYTES 64, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 250000000, PHASE 0.000, CLK_DOMAIN pfm_dynamic_clkwiz_kernel_clk_out1, LAYERED_METADATA undef, INSERT_VIP 0" *) input kernel0_tlast;

  wire \<const0> ;

  assign axil_arready = \<const0> ;
  assign axil_awready = \<const0> ;
  assign axil_bresp[1] = \<const0> ;
  assign axil_bresp[0] = \<const0> ;
  assign axil_bvalid = \<const0> ;
  assign axil_rdata[31] = \<const0> ;
  assign axil_rdata[30] = \<const0> ;
  assign axil_rdata[29] = \<const0> ;
  assign axil_rdata[28] = \<const0> ;
  assign axil_rdata[27] = \<const0> ;
  assign axil_rdata[26] = \<const0> ;
  assign axil_rdata[25] = \<const0> ;
  assign axil_rdata[24] = \<const0> ;
  assign axil_rdata[23] = \<const0> ;
  assign axil_rdata[22] = \<const0> ;
  assign axil_rdata[21] = \<const0> ;
  assign axil_rdata[20] = \<const0> ;
  assign axil_rdata[19] = \<const0> ;
  assign axil_rdata[18] = \<const0> ;
  assign axil_rdata[17] = \<const0> ;
  assign axil_rdata[16] = \<const0> ;
  assign axil_rdata[15] = \<const0> ;
  assign axil_rdata[14] = \<const0> ;
  assign axil_rdata[13] = \<const0> ;
  assign axil_rdata[12] = \<const0> ;
  assign axil_rdata[11] = \<const0> ;
  assign axil_rdata[10] = \<const0> ;
  assign axil_rdata[9] = \<const0> ;
  assign axil_rdata[8] = \<const0> ;
  assign axil_rdata[7] = \<const0> ;
  assign axil_rdata[6] = \<const0> ;
  assign axil_rdata[5] = \<const0> ;
  assign axil_rdata[4] = \<const0> ;
  assign axil_rdata[3] = \<const0> ;
  assign axil_rdata[2] = \<const0> ;
  assign axil_rdata[1] = \<const0> ;
  assign axil_rdata[0] = \<const0> ;
  assign axil_rresp[1] = \<const0> ;
  assign axil_rresp[0] = \<const0> ;
  assign axil_rvalid = \<const0> ;
  assign axil_wready = \<const0> ;
  assign icsb_chan[0] = \<const0> ;
  assign icsb_data[511] = \<const0> ;
  assign icsb_data[510] = \<const0> ;
  assign icsb_data[509] = \<const0> ;
  assign icsb_data[508] = \<const0> ;
  assign icsb_data[507] = \<const0> ;
  assign icsb_data[506] = \<const0> ;
  assign icsb_data[505] = \<const0> ;
  assign icsb_data[504] = \<const0> ;
  assign icsb_data[503] = \<const0> ;
  assign icsb_data[502] = \<const0> ;
  assign icsb_data[501] = \<const0> ;
  assign icsb_data[500] = \<const0> ;
  assign icsb_data[499] = \<const0> ;
  assign icsb_data[498] = \<const0> ;
  assign icsb_data[497] = \<const0> ;
  assign icsb_data[496] = \<const0> ;
  assign icsb_data[495] = \<const0> ;
  assign icsb_data[494] = \<const0> ;
  assign icsb_data[493] = \<const0> ;
  assign icsb_data[492] = \<const0> ;
  assign icsb_data[491] = \<const0> ;
  assign icsb_data[490] = \<const0> ;
  assign icsb_data[489] = \<const0> ;
  assign icsb_data[488] = \<const0> ;
  assign icsb_data[487] = \<const0> ;
  assign icsb_data[486] = \<const0> ;
  assign icsb_data[485] = \<const0> ;
  assign icsb_data[484] = \<const0> ;
  assign icsb_data[483] = \<const0> ;
  assign icsb_data[482] = \<const0> ;
  assign icsb_data[481] = \<const0> ;
  assign icsb_data[480] = \<const0> ;
  assign icsb_data[479] = \<const0> ;
  assign icsb_data[478] = \<const0> ;
  assign icsb_data[477] = \<const0> ;
  assign icsb_data[476] = \<const0> ;
  assign icsb_data[475] = \<const0> ;
  assign icsb_data[474] = \<const0> ;
  assign icsb_data[473] = \<const0> ;
  assign icsb_data[472] = \<const0> ;
  assign icsb_data[471] = \<const0> ;
  assign icsb_data[470] = \<const0> ;
  assign icsb_data[469] = \<const0> ;
  assign icsb_data[468] = \<const0> ;
  assign icsb_data[467] = \<const0> ;
  assign icsb_data[466] = \<const0> ;
  assign icsb_data[465] = \<const0> ;
  assign icsb_data[464] = \<const0> ;
  assign icsb_data[463] = \<const0> ;
  assign icsb_data[462] = \<const0> ;
  assign icsb_data[461] = \<const0> ;
  assign icsb_data[460] = \<const0> ;
  assign icsb_data[459] = \<const0> ;
  assign icsb_data[458] = \<const0> ;
  assign icsb_data[457] = \<const0> ;
  assign icsb_data[456] = \<const0> ;
  assign icsb_data[455] = \<const0> ;
  assign icsb_data[454] = \<const0> ;
  assign icsb_data[453] = \<const0> ;
  assign icsb_data[452] = \<const0> ;
  assign icsb_data[451] = \<const0> ;
  assign icsb_data[450] = \<const0> ;
  assign icsb_data[449] = \<const0> ;
  assign icsb_data[448] = \<const0> ;
  assign icsb_data[447] = \<const0> ;
  assign icsb_data[446] = \<const0> ;
  assign icsb_data[445] = \<const0> ;
  assign icsb_data[444] = \<const0> ;
  assign icsb_data[443] = \<const0> ;
  assign icsb_data[442] = \<const0> ;
  assign icsb_data[441] = \<const0> ;
  assign icsb_data[440] = \<const0> ;
  assign icsb_data[439] = \<const0> ;
  assign icsb_data[438] = \<const0> ;
  assign icsb_data[437] = \<const0> ;
  assign icsb_data[436] = \<const0> ;
  assign icsb_data[435] = \<const0> ;
  assign icsb_data[434] = \<const0> ;
  assign icsb_data[433] = \<const0> ;
  assign icsb_data[432] = \<const0> ;
  assign icsb_data[431] = \<const0> ;
  assign icsb_data[430] = \<const0> ;
  assign icsb_data[429] = \<const0> ;
  assign icsb_data[428] = \<const0> ;
  assign icsb_data[427] = \<const0> ;
  assign icsb_data[426] = \<const0> ;
  assign icsb_data[425] = \<const0> ;
  assign icsb_data[424] = \<const0> ;
  assign icsb_data[423] = \<const0> ;
  assign icsb_data[422] = \<const0> ;
  assign icsb_data[421] = \<const0> ;
  assign icsb_data[420] = \<const0> ;
  assign icsb_data[419] = \<const0> ;
  assign icsb_data[418] = \<const0> ;
  assign icsb_data[417] = \<const0> ;
  assign icsb_data[416] = \<const0> ;
  assign icsb_data[415] = \<const0> ;
  assign icsb_data[414] = \<const0> ;
  assign icsb_data[413] = \<const0> ;
  assign icsb_data[412] = \<const0> ;
  assign icsb_data[411] = \<const0> ;
  assign icsb_data[410] = \<const0> ;
  assign icsb_data[409] = \<const0> ;
  assign icsb_data[408] = \<const0> ;
  assign icsb_data[407] = \<const0> ;
  assign icsb_data[406] = \<const0> ;
  assign icsb_data[405] = \<const0> ;
  assign icsb_data[404] = \<const0> ;
  assign icsb_data[403] = \<const0> ;
  assign icsb_data[402] = \<const0> ;
  assign icsb_data[401] = \<const0> ;
  assign icsb_data[400] = \<const0> ;
  assign icsb_data[399] = \<const0> ;
  assign icsb_data[398] = \<const0> ;
  assign icsb_data[397] = \<const0> ;
  assign icsb_data[396] = \<const0> ;
  assign icsb_data[395] = \<const0> ;
  assign icsb_data[394] = \<const0> ;
  assign icsb_data[393] = \<const0> ;
  assign icsb_data[392] = \<const0> ;
  assign icsb_data[391] = \<const0> ;
  assign icsb_data[390] = \<const0> ;
  assign icsb_data[389] = \<const0> ;
  assign icsb_data[388] = \<const0> ;
  assign icsb_data[387] = \<const0> ;
  assign icsb_data[386] = \<const0> ;
  assign icsb_data[385] = \<const0> ;
  assign icsb_data[384] = \<const0> ;
  assign icsb_data[383] = \<const0> ;
  assign icsb_data[382] = \<const0> ;
  assign icsb_data[381] = \<const0> ;
  assign icsb_data[380] = \<const0> ;
  assign icsb_data[379] = \<const0> ;
  assign icsb_data[378] = \<const0> ;
  assign icsb_data[377] = \<const0> ;
  assign icsb_data[376] = \<const0> ;
  assign icsb_data[375] = \<const0> ;
  assign icsb_data[374] = \<const0> ;
  assign icsb_data[373] = \<const0> ;
  assign icsb_data[372] = \<const0> ;
  assign icsb_data[371] = \<const0> ;
  assign icsb_data[370] = \<const0> ;
  assign icsb_data[369] = \<const0> ;
  assign icsb_data[368] = \<const0> ;
  assign icsb_data[367] = \<const0> ;
  assign icsb_data[366] = \<const0> ;
  assign icsb_data[365] = \<const0> ;
  assign icsb_data[364] = \<const0> ;
  assign icsb_data[363] = \<const0> ;
  assign icsb_data[362] = \<const0> ;
  assign icsb_data[361] = \<const0> ;
  assign icsb_data[360] = \<const0> ;
  assign icsb_data[359] = \<const0> ;
  assign icsb_data[358] = \<const0> ;
  assign icsb_data[357] = \<const0> ;
  assign icsb_data[356] = \<const0> ;
  assign icsb_data[355] = \<const0> ;
  assign icsb_data[354] = \<const0> ;
  assign icsb_data[353] = \<const0> ;
  assign icsb_data[352] = \<const0> ;
  assign icsb_data[351] = \<const0> ;
  assign icsb_data[350] = \<const0> ;
  assign icsb_data[349] = \<const0> ;
  assign icsb_data[348] = \<const0> ;
  assign icsb_data[347] = \<const0> ;
  assign icsb_data[346] = \<const0> ;
  assign icsb_data[345] = \<const0> ;
  assign icsb_data[344] = \<const0> ;
  assign icsb_data[343] = \<const0> ;
  assign icsb_data[342] = \<const0> ;
  assign icsb_data[341] = \<const0> ;
  assign icsb_data[340] = \<const0> ;
  assign icsb_data[339] = \<const0> ;
  assign icsb_data[338] = \<const0> ;
  assign icsb_data[337] = \<const0> ;
  assign icsb_data[336] = \<const0> ;
  assign icsb_data[335] = \<const0> ;
  assign icsb_data[334] = \<const0> ;
  assign icsb_data[333] = \<const0> ;
  assign icsb_data[332] = \<const0> ;
  assign icsb_data[331] = \<const0> ;
  assign icsb_data[330] = \<const0> ;
  assign icsb_data[329] = \<const0> ;
  assign icsb_data[328] = \<const0> ;
  assign icsb_data[327] = \<const0> ;
  assign icsb_data[326] = \<const0> ;
  assign icsb_data[325] = \<const0> ;
  assign icsb_data[324] = \<const0> ;
  assign icsb_data[323] = \<const0> ;
  assign icsb_data[322] = \<const0> ;
  assign icsb_data[321] = \<const0> ;
  assign icsb_data[320] = \<const0> ;
  assign icsb_data[319] = \<const0> ;
  assign icsb_data[318] = \<const0> ;
  assign icsb_data[317] = \<const0> ;
  assign icsb_data[316] = \<const0> ;
  assign icsb_data[315] = \<const0> ;
  assign icsb_data[314] = \<const0> ;
  assign icsb_data[313] = \<const0> ;
  assign icsb_data[312] = \<const0> ;
  assign icsb_data[311] = \<const0> ;
  assign icsb_data[310] = \<const0> ;
  assign icsb_data[309] = \<const0> ;
  assign icsb_data[308] = \<const0> ;
  assign icsb_data[307] = \<const0> ;
  assign icsb_data[306] = \<const0> ;
  assign icsb_data[305] = \<const0> ;
  assign icsb_data[304] = \<const0> ;
  assign icsb_data[303] = \<const0> ;
  assign icsb_data[302] = \<const0> ;
  assign icsb_data[301] = \<const0> ;
  assign icsb_data[300] = \<const0> ;
  assign icsb_data[299] = \<const0> ;
  assign icsb_data[298] = \<const0> ;
  assign icsb_data[297] = \<const0> ;
  assign icsb_data[296] = \<const0> ;
  assign icsb_data[295] = \<const0> ;
  assign icsb_data[294] = \<const0> ;
  assign icsb_data[293] = \<const0> ;
  assign icsb_data[292] = \<const0> ;
  assign icsb_data[291] = \<const0> ;
  assign icsb_data[290] = \<const0> ;
  assign icsb_data[289] = \<const0> ;
  assign icsb_data[288] = \<const0> ;
  assign icsb_data[287] = \<const0> ;
  assign icsb_data[286] = \<const0> ;
  assign icsb_data[285] = \<const0> ;
  assign icsb_data[284] = \<const0> ;
  assign icsb_data[283] = \<const0> ;
  assign icsb_data[282] = \<const0> ;
  assign icsb_data[281] = \<const0> ;
  assign icsb_data[280] = \<const0> ;
  assign icsb_data[279] = \<const0> ;
  assign icsb_data[278] = \<const0> ;
  assign icsb_data[277] = \<const0> ;
  assign icsb_data[276] = \<const0> ;
  assign icsb_data[275] = \<const0> ;
  assign icsb_data[274] = \<const0> ;
  assign icsb_data[273] = \<const0> ;
  assign icsb_data[272] = \<const0> ;
  assign icsb_data[271] = \<const0> ;
  assign icsb_data[270] = \<const0> ;
  assign icsb_data[269] = \<const0> ;
  assign icsb_data[268] = \<const0> ;
  assign icsb_data[267] = \<const0> ;
  assign icsb_data[266] = \<const0> ;
  assign icsb_data[265] = \<const0> ;
  assign icsb_data[264] = \<const0> ;
  assign icsb_data[263] = \<const0> ;
  assign icsb_data[262] = \<const0> ;
  assign icsb_data[261] = \<const0> ;
  assign icsb_data[260] = \<const0> ;
  assign icsb_data[259] = \<const0> ;
  assign icsb_data[258] = \<const0> ;
  assign icsb_data[257] = \<const0> ;
  assign icsb_data[256] = \<const0> ;
  assign icsb_data[255] = \<const0> ;
  assign icsb_data[254] = \<const0> ;
  assign icsb_data[253] = \<const0> ;
  assign icsb_data[252] = \<const0> ;
  assign icsb_data[251] = \<const0> ;
  assign icsb_data[250] = \<const0> ;
  assign icsb_data[249] = \<const0> ;
  assign icsb_data[248] = \<const0> ;
  assign icsb_data[247] = \<const0> ;
  assign icsb_data[246] = \<const0> ;
  assign icsb_data[245] = \<const0> ;
  assign icsb_data[244] = \<const0> ;
  assign icsb_data[243] = \<const0> ;
  assign icsb_data[242] = \<const0> ;
  assign icsb_data[241] = \<const0> ;
  assign icsb_data[240] = \<const0> ;
  assign icsb_data[239] = \<const0> ;
  assign icsb_data[238] = \<const0> ;
  assign icsb_data[237] = \<const0> ;
  assign icsb_data[236] = \<const0> ;
  assign icsb_data[235] = \<const0> ;
  assign icsb_data[234] = \<const0> ;
  assign icsb_data[233] = \<const0> ;
  assign icsb_data[232] = \<const0> ;
  assign icsb_data[231] = \<const0> ;
  assign icsb_data[230] = \<const0> ;
  assign icsb_data[229] = \<const0> ;
  assign icsb_data[228] = \<const0> ;
  assign icsb_data[227] = \<const0> ;
  assign icsb_data[226] = \<const0> ;
  assign icsb_data[225] = \<const0> ;
  assign icsb_data[224] = \<const0> ;
  assign icsb_data[223] = \<const0> ;
  assign icsb_data[222] = \<const0> ;
  assign icsb_data[221] = \<const0> ;
  assign icsb_data[220] = \<const0> ;
  assign icsb_data[219] = \<const0> ;
  assign icsb_data[218] = \<const0> ;
  assign icsb_data[217] = \<const0> ;
  assign icsb_data[216] = \<const0> ;
  assign icsb_data[215] = \<const0> ;
  assign icsb_data[214] = \<const0> ;
  assign icsb_data[213] = \<const0> ;
  assign icsb_data[212] = \<const0> ;
  assign icsb_data[211] = \<const0> ;
  assign icsb_data[210] = \<const0> ;
  assign icsb_data[209] = \<const0> ;
  assign icsb_data[208] = \<const0> ;
  assign icsb_data[207] = \<const0> ;
  assign icsb_data[206] = \<const0> ;
  assign icsb_data[205] = \<const0> ;
  assign icsb_data[204] = \<const0> ;
  assign icsb_data[203] = \<const0> ;
  assign icsb_data[202] = \<const0> ;
  assign icsb_data[201] = \<const0> ;
  assign icsb_data[200] = \<const0> ;
  assign icsb_data[199] = \<const0> ;
  assign icsb_data[198] = \<const0> ;
  assign icsb_data[197] = \<const0> ;
  assign icsb_data[196] = \<const0> ;
  assign icsb_data[195] = \<const0> ;
  assign icsb_data[194] = \<const0> ;
  assign icsb_data[193] = \<const0> ;
  assign icsb_data[192] = \<const0> ;
  assign icsb_data[191] = \<const0> ;
  assign icsb_data[190] = \<const0> ;
  assign icsb_data[189] = \<const0> ;
  assign icsb_data[188] = \<const0> ;
  assign icsb_data[187] = \<const0> ;
  assign icsb_data[186] = \<const0> ;
  assign icsb_data[185] = \<const0> ;
  assign icsb_data[184] = \<const0> ;
  assign icsb_data[183] = \<const0> ;
  assign icsb_data[182] = \<const0> ;
  assign icsb_data[181] = \<const0> ;
  assign icsb_data[180] = \<const0> ;
  assign icsb_data[179] = \<const0> ;
  assign icsb_data[178] = \<const0> ;
  assign icsb_data[177] = \<const0> ;
  assign icsb_data[176] = \<const0> ;
  assign icsb_data[175] = \<const0> ;
  assign icsb_data[174] = \<const0> ;
  assign icsb_data[173] = \<const0> ;
  assign icsb_data[172] = \<const0> ;
  assign icsb_data[171] = \<const0> ;
  assign icsb_data[170] = \<const0> ;
  assign icsb_data[169] = \<const0> ;
  assign icsb_data[168] = \<const0> ;
  assign icsb_data[167] = \<const0> ;
  assign icsb_data[166] = \<const0> ;
  assign icsb_data[165] = \<const0> ;
  assign icsb_data[164] = \<const0> ;
  assign icsb_data[163] = \<const0> ;
  assign icsb_data[162] = \<const0> ;
  assign icsb_data[161] = \<const0> ;
  assign icsb_data[160] = \<const0> ;
  assign icsb_data[159] = \<const0> ;
  assign icsb_data[158] = \<const0> ;
  assign icsb_data[157] = \<const0> ;
  assign icsb_data[156] = \<const0> ;
  assign icsb_data[155] = \<const0> ;
  assign icsb_data[154] = \<const0> ;
  assign icsb_data[153] = \<const0> ;
  assign icsb_data[152] = \<const0> ;
  assign icsb_data[151] = \<const0> ;
  assign icsb_data[150] = \<const0> ;
  assign icsb_data[149] = \<const0> ;
  assign icsb_data[148] = \<const0> ;
  assign icsb_data[147] = \<const0> ;
  assign icsb_data[146] = \<const0> ;
  assign icsb_data[145] = \<const0> ;
  assign icsb_data[144] = \<const0> ;
  assign icsb_data[143] = \<const0> ;
  assign icsb_data[142] = \<const0> ;
  assign icsb_data[141] = \<const0> ;
  assign icsb_data[140] = \<const0> ;
  assign icsb_data[139] = \<const0> ;
  assign icsb_data[138] = \<const0> ;
  assign icsb_data[137] = \<const0> ;
  assign icsb_data[136] = \<const0> ;
  assign icsb_data[135] = \<const0> ;
  assign icsb_data[134] = \<const0> ;
  assign icsb_data[133] = \<const0> ;
  assign icsb_data[132] = \<const0> ;
  assign icsb_data[131] = \<const0> ;
  assign icsb_data[130] = \<const0> ;
  assign icsb_data[129] = \<const0> ;
  assign icsb_data[128] = \<const0> ;
  assign icsb_data[127] = \<const0> ;
  assign icsb_data[126] = \<const0> ;
  assign icsb_data[125] = \<const0> ;
  assign icsb_data[124] = \<const0> ;
  assign icsb_data[123] = \<const0> ;
  assign icsb_data[122] = \<const0> ;
  assign icsb_data[121] = \<const0> ;
  assign icsb_data[120] = \<const0> ;
  assign icsb_data[119] = \<const0> ;
  assign icsb_data[118] = \<const0> ;
  assign icsb_data[117] = \<const0> ;
  assign icsb_data[116] = \<const0> ;
  assign icsb_data[115] = \<const0> ;
  assign icsb_data[114] = \<const0> ;
  assign icsb_data[113] = \<const0> ;
  assign icsb_data[112] = \<const0> ;
  assign icsb_data[111] = \<const0> ;
  assign icsb_data[110] = \<const0> ;
  assign icsb_data[109] = \<const0> ;
  assign icsb_data[108] = \<const0> ;
  assign icsb_data[107] = \<const0> ;
  assign icsb_data[106] = \<const0> ;
  assign icsb_data[105] = \<const0> ;
  assign icsb_data[104] = \<const0> ;
  assign icsb_data[103] = \<const0> ;
  assign icsb_data[102] = \<const0> ;
  assign icsb_data[101] = \<const0> ;
  assign icsb_data[100] = \<const0> ;
  assign icsb_data[99] = \<const0> ;
  assign icsb_data[98] = \<const0> ;
  assign icsb_data[97] = \<const0> ;
  assign icsb_data[96] = \<const0> ;
  assign icsb_data[95] = \<const0> ;
  assign icsb_data[94] = \<const0> ;
  assign icsb_data[93] = \<const0> ;
  assign icsb_data[92] = \<const0> ;
  assign icsb_data[91] = \<const0> ;
  assign icsb_data[90] = \<const0> ;
  assign icsb_data[89] = \<const0> ;
  assign icsb_data[88] = \<const0> ;
  assign icsb_data[87] = \<const0> ;
  assign icsb_data[86] = \<const0> ;
  assign icsb_data[85] = \<const0> ;
  assign icsb_data[84] = \<const0> ;
  assign icsb_data[83] = \<const0> ;
  assign icsb_data[82] = \<const0> ;
  assign icsb_data[81] = \<const0> ;
  assign icsb_data[80] = \<const0> ;
  assign icsb_data[79] = \<const0> ;
  assign icsb_data[78] = \<const0> ;
  assign icsb_data[77] = \<const0> ;
  assign icsb_data[76] = \<const0> ;
  assign icsb_data[75] = \<const0> ;
  assign icsb_data[74] = \<const0> ;
  assign icsb_data[73] = \<const0> ;
  assign icsb_data[72] = \<const0> ;
  assign icsb_data[71] = \<const0> ;
  assign icsb_data[70] = \<const0> ;
  assign icsb_data[69] = \<const0> ;
  assign icsb_data[68] = \<const0> ;
  assign icsb_data[67] = \<const0> ;
  assign icsb_data[66] = \<const0> ;
  assign icsb_data[65] = \<const0> ;
  assign icsb_data[64] = \<const0> ;
  assign icsb_data[63] = \<const0> ;
  assign icsb_data[62] = \<const0> ;
  assign icsb_data[61] = \<const0> ;
  assign icsb_data[60] = \<const0> ;
  assign icsb_data[59] = \<const0> ;
  assign icsb_data[58] = \<const0> ;
  assign icsb_data[57] = \<const0> ;
  assign icsb_data[56] = \<const0> ;
  assign icsb_data[55] = \<const0> ;
  assign icsb_data[54] = \<const0> ;
  assign icsb_data[53] = \<const0> ;
  assign icsb_data[52] = \<const0> ;
  assign icsb_data[51] = \<const0> ;
  assign icsb_data[50] = \<const0> ;
  assign icsb_data[49] = \<const0> ;
  assign icsb_data[48] = \<const0> ;
  assign icsb_data[47] = \<const0> ;
  assign icsb_data[46] = \<const0> ;
  assign icsb_data[45] = \<const0> ;
  assign icsb_data[44] = \<const0> ;
  assign icsb_data[43] = \<const0> ;
  assign icsb_data[42] = \<const0> ;
  assign icsb_data[41] = \<const0> ;
  assign icsb_data[40] = \<const0> ;
  assign icsb_data[39] = \<const0> ;
  assign icsb_data[38] = \<const0> ;
  assign icsb_data[37] = \<const0> ;
  assign icsb_data[36] = \<const0> ;
  assign icsb_data[35] = \<const0> ;
  assign icsb_data[34] = \<const0> ;
  assign icsb_data[33] = \<const0> ;
  assign icsb_data[32] = \<const0> ;
  assign icsb_data[31] = \<const0> ;
  assign icsb_data[30] = \<const0> ;
  assign icsb_data[29] = \<const0> ;
  assign icsb_data[28] = \<const0> ;
  assign icsb_data[27] = \<const0> ;
  assign icsb_data[26] = \<const0> ;
  assign icsb_data[25] = \<const0> ;
  assign icsb_data[24] = \<const0> ;
  assign icsb_data[23] = \<const0> ;
  assign icsb_data[22] = \<const0> ;
  assign icsb_data[21] = \<const0> ;
  assign icsb_data[20] = \<const0> ;
  assign icsb_data[19] = \<const0> ;
  assign icsb_data[18] = \<const0> ;
  assign icsb_data[17] = \<const0> ;
  assign icsb_data[16] = \<const0> ;
  assign icsb_data[15] = \<const0> ;
  assign icsb_data[14] = \<const0> ;
  assign icsb_data[13] = \<const0> ;
  assign icsb_data[12] = \<const0> ;
  assign icsb_data[11] = \<const0> ;
  assign icsb_data[10] = \<const0> ;
  assign icsb_data[9] = \<const0> ;
  assign icsb_data[8] = \<const0> ;
  assign icsb_data[7] = \<const0> ;
  assign icsb_data[6] = \<const0> ;
  assign icsb_data[5] = \<const0> ;
  assign icsb_data[4] = \<const0> ;
  assign icsb_data[3] = \<const0> ;
  assign icsb_data[2] = \<const0> ;
  assign icsb_data[1] = \<const0> ;
  assign icsb_data[0] = \<const0> ;
  assign icsb_eop = \<const0> ;
  assign icsb_eop_mty[5] = \<const0> ;
  assign icsb_eop_mty[4] = \<const0> ;
  assign icsb_eop_mty[3] = \<const0> ;
  assign icsb_eop_mty[2] = \<const0> ;
  assign icsb_eop_mty[1] = \<const0> ;
  assign icsb_eop_mty[0] = \<const0> ;
  assign icsb_err[1] = \<const0> ;
  assign icsb_err[0] = \<const0> ;
  assign icsb_sop = \<const0> ;
  assign icsb_vld = \<const0> ;
  assign kernel0_tready = \<const0> ;
  assign wr_notify_msg[19] = \<const0> ;
  assign wr_notify_msg[18] = \<const0> ;
  assign wr_notify_msg[17] = \<const0> ;
  assign wr_notify_msg[16] = \<const0> ;
  assign wr_notify_msg[15] = \<const0> ;
  assign wr_notify_msg[14] = \<const0> ;
  assign wr_notify_msg[13] = \<const0> ;
  assign wr_notify_msg[12] = \<const0> ;
  assign wr_notify_msg[11] = \<const0> ;
  assign wr_notify_msg[10] = \<const0> ;
  assign wr_notify_msg[9] = \<const0> ;
  assign wr_notify_msg[8] = \<const0> ;
  assign wr_notify_msg[7] = \<const0> ;
  assign wr_notify_msg[6] = \<const0> ;
  assign wr_notify_msg[5] = \<const0> ;
  assign wr_notify_msg[4] = \<const0> ;
  assign wr_notify_msg[3] = \<const0> ;
  assign wr_notify_msg[2] = \<const0> ;
  assign wr_notify_msg[1] = \<const0> ;
  assign wr_notify_msg[0] = \<const0> ;
  assign wr_notify_vld = \<const0> ;
  GND GND
       (.G(\<const0> ));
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
