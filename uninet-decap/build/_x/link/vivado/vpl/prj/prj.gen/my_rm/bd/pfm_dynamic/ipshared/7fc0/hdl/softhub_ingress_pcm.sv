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

module softhub_ingress_pcm #(
    parameter integer C_KERNEL_DATA_W = 512,
    parameter integer C_ICSB_CHAN_W = 1,
    parameter integer C_ICSB_ROUTE = 0
) (
   // Kernel In Bus interface
   axis_nou_if.slv         kernel_in,
   // Kernel Out Bus interface
   axis_if.mst         kernel_out,
   // Barrier pkt and insertion
   input  logic    [511:0] barrier_pkt,
   input  logic            ins_barrier_pkt,
   // Packet info
   output logic            pkt_error
);

   //===========================================================================
   // Parameters 
   //===========================================================================
   localparam integer LP_PSEUDO_HDR_SIZE  = $bits(ks_ef100_net_cap_normal_metadata_t);
   localparam integer LP_NON_PH_DATA_SIZE = C_KERNEL_DATA_W - LP_PSEUDO_HDR_SIZE;

   //===========================================================================
   // Types 
   //===========================================================================
   typedef struct packed {
      logic                                   tvalid;
      logic                                   tlast;
      logic                                   sop;
      logic                                   barrier;
      logic                                   tkeep_err;
      logic     [$clog2(C_KERNEL_DATA_W/8):0] in_byte_cnt;
      logic [$bits(di_data_ph.ch_length)-1:0] pkt_length;
      logic [$bits(di_data_ph.ch_length)-1:0] cur_length;
      logic                                   active_pkt;
      logic                                   err_done;
      logic             [C_KERNEL_DATA_W-1:0] tdata;
      logic         [(C_KERNEL_DATA_W/8)-1:0] tkeep;
      logic             [C_ICSB_CHAN_W-1:0]  icsb_chan;
   } t_kernel_stg1;

   //===========================================================================
   // Signals
   //===========================================================================
   // Input Assignments 
   logic                                    tkeep_error_lw;
   logic                                    tkeep_error_hw;
   logic                                    tkeep_error;
   logic    [$clog2(C_KERNEL_DATA_W/8)-1:0] kernel_in_byte_count_lw;
   logic    [$clog2(C_KERNEL_DATA_W/8)-1:0] kernel_in_byte_count_hw;
   logic      [$clog2(C_KERNEL_DATA_W/8):0] kernel_in_byte_count;
   logic              [C_KERNEL_DATA_W-1:0] barrier_pkt_i;
   ks_ef100_net_cap_normal_metadata_t       di_data_ph;
   logic          [LP_NON_PH_DATA_SIZE-1:0] di_data_pkt;

   // Pipeline Control 
   logic                                    pipe_shift_en;
   logic                                    kernel_in_sop;
   logic                                    ins_barrier_done;

   // Stage1 Pipeline Control
   t_kernel_stg1                            kernel_stg1;
   logic                                    stg1_pkt_count_error;
   logic                                    stg1_err_flag;

   //===========================================================================
   // Input Assignments 
   //===========================================================================
   generate
   if(C_KERNEL_DATA_W==512) begin : GEN_DATA_WIDTH_512
      //========================================================================
      // 512 Bit
      //========================================================================
      assign tkeep_error_hw          = '0;
      assign kernel_in_byte_count_lw = '0;
      assign kernel_in_byte_count_hw = '0;
      countones_64b count_ones_tkeep_lw (
         .data  (kernel_in.tkeep),
         .count ({tkeep_error_lw, kernel_in_byte_count})
      );
      assign barrier_pkt_i           = barrier_pkt;
      assign tkeep_error             = tkeep_error_lw |
                                       (~kernel_in_byte_count[6] &&
                                        ~kernel_in.tlast);
   
   end else begin                 : GEN_DATA_WIDTH_1024
      //========================================================================
      // 1024 Bit
      //========================================================================
      countones_64b count_ones_tkeep_lw (
         .data (kernel_in.tkeep[63:0]),
         .count({tkeep_error_lw, kernel_in_byte_count_lw})
      );
      countones_64b count_ones_tkeep_hw(
         .data (kernel_in.tkeep[127:64]),
         .count({tkeep_error_hw, kernel_in_byte_count_hw})
      );
      assign kernel_in_byte_count    = kernel_in_byte_count_lw+
                                       kernel_in_byte_count_hw;
      assign tkeep_error             = kernel_in.tvalid && 
                                       (tkeep_error_lw |
                                       tkeep_error_hw | 
                                       (~kernel_in_byte_count_lw[6] && //< 7'd64 
                                         kernel_in_byte_count_hw != 0) |
                                       (~kernel_in_byte_count_hw[6] &&
                                        ~kernel_in.tlast));
      assign barrier_pkt_i           = {{512{1'b0}}, barrier_pkt};
   end
   endgenerate
   
   assign {di_data_pkt, di_data_ph} = kernel_in.tdata;


   //===========================================================================
   // Pipeline Control 
   //===========================================================================

   // Pipeline Shift Enable
   //    - Only pause pipeline if kernel_out.tvalid & not ready,
   //      as must hold data when valid and not ready,
   //      otherwise pipeline advances
   //    - Same as saying, advance if ready, or not valid
   assign pipe_shift_en       = ~kernel_out.tvalid |
                                 kernel_out.tready;

   // Kernel_in Ready
   //    - Not ready if ~pipe_shift_en
   //    - Not ready if inserting barrier packet
   assign kernel_in.tready    = pipe_shift_en &
                                ~ins_barrier_pkt &
                                ~ins_barrier_done;

   // Kernel_in SOP
   //    - Reset to 1                 , next valid cycle is sop
   //    - Clear if valid and not last, next valid cycle is not sop
   //    - Set   if valid and     last, next valid cycle will be sop
   always @(posedge kernel_in.clk) begin
      if (!kernel_in.resetn) begin
         kernel_in_sop <= 1'b1;
      end else 
      if ((kernel_in.tready && kernel_in.tvalid) || ins_barrier_pkt) begin
         if (kernel_in.tlast || ins_barrier_pkt) begin
            kernel_in_sop <= 1'b1;
         end else begin
            kernel_in_sop <= 1'b0;
         end
      end
   end

   // Barrier Packet Done
   //    - ins_barrier_pkt will be held for many cycles
   //    - Only send 1 barrier packet, immediately
   //    - The done signal will be used to hold outputs low
   //    - The done signal will be set on the cycle that the barrier pkt
   //      is inserted
   always @(posedge kernel_in.clk) begin
      if (!kernel_in.resetn) begin
         ins_barrier_done <= 1'b0;
      end else 
      if (pipe_shift_en) begin
         if (ins_barrier_pkt) begin
            ins_barrier_done <= 1'b1;
         end else begin
            ins_barrier_done <= 1'b0;
         end
      end
   end
  
   //===========================================================================
   // Stage 1 Pipeline Control 
   //===========================================================================

   // Seperate always block for control, allows removing reset for data path
   always @(posedge kernel_in.clk) begin
      if (!kernel_in.resetn) begin
         kernel_stg1.tvalid       <= '0;
         kernel_stg1.tlast        <= '0;
         kernel_stg1.sop          <= '0;
         kernel_stg1.barrier      <= '0;
         kernel_stg1.tkeep_err    <= '0;
         kernel_stg1.in_byte_cnt  <= '0;
         kernel_stg1.pkt_length   <= '0;
         kernel_stg1.cur_length   <= '0;
         kernel_stg1.active_pkt   <= '0;
         kernel_stg1.err_done     <= '0;
         kernel_stg1.icsb_chan    <= '0;
      end else 
      if (pipe_shift_en) begin
         if (ins_barrier_pkt && !ins_barrier_done) begin
            kernel_stg1.tvalid      <= 1'b1;
            kernel_stg1.tlast       <= 1'b1;
            kernel_stg1.sop         <= '0;
            kernel_stg1.barrier     <= 1'b1;
            kernel_stg1.tkeep_err   <= '0;
            kernel_stg1.in_byte_cnt <= '0;
            kernel_stg1.pkt_length  <= '0;
            kernel_stg1.cur_length  <= '0;
            kernel_stg1.active_pkt  <= '0;
            kernel_stg1.err_done    <= '0;
            kernel_stg1.icsb_chan   <= '0;
         end else if (ins_barrier_done) begin
            kernel_stg1.tvalid      <= '0;
            kernel_stg1.tlast       <= '0;
            kernel_stg1.sop         <= '0;
            kernel_stg1.barrier     <= 1'b1;
            kernel_stg1.tkeep_err   <= '0;
            kernel_stg1.in_byte_cnt <= '0;
            kernel_stg1.pkt_length  <= '0;
            kernel_stg1.cur_length  <= '0;
            kernel_stg1.active_pkt  <= '0;
            kernel_stg1.err_done    <= '0;
            kernel_stg1.icsb_chan   <= '0;
         end else begin
            kernel_stg1.tvalid      <= kernel_in.tvalid;
            kernel_stg1.tlast       <= kernel_in.tlast;
            kernel_stg1.sop         <= kernel_in_sop;
            kernel_stg1.barrier     <= 1'b0;
            kernel_stg1.tkeep_err   <= tkeep_error;
            kernel_stg1.in_byte_cnt <= kernel_in_byte_count;
            kernel_stg1.pkt_length  <= kernel_stg1.pkt_length;
            kernel_stg1.cur_length  <= kernel_stg1.cur_length;
            kernel_stg1.active_pkt  <= kernel_stg1.active_pkt;
            kernel_stg1.err_done    <= kernel_stg1.err_done;
            kernel_stg1.icsb_chan   <= kernel_stg1.icsb_chan;
            if (kernel_in.tvalid) begin
               if (kernel_in_sop) begin
                  kernel_stg1.pkt_length  <= di_data_ph.ch_length;
                  kernel_stg1.cur_length  <= kernel_in_byte_count;
                  kernel_stg1.active_pkt  <= ~kernel_in.tlast;
                  kernel_stg1.err_done    <= '0;
                  kernel_stg1.icsb_chan   <= di_data_ph.ch_route_rdp_out_host;
               end else begin
                  kernel_stg1.cur_length  <= kernel_stg1.cur_length+
                                             kernel_in_byte_count;
                  kernel_stg1.active_pkt  <= ~kernel_in.tlast;
                  kernel_stg1.err_done    <= kernel_stg1.err_done |
                                             stg1_err_flag;
               end
            end   
         end
      end
   end
   
   //Error flags
   assign stg1_pkt_count_err = (kernel_stg1.cur_length > 
                                kernel_stg1.pkt_length) || 
                              ((kernel_stg1.cur_length != 
                                kernel_stg1.pkt_length) && 
                                kernel_stg1.tlast && 
                                kernel_stg1.tvalid);
   assign stg1_err_flag      = (kernel_stg1.tkeep_err || 
                                stg1_pkt_count_err) && 
                               !kernel_stg1.err_done; 
   

   //===========================================================================
   // Stage 1 Pipeline Data 
   //===========================================================================

   // Sperate always block for data path
   // For hard vs soft, should have ifdef to include reset for hard, 
   // remove for soft, reset removed for now
   always @(posedge kernel_in.clk) begin
      //if (!kernel_in.resetn) begin
      //   kernel_out.tdata <= '0;
      //   kernel_out.tkeep <= '0;
      //end else
      if (pipe_shift_en) begin
         if (ins_barrier_pkt && !ins_barrier_done) begin
            kernel_stg1.tdata <= barrier_pkt_i;
            kernel_stg1.tkeep <= {C_KERNEL_DATA_W{1'b1}};
         end else begin
            kernel_stg1.tdata <= kernel_in.tdata;
            kernel_stg1.tkeep <= kernel_in.tkeep;
         end
      end
   end

   //===========================================================================
   // Output Assignments
   //===========================================================================
   assign kernel_out.tvalid =  kernel_stg1.tvalid &
                              ~kernel_stg1.err_done;
   assign kernel_out.tlast  =  kernel_stg1.tlast |
                               stg1_err_flag;
   assign kernel_out.tkeep  =  kernel_stg1.tkeep;

   assign kernel_out.tdata = kernel_stg1.tdata;

   generate 
    if(C_ICSB_ROUTE == 1) begin
        assign kernel_out.tuser  =  kernel_stg1.icsb_chan;
    end else begin
        assign kernel_out.tuser = {C_ICSB_CHAN_W{1'b0}};
    end
   endgenerate

   assign pkt_error         =  stg1_err_flag;
   
endmodule
