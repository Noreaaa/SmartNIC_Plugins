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

module xpm_axis_user_async_fifo_wrap #(
   // --------------------------------------------------------------------------
   // Parameters {{{
   // --------------------------------------------------------------------------
   parameter         C_MEMORY_TYPE    = "auto",   // "auto"|"block"|"distributed"|"ultra"
   parameter         C_PACKET_FIFO    = "false",  // "true"|"false"
   parameter integer C_DEPTH          = 32,       // Positive integer
   parameter integer C_WIDTH          = 32,       // Positive integer
   parameter integer C_USER_WIDTH     = 1,       // Positive integer
   parameter integer C_AF_THRESH      = 3,       // Positive integer
   parameter integer C_PFULL_THRESH   = C_DEPTH-C_AF_THRESH // Positive integer
   // Parameters }}}
   // --------------------------------------------------------------------------
)(
   // --------------------------------------------------------------------------
   // Ports {{{
   // --------------------------------------------------------------------------
   // Pkt IFs
   axis_if.slv  axis_in,
   axis_if.mst axis_out,
   //Fifo counts
   output logic [$clog2(C_DEPTH):0] wr_data_count_axis,
   output logic [$clog2(C_DEPTH):0] rd_data_count_axis,
   // Write Control
   output logic prog_full,
   output logic almost_full,
   // Read Control
   output logic prog_empty,
   output logic almost_empty
   // Ports }}}
   // --------------------------------------------------------------------------
);

   // --------------------------------------------------------------------------
   // xpm_fifo_axis: instance {{{
   // --------------------------------------------------------------------------
   xpm_fifo_axis #(
      .CDC_SYNC_STAGES     (2),                  // DECIMAL
      .CLOCKING_MODE       ("independent_clock"),// String
      .ECC_MODE            ("no_ecc"),           // String
      .FIFO_DEPTH          (C_DEPTH),            // DECIMAL
      .FIFO_MEMORY_TYPE    (C_MEMORY_TYPE),      // String
      .PACKET_FIFO         (C_PACKET_FIFO),      // String
      .PROG_EMPTY_THRESH   (5),                  // DECIMAL
      .PROG_FULL_THRESH    (C_PFULL_THRESH),     // DECIMAL
      .RD_DATA_COUNT_WIDTH ($clog2(C_DEPTH)+1),  // DECIMAL
      .RELATED_CLOCKS      (0),                  // DECIMAL
      .TDATA_WIDTH         (C_WIDTH),            // DECIMAL
      .TDEST_WIDTH         (1),                  // DECIMAL
      .TID_WIDTH           (1),                  // DECIMAL
      .TUSER_WIDTH         (C_USER_WIDTH),                  // DECIMAL
      .USE_ADV_FEATURES    ("140E"),             // String
// |   Setting USE_ADV_FEATURES[1]  to 1 enables prog_full flag;    Default value of this bit is 0                       |
// |   Setting USE_ADV_FEATURES[2]  to 1 enables wr_data_count;     Default value of this bit is 0                       |
// |   Setting USE_ADV_FEATURES[3]  to 1 enables almost_full flag;  Default value of this bit is 0                       |
// |   Setting USE_ADV_FEATURES[9]  to 1 enables prog_empty flag;   Default value of this bit is 0                       |
// |   Setting USE_ADV_FEATURES[10] to 1 enables rd_data_count;     Default value of this bit is 0                       |
// |   Setting USE_ADV_FEATURES[11] to 1 enables almost_empty flag; Default value of this bit is 0    
      .WR_DATA_COUNT_WIDTH($clog2(C_DEPTH)+1)    // DECIMAL
   )
   xpm_fifo_axis_inst (

      // Input Packet Ports
      .s_aclk        (axis_in.clk),             // 1-bit input: Slave Interface Clock: All signals on slave
                                               // interface are sampled on the rising edge of this clock.
      .s_aresetn     (axis_in.resetn),          // 1-bit input: Active low asynchronous reset.
      .s_axis_tready (axis_in.tready),          // 1-bit output: TREADY: Indicates that the slave can accept a
                                               // transfer in the current cycle.
      .s_axis_tvalid (axis_in.tvalid),          // 1-bit input: TVALID: Indicates that the master is driving a
                                               // valid transfer. A transfer takes place when both TVALID and
                                               // TREADY are asserted .
      .s_axis_tdata  (axis_in.tdata),           // TDATA_WIDTH-bit input: TDATA: The primary payload that is
                                               // used to provide the data that is passing across the
                                               // interface. The width of the data payload is an integer number
                                               // of bytes.
      .s_axis_tkeep  (axis_in.tkeep),           // TDATA_WIDTH-bit input: TKEEP: The byte qualifier that
                                               // indicates whether the content of the associated byte of TDATA
                                               // is processed as part of the data stream. Associated bytes
                                               // that have the TKEEP byte qualifier deasserted are null bytes
                                               // and can be removed from the data stream. For a 64-bit DATA,
                                               // bit 0 corresponds to the least significant byte on DATA, and
                                               // bit 7 corresponds to the most significant byte. For example:
                                               // KEEP[0] = 1b, DATA[7:0] is not a NULL byte KEEP[7] = 0b,
                                               // DATA[63:56] is a NULL byte .
      .s_axis_tlast  (axis_in.tlast),           // 1-bit input: TLAST: Indicates the boundary of a packet.
      .s_axis_tuser  (axis_in.tuser),           // TUSER_WIDTH-bit input: TUSER: The user-defined sideband
                                               // information that can be transmitted alongside the data
                                               // stream.
      // Unused Input Packet Ports
      .s_axis_tstrb  ('1),                     // TDATA_WIDTH-bit input: TSTRB: The byte qualifier that
                                               // indicates whether the content of the associated byte of TDATA
                                               // is processed as a data byte or a position byte. For a 64-bit
                                               // DATA, bit 0 corresponds to the least significant byte on
                                               // DATA, and bit 0 corresponds to the least significant byte on
                                               // DATA, and bit 7 corresponds to the most significant byte. For
                                               // example: STROBE[0] = 1b, DATA[7:0] is valid STROBE[7] = 0b,
                                               // DATA[63:56] is not valid .
      .s_axis_tdest  (1'b0),                   // TDEST_WIDTH-bit input: TDEST: Provides routing information
                                               // for the data stream.
      .s_axis_tid    (1'b0),                   // TID_WIDTH-bit input: TID: The data stream identifier that
                                               // indicates different streams of data.

      // Output Packet Ports
      .m_aclk        (axis_out.clk),            // 1-bit input: Master Interface Clock: All signals on master
                                               // interface are sampled on the rising edge of this clock.
      .m_axis_tready (axis_out.tready),         // 1-bit input: TREADY: Indicates that the slave can accept a
                                               // transfer in the current cycle.
      .m_axis_tvalid (axis_out.tvalid),         // 1-bit output: TVALID: Indicates that the master is driving a
                                               // valid transfer. A transfer takes place when both TVALID and
                                               // TREADY are asserted .
      .m_axis_tdata  (axis_out.tdata),          // TDATA_WIDTH-bit output: TDATA: The primary payload that is
                                               // used to provide the data that is passing across the
                                               // interface. The width of the data payload is an integer number
                                               // of bytes.
      .m_axis_tkeep  (axis_out.tkeep),          // TDATA_WIDTH-bit output: TKEEP: The byte qualifier that
                                               // indicates whether the content of the associated byte of TDATA
                                               // is processed as part of the data stream. Associated bytes
                                               // that have the TKEEP byte qualifier deasserted are null bytes
                                               // and can be removed from the data stream. For a 64-bit DATA,
                                               // bit 0 corresponds to the least significant byte on DATA, and
                                               // bit 7 corresponds to the most significant byte. For example:
                                               // KEEP[0] = 1b, DATA[7:0] is not a NULL byte KEEP[7] = 0b,
                                               // DATA[63:56] is a NULL byte .
      .m_axis_tlast  (axis_out.tlast),          // 1-bit output: TLAST: Indicates the boundary of a packet.
      .m_axis_tuser  (axis_out.tuser),          				// TUSER_WIDTH-bit output: TUSER: The user-defined sideband
                                               // information that can be transmitted alongside the data
                                               // stream.
      // Unused Output Packet Ports
      .m_axis_tstrb  (),                       // TDATA_WIDTH-bit output: TSTRB: The byte qualifier that
                                               // indicates whether the content of the associated byte of TDATA
                                               // is processed as a data byte or a position byte. For a 64-bit
                                               // DATA, bit 0 corresponds to the least significant byte on
                                               // DATA, and bit 0 corresponds to the least significant byte on
                                               // DATA, and bit 7 corresponds to the most significant byte. For
                                               // example: STROBE[0] = 1b, DATA[7:0] is valid STROBE[7] = 0b,
                                               // DATA[63:56] is not valid .
      .m_axis_tdest  (),                       // TDEST_WIDTH-bit output: TDEST: Provides routing information
                                               // for the data stream.
      .m_axis_tid    (),                       // TID_WIDTH-bit output: TID: The data stream identifier that
                                               // indicates different streams of data.

      // Full and Empty Flags
      .prog_empty_axis  (prog_empty),          // 1-bit output: Programmable Empty- This signal is asserted
                                               // when the number of words in the FIFO is less than or equal to
                                               // the programmable empty threshold value. It is de-asserted
                                               // when the number of words in the FIFO exceeds the programmable
                                               // empty threshold value.
      .almost_empty_axis(almost_empty),        // 1-bit output: Almost Empty : When asserted, this signal
                                               // indicates that only one more read can be performed before the
                                               // FIFO goes to empty.

      .prog_full_axis   (prog_full),           // 1-bit output: Programmable Full: This signal is asserted when
                                               // the number of words in the FIFO is greater than or equal to
                                               // the programmable full threshold value. It is de-asserted when
                                               // the number of words in the FIFO is less than the programmable
                                               // full threshold value.
      .almost_full_axis (almost_full),         // 1-bit output: Almost Full: When asserted, this signal
                                               // indicates that only one more write can be performed before
                                               // the FIFO is full.

      // Unused Ports
      .dbiterr_axis     (),                    // 1-bit output: Double Bit Error- Indicates that the ECC
                                               // decoder detected a double-bit error and data in the FIFO core
                                               // is corrupted.
      .sbiterr_axis     (),                    // 1-bit output: Single Bit Error- Indicates that the ECC
                                               // decoder detected and fixed a single-bit error.

      .rd_data_count_axis(rd_data_count_axis), // RD_DATA_COUNT_WIDTH-bit output: Read Data Count- This bus
                                               // indicates the number of words available for reading in the
                                               // FIFO.
      .wr_data_count_axis(wr_data_count_axis), // WR_DATA_COUNT_WIDTH-bit output: Write Data Count: This bus
                                               // indicates the number of words written into the FIFO.
      .injectdbiterr_axis(1'b0),               // 1-bit input: Double Bit Error Injection- Injects a double bit
                                               // error if the ECC feature is used.
      .injectsbiterr_axis(1'b0)                // 1-bit input: Single Bit Error Injection- Injects a single bit
                                               // error if the ECC feature is used.

   ); //}}}
   // --------------------------------------------------------------------------

endmodule
