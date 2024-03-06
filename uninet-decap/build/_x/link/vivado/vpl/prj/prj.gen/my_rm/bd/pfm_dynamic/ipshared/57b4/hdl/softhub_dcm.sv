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

typedef struct packed {
  logic [3:0]    mtype;
  logic          meop;
  logic          msop;
  logic [15:0]   mdata;
} ks_sched_msg_t;

typedef enum logic[3:0] {
  KS_SCHED_MSG_SRC_CRED             = 0,
  KS_SCHED_MSG_JREQ                 = 1,
  KS_SCHED_MSG_JRESP                = 2,
  KS_SCHED_MSG_DEST_CRED            = 3,
  KS_SCHED_MSG_JERR                 = 4,
  KS_SCHED_MSG_XON_XOFF             = 5,
  KS_SCHED_MSG_BARRIER              = 15
} ks_sched_msg_e;

module softhub_dcm #(
    parameter integer C_MSG_NUM_WORD = 2,
    parameter integer C_NUM_PORTS = 1,
    parameter integer C_FIFO_DEPTH = 32
) (
    input  logic                                       	clk,
    input  logic                                       	rst_n,
    // Slice DCM Message interface
    input  logic                            	        dcm_af,
    output logic                            	        dcm_vld,
    output logic                            	  [3:0] dcm_mtype,
    output logic                            	  	    dcm_meop,
    output logic                            	  	    dcm_msop,
    output logic               					 [15:0] dcm_mdata,
    // FIFO read credits
	input  logic				  				  [7:0] dcm_id [0:C_NUM_PORTS-1],
	input  logic			   [$clog2(C_FIFO_DEPTH):0] fifo_rd_credits [0:C_NUM_PORTS-1],
    input  logic                                       	fifo_rd_credits_vld [0:C_NUM_PORTS-1],
	// Credit message moderation
    input  logic                                  [5:0] dcm_mod
);

  	localparam integer C_MSG_WIDTH = $bits(ks_sched_msg_t);

	//2 words for DCM messages (id and num credits)
	enum integer {
		MSG_ID=0,
		MSG_CRDT=1
	} msg_words;

	genvar gi;

	//Destination credits and message signals
	logic 	  [$clog2(C_NUM_PORTS)-1:0] chan_ind=0;
	logic 	   [$clog2(C_FIFO_DEPTH):0] dest_credits [0:C_NUM_PORTS-1] = '{default:0};
	logic 	   [$clog2(C_FIFO_DEPTH):0] dest_credits_d [0:C_NUM_PORTS-1];
	logic 	   					  [5:0] dcm_mod_cnt = 0;
	ks_sched_msg_t 						msg = '0;
	ks_sched_msg_t				 		msg_d = '0;
	logic								msg_push;
	logic	 [$clog2(C_MSG_NUM_WORD):0] msg_word = '0;
	logic	 [$clog2(C_MSG_NUM_WORD):0] msg_word_d = '0;
	logic								drain_credits [0:C_NUM_PORTS-1];
	logic                               dcm_mod_rdy;

    assign dcm_mod_rdy = dcm_mod_cnt == dcm_mod;
	assign msg_push = ~dcm_af && dcm_mod_rdy && dest_credits[chan_ind] != 0;
	for(gi=0;gi<C_NUM_PORTS;gi=gi+1) begin
		assign drain_credits[gi] = msg_push && msg_word == MSG_CRDT && chan_ind==gi;
	end

	//Destination credits logic. Drain credits every credit message, increment by 1 every read
	always_ff @(posedge clk) begin
		if(!rst_n) dcm_mod_cnt <= '0;
		else if(msg_push && dcm_meop) dcm_mod_cnt <= '0;
		else if(!dcm_mod_rdy) dcm_mod_cnt <= dcm_mod_cnt+1;

		//Cycle through channel index if current channel is empty or was just drained
		if(!rst_n) chan_ind <= '0;
		else if(dest_credits[chan_ind] == 0 || drain_credits[chan_ind] == 1) chan_ind <= (chan_ind == C_NUM_PORTS-1) ? 0 : chan_ind+1;
	end

	for(gi=0;gi<C_NUM_PORTS;gi=gi+1) begin
		always_ff @(posedge clk) begin
            if(!rst_n) dest_credits[gi] <= '0;
            else dest_credits[gi] <= dest_credits_d[gi];
        end
	
		always_comb begin
			dest_credits_d[gi] = dest_credits[gi];
			if(drain_credits[gi]) dest_credits_d[gi] = '0;
			else if(fifo_rd_credits_vld[gi]) dest_credits_d[gi] = dest_credits[gi]+fifo_rd_credits[gi];
		end
	end

	//Message buffering, push new message when available, otherwise shift bits down by SERIAL_WIDTH
	always_ff @(posedge clk) begin
		//msg
		if(!rst_n) msg <= '0;
		else msg <= msg_d;

		//msg_word
		if(!rst_n) msg_word <= MSG_ID;
		else msg_word <= msg_word_d;
	end
	
	always_comb begin
		msg_d = msg;
		msg_word_d = msg_word;

		if(msg_push && msg_word == MSG_ID) msg_word_d = MSG_CRDT;
		else if(msg_push && msg_word == MSG_CRDT) msg_word_d = MSG_ID;

		if(msg_push && msg_word == MSG_ID) begin
			msg_d.mtype = KS_SCHED_MSG_DEST_CRED;
			msg_d.msop  = 1;
			msg_d.meop  = 0;
			msg_d.mdata = {8'b0, dcm_id[chan_ind]};
		end
		else if(msg_push && msg_word == MSG_CRDT) begin
			msg_d.mtype = KS_SCHED_MSG_DEST_CRED;
			msg_d.msop  = 0;
			msg_d.meop  = 1;
			msg_d.mdata = (fifo_rd_credits_vld[chan_ind]) ? dest_credits[chan_ind]+fifo_rd_credits[chan_ind] : dest_credits[chan_ind]; 
		end
	end

	assign dcm_vld = msg_push;
	assign dcm_mtype = msg_d.mtype;
	assign dcm_meop = msg_d.meop;
	assign dcm_msop = msg_d.msop;
	assign dcm_mdata = msg_d.mdata;

endmodule
