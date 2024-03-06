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

module softhub_ingress_core #(
    parameter integer C_EN = 1, 
    parameter integer C_REG_IO = 1, 
    parameter integer C_NUM_PORTS = 1, 
    parameter integer C_NUM_CHAN_PER_PORT = 1, //Only support single channel for now
    parameter integer C_ICSB_ROUTE = 0, //If enabled check RDP_OUT_HOST_CHAN in header
    parameter integer C_FIFO_DEPTH = 32,
    parameter integer C_AXIL_ADDR_W = 12,
    parameter integer C_AXIL_DATA_W = 32,
    parameter integer C_KERNEL_DATA_W = 512,
    parameter integer C_SLICE_DATA_W = 512,
    parameter integer C_WR_NOTIFY_W = 20,
    parameter integer C_RD_NOTIFY_W = 6,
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
    // Slice data interface (AF is 2 bits if C_ICSB_ROUTE is enabled)
    input  logic                     [C_ICSB_ROUTE:0] icsb_af,
    output logic                                    icsb_vld,
    output logic            [(C_NUM_PORTS == 1) ? 0 : $clog2(C_NUM_PORTS)-1:0] icsb_chan,
    output logic							  [1:0] icsb_err,
    output logic	 [$clog2(C_SLICE_DATA_W/8)-1:0] icsb_eop_mty,
    output logic									icsb_eop,
    output logic									icsb_sop,
    output logic			   [C_SLICE_DATA_W-1:0] icsb_data,
	// Write Notify interface
	output logic									wr_notify_vld,
	output logic				[C_WR_NOTIFY_W-1:0] wr_notify_msg,
	// Read Notify interface
	input  logic									rd_notify_vld,
	input  logic				[C_RD_NOTIFY_W-1:0] rd_notify_msg,
    // Kernel Bus interface
    output logic                                    kernel0_tready,
    input  logic                                    kernel0_tvalid,
    input  logic			  [C_KERNEL_DATA_W-1:0] kernel0_tdata,
    input  logic			[C_KERNEL_DATA_W/8-1:0] kernel0_tkeep,
    input  logic									kernel0_tlast,
    output logic                                    kernel1_tready,
    input  logic                                    kernel1_tvalid,
    input  logic			  [C_KERNEL_DATA_W-1:0] kernel1_tdata,
    input  logic			[C_KERNEL_DATA_W/8-1:0] kernel1_tkeep,
    input  logic									kernel1_tlast,
    output logic                                    kernel2_tready,
    input  logic                                    kernel2_tvalid,
    input  logic			  [C_KERNEL_DATA_W-1:0] kernel2_tdata,
    input  logic			[C_KERNEL_DATA_W/8-1:0] kernel2_tkeep,
    input  logic									kernel2_tlast,
    output logic                                    kernel3_tready,
    input  logic                                    kernel3_tvalid,
    input  logic			  [C_KERNEL_DATA_W-1:0] kernel3_tdata,
    input  logic			[C_KERNEL_DATA_W/8-1:0] kernel3_tkeep,
    input  logic									kernel3_tlast,
    output logic                                    kernel4_tready,
    input  logic                                    kernel4_tvalid,
    input  logic			  [C_KERNEL_DATA_W-1:0] kernel4_tdata,
    input  logic			[C_KERNEL_DATA_W/8-1:0] kernel4_tkeep,
    input  logic									kernel4_tlast,
    output logic                                    kernel5_tready,
    input  logic                                    kernel5_tvalid,
    input  logic			  [C_KERNEL_DATA_W-1:0] kernel5_tdata,
    input  logic			[C_KERNEL_DATA_W/8-1:0] kernel5_tkeep,
    input  logic									kernel5_tlast,
    output logic                                    kernel6_tready,
    input  logic                                    kernel6_tvalid,
    input  logic			  [C_KERNEL_DATA_W-1:0] kernel6_tdata,
    input  logic			[C_KERNEL_DATA_W/8-1:0] kernel6_tkeep,
    input  logic									kernel6_tlast,
    output logic                                    kernel7_tready,
    input  logic                                    kernel7_tvalid,
    input  logic			  [C_KERNEL_DATA_W-1:0] kernel7_tdata,
    input  logic			[C_KERNEL_DATA_W/8-1:0] kernel7_tkeep,
    input  logic									kernel7_tlast
);

generate 
if (C_EN != 0) begin : g_en

	//Max number of ports is 8
	localparam integer C_MAX_NUM_PORTS = 8;
	//Barrier packet range
	localparam integer C_BAR_PKT_RNG = (C_NUM_PORTS == 1) ? 6 : 5+$clog2(C_NUM_PORTS);
    //ICSB chan width
    localparam integer C_ICSB_CHAN_W = (C_NUM_PORTS == 1) ? 1 : $clog2(C_NUM_PORTS);
    //ICSB bus is converted to using AXIS tkeep which is larger than mty from icsb
    localparam integer C_AXIS_TKEEP_W = C_SLICE_DATA_W/8;
    localparam integer C_AXIS_FIFO_W = C_SLICE_DATA_W+C_AXIS_TKEEP_W+1; //tdata+tkeep+tlast
	//AXIL Registers
	localparam integer C_BARRIER_PKT_EN_REG  = 12'h000;
	localparam integer C_INGRESS_EN_REG      = 12'h004;
	localparam integer C_DROPPED_PKTS_REG    = 12'h020; //8 Registers
	localparam integer C_RDY_LOW_CNTR_REG    = 12'h040; //8 Registers
	localparam integer C_BARRIER_PKT_REG  	 = 12'h200; //8 Registers * 64B (512B total)

  	// ICSB interfae
  	logic								 icsb_vld_i;
  	logic								 icsb_chan_i;
  	logic						  [1:0]  icsb_err_i;
  	logic [$clog2(C_SLICE_DATA_W/8)-1:0] icsb_eop_mty_i;
  	logic								 icsb_eop_i;
  	logic								 icsb_sop_i;
  	logic		   [C_SLICE_DATA_W-1:0]  icsb_data_i;
  	logic								 wr_notify_vld_i;
  	logic			[C_WR_NOTIFY_W-1:0]  wr_notify_msg_i;
	logic [$clog2(C_SLICE_DATA_W/8)-1:0] icsb_lw_zeros;
	logic [$clog2(C_SLICE_DATA_W/8)-1:0] icsb_hw_zeros;

  	logic				[C_ICSB_ROUTE:0] icsb_af_i;
  	logic								 rd_notify_vld_i;
  	logic			[C_RD_NOTIFY_W-1:0]  rd_notify_msg_i;

    //AXIL Reg Interface
    logic								 reg_rd_vld;
    logic			 [C_AXIL_ADDR_W-1:0] reg_rd_adr;
    logic								 reg_rd_done;
    logic						   [1:0] reg_rd_rsp;
    logic			 [C_AXIL_DATA_W-1:0] reg_rd_dat;

    logic								 reg_wr_vld;
    logic			 [C_AXIL_ADDR_W-1:0] reg_wr_adr;
    logic		 [(C_AXIL_DATA_W/8)-1:0] reg_wr_be;
    logic			 [C_AXIL_DATA_W-1:0] reg_wr_dat;
    logic								 reg_wr_done;
    logic						   [1:0] reg_wr_rsp;

	//Barrier pkt register (Up to 8 registers of 16 32b words)
	logic				  [C_NUM_PORTS-1:0] ingress_en=0;

	//Barrier pkt register (Up to 8 registers of 16 32b words)
	logic				  [C_NUM_PORTS-1:0] barrier_pkt_en=0;
	logic				  [C_NUM_PORTS-1:0] barrier_pkt_en_sync;
	logic	  [C_NUM_PORTS-1:0][15:0][31:0] barrier_pkt=0;
	//Dropped packets register
	logic 						 [31:0] pkts_dropped [0:C_NUM_PORTS-1] = '{default:0};

	//Kernel Signal Array
	logic 		   [C_KERNEL_DATA_W-1:0] kernel_tdata [0:C_MAX_NUM_PORTS-1];
	logic 		  						 kernel_tvalid [0:C_MAX_NUM_PORTS-1];
	logic 		  						 kernel_tready [0:C_MAX_NUM_PORTS-1];
	logic 		 [C_KERNEL_DATA_W/8-1:0] kernel_tkeep [0:C_MAX_NUM_PORTS-1];
	logic 		 						 kernel_tlast [0:C_MAX_NUM_PORTS-1];

	//ICSB logic
	logic								  icsb_start_pkt [0:C_NUM_PORTS-1] = '{default:1};
	logic								  icsb_pkt_vld [0:C_NUM_PORTS-1];
	logic 		 [$clog2(C_FIFO_DEPTH):0] icsb_pkt_cnt [0:C_NUM_PORTS-1] = '{default:0};

	//Kernel packet count
	logic                            kernel_wr_pkt [0:C_NUM_PORTS-1];
	logic 							 kernel_pkt_cnt_sampled [0:C_NUM_PORTS-1];
	logic 							 kernel_pkt_cnt_vld [0:C_NUM_PORTS-1];
    logic   [$clog2(C_FIFO_DEPTH):0] kernel_pkt_cnt [0:C_NUM_PORTS-1] = '{default:0};
    logic   [$clog2(C_FIFO_DEPTH):0] kernel_pkt_cnt_sync [0:C_NUM_PORTS-1];

    //Fifo datawidth converter signals
    logic								kernel_dw_ind [0:C_NUM_PORTS-1] = '{default:0};
    logic								kernel_dw_ind_d [0:C_NUM_PORTS-1] = '{default:0};
    logic		  [C_KERNEL_DATA_W-1:0] kernel_tdata_r [0:C_NUM_PORTS-1];
    logic	 [(C_KERNEL_DATA_W/8)-1:0]  kernel_tkeep_r [0:C_NUM_PORTS-1];
    logic		  [C_KERNEL_DATA_W-1:0] kernel_dwlow_data [0:C_NUM_PORTS-1];
    logic	 [(C_KERNEL_DATA_W/8)-1:0]  kernel_dwlow_keep [0:C_NUM_PORTS-1];
    logic		  [C_KERNEL_DATA_W-1:0] kernel_dwhigh_data [0:C_NUM_PORTS-1];
    logic	 [(C_KERNEL_DATA_W/8)-1:0]  kernel_dwhigh_keep [0:C_NUM_PORTS-1];

	//Packet error signals
	logic 								pkt_error_vld [0:C_NUM_PORTS-1];
	logic 								pkt_error [0:C_NUM_PORTS-1];
	logic 								pkt_error_slice_vld [0:C_NUM_PORTS-1];
	logic 								pkt_error_slice [0:C_NUM_PORTS-1];
	logic 								pkt_error_rd_en [0:C_NUM_PORTS-1];

	//Slice FIFO Signals
	logic 		    [C_SLICE_DATA_W-1:0] slice_tdata [0:C_NUM_PORTS-1];
	logic 		  						 slice_tvalid [0:C_NUM_PORTS-1];
	logic 		  						 slice_tready [0:C_NUM_PORTS-1];
	logic 		  [C_SLICE_DATA_W/8-1:0] slice_tkeep [0:C_NUM_PORTS-1];
	logic 		 						 slice_tlast [0:C_NUM_PORTS-1];
	logic 		 	[C_ICSB_CHAN_W-1:0]	 slice_tuser [0:C_NUM_PORTS-1];

	//Write FSM signals
	logic		 [C_ICSB_CHAN_W-1:0] chan_ind=0;
	logic		 [C_ICSB_CHAN_W-1:0] next_chan_ind=0;
	logic								 next_chan_ind_vld;

    // --------------------------------------------------------------------------
    // Register SSS IO {{{
    // --------------------------------------------------------------------------
	if(C_REG_IO != 0) begin
  		logic								icsb_vld_r;
  		logic								icsb_chan_r;
  		logic						  [1:0] icsb_err_r;
  		logic  [$clog2(C_SLICE_DATA_W/8)-1:0] icsb_eop_mty_r;
  		logic								icsb_eop_r;
  		logic								icsb_sop_r;
  		logic		   [C_SLICE_DATA_W-1:0] icsb_data_r;
  		logic								wr_notify_vld_r;
  		logic			[C_WR_NOTIFY_W-1:0] wr_notify_msg_r;

  		logic			   [C_ICSB_ROUTE:0] icsb_af_r;
  		logic								rd_notify_vld_r;
  		logic			[C_RD_NOTIFY_W-1:0] rd_notify_msg_r;

		always_ff @(posedge clk_slice) begin
  			icsb_vld_r      <= icsb_vld_i     ;
  			icsb_chan_r     <= icsb_chan_i    ;
  			icsb_err_r      <= icsb_err_i     ;
  			icsb_eop_mty_r  <= icsb_eop_mty_i ;
  			icsb_eop_r      <= icsb_eop_i     ;
  			icsb_sop_r      <= icsb_sop_i     ;
  			icsb_data_r     <= icsb_data_i    ;
  			wr_notify_vld_r <= wr_notify_vld_i;
  			wr_notify_msg_r <= wr_notify_msg_i;

  			icsb_af_r       <= icsb_af        ;
  			rd_notify_vld_r <= rd_notify_vld  ;
  			rd_notify_msg_r <= rd_notify_msg  ;
		end
  		assign icsb_vld      = icsb_vld_r     ;
  		assign icsb_chan     = icsb_chan_r    ;
  		assign icsb_err      = icsb_err_r     ;
  		assign icsb_eop_mty  = icsb_eop_mty_r ;
  		assign icsb_eop      = icsb_eop_r     ;
  		assign icsb_sop      = icsb_sop_r     ;
  		assign icsb_data     = icsb_data_r    ;
  		assign wr_notify_vld = wr_notify_vld_r;
  		assign wr_notify_msg = wr_notify_msg_r;

  		assign icsb_af_i       = icsb_af_r        ;
  		assign rd_notify_vld_i = rd_notify_vld_r  ;
  		assign rd_notify_msg_i = rd_notify_msg_r  ;
	end else begin
  		assign icsb_vld      = icsb_vld_i     ;
  		assign icsb_chan     = icsb_chan_i    ;
  		assign icsb_err      = icsb_err_i     ;
  		assign icsb_eop_mty  = icsb_eop_mty_i ;
  		assign icsb_eop      = icsb_eop_i     ;
  		assign icsb_sop      = icsb_sop_i     ;
  		assign icsb_data     = icsb_data_i    ;
  		assign wr_notify_vld = wr_notify_vld_i;
  		assign wr_notify_msg = wr_notify_msg_i;

  		assign icsb_af_i       = icsb_af        ;
  		assign rd_notify_vld_i = rd_notify_vld  ;
  		assign rd_notify_msg_i = rd_notify_msg  ;
	end
    // Register SSS IO  }}}
    // --------------------------------------------------------------------------

    // --------------------------------------------------------------------------
    // Kernel Signal Array Assignment {{{
    // --------------------------------------------------------------------------
    assign kernel_tvalid[0] = kernel0_tvalid;
    assign kernel_tdata[0] = kernel0_tdata;
    assign kernel_tkeep[0] = kernel0_tkeep;
    assign kernel_tlast[0] = kernel0_tlast;
    assign kernel0_tready = kernel_tready[0];
    assign kernel_tvalid[1] = kernel1_tvalid;
    assign kernel_tdata[1] = kernel1_tdata;
    assign kernel_tkeep[1] = kernel1_tkeep;
    assign kernel_tlast[1] = kernel1_tlast;
    assign kernel1_tready = kernel_tready[1];
    assign kernel_tvalid[2] = kernel2_tvalid;
    assign kernel_tdata[2] = kernel2_tdata;
    assign kernel_tkeep[2] = kernel2_tkeep;
    assign kernel_tlast[2] = kernel2_tlast;
    assign kernel2_tready = kernel_tready[2];
    assign kernel_tvalid[3] = kernel3_tvalid;
    assign kernel_tdata[3] = kernel3_tdata;
    assign kernel_tkeep[3] = kernel3_tkeep;
    assign kernel_tlast[3] = kernel3_tlast;
    assign kernel3_tready = kernel_tready[3];
    assign kernel_tvalid[4] = kernel4_tvalid;
    assign kernel_tdata[4] = kernel4_tdata;
    assign kernel_tkeep[4] = kernel4_tkeep;
    assign kernel_tlast[4] = kernel4_tlast;
    assign kernel4_tready = kernel_tready[4];
    assign kernel_tvalid[5] = kernel5_tvalid;
    assign kernel_tdata[5] = kernel5_tdata;
    assign kernel_tkeep[5] = kernel5_tkeep;
    assign kernel_tlast[5] = kernel5_tlast;
    assign kernel5_tready = kernel_tready[5];
    assign kernel_tvalid[6] = kernel6_tvalid;
    assign kernel_tdata[6] = kernel6_tdata;
    assign kernel_tkeep[6] = kernel6_tkeep;
    assign kernel_tlast[6] = kernel6_tlast;
    assign kernel6_tready = kernel_tready[6];
    assign kernel_tvalid[7] = kernel7_tvalid;
    assign kernel_tdata[7] = kernel7_tdata;
    assign kernel_tkeep[7] = kernel7_tkeep;
    assign kernel_tlast[7] = kernel7_tlast;
    assign kernel7_tready = kernel_tready[7];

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
   	            C_BARRIER_PKT_EN_REG: begin
   	               reg_rd_dat <= {24'b0, barrier_pkt_en};
   	            end
   	            C_INGRESS_EN_REG: begin
   	               reg_rd_dat <= {24'b0, ingress_en};
   	            end
   	 		    //C_DROPPED_PKTS_REG 0x020-0x03F
   	            12'b0000_001?_????: begin
   	               reg_rd_dat <= pkts_dropped[reg_rd_adr[4:2]];
   	            end
   	 		    //C_RDY_LOW_CNTR_REG 0x040-0x05F
   	            12'b0000_011?_????: begin
   	               reg_rd_dat <= 0;
   	               //reg_rd_dat <= {slice_fifo_af_cntr[reg_rd_adr[4:2]]};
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
   	            C_BARRIER_PKT_EN_REG: begin
   	               barrier_pkt_en <= reg_wr_dat[7:0];
   	            end
   	            C_INGRESS_EN_REG: begin
   	               ingress_en <= reg_wr_dat[7:0];
   	            end
   	 		    //C_BARRIER_PKT_REG 0x200-0x3FF 
   	            12'b001?_????_????: begin
   	               barrier_pkt[reg_wr_adr[C_BAR_PKT_RNG:6]][reg_wr_adr[5:2]] <= reg_wr_dat;
   	            end
   	         endcase
   	 	end
   	   end
   	end

   	// AXIL WRITE }}}
   	// --------------------------------------------------------------------------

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

    // --------------------------------------------------------------------------
    // ICSB global nets {{{
    // --------------------------------------------------------------------------
    //Slice Interface
    axis_if #(.C_DATA_WIDTH(C_SLICE_DATA_W), .C_USER_WIDTH(C_ICSB_CHAN_W))  SLICE_AXIS[C_NUM_PORTS](.resetn(rst_slice_n), .clk(clk_slice));

    //Assign icsb ports
    assign icsb_vld_i = slice_tvalid[chan_ind] && ~icsb_af_i[icsb_chan_i] && icsb_pkt_vld[chan_ind];
    assign icsb_data_i = slice_tdata[chan_ind];
    assign icsb_eop_i = slice_tlast[chan_ind] && icsb_vld_i;
    assign icsb_sop_i = icsb_start_pkt[chan_ind] && icsb_vld_i;
    assign icsb_err_i = 0;
    assign icsb_chan_i = slice_tuser[chan_ind];

    if(C_SLICE_DATA_W == C_KERNEL_DATA_W) begin //512 and 512 so no downconversion needed
		//Calculate zeros for mty
		countzeros_64b count_lw ( .data(slice_tkeep[chan_ind]), .count(icsb_eop_mty_i));
	end else begin
		//Calculate zeros for mty
		countzeros_64b count_lw ( .data(slice_tkeep[chan_ind][63:0]), .count(icsb_lw_zeros));
		countzeros_64b count_hw ( .data(slice_tkeep[chan_ind][127:64]), .count(icsb_hw_zeros));
		assign icsb_eop_mty_i = icsb_lw_zeros + icsb_hw_zeros;
	end

    //Assign write notify ports
    assign wr_notify_vld_i = icsb_vld_i;
	assign wr_notify_msg_i[15:0] = (icsb_vld_i) ? C_SLICE_DATA_W/8 - icsb_eop_mty_i : 16'b0; 
	assign wr_notify_msg_i[19:16] = (icsb_vld_i) ? slice_tuser[chan_ind] : 4'b0; 
    //assign wr_notify_msg_i = (icsb_vld_i) ? {chan_ind, {(15-$clog2(C_SLICE_DATA_W)){1'b0}}, C_SLICE_DATA_W/8 - icsb_eop_mty_i} : {4'b0, 16'b0};

	//Update channel index if a new channel has packets ready to send and previous packet is done being sent
	always_ff @(posedge clk_slice) begin
		if(!rst_slice_n) chan_ind <= 0;
		else if(next_chan_ind_vld && (icsb_eop_i || !icsb_pkt_vld[chan_ind])) chan_ind <= next_chan_ind;

		if(!rst_slice_n) next_chan_ind <= 0;
		else if(!next_chan_ind_vld || (next_chan_ind == chan_ind)) next_chan_ind <= (next_chan_ind==C_NUM_PORTS-1) ? 0 : next_chan_ind+1;
	end

	assign next_chan_ind_vld = icsb_pkt_vld[next_chan_ind];

   	// ICSB global nets }}}
   	// --------------------------------------------------------------------------

    // --------------------------------------------------------------------------
    // FIFO Instance {{{
    // --------------------------------------------------------------------------

	for(genvar gi=0; gi<C_NUM_PORTS; gi=gi+1) begin: ingress_fifo
		always_ff @(posedge clk_slice) begin
			if (!rst_slice_n) icsb_start_pkt[gi] <= 1;
			else if(icsb_vld_i && chan_ind==gi) begin
				if(icsb_eop_i && chan_ind==gi) icsb_start_pkt[gi] <= 1;
				else icsb_start_pkt[gi] <= 0;
			end
		end

    	//Plugin Interface
    	axis_nou_if #(.C_DATA_WIDTH(C_KERNEL_DATA_W))  PLUGIN_AXIS(.resetn(rst_plugin_n), .clk(clk_plugin));
    	
    	//Plugin Pipeline Interface
    	axis_nou_if #(.C_DATA_WIDTH(C_KERNEL_DATA_W))  PLUGIN_PIPE_AXIS(.resetn(rst_plugin_n), .clk(clk_plugin));
    	
    	//Plugin Pipeline Out Interface
    	axis_nou_if #(.C_DATA_WIDTH(C_SLICE_DATA_W))  PLUGIN_PIPE_OUT_AXIS(.resetn(rst_plugin_n), .clk(clk_plugin));

    	//Plugin Modified Interface
    	axis_if #(.C_DATA_WIDTH(C_SLICE_DATA_W), .C_USER_WIDTH(C_ICSB_CHAN_W))  PLUGIN_MOD_AXIS(.resetn(rst_plugin_n), .clk(clk_plugin));

        //Assign plugin axis ports (upconvert if necessary)
        assign PLUGIN_AXIS.tvalid = kernel_tvalid[gi] & ingress_en[gi]; 
        assign kernel_tready[gi] = PLUGIN_AXIS.tready & ingress_en[gi]; 
        assign PLUGIN_AXIS.tdata = kernel_tdata[gi]; 
        assign PLUGIN_AXIS.tkeep = kernel_tkeep[gi]; 
        assign PLUGIN_AXIS.tlast = kernel_tlast[gi];

		//AXIS regslice
		axis_regslice plugin_axis_reg (
		  .aclk(clk_plugin),                    // input wire aclk
		  .aresetn(rst_plugin_n),              // input wire aresetn
		  .s_axis_tvalid(PLUGIN_AXIS.tvalid),  // input wire s_axis_tvalid
		  .s_axis_tready(PLUGIN_AXIS.tready),  // output wire s_axis_tready
		  .s_axis_tdata (PLUGIN_AXIS.tdata),    // input wire [1023 : 0] s_axis_tdata
		  .s_axis_tkeep (PLUGIN_AXIS.tkeep),    // input wire [127 : 0] s_axis_tkeep
		  .s_axis_tlast (PLUGIN_AXIS.tlast),    // input wire s_axis_tlast
		  .m_axis_tvalid(PLUGIN_PIPE_AXIS.tvalid),  // output wire m_axis_tvalid
		  .m_axis_tready(PLUGIN_PIPE_AXIS.tready),  // input wire m_axis_tready
		  .m_axis_tdata (PLUGIN_PIPE_AXIS.tdata),    // output wire [1023 : 0] m_axis_tdata
		  .m_axis_tkeep (PLUGIN_PIPE_AXIS.tkeep),    // output wire [127 : 0] m_axis_tkeep
		  .m_axis_tlast (PLUGIN_PIPE_AXIS.tlast)    // output wire m_axis_tlast
		);
    	
    	if(C_SLICE_DATA_W == C_KERNEL_DATA_W) begin //512 and 512 so no downconversion needed
    	    assign PLUGIN_PIPE_OUT_AXIS.tvalid = PLUGIN_PIPE_AXIS.tvalid; 
    	    assign PLUGIN_PIPE_AXIS.tready = PLUGIN_PIPE_OUT_AXIS.tready; 
    	    assign PLUGIN_PIPE_OUT_AXIS.tdata = PLUGIN_PIPE_AXIS.tdata; 
    	    assign PLUGIN_PIPE_OUT_AXIS.tkeep = PLUGIN_PIPE_AXIS.tkeep; 
    	    assign PLUGIN_PIPE_OUT_AXIS.tlast = PLUGIN_PIPE_AXIS.tlast;

    	end else begin //Slice data width 2x kernel width (512 -> 1024)
			assign PLUGIN_PIPE_OUT_AXIS.tvalid = (kernel_dw_ind[gi]==1 && PLUGIN_PIPE_AXIS.tvalid) || (kernel_dw_ind[gi]==0 && PLUGIN_PIPE_AXIS.tlast && PLUGIN_PIPE_AXIS.tvalid);
			assign PLUGIN_PIPE_OUT_AXIS.tdata = {kernel_dwhigh_data[gi], kernel_dwlow_data[gi]};
			assign PLUGIN_PIPE_OUT_AXIS.tkeep = {kernel_dwhigh_keep[gi], kernel_dwlow_keep[gi]};
			assign PLUGIN_PIPE_OUT_AXIS.tlast = PLUGIN_PIPE_AXIS.tlast;


    	    always_ff @(posedge clk_plugin) begin
				if(!rst_plugin_n) begin
					kernel_dw_ind[gi] <= 0;
				end else begin
					kernel_dw_ind[gi] <= kernel_dw_ind_d[gi];
					if(PLUGIN_PIPE_AXIS.tvalid && PLUGIN_PIPE_AXIS.tready) begin
						kernel_tdata_r[gi] <= PLUGIN_PIPE_AXIS.tdata;
						kernel_tkeep_r[gi] <= PLUGIN_PIPE_AXIS.tkeep;
					end else begin
						kernel_tdata_r[gi] <= kernel_tdata_r[gi];
						kernel_tkeep_r[gi] <= kernel_tkeep_r[gi];
					end
				end
    	    end

    	    //Mux between low/high words, skip high word if its invalid
    	    always_comb begin
				//Reset counter to 0 whenever we push a word, hold value if waiting for ready, or increment to 1 if we've received lower 512b
    	        kernel_dw_ind_d[gi] = kernel_dw_ind[gi];
				if(PLUGIN_PIPE_OUT_AXIS.tvalid && PLUGIN_PIPE_OUT_AXIS.tready) kernel_dw_ind_d[gi] = 0;
				else if(PLUGIN_PIPE_OUT_AXIS.tvalid && !PLUGIN_PIPE_OUT_AXIS.tready) kernel_dw_ind_d[gi] = kernel_dw_ind[gi];
				else if(kernel_dw_ind[gi] == 0 && PLUGIN_PIPE_AXIS.tvalid) kernel_dw_ind_d[gi] = 1;
    	        
    	        if(kernel_dw_ind[gi]==0) begin
					kernel_dwlow_data[gi]  = PLUGIN_PIPE_AXIS.tdata;	
					kernel_dwlow_keep[gi]  = PLUGIN_PIPE_AXIS.tkeep;
					kernel_dwhigh_data[gi]  = 0;	
					kernel_dwhigh_keep[gi]  = 0;

					PLUGIN_PIPE_AXIS.tready = (PLUGIN_PIPE_OUT_AXIS.tvalid) ? PLUGIN_PIPE_OUT_AXIS.tready : 1;
    	        end else begin
					kernel_dwlow_data[gi]  = kernel_tdata_r[gi];	
					kernel_dwlow_keep[gi]  = kernel_tkeep_r[gi];
					kernel_dwhigh_data[gi]  = PLUGIN_PIPE_AXIS.tdata;		
					kernel_dwhigh_keep[gi]  = PLUGIN_PIPE_AXIS.tkeep;

					PLUGIN_PIPE_AXIS.tready = PLUGIN_PIPE_OUT_AXIS.tready;
    	        end
    	    end
    	end

		//Packet checker and modifier, will detect packet errors as well as insert barrier packets
		softhub_ingress_pcm #(
			.C_KERNEL_DATA_W(C_SLICE_DATA_W),
			.C_ICSB_ROUTE(C_ICSB_ROUTE),
            .C_ICSB_CHAN_W(C_ICSB_CHAN_W)
		) softhub_ingress_pcm_inst (
			.kernel_in(PLUGIN_PIPE_OUT_AXIS),
			.kernel_out(PLUGIN_MOD_AXIS),
			.barrier_pkt(barrier_pkt[gi]),
			.ins_barrier_pkt(barrier_pkt_en_sync[gi]),
			.pkt_error(pkt_error[gi])
		);

		assign pkt_error_vld[gi] = PLUGIN_MOD_AXIS.tlast && PLUGIN_MOD_AXIS.tready && PLUGIN_MOD_AXIS.tvalid;

		//Packet Error FIFO
		xpm_afwft_simple #(
			.C_MEMORY_TYPE ("auto"),
			.C_DEPTH(C_FIFO_DEPTH), 
			.C_WIDTH(1)
		) pkt_error_fifo (
			.I_RST(!rst_plugin_n),
			.I_WR_CLK(clk_plugin),
			.I_RD_CLK(clk_slice),
			.O_WR_OVERFLOW(),
			.O_WR_READY(),
			.O_WR_PFULL(),
			.O_WR_AFULL(),
			.O_WR_FULL(),
			.O_WR_DATA_COUNT(),
			.I_WR_EN(pkt_error_vld[gi]),
			.I_WR_DAT(pkt_error[gi]),
			.O_RD_UNDERFLOW(),
			.O_RD_READY(),
			.O_RD_DAT_VLD(pkt_error_slice_vld[gi]),
			.O_RD_DAT(pkt_error_slice[gi]),
			.O_RD_PEMPTY(),
			.O_RD_AEMPTY(),
			.O_RD_EMPTY(),
			.O_RD_DATA_COUNT(),
			.I_RD_EN(pkt_error_rd_en[gi])
		);

		//Data FIFO
    	xpm_axis_user_async_fifo_wrap #(
    	   .C_MEMORY_TYPE       ("auto"),   // "auto"|"block"|"distributed"|"ultra"
    	   .C_DEPTH             (C_FIFO_DEPTH),       // Positive integer
    	   .C_WIDTH             (C_SLICE_DATA_W),       // Positive integer
    	   .C_AF_THRESH         (C_NUM_PIPELINE*2 + C_REG_IO)       // Positive integer
    	) slice_to_plugin_fifo (
    	   // AXIS IFs
    	   .axis_in             (PLUGIN_MOD_AXIS),
    	   .axis_out            (SLICE_AXIS[gi]),
    	   //Fifo counts
    	   .wr_data_count_axis    (),
    	   .rd_data_count_axis    (),
    	   // Write Control
    	   .prog_full            (),
    	   .almost_full          (),
    	   // Read Control
    	   .prog_empty            (),
    	   .almost_empty        ()
    	); 

		//Drain slice side of fifo if current packet is an error otherwise pass through to ICSB mux
		assign slice_tdata[gi] = SLICE_AXIS[gi].tdata;
		assign slice_tkeep[gi] = SLICE_AXIS[gi].tkeep;
		assign slice_tlast[gi] = SLICE_AXIS[gi].tlast;
		assign slice_tuser[gi] = SLICE_AXIS[gi].tuser;
		assign slice_tvalid[gi] = (pkt_error_slice[gi] && pkt_error_slice_vld[gi]) ? 1'b0 : SLICE_AXIS[gi].tvalid;
		assign slice_tready[gi] = ~icsb_af_i[icsb_chan_i] && chan_ind==gi && icsb_pkt_vld[gi];
		assign SLICE_AXIS[gi].tready = (pkt_error_slice[gi] && pkt_error_slice_vld[gi]) ? 1'b1 : slice_tready[gi];

		//Pop pkt error status FIFO once the current packet has been drained from SLICE FIFO
		assign pkt_error_rd_en[gi] = SLICE_AXIS[gi].tlast && SLICE_AXIS[gi].tvalid && SLICE_AXIS[gi].tready;

		//Current packet is valid if no errors and count is greater than 0
		assign icsb_pkt_vld[gi] = icsb_pkt_cnt[gi] != 0 && !pkt_error_slice[gi] && pkt_error_slice_vld[gi];

		//Track kernel packets written in FIFO
    	assign kernel_wr_pkt[gi] = PLUGIN_MOD_AXIS.tready && PLUGIN_MOD_AXIS.tvalid && PLUGIN_MOD_AXIS.tlast && !pkt_error[gi];
		always_ff @(posedge clk_plugin) begin
			if(!rst_plugin_n) kernel_pkt_cnt[gi] <= 0;
			else if(kernel_pkt_cnt_sampled[gi]) kernel_pkt_cnt[gi] <= (kernel_wr_pkt[gi]) ? 1 : 0;
			else if(kernel_wr_pkt[gi]) kernel_pkt_cnt[gi] <= kernel_pkt_cnt[gi]+1;
		end

		cdc_auto_handshake #(
			.C_DEST_SYNC_FF(2),
			.C_SRC_SYNC_FF(2),
			.C_WIDTH($clog2(C_FIFO_DEPTH)+1)
		) kernel_pkt_cdc_handshake (
		 	.src_clk(clk_plugin), 
		 	.src_in(kernel_pkt_cnt[gi]), 
		 	.src_sampled(kernel_pkt_cnt_sampled[gi]),
		 	.dest_clk(clk_slice), 
		 	.dest_out(kernel_pkt_cnt_sync[gi]), 
		 	.dest_vld(kernel_pkt_cnt_vld[gi])
		);

		always_ff @(posedge clk_slice) begin
			if(!rst_slice_n) icsb_pkt_cnt[gi] <= 0;
			else if(icsb_vld_i && icsb_eop_i && chan_ind==gi) icsb_pkt_cnt[gi] <= (kernel_pkt_cnt_vld[gi]) ? icsb_pkt_cnt[gi]+kernel_pkt_cnt_sync[gi]-1 : icsb_pkt_cnt[gi]-1;
			else if(kernel_pkt_cnt_vld[gi]) icsb_pkt_cnt[gi] <= icsb_pkt_cnt[gi]+kernel_pkt_cnt_sync[gi];

			if(!rst_slice_n) pkts_dropped[gi] <= 0;
			else if(pkt_error_rd_en[gi] && pkt_error_slice[gi] && pkt_error_slice_vld[gi]) pkts_dropped[gi] <= pkts_dropped[gi]+1;
		end
	end

	//Tie off unused ports
	if(C_NUM_PORTS < C_MAX_NUM_PORTS) begin
		for(genvar gi=C_NUM_PORTS; gi<C_MAX_NUM_PORTS; gi=gi+1) begin
    	    assign kernel_tready[gi] = 0; 
		end
	end

end else begin : g_dis

    assign axil_awready = '0;
    assign axil_wready = '0;
    assign axil_bresp = '0;
    assign axil_bvalid = '0;
    assign axil_arready = '0;
    assign axil_rdata = '0;
    assign axil_rresp = '0;
    assign axil_rvalid = '0;
    assign icsb_vld = '0;
    assign icsb_chan = '0;
    assign icsb_err = '0;
    assign icsb_eop_mty = '0;
    assign icsb_eop = '0;
    assign icsb_sop = '0;
    assign icsb_data = '0;
    assign wr_notify_vld = '0;
    assign wr_notify_msg = '0;
    assign kernel0_tready = '0;
    assign kernel1_tready = '0;
    assign kernel2_tready = '0;
    assign kernel3_tready = '0;
    assign kernel4_tready = '0;
    assign kernel5_tready = '0;
    assign kernel6_tready = '0;
    assign kernel7_tready = '0;

end 
endgenerate

endmodule
