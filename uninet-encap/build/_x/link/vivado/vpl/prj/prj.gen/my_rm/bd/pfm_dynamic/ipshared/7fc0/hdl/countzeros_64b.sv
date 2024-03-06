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

module countzeros_64b (
  input  logic [63:0]	data,
  output logic  [6:0]   count
);
  
  always_comb begin
    case (data)
      64'h0000_0000_0000_0000  : count = 7'd64; // empty bytes
      64'h0000_0000_0000_0001  : count = 7'd63; // empty bytes
      64'h0000_0000_0000_0003  : count = 7'd62; // empty bytes
      64'h0000_0000_0000_0007  : count = 7'd61; // empty bytes
      64'h0000_0000_0000_000F  : count = 7'd60; // empty bytes
      64'h0000_0000_0000_001F  : count = 7'd59; // empty bytes
      64'h0000_0000_0000_003F  : count = 7'd58; // empty bytes
      64'h0000_0000_0000_007F  : count = 7'd57; // empty bytes
      64'h0000_0000_0000_00FF  : count = 7'd56; // empty bytes

      64'h0000_0000_0000_01FF  : count = 7'd55; // empty bytes
      64'h0000_0000_0000_03FF  : count = 7'd54; // empty bytes
      64'h0000_0000_0000_07FF  : count = 7'd53; // empty bytes
      64'h0000_0000_0000_0FFF  : count = 7'd52; // empty bytes
      64'h0000_0000_0000_1FFF  : count = 7'd51; // empty bytes
      64'h0000_0000_0000_3FFF  : count = 7'd50; // empty bytes
      64'h0000_0000_0000_7FFF  : count = 7'd49; // empty bytes
      64'h0000_0000_0000_FFFF  : count = 7'd48; // empty bytes

      64'h0000_0000_0001_FFFF  : count = 7'd47; // empty bytes
      64'h0000_0000_0003_FFFF  : count = 7'd46; // empty bytes
      64'h0000_0000_0007_FFFF  : count = 7'd45; // empty bytes
      64'h0000_0000_000F_FFFF  : count = 7'd44; // empty bytes
      64'h0000_0000_001F_FFFF  : count = 7'd43; // empty bytes
      64'h0000_0000_003F_FFFF  : count = 7'd42; // empty bytes
      64'h0000_0000_007F_FFFF  : count = 7'd41; // empty bytes
      64'h0000_0000_00FF_FFFF  : count = 7'd40; // empty bytes

      64'h0000_0000_01FF_FFFF  : count = 7'd39; // empty bytes
      64'h0000_0000_03FF_FFFF  : count = 7'd38; // empty bytes
      64'h0000_0000_07FF_FFFF  : count = 7'd37; // empty bytes
      64'h0000_0000_0FFF_FFFF  : count = 7'd36; // empty bytes
      64'h0000_0000_1FFF_FFFF  : count = 7'd35; // empty bytes
      64'h0000_0000_3FFF_FFFF  : count = 7'd34; // empty bytes
      64'h0000_0000_7FFF_FFFF  : count = 7'd33; // empty bytes
      64'h0000_0000_FFFF_FFFF  : count = 7'd32; // empty bytes

      64'h0000_0001_FFFF_FFFF  : count = 7'd31; // empty bytes
      64'h0000_0003_FFFF_FFFF  : count = 7'd30; // empty bytes
      64'h0000_0007_FFFF_FFFF  : count = 7'd29; // empty bytes
      64'h0000_000F_FFFF_FFFF  : count = 7'd28; // empty bytes
      64'h0000_001F_FFFF_FFFF  : count = 7'd27; // empty bytes
      64'h0000_003F_FFFF_FFFF  : count = 7'd26; // empty bytes
      64'h0000_007F_FFFF_FFFF  : count = 7'd25; // empty bytes
      64'h0000_00FF_FFFF_FFFF  : count = 7'd24; // empty bytes

      64'h0000_01FF_FFFF_FFFF  : count = 7'd23; // empty bytes
      64'h0000_03FF_FFFF_FFFF  : count = 7'd22; // empty bytes
      64'h0000_07FF_FFFF_FFFF  : count = 7'd21; // empty bytes
      64'h0000_0FFF_FFFF_FFFF  : count = 7'd20; // empty bytes
      64'h0000_1FFF_FFFF_FFFF  : count = 7'd19; // empty bytes
      64'h0000_3FFF_FFFF_FFFF  : count = 7'd18; // empty bytes
      64'h0000_7FFF_FFFF_FFFF  : count = 7'd17; // empty bytes
      64'h0000_FFFF_FFFF_FFFF  : count = 7'd16; // empty bytes
      
      64'h0001_FFFF_FFFF_FFFF  : count = 7'd15; // empty bytes
      64'h0003_FFFF_FFFF_FFFF  : count = 7'd14; // empty bytes
      64'h0007_FFFF_FFFF_FFFF  : count = 7'd13; // empty bytes
      64'h000F_FFFF_FFFF_FFFF  : count = 7'd12; // empty bytes
      64'h001F_FFFF_FFFF_FFFF  : count = 7'd11; // empty bytes
      64'h003F_FFFF_FFFF_FFFF  : count = 7'd10; // empty bytes
      64'h007F_FFFF_FFFF_FFFF  : count = 7'd9;  // empty bytes
      64'h00FF_FFFF_FFFF_FFFF  : count = 7'd8;  // empty bytes

      64'h01FF_FFFF_FFFF_FFFF  : count = 7'd7;  // empty bytes
      64'h03FF_FFFF_FFFF_FFFF  : count = 7'd6;  // empty bytes
      64'h07FF_FFFF_FFFF_FFFF  : count = 7'd5;  // empty bytes
      64'h0FFF_FFFF_FFFF_FFFF  : count = 7'd4;  // empty bytes
      64'h1FFF_FFFF_FFFF_FFFF  : count = 7'd3;  // empty bytes
      64'h3FFF_FFFF_FFFF_FFFF  : count = 7'd2;  // empty bytes
      64'h7FFF_FFFF_FFFF_FFFF  : count = 7'd1;  // empty bytes
      64'hFFFF_FFFF_FFFF_FFFF  : count = 7'd0;  // empty bytes
      
      default : count = 7'd0;   
    endcase 
  end  
  
endmodule



