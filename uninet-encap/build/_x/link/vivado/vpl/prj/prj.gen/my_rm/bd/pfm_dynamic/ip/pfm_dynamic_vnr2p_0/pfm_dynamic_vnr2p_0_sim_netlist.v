// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.1 (lin64) Build 3247384 Thu Jun 10 19:36:07 MDT 2021
// Date        : Wed Jan 18 02:55:38 2023
// Host        : escad-smartnic-000 running 64-bit Ubuntu 20.04.5 LTS
// Command     : write_verilog -force -mode funcsim
//               /home/yuanm2/project/smartnic_plugin_developer_kit-v1.0.0-7.213/example_plugins/uninet-encap/build/_x/link/vivado/vpl/prj/prj.gen/my_rm/bd/pfm_dynamic/ip/pfm_dynamic_vnr2p_0/pfm_dynamic_vnr2p_0_sim_netlist.v
// Design      : pfm_dynamic_vnr2p_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xcu26-vsva1365-2LV-e
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "pfm_dynamic_vnr2p_0,softhub_egress,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "package_project" *) 
(* X_CORE_INFO = "softhub_egress,Vivado 2021.1" *) 
(* NotValidForBitStream *)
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
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 icsb icsb_af" *) output [0:0]icsb_af;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 icsb icsb_vld" *) input icsb_vld;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 icsb icsb_chan" *) input [0:0]icsb_chan;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 icsb icsb_err" *) input [1:0]icsb_err;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 icsb icsb_eop_mty" *) input [5:0]icsb_eop_mty;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 icsb icsb_eop" *) input icsb_eop;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 icsb icsb_sop" *) input icsb_sop;
  (* X_INTERFACE_INFO = "xilinx:interface:icsb:1.0 icsb icsb_data" *) input [511:0]icsb_data;
  (* X_INTERFACE_INFO = "xilinx:interface:dcm:1.0 dcm dcm_af" *) input dcm_af;
  (* X_INTERFACE_INFO = "xilinx:interface:dcm:1.0 dcm dcm_vld" *) output dcm_vld;
  (* X_INTERFACE_INFO = "xilinx:interface:dcm:1.0 dcm dcm_mtype" *) output [3:0]dcm_mtype;
  (* X_INTERFACE_INFO = "xilinx:interface:dcm:1.0 dcm dcm_meop" *) output dcm_meop;
  (* X_INTERFACE_INFO = "xilinx:interface:dcm:1.0 dcm dcm_msop" *) output dcm_msop;
  (* X_INTERFACE_INFO = "xilinx:interface:dcm:1.0 dcm dcm_mdata" *) output [15:0]dcm_mdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 kernel0 TREADY" *) input kernel0_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 kernel0 TVALID" *) output kernel0_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 kernel0 TDATA" *) output [511:0]kernel0_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 kernel0 TKEEP" *) output [63:0]kernel0_tkeep;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 kernel0 TLAST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME kernel0, TDATA_NUM_BYTES 64, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 250000000, PHASE 0.000, CLK_DOMAIN pfm_dynamic_clkwiz_kernel_clk_out1, LAYERED_METADATA undef, INSERT_VIP 0" *) output kernel0_tlast;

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
  assign dcm_mdata[15] = \<const0> ;
  assign dcm_mdata[14] = \<const0> ;
  assign dcm_mdata[13] = \<const0> ;
  assign dcm_mdata[12] = \<const0> ;
  assign dcm_mdata[11] = \<const0> ;
  assign dcm_mdata[10] = \<const0> ;
  assign dcm_mdata[9] = \<const0> ;
  assign dcm_mdata[8] = \<const0> ;
  assign dcm_mdata[7] = \<const0> ;
  assign dcm_mdata[6] = \<const0> ;
  assign dcm_mdata[5] = \<const0> ;
  assign dcm_mdata[4] = \<const0> ;
  assign dcm_mdata[3] = \<const0> ;
  assign dcm_mdata[2] = \<const0> ;
  assign dcm_mdata[1] = \<const0> ;
  assign dcm_mdata[0] = \<const0> ;
  assign dcm_meop = \<const0> ;
  assign dcm_msop = \<const0> ;
  assign dcm_mtype[3] = \<const0> ;
  assign dcm_mtype[2] = \<const0> ;
  assign dcm_mtype[1] = \<const0> ;
  assign dcm_mtype[0] = \<const0> ;
  assign dcm_vld = \<const0> ;
  assign icsb_af[0] = \<const0> ;
  assign kernel0_tdata[511] = \<const0> ;
  assign kernel0_tdata[510] = \<const0> ;
  assign kernel0_tdata[509] = \<const0> ;
  assign kernel0_tdata[508] = \<const0> ;
  assign kernel0_tdata[507] = \<const0> ;
  assign kernel0_tdata[506] = \<const0> ;
  assign kernel0_tdata[505] = \<const0> ;
  assign kernel0_tdata[504] = \<const0> ;
  assign kernel0_tdata[503] = \<const0> ;
  assign kernel0_tdata[502] = \<const0> ;
  assign kernel0_tdata[501] = \<const0> ;
  assign kernel0_tdata[500] = \<const0> ;
  assign kernel0_tdata[499] = \<const0> ;
  assign kernel0_tdata[498] = \<const0> ;
  assign kernel0_tdata[497] = \<const0> ;
  assign kernel0_tdata[496] = \<const0> ;
  assign kernel0_tdata[495] = \<const0> ;
  assign kernel0_tdata[494] = \<const0> ;
  assign kernel0_tdata[493] = \<const0> ;
  assign kernel0_tdata[492] = \<const0> ;
  assign kernel0_tdata[491] = \<const0> ;
  assign kernel0_tdata[490] = \<const0> ;
  assign kernel0_tdata[489] = \<const0> ;
  assign kernel0_tdata[488] = \<const0> ;
  assign kernel0_tdata[487] = \<const0> ;
  assign kernel0_tdata[486] = \<const0> ;
  assign kernel0_tdata[485] = \<const0> ;
  assign kernel0_tdata[484] = \<const0> ;
  assign kernel0_tdata[483] = \<const0> ;
  assign kernel0_tdata[482] = \<const0> ;
  assign kernel0_tdata[481] = \<const0> ;
  assign kernel0_tdata[480] = \<const0> ;
  assign kernel0_tdata[479] = \<const0> ;
  assign kernel0_tdata[478] = \<const0> ;
  assign kernel0_tdata[477] = \<const0> ;
  assign kernel0_tdata[476] = \<const0> ;
  assign kernel0_tdata[475] = \<const0> ;
  assign kernel0_tdata[474] = \<const0> ;
  assign kernel0_tdata[473] = \<const0> ;
  assign kernel0_tdata[472] = \<const0> ;
  assign kernel0_tdata[471] = \<const0> ;
  assign kernel0_tdata[470] = \<const0> ;
  assign kernel0_tdata[469] = \<const0> ;
  assign kernel0_tdata[468] = \<const0> ;
  assign kernel0_tdata[467] = \<const0> ;
  assign kernel0_tdata[466] = \<const0> ;
  assign kernel0_tdata[465] = \<const0> ;
  assign kernel0_tdata[464] = \<const0> ;
  assign kernel0_tdata[463] = \<const0> ;
  assign kernel0_tdata[462] = \<const0> ;
  assign kernel0_tdata[461] = \<const0> ;
  assign kernel0_tdata[460] = \<const0> ;
  assign kernel0_tdata[459] = \<const0> ;
  assign kernel0_tdata[458] = \<const0> ;
  assign kernel0_tdata[457] = \<const0> ;
  assign kernel0_tdata[456] = \<const0> ;
  assign kernel0_tdata[455] = \<const0> ;
  assign kernel0_tdata[454] = \<const0> ;
  assign kernel0_tdata[453] = \<const0> ;
  assign kernel0_tdata[452] = \<const0> ;
  assign kernel0_tdata[451] = \<const0> ;
  assign kernel0_tdata[450] = \<const0> ;
  assign kernel0_tdata[449] = \<const0> ;
  assign kernel0_tdata[448] = \<const0> ;
  assign kernel0_tdata[447] = \<const0> ;
  assign kernel0_tdata[446] = \<const0> ;
  assign kernel0_tdata[445] = \<const0> ;
  assign kernel0_tdata[444] = \<const0> ;
  assign kernel0_tdata[443] = \<const0> ;
  assign kernel0_tdata[442] = \<const0> ;
  assign kernel0_tdata[441] = \<const0> ;
  assign kernel0_tdata[440] = \<const0> ;
  assign kernel0_tdata[439] = \<const0> ;
  assign kernel0_tdata[438] = \<const0> ;
  assign kernel0_tdata[437] = \<const0> ;
  assign kernel0_tdata[436] = \<const0> ;
  assign kernel0_tdata[435] = \<const0> ;
  assign kernel0_tdata[434] = \<const0> ;
  assign kernel0_tdata[433] = \<const0> ;
  assign kernel0_tdata[432] = \<const0> ;
  assign kernel0_tdata[431] = \<const0> ;
  assign kernel0_tdata[430] = \<const0> ;
  assign kernel0_tdata[429] = \<const0> ;
  assign kernel0_tdata[428] = \<const0> ;
  assign kernel0_tdata[427] = \<const0> ;
  assign kernel0_tdata[426] = \<const0> ;
  assign kernel0_tdata[425] = \<const0> ;
  assign kernel0_tdata[424] = \<const0> ;
  assign kernel0_tdata[423] = \<const0> ;
  assign kernel0_tdata[422] = \<const0> ;
  assign kernel0_tdata[421] = \<const0> ;
  assign kernel0_tdata[420] = \<const0> ;
  assign kernel0_tdata[419] = \<const0> ;
  assign kernel0_tdata[418] = \<const0> ;
  assign kernel0_tdata[417] = \<const0> ;
  assign kernel0_tdata[416] = \<const0> ;
  assign kernel0_tdata[415] = \<const0> ;
  assign kernel0_tdata[414] = \<const0> ;
  assign kernel0_tdata[413] = \<const0> ;
  assign kernel0_tdata[412] = \<const0> ;
  assign kernel0_tdata[411] = \<const0> ;
  assign kernel0_tdata[410] = \<const0> ;
  assign kernel0_tdata[409] = \<const0> ;
  assign kernel0_tdata[408] = \<const0> ;
  assign kernel0_tdata[407] = \<const0> ;
  assign kernel0_tdata[406] = \<const0> ;
  assign kernel0_tdata[405] = \<const0> ;
  assign kernel0_tdata[404] = \<const0> ;
  assign kernel0_tdata[403] = \<const0> ;
  assign kernel0_tdata[402] = \<const0> ;
  assign kernel0_tdata[401] = \<const0> ;
  assign kernel0_tdata[400] = \<const0> ;
  assign kernel0_tdata[399] = \<const0> ;
  assign kernel0_tdata[398] = \<const0> ;
  assign kernel0_tdata[397] = \<const0> ;
  assign kernel0_tdata[396] = \<const0> ;
  assign kernel0_tdata[395] = \<const0> ;
  assign kernel0_tdata[394] = \<const0> ;
  assign kernel0_tdata[393] = \<const0> ;
  assign kernel0_tdata[392] = \<const0> ;
  assign kernel0_tdata[391] = \<const0> ;
  assign kernel0_tdata[390] = \<const0> ;
  assign kernel0_tdata[389] = \<const0> ;
  assign kernel0_tdata[388] = \<const0> ;
  assign kernel0_tdata[387] = \<const0> ;
  assign kernel0_tdata[386] = \<const0> ;
  assign kernel0_tdata[385] = \<const0> ;
  assign kernel0_tdata[384] = \<const0> ;
  assign kernel0_tdata[383] = \<const0> ;
  assign kernel0_tdata[382] = \<const0> ;
  assign kernel0_tdata[381] = \<const0> ;
  assign kernel0_tdata[380] = \<const0> ;
  assign kernel0_tdata[379] = \<const0> ;
  assign kernel0_tdata[378] = \<const0> ;
  assign kernel0_tdata[377] = \<const0> ;
  assign kernel0_tdata[376] = \<const0> ;
  assign kernel0_tdata[375] = \<const0> ;
  assign kernel0_tdata[374] = \<const0> ;
  assign kernel0_tdata[373] = \<const0> ;
  assign kernel0_tdata[372] = \<const0> ;
  assign kernel0_tdata[371] = \<const0> ;
  assign kernel0_tdata[370] = \<const0> ;
  assign kernel0_tdata[369] = \<const0> ;
  assign kernel0_tdata[368] = \<const0> ;
  assign kernel0_tdata[367] = \<const0> ;
  assign kernel0_tdata[366] = \<const0> ;
  assign kernel0_tdata[365] = \<const0> ;
  assign kernel0_tdata[364] = \<const0> ;
  assign kernel0_tdata[363] = \<const0> ;
  assign kernel0_tdata[362] = \<const0> ;
  assign kernel0_tdata[361] = \<const0> ;
  assign kernel0_tdata[360] = \<const0> ;
  assign kernel0_tdata[359] = \<const0> ;
  assign kernel0_tdata[358] = \<const0> ;
  assign kernel0_tdata[357] = \<const0> ;
  assign kernel0_tdata[356] = \<const0> ;
  assign kernel0_tdata[355] = \<const0> ;
  assign kernel0_tdata[354] = \<const0> ;
  assign kernel0_tdata[353] = \<const0> ;
  assign kernel0_tdata[352] = \<const0> ;
  assign kernel0_tdata[351] = \<const0> ;
  assign kernel0_tdata[350] = \<const0> ;
  assign kernel0_tdata[349] = \<const0> ;
  assign kernel0_tdata[348] = \<const0> ;
  assign kernel0_tdata[347] = \<const0> ;
  assign kernel0_tdata[346] = \<const0> ;
  assign kernel0_tdata[345] = \<const0> ;
  assign kernel0_tdata[344] = \<const0> ;
  assign kernel0_tdata[343] = \<const0> ;
  assign kernel0_tdata[342] = \<const0> ;
  assign kernel0_tdata[341] = \<const0> ;
  assign kernel0_tdata[340] = \<const0> ;
  assign kernel0_tdata[339] = \<const0> ;
  assign kernel0_tdata[338] = \<const0> ;
  assign kernel0_tdata[337] = \<const0> ;
  assign kernel0_tdata[336] = \<const0> ;
  assign kernel0_tdata[335] = \<const0> ;
  assign kernel0_tdata[334] = \<const0> ;
  assign kernel0_tdata[333] = \<const0> ;
  assign kernel0_tdata[332] = \<const0> ;
  assign kernel0_tdata[331] = \<const0> ;
  assign kernel0_tdata[330] = \<const0> ;
  assign kernel0_tdata[329] = \<const0> ;
  assign kernel0_tdata[328] = \<const0> ;
  assign kernel0_tdata[327] = \<const0> ;
  assign kernel0_tdata[326] = \<const0> ;
  assign kernel0_tdata[325] = \<const0> ;
  assign kernel0_tdata[324] = \<const0> ;
  assign kernel0_tdata[323] = \<const0> ;
  assign kernel0_tdata[322] = \<const0> ;
  assign kernel0_tdata[321] = \<const0> ;
  assign kernel0_tdata[320] = \<const0> ;
  assign kernel0_tdata[319] = \<const0> ;
  assign kernel0_tdata[318] = \<const0> ;
  assign kernel0_tdata[317] = \<const0> ;
  assign kernel0_tdata[316] = \<const0> ;
  assign kernel0_tdata[315] = \<const0> ;
  assign kernel0_tdata[314] = \<const0> ;
  assign kernel0_tdata[313] = \<const0> ;
  assign kernel0_tdata[312] = \<const0> ;
  assign kernel0_tdata[311] = \<const0> ;
  assign kernel0_tdata[310] = \<const0> ;
  assign kernel0_tdata[309] = \<const0> ;
  assign kernel0_tdata[308] = \<const0> ;
  assign kernel0_tdata[307] = \<const0> ;
  assign kernel0_tdata[306] = \<const0> ;
  assign kernel0_tdata[305] = \<const0> ;
  assign kernel0_tdata[304] = \<const0> ;
  assign kernel0_tdata[303] = \<const0> ;
  assign kernel0_tdata[302] = \<const0> ;
  assign kernel0_tdata[301] = \<const0> ;
  assign kernel0_tdata[300] = \<const0> ;
  assign kernel0_tdata[299] = \<const0> ;
  assign kernel0_tdata[298] = \<const0> ;
  assign kernel0_tdata[297] = \<const0> ;
  assign kernel0_tdata[296] = \<const0> ;
  assign kernel0_tdata[295] = \<const0> ;
  assign kernel0_tdata[294] = \<const0> ;
  assign kernel0_tdata[293] = \<const0> ;
  assign kernel0_tdata[292] = \<const0> ;
  assign kernel0_tdata[291] = \<const0> ;
  assign kernel0_tdata[290] = \<const0> ;
  assign kernel0_tdata[289] = \<const0> ;
  assign kernel0_tdata[288] = \<const0> ;
  assign kernel0_tdata[287] = \<const0> ;
  assign kernel0_tdata[286] = \<const0> ;
  assign kernel0_tdata[285] = \<const0> ;
  assign kernel0_tdata[284] = \<const0> ;
  assign kernel0_tdata[283] = \<const0> ;
  assign kernel0_tdata[282] = \<const0> ;
  assign kernel0_tdata[281] = \<const0> ;
  assign kernel0_tdata[280] = \<const0> ;
  assign kernel0_tdata[279] = \<const0> ;
  assign kernel0_tdata[278] = \<const0> ;
  assign kernel0_tdata[277] = \<const0> ;
  assign kernel0_tdata[276] = \<const0> ;
  assign kernel0_tdata[275] = \<const0> ;
  assign kernel0_tdata[274] = \<const0> ;
  assign kernel0_tdata[273] = \<const0> ;
  assign kernel0_tdata[272] = \<const0> ;
  assign kernel0_tdata[271] = \<const0> ;
  assign kernel0_tdata[270] = \<const0> ;
  assign kernel0_tdata[269] = \<const0> ;
  assign kernel0_tdata[268] = \<const0> ;
  assign kernel0_tdata[267] = \<const0> ;
  assign kernel0_tdata[266] = \<const0> ;
  assign kernel0_tdata[265] = \<const0> ;
  assign kernel0_tdata[264] = \<const0> ;
  assign kernel0_tdata[263] = \<const0> ;
  assign kernel0_tdata[262] = \<const0> ;
  assign kernel0_tdata[261] = \<const0> ;
  assign kernel0_tdata[260] = \<const0> ;
  assign kernel0_tdata[259] = \<const0> ;
  assign kernel0_tdata[258] = \<const0> ;
  assign kernel0_tdata[257] = \<const0> ;
  assign kernel0_tdata[256] = \<const0> ;
  assign kernel0_tdata[255] = \<const0> ;
  assign kernel0_tdata[254] = \<const0> ;
  assign kernel0_tdata[253] = \<const0> ;
  assign kernel0_tdata[252] = \<const0> ;
  assign kernel0_tdata[251] = \<const0> ;
  assign kernel0_tdata[250] = \<const0> ;
  assign kernel0_tdata[249] = \<const0> ;
  assign kernel0_tdata[248] = \<const0> ;
  assign kernel0_tdata[247] = \<const0> ;
  assign kernel0_tdata[246] = \<const0> ;
  assign kernel0_tdata[245] = \<const0> ;
  assign kernel0_tdata[244] = \<const0> ;
  assign kernel0_tdata[243] = \<const0> ;
  assign kernel0_tdata[242] = \<const0> ;
  assign kernel0_tdata[241] = \<const0> ;
  assign kernel0_tdata[240] = \<const0> ;
  assign kernel0_tdata[239] = \<const0> ;
  assign kernel0_tdata[238] = \<const0> ;
  assign kernel0_tdata[237] = \<const0> ;
  assign kernel0_tdata[236] = \<const0> ;
  assign kernel0_tdata[235] = \<const0> ;
  assign kernel0_tdata[234] = \<const0> ;
  assign kernel0_tdata[233] = \<const0> ;
  assign kernel0_tdata[232] = \<const0> ;
  assign kernel0_tdata[231] = \<const0> ;
  assign kernel0_tdata[230] = \<const0> ;
  assign kernel0_tdata[229] = \<const0> ;
  assign kernel0_tdata[228] = \<const0> ;
  assign kernel0_tdata[227] = \<const0> ;
  assign kernel0_tdata[226] = \<const0> ;
  assign kernel0_tdata[225] = \<const0> ;
  assign kernel0_tdata[224] = \<const0> ;
  assign kernel0_tdata[223] = \<const0> ;
  assign kernel0_tdata[222] = \<const0> ;
  assign kernel0_tdata[221] = \<const0> ;
  assign kernel0_tdata[220] = \<const0> ;
  assign kernel0_tdata[219] = \<const0> ;
  assign kernel0_tdata[218] = \<const0> ;
  assign kernel0_tdata[217] = \<const0> ;
  assign kernel0_tdata[216] = \<const0> ;
  assign kernel0_tdata[215] = \<const0> ;
  assign kernel0_tdata[214] = \<const0> ;
  assign kernel0_tdata[213] = \<const0> ;
  assign kernel0_tdata[212] = \<const0> ;
  assign kernel0_tdata[211] = \<const0> ;
  assign kernel0_tdata[210] = \<const0> ;
  assign kernel0_tdata[209] = \<const0> ;
  assign kernel0_tdata[208] = \<const0> ;
  assign kernel0_tdata[207] = \<const0> ;
  assign kernel0_tdata[206] = \<const0> ;
  assign kernel0_tdata[205] = \<const0> ;
  assign kernel0_tdata[204] = \<const0> ;
  assign kernel0_tdata[203] = \<const0> ;
  assign kernel0_tdata[202] = \<const0> ;
  assign kernel0_tdata[201] = \<const0> ;
  assign kernel0_tdata[200] = \<const0> ;
  assign kernel0_tdata[199] = \<const0> ;
  assign kernel0_tdata[198] = \<const0> ;
  assign kernel0_tdata[197] = \<const0> ;
  assign kernel0_tdata[196] = \<const0> ;
  assign kernel0_tdata[195] = \<const0> ;
  assign kernel0_tdata[194] = \<const0> ;
  assign kernel0_tdata[193] = \<const0> ;
  assign kernel0_tdata[192] = \<const0> ;
  assign kernel0_tdata[191] = \<const0> ;
  assign kernel0_tdata[190] = \<const0> ;
  assign kernel0_tdata[189] = \<const0> ;
  assign kernel0_tdata[188] = \<const0> ;
  assign kernel0_tdata[187] = \<const0> ;
  assign kernel0_tdata[186] = \<const0> ;
  assign kernel0_tdata[185] = \<const0> ;
  assign kernel0_tdata[184] = \<const0> ;
  assign kernel0_tdata[183] = \<const0> ;
  assign kernel0_tdata[182] = \<const0> ;
  assign kernel0_tdata[181] = \<const0> ;
  assign kernel0_tdata[180] = \<const0> ;
  assign kernel0_tdata[179] = \<const0> ;
  assign kernel0_tdata[178] = \<const0> ;
  assign kernel0_tdata[177] = \<const0> ;
  assign kernel0_tdata[176] = \<const0> ;
  assign kernel0_tdata[175] = \<const0> ;
  assign kernel0_tdata[174] = \<const0> ;
  assign kernel0_tdata[173] = \<const0> ;
  assign kernel0_tdata[172] = \<const0> ;
  assign kernel0_tdata[171] = \<const0> ;
  assign kernel0_tdata[170] = \<const0> ;
  assign kernel0_tdata[169] = \<const0> ;
  assign kernel0_tdata[168] = \<const0> ;
  assign kernel0_tdata[167] = \<const0> ;
  assign kernel0_tdata[166] = \<const0> ;
  assign kernel0_tdata[165] = \<const0> ;
  assign kernel0_tdata[164] = \<const0> ;
  assign kernel0_tdata[163] = \<const0> ;
  assign kernel0_tdata[162] = \<const0> ;
  assign kernel0_tdata[161] = \<const0> ;
  assign kernel0_tdata[160] = \<const0> ;
  assign kernel0_tdata[159] = \<const0> ;
  assign kernel0_tdata[158] = \<const0> ;
  assign kernel0_tdata[157] = \<const0> ;
  assign kernel0_tdata[156] = \<const0> ;
  assign kernel0_tdata[155] = \<const0> ;
  assign kernel0_tdata[154] = \<const0> ;
  assign kernel0_tdata[153] = \<const0> ;
  assign kernel0_tdata[152] = \<const0> ;
  assign kernel0_tdata[151] = \<const0> ;
  assign kernel0_tdata[150] = \<const0> ;
  assign kernel0_tdata[149] = \<const0> ;
  assign kernel0_tdata[148] = \<const0> ;
  assign kernel0_tdata[147] = \<const0> ;
  assign kernel0_tdata[146] = \<const0> ;
  assign kernel0_tdata[145] = \<const0> ;
  assign kernel0_tdata[144] = \<const0> ;
  assign kernel0_tdata[143] = \<const0> ;
  assign kernel0_tdata[142] = \<const0> ;
  assign kernel0_tdata[141] = \<const0> ;
  assign kernel0_tdata[140] = \<const0> ;
  assign kernel0_tdata[139] = \<const0> ;
  assign kernel0_tdata[138] = \<const0> ;
  assign kernel0_tdata[137] = \<const0> ;
  assign kernel0_tdata[136] = \<const0> ;
  assign kernel0_tdata[135] = \<const0> ;
  assign kernel0_tdata[134] = \<const0> ;
  assign kernel0_tdata[133] = \<const0> ;
  assign kernel0_tdata[132] = \<const0> ;
  assign kernel0_tdata[131] = \<const0> ;
  assign kernel0_tdata[130] = \<const0> ;
  assign kernel0_tdata[129] = \<const0> ;
  assign kernel0_tdata[128] = \<const0> ;
  assign kernel0_tdata[127] = \<const0> ;
  assign kernel0_tdata[126] = \<const0> ;
  assign kernel0_tdata[125] = \<const0> ;
  assign kernel0_tdata[124] = \<const0> ;
  assign kernel0_tdata[123] = \<const0> ;
  assign kernel0_tdata[122] = \<const0> ;
  assign kernel0_tdata[121] = \<const0> ;
  assign kernel0_tdata[120] = \<const0> ;
  assign kernel0_tdata[119] = \<const0> ;
  assign kernel0_tdata[118] = \<const0> ;
  assign kernel0_tdata[117] = \<const0> ;
  assign kernel0_tdata[116] = \<const0> ;
  assign kernel0_tdata[115] = \<const0> ;
  assign kernel0_tdata[114] = \<const0> ;
  assign kernel0_tdata[113] = \<const0> ;
  assign kernel0_tdata[112] = \<const0> ;
  assign kernel0_tdata[111] = \<const0> ;
  assign kernel0_tdata[110] = \<const0> ;
  assign kernel0_tdata[109] = \<const0> ;
  assign kernel0_tdata[108] = \<const0> ;
  assign kernel0_tdata[107] = \<const0> ;
  assign kernel0_tdata[106] = \<const0> ;
  assign kernel0_tdata[105] = \<const0> ;
  assign kernel0_tdata[104] = \<const0> ;
  assign kernel0_tdata[103] = \<const0> ;
  assign kernel0_tdata[102] = \<const0> ;
  assign kernel0_tdata[101] = \<const0> ;
  assign kernel0_tdata[100] = \<const0> ;
  assign kernel0_tdata[99] = \<const0> ;
  assign kernel0_tdata[98] = \<const0> ;
  assign kernel0_tdata[97] = \<const0> ;
  assign kernel0_tdata[96] = \<const0> ;
  assign kernel0_tdata[95] = \<const0> ;
  assign kernel0_tdata[94] = \<const0> ;
  assign kernel0_tdata[93] = \<const0> ;
  assign kernel0_tdata[92] = \<const0> ;
  assign kernel0_tdata[91] = \<const0> ;
  assign kernel0_tdata[90] = \<const0> ;
  assign kernel0_tdata[89] = \<const0> ;
  assign kernel0_tdata[88] = \<const0> ;
  assign kernel0_tdata[87] = \<const0> ;
  assign kernel0_tdata[86] = \<const0> ;
  assign kernel0_tdata[85] = \<const0> ;
  assign kernel0_tdata[84] = \<const0> ;
  assign kernel0_tdata[83] = \<const0> ;
  assign kernel0_tdata[82] = \<const0> ;
  assign kernel0_tdata[81] = \<const0> ;
  assign kernel0_tdata[80] = \<const0> ;
  assign kernel0_tdata[79] = \<const0> ;
  assign kernel0_tdata[78] = \<const0> ;
  assign kernel0_tdata[77] = \<const0> ;
  assign kernel0_tdata[76] = \<const0> ;
  assign kernel0_tdata[75] = \<const0> ;
  assign kernel0_tdata[74] = \<const0> ;
  assign kernel0_tdata[73] = \<const0> ;
  assign kernel0_tdata[72] = \<const0> ;
  assign kernel0_tdata[71] = \<const0> ;
  assign kernel0_tdata[70] = \<const0> ;
  assign kernel0_tdata[69] = \<const0> ;
  assign kernel0_tdata[68] = \<const0> ;
  assign kernel0_tdata[67] = \<const0> ;
  assign kernel0_tdata[66] = \<const0> ;
  assign kernel0_tdata[65] = \<const0> ;
  assign kernel0_tdata[64] = \<const0> ;
  assign kernel0_tdata[63] = \<const0> ;
  assign kernel0_tdata[62] = \<const0> ;
  assign kernel0_tdata[61] = \<const0> ;
  assign kernel0_tdata[60] = \<const0> ;
  assign kernel0_tdata[59] = \<const0> ;
  assign kernel0_tdata[58] = \<const0> ;
  assign kernel0_tdata[57] = \<const0> ;
  assign kernel0_tdata[56] = \<const0> ;
  assign kernel0_tdata[55] = \<const0> ;
  assign kernel0_tdata[54] = \<const0> ;
  assign kernel0_tdata[53] = \<const0> ;
  assign kernel0_tdata[52] = \<const0> ;
  assign kernel0_tdata[51] = \<const0> ;
  assign kernel0_tdata[50] = \<const0> ;
  assign kernel0_tdata[49] = \<const0> ;
  assign kernel0_tdata[48] = \<const0> ;
  assign kernel0_tdata[47] = \<const0> ;
  assign kernel0_tdata[46] = \<const0> ;
  assign kernel0_tdata[45] = \<const0> ;
  assign kernel0_tdata[44] = \<const0> ;
  assign kernel0_tdata[43] = \<const0> ;
  assign kernel0_tdata[42] = \<const0> ;
  assign kernel0_tdata[41] = \<const0> ;
  assign kernel0_tdata[40] = \<const0> ;
  assign kernel0_tdata[39] = \<const0> ;
  assign kernel0_tdata[38] = \<const0> ;
  assign kernel0_tdata[37] = \<const0> ;
  assign kernel0_tdata[36] = \<const0> ;
  assign kernel0_tdata[35] = \<const0> ;
  assign kernel0_tdata[34] = \<const0> ;
  assign kernel0_tdata[33] = \<const0> ;
  assign kernel0_tdata[32] = \<const0> ;
  assign kernel0_tdata[31] = \<const0> ;
  assign kernel0_tdata[30] = \<const0> ;
  assign kernel0_tdata[29] = \<const0> ;
  assign kernel0_tdata[28] = \<const0> ;
  assign kernel0_tdata[27] = \<const0> ;
  assign kernel0_tdata[26] = \<const0> ;
  assign kernel0_tdata[25] = \<const0> ;
  assign kernel0_tdata[24] = \<const0> ;
  assign kernel0_tdata[23] = \<const0> ;
  assign kernel0_tdata[22] = \<const0> ;
  assign kernel0_tdata[21] = \<const0> ;
  assign kernel0_tdata[20] = \<const0> ;
  assign kernel0_tdata[19] = \<const0> ;
  assign kernel0_tdata[18] = \<const0> ;
  assign kernel0_tdata[17] = \<const0> ;
  assign kernel0_tdata[16] = \<const0> ;
  assign kernel0_tdata[15] = \<const0> ;
  assign kernel0_tdata[14] = \<const0> ;
  assign kernel0_tdata[13] = \<const0> ;
  assign kernel0_tdata[12] = \<const0> ;
  assign kernel0_tdata[11] = \<const0> ;
  assign kernel0_tdata[10] = \<const0> ;
  assign kernel0_tdata[9] = \<const0> ;
  assign kernel0_tdata[8] = \<const0> ;
  assign kernel0_tdata[7] = \<const0> ;
  assign kernel0_tdata[6] = \<const0> ;
  assign kernel0_tdata[5] = \<const0> ;
  assign kernel0_tdata[4] = \<const0> ;
  assign kernel0_tdata[3] = \<const0> ;
  assign kernel0_tdata[2] = \<const0> ;
  assign kernel0_tdata[1] = \<const0> ;
  assign kernel0_tdata[0] = \<const0> ;
  assign kernel0_tkeep[63] = \<const0> ;
  assign kernel0_tkeep[62] = \<const0> ;
  assign kernel0_tkeep[61] = \<const0> ;
  assign kernel0_tkeep[60] = \<const0> ;
  assign kernel0_tkeep[59] = \<const0> ;
  assign kernel0_tkeep[58] = \<const0> ;
  assign kernel0_tkeep[57] = \<const0> ;
  assign kernel0_tkeep[56] = \<const0> ;
  assign kernel0_tkeep[55] = \<const0> ;
  assign kernel0_tkeep[54] = \<const0> ;
  assign kernel0_tkeep[53] = \<const0> ;
  assign kernel0_tkeep[52] = \<const0> ;
  assign kernel0_tkeep[51] = \<const0> ;
  assign kernel0_tkeep[50] = \<const0> ;
  assign kernel0_tkeep[49] = \<const0> ;
  assign kernel0_tkeep[48] = \<const0> ;
  assign kernel0_tkeep[47] = \<const0> ;
  assign kernel0_tkeep[46] = \<const0> ;
  assign kernel0_tkeep[45] = \<const0> ;
  assign kernel0_tkeep[44] = \<const0> ;
  assign kernel0_tkeep[43] = \<const0> ;
  assign kernel0_tkeep[42] = \<const0> ;
  assign kernel0_tkeep[41] = \<const0> ;
  assign kernel0_tkeep[40] = \<const0> ;
  assign kernel0_tkeep[39] = \<const0> ;
  assign kernel0_tkeep[38] = \<const0> ;
  assign kernel0_tkeep[37] = \<const0> ;
  assign kernel0_tkeep[36] = \<const0> ;
  assign kernel0_tkeep[35] = \<const0> ;
  assign kernel0_tkeep[34] = \<const0> ;
  assign kernel0_tkeep[33] = \<const0> ;
  assign kernel0_tkeep[32] = \<const0> ;
  assign kernel0_tkeep[31] = \<const0> ;
  assign kernel0_tkeep[30] = \<const0> ;
  assign kernel0_tkeep[29] = \<const0> ;
  assign kernel0_tkeep[28] = \<const0> ;
  assign kernel0_tkeep[27] = \<const0> ;
  assign kernel0_tkeep[26] = \<const0> ;
  assign kernel0_tkeep[25] = \<const0> ;
  assign kernel0_tkeep[24] = \<const0> ;
  assign kernel0_tkeep[23] = \<const0> ;
  assign kernel0_tkeep[22] = \<const0> ;
  assign kernel0_tkeep[21] = \<const0> ;
  assign kernel0_tkeep[20] = \<const0> ;
  assign kernel0_tkeep[19] = \<const0> ;
  assign kernel0_tkeep[18] = \<const0> ;
  assign kernel0_tkeep[17] = \<const0> ;
  assign kernel0_tkeep[16] = \<const0> ;
  assign kernel0_tkeep[15] = \<const0> ;
  assign kernel0_tkeep[14] = \<const0> ;
  assign kernel0_tkeep[13] = \<const0> ;
  assign kernel0_tkeep[12] = \<const0> ;
  assign kernel0_tkeep[11] = \<const0> ;
  assign kernel0_tkeep[10] = \<const0> ;
  assign kernel0_tkeep[9] = \<const0> ;
  assign kernel0_tkeep[8] = \<const0> ;
  assign kernel0_tkeep[7] = \<const0> ;
  assign kernel0_tkeep[6] = \<const0> ;
  assign kernel0_tkeep[5] = \<const0> ;
  assign kernel0_tkeep[4] = \<const0> ;
  assign kernel0_tkeep[3] = \<const0> ;
  assign kernel0_tkeep[2] = \<const0> ;
  assign kernel0_tkeep[1] = \<const0> ;
  assign kernel0_tkeep[0] = \<const0> ;
  assign kernel0_tlast = \<const0> ;
  assign kernel0_tvalid = \<const0> ;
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
