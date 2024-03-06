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

module countones_64b (
  input  logic [63:0]	data,
  output logic  [7:0]   count
);
  
  always_comb begin
    case (data)
      64'h0000_0000_0000_0000  : count = 8'd0; // ones 
      64'h0000_0000_0000_0001  : count = 8'd1; // ones 
      64'h0000_0000_0000_0003  : count = 8'd2; // ones 
      64'h0000_0000_0000_0007  : count = 8'd3; // ones 
      64'h0000_0000_0000_000F  : count = 8'd4; // ones 
      64'h0000_0000_0000_001F  : count = 8'd5; // ones 
      64'h0000_0000_0000_003F  : count = 8'd6; // ones 
      64'h0000_0000_0000_007F  : count = 8'd7; // ones 
      64'h0000_0000_0000_00FF  : count = 8'd8; // ones 

      64'h0000_0000_0000_01FF  : count = 8'd9; // ones 
      64'h0000_0000_0000_03FF  : count = 8'd10; // ones 
      64'h0000_0000_0000_07FF  : count = 8'd11; // ones 
      64'h0000_0000_0000_0FFF  : count = 8'd12; // ones 
      64'h0000_0000_0000_1FFF  : count = 8'd13; // ones 
      64'h0000_0000_0000_3FFF  : count = 8'd14; // ones 
      64'h0000_0000_0000_7FFF  : count = 8'd15; // ones 
      64'h0000_0000_0000_FFFF  : count = 8'd16; // ones 

      64'h0000_0000_0001_FFFF  : count = 8'd17; // ones 
      64'h0000_0000_0003_FFFF  : count = 8'd18; // ones 
      64'h0000_0000_0007_FFFF  : count = 8'd19; // ones 
      64'h0000_0000_000F_FFFF  : count = 8'd20; // ones 
      64'h0000_0000_001F_FFFF  : count = 8'd21; // ones 
      64'h0000_0000_003F_FFFF  : count = 8'd22; // ones 
      64'h0000_0000_007F_FFFF  : count = 8'd23; // ones 
      64'h0000_0000_00FF_FFFF  : count = 8'd24; // ones 

      64'h0000_0000_01FF_FFFF  : count = 8'd25; // ones 
      64'h0000_0000_03FF_FFFF  : count = 8'd26; // ones 
      64'h0000_0000_07FF_FFFF  : count = 8'd27; // ones 
      64'h0000_0000_0FFF_FFFF  : count = 8'd28; // ones 
      64'h0000_0000_1FFF_FFFF  : count = 8'd29; // ones 
      64'h0000_0000_3FFF_FFFF  : count = 8'd30; // ones 
      64'h0000_0000_7FFF_FFFF  : count = 8'd31; // ones 
      64'h0000_0000_FFFF_FFFF  : count = 8'd32; // ones 

      64'h0000_0001_FFFF_FFFF  : count = 8'd33; // ones 
      64'h0000_0003_FFFF_FFFF  : count = 8'd34; // ones 
      64'h0000_0007_FFFF_FFFF  : count = 8'd35; // ones 
      64'h0000_000F_FFFF_FFFF  : count = 8'd36; // ones 
      64'h0000_001F_FFFF_FFFF  : count = 8'd37; // ones 
      64'h0000_003F_FFFF_FFFF  : count = 8'd38; // ones 
      64'h0000_007F_FFFF_FFFF  : count = 8'd39; // ones 
      64'h0000_00FF_FFFF_FFFF  : count = 8'd40; // ones 

      64'h0000_01FF_FFFF_FFFF  : count = 8'd41; // ones 
      64'h0000_03FF_FFFF_FFFF  : count = 8'd42; // ones 
      64'h0000_07FF_FFFF_FFFF  : count = 8'd43; // ones 
      64'h0000_0FFF_FFFF_FFFF  : count = 8'd44; // ones 
      64'h0000_1FFF_FFFF_FFFF  : count = 8'd45; // ones 
      64'h0000_3FFF_FFFF_FFFF  : count = 8'd46; // ones 
      64'h0000_7FFF_FFFF_FFFF  : count = 8'd47; // ones 
      64'h0000_FFFF_FFFF_FFFF  : count = 8'd48; // ones 
      
      64'h0001_FFFF_FFFF_FFFF  : count = 8'd49; // ones 
      64'h0003_FFFF_FFFF_FFFF  : count = 8'd50; // ones 
      64'h0007_FFFF_FFFF_FFFF  : count = 8'd51; // ones 
      64'h000F_FFFF_FFFF_FFFF  : count = 8'd52; // ones 
      64'h001F_FFFF_FFFF_FFFF  : count = 8'd53; // ones 
      64'h003F_FFFF_FFFF_FFFF  : count = 8'd54; // ones 
      64'h007F_FFFF_FFFF_FFFF  : count = 8'd55;  // ones 
      64'h00FF_FFFF_FFFF_FFFF  : count = 8'd56;  // ones 

      64'h01FF_FFFF_FFFF_FFFF  : count = 8'd57;  // ones 
      64'h03FF_FFFF_FFFF_FFFF  : count = 8'd58;  // ones 
      64'h07FF_FFFF_FFFF_FFFF  : count = 8'd59;  // ones 
      64'h0FFF_FFFF_FFFF_FFFF  : count = 8'd60;  // ones 
      64'h1FFF_FFFF_FFFF_FFFF  : count = 8'd61;  // ones 
      64'h3FFF_FFFF_FFFF_FFFF  : count = 8'd62;  // ones 
      64'h7FFF_FFFF_FFFF_FFFF  : count = 8'd63;  // ones 
      64'hFFFF_FFFF_FFFF_FFFF  : count = 8'd64;  // ones 
      
      default : count = 8'b1000_0000; //Error condition!
      //count[7] only set when error, allows 1 bit for compare
    endcase 
  end  
  
endmodule



