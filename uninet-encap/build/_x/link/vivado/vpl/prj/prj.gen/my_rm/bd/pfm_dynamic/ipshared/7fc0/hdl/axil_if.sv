// (c) Copyright 2018 - 2021 Xilinx, Inc. All rights reserved. {{{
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

`ifndef __AXIL_IF__
`define __AXIL_IF__

interface axil_if #
(
 parameter C_DATA_WIDTH = 32,
 parameter C_ADDR_WIDTH = 32
 )
(
 input logic aresetn,
 input logic clk
);

//////////////////////////////////////////////////
//-- AXI Master Write Address Channel
logic [C_ADDR_WIDTH-1:0]      awaddr;
logic [2:0]                   awprot;
logic                         awvalid;
logic                         awready;
//-- AXI Master Write Data Channel
logic [C_DATA_WIDTH-1:0]      wdata;
logic [(C_DATA_WIDTH/8)-1:0]  wstrb;
logic                         wvalid;
logic                         wready;
//-- AXI Master Write Response Channel
logic                         bvalid;
logic                         bready;
//-- AXI Master Read Address Channel
logic [C_ADDR_WIDTH-1:0]      araddr;
logic [2:0]                   arprot;
logic                         arvalid;
logic                         arready;
//-- AXI Master Read Data Channel
logic [C_DATA_WIDTH-1:0]      rdata;
logic [1:0]                   rresp;
logic                         rvalid;
logic                         rready;
logic [1:0]                   bresp;

modport mst
(
 input  aresetn,
 input  clk,
 output awaddr,
 output awprot,
 output awvalid,
 input  awready,
 output wdata,
 output wstrb,
 output wvalid,
 input  wready,
 input  bvalid,
 input  bresp,
 output bready,
 output araddr,
 output arprot,
 output arvalid,
 input  arready,
 input  rdata,
 input  rresp,
 input  rvalid,
 output rready
 );

modport slv
(
 input  aresetn,
 input  clk,
 input  awaddr,
 input  awprot,
 input  awvalid,
 output awready,
 input  wdata,
 input  wstrb,
 input  wvalid,
 output wready,
 output bvalid,
 output bresp,
 input  bready,
 input  araddr,
 input  arprot,
 input  arvalid,
 output arready,
 output rdata,
 output rresp,
 output rvalid,
 input  rready
 );

modport mon
(
 input aresetn,
 input clk,
 input awaddr,
 input awprot,
 input awvalid,
 input awready,
 input wdata,
 input wstrb,
 input wvalid,
 input wready,
 input bvalid,
 input bresp,
 input bready,
 input araddr,
 input arprot,
 input arvalid,
 input arready,
 input rdata,
 input rresp,
 input rvalid,
 input rready
 );

endinterface

`endif
