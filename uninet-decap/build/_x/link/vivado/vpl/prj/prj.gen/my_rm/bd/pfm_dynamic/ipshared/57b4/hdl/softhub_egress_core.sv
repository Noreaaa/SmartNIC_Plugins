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
  logic [145:0]   np_metadata;
  logic [29:0]    np_rx_timestamp;
  logic [1:0]     np_l2_status;
  logic           np_has_fcs;
  logic           np_extended_meta;
  logic [5:0]     np_type;
  logic [13:0]    ch_length;
  logic [6:0]     ch_route_rsvd;
  logic           ch_route_rdp_out_host;
  logic           ch_route_rdp_out_subslice;
  logic           ch_route_rdp_out_net;
  logic           ch_route_rdp_d_pl;
  logic           ch_route_rdp_c_pl;
  logic           ch_route_rdp_b_pl;
  logic           ch_route_rdp_a_pl;
  logic           ch_route_rdp_a;
  logic           ch_route_rdp_in_subslice;
  logic           ch_route_rdp_in_net;
  logic [5:0]     ch_vc;
  logic           ch_is_net_packet;
} ks_ef100_net_cap_normal_metadata_t;

module softhub_egress_core #(
    parameter integer C_EN = 1,
    parameter integer C_REG_IO = 1,
    parameter integer C_MSG_NUM_WORD = 2,
    parameter integer C_NUM_PORTS = 1,
    parameter integer C_NUM_CHAN_PER_PORT = 1, //Only support single channel for now
    parameter integer C_FIFO_DEPTH = 32,
    parameter integer C_AXIL_ADDR_W = 12,
    parameter integer C_AXIL_DATA_W = 32,
    parameter integer C_KERNEL_DATA_W = 512,
    parameter integer C_SLICE_DATA_W = 512,
    parameter integer C_CREDIT_UNITS = 512,
    parameter integer C_NUM_PIPELINE = 3
) (
    input  logic                                    clk_plugin,
    input  logic                                    rst_plugin_n,
    input  logic                                    clk_slice,
    input  logic                                    rst_slice_n,
    // AXIL CSR interface
    input  logic                                    axil_aclk,
    input  logic                                    axil_aresetn,
    input  logic                [C_AXIL_ADDR_W-1:0] axil_awaddr,
    input  logic                              [2:0] axil_awprot,
    input  logic                                    axil_awvalid,
    output logic                                    axil_awready,
    input  logic                [C_AXIL_DATA_W-1:0] axil_wdata,
    input  logic            [(C_AXIL_DATA_W/8)-1:0] axil_wstrb,
    input  logic                                    axil_wvalid,
    output logic                                    axil_wready,
    output logic                              [1:0] axil_bresp,
    output logic                                    axil_bvalid,
    input  logic                                    axil_bready,
    input  logic                [C_AXIL_ADDR_W-1:0] axil_araddr,
    input  logic                              [2:0] axil_arprot,
    input  logic                                    axil_arvalid,
    output logic                                    axil_arready,
    output logic                [C_AXIL_DATA_W-1:0] axil_rdata,
    output logic                              [1:0] axil_rresp,
    output logic                                    axil_rvalid,
    input  logic                                    axil_rready,
    // Slice data interface
    output logic                    [C_NUM_PORTS-1:0] icsb_af,
    input  logic                                    icsb_vld,
    input  logic            [$clog2(C_NUM_PORTS)-1:0] icsb_chan,
    input  logic                              [1:0] icsb_err,
    input  logic       [$clog2(C_SLICE_DATA_W/8)-1:0] icsb_eop_mty,
    input  logic                                    icsb_eop,
    input  logic                                    icsb_sop,
    input  logic               [C_SLICE_DATA_W-1:0] icsb_data,
    // Slice DCM Message interface
    input  logic                                    dcm_af,
    output logic                                    dcm_vld,
    output logic                              [3:0] dcm_mtype,
    output logic                                    dcm_meop,
    output logic                                    dcm_msop,
    output logic                             [15:0] dcm_mdata,
    // Kernel Bus interface
    input  logic                                    kernel0_tready,
    output logic                                    kernel0_tvalid,
    output logic              [C_KERNEL_DATA_W-1:0] kernel0_tdata,
    output logic            [C_KERNEL_DATA_W/8-1:0] kernel0_tkeep,
    output logic                                    kernel0_tlast,
    input  logic                                    kernel1_tready,
    output logic                                    kernel1_tvalid,
    output logic              [C_KERNEL_DATA_W-1:0] kernel1_tdata,
    output logic            [C_KERNEL_DATA_W/8-1:0] kernel1_tkeep,
    output logic                                    kernel1_tlast,
    input  logic                                    kernel2_tready,
    output logic                                    kernel2_tvalid,
    output logic              [C_KERNEL_DATA_W-1:0] kernel2_tdata,
    output logic            [C_KERNEL_DATA_W/8-1:0] kernel2_tkeep,
    output logic                                    kernel2_tlast,
    input  logic                                    kernel3_tready,
    output logic                                    kernel3_tvalid,
    output logic              [C_KERNEL_DATA_W-1:0] kernel3_tdata,
    output logic            [C_KERNEL_DATA_W/8-1:0] kernel3_tkeep,
    output logic                                    kernel3_tlast,
    input  logic                                    kernel4_tready,
    output logic                                    kernel4_tvalid,
    output logic              [C_KERNEL_DATA_W-1:0] kernel4_tdata,
    output logic            [C_KERNEL_DATA_W/8-1:0] kernel4_tkeep,
    output logic                                    kernel4_tlast,
    input  logic                                    kernel5_tready,
    output logic                                    kernel5_tvalid,
    output logic              [C_KERNEL_DATA_W-1:0] kernel5_tdata,
    output logic            [C_KERNEL_DATA_W/8-1:0] kernel5_tkeep,
    output logic                                    kernel5_tlast,
    input  logic                                    kernel6_tready,
    output logic                                    kernel6_tvalid,
    output logic              [C_KERNEL_DATA_W-1:0] kernel6_tdata,
    output logic            [C_KERNEL_DATA_W/8-1:0] kernel6_tkeep,
    output logic                                    kernel6_tlast,
    input  logic                                    kernel7_tready,
    output logic                                    kernel7_tvalid,
    output logic              [C_KERNEL_DATA_W-1:0] kernel7_tdata,
    output logic            [C_KERNEL_DATA_W/8-1:0] kernel7_tkeep,
    output logic                                    kernel7_tlast
);

generate 
if (C_EN != 0) begin : g_en
	//Max number of ports is 8
	localparam integer C_MAX_NUM_PORTS = 8;
	//Psuedo header sizes
	localparam integer LP_PSEUDO_HDR_SIZE = $bits(ks_ef100_net_cap_normal_metadata_t);
  	localparam integer LP_NON_PH_DATA_SIZE = C_SLICE_DATA_W - LP_PSEUDO_HDR_SIZE;
	//Barrier packet range
	localparam integer C_BAR_PKT_RNG = (C_NUM_PORTS == 1) ? 6 : 5+$clog2(C_NUM_PORTS);
    //ICSB bus is converted to using AXIS tkeep which is larger than mty from icsb
    localparam integer C_AXIS_TKEEP_W = C_SLICE_DATA_W/8;
	//When credits is 2x the slice data width we need to double the depth of the FIFO
    localparam integer C_REAL_FIFO_DEPTH = (C_SLICE_DATA_W == C_CREDIT_UNITS) ? C_FIFO_DEPTH : C_FIFO_DEPTH*2; 
	//AXIL Registers
	localparam integer C_DEST_CREDIT_MOD_REG = 12'h000;
	localparam integer C_BARRIER_PKT_EN_REG  = 12'h004;
	localparam integer C_BARRIER_PKT_VLD_REG = 12'h008;
	localparam integer C_PKT_VC_ERR_REG      = 12'h00C;
	localparam integer C_DEST_CREDIT_ID_REG  = 12'h020; //8 Registers
	localparam integer C_CHAN_ID_REG  		 = 12'h040; //8 Registers
	localparam integer C_RDY_LOW_CNTR_REG    = 12'h060; //8 Registers
	localparam integer C_BARRIER_PKT_REG  	 = 12'h200; //8 Registers * 64B (512B total)


    //ICSB psuedoheader and data 
  	ks_ef100_net_cap_normal_metadata_t 		  di_data_ph;
  	logic 			[LP_NON_PH_DATA_SIZE-1:0] di_data_pkt;

  	// softhub sss wires
  	logic                					icsb_af_i;
  	logic                					dcm_vld_i;
  	logic							  [3:0] dcm_mtype_i;
  	logic                					dcm_meop_i;
  	logic                					dcm_msop_i;
  	logic							 [15:0] dcm_mdata_i;

  	logic                              		icsb_vld_i;
  	logic         [$clog2(C_NUM_PORTS)-1:0]	icsb_chan_i;
  	logic							  [1:0] icsb_err_i;
  	logic	 [$clog2(C_SLICE_DATA_W/8)-1:0] icsb_eop_mty_i;
  	logic	         [C_SLICE_DATA_W/8-1:0] icsb_tkeep_i;
  	logic                              		icsb_eop_i;
  	logic                              		icsb_sop_i;
  	logic			   [C_SLICE_DATA_W-1:0] icsb_data_i;
  	logic                              		dcm_af_i;

    //AXIL Reg Interface
    logic		                            reg_rd_vld;
    logic		        [C_AXIL_ADDR_W-1:0] reg_rd_adr;
    logic		                            reg_rd_done;
    logic		                      [1:0] reg_rd_rsp;
    logic		        [C_AXIL_DATA_W-1:0] reg_rd_dat;

    logic		                            reg_wr_vld;
    logic		        [C_AXIL_ADDR_W-1:0] reg_wr_adr;
    logic		    [(C_AXIL_DATA_W/8)-1:0] reg_wr_be;
    logic		        [C_AXIL_DATA_W-1:0] reg_wr_dat;
    logic		                            reg_wr_done;
    logic		                      [1:0] reg_wr_rsp;

	//DCM mod register
	logic					   		  [5:0] dcm_mod=6'd30;
	//DCM ID register
	logic					   		  [7:0] dcm_id [0:C_NUM_PORTS-1] = '{default:0};
	//Chan id register (6 bits vc_ch)
	logic							  [5:0] fifo_chan_id [0:C_NUM_PORTS-1] = '{default:0};
	//Barrier pkt register (Up to 8 registers of 16 32b words)
	logic				  [C_NUM_PORTS-1:0] barrier_pkt_en = 0;
	logic				  [C_NUM_PORTS-1:0] barrier_pkt_vld;
	logic				  [C_NUM_PORTS-1:0] barrier_pkt_en_sync;
	logic				  [C_NUM_PORTS-1:0] barrier_pkt_vld_sync = 0;
	logic	  [C_NUM_PORTS-1:0][15:0][31:0] barrier_pkt;
	//Number of dropped pkts due to unrecognized vc_ch bits
	logic				  			 [31:0] pkts_dropped=0;

	//Kernel Signal Array
	logic 			  [C_KERNEL_DATA_W-1:0] kernel_tdata [0:C_MAX_NUM_PORTS-1];
	logic 									kernel_tvalid [0:C_MAX_NUM_PORTS-1];
	logic 									kernel_tready [0:C_MAX_NUM_PORTS-1];
	logic 			[C_KERNEL_DATA_W/8-1:0] kernel_tkeep [0:C_MAX_NUM_PORTS-1];
	logic 									kernel_tlast [0:C_MAX_NUM_PORTS-1];

    //Fifo write
    logic      		[$clog2(C_NUM_PORTS):0] fifo_wr_id [0:C_NUM_PORTS-1];
    logic      		                      	fifo_wr [0:C_NUM_PORTS-1];
    logic      		                      	fifo_wr_error [0:C_NUM_PORTS-1];
    //Fifo read
    logic                            		fifo_rd [0:C_NUM_PORTS-1];
    logic                            		fifo_rd_eop [0:C_NUM_PORTS-1];
    logic                            		fifo_rd_cnt [0:C_NUM_PORTS-1];
    logic                            		dcm_credit [0:C_NUM_PORTS-1];
	logic 							 		fifo_rd_credits_sampled [0:C_NUM_PORTS-1];
	logic 							 		fifo_rd_credits_vld [0:C_NUM_PORTS-1];
    logic     [$clog2(C_REAL_FIFO_DEPTH):0] fifo_rd_credits [0:C_NUM_PORTS-1] = '{default:0};
    logic     [$clog2(C_REAL_FIFO_DEPTH):0] fifo_rd_credits_sync [0:C_NUM_PORTS-1];

    //Fifo datawidth converter signals
    logic 		                           	kernel_dw_ind [0:C_NUM_PORTS-1];
    logic 		                           	kernel_dw_ind_d [0:C_NUM_PORTS-1];
    logic 	  	      [C_KERNEL_DATA_W-1:0] kernel_dwlow_data [0:C_NUM_PORTS-1];
    logic 	  	 [(C_KERNEL_DATA_W/8)-1:0]  kernel_dwlow_keep [0:C_NUM_PORTS-1];
    logic 	  	                            kernel_dwlow_valid [0:C_NUM_PORTS-1];
    logic 	  	                            kernel_dwlow_last [0:C_NUM_PORTS-1];
    logic 	  	      [C_KERNEL_DATA_W-1:0] kernel_dwhigh_data [0:C_NUM_PORTS-1];
    logic 	  	 [(C_KERNEL_DATA_W/8)-1:0]  kernel_dwhigh_keep [0:C_NUM_PORTS-1];
    logic 	  	                            kernel_dwhigh_valid [0:C_NUM_PORTS-1];
    logic 	  	                            kernel_dwhigh_last [0:C_NUM_PORTS-1];

	//Slice/Plugin FIFO signals
	logic				  [C_NUM_PORTS-1:0] slice_fifo_vld;
	logic				  [C_NUM_PORTS-1:0] slice_fifo_af;
	logic							 [31:0] slice_fifo_af_cntr [0:C_NUM_PORTS-1];
	logic							  [5:0] icsb_chan_reg = 0;
	logic							  [5:0] icsb_chan_latch;
	logic				  [C_NUM_PORTS-1:0] plugin_axis_sop;


    // --------------------------------------------------------------------------
    // Register SSS IO {{{
    // --------------------------------------------------------------------------
	 if(C_REG_IO != 0) begin
  		logic                 					icsb_af_r;
  		logic                 					dcm_vld_r;
  		logic 							  [3:0] dcm_mtype_r;
  		logic                 					dcm_meop_r;
  		logic                 					dcm_msop_r;
  		logic 							 [15:0] dcm_mdata_r;

  		logic                               	icsb_vld_r;
  		logic                               	icsb_chan_r;
  		logic 							  [1:0] icsb_err_r;
  		logic 	   [$clog2(C_SLICE_DATA_W/8)-1:0] icsb_eop_mty_r;
  		logic                               	icsb_eop_r;
  		logic                               	icsb_sop_r;
  		logic 			   [C_SLICE_DATA_W-1:0] icsb_data_r;
  		logic                               	dcm_af_r;

		always_ff @(posedge clk_slice) begin
  			icsb_af_r   <=  icsb_af_i;
  			dcm_vld_r   <=  dcm_vld_i;
  			dcm_mtype_r <=  dcm_mtype_i;
  			dcm_meop_r  <=  dcm_meop_i;
  			dcm_msop_r  <=  dcm_msop_i;
  			dcm_mdata_r <=  dcm_mdata_i;

  			icsb_vld_r     <= icsb_vld    ;
  			icsb_chan_r    <= icsb_chan   ;
  			icsb_err_r     <= icsb_err    ;
  			icsb_eop_mty_r <= icsb_eop_mty;
  			icsb_eop_r     <= icsb_eop    ;
  			icsb_sop_r     <= icsb_sop    ;
  			icsb_data_r    <= icsb_data   ;
  			dcm_af_r 	   <= dcm_af      ;
		end
  		assign icsb_af   =  icsb_af_r;
  		assign dcm_vld   =  dcm_vld_r;
  		assign dcm_mtype =  dcm_mtype_r;
  		assign dcm_meop  =  dcm_meop_r;
  		assign dcm_msop  =  dcm_msop_r;
  		assign dcm_mdata =  dcm_mdata_r;

  		assign icsb_vld_i     = icsb_vld_r    ;
  		assign icsb_chan_i    = icsb_chan_r   ;
  		assign icsb_err_i     = icsb_err_r    ;
  		assign icsb_eop_mty_i = icsb_eop_mty_r;
  		assign icsb_eop_i     = icsb_eop_r    ;
  		assign icsb_sop_i     = icsb_sop_r    ;
  		assign icsb_data_i    = icsb_data_r   ;
  		assign dcm_af_i 	  = dcm_af_r      ;
	end else begin
  		assign icsb_af   =  icsb_af_i;
  		assign dcm_vld   =  dcm_vld_i;
  		assign dcm_mtype =  dcm_mtype_i;
  		assign dcm_meop  =  dcm_meop_i;
  		assign dcm_msop  =  dcm_msop_i;
  		assign dcm_mdata =  dcm_mdata_i;

  		assign icsb_vld_i     = icsb_vld    ;
  		assign icsb_chan_i    = icsb_chan   ;
  		assign icsb_err_i     = icsb_err    ;
  		assign icsb_eop_mty_i = icsb_eop_mty;
  		assign icsb_eop_i     = icsb_eop    ;
  		assign icsb_sop_i     = icsb_sop    ;
  		assign icsb_data_i    = icsb_data   ;
  		assign dcm_af_i 	  = dcm_af      ;
	end
    // Register SSS IO  }}}
    // --------------------------------------------------------------------------

    // --------------------------------------------------------------------------
    // Kernel Signal Array Assignment {{{
    // --------------------------------------------------------------------------
    assign kernel0_tvalid = kernel_tvalid[0];
    assign kernel0_tdata = kernel_tdata[0];
    assign kernel0_tkeep = kernel_tkeep[0];
    assign kernel0_tlast = kernel_tlast[0];
    assign kernel_tready[0] = kernel0_tready;
    assign kernel1_tvalid = kernel_tvalid[1];
    assign kernel1_tdata = kernel_tdata[1];
    assign kernel1_tkeep = kernel_tkeep[1];
    assign kernel1_tlast = kernel_tlast[1];
    assign kernel_tready[1] = kernel1_tready;
    assign kernel2_tvalid = kernel_tvalid[2];
    assign kernel2_tdata = kernel_tdata[2];
    assign kernel2_tkeep = kernel_tkeep[2];
    assign kernel2_tlast = kernel_tlast[2];
    assign kernel_tready[2] = kernel2_tready;
    assign kernel3_tvalid = kernel_tvalid[3];
    assign kernel3_tdata = kernel_tdata[3];
    assign kernel3_tkeep = kernel_tkeep[3];
    assign kernel3_tlast = kernel_tlast[3];
    assign kernel_tready[3] = kernel3_tready;
    assign kernel4_tvalid = kernel_tvalid[4];
    assign kernel4_tdata = kernel_tdata[4];
    assign kernel4_tkeep = kernel_tkeep[4];
    assign kernel4_tlast = kernel_tlast[4];
    assign kernel_tready[4] = kernel4_tready;
    assign kernel5_tvalid = kernel_tvalid[5];
    assign kernel5_tdata = kernel_tdata[5];
    assign kernel5_tkeep = kernel_tkeep[5];
    assign kernel5_tlast = kernel_tlast[5];
    assign kernel_tready[5] = kernel5_tready;
    assign kernel6_tvalid = kernel_tvalid[6];
    assign kernel6_tdata = kernel_tdata[6];
    assign kernel6_tkeep = kernel_tkeep[6];
    assign kernel6_tlast = kernel_tlast[6];
    assign kernel_tready[6] = kernel6_tready;
    assign kernel7_tvalid = kernel_tvalid[7];
    assign kernel7_tdata = kernel_tdata[7];
    assign kernel7_tkeep = kernel_tkeep[7];
    assign kernel7_tlast = kernel_tlast[7];
    assign kernel_tready[7] = kernel7_tready;

    // Kernel Signal Array Assignment }}}
    // --------------------------------------------------------------------------

    // --------------------------------------------------------------------------
    // AXIL IF Assignments {{{
    // --------------------------------------------------------------------------
    axil_if S_AXIL_IF(.clk(axil_aclk),.aresetn(axil_aresetn));

    assign S_AXIL_IF.awaddr  = axil_awaddr;
    assign S_AXIL_IF.awprot  = axil_awprot;
    assign S_AXIL_IF.awvalid = axil_awvalid;
    assign axil_awready       = S_AXIL_IF.awready;
    assign S_AXIL_IF.wdata   = axil_wdata;
    assign S_AXIL_IF.wstrb   = axil_wstrb;
    assign S_AXIL_IF.wvalid  = axil_wvalid;
    assign axil_wready        = S_AXIL_IF.wready;
    assign axil_bvalid        = S_AXIL_IF.bvalid;
    assign axil_bresp         = S_AXIL_IF.bresp;
    assign S_AXIL_IF.bready  = axil_bready;
    assign S_AXIL_IF.araddr  = axil_araddr;
    assign S_AXIL_IF.arprot  = axil_arprot;
    assign S_AXIL_IF.arvalid = axil_arvalid;
    assign axil_arready       = S_AXIL_IF.arready;
    assign axil_rdata         = S_AXIL_IF.rdata;
    assign axil_rresp         = S_AXIL_IF.rresp;
    assign axil_rvalid        = S_AXIL_IF.rvalid;
    assign S_AXIL_IF.rready  = axil_rready;

    // AXIL IF Assignments }}}
    // --------------------------------------------------------------------------

    // --------------------------------------------------------------------------
    // AXIL Generic Register Block {{{
    // --------------------------------------------------------------------------

    axil_reg #( 
       .C_AXIL_DATA_WIDTH  (C_AXIL_DATA_W),
       .C_AXIL_ADDR_WIDTH  (C_AXIL_ADDR_W)
    ) softhub_axil_reg_i (
       .O_REG_RD_VLD       (reg_rd_vld),
       .O_REG_RD_ADR       (reg_rd_adr),
       .I_REG_RD_DONE      (reg_rd_done),
       .I_REG_RD_RSP       (reg_rd_rsp),
       .I_REG_RD_DAT       (reg_rd_dat),
          
       .O_REG_WR_VLD       (reg_wr_vld),
       .O_REG_WR_ADR       (reg_wr_adr),
       .O_REG_WR_BE        (reg_wr_be),
       .O_REG_WR_DAT       (reg_wr_dat),
       .I_REG_WR_DONE      (reg_wr_done),
       .I_REG_WR_RSP       (reg_wr_rsp),
       .AXIL_IF            (S_AXIL_IF)
    );
    // AXIL Generic Register Block }}}
    // --------------------------------------------------------------------------

   	// --------------------------------------------------------------------------
   	// AXIL READ {{{
   	// --------------------------------------------------------------------------
   	always_ff @(posedge S_AXIL_IF.clk) begin
   	   if (!S_AXIL_IF.aresetn) begin
   	      reg_rd_done <= 0;
   	      reg_rd_rsp  <= 0;
   	      reg_rd_dat  <= 0;
   	   end else begin
   	      // Defaults
   	      reg_rd_done <= 0;
   	      reg_rd_rsp  <= 0;
   	      reg_rd_dat  <= 0;

   	      if (reg_rd_vld) begin
   	         reg_rd_done <= 1'b1;
   	         casez (reg_rd_adr)
   	            C_DEST_CREDIT_MOD_REG: begin
   	               reg_rd_dat <= {26'b0, dcm_mod};
   	            end
   	            C_BARRIER_PKT_EN_REG: begin
   	               reg_rd_dat <= {24'b0, barrier_pkt_en};
   	            end
   	            C_BARRIER_PKT_VLD_REG: begin
   	               reg_rd_dat <= {24'b0, barrier_pkt_vld};
   	            end
   	            C_PKT_VC_ERR_REG: begin
   	               reg_rd_dat <= pkts_dropped;
   	            end
   	 		   //C_DEST_CREDIT_ID_REG 0x020-0x03F
   	            12'b0000_001?_????: begin
   	               reg_rd_dat <= {24'b0, dcm_id[reg_rd_adr[4:2]]};
   	            end
   	 		   //C_CHAN_ID_REG 0x040-0x05F
   	            12'b0000_010?_????: begin
   	               reg_rd_dat <= {26'b0, fifo_chan_id[reg_rd_adr[4:2]]};
   	            end
   	 		   //C_RDY_LOW_CNTR_REG 0x060-0x07F
   	            12'b0000_011?_????: begin
   	               reg_rd_dat <= 0;
   	               reg_rd_dat <= {slice_fifo_af_cntr[reg_rd_adr[4:2]]};
   	            end
   	 		   //C_BARRIER_PKT_REG 0x200-0x3FF 
   	            12'b001?_????_????: begin
   	               reg_rd_dat <= {barrier_pkt[reg_rd_adr[C_BAR_PKT_RNG:6]][reg_rd_adr[5:2]]};
   	            end
   	            default : begin
   	               // AXI can only access the above registers, all else responsd with error
   	               reg_rd_rsp <= 2'b10; //SLV Err
   	               reg_rd_dat <= 0;
   	            end
   	         endcase
   	      end //reg_rd_vld
   	   end
   	end

   	//TODO: CDCs for barrier pkt, rdy_low_cntr
   	// AXIL READ }}}
   	// --------------------------------------------------------------------------

   	// --------------------------------------------------------------------------
   	// AXIL WRITE {{{
   	// --------------------------------------------------------------------------
   	always_ff @(posedge S_AXIL_IF.clk) begin
   	   if (!S_AXIL_IF.aresetn) begin
   	      reg_wr_done          <= 0;
   	   end else begin
   	      // Defaults
   	      reg_wr_done          <= 0;
   	      reg_wr_rsp           <= 0;

   	      if (reg_wr_vld) begin
   	         reg_wr_done       <= 1'b1;

   	         casez (reg_wr_adr)
   	            C_DEST_CREDIT_MOD_REG: begin
   	               dcm_mod <= reg_wr_dat[5:0];
   	            end
   	            C_BARRIER_PKT_EN_REG: begin
   	               barrier_pkt_en <= reg_wr_dat[7:0];
   	            end
   	 		   //C_DEST_CREDIT_ID_REG 0x020-0x03F
   	            12'b0000_001?_????: begin
   	               dcm_id[reg_wr_adr[4:2]] <= reg_wr_dat[7:0];
   	            end
   	 		   //C_CHAN_ID_REG 0x040-0x05F
   	            12'b0000_010?_????: begin
   	               fifo_chan_id[reg_wr_adr[4:2]]  <= reg_wr_dat[5:0];
   	            end
   	         endcase
   	 	end
   	   end
   	end

   	//AXIL CDCs
   	xpm_cdc_array_single #(
   	//Common module parameters
   	  .DEST_SYNC_FF   (2), // integer; range: 2-10
   	  .SIM_ASSERT_CHK (0), // integer; 0=disable simulation messages, 1=enable simulation messages
   	  .SRC_INPUT_REG  (0), // integer; 0=do not register input, 1=register input
   	  .WIDTH          (C_NUM_PORTS)  // integer; range: 1-1024
   	) xpm_cdc_barrier_pkt_en (
   	  .src_clk  (axil_aclk),  // optional; required when SRC_INPUT_REG = 1
   	  .src_in   (barrier_pkt_en),
   	  .dest_clk (clk_plugin),
   	  .dest_out (barrier_pkt_en_sync)
   	);
   	xpm_cdc_array_single #(
   	//Common module parameters
   	  .DEST_SYNC_FF   (2), // integer; range: 2-10
   	  .SIM_ASSERT_CHK (0), // integer; 0=disable simulation messages, 1=enable simulation messages
   	  .SRC_INPUT_REG  (0), // integer; 0=do not register input, 1=register input
   	  .WIDTH          (C_NUM_PORTS)  // integer; range: 1-1024
   	) xpm_cdc_barrier_pkt_vld (
   	  .src_clk  (clk_plugin),  // optional; required when SRC_INPUT_REG = 1
   	  .src_in   (barrier_pkt_vld_sync),
   	  .dest_clk (axil_aclk),
   	  .dest_out (barrier_pkt_vld)
   	);
   	// AXIL WRITE }}}
   	// --------------------------------------------------------------------------

    // --------------------------------------------------------------------------
    // ICSB global nets {{{
    // --------------------------------------------------------------------------
	assign icsb_af_i = |slice_fifo_af;
	assign {di_data_pkt, di_data_ph} = icsb_data_i;

	always_ff @(posedge clk_slice) begin
		if(icsb_sop_i && icsb_vld_i) icsb_chan_reg <= di_data_ph.ch_vc;
	end
	assign icsb_chan_latch = (icsb_sop_i && icsb_vld_i) ? di_data_ph.ch_vc : icsb_chan_reg;
	assign icsb_tkeep_i = ({C_AXIS_TKEEP_W{1'b1}} >> icsb_eop_mty_i);

	always_ff @(posedge clk_slice) begin
		if(!rst_slice_n) pkts_dropped <= 0;
		else if(icsb_vld_i && icsb_sop_i && !(|slice_fifo_vld)) pkts_dropped <= pkts_dropped+1;
	end
   	// ICSB global nets }}}
   	// --------------------------------------------------------------------------

    // --------------------------------------------------------------------------
    // FIFO Instance {{{
    // --------------------------------------------------------------------------

	for(genvar gi=0; gi<C_NUM_PORTS; gi=gi+1) begin: egress_fifo
    	//Slice Interface (no ready for icsb, use af as flow control, overflow error if ready goes low)
    	axis_nou_if #(.C_DATA_WIDTH(C_SLICE_DATA_W))  SLICE_AXIS(.resetn(rst_slice_n), .clk(clk_slice));
		assign slice_fifo_vld[gi] = icsb_vld_i && (icsb_chan_latch == fifo_chan_id[gi]);
    	assign SLICE_AXIS.tvalid  = slice_fifo_vld[gi];;
    	assign SLICE_AXIS.tdata  = icsb_data_i ; 
    	assign SLICE_AXIS.tkeep = icsb_tkeep_i; 
    	assign SLICE_AXIS.tlast = icsb_eop_i;
    	
    	//Plugin Interface
    	axis_nou_if #(.C_DATA_WIDTH(C_SLICE_DATA_W))  PLUGIN_AXIS(.resetn(rst_plugin_n), .clk(clk_plugin));
    	
    	//Plugin Interface
    	axis_nou_if #(.C_DATA_WIDTH(C_KERNEL_DATA_W))  PLUGIN_PIPE_AXIS(.resetn(rst_plugin_n), .clk(clk_plugin));
    	
    	//Plugin Interface
    	axis_nou_if #(.C_DATA_WIDTH(C_KERNEL_DATA_W))  PLUGIN_PIPE_OUT_AXIS(.resetn(rst_plugin_n), .clk(clk_plugin));

    	xpm_axis_nou_async_fifo_wrap #(
    	   .C_MEMORY_TYPE        	("auto"),   // "auto"|"block"|"distributed"|"ultra"
    	   .C_DEPTH                	(C_REAL_FIFO_DEPTH),       // Positive integer
    	   .C_WIDTH                	(C_SLICE_DATA_W),       // Positive integer
    	   .C_AF_THRESH         	(C_NUM_PIPELINE*2+C_REG_IO)       // Positive integer
    	) slice_to_plugin_fifo (
    	   // AXIS IFs
    	   .axis_in                	(SLICE_AXIS),
    	   .axis_out            	(PLUGIN_AXIS),
    	   //Fifo counts
    	   .wr_data_count_axis    	(),
    	   .rd_data_count_axis    	(),
    	   // Write Control
    	   .prog_full            	(slice_fifo_af[gi]),
    	   .almost_full            	(),
    	   // Read Control
    	   .prog_empty            	(),
    	   .almost_empty        	()
    	);

        always_ff @(posedge clk_slice) begin
            if(!rst_slice_n) slice_fifo_af_cntr[gi] <= '0;
            else if(slice_fifo_af[gi]) slice_fifo_af_cntr[gi] <= slice_fifo_af_cntr[gi]+1;
        end
    	
    	assign fifo_wr_error[gi] = ~SLICE_AXIS.tready & SLICE_AXIS.tvalid;
    	
    	if(C_SLICE_DATA_W == C_KERNEL_DATA_W) begin //512 and 512 so no downconversion needed
    	    assign PLUGIN_PIPE_AXIS.tdata = PLUGIN_AXIS.tdata;
    	    assign PLUGIN_PIPE_AXIS.tvalid = PLUGIN_AXIS.tvalid;
    	    assign PLUGIN_PIPE_AXIS.tlast = PLUGIN_AXIS.tlast;
    	    assign PLUGIN_PIPE_AXIS.tkeep = PLUGIN_AXIS.tkeep;
    	    assign PLUGIN_AXIS.tready = PLUGIN_PIPE_AXIS.tready;
    	end    else begin //Slice data width 2x kernel width (1024 -> 512)
    	    assign kernel_dwhigh_data[gi]  = PLUGIN_AXIS.tdata[1023:512];
    	    assign kernel_dwhigh_keep[gi]  = PLUGIN_AXIS.tkeep[127:64];
    	    assign kernel_dwhigh_valid[gi] = PLUGIN_AXIS.tvalid & kernel_dwhigh_keep[gi] != 64'b0;
    	    assign kernel_dwhigh_last[gi]  = PLUGIN_AXIS.tlast;
    	    assign kernel_dwlow_data[gi]   = PLUGIN_AXIS.tdata[511:0];
    	    assign kernel_dwlow_keep[gi]   = PLUGIN_AXIS.tkeep[63:0];
    	    assign kernel_dwlow_valid[gi]  = PLUGIN_AXIS.tvalid;
    	    assign kernel_dwlow_last[gi]   = PLUGIN_AXIS.tlast & kernel_dwhigh_keep[gi] == 64'b0;

    	    always_ff @(posedge clk_plugin) begin
    	        if(!rst_plugin_n) kernel_dw_ind[gi] <= 0;
    	        else kernel_dw_ind[gi] <= kernel_dw_ind_d[gi];
    	    end

    	    //Mux between low/high words, skip high word if its invalid
    	    always_comb begin
    	        kernel_dw_ind_d[gi] = kernel_dw_ind[gi];
    	        if(PLUGIN_PIPE_AXIS.tready & PLUGIN_AXIS.tvalid) begin
    	            if(kernel_dw_ind[gi]==0 & kernel_dwhigh_valid[gi]==0) kernel_dw_ind_d[gi] = 0;
    	            else kernel_dw_ind_d[gi] = ~kernel_dw_ind[gi];
    	        end
    	        
    	        if(kernel_dw_ind[gi]==0) begin
    	            PLUGIN_PIPE_AXIS.tvalid = (barrier_pkt_en_sync[gi]) ? 1'b0 : kernel_dwlow_valid[gi]; 
    	            PLUGIN_AXIS.tready = (barrier_pkt_en_sync[gi]) ? 1'b1 : ((kernel_dwhigh_valid[gi]==0) ? PLUGIN_PIPE_AXIS.tready : 0); 
    	            PLUGIN_PIPE_AXIS.tdata = kernel_dwlow_data[gi]; 
    	            PLUGIN_PIPE_AXIS.tkeep = kernel_dwlow_keep[gi]; 
    	            PLUGIN_PIPE_AXIS.tlast = kernel_dwlow_last[gi]; 
    	        end else begin
    	            PLUGIN_PIPE_AXIS.tvalid = (barrier_pkt_en_sync[gi]) ? 1'b0 : kernel_dwhigh_valid[gi]; 
    	            PLUGIN_AXIS.tready = (barrier_pkt_en_sync[gi]) ? 1'b1 : PLUGIN_PIPE_AXIS.tready; 
    	            PLUGIN_PIPE_AXIS.tdata = kernel_dwhigh_data[gi]; 
    	            PLUGIN_PIPE_AXIS.tkeep = kernel_dwhigh_keep[gi]; 
    	            PLUGIN_PIPE_AXIS.tlast = kernel_dwhigh_last[gi]; 
    	        end
    	    end
    	end    
    	
		//AXIS regslice
		axis_regslice plugin_axis_reg (
		  .aclk(clk_plugin),                    // input wire aclk
		  .aresetn(rst_plugin_n),              // input wire aresetn
		  .s_axis_tvalid(PLUGIN_PIPE_AXIS.tvalid),  // input wire s_axis_tvalid
		  .s_axis_tready(PLUGIN_PIPE_AXIS.tready),  // output wire s_axis_tready
		  .s_axis_tdata (PLUGIN_PIPE_AXIS.tdata),    // input wire [1023 : 0] s_axis_tdata
		  .s_axis_tkeep (PLUGIN_PIPE_AXIS.tkeep),    // input wire [127 : 0] s_axis_tkeep
		  .s_axis_tlast (PLUGIN_PIPE_AXIS.tlast),    // input wire s_axis_tlast
		  .m_axis_tvalid(PLUGIN_PIPE_OUT_AXIS.tvalid),  // output wire m_axis_tvalid
		  .m_axis_tready(PLUGIN_PIPE_OUT_AXIS.tready),  // input wire m_axis_tready
		  .m_axis_tdata (PLUGIN_PIPE_OUT_AXIS.tdata),    // output wire [1023 : 0] m_axis_tdata
		  .m_axis_tkeep (PLUGIN_PIPE_OUT_AXIS.tkeep),    // output wire [127 : 0] m_axis_tkeep
		  .m_axis_tlast (PLUGIN_PIPE_OUT_AXIS.tlast)    // output wire m_axis_tlast
		);

    	assign kernel_tvalid[gi] = (barrier_pkt_en_sync[gi]) ? 1'b0 : PLUGIN_PIPE_OUT_AXIS.tvalid; 
        assign PLUGIN_PIPE_OUT_AXIS.tready = (barrier_pkt_en_sync[gi]) ? 1'b1 : kernel_tready[gi]; 
        assign kernel_tdata[gi] = PLUGIN_PIPE_OUT_AXIS.tdata; 
        assign kernel_tkeep[gi] = PLUGIN_PIPE_OUT_AXIS.tkeep; 
        assign kernel_tlast[gi] = PLUGIN_PIPE_OUT_AXIS.tlast; 

		//Give a credit for each read if slice and credit units are the same.
		//Otherwise only give a credit for every 2 fifo reads
		if(C_CREDIT_UNITS == C_SLICE_DATA_W) begin
    		assign fifo_rd[gi] = PLUGIN_AXIS.tready & PLUGIN_AXIS.tvalid;
    		assign fifo_rd_eop[gi] = PLUGIN_AXIS.tready & PLUGIN_AXIS.tvalid & PLUGIN_AXIS.tlast;
			assign dcm_credit[gi] = fifo_rd[gi];
		end else begin
    		assign fifo_rd[gi] = PLUGIN_AXIS.tready & PLUGIN_AXIS.tvalid;
    		assign fifo_rd_eop[gi] = PLUGIN_AXIS.tready & PLUGIN_AXIS.tvalid & PLUGIN_AXIS.tlast;
			always_ff @(posedge clk_plugin) begin
				if(!rst_plugin_n || fifo_rd_eop[gi]) fifo_rd_cnt[gi] <= 0;
				else if(fifo_rd[gi]) fifo_rd_cnt[gi] <= fifo_rd_cnt[gi]+1;
			end
			assign dcm_credit[gi] = (fifo_rd[gi] && fifo_rd_cnt[gi]==1) || fifo_rd_eop[gi];
		end

		//Track FIFO credits in plugin domain and send when slice domain is ready
		always_ff @(posedge clk_plugin) begin
			if(!rst_plugin_n) fifo_rd_credits[gi] <= 0;
			else if(fifo_rd_credits_sampled[gi]) fifo_rd_credits[gi] <= (dcm_credit[gi]) ? 1 : 0;
			else if(dcm_credit[gi]) fifo_rd_credits[gi] <= fifo_rd_credits[gi]+1;
		end

		cdc_auto_handshake #(
			.C_DEST_SYNC_FF(2),
			.C_SRC_SYNC_FF(2),
			.C_WIDTH($clog2(C_REAL_FIFO_DEPTH)+1)
		) fifo_rd_cdc_handshake (
		 	.src_clk(clk_plugin), 
		 	.src_in(fifo_rd_credits[gi]), 
		 	.src_sampled(fifo_rd_credits_sampled[gi]),
		 	.dest_clk(clk_slice), 
		 	.dest_out(fifo_rd_credits_sync[gi]), 
		 	.dest_vld(fifo_rd_credits_vld[gi])
		);
		
        always_ff @(posedge clk_plugin) begin
           if(PLUGIN_AXIS.tvalid && PLUGIN_AXIS.tready && PLUGIN_AXIS.tlast) plugin_axis_sop[gi] <= 1'b1;
           else if(PLUGIN_AXIS.tvalid && PLUGIN_AXIS.tready && plugin_axis_sop[gi]) plugin_axis_sop[gi] <= 1'b0;
           
           if(PLUGIN_AXIS.tdata[43:38] == 6'b1 && plugin_axis_sop[gi] && PLUGIN_AXIS.tvalid) begin
               barrier_pkt_vld_sync[gi] <= 1'b1;
               barrier_pkt[gi] <= PLUGIN_AXIS.tdata;
           end
        end
	end

	//Tie off unused ports
	if(C_NUM_PORTS < C_MAX_NUM_PORTS) begin
		for(genvar gi=C_NUM_PORTS; gi<C_MAX_NUM_PORTS; gi=gi+1) begin
    	    assign kernel_tvalid[gi] = 0; 
    	    assign kernel_tdata[gi] = 0; 
    	    assign kernel_tkeep[gi] = 0; 
    	    assign kernel_tlast[gi] = 0; 
		end
	end
	

    // FIFO Instance }}}
    // --------------------------------------------------------------------------


    // --------------------------------------------------------------------------
    // Destination Credit Monitor {{{
    // --------------------------------------------------------------------------
    softhub_dcm #(
        .C_MSG_NUM_WORD        	(C_MSG_NUM_WORD),
        .C_NUM_PORTS            (C_NUM_PORTS       ),
        .C_FIFO_DEPTH        	(C_REAL_FIFO_DEPTH  )
    ) egress_dcm (
        .clk                	(clk_slice),
        .rst_n                	(rst_slice_n),
        // Plugin Adapter DCM Message interface
        .dcm_af                	(dcm_af_i   ),
        .dcm_vld            	(dcm_vld_i  ),
        .dcm_mtype            	(dcm_mtype_i),
        .dcm_meop            	(dcm_meop_i ),
        .dcm_msop            	(dcm_msop_i ),
        .dcm_mdata            	(dcm_mdata_i),
        // FIFO read credits
        .dcm_id            		(dcm_id),
        .fifo_rd_credits        (fifo_rd_credits_sync),
        .fifo_rd_credits_vld    (fifo_rd_credits_vld),
		// Credit message moderation
		.dcm_mod				(dcm_mod)
    );
    // Destination Credit Monitor }}}
    // --------------------------------------------------------------------------
end else begin : g_dis

    assign axil_awready = '0;
    assign axil_wready = '0;
    assign axil_bresp = '0;
    assign axil_bvalid = '0;
    assign axil_arready = '0;
    assign axil_rdata = '0;
    assign axil_rresp = '0;
    assign axil_rvalid = '0;
    assign icsb_af = '0;
    assign dcm_vld = '0;
    assign dcm_mtype = '0;
    assign dcm_meop = '0;
    assign dcm_msop = '0;
    assign dcm_mdata = '0;
    assign kernel0_tvalid = '0;
    assign kernel0_tdata = '0;
    assign kernel0_tkeep = '0;
    assign kernel0_tlast = '0;
    assign kernel1_tvalid = '0;
    assign kernel1_tdata = '0;
    assign kernel1_tkeep = '0;
    assign kernel1_tlast = '0;
    assign kernel2_tvalid = '0;
    assign kernel2_tdata = '0;
    assign kernel2_tkeep = '0;
    assign kernel2_tlast = '0;

end
endgenerate

endmodule
