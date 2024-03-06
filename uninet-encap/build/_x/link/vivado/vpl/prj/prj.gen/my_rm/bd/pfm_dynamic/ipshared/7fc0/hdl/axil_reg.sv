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

module axil_reg #(
   parameter int C_AXIL_DATA_WIDTH  = 32,
   parameter int C_AXIL_ADDR_WIDTH  = 32
) (
   // Register Read Control
   output logic                                              O_REG_RD_VLD,
   output logic                      [C_AXIL_ADDR_WIDTH-1:0] O_REG_RD_ADR,
   input  logic                                              I_REG_RD_DONE,
   input  logic                                        [1:0] I_REG_RD_RSP,
   input  logic                      [C_AXIL_DATA_WIDTH-1:0] I_REG_RD_DAT,
   // Register Write Control
   output logic                                              O_REG_WR_VLD,
   output logic                      [C_AXIL_ADDR_WIDTH-1:0] O_REG_WR_ADR,
   output logic                  [(C_AXIL_DATA_WIDTH/8)-1:0] O_REG_WR_BE,
   output logic                      [C_AXIL_DATA_WIDTH-1:0] O_REG_WR_DAT,
   input  logic                                              I_REG_WR_DONE,
   input  logic                                        [1:0] I_REG_WR_RSP,
   // AXI-Lite Slave Interface
   axil_if.slv                                               AXIL_IF
);
   
   // --------------------------------------------------------------------------
   // Parameters
   // --------------------------------------------------------------------------

   // --------------------------------------------------------------------------
   // Signals
   // --------------------------------------------------------------------------
   logic                         wr_rdy;
   logic                         wr_wait;
   logic                         rd_wait;
   // --------------------------------------------------------------------------

   // --------------------------------------------------------------------------
   // Write {{{
   // --------------------------------------------------------------------------
   always @(posedge AXIL_IF.clk) begin
      if (!AXIL_IF.aresetn) begin
         wr_rdy         <= '0;
         wr_wait        <= '0;
         O_REG_WR_VLD   <= '0;
         O_REG_WR_ADR   <= '0;
         O_REG_WR_BE    <= '0;
         O_REG_WR_DAT   <= '0;
         AXIL_IF.bvalid <= '0;
         AXIL_IF.bresp  <= '0;
      end else begin
         // Defaults
         wr_rdy         <= 1'b0;
         wr_wait        <= wr_wait;
         O_REG_WR_VLD   <= 1'b0;
         // Hold to prevent needing registered copy in user register code
         O_REG_WR_ADR   <= O_REG_WR_ADR;
         O_REG_WR_BE    <= O_REG_WR_BE;
         O_REG_WR_DAT   <= O_REG_WR_DAT;
         AXIL_IF.bvalid <= '0;
         AXIL_IF.bresp  <= '0;
         if (!wr_wait && !wr_rdy && AXIL_IF.awvalid && AXIL_IF.wvalid) begin
            wr_rdy         <= 1'b1;
            wr_wait        <= 1'b1;
            O_REG_WR_VLD   <= 1'b1;
            O_REG_WR_ADR   <= AXIL_IF.awaddr;
            O_REG_WR_BE    <= AXIL_IF.wstrb;
            O_REG_WR_DAT   <= AXIL_IF.wdata;
         end else if (I_REG_WR_DONE) begin
            AXIL_IF.bvalid <= 1'b1;
            AXIL_IF.bresp  <= I_REG_WR_RSP;
            O_REG_WR_ADR   <= '0;
            O_REG_WR_BE    <= '0;
            O_REG_WR_DAT   <= '0;
         end else if (AXIL_IF.bvalid) begin
            if (!AXIL_IF.bready) begin
               AXIL_IF.bvalid <= AXIL_IF.bvalid;
               AXIL_IF.bresp  <= AXIL_IF.bresp;
            end else begin
               wr_wait        <= 1'b0;
            end
         end
      end 
   end 
   assign AXIL_IF.awready = wr_rdy;
   assign AXIL_IF.wready  = wr_rdy;
   // Write }}}
   // --------------------------------------------------------------------------

   // --------------------------------------------------------------------------
   // Read {{{
   // --------------------------------------------------------------------------
   always @(posedge AXIL_IF.clk) begin
      if (!AXIL_IF.aresetn) begin
         AXIL_IF.arready <= '0;
         rd_wait         <= '0;
         O_REG_RD_VLD    <= '0;
         O_REG_RD_ADR    <= '0;
         AXIL_IF.rvalid  <= '0;
         AXIL_IF.rresp   <= '0;
         AXIL_IF.rdata   <= '0;
      end else begin
         // Defaults
         AXIL_IF.arready <= '0;
         rd_wait         <= rd_wait;
         O_REG_RD_VLD    <= '0;
         O_REG_RD_ADR    <= '0;
         AXIL_IF.rvalid  <= '0;
         AXIL_IF.rresp   <= '0;
         AXIL_IF.rdata   <= '0;
         if (!rd_wait && !AXIL_IF.arready && AXIL_IF.arvalid) begin
            AXIL_IF.arready <= 1'b1;
            rd_wait         <= 1'b1;
            O_REG_RD_VLD    <= 1'b1;
            O_REG_RD_ADR    <= AXIL_IF.araddr;
         end else if (I_REG_RD_DONE) begin
            AXIL_IF.rvalid  <= 1'b1;
            AXIL_IF.rresp   <= I_REG_RD_RSP;
            AXIL_IF.rdata   <= I_REG_RD_DAT;
         end else if (AXIL_IF.rvalid) begin
            if (!AXIL_IF.rready) begin
               AXIL_IF.rvalid  <= AXIL_IF.rvalid;
               AXIL_IF.rresp   <= AXIL_IF.rresp;
               AXIL_IF.rdata   <= AXIL_IF.rdata;
            end else begin
               rd_wait        <= 1'b0;
            end
         end
      end 
   end 
   // Read }}}
   // --------------------------------------------------------------------------

endmodule
