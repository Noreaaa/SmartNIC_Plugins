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

module cdc_auto_handshake #(
	parameter integer C_DEST_SYNC_FF = 2,
	parameter integer C_SRC_SYNC_FF = 2,
	parameter integer C_WIDTH = 32
) (
	//Src side signals, output whenever input is sampled
	input  logic						src_clk,
	input  logic 		  [C_WIDTH-1:0] src_in,
	output logic						src_sampled,
	//dest signals
	input  logic						dest_clk,
	output logic		  [C_WIDTH-1:0] dest_out,
	output logic						dest_vld
);
	logic [C_WIDTH-1:0] src_in_sampled=0;
	logic 				src_rcv;
	logic 				src_rcv_r=0;
	logic 				src_send=0;
	logic 				src_rcv_fe;
	logic 				src_rcv_re;

	//Sample input everytime the destination has received the data
	//Output a signal to indicate parent module whenever the input is sampled
	assign src_rcv_fe = src_rcv==0 && src_rcv_r==1;
	assign src_rcv_re = src_rcv==1 && src_rcv_r==0;
	assign src_sampled = (src_rcv==0 && src_send==0) || src_rcv_fe;
	always_ff @(posedge src_clk) begin
		if(src_rcv_re) src_send <= 0;
		else if(src_sampled) src_send <= 1;

		if(src_sampled) src_in_sampled <= src_in;
		
		src_rcv_r <= src_rcv;
	end

	// xpm_cdc_handshake: Bus Synchronizer with Full Handshake
	// Xilinx Parameterized Macro, version 2019.2
	xpm_cdc_handshake #(
	 .DEST_EXT_HSK(0), // DECIMAL; 0=internal handshake, 1=external handshake
	 .DEST_SYNC_FF(C_DEST_SYNC_FF), // DECIMAL; range: 2-10
	 .INIT_SYNC_FF(1), // DECIMAL; 0=disable simulation init values, 1=enable simulation init values
	 .SIM_ASSERT_CHK(0), // DECIMAL; 0=disable simulation messages, 1=enable simulation messages
	 .SRC_SYNC_FF(C_SRC_SYNC_FF), // DECIMAL; range: 2-10
	 .WIDTH(C_WIDTH) // DECIMAL; range: 1-1024
	)
	xpm_cdc_handshake_inst (
	 .dest_out(dest_out), // WIDTH-bit output: Input bus (src_in) synchronized to destination clock domain.
	 // This output is registered.
	 .dest_req(dest_vld), // 1-bit output: Assertion of this signal indicates that new dest_out data has been
	 // received and is ready to be used or captured by the destination logic. When
	 // DEST_EXT_HSK = 1, this signal will deassert once the source handshake
	 // acknowledges that the destination clock domain has received the transferred data.
	 // When DEST_EXT_HSK = 0, this signal asserts for one clock period when dest_out bus
	 // is valid. This output is registered.
	 .src_rcv(src_rcv), // 1-bit output: Acknowledgement from destination logic that src_in has been
	 // received. This signal will be deasserted once destination handshake has fully
	 // completed, thus completing a full data transfer. This output is registered.
	 .dest_ack(), // 1-bit input: optional; required when DEST_EXT_HSK = 1
	 .dest_clk(dest_clk), // 1-bit input: Destination clock.
	 .src_clk(src_clk), // 1-bit input: Source clock.
	 .src_in(src_in_sampled), // WIDTH-bit input: Input bus that will be synchronized to the destination clock
	 // domain.
	 .src_send(src_send) // 1-bit input: Assertion of this signal allows the src_in bus to be synchronized to
	 // the destination clock domain. This signal should only be asserted when src_rcv is
	 // deasserted, indicating that the previous data transfer is complete. This signal
	 // should only be deasserted once src_rcv is asserted, acknowledging that the src_in
	 // has been received by the destination logic.
	);
	// End of xpm_cdc_handshake_inst instantiation
	// xpm_cdc_handshake: Bus Synchronizer with Full Handshake
	// Xilinx Parameterized Macro, version 2019.2

endmodule
