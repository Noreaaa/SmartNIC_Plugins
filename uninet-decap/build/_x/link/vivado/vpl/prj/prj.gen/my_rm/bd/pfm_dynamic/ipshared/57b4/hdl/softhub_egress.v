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

module softhub_egress #(
    parameter integer C_EN = 1,
    parameter integer C_REG_IO = 1,
    parameter integer C_MSG_NUM_WORD = 2,
    parameter integer C_NUM_PORTS = 1,
    parameter integer C_NUM_CHAN_PER_PORT = 1, //Only support single channel for now
    parameter integer C_FIFO_DEPTH = 256,
    parameter integer C_AXIL_ADDR_W = 12,
    parameter integer C_AXIL_DATA_W = 32,
    parameter integer C_KERNEL_DATA_W = 512,
    parameter integer C_SLICE_DATA_W = 512,
    parameter integer C_CREDIT_UNITS = 512,
    parameter integer C_NUM_PIPELINE = 8
) (
    input  wire                                     clk_plugin,
    input  wire                                     rst_plugin_n,
    input  wire                                     clk_slice,
    input  wire                                     rst_slice_n,
    // AXIL CSR interface
    input  wire				                        axil_aclk,
    input  wire				                        axil_aresetn,
    input  wire				    [C_AXIL_ADDR_W-1:0] axil_awaddr,
    input  wire				                  [2:0] axil_awprot,
    input  wire				                        axil_awvalid,
    output wire				                        axil_awready,
    input  wire				    [C_AXIL_DATA_W-1:0] axil_wdata,
    input  wire				[(C_AXIL_DATA_W/8)-1:0] axil_wstrb,
    input  wire				                        axil_wvalid,
    output wire				                        axil_wready,
    output wire				                  [1:0] axil_bresp,
    output wire				                        axil_bvalid,
    input  wire				                        axil_bready,
    input  wire				    [C_AXIL_ADDR_W-1:0] axil_araddr,
    input  wire				                  [2:0] axil_arprot,
    input  wire				                        axil_arvalid,
    output wire				                        axil_arready,
    output wire				    [C_AXIL_DATA_W-1:0] axil_rdata,
    output wire				                  [1:0] axil_rresp,
    output wire				                        axil_rvalid,
    input  wire				                        axil_rready,
    // Slice data interface
    output wire                     [C_NUM_PORTS-1:0] icsb_af,
    input  wire                                     icsb_vld,
    input  wire             [$clog2(C_NUM_PORTS)-1:0] icsb_chan,
    input  wire 			   				  [1:0] icsb_err,
    input  wire		   [$clog2(C_SLICE_DATA_W/8)-1:0] icsb_eop_mty,
    input  wire										icsb_eop,
    input  wire										icsb_sop,
    input  wire 			   [C_SLICE_DATA_W-1:0] icsb_data,
    // Slice DCM Message interface
    input  wire                                     dcm_af,
    output wire                                     dcm_vld,
    output wire                               [3:0] dcm_mtype,
    output wire                               	    dcm_meop,
    output wire                               	    dcm_msop,
    output wire                				 [15:0] dcm_mdata,
    // Kernel Bus interface
    input  wire                                     kernel0_tready,
    output wire                                     kernel0_tvalid,
    output wire 			  [C_KERNEL_DATA_W-1:0] kernel0_tdata,
    output wire				[C_KERNEL_DATA_W/8-1:0] kernel0_tkeep,
    output wire										kernel0_tlast
);

softhub_egress_core #(
    .C_EN					(C_EN		),
    .C_REG_IO				(C_REG_IO	),
    .C_MSG_NUM_WORD			(C_MSG_NUM_WORD	),
    .C_NUM_PORTS			(C_NUM_PORTS		), 
    .C_NUM_CHAN_PER_PORT	(C_NUM_CHAN_PER_PORT		), 
    .C_FIFO_DEPTH			(C_FIFO_DEPTH	),
    .C_AXIL_ADDR_W			(C_AXIL_ADDR_W	),
    .C_AXIL_DATA_W			(C_AXIL_DATA_W	),
    .C_SLICE_DATA_W			(C_SLICE_DATA_W	),
    .C_KERNEL_DATA_W		(C_KERNEL_DATA_W),
    .C_CREDIT_UNITS			(C_CREDIT_UNITS),
    .C_NUM_PIPELINE			(C_NUM_PIPELINE)
) softhub_egress_core_i (
    .clk_plugin				(clk_plugin				),
    .rst_plugin_n			(rst_plugin_n			),
    .clk_slice				(clk_slice				),
    .rst_slice_n			(rst_slice_n			),
    .axil_aclk				(axil_aclk				),
    .axil_aresetn			(axil_aresetn			),
    .axil_awaddr			(axil_awaddr			),
    .axil_awprot			(axil_awprot			),
    .axil_awvalid			(axil_awvalid			),
    .axil_awready			(axil_awready			),
    .axil_wdata				(axil_wdata				),
    .axil_wstrb				(axil_wstrb				),
    .axil_wvalid			(axil_wvalid			),
    .axil_wready			(axil_wready			),
    .axil_bresp				(axil_bresp				),
    .axil_bvalid			(axil_bvalid			),
    .axil_bready			(axil_bready			),
    .axil_araddr			(axil_araddr			),
    .axil_arprot			(axil_arprot			),
    .axil_arvalid			(axil_arvalid			),
    .axil_arready			(axil_arready			),
    .axil_rdata				(axil_rdata				),
    .axil_rresp				(axil_rresp				),
    .axil_rvalid			(axil_rvalid			),
    .axil_rready			(axil_rready			),
    .icsb_af				(icsb_af				),
    .icsb_vld				(icsb_vld				),
    .icsb_chan				(icsb_chan				),
    .icsb_err				(icsb_err				),
    .icsb_eop_mty			(icsb_eop_mty			),
    .icsb_eop				(icsb_eop				),
    .icsb_sop				(icsb_sop				),
    .icsb_data				(icsb_data				),
    .dcm_af					(dcm_af					),
    .dcm_vld				(dcm_vld				),
    .dcm_mtype				(dcm_mtype				),
    .dcm_meop				(dcm_meop				),
    .dcm_msop				(dcm_msop				),
    .dcm_mdata				(dcm_mdata				),
    .kernel0_tready			(kernel0_tready			),
    .kernel0_tvalid			(kernel0_tvalid			),
    .kernel0_tdata			(kernel0_tdata			),
    .kernel0_tkeep			(kernel0_tkeep			),
    .kernel0_tlast			(kernel0_tlast			)
);
endmodule
