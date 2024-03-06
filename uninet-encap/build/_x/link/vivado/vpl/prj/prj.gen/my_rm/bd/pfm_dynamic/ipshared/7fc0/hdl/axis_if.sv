// (c) Copyright 2019 - 2021 Xilinx, Inc. All rights reserved. {{{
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

`ifndef __AXIS_IF__
`define __AXIS_IF__

interface axis_if #(
   parameter C_DATA_WIDTH               = 512,
   parameter C_USER_WIDTH               = 1
)
(
   input logic resetn,
   input logic clk
);

   // AXI-Streaming Interface signals
   logic                          tvalid;
   logic                          tready;
   // First Byte is in bits 7:0, second Byte is in bits 15:7, etc.
   logic      [C_DATA_WIDTH-1:0]  tdata;                
   // Byte enable, only valid on tlast
   logic  [(C_DATA_WIDTH/8)-1:0]  tkeep;                
   logic  [C_USER_WIDTH-1:0]  tuser;                
   logic                          tlast;

   modport mst (
      input  resetn,
      input  clk,
      output tvalid,
      input  tready,
      output tdata,
      output tkeep,
      output tuser,
      output tlast
   );

   modport slv  (
      input  resetn,
      input  clk,
      input  tvalid,
      output tready,
      input  tdata,
      input  tkeep,
      input  tuser,
      input  tlast
   );

   modport mon(
      input  resetn,
      input  clk,
      input  tdata,
      input  tready,
      input  tvalid,
      input  tkeep,
      input  tuser,
      input  tlast
   );

endinterface

`endif
