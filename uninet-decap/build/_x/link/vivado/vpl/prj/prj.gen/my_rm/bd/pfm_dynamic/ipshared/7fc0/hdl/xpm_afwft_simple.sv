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

module xpm_afwft_simple #(
   // --------------------------------------------------------------------------
   // Parameters {{{
   // --------------------------------------------------------------------------
   parameter         C_MEMORY_TYPE      = "auto",    // "auto"|"block"|"distributed"|"ultra"
   parameter integer C_DEPTH            = 32,        // Positive integer
   parameter integer C_WIDTH            = 32,        // Positive integer
   parameter integer C_FULL_THRESH      = C_DEPTH-5, // Positive integer
   parameter integer C_EMPTY_THRESH     = 5,         // Positive integer
   parameter integer C_DATA_COUNT_WIDTH = $clog2(C_DEPTH),
   parameter integer C_RD_WIDTH         = C_WIDTH
   // Parameters }}}
   // --------------------------------------------------------------------------
)(
   // --------------------------------------------------------------------------
   // Ports {{{
   // --------------------------------------------------------------------------
   // Clock / Reset
   input  logic                          I_RST,
   input  logic                          I_WR_CLK,
   input  logic                          I_RD_CLK,
   // Write
   output logic                          O_WR_OVERFLOW,
   output logic                          O_WR_READY,
   output logic                          O_WR_PFULL,
   output logic                          O_WR_AFULL,
   output logic                          O_WR_FULL,
   output logic [C_DATA_COUNT_WIDTH-1:0] O_WR_DATA_COUNT,
   input  logic                          I_WR_EN,
   input  logic            [C_WIDTH-1:0] I_WR_DAT,
   // Read
   output logic                          O_RD_UNDERFLOW,
   output logic                          O_RD_READY,
   output logic                          O_RD_DAT_VLD,
   output logic         [C_RD_WIDTH-1:0] O_RD_DAT,
   output logic                          O_RD_PEMPTY,
   output logic                          O_RD_AEMPTY,
   output logic                          O_RD_EMPTY,
   output logic [C_DATA_COUNT_WIDTH-1:0] O_RD_DATA_COUNT,
   input  logic                          I_RD_EN
   // Ports }}}
   // --------------------------------------------------------------------------
);
   // --------------------------------------------------------------------------
   // Signals {{{
   // --------------------------------------------------------------------------
   logic                       data_valid_unused;
   logic                       dbiterr_unused;
   logic                       sbiterr_unused;
   logic                       wr_ack_unused;

   logic                       rd_rst_busy;
   logic                       wr_rst_busy;
   // Signals }}}
   // --------------------------------------------------------------------------

   // --------------------------------------------------------------------------
   // Startup protection {{{
   // --------------------------------------------------------------------------
   // Ignore the enable inputs into the XPM FIFO until the XPM Reset procedure
   // is done. This avoids issues like 'X' at startup on the Enables which will
   // put the XPM FIFO into a bad state.
   logic wr_en;
   logic wr_rst_busy_d1;
   logic wr_rst_done = 1'b0;
   always @(posedge I_WR_CLK) begin
      if (I_RST || wr_rst_busy) begin
         wr_rst_done <= 1'b0;
      end
      wr_rst_busy_d1 <= wr_rst_busy;
      if (wr_rst_busy_d1 & ~wr_rst_busy) begin
         wr_rst_done <= 1'b1;
      end
   end
   assign wr_en = wr_rst_done & I_WR_EN;

   logic rd_en;
   logic rd_rst_busy_d1;
   logic rd_rst_done = 1'b0;
   always @(posedge I_RD_CLK) begin
      if (I_RST || rd_rst_busy) begin
         rd_rst_done <= 1'b0;
      end
      rd_rst_busy_d1 <= rd_rst_busy;
      if (rd_rst_busy_d1 & ~rd_rst_busy) begin
         rd_rst_done <= 1'b1;
      end
   end
   assign rd_en = rd_rst_done & I_RD_EN;

   // Reset control
   const logic [3:0] C_FSM_NORMAL                 = 4'b0001;
   const logic [3:0] C_FSM_IN_RESET               = 4'b0010;
   const logic [3:0] C_FSM_RESET_RELEASED         = 4'b0100;
   const logic [3:0] C_FSM_RESET_REASSERTED_EARLY = 4'b1000;

   logic       fifo_rst_wr_clk;
   logic       fifo_wr_rst_busy;
   logic [3:0] rst_fsm = C_FSM_NORMAL;

   // FIFO Reset {{{
   // Filter out multiple resets until wr_rst_busy is asserted
   always @(posedge I_WR_CLK) begin
      case (rst_fsm)
         C_FSM_NORMAL: begin
            fifo_rst_wr_clk <= I_RST;
            wr_rst_busy     <= fifo_wr_rst_busy;
            if (I_RST) begin
               rst_fsm <= C_FSM_IN_RESET;
            end
         end

         C_FSM_IN_RESET: begin
            fifo_rst_wr_clk <= I_RST;
            wr_rst_busy     <= fifo_wr_rst_busy;
            if (~I_RST) begin
               rst_fsm <= C_FSM_RESET_RELEASED;
            end
         end

         C_FSM_RESET_RELEASED: begin
            fifo_rst_wr_clk <= 1'b0; // keep @ 0 until wr_rst_busy de-activates.
            wr_rst_busy     <= 1'b1;
            if (fifo_wr_rst_busy && I_RST) begin
               rst_fsm <= C_FSM_RESET_REASSERTED_EARLY;
            end else if (~fifo_wr_rst_busy && I_RST) begin
               rst_fsm         <= C_FSM_IN_RESET;
               fifo_rst_wr_clk <= 1'b1;
            end else if (~fifo_wr_rst_busy && ~I_RST) begin
               rst_fsm     <= C_FSM_NORMAL;
               wr_rst_busy <= fifo_wr_rst_busy;
            end
         end

         C_FSM_RESET_REASSERTED_EARLY: begin
            fifo_rst_wr_clk <= 1'b0;
            wr_rst_busy     <= 1'b1;
            if (~fifo_wr_rst_busy) begin
               rst_fsm         <= C_FSM_IN_RESET;
               fifo_rst_wr_clk <= 1'b1;
            end
         end

         default: begin
            fifo_rst_wr_clk <= I_RST;
            wr_rst_busy     <= fifo_wr_rst_busy;
         end

      endcase
   end // FIFO Reset}}}
   
   // Startup protection }}}
   // --------------------------------------------------------------------------

   // --------------------------------------------------------------------------
   // xpm_fifo_sync: instance {{{
   // --------------------------------------------------------------------------
   xpm_fifo_async # (
      .FIFO_MEMORY_TYPE    (C_MEMORY_TYPE),
      .ECC_MODE            ("no_ecc"),
      .RELATED_CLOCKS      (0),
      .FIFO_WRITE_DEPTH    (C_DEPTH),
      .WRITE_DATA_WIDTH    (C_WIDTH),
      .WR_DATA_COUNT_WIDTH (C_DATA_COUNT_WIDTH),
      .PROG_FULL_THRESH    (C_FULL_THRESH),
      .FULL_RESET_VALUE    (0),
      .USE_ADV_FEATURES    ("0F0F"),
      .READ_MODE           ("fwft"),
      .FIFO_READ_LATENCY   (0),
      .READ_DATA_WIDTH     (C_RD_WIDTH),
      .RD_DATA_COUNT_WIDTH (C_DATA_COUNT_WIDTH),
      .PROG_EMPTY_THRESH   (C_EMPTY_THRESH),
      .DOUT_RESET_VALUE    ("0"),
      .CDC_SYNC_STAGES     (2),
      .WAKEUP_TIME         (0)
) xpm_fifo_async_inst (
      .rst            (fifo_rst_wr_clk),
      .wr_clk         (I_WR_CLK),
      .wr_en          (wr_en),
      .din            (I_WR_DAT),
      .full           (O_WR_FULL),
      .overflow       (O_WR_OVERFLOW),
      .prog_full      (O_WR_PFULL),
      .wr_data_count  (O_WR_DATA_COUNT),
      .almost_full    (O_WR_AFULL),
      .wr_ack         (wr_ack_unused),
      .wr_rst_busy    (fifo_wr_rst_busy),
      .rd_clk         (I_RD_CLK),
      .rd_en          (rd_en),
      .dout           (O_RD_DAT),
      .empty          (O_RD_EMPTY),
      .underflow      (O_RD_UNDERFLOW),
      .rd_rst_busy    (rd_rst_busy),
      .prog_empty     (O_RD_PEMPTY),
      .rd_data_count  (O_RD_DATA_COUNT),
      .almost_empty   (O_RD_AEMPTY),
      .data_valid     (data_valid_unused),
      .sleep          (1'b0),
      .injectsbiterr  (1'b0),
      .injectdbiterr  (1'b0),
      .sbiterr        (sbiterr_unused),
      .dbiterr        (dbiterr_unused)
   ); //}}}
   // --------------------------------------------------------------------------

   // --------------------------------------------------------------------------
   // Assignments {{{
   // --------------------------------------------------------------------------
   assign O_WR_READY   = ~wr_rst_busy;
   assign O_RD_READY   = ~rd_rst_busy;
   assign O_RD_DAT_VLD = ~O_RD_EMPTY & ~rd_rst_busy;
   // Assignments }}}
   // --------------------------------------------------------------------------
endmodule

