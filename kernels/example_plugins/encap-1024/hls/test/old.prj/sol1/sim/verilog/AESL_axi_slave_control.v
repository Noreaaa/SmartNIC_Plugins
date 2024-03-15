// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2021.1 (64-bit)
// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// ==============================================================

`timescale 1 ns / 1 ps

module AESL_axi_slave_control (
    clk,
    reset,
    TRAN_s_axi_control_AWADDR,
    TRAN_s_axi_control_AWVALID,
    TRAN_s_axi_control_AWREADY,
    TRAN_s_axi_control_WVALID,
    TRAN_s_axi_control_WREADY,
    TRAN_s_axi_control_WDATA,
    TRAN_s_axi_control_WSTRB,
    TRAN_s_axi_control_ARADDR,
    TRAN_s_axi_control_ARVALID,
    TRAN_s_axi_control_ARREADY,
    TRAN_s_axi_control_RVALID,
    TRAN_s_axi_control_RREADY,
    TRAN_s_axi_control_RDATA,
    TRAN_s_axi_control_RRESP,
    TRAN_s_axi_control_BVALID,
    TRAN_s_axi_control_BREADY,
    TRAN_s_axi_control_BRESP,
    TRAN_control_read_data_finish,
    TRAN_control_start_in,
    TRAN_control_idle_in,
    TRAN_control_ready_in,
    TRAN_control_done_in,
    TRAN_control_transaction_done_in
    );

//------------------------Parameter----------------------
`define TV_OUT_latch_0 "../tv/rtldatafile/rtl.pkt_fwd.autotvout_latch_0.dat"
`define TV_OUT_latch_1 "../tv/rtldatafile/rtl.pkt_fwd.autotvout_latch_1.dat"
`define TV_OUT_latch_2 "../tv/rtldatafile/rtl.pkt_fwd.autotvout_latch_2.dat"
`define TV_OUT_latch_3 "../tv/rtldatafile/rtl.pkt_fwd.autotvout_latch_3.dat"
`define TV_OUT_latch_4 "../tv/rtldatafile/rtl.pkt_fwd.autotvout_latch_4.dat"
`define TV_OUT_latch_5 "../tv/rtldatafile/rtl.pkt_fwd.autotvout_latch_5.dat"
`define TV_OUT_latch_6 "../tv/rtldatafile/rtl.pkt_fwd.autotvout_latch_6.dat"
`define TV_OUT_latch_7 "../tv/rtldatafile/rtl.pkt_fwd.autotvout_latch_7.dat"
`define TV_OUT_latch_8 "../tv/rtldatafile/rtl.pkt_fwd.autotvout_latch_8.dat"
`define TV_OUT_latch_9 "../tv/rtldatafile/rtl.pkt_fwd.autotvout_latch_9.dat"
`define TV_OUT_latch_10 "../tv/rtldatafile/rtl.pkt_fwd.autotvout_latch_10.dat"
`define TV_OUT_latch_11 "../tv/rtldatafile/rtl.pkt_fwd.autotvout_latch_11.dat"
`define TV_OUT_latch_12 "../tv/rtldatafile/rtl.pkt_fwd.autotvout_latch_12.dat"
`define TV_OUT_latch_13 "../tv/rtldatafile/rtl.pkt_fwd.autotvout_latch_13.dat"
`define TV_OUT_latch_14 "../tv/rtldatafile/rtl.pkt_fwd.autotvout_latch_14.dat"
`define TV_OUT_latch_15 "../tv/rtldatafile/rtl.pkt_fwd.autotvout_latch_15.dat"
parameter ADDR_WIDTH = 10;
parameter DATA_WIDTH = 32;
parameter latch_0_DEPTH = 1;
reg [31 : 0] latch_0_OPERATE_DEPTH = 0;
parameter latch_0_c_bitwidth = 32;
parameter latch_1_DEPTH = 1;
reg [31 : 0] latch_1_OPERATE_DEPTH = 0;
parameter latch_1_c_bitwidth = 32;
parameter latch_2_DEPTH = 1;
reg [31 : 0] latch_2_OPERATE_DEPTH = 0;
parameter latch_2_c_bitwidth = 32;
parameter latch_3_DEPTH = 1;
reg [31 : 0] latch_3_OPERATE_DEPTH = 0;
parameter latch_3_c_bitwidth = 32;
parameter latch_4_DEPTH = 1;
reg [31 : 0] latch_4_OPERATE_DEPTH = 0;
parameter latch_4_c_bitwidth = 32;
parameter latch_5_DEPTH = 1;
reg [31 : 0] latch_5_OPERATE_DEPTH = 0;
parameter latch_5_c_bitwidth = 32;
parameter latch_6_DEPTH = 1;
reg [31 : 0] latch_6_OPERATE_DEPTH = 0;
parameter latch_6_c_bitwidth = 32;
parameter latch_7_DEPTH = 1;
reg [31 : 0] latch_7_OPERATE_DEPTH = 0;
parameter latch_7_c_bitwidth = 32;
parameter latch_8_DEPTH = 1;
reg [31 : 0] latch_8_OPERATE_DEPTH = 0;
parameter latch_8_c_bitwidth = 32;
parameter latch_9_DEPTH = 1;
reg [31 : 0] latch_9_OPERATE_DEPTH = 0;
parameter latch_9_c_bitwidth = 32;
parameter latch_10_DEPTH = 1;
reg [31 : 0] latch_10_OPERATE_DEPTH = 0;
parameter latch_10_c_bitwidth = 32;
parameter latch_11_DEPTH = 1;
reg [31 : 0] latch_11_OPERATE_DEPTH = 0;
parameter latch_11_c_bitwidth = 32;
parameter latch_12_DEPTH = 1;
reg [31 : 0] latch_12_OPERATE_DEPTH = 0;
parameter latch_12_c_bitwidth = 32;
parameter latch_13_DEPTH = 1;
reg [31 : 0] latch_13_OPERATE_DEPTH = 0;
parameter latch_13_c_bitwidth = 32;
parameter latch_14_DEPTH = 1;
reg [31 : 0] latch_14_OPERATE_DEPTH = 0;
parameter latch_14_c_bitwidth = 32;
parameter latch_15_DEPTH = 1;
reg [31 : 0] latch_15_OPERATE_DEPTH = 0;
parameter latch_15_c_bitwidth = 32;
parameter udpDestPort_data_in_addr = 16;
parameter table_r_data_in_addr = 512;
parameter udpDestPort_data_out_addr = 16;
parameter latch_0_data_out_addr = 24;
parameter latch_0_valid_out_addr = 28;
parameter latch_1_data_out_addr = 40;
parameter latch_1_valid_out_addr = 44;
parameter latch_2_data_out_addr = 56;
parameter latch_2_valid_out_addr = 60;
parameter latch_3_data_out_addr = 72;
parameter latch_3_valid_out_addr = 76;
parameter latch_4_data_out_addr = 88;
parameter latch_4_valid_out_addr = 92;
parameter latch_5_data_out_addr = 104;
parameter latch_5_valid_out_addr = 108;
parameter latch_6_data_out_addr = 120;
parameter latch_6_valid_out_addr = 124;
parameter latch_7_data_out_addr = 136;
parameter latch_7_valid_out_addr = 140;
parameter latch_8_data_out_addr = 152;
parameter latch_8_valid_out_addr = 156;
parameter latch_9_data_out_addr = 168;
parameter latch_9_valid_out_addr = 172;
parameter latch_10_data_out_addr = 184;
parameter latch_10_valid_out_addr = 188;
parameter latch_11_data_out_addr = 200;
parameter latch_11_valid_out_addr = 204;
parameter latch_12_data_out_addr = 216;
parameter latch_12_valid_out_addr = 220;
parameter latch_13_data_out_addr = 232;
parameter latch_13_valid_out_addr = 236;
parameter latch_14_data_out_addr = 248;
parameter latch_14_valid_out_addr = 252;
parameter latch_15_data_out_addr = 264;
parameter latch_15_valid_out_addr = 268;
parameter table_r_data_out_addr = 512;

output [ADDR_WIDTH - 1 : 0] TRAN_s_axi_control_AWADDR;
output  TRAN_s_axi_control_AWVALID;
input  TRAN_s_axi_control_AWREADY;
output  TRAN_s_axi_control_WVALID;
input  TRAN_s_axi_control_WREADY;
output [DATA_WIDTH - 1 : 0] TRAN_s_axi_control_WDATA;
output [DATA_WIDTH/8 - 1 : 0] TRAN_s_axi_control_WSTRB;
output [ADDR_WIDTH - 1 : 0] TRAN_s_axi_control_ARADDR;
output  TRAN_s_axi_control_ARVALID;
input  TRAN_s_axi_control_ARREADY;
input  TRAN_s_axi_control_RVALID;
output  TRAN_s_axi_control_RREADY;
input [DATA_WIDTH - 1 : 0] TRAN_s_axi_control_RDATA;
input [2 - 1 : 0] TRAN_s_axi_control_RRESP;
input  TRAN_s_axi_control_BVALID;
output  TRAN_s_axi_control_BREADY;
input [2 - 1 : 0] TRAN_s_axi_control_BRESP;
output TRAN_control_read_data_finish;
input     clk;
input     reset;
input     TRAN_control_start_in;
input     TRAN_control_done_in;
input     TRAN_control_ready_in;
input     TRAN_control_idle_in;
input     TRAN_control_transaction_done_in;

reg [ADDR_WIDTH - 1 : 0] AWADDR_reg = 0;
reg  AWVALID_reg = 0;
reg  WVALID_reg = 0;
reg [DATA_WIDTH - 1 : 0] WDATA_reg = 0;
reg [DATA_WIDTH/8 - 1 : 0] WSTRB_reg = 0;
reg [ADDR_WIDTH - 1 : 0] ARADDR_reg = 0;
reg  ARVALID_reg = 0;
reg  RREADY_reg = 0;
reg [DATA_WIDTH - 1 : 0] RDATA_reg = 0;
reg  BREADY_reg = 0;
reg [DATA_WIDTH - 1 : 0] mem_latch_0 [latch_0_DEPTH - 1 : 0] = '{default : 'h0};
reg [DATA_WIDTH-1 : 0] image_mem_latch_0 [ (latch_0_c_bitwidth+DATA_WIDTH-1)/DATA_WIDTH * latch_0_DEPTH -1 : 0] = '{default : 'hz};
reg latch_0_read_data_finish;
reg [DATA_WIDTH - 1 : 0] mem_latch_1 [latch_1_DEPTH - 1 : 0] = '{default : 'h0};
reg [DATA_WIDTH-1 : 0] image_mem_latch_1 [ (latch_1_c_bitwidth+DATA_WIDTH-1)/DATA_WIDTH * latch_1_DEPTH -1 : 0] = '{default : 'hz};
reg latch_1_read_data_finish;
reg [DATA_WIDTH - 1 : 0] mem_latch_2 [latch_2_DEPTH - 1 : 0] = '{default : 'h0};
reg [DATA_WIDTH-1 : 0] image_mem_latch_2 [ (latch_2_c_bitwidth+DATA_WIDTH-1)/DATA_WIDTH * latch_2_DEPTH -1 : 0] = '{default : 'hz};
reg latch_2_read_data_finish;
reg [DATA_WIDTH - 1 : 0] mem_latch_3 [latch_3_DEPTH - 1 : 0] = '{default : 'h0};
reg [DATA_WIDTH-1 : 0] image_mem_latch_3 [ (latch_3_c_bitwidth+DATA_WIDTH-1)/DATA_WIDTH * latch_3_DEPTH -1 : 0] = '{default : 'hz};
reg latch_3_read_data_finish;
reg [DATA_WIDTH - 1 : 0] mem_latch_4 [latch_4_DEPTH - 1 : 0] = '{default : 'h0};
reg [DATA_WIDTH-1 : 0] image_mem_latch_4 [ (latch_4_c_bitwidth+DATA_WIDTH-1)/DATA_WIDTH * latch_4_DEPTH -1 : 0] = '{default : 'hz};
reg latch_4_read_data_finish;
reg [DATA_WIDTH - 1 : 0] mem_latch_5 [latch_5_DEPTH - 1 : 0] = '{default : 'h0};
reg [DATA_WIDTH-1 : 0] image_mem_latch_5 [ (latch_5_c_bitwidth+DATA_WIDTH-1)/DATA_WIDTH * latch_5_DEPTH -1 : 0] = '{default : 'hz};
reg latch_5_read_data_finish;
reg [DATA_WIDTH - 1 : 0] mem_latch_6 [latch_6_DEPTH - 1 : 0] = '{default : 'h0};
reg [DATA_WIDTH-1 : 0] image_mem_latch_6 [ (latch_6_c_bitwidth+DATA_WIDTH-1)/DATA_WIDTH * latch_6_DEPTH -1 : 0] = '{default : 'hz};
reg latch_6_read_data_finish;
reg [DATA_WIDTH - 1 : 0] mem_latch_7 [latch_7_DEPTH - 1 : 0] = '{default : 'h0};
reg [DATA_WIDTH-1 : 0] image_mem_latch_7 [ (latch_7_c_bitwidth+DATA_WIDTH-1)/DATA_WIDTH * latch_7_DEPTH -1 : 0] = '{default : 'hz};
reg latch_7_read_data_finish;
reg [DATA_WIDTH - 1 : 0] mem_latch_8 [latch_8_DEPTH - 1 : 0] = '{default : 'h0};
reg [DATA_WIDTH-1 : 0] image_mem_latch_8 [ (latch_8_c_bitwidth+DATA_WIDTH-1)/DATA_WIDTH * latch_8_DEPTH -1 : 0] = '{default : 'hz};
reg latch_8_read_data_finish;
reg [DATA_WIDTH - 1 : 0] mem_latch_9 [latch_9_DEPTH - 1 : 0] = '{default : 'h0};
reg [DATA_WIDTH-1 : 0] image_mem_latch_9 [ (latch_9_c_bitwidth+DATA_WIDTH-1)/DATA_WIDTH * latch_9_DEPTH -1 : 0] = '{default : 'hz};
reg latch_9_read_data_finish;
reg [DATA_WIDTH - 1 : 0] mem_latch_10 [latch_10_DEPTH - 1 : 0] = '{default : 'h0};
reg [DATA_WIDTH-1 : 0] image_mem_latch_10 [ (latch_10_c_bitwidth+DATA_WIDTH-1)/DATA_WIDTH * latch_10_DEPTH -1 : 0] = '{default : 'hz};
reg latch_10_read_data_finish;
reg [DATA_WIDTH - 1 : 0] mem_latch_11 [latch_11_DEPTH - 1 : 0] = '{default : 'h0};
reg [DATA_WIDTH-1 : 0] image_mem_latch_11 [ (latch_11_c_bitwidth+DATA_WIDTH-1)/DATA_WIDTH * latch_11_DEPTH -1 : 0] = '{default : 'hz};
reg latch_11_read_data_finish;
reg [DATA_WIDTH - 1 : 0] mem_latch_12 [latch_12_DEPTH - 1 : 0] = '{default : 'h0};
reg [DATA_WIDTH-1 : 0] image_mem_latch_12 [ (latch_12_c_bitwidth+DATA_WIDTH-1)/DATA_WIDTH * latch_12_DEPTH -1 : 0] = '{default : 'hz};
reg latch_12_read_data_finish;
reg [DATA_WIDTH - 1 : 0] mem_latch_13 [latch_13_DEPTH - 1 : 0] = '{default : 'h0};
reg [DATA_WIDTH-1 : 0] image_mem_latch_13 [ (latch_13_c_bitwidth+DATA_WIDTH-1)/DATA_WIDTH * latch_13_DEPTH -1 : 0] = '{default : 'hz};
reg latch_13_read_data_finish;
reg [DATA_WIDTH - 1 : 0] mem_latch_14 [latch_14_DEPTH - 1 : 0] = '{default : 'h0};
reg [DATA_WIDTH-1 : 0] image_mem_latch_14 [ (latch_14_c_bitwidth+DATA_WIDTH-1)/DATA_WIDTH * latch_14_DEPTH -1 : 0] = '{default : 'hz};
reg latch_14_read_data_finish;
reg [DATA_WIDTH - 1 : 0] mem_latch_15 [latch_15_DEPTH - 1 : 0] = '{default : 'h0};
reg [DATA_WIDTH-1 : 0] image_mem_latch_15 [ (latch_15_c_bitwidth+DATA_WIDTH-1)/DATA_WIDTH * latch_15_DEPTH -1 : 0] = '{default : 'hz};
reg latch_15_read_data_finish;
reg AESL_ready_out_index_reg = 0;
reg AESL_write_start_finish = 0;
reg AESL_ready_reg;
reg ready_initial;
reg AESL_done_index_reg = 0;
reg AESL_idle_index_reg = 0;
reg AESL_auto_restart_index_reg;
reg process_0_finish = 0;
reg process_1_finish = 0;
reg process_2_finish = 0;
reg process_3_finish = 0;
reg process_4_finish = 0;
reg process_5_finish = 0;
reg process_6_finish = 0;
reg process_7_finish = 0;
reg process_8_finish = 0;
reg process_9_finish = 0;
reg process_10_finish = 0;
reg process_11_finish = 0;
reg process_12_finish = 0;
reg process_13_finish = 0;
reg process_14_finish = 0;
reg process_15_finish = 0;
//read latch_0 reg
reg [31 : 0] read_latch_0_count = 0;
reg read_latch_0_run_flag = 0;
reg read_one_latch_0_data_done = 0;
//read latch_1 reg
reg [31 : 0] read_latch_1_count = 0;
reg read_latch_1_run_flag = 0;
reg read_one_latch_1_data_done = 0;
//read latch_2 reg
reg [31 : 0] read_latch_2_count = 0;
reg read_latch_2_run_flag = 0;
reg read_one_latch_2_data_done = 0;
//read latch_3 reg
reg [31 : 0] read_latch_3_count = 0;
reg read_latch_3_run_flag = 0;
reg read_one_latch_3_data_done = 0;
//read latch_4 reg
reg [31 : 0] read_latch_4_count = 0;
reg read_latch_4_run_flag = 0;
reg read_one_latch_4_data_done = 0;
//read latch_5 reg
reg [31 : 0] read_latch_5_count = 0;
reg read_latch_5_run_flag = 0;
reg read_one_latch_5_data_done = 0;
//read latch_6 reg
reg [31 : 0] read_latch_6_count = 0;
reg read_latch_6_run_flag = 0;
reg read_one_latch_6_data_done = 0;
//read latch_7 reg
reg [31 : 0] read_latch_7_count = 0;
reg read_latch_7_run_flag = 0;
reg read_one_latch_7_data_done = 0;
//read latch_8 reg
reg [31 : 0] read_latch_8_count = 0;
reg read_latch_8_run_flag = 0;
reg read_one_latch_8_data_done = 0;
//read latch_9 reg
reg [31 : 0] read_latch_9_count = 0;
reg read_latch_9_run_flag = 0;
reg read_one_latch_9_data_done = 0;
//read latch_10 reg
reg [31 : 0] read_latch_10_count = 0;
reg read_latch_10_run_flag = 0;
reg read_one_latch_10_data_done = 0;
//read latch_11 reg
reg [31 : 0] read_latch_11_count = 0;
reg read_latch_11_run_flag = 0;
reg read_one_latch_11_data_done = 0;
//read latch_12 reg
reg [31 : 0] read_latch_12_count = 0;
reg read_latch_12_run_flag = 0;
reg read_one_latch_12_data_done = 0;
//read latch_13 reg
reg [31 : 0] read_latch_13_count = 0;
reg read_latch_13_run_flag = 0;
reg read_one_latch_13_data_done = 0;
//read latch_14 reg
reg [31 : 0] read_latch_14_count = 0;
reg read_latch_14_run_flag = 0;
reg read_one_latch_14_data_done = 0;
//read latch_15 reg
reg [31 : 0] read_latch_15_count = 0;
reg read_latch_15_run_flag = 0;
reg read_one_latch_15_data_done = 0;

//===================process control=================
reg [31 : 0] ongoing_process_number = 0;
//process number depends on how much processes needed.
reg process_busy = 0;

//=================== signal connection ==============
assign TRAN_s_axi_control_AWADDR = AWADDR_reg;
assign TRAN_s_axi_control_AWVALID = AWVALID_reg;
assign TRAN_s_axi_control_WVALID = WVALID_reg;
assign TRAN_s_axi_control_WDATA = WDATA_reg;
assign TRAN_s_axi_control_WSTRB = WSTRB_reg;
assign TRAN_s_axi_control_ARADDR = ARADDR_reg;
assign TRAN_s_axi_control_ARVALID = ARVALID_reg;
assign TRAN_s_axi_control_RREADY = RREADY_reg;
assign TRAN_s_axi_control_BREADY = BREADY_reg;
assign TRAN_control_read_data_finish = 1 & latch_0_read_data_finish & latch_1_read_data_finish & latch_2_read_data_finish & latch_3_read_data_finish & latch_4_read_data_finish & latch_5_read_data_finish & latch_6_read_data_finish & latch_7_read_data_finish & latch_8_read_data_finish & latch_9_read_data_finish & latch_10_read_data_finish & latch_11_read_data_finish & latch_12_read_data_finish & latch_13_read_data_finish & latch_14_read_data_finish & latch_15_read_data_finish;
always @(TRAN_control_done_in) 
begin
    AESL_done_index_reg <= TRAN_control_done_in;
end
always @(TRAN_control_ready_in or ready_initial) 
begin
    AESL_ready_reg <= TRAN_control_ready_in | ready_initial;
end

always @(reset or process_0_finish or process_1_finish or process_2_finish or process_3_finish or process_4_finish or process_5_finish or process_6_finish or process_7_finish or process_8_finish or process_9_finish or process_10_finish or process_11_finish or process_12_finish or process_13_finish or process_14_finish or process_15_finish ) begin
    if (reset == 0) begin
        ongoing_process_number <= 0;
    end
    else if (ongoing_process_number == 0 && process_0_finish == 1) begin
            ongoing_process_number <= ongoing_process_number + 1;
    end
    else if (ongoing_process_number == 1 && process_1_finish == 1) begin
            ongoing_process_number <= ongoing_process_number + 1;
    end
    else if (ongoing_process_number == 2 && process_2_finish == 1) begin
            ongoing_process_number <= ongoing_process_number + 1;
    end
    else if (ongoing_process_number == 3 && process_3_finish == 1) begin
            ongoing_process_number <= ongoing_process_number + 1;
    end
    else if (ongoing_process_number == 4 && process_4_finish == 1) begin
            ongoing_process_number <= ongoing_process_number + 1;
    end
    else if (ongoing_process_number == 5 && process_5_finish == 1) begin
            ongoing_process_number <= ongoing_process_number + 1;
    end
    else if (ongoing_process_number == 6 && process_6_finish == 1) begin
            ongoing_process_number <= ongoing_process_number + 1;
    end
    else if (ongoing_process_number == 7 && process_7_finish == 1) begin
            ongoing_process_number <= ongoing_process_number + 1;
    end
    else if (ongoing_process_number == 8 && process_8_finish == 1) begin
            ongoing_process_number <= ongoing_process_number + 1;
    end
    else if (ongoing_process_number == 9 && process_9_finish == 1) begin
            ongoing_process_number <= ongoing_process_number + 1;
    end
    else if (ongoing_process_number == 10 && process_10_finish == 1) begin
            ongoing_process_number <= ongoing_process_number + 1;
    end
    else if (ongoing_process_number == 11 && process_11_finish == 1) begin
            ongoing_process_number <= ongoing_process_number + 1;
    end
    else if (ongoing_process_number == 12 && process_12_finish == 1) begin
            ongoing_process_number <= ongoing_process_number + 1;
    end
    else if (ongoing_process_number == 13 && process_13_finish == 1) begin
            ongoing_process_number <= ongoing_process_number + 1;
    end
    else if (ongoing_process_number == 14 && process_14_finish == 1) begin
            ongoing_process_number <= ongoing_process_number + 1;
    end
    else if (ongoing_process_number == 15 && process_15_finish == 1) begin
            ongoing_process_number <= 0;
    end
end

task count_c_data_four_byte_num_by_bitwidth;
input  integer bitwidth;
output integer num;
integer factor;
integer i;
begin
    factor = 32;
    for (i = 1; i <= 32; i = i + 1) begin
        if (bitwidth <= factor && bitwidth > factor - 32) begin
            num = i;
        end
        factor = factor + 32;
    end
end    
endtask

task count_seperate_factor_by_bitwidth;
input  integer bitwidth;
output integer factor;
begin
    if (bitwidth <= 8) begin
        factor=4;
    end
    if (bitwidth <= 16 & bitwidth > 8 ) begin
        factor=2;
    end
    if (bitwidth <= 32 & bitwidth > 16 ) begin
        factor=1;
    end
    if (bitwidth <= 1024 & bitwidth > 32 ) begin
        factor=1;
    end
end    
endtask

task count_operate_depth_by_bitwidth_and_depth;
input  integer bitwidth;
input  integer depth;
output integer operate_depth;
integer factor;
integer remain;
begin
    count_seperate_factor_by_bitwidth (bitwidth , factor);
    operate_depth = depth / factor;
    remain = depth % factor;
    if (remain > 0) begin
        operate_depth = operate_depth + 1;
    end
end    
endtask

task write; /*{{{*/
    input  reg [ADDR_WIDTH - 1:0] waddr;   // write address
    input  reg [DATA_WIDTH - 1:0] wdata;   // write data
    output reg wresp;
    reg aw_flag;
    reg w_flag;
    reg [DATA_WIDTH/8 - 1:0] wstrb_reg;
    integer i;
begin 
    wresp = 0;
    aw_flag = 0;
    w_flag = 0;
//=======================one single write operate======================
    AWADDR_reg <= waddr;
    AWVALID_reg <= 1;
    WDATA_reg <= wdata;
    WVALID_reg <= 1;
    for (i = 0; i < DATA_WIDTH/8; i = i + 1) begin
        wstrb_reg [i] = 1;
    end    
    WSTRB_reg <= wstrb_reg;
    while (!(aw_flag && w_flag)) begin
        @(posedge clk);
        if (aw_flag != 1)
            aw_flag = TRAN_s_axi_control_AWREADY & AWVALID_reg;
        if (w_flag != 1)
            w_flag = TRAN_s_axi_control_WREADY & WVALID_reg;
        AWVALID_reg <= !aw_flag;
        WVALID_reg <= !w_flag;
    end

    BREADY_reg <= 1;
    while (TRAN_s_axi_control_BVALID != 1) begin
        //wait for response 
        @(posedge clk);
    end
    @(posedge clk);
    BREADY_reg <= 0;
    if (TRAN_s_axi_control_BRESP === 2'b00) begin
        wresp = 1;
        //input success. in fact BRESP is always 2'b00
    end   
//=======================one single write operate======================

end
endtask/*}}}*/

task read (/*{{{*/
    input  [ADDR_WIDTH - 1:0] raddr ,   // write address
    output [DATA_WIDTH - 1:0] RDATA_result ,
    output rresp
);
begin 
    rresp = 0;
//=======================one single read operate======================
    ARADDR_reg <= raddr;
    ARVALID_reg <= 1;
    while (TRAN_s_axi_control_ARREADY !== 1) begin
        @(posedge clk);
    end
    @(posedge clk);
    ARVALID_reg <= 0;
    RREADY_reg <= 1;
    while (TRAN_s_axi_control_RVALID !== 1) begin
        //wait for response 
        @(posedge clk);
    end
    @(posedge clk);
    RDATA_result  <= TRAN_s_axi_control_RDATA;
    RREADY_reg <= 0;
    if (TRAN_s_axi_control_RRESP === 2'b00 ) begin
        rresp <= 1;
        //output success. in fact RRESP is always 2'b00
    end  
    @(posedge clk);

//=======================one single read operate end======================

end
endtask/*}}}*/

initial begin : ready_initial_process
    ready_initial = 0;
    wait(reset === 1);
    @(posedge clk);
    ready_initial = 1;
    @(posedge clk);
    ready_initial = 0;
end

always @(reset or posedge clk) begin
    if (reset == 0) begin
        latch_0_read_data_finish <= 0;
        read_latch_0_run_flag <= 0; 
        read_latch_0_count = 0;
        count_operate_depth_by_bitwidth_and_depth (latch_0_c_bitwidth, latch_0_DEPTH, latch_0_OPERATE_DEPTH);
    end
    else begin
        if (AESL_done_index_reg === 1) begin
            read_latch_0_run_flag = 1; 
        end
        if (TRAN_control_transaction_done_in === 1) begin
            latch_0_read_data_finish <= 0;
            read_latch_0_count = 0; 
        end
        if (read_one_latch_0_data_done === 1) begin
            read_latch_0_count = read_latch_0_count + 1;
            if (read_latch_0_count == latch_0_OPERATE_DEPTH) begin
                read_latch_0_run_flag <= 0; 
                latch_0_read_data_finish <= 1;
            end
        end
    end
end

initial begin : read_latch_0
    integer read_latch_0_resp;
    integer process_num;
    integer get_vld;
    integer four_byte_num;
    integer c_bitwidth;
    integer i;
    integer j;

    wait(reset === 1);
    @(posedge clk);
    c_bitwidth = latch_0_c_bitwidth;
    process_num = 0;
    count_c_data_four_byte_num_by_bitwidth (c_bitwidth , four_byte_num) ;
    while (1) begin
        process_0_finish <= 0;
        if (ongoing_process_number === process_num && process_busy === 0 ) begin
            if (read_latch_0_run_flag === 1) begin
                process_busy = 1;
                get_vld = 0;
                //read latch_0 vld
                read (latch_0_valid_out_addr, RDATA_reg, read_latch_0_resp);
                if (RDATA_reg[0 : 0] == 1) begin
                    get_vld = 1;
                end
                if (get_vld == 1) begin
                    //read latch_0 data 
                    for (i = 0 ; i < four_byte_num ; i = i+1) begin
                        read (latch_0_data_out_addr + read_latch_0_count * four_byte_num * 4 + i * 4, RDATA_reg, read_latch_0_resp);
                        if (latch_0_c_bitwidth < 32) begin
                            mem_latch_0[read_latch_0_count] <= RDATA_reg;
                        end
                        else begin
                            for (j=0 ; j < 32 ; j = j + 1) begin
                                if (i*32 + j < latch_0_c_bitwidth) begin
                                    mem_latch_0[read_latch_0_count][i*32 + j] <= RDATA_reg[j];
                                end
                            end
                        end
                    end
                    
                    read_one_latch_0_data_done <= 1;
                    @(posedge clk);
                    read_one_latch_0_data_done <= 0;
                end    
                process_busy = 0;
            end    
            process_0_finish <= 1;
        end
        @(posedge clk);
    end    
end
always @(reset or posedge clk) begin
    if (reset == 0) begin
        latch_1_read_data_finish <= 0;
        read_latch_1_run_flag <= 0; 
        read_latch_1_count = 0;
        count_operate_depth_by_bitwidth_and_depth (latch_1_c_bitwidth, latch_1_DEPTH, latch_1_OPERATE_DEPTH);
    end
    else begin
        if (AESL_done_index_reg === 1) begin
            read_latch_1_run_flag = 1; 
        end
        if (TRAN_control_transaction_done_in === 1) begin
            latch_1_read_data_finish <= 0;
            read_latch_1_count = 0; 
        end
        if (read_one_latch_1_data_done === 1) begin
            read_latch_1_count = read_latch_1_count + 1;
            if (read_latch_1_count == latch_1_OPERATE_DEPTH) begin
                read_latch_1_run_flag <= 0; 
                latch_1_read_data_finish <= 1;
            end
        end
    end
end

initial begin : read_latch_1
    integer read_latch_1_resp;
    integer process_num;
    integer get_vld;
    integer four_byte_num;
    integer c_bitwidth;
    integer i;
    integer j;

    wait(reset === 1);
    @(posedge clk);
    c_bitwidth = latch_1_c_bitwidth;
    process_num = 1;
    count_c_data_four_byte_num_by_bitwidth (c_bitwidth , four_byte_num) ;
    while (1) begin
        process_1_finish <= 0;
        if (ongoing_process_number === process_num && process_busy === 0 ) begin
            if (read_latch_1_run_flag === 1) begin
                process_busy = 1;
                get_vld = 0;
                //read latch_1 vld
                read (latch_1_valid_out_addr, RDATA_reg, read_latch_1_resp);
                if (RDATA_reg[0 : 0] == 1) begin
                    get_vld = 1;
                end
                if (get_vld == 1) begin
                    //read latch_1 data 
                    for (i = 0 ; i < four_byte_num ; i = i+1) begin
                        read (latch_1_data_out_addr + read_latch_1_count * four_byte_num * 4 + i * 4, RDATA_reg, read_latch_1_resp);
                        if (latch_1_c_bitwidth < 32) begin
                            mem_latch_1[read_latch_1_count] <= RDATA_reg;
                        end
                        else begin
                            for (j=0 ; j < 32 ; j = j + 1) begin
                                if (i*32 + j < latch_1_c_bitwidth) begin
                                    mem_latch_1[read_latch_1_count][i*32 + j] <= RDATA_reg[j];
                                end
                            end
                        end
                    end
                    
                    read_one_latch_1_data_done <= 1;
                    @(posedge clk);
                    read_one_latch_1_data_done <= 0;
                end    
                process_busy = 0;
            end    
            process_1_finish <= 1;
        end
        @(posedge clk);
    end    
end
always @(reset or posedge clk) begin
    if (reset == 0) begin
        latch_2_read_data_finish <= 0;
        read_latch_2_run_flag <= 0; 
        read_latch_2_count = 0;
        count_operate_depth_by_bitwidth_and_depth (latch_2_c_bitwidth, latch_2_DEPTH, latch_2_OPERATE_DEPTH);
    end
    else begin
        if (AESL_done_index_reg === 1) begin
            read_latch_2_run_flag = 1; 
        end
        if (TRAN_control_transaction_done_in === 1) begin
            latch_2_read_data_finish <= 0;
            read_latch_2_count = 0; 
        end
        if (read_one_latch_2_data_done === 1) begin
            read_latch_2_count = read_latch_2_count + 1;
            if (read_latch_2_count == latch_2_OPERATE_DEPTH) begin
                read_latch_2_run_flag <= 0; 
                latch_2_read_data_finish <= 1;
            end
        end
    end
end

initial begin : read_latch_2
    integer read_latch_2_resp;
    integer process_num;
    integer get_vld;
    integer four_byte_num;
    integer c_bitwidth;
    integer i;
    integer j;

    wait(reset === 1);
    @(posedge clk);
    c_bitwidth = latch_2_c_bitwidth;
    process_num = 2;
    count_c_data_four_byte_num_by_bitwidth (c_bitwidth , four_byte_num) ;
    while (1) begin
        process_2_finish <= 0;
        if (ongoing_process_number === process_num && process_busy === 0 ) begin
            if (read_latch_2_run_flag === 1) begin
                process_busy = 1;
                get_vld = 0;
                //read latch_2 vld
                read (latch_2_valid_out_addr, RDATA_reg, read_latch_2_resp);
                if (RDATA_reg[0 : 0] == 1) begin
                    get_vld = 1;
                end
                if (get_vld == 1) begin
                    //read latch_2 data 
                    for (i = 0 ; i < four_byte_num ; i = i+1) begin
                        read (latch_2_data_out_addr + read_latch_2_count * four_byte_num * 4 + i * 4, RDATA_reg, read_latch_2_resp);
                        if (latch_2_c_bitwidth < 32) begin
                            mem_latch_2[read_latch_2_count] <= RDATA_reg;
                        end
                        else begin
                            for (j=0 ; j < 32 ; j = j + 1) begin
                                if (i*32 + j < latch_2_c_bitwidth) begin
                                    mem_latch_2[read_latch_2_count][i*32 + j] <= RDATA_reg[j];
                                end
                            end
                        end
                    end
                    
                    read_one_latch_2_data_done <= 1;
                    @(posedge clk);
                    read_one_latch_2_data_done <= 0;
                end    
                process_busy = 0;
            end    
            process_2_finish <= 1;
        end
        @(posedge clk);
    end    
end
always @(reset or posedge clk) begin
    if (reset == 0) begin
        latch_3_read_data_finish <= 0;
        read_latch_3_run_flag <= 0; 
        read_latch_3_count = 0;
        count_operate_depth_by_bitwidth_and_depth (latch_3_c_bitwidth, latch_3_DEPTH, latch_3_OPERATE_DEPTH);
    end
    else begin
        if (AESL_done_index_reg === 1) begin
            read_latch_3_run_flag = 1; 
        end
        if (TRAN_control_transaction_done_in === 1) begin
            latch_3_read_data_finish <= 0;
            read_latch_3_count = 0; 
        end
        if (read_one_latch_3_data_done === 1) begin
            read_latch_3_count = read_latch_3_count + 1;
            if (read_latch_3_count == latch_3_OPERATE_DEPTH) begin
                read_latch_3_run_flag <= 0; 
                latch_3_read_data_finish <= 1;
            end
        end
    end
end

initial begin : read_latch_3
    integer read_latch_3_resp;
    integer process_num;
    integer get_vld;
    integer four_byte_num;
    integer c_bitwidth;
    integer i;
    integer j;

    wait(reset === 1);
    @(posedge clk);
    c_bitwidth = latch_3_c_bitwidth;
    process_num = 3;
    count_c_data_four_byte_num_by_bitwidth (c_bitwidth , four_byte_num) ;
    while (1) begin
        process_3_finish <= 0;
        if (ongoing_process_number === process_num && process_busy === 0 ) begin
            if (read_latch_3_run_flag === 1) begin
                process_busy = 1;
                get_vld = 0;
                //read latch_3 vld
                read (latch_3_valid_out_addr, RDATA_reg, read_latch_3_resp);
                if (RDATA_reg[0 : 0] == 1) begin
                    get_vld = 1;
                end
                if (get_vld == 1) begin
                    //read latch_3 data 
                    for (i = 0 ; i < four_byte_num ; i = i+1) begin
                        read (latch_3_data_out_addr + read_latch_3_count * four_byte_num * 4 + i * 4, RDATA_reg, read_latch_3_resp);
                        if (latch_3_c_bitwidth < 32) begin
                            mem_latch_3[read_latch_3_count] <= RDATA_reg;
                        end
                        else begin
                            for (j=0 ; j < 32 ; j = j + 1) begin
                                if (i*32 + j < latch_3_c_bitwidth) begin
                                    mem_latch_3[read_latch_3_count][i*32 + j] <= RDATA_reg[j];
                                end
                            end
                        end
                    end
                    
                    read_one_latch_3_data_done <= 1;
                    @(posedge clk);
                    read_one_latch_3_data_done <= 0;
                end    
                process_busy = 0;
            end    
            process_3_finish <= 1;
        end
        @(posedge clk);
    end    
end
always @(reset or posedge clk) begin
    if (reset == 0) begin
        latch_4_read_data_finish <= 0;
        read_latch_4_run_flag <= 0; 
        read_latch_4_count = 0;
        count_operate_depth_by_bitwidth_and_depth (latch_4_c_bitwidth, latch_4_DEPTH, latch_4_OPERATE_DEPTH);
    end
    else begin
        if (AESL_done_index_reg === 1) begin
            read_latch_4_run_flag = 1; 
        end
        if (TRAN_control_transaction_done_in === 1) begin
            latch_4_read_data_finish <= 0;
            read_latch_4_count = 0; 
        end
        if (read_one_latch_4_data_done === 1) begin
            read_latch_4_count = read_latch_4_count + 1;
            if (read_latch_4_count == latch_4_OPERATE_DEPTH) begin
                read_latch_4_run_flag <= 0; 
                latch_4_read_data_finish <= 1;
            end
        end
    end
end

initial begin : read_latch_4
    integer read_latch_4_resp;
    integer process_num;
    integer get_vld;
    integer four_byte_num;
    integer c_bitwidth;
    integer i;
    integer j;

    wait(reset === 1);
    @(posedge clk);
    c_bitwidth = latch_4_c_bitwidth;
    process_num = 4;
    count_c_data_four_byte_num_by_bitwidth (c_bitwidth , four_byte_num) ;
    while (1) begin
        process_4_finish <= 0;
        if (ongoing_process_number === process_num && process_busy === 0 ) begin
            if (read_latch_4_run_flag === 1) begin
                process_busy = 1;
                get_vld = 0;
                //read latch_4 vld
                read (latch_4_valid_out_addr, RDATA_reg, read_latch_4_resp);
                if (RDATA_reg[0 : 0] == 1) begin
                    get_vld = 1;
                end
                if (get_vld == 1) begin
                    //read latch_4 data 
                    for (i = 0 ; i < four_byte_num ; i = i+1) begin
                        read (latch_4_data_out_addr + read_latch_4_count * four_byte_num * 4 + i * 4, RDATA_reg, read_latch_4_resp);
                        if (latch_4_c_bitwidth < 32) begin
                            mem_latch_4[read_latch_4_count] <= RDATA_reg;
                        end
                        else begin
                            for (j=0 ; j < 32 ; j = j + 1) begin
                                if (i*32 + j < latch_4_c_bitwidth) begin
                                    mem_latch_4[read_latch_4_count][i*32 + j] <= RDATA_reg[j];
                                end
                            end
                        end
                    end
                    
                    read_one_latch_4_data_done <= 1;
                    @(posedge clk);
                    read_one_latch_4_data_done <= 0;
                end    
                process_busy = 0;
            end    
            process_4_finish <= 1;
        end
        @(posedge clk);
    end    
end
always @(reset or posedge clk) begin
    if (reset == 0) begin
        latch_5_read_data_finish <= 0;
        read_latch_5_run_flag <= 0; 
        read_latch_5_count = 0;
        count_operate_depth_by_bitwidth_and_depth (latch_5_c_bitwidth, latch_5_DEPTH, latch_5_OPERATE_DEPTH);
    end
    else begin
        if (AESL_done_index_reg === 1) begin
            read_latch_5_run_flag = 1; 
        end
        if (TRAN_control_transaction_done_in === 1) begin
            latch_5_read_data_finish <= 0;
            read_latch_5_count = 0; 
        end
        if (read_one_latch_5_data_done === 1) begin
            read_latch_5_count = read_latch_5_count + 1;
            if (read_latch_5_count == latch_5_OPERATE_DEPTH) begin
                read_latch_5_run_flag <= 0; 
                latch_5_read_data_finish <= 1;
            end
        end
    end
end

initial begin : read_latch_5
    integer read_latch_5_resp;
    integer process_num;
    integer get_vld;
    integer four_byte_num;
    integer c_bitwidth;
    integer i;
    integer j;

    wait(reset === 1);
    @(posedge clk);
    c_bitwidth = latch_5_c_bitwidth;
    process_num = 5;
    count_c_data_four_byte_num_by_bitwidth (c_bitwidth , four_byte_num) ;
    while (1) begin
        process_5_finish <= 0;
        if (ongoing_process_number === process_num && process_busy === 0 ) begin
            if (read_latch_5_run_flag === 1) begin
                process_busy = 1;
                get_vld = 0;
                //read latch_5 vld
                read (latch_5_valid_out_addr, RDATA_reg, read_latch_5_resp);
                if (RDATA_reg[0 : 0] == 1) begin
                    get_vld = 1;
                end
                if (get_vld == 1) begin
                    //read latch_5 data 
                    for (i = 0 ; i < four_byte_num ; i = i+1) begin
                        read (latch_5_data_out_addr + read_latch_5_count * four_byte_num * 4 + i * 4, RDATA_reg, read_latch_5_resp);
                        if (latch_5_c_bitwidth < 32) begin
                            mem_latch_5[read_latch_5_count] <= RDATA_reg;
                        end
                        else begin
                            for (j=0 ; j < 32 ; j = j + 1) begin
                                if (i*32 + j < latch_5_c_bitwidth) begin
                                    mem_latch_5[read_latch_5_count][i*32 + j] <= RDATA_reg[j];
                                end
                            end
                        end
                    end
                    
                    read_one_latch_5_data_done <= 1;
                    @(posedge clk);
                    read_one_latch_5_data_done <= 0;
                end    
                process_busy = 0;
            end    
            process_5_finish <= 1;
        end
        @(posedge clk);
    end    
end
always @(reset or posedge clk) begin
    if (reset == 0) begin
        latch_6_read_data_finish <= 0;
        read_latch_6_run_flag <= 0; 
        read_latch_6_count = 0;
        count_operate_depth_by_bitwidth_and_depth (latch_6_c_bitwidth, latch_6_DEPTH, latch_6_OPERATE_DEPTH);
    end
    else begin
        if (AESL_done_index_reg === 1) begin
            read_latch_6_run_flag = 1; 
        end
        if (TRAN_control_transaction_done_in === 1) begin
            latch_6_read_data_finish <= 0;
            read_latch_6_count = 0; 
        end
        if (read_one_latch_6_data_done === 1) begin
            read_latch_6_count = read_latch_6_count + 1;
            if (read_latch_6_count == latch_6_OPERATE_DEPTH) begin
                read_latch_6_run_flag <= 0; 
                latch_6_read_data_finish <= 1;
            end
        end
    end
end

initial begin : read_latch_6
    integer read_latch_6_resp;
    integer process_num;
    integer get_vld;
    integer four_byte_num;
    integer c_bitwidth;
    integer i;
    integer j;

    wait(reset === 1);
    @(posedge clk);
    c_bitwidth = latch_6_c_bitwidth;
    process_num = 6;
    count_c_data_four_byte_num_by_bitwidth (c_bitwidth , four_byte_num) ;
    while (1) begin
        process_6_finish <= 0;
        if (ongoing_process_number === process_num && process_busy === 0 ) begin
            if (read_latch_6_run_flag === 1) begin
                process_busy = 1;
                get_vld = 0;
                //read latch_6 vld
                read (latch_6_valid_out_addr, RDATA_reg, read_latch_6_resp);
                if (RDATA_reg[0 : 0] == 1) begin
                    get_vld = 1;
                end
                if (get_vld == 1) begin
                    //read latch_6 data 
                    for (i = 0 ; i < four_byte_num ; i = i+1) begin
                        read (latch_6_data_out_addr + read_latch_6_count * four_byte_num * 4 + i * 4, RDATA_reg, read_latch_6_resp);
                        if (latch_6_c_bitwidth < 32) begin
                            mem_latch_6[read_latch_6_count] <= RDATA_reg;
                        end
                        else begin
                            for (j=0 ; j < 32 ; j = j + 1) begin
                                if (i*32 + j < latch_6_c_bitwidth) begin
                                    mem_latch_6[read_latch_6_count][i*32 + j] <= RDATA_reg[j];
                                end
                            end
                        end
                    end
                    
                    read_one_latch_6_data_done <= 1;
                    @(posedge clk);
                    read_one_latch_6_data_done <= 0;
                end    
                process_busy = 0;
            end    
            process_6_finish <= 1;
        end
        @(posedge clk);
    end    
end
always @(reset or posedge clk) begin
    if (reset == 0) begin
        latch_7_read_data_finish <= 0;
        read_latch_7_run_flag <= 0; 
        read_latch_7_count = 0;
        count_operate_depth_by_bitwidth_and_depth (latch_7_c_bitwidth, latch_7_DEPTH, latch_7_OPERATE_DEPTH);
    end
    else begin
        if (AESL_done_index_reg === 1) begin
            read_latch_7_run_flag = 1; 
        end
        if (TRAN_control_transaction_done_in === 1) begin
            latch_7_read_data_finish <= 0;
            read_latch_7_count = 0; 
        end
        if (read_one_latch_7_data_done === 1) begin
            read_latch_7_count = read_latch_7_count + 1;
            if (read_latch_7_count == latch_7_OPERATE_DEPTH) begin
                read_latch_7_run_flag <= 0; 
                latch_7_read_data_finish <= 1;
            end
        end
    end
end

initial begin : read_latch_7
    integer read_latch_7_resp;
    integer process_num;
    integer get_vld;
    integer four_byte_num;
    integer c_bitwidth;
    integer i;
    integer j;

    wait(reset === 1);
    @(posedge clk);
    c_bitwidth = latch_7_c_bitwidth;
    process_num = 7;
    count_c_data_four_byte_num_by_bitwidth (c_bitwidth , four_byte_num) ;
    while (1) begin
        process_7_finish <= 0;
        if (ongoing_process_number === process_num && process_busy === 0 ) begin
            if (read_latch_7_run_flag === 1) begin
                process_busy = 1;
                get_vld = 0;
                //read latch_7 vld
                read (latch_7_valid_out_addr, RDATA_reg, read_latch_7_resp);
                if (RDATA_reg[0 : 0] == 1) begin
                    get_vld = 1;
                end
                if (get_vld == 1) begin
                    //read latch_7 data 
                    for (i = 0 ; i < four_byte_num ; i = i+1) begin
                        read (latch_7_data_out_addr + read_latch_7_count * four_byte_num * 4 + i * 4, RDATA_reg, read_latch_7_resp);
                        if (latch_7_c_bitwidth < 32) begin
                            mem_latch_7[read_latch_7_count] <= RDATA_reg;
                        end
                        else begin
                            for (j=0 ; j < 32 ; j = j + 1) begin
                                if (i*32 + j < latch_7_c_bitwidth) begin
                                    mem_latch_7[read_latch_7_count][i*32 + j] <= RDATA_reg[j];
                                end
                            end
                        end
                    end
                    
                    read_one_latch_7_data_done <= 1;
                    @(posedge clk);
                    read_one_latch_7_data_done <= 0;
                end    
                process_busy = 0;
            end    
            process_7_finish <= 1;
        end
        @(posedge clk);
    end    
end
always @(reset or posedge clk) begin
    if (reset == 0) begin
        latch_8_read_data_finish <= 0;
        read_latch_8_run_flag <= 0; 
        read_latch_8_count = 0;
        count_operate_depth_by_bitwidth_and_depth (latch_8_c_bitwidth, latch_8_DEPTH, latch_8_OPERATE_DEPTH);
    end
    else begin
        if (AESL_done_index_reg === 1) begin
            read_latch_8_run_flag = 1; 
        end
        if (TRAN_control_transaction_done_in === 1) begin
            latch_8_read_data_finish <= 0;
            read_latch_8_count = 0; 
        end
        if (read_one_latch_8_data_done === 1) begin
            read_latch_8_count = read_latch_8_count + 1;
            if (read_latch_8_count == latch_8_OPERATE_DEPTH) begin
                read_latch_8_run_flag <= 0; 
                latch_8_read_data_finish <= 1;
            end
        end
    end
end

initial begin : read_latch_8
    integer read_latch_8_resp;
    integer process_num;
    integer get_vld;
    integer four_byte_num;
    integer c_bitwidth;
    integer i;
    integer j;

    wait(reset === 1);
    @(posedge clk);
    c_bitwidth = latch_8_c_bitwidth;
    process_num = 8;
    count_c_data_four_byte_num_by_bitwidth (c_bitwidth , four_byte_num) ;
    while (1) begin
        process_8_finish <= 0;
        if (ongoing_process_number === process_num && process_busy === 0 ) begin
            if (read_latch_8_run_flag === 1) begin
                process_busy = 1;
                get_vld = 0;
                //read latch_8 vld
                read (latch_8_valid_out_addr, RDATA_reg, read_latch_8_resp);
                if (RDATA_reg[0 : 0] == 1) begin
                    get_vld = 1;
                end
                if (get_vld == 1) begin
                    //read latch_8 data 
                    for (i = 0 ; i < four_byte_num ; i = i+1) begin
                        read (latch_8_data_out_addr + read_latch_8_count * four_byte_num * 4 + i * 4, RDATA_reg, read_latch_8_resp);
                        if (latch_8_c_bitwidth < 32) begin
                            mem_latch_8[read_latch_8_count] <= RDATA_reg;
                        end
                        else begin
                            for (j=0 ; j < 32 ; j = j + 1) begin
                                if (i*32 + j < latch_8_c_bitwidth) begin
                                    mem_latch_8[read_latch_8_count][i*32 + j] <= RDATA_reg[j];
                                end
                            end
                        end
                    end
                    
                    read_one_latch_8_data_done <= 1;
                    @(posedge clk);
                    read_one_latch_8_data_done <= 0;
                end    
                process_busy = 0;
            end    
            process_8_finish <= 1;
        end
        @(posedge clk);
    end    
end
always @(reset or posedge clk) begin
    if (reset == 0) begin
        latch_9_read_data_finish <= 0;
        read_latch_9_run_flag <= 0; 
        read_latch_9_count = 0;
        count_operate_depth_by_bitwidth_and_depth (latch_9_c_bitwidth, latch_9_DEPTH, latch_9_OPERATE_DEPTH);
    end
    else begin
        if (AESL_done_index_reg === 1) begin
            read_latch_9_run_flag = 1; 
        end
        if (TRAN_control_transaction_done_in === 1) begin
            latch_9_read_data_finish <= 0;
            read_latch_9_count = 0; 
        end
        if (read_one_latch_9_data_done === 1) begin
            read_latch_9_count = read_latch_9_count + 1;
            if (read_latch_9_count == latch_9_OPERATE_DEPTH) begin
                read_latch_9_run_flag <= 0; 
                latch_9_read_data_finish <= 1;
            end
        end
    end
end

initial begin : read_latch_9
    integer read_latch_9_resp;
    integer process_num;
    integer get_vld;
    integer four_byte_num;
    integer c_bitwidth;
    integer i;
    integer j;

    wait(reset === 1);
    @(posedge clk);
    c_bitwidth = latch_9_c_bitwidth;
    process_num = 9;
    count_c_data_four_byte_num_by_bitwidth (c_bitwidth , four_byte_num) ;
    while (1) begin
        process_9_finish <= 0;
        if (ongoing_process_number === process_num && process_busy === 0 ) begin
            if (read_latch_9_run_flag === 1) begin
                process_busy = 1;
                get_vld = 0;
                //read latch_9 vld
                read (latch_9_valid_out_addr, RDATA_reg, read_latch_9_resp);
                if (RDATA_reg[0 : 0] == 1) begin
                    get_vld = 1;
                end
                if (get_vld == 1) begin
                    //read latch_9 data 
                    for (i = 0 ; i < four_byte_num ; i = i+1) begin
                        read (latch_9_data_out_addr + read_latch_9_count * four_byte_num * 4 + i * 4, RDATA_reg, read_latch_9_resp);
                        if (latch_9_c_bitwidth < 32) begin
                            mem_latch_9[read_latch_9_count] <= RDATA_reg;
                        end
                        else begin
                            for (j=0 ; j < 32 ; j = j + 1) begin
                                if (i*32 + j < latch_9_c_bitwidth) begin
                                    mem_latch_9[read_latch_9_count][i*32 + j] <= RDATA_reg[j];
                                end
                            end
                        end
                    end
                    
                    read_one_latch_9_data_done <= 1;
                    @(posedge clk);
                    read_one_latch_9_data_done <= 0;
                end    
                process_busy = 0;
            end    
            process_9_finish <= 1;
        end
        @(posedge clk);
    end    
end
always @(reset or posedge clk) begin
    if (reset == 0) begin
        latch_10_read_data_finish <= 0;
        read_latch_10_run_flag <= 0; 
        read_latch_10_count = 0;
        count_operate_depth_by_bitwidth_and_depth (latch_10_c_bitwidth, latch_10_DEPTH, latch_10_OPERATE_DEPTH);
    end
    else begin
        if (AESL_done_index_reg === 1) begin
            read_latch_10_run_flag = 1; 
        end
        if (TRAN_control_transaction_done_in === 1) begin
            latch_10_read_data_finish <= 0;
            read_latch_10_count = 0; 
        end
        if (read_one_latch_10_data_done === 1) begin
            read_latch_10_count = read_latch_10_count + 1;
            if (read_latch_10_count == latch_10_OPERATE_DEPTH) begin
                read_latch_10_run_flag <= 0; 
                latch_10_read_data_finish <= 1;
            end
        end
    end
end

initial begin : read_latch_10
    integer read_latch_10_resp;
    integer process_num;
    integer get_vld;
    integer four_byte_num;
    integer c_bitwidth;
    integer i;
    integer j;

    wait(reset === 1);
    @(posedge clk);
    c_bitwidth = latch_10_c_bitwidth;
    process_num = 10;
    count_c_data_four_byte_num_by_bitwidth (c_bitwidth , four_byte_num) ;
    while (1) begin
        process_10_finish <= 0;
        if (ongoing_process_number === process_num && process_busy === 0 ) begin
            if (read_latch_10_run_flag === 1) begin
                process_busy = 1;
                get_vld = 0;
                //read latch_10 vld
                read (latch_10_valid_out_addr, RDATA_reg, read_latch_10_resp);
                if (RDATA_reg[0 : 0] == 1) begin
                    get_vld = 1;
                end
                if (get_vld == 1) begin
                    //read latch_10 data 
                    for (i = 0 ; i < four_byte_num ; i = i+1) begin
                        read (latch_10_data_out_addr + read_latch_10_count * four_byte_num * 4 + i * 4, RDATA_reg, read_latch_10_resp);
                        if (latch_10_c_bitwidth < 32) begin
                            mem_latch_10[read_latch_10_count] <= RDATA_reg;
                        end
                        else begin
                            for (j=0 ; j < 32 ; j = j + 1) begin
                                if (i*32 + j < latch_10_c_bitwidth) begin
                                    mem_latch_10[read_latch_10_count][i*32 + j] <= RDATA_reg[j];
                                end
                            end
                        end
                    end
                    
                    read_one_latch_10_data_done <= 1;
                    @(posedge clk);
                    read_one_latch_10_data_done <= 0;
                end    
                process_busy = 0;
            end    
            process_10_finish <= 1;
        end
        @(posedge clk);
    end    
end
always @(reset or posedge clk) begin
    if (reset == 0) begin
        latch_11_read_data_finish <= 0;
        read_latch_11_run_flag <= 0; 
        read_latch_11_count = 0;
        count_operate_depth_by_bitwidth_and_depth (latch_11_c_bitwidth, latch_11_DEPTH, latch_11_OPERATE_DEPTH);
    end
    else begin
        if (AESL_done_index_reg === 1) begin
            read_latch_11_run_flag = 1; 
        end
        if (TRAN_control_transaction_done_in === 1) begin
            latch_11_read_data_finish <= 0;
            read_latch_11_count = 0; 
        end
        if (read_one_latch_11_data_done === 1) begin
            read_latch_11_count = read_latch_11_count + 1;
            if (read_latch_11_count == latch_11_OPERATE_DEPTH) begin
                read_latch_11_run_flag <= 0; 
                latch_11_read_data_finish <= 1;
            end
        end
    end
end

initial begin : read_latch_11
    integer read_latch_11_resp;
    integer process_num;
    integer get_vld;
    integer four_byte_num;
    integer c_bitwidth;
    integer i;
    integer j;

    wait(reset === 1);
    @(posedge clk);
    c_bitwidth = latch_11_c_bitwidth;
    process_num = 11;
    count_c_data_four_byte_num_by_bitwidth (c_bitwidth , four_byte_num) ;
    while (1) begin
        process_11_finish <= 0;
        if (ongoing_process_number === process_num && process_busy === 0 ) begin
            if (read_latch_11_run_flag === 1) begin
                process_busy = 1;
                get_vld = 0;
                //read latch_11 vld
                read (latch_11_valid_out_addr, RDATA_reg, read_latch_11_resp);
                if (RDATA_reg[0 : 0] == 1) begin
                    get_vld = 1;
                end
                if (get_vld == 1) begin
                    //read latch_11 data 
                    for (i = 0 ; i < four_byte_num ; i = i+1) begin
                        read (latch_11_data_out_addr + read_latch_11_count * four_byte_num * 4 + i * 4, RDATA_reg, read_latch_11_resp);
                        if (latch_11_c_bitwidth < 32) begin
                            mem_latch_11[read_latch_11_count] <= RDATA_reg;
                        end
                        else begin
                            for (j=0 ; j < 32 ; j = j + 1) begin
                                if (i*32 + j < latch_11_c_bitwidth) begin
                                    mem_latch_11[read_latch_11_count][i*32 + j] <= RDATA_reg[j];
                                end
                            end
                        end
                    end
                    
                    read_one_latch_11_data_done <= 1;
                    @(posedge clk);
                    read_one_latch_11_data_done <= 0;
                end    
                process_busy = 0;
            end    
            process_11_finish <= 1;
        end
        @(posedge clk);
    end    
end
always @(reset or posedge clk) begin
    if (reset == 0) begin
        latch_12_read_data_finish <= 0;
        read_latch_12_run_flag <= 0; 
        read_latch_12_count = 0;
        count_operate_depth_by_bitwidth_and_depth (latch_12_c_bitwidth, latch_12_DEPTH, latch_12_OPERATE_DEPTH);
    end
    else begin
        if (AESL_done_index_reg === 1) begin
            read_latch_12_run_flag = 1; 
        end
        if (TRAN_control_transaction_done_in === 1) begin
            latch_12_read_data_finish <= 0;
            read_latch_12_count = 0; 
        end
        if (read_one_latch_12_data_done === 1) begin
            read_latch_12_count = read_latch_12_count + 1;
            if (read_latch_12_count == latch_12_OPERATE_DEPTH) begin
                read_latch_12_run_flag <= 0; 
                latch_12_read_data_finish <= 1;
            end
        end
    end
end

initial begin : read_latch_12
    integer read_latch_12_resp;
    integer process_num;
    integer get_vld;
    integer four_byte_num;
    integer c_bitwidth;
    integer i;
    integer j;

    wait(reset === 1);
    @(posedge clk);
    c_bitwidth = latch_12_c_bitwidth;
    process_num = 12;
    count_c_data_four_byte_num_by_bitwidth (c_bitwidth , four_byte_num) ;
    while (1) begin
        process_12_finish <= 0;
        if (ongoing_process_number === process_num && process_busy === 0 ) begin
            if (read_latch_12_run_flag === 1) begin
                process_busy = 1;
                get_vld = 0;
                //read latch_12 vld
                read (latch_12_valid_out_addr, RDATA_reg, read_latch_12_resp);
                if (RDATA_reg[0 : 0] == 1) begin
                    get_vld = 1;
                end
                if (get_vld == 1) begin
                    //read latch_12 data 
                    for (i = 0 ; i < four_byte_num ; i = i+1) begin
                        read (latch_12_data_out_addr + read_latch_12_count * four_byte_num * 4 + i * 4, RDATA_reg, read_latch_12_resp);
                        if (latch_12_c_bitwidth < 32) begin
                            mem_latch_12[read_latch_12_count] <= RDATA_reg;
                        end
                        else begin
                            for (j=0 ; j < 32 ; j = j + 1) begin
                                if (i*32 + j < latch_12_c_bitwidth) begin
                                    mem_latch_12[read_latch_12_count][i*32 + j] <= RDATA_reg[j];
                                end
                            end
                        end
                    end
                    
                    read_one_latch_12_data_done <= 1;
                    @(posedge clk);
                    read_one_latch_12_data_done <= 0;
                end    
                process_busy = 0;
            end    
            process_12_finish <= 1;
        end
        @(posedge clk);
    end    
end
always @(reset or posedge clk) begin
    if (reset == 0) begin
        latch_13_read_data_finish <= 0;
        read_latch_13_run_flag <= 0; 
        read_latch_13_count = 0;
        count_operate_depth_by_bitwidth_and_depth (latch_13_c_bitwidth, latch_13_DEPTH, latch_13_OPERATE_DEPTH);
    end
    else begin
        if (AESL_done_index_reg === 1) begin
            read_latch_13_run_flag = 1; 
        end
        if (TRAN_control_transaction_done_in === 1) begin
            latch_13_read_data_finish <= 0;
            read_latch_13_count = 0; 
        end
        if (read_one_latch_13_data_done === 1) begin
            read_latch_13_count = read_latch_13_count + 1;
            if (read_latch_13_count == latch_13_OPERATE_DEPTH) begin
                read_latch_13_run_flag <= 0; 
                latch_13_read_data_finish <= 1;
            end
        end
    end
end

initial begin : read_latch_13
    integer read_latch_13_resp;
    integer process_num;
    integer get_vld;
    integer four_byte_num;
    integer c_bitwidth;
    integer i;
    integer j;

    wait(reset === 1);
    @(posedge clk);
    c_bitwidth = latch_13_c_bitwidth;
    process_num = 13;
    count_c_data_four_byte_num_by_bitwidth (c_bitwidth , four_byte_num) ;
    while (1) begin
        process_13_finish <= 0;
        if (ongoing_process_number === process_num && process_busy === 0 ) begin
            if (read_latch_13_run_flag === 1) begin
                process_busy = 1;
                get_vld = 0;
                //read latch_13 vld
                read (latch_13_valid_out_addr, RDATA_reg, read_latch_13_resp);
                if (RDATA_reg[0 : 0] == 1) begin
                    get_vld = 1;
                end
                if (get_vld == 1) begin
                    //read latch_13 data 
                    for (i = 0 ; i < four_byte_num ; i = i+1) begin
                        read (latch_13_data_out_addr + read_latch_13_count * four_byte_num * 4 + i * 4, RDATA_reg, read_latch_13_resp);
                        if (latch_13_c_bitwidth < 32) begin
                            mem_latch_13[read_latch_13_count] <= RDATA_reg;
                        end
                        else begin
                            for (j=0 ; j < 32 ; j = j + 1) begin
                                if (i*32 + j < latch_13_c_bitwidth) begin
                                    mem_latch_13[read_latch_13_count][i*32 + j] <= RDATA_reg[j];
                                end
                            end
                        end
                    end
                    
                    read_one_latch_13_data_done <= 1;
                    @(posedge clk);
                    read_one_latch_13_data_done <= 0;
                end    
                process_busy = 0;
            end    
            process_13_finish <= 1;
        end
        @(posedge clk);
    end    
end
always @(reset or posedge clk) begin
    if (reset == 0) begin
        latch_14_read_data_finish <= 0;
        read_latch_14_run_flag <= 0; 
        read_latch_14_count = 0;
        count_operate_depth_by_bitwidth_and_depth (latch_14_c_bitwidth, latch_14_DEPTH, latch_14_OPERATE_DEPTH);
    end
    else begin
        if (AESL_done_index_reg === 1) begin
            read_latch_14_run_flag = 1; 
        end
        if (TRAN_control_transaction_done_in === 1) begin
            latch_14_read_data_finish <= 0;
            read_latch_14_count = 0; 
        end
        if (read_one_latch_14_data_done === 1) begin
            read_latch_14_count = read_latch_14_count + 1;
            if (read_latch_14_count == latch_14_OPERATE_DEPTH) begin
                read_latch_14_run_flag <= 0; 
                latch_14_read_data_finish <= 1;
            end
        end
    end
end

initial begin : read_latch_14
    integer read_latch_14_resp;
    integer process_num;
    integer get_vld;
    integer four_byte_num;
    integer c_bitwidth;
    integer i;
    integer j;

    wait(reset === 1);
    @(posedge clk);
    c_bitwidth = latch_14_c_bitwidth;
    process_num = 14;
    count_c_data_four_byte_num_by_bitwidth (c_bitwidth , four_byte_num) ;
    while (1) begin
        process_14_finish <= 0;
        if (ongoing_process_number === process_num && process_busy === 0 ) begin
            if (read_latch_14_run_flag === 1) begin
                process_busy = 1;
                get_vld = 0;
                //read latch_14 vld
                read (latch_14_valid_out_addr, RDATA_reg, read_latch_14_resp);
                if (RDATA_reg[0 : 0] == 1) begin
                    get_vld = 1;
                end
                if (get_vld == 1) begin
                    //read latch_14 data 
                    for (i = 0 ; i < four_byte_num ; i = i+1) begin
                        read (latch_14_data_out_addr + read_latch_14_count * four_byte_num * 4 + i * 4, RDATA_reg, read_latch_14_resp);
                        if (latch_14_c_bitwidth < 32) begin
                            mem_latch_14[read_latch_14_count] <= RDATA_reg;
                        end
                        else begin
                            for (j=0 ; j < 32 ; j = j + 1) begin
                                if (i*32 + j < latch_14_c_bitwidth) begin
                                    mem_latch_14[read_latch_14_count][i*32 + j] <= RDATA_reg[j];
                                end
                            end
                        end
                    end
                    
                    read_one_latch_14_data_done <= 1;
                    @(posedge clk);
                    read_one_latch_14_data_done <= 0;
                end    
                process_busy = 0;
            end    
            process_14_finish <= 1;
        end
        @(posedge clk);
    end    
end
always @(reset or posedge clk) begin
    if (reset == 0) begin
        latch_15_read_data_finish <= 0;
        read_latch_15_run_flag <= 0; 
        read_latch_15_count = 0;
        count_operate_depth_by_bitwidth_and_depth (latch_15_c_bitwidth, latch_15_DEPTH, latch_15_OPERATE_DEPTH);
    end
    else begin
        if (AESL_done_index_reg === 1) begin
            read_latch_15_run_flag = 1; 
        end
        if (TRAN_control_transaction_done_in === 1) begin
            latch_15_read_data_finish <= 0;
            read_latch_15_count = 0; 
        end
        if (read_one_latch_15_data_done === 1) begin
            read_latch_15_count = read_latch_15_count + 1;
            if (read_latch_15_count == latch_15_OPERATE_DEPTH) begin
                read_latch_15_run_flag <= 0; 
                latch_15_read_data_finish <= 1;
            end
        end
    end
end

initial begin : read_latch_15
    integer read_latch_15_resp;
    integer process_num;
    integer get_vld;
    integer four_byte_num;
    integer c_bitwidth;
    integer i;
    integer j;

    wait(reset === 1);
    @(posedge clk);
    c_bitwidth = latch_15_c_bitwidth;
    process_num = 15;
    count_c_data_four_byte_num_by_bitwidth (c_bitwidth , four_byte_num) ;
    while (1) begin
        process_15_finish <= 0;
        if (ongoing_process_number === process_num && process_busy === 0 ) begin
            if (read_latch_15_run_flag === 1) begin
                process_busy = 1;
                get_vld = 0;
                //read latch_15 vld
                read (latch_15_valid_out_addr, RDATA_reg, read_latch_15_resp);
                if (RDATA_reg[0 : 0] == 1) begin
                    get_vld = 1;
                end
                if (get_vld == 1) begin
                    //read latch_15 data 
                    for (i = 0 ; i < four_byte_num ; i = i+1) begin
                        read (latch_15_data_out_addr + read_latch_15_count * four_byte_num * 4 + i * 4, RDATA_reg, read_latch_15_resp);
                        if (latch_15_c_bitwidth < 32) begin
                            mem_latch_15[read_latch_15_count] <= RDATA_reg;
                        end
                        else begin
                            for (j=0 ; j < 32 ; j = j + 1) begin
                                if (i*32 + j < latch_15_c_bitwidth) begin
                                    mem_latch_15[read_latch_15_count][i*32 + j] <= RDATA_reg[j];
                                end
                            end
                        end
                    end
                    
                    read_one_latch_15_data_done <= 1;
                    @(posedge clk);
                    read_one_latch_15_data_done <= 0;
                end    
                process_busy = 0;
            end    
            process_15_finish <= 1;
        end
        @(posedge clk);
    end    
end
//------------------------Task and function-------------- 
task read_token; 
    input integer fp; 
    output reg [127 : 0] token;
    integer ret;
    begin
        token = "";
        ret = 0;
        ret = $fscanf(fp,"%s",token);
    end 
endtask 
 
//------------------------Write file----------------------- 
 
// Write data to file 
 
initial begin : write_latch_0_file_proc 
  integer fp; 
  integer factor; 
  integer transaction_idx; 
  reg [latch_0_c_bitwidth - 1 : 0] tmp_cache_mem; 
  reg [ 100*8 : 1] str;
  integer i; 
  transaction_idx = 0; 
  count_seperate_factor_by_bitwidth (latch_0_c_bitwidth , factor);
  while(1) begin 
      @(posedge clk);
      while (latch_0_read_data_finish !== 1 || TRAN_control_transaction_done_in === 1) begin
          @(posedge clk);
      end
      # 0.1;
      fp = $fopen(`TV_OUT_latch_0, "a"); 
      if(fp == 0) begin       // Failed to open file 
          $display("Failed to open file \"%s\"!", `TV_OUT_latch_0); 
          $finish; 
      end 
      $fdisplay(fp, "[[transaction]] %d", transaction_idx);
      for (i = 0; i < (latch_0_DEPTH - latch_0_DEPTH % factor); i = i + 1) begin
          if (factor == 4) begin
              if (i%factor == 0) begin
                  tmp_cache_mem = mem_latch_0[i/factor][7:0];
              end
              if (i%factor == 1) begin
                  tmp_cache_mem = mem_latch_0[i/factor][15:8];
              end
              if (i%factor == 2) begin
                  tmp_cache_mem = mem_latch_0[i/factor][23:16];
              end
              if (i%factor == 3) begin
                  tmp_cache_mem = mem_latch_0[i/factor][31:24];
              end
              $fdisplay(fp,"0x%x",tmp_cache_mem);
          end
          if (factor == 2) begin
              if (i%factor == 0) begin
                  tmp_cache_mem = mem_latch_0[i/factor][15:0];
              end
              if (i%factor == 1) begin
                  tmp_cache_mem = mem_latch_0[i/factor][31:16];
              end
              $fdisplay(fp,"0x%x",tmp_cache_mem);
          end
          if (factor == 1) begin
              $fdisplay(fp,"0x%x",mem_latch_0[i]);
          end
      end 
      if (factor == 4) begin
          if ((latch_0_DEPTH - 1) % factor == 2) begin
              $fdisplay(fp,"0x%x",mem_latch_0[latch_0_DEPTH / factor][7:0]);
              $fdisplay(fp,"0x%x",mem_latch_0[latch_0_DEPTH / factor][15:8]);
              $fdisplay(fp,"0x%x",mem_latch_0[latch_0_DEPTH / factor][23:16]);
          end
          if ((latch_0_DEPTH - 1) % factor == 1) begin
              $fdisplay(fp,"0x%x",mem_latch_0[latch_0_DEPTH / factor][7:0]);
              $fdisplay(fp,"0x%x",mem_latch_0[latch_0_DEPTH / factor][15:8]);
          end
          if ((latch_0_DEPTH - 1) % factor == 0) begin
              $fdisplay(fp,"0x%x",mem_latch_0[latch_0_DEPTH / factor][7:0]);
          end
      end
      if (factor == 2) begin
          if ((latch_0_DEPTH - 1) % factor == 0) begin
              $fdisplay(fp,"0x%x",mem_latch_0[latch_0_DEPTH / factor][15:0]);
          end
      end
      $fdisplay(fp, "[[/transaction]]");
      transaction_idx = transaction_idx + 1;
      $fclose(fp); 
      while (TRAN_control_start_in !== 1) begin
          @(posedge clk);
      end
  end 
end 
 
//------------------------Write file----------------------- 
 
// Write data to file 
 
initial begin : write_latch_1_file_proc 
  integer fp; 
  integer factor; 
  integer transaction_idx; 
  reg [latch_1_c_bitwidth - 1 : 0] tmp_cache_mem; 
  reg [ 100*8 : 1] str;
  integer i; 
  transaction_idx = 0; 
  count_seperate_factor_by_bitwidth (latch_1_c_bitwidth , factor);
  while(1) begin 
      @(posedge clk);
      while (latch_1_read_data_finish !== 1 || TRAN_control_transaction_done_in === 1) begin
          @(posedge clk);
      end
      # 0.1;
      fp = $fopen(`TV_OUT_latch_1, "a"); 
      if(fp == 0) begin       // Failed to open file 
          $display("Failed to open file \"%s\"!", `TV_OUT_latch_1); 
          $finish; 
      end 
      $fdisplay(fp, "[[transaction]] %d", transaction_idx);
      for (i = 0; i < (latch_1_DEPTH - latch_1_DEPTH % factor); i = i + 1) begin
          if (factor == 4) begin
              if (i%factor == 0) begin
                  tmp_cache_mem = mem_latch_1[i/factor][7:0];
              end
              if (i%factor == 1) begin
                  tmp_cache_mem = mem_latch_1[i/factor][15:8];
              end
              if (i%factor == 2) begin
                  tmp_cache_mem = mem_latch_1[i/factor][23:16];
              end
              if (i%factor == 3) begin
                  tmp_cache_mem = mem_latch_1[i/factor][31:24];
              end
              $fdisplay(fp,"0x%x",tmp_cache_mem);
          end
          if (factor == 2) begin
              if (i%factor == 0) begin
                  tmp_cache_mem = mem_latch_1[i/factor][15:0];
              end
              if (i%factor == 1) begin
                  tmp_cache_mem = mem_latch_1[i/factor][31:16];
              end
              $fdisplay(fp,"0x%x",tmp_cache_mem);
          end
          if (factor == 1) begin
              $fdisplay(fp,"0x%x",mem_latch_1[i]);
          end
      end 
      if (factor == 4) begin
          if ((latch_1_DEPTH - 1) % factor == 2) begin
              $fdisplay(fp,"0x%x",mem_latch_1[latch_1_DEPTH / factor][7:0]);
              $fdisplay(fp,"0x%x",mem_latch_1[latch_1_DEPTH / factor][15:8]);
              $fdisplay(fp,"0x%x",mem_latch_1[latch_1_DEPTH / factor][23:16]);
          end
          if ((latch_1_DEPTH - 1) % factor == 1) begin
              $fdisplay(fp,"0x%x",mem_latch_1[latch_1_DEPTH / factor][7:0]);
              $fdisplay(fp,"0x%x",mem_latch_1[latch_1_DEPTH / factor][15:8]);
          end
          if ((latch_1_DEPTH - 1) % factor == 0) begin
              $fdisplay(fp,"0x%x",mem_latch_1[latch_1_DEPTH / factor][7:0]);
          end
      end
      if (factor == 2) begin
          if ((latch_1_DEPTH - 1) % factor == 0) begin
              $fdisplay(fp,"0x%x",mem_latch_1[latch_1_DEPTH / factor][15:0]);
          end
      end
      $fdisplay(fp, "[[/transaction]]");
      transaction_idx = transaction_idx + 1;
      $fclose(fp); 
      while (TRAN_control_start_in !== 1) begin
          @(posedge clk);
      end
  end 
end 
 
//------------------------Write file----------------------- 
 
// Write data to file 
 
initial begin : write_latch_2_file_proc 
  integer fp; 
  integer factor; 
  integer transaction_idx; 
  reg [latch_2_c_bitwidth - 1 : 0] tmp_cache_mem; 
  reg [ 100*8 : 1] str;
  integer i; 
  transaction_idx = 0; 
  count_seperate_factor_by_bitwidth (latch_2_c_bitwidth , factor);
  while(1) begin 
      @(posedge clk);
      while (latch_2_read_data_finish !== 1 || TRAN_control_transaction_done_in === 1) begin
          @(posedge clk);
      end
      # 0.1;
      fp = $fopen(`TV_OUT_latch_2, "a"); 
      if(fp == 0) begin       // Failed to open file 
          $display("Failed to open file \"%s\"!", `TV_OUT_latch_2); 
          $finish; 
      end 
      $fdisplay(fp, "[[transaction]] %d", transaction_idx);
      for (i = 0; i < (latch_2_DEPTH - latch_2_DEPTH % factor); i = i + 1) begin
          if (factor == 4) begin
              if (i%factor == 0) begin
                  tmp_cache_mem = mem_latch_2[i/factor][7:0];
              end
              if (i%factor == 1) begin
                  tmp_cache_mem = mem_latch_2[i/factor][15:8];
              end
              if (i%factor == 2) begin
                  tmp_cache_mem = mem_latch_2[i/factor][23:16];
              end
              if (i%factor == 3) begin
                  tmp_cache_mem = mem_latch_2[i/factor][31:24];
              end
              $fdisplay(fp,"0x%x",tmp_cache_mem);
          end
          if (factor == 2) begin
              if (i%factor == 0) begin
                  tmp_cache_mem = mem_latch_2[i/factor][15:0];
              end
              if (i%factor == 1) begin
                  tmp_cache_mem = mem_latch_2[i/factor][31:16];
              end
              $fdisplay(fp,"0x%x",tmp_cache_mem);
          end
          if (factor == 1) begin
              $fdisplay(fp,"0x%x",mem_latch_2[i]);
          end
      end 
      if (factor == 4) begin
          if ((latch_2_DEPTH - 1) % factor == 2) begin
              $fdisplay(fp,"0x%x",mem_latch_2[latch_2_DEPTH / factor][7:0]);
              $fdisplay(fp,"0x%x",mem_latch_2[latch_2_DEPTH / factor][15:8]);
              $fdisplay(fp,"0x%x",mem_latch_2[latch_2_DEPTH / factor][23:16]);
          end
          if ((latch_2_DEPTH - 1) % factor == 1) begin
              $fdisplay(fp,"0x%x",mem_latch_2[latch_2_DEPTH / factor][7:0]);
              $fdisplay(fp,"0x%x",mem_latch_2[latch_2_DEPTH / factor][15:8]);
          end
          if ((latch_2_DEPTH - 1) % factor == 0) begin
              $fdisplay(fp,"0x%x",mem_latch_2[latch_2_DEPTH / factor][7:0]);
          end
      end
      if (factor == 2) begin
          if ((latch_2_DEPTH - 1) % factor == 0) begin
              $fdisplay(fp,"0x%x",mem_latch_2[latch_2_DEPTH / factor][15:0]);
          end
      end
      $fdisplay(fp, "[[/transaction]]");
      transaction_idx = transaction_idx + 1;
      $fclose(fp); 
      while (TRAN_control_start_in !== 1) begin
          @(posedge clk);
      end
  end 
end 
 
//------------------------Write file----------------------- 
 
// Write data to file 
 
initial begin : write_latch_3_file_proc 
  integer fp; 
  integer factor; 
  integer transaction_idx; 
  reg [latch_3_c_bitwidth - 1 : 0] tmp_cache_mem; 
  reg [ 100*8 : 1] str;
  integer i; 
  transaction_idx = 0; 
  count_seperate_factor_by_bitwidth (latch_3_c_bitwidth , factor);
  while(1) begin 
      @(posedge clk);
      while (latch_3_read_data_finish !== 1 || TRAN_control_transaction_done_in === 1) begin
          @(posedge clk);
      end
      # 0.1;
      fp = $fopen(`TV_OUT_latch_3, "a"); 
      if(fp == 0) begin       // Failed to open file 
          $display("Failed to open file \"%s\"!", `TV_OUT_latch_3); 
          $finish; 
      end 
      $fdisplay(fp, "[[transaction]] %d", transaction_idx);
      for (i = 0; i < (latch_3_DEPTH - latch_3_DEPTH % factor); i = i + 1) begin
          if (factor == 4) begin
              if (i%factor == 0) begin
                  tmp_cache_mem = mem_latch_3[i/factor][7:0];
              end
              if (i%factor == 1) begin
                  tmp_cache_mem = mem_latch_3[i/factor][15:8];
              end
              if (i%factor == 2) begin
                  tmp_cache_mem = mem_latch_3[i/factor][23:16];
              end
              if (i%factor == 3) begin
                  tmp_cache_mem = mem_latch_3[i/factor][31:24];
              end
              $fdisplay(fp,"0x%x",tmp_cache_mem);
          end
          if (factor == 2) begin
              if (i%factor == 0) begin
                  tmp_cache_mem = mem_latch_3[i/factor][15:0];
              end
              if (i%factor == 1) begin
                  tmp_cache_mem = mem_latch_3[i/factor][31:16];
              end
              $fdisplay(fp,"0x%x",tmp_cache_mem);
          end
          if (factor == 1) begin
              $fdisplay(fp,"0x%x",mem_latch_3[i]);
          end
      end 
      if (factor == 4) begin
          if ((latch_3_DEPTH - 1) % factor == 2) begin
              $fdisplay(fp,"0x%x",mem_latch_3[latch_3_DEPTH / factor][7:0]);
              $fdisplay(fp,"0x%x",mem_latch_3[latch_3_DEPTH / factor][15:8]);
              $fdisplay(fp,"0x%x",mem_latch_3[latch_3_DEPTH / factor][23:16]);
          end
          if ((latch_3_DEPTH - 1) % factor == 1) begin
              $fdisplay(fp,"0x%x",mem_latch_3[latch_3_DEPTH / factor][7:0]);
              $fdisplay(fp,"0x%x",mem_latch_3[latch_3_DEPTH / factor][15:8]);
          end
          if ((latch_3_DEPTH - 1) % factor == 0) begin
              $fdisplay(fp,"0x%x",mem_latch_3[latch_3_DEPTH / factor][7:0]);
          end
      end
      if (factor == 2) begin
          if ((latch_3_DEPTH - 1) % factor == 0) begin
              $fdisplay(fp,"0x%x",mem_latch_3[latch_3_DEPTH / factor][15:0]);
          end
      end
      $fdisplay(fp, "[[/transaction]]");
      transaction_idx = transaction_idx + 1;
      $fclose(fp); 
      while (TRAN_control_start_in !== 1) begin
          @(posedge clk);
      end
  end 
end 
 
//------------------------Write file----------------------- 
 
// Write data to file 
 
initial begin : write_latch_4_file_proc 
  integer fp; 
  integer factor; 
  integer transaction_idx; 
  reg [latch_4_c_bitwidth - 1 : 0] tmp_cache_mem; 
  reg [ 100*8 : 1] str;
  integer i; 
  transaction_idx = 0; 
  count_seperate_factor_by_bitwidth (latch_4_c_bitwidth , factor);
  while(1) begin 
      @(posedge clk);
      while (latch_4_read_data_finish !== 1 || TRAN_control_transaction_done_in === 1) begin
          @(posedge clk);
      end
      # 0.1;
      fp = $fopen(`TV_OUT_latch_4, "a"); 
      if(fp == 0) begin       // Failed to open file 
          $display("Failed to open file \"%s\"!", `TV_OUT_latch_4); 
          $finish; 
      end 
      $fdisplay(fp, "[[transaction]] %d", transaction_idx);
      for (i = 0; i < (latch_4_DEPTH - latch_4_DEPTH % factor); i = i + 1) begin
          if (factor == 4) begin
              if (i%factor == 0) begin
                  tmp_cache_mem = mem_latch_4[i/factor][7:0];
              end
              if (i%factor == 1) begin
                  tmp_cache_mem = mem_latch_4[i/factor][15:8];
              end
              if (i%factor == 2) begin
                  tmp_cache_mem = mem_latch_4[i/factor][23:16];
              end
              if (i%factor == 3) begin
                  tmp_cache_mem = mem_latch_4[i/factor][31:24];
              end
              $fdisplay(fp,"0x%x",tmp_cache_mem);
          end
          if (factor == 2) begin
              if (i%factor == 0) begin
                  tmp_cache_mem = mem_latch_4[i/factor][15:0];
              end
              if (i%factor == 1) begin
                  tmp_cache_mem = mem_latch_4[i/factor][31:16];
              end
              $fdisplay(fp,"0x%x",tmp_cache_mem);
          end
          if (factor == 1) begin
              $fdisplay(fp,"0x%x",mem_latch_4[i]);
          end
      end 
      if (factor == 4) begin
          if ((latch_4_DEPTH - 1) % factor == 2) begin
              $fdisplay(fp,"0x%x",mem_latch_4[latch_4_DEPTH / factor][7:0]);
              $fdisplay(fp,"0x%x",mem_latch_4[latch_4_DEPTH / factor][15:8]);
              $fdisplay(fp,"0x%x",mem_latch_4[latch_4_DEPTH / factor][23:16]);
          end
          if ((latch_4_DEPTH - 1) % factor == 1) begin
              $fdisplay(fp,"0x%x",mem_latch_4[latch_4_DEPTH / factor][7:0]);
              $fdisplay(fp,"0x%x",mem_latch_4[latch_4_DEPTH / factor][15:8]);
          end
          if ((latch_4_DEPTH - 1) % factor == 0) begin
              $fdisplay(fp,"0x%x",mem_latch_4[latch_4_DEPTH / factor][7:0]);
          end
      end
      if (factor == 2) begin
          if ((latch_4_DEPTH - 1) % factor == 0) begin
              $fdisplay(fp,"0x%x",mem_latch_4[latch_4_DEPTH / factor][15:0]);
          end
      end
      $fdisplay(fp, "[[/transaction]]");
      transaction_idx = transaction_idx + 1;
      $fclose(fp); 
      while (TRAN_control_start_in !== 1) begin
          @(posedge clk);
      end
  end 
end 
 
//------------------------Write file----------------------- 
 
// Write data to file 
 
initial begin : write_latch_5_file_proc 
  integer fp; 
  integer factor; 
  integer transaction_idx; 
  reg [latch_5_c_bitwidth - 1 : 0] tmp_cache_mem; 
  reg [ 100*8 : 1] str;
  integer i; 
  transaction_idx = 0; 
  count_seperate_factor_by_bitwidth (latch_5_c_bitwidth , factor);
  while(1) begin 
      @(posedge clk);
      while (latch_5_read_data_finish !== 1 || TRAN_control_transaction_done_in === 1) begin
          @(posedge clk);
      end
      # 0.1;
      fp = $fopen(`TV_OUT_latch_5, "a"); 
      if(fp == 0) begin       // Failed to open file 
          $display("Failed to open file \"%s\"!", `TV_OUT_latch_5); 
          $finish; 
      end 
      $fdisplay(fp, "[[transaction]] %d", transaction_idx);
      for (i = 0; i < (latch_5_DEPTH - latch_5_DEPTH % factor); i = i + 1) begin
          if (factor == 4) begin
              if (i%factor == 0) begin
                  tmp_cache_mem = mem_latch_5[i/factor][7:0];
              end
              if (i%factor == 1) begin
                  tmp_cache_mem = mem_latch_5[i/factor][15:8];
              end
              if (i%factor == 2) begin
                  tmp_cache_mem = mem_latch_5[i/factor][23:16];
              end
              if (i%factor == 3) begin
                  tmp_cache_mem = mem_latch_5[i/factor][31:24];
              end
              $fdisplay(fp,"0x%x",tmp_cache_mem);
          end
          if (factor == 2) begin
              if (i%factor == 0) begin
                  tmp_cache_mem = mem_latch_5[i/factor][15:0];
              end
              if (i%factor == 1) begin
                  tmp_cache_mem = mem_latch_5[i/factor][31:16];
              end
              $fdisplay(fp,"0x%x",tmp_cache_mem);
          end
          if (factor == 1) begin
              $fdisplay(fp,"0x%x",mem_latch_5[i]);
          end
      end 
      if (factor == 4) begin
          if ((latch_5_DEPTH - 1) % factor == 2) begin
              $fdisplay(fp,"0x%x",mem_latch_5[latch_5_DEPTH / factor][7:0]);
              $fdisplay(fp,"0x%x",mem_latch_5[latch_5_DEPTH / factor][15:8]);
              $fdisplay(fp,"0x%x",mem_latch_5[latch_5_DEPTH / factor][23:16]);
          end
          if ((latch_5_DEPTH - 1) % factor == 1) begin
              $fdisplay(fp,"0x%x",mem_latch_5[latch_5_DEPTH / factor][7:0]);
              $fdisplay(fp,"0x%x",mem_latch_5[latch_5_DEPTH / factor][15:8]);
          end
          if ((latch_5_DEPTH - 1) % factor == 0) begin
              $fdisplay(fp,"0x%x",mem_latch_5[latch_5_DEPTH / factor][7:0]);
          end
      end
      if (factor == 2) begin
          if ((latch_5_DEPTH - 1) % factor == 0) begin
              $fdisplay(fp,"0x%x",mem_latch_5[latch_5_DEPTH / factor][15:0]);
          end
      end
      $fdisplay(fp, "[[/transaction]]");
      transaction_idx = transaction_idx + 1;
      $fclose(fp); 
      while (TRAN_control_start_in !== 1) begin
          @(posedge clk);
      end
  end 
end 
 
//------------------------Write file----------------------- 
 
// Write data to file 
 
initial begin : write_latch_6_file_proc 
  integer fp; 
  integer factor; 
  integer transaction_idx; 
  reg [latch_6_c_bitwidth - 1 : 0] tmp_cache_mem; 
  reg [ 100*8 : 1] str;
  integer i; 
  transaction_idx = 0; 
  count_seperate_factor_by_bitwidth (latch_6_c_bitwidth , factor);
  while(1) begin 
      @(posedge clk);
      while (latch_6_read_data_finish !== 1 || TRAN_control_transaction_done_in === 1) begin
          @(posedge clk);
      end
      # 0.1;
      fp = $fopen(`TV_OUT_latch_6, "a"); 
      if(fp == 0) begin       // Failed to open file 
          $display("Failed to open file \"%s\"!", `TV_OUT_latch_6); 
          $finish; 
      end 
      $fdisplay(fp, "[[transaction]] %d", transaction_idx);
      for (i = 0; i < (latch_6_DEPTH - latch_6_DEPTH % factor); i = i + 1) begin
          if (factor == 4) begin
              if (i%factor == 0) begin
                  tmp_cache_mem = mem_latch_6[i/factor][7:0];
              end
              if (i%factor == 1) begin
                  tmp_cache_mem = mem_latch_6[i/factor][15:8];
              end
              if (i%factor == 2) begin
                  tmp_cache_mem = mem_latch_6[i/factor][23:16];
              end
              if (i%factor == 3) begin
                  tmp_cache_mem = mem_latch_6[i/factor][31:24];
              end
              $fdisplay(fp,"0x%x",tmp_cache_mem);
          end
          if (factor == 2) begin
              if (i%factor == 0) begin
                  tmp_cache_mem = mem_latch_6[i/factor][15:0];
              end
              if (i%factor == 1) begin
                  tmp_cache_mem = mem_latch_6[i/factor][31:16];
              end
              $fdisplay(fp,"0x%x",tmp_cache_mem);
          end
          if (factor == 1) begin
              $fdisplay(fp,"0x%x",mem_latch_6[i]);
          end
      end 
      if (factor == 4) begin
          if ((latch_6_DEPTH - 1) % factor == 2) begin
              $fdisplay(fp,"0x%x",mem_latch_6[latch_6_DEPTH / factor][7:0]);
              $fdisplay(fp,"0x%x",mem_latch_6[latch_6_DEPTH / factor][15:8]);
              $fdisplay(fp,"0x%x",mem_latch_6[latch_6_DEPTH / factor][23:16]);
          end
          if ((latch_6_DEPTH - 1) % factor == 1) begin
              $fdisplay(fp,"0x%x",mem_latch_6[latch_6_DEPTH / factor][7:0]);
              $fdisplay(fp,"0x%x",mem_latch_6[latch_6_DEPTH / factor][15:8]);
          end
          if ((latch_6_DEPTH - 1) % factor == 0) begin
              $fdisplay(fp,"0x%x",mem_latch_6[latch_6_DEPTH / factor][7:0]);
          end
      end
      if (factor == 2) begin
          if ((latch_6_DEPTH - 1) % factor == 0) begin
              $fdisplay(fp,"0x%x",mem_latch_6[latch_6_DEPTH / factor][15:0]);
          end
      end
      $fdisplay(fp, "[[/transaction]]");
      transaction_idx = transaction_idx + 1;
      $fclose(fp); 
      while (TRAN_control_start_in !== 1) begin
          @(posedge clk);
      end
  end 
end 
 
//------------------------Write file----------------------- 
 
// Write data to file 
 
initial begin : write_latch_7_file_proc 
  integer fp; 
  integer factor; 
  integer transaction_idx; 
  reg [latch_7_c_bitwidth - 1 : 0] tmp_cache_mem; 
  reg [ 100*8 : 1] str;
  integer i; 
  transaction_idx = 0; 
  count_seperate_factor_by_bitwidth (latch_7_c_bitwidth , factor);
  while(1) begin 
      @(posedge clk);
      while (latch_7_read_data_finish !== 1 || TRAN_control_transaction_done_in === 1) begin
          @(posedge clk);
      end
      # 0.1;
      fp = $fopen(`TV_OUT_latch_7, "a"); 
      if(fp == 0) begin       // Failed to open file 
          $display("Failed to open file \"%s\"!", `TV_OUT_latch_7); 
          $finish; 
      end 
      $fdisplay(fp, "[[transaction]] %d", transaction_idx);
      for (i = 0; i < (latch_7_DEPTH - latch_7_DEPTH % factor); i = i + 1) begin
          if (factor == 4) begin
              if (i%factor == 0) begin
                  tmp_cache_mem = mem_latch_7[i/factor][7:0];
              end
              if (i%factor == 1) begin
                  tmp_cache_mem = mem_latch_7[i/factor][15:8];
              end
              if (i%factor == 2) begin
                  tmp_cache_mem = mem_latch_7[i/factor][23:16];
              end
              if (i%factor == 3) begin
                  tmp_cache_mem = mem_latch_7[i/factor][31:24];
              end
              $fdisplay(fp,"0x%x",tmp_cache_mem);
          end
          if (factor == 2) begin
              if (i%factor == 0) begin
                  tmp_cache_mem = mem_latch_7[i/factor][15:0];
              end
              if (i%factor == 1) begin
                  tmp_cache_mem = mem_latch_7[i/factor][31:16];
              end
              $fdisplay(fp,"0x%x",tmp_cache_mem);
          end
          if (factor == 1) begin
              $fdisplay(fp,"0x%x",mem_latch_7[i]);
          end
      end 
      if (factor == 4) begin
          if ((latch_7_DEPTH - 1) % factor == 2) begin
              $fdisplay(fp,"0x%x",mem_latch_7[latch_7_DEPTH / factor][7:0]);
              $fdisplay(fp,"0x%x",mem_latch_7[latch_7_DEPTH / factor][15:8]);
              $fdisplay(fp,"0x%x",mem_latch_7[latch_7_DEPTH / factor][23:16]);
          end
          if ((latch_7_DEPTH - 1) % factor == 1) begin
              $fdisplay(fp,"0x%x",mem_latch_7[latch_7_DEPTH / factor][7:0]);
              $fdisplay(fp,"0x%x",mem_latch_7[latch_7_DEPTH / factor][15:8]);
          end
          if ((latch_7_DEPTH - 1) % factor == 0) begin
              $fdisplay(fp,"0x%x",mem_latch_7[latch_7_DEPTH / factor][7:0]);
          end
      end
      if (factor == 2) begin
          if ((latch_7_DEPTH - 1) % factor == 0) begin
              $fdisplay(fp,"0x%x",mem_latch_7[latch_7_DEPTH / factor][15:0]);
          end
      end
      $fdisplay(fp, "[[/transaction]]");
      transaction_idx = transaction_idx + 1;
      $fclose(fp); 
      while (TRAN_control_start_in !== 1) begin
          @(posedge clk);
      end
  end 
end 
 
//------------------------Write file----------------------- 
 
// Write data to file 
 
initial begin : write_latch_8_file_proc 
  integer fp; 
  integer factor; 
  integer transaction_idx; 
  reg [latch_8_c_bitwidth - 1 : 0] tmp_cache_mem; 
  reg [ 100*8 : 1] str;
  integer i; 
  transaction_idx = 0; 
  count_seperate_factor_by_bitwidth (latch_8_c_bitwidth , factor);
  while(1) begin 
      @(posedge clk);
      while (latch_8_read_data_finish !== 1 || TRAN_control_transaction_done_in === 1) begin
          @(posedge clk);
      end
      # 0.1;
      fp = $fopen(`TV_OUT_latch_8, "a"); 
      if(fp == 0) begin       // Failed to open file 
          $display("Failed to open file \"%s\"!", `TV_OUT_latch_8); 
          $finish; 
      end 
      $fdisplay(fp, "[[transaction]] %d", transaction_idx);
      for (i = 0; i < (latch_8_DEPTH - latch_8_DEPTH % factor); i = i + 1) begin
          if (factor == 4) begin
              if (i%factor == 0) begin
                  tmp_cache_mem = mem_latch_8[i/factor][7:0];
              end
              if (i%factor == 1) begin
                  tmp_cache_mem = mem_latch_8[i/factor][15:8];
              end
              if (i%factor == 2) begin
                  tmp_cache_mem = mem_latch_8[i/factor][23:16];
              end
              if (i%factor == 3) begin
                  tmp_cache_mem = mem_latch_8[i/factor][31:24];
              end
              $fdisplay(fp,"0x%x",tmp_cache_mem);
          end
          if (factor == 2) begin
              if (i%factor == 0) begin
                  tmp_cache_mem = mem_latch_8[i/factor][15:0];
              end
              if (i%factor == 1) begin
                  tmp_cache_mem = mem_latch_8[i/factor][31:16];
              end
              $fdisplay(fp,"0x%x",tmp_cache_mem);
          end
          if (factor == 1) begin
              $fdisplay(fp,"0x%x",mem_latch_8[i]);
          end
      end 
      if (factor == 4) begin
          if ((latch_8_DEPTH - 1) % factor == 2) begin
              $fdisplay(fp,"0x%x",mem_latch_8[latch_8_DEPTH / factor][7:0]);
              $fdisplay(fp,"0x%x",mem_latch_8[latch_8_DEPTH / factor][15:8]);
              $fdisplay(fp,"0x%x",mem_latch_8[latch_8_DEPTH / factor][23:16]);
          end
          if ((latch_8_DEPTH - 1) % factor == 1) begin
              $fdisplay(fp,"0x%x",mem_latch_8[latch_8_DEPTH / factor][7:0]);
              $fdisplay(fp,"0x%x",mem_latch_8[latch_8_DEPTH / factor][15:8]);
          end
          if ((latch_8_DEPTH - 1) % factor == 0) begin
              $fdisplay(fp,"0x%x",mem_latch_8[latch_8_DEPTH / factor][7:0]);
          end
      end
      if (factor == 2) begin
          if ((latch_8_DEPTH - 1) % factor == 0) begin
              $fdisplay(fp,"0x%x",mem_latch_8[latch_8_DEPTH / factor][15:0]);
          end
      end
      $fdisplay(fp, "[[/transaction]]");
      transaction_idx = transaction_idx + 1;
      $fclose(fp); 
      while (TRAN_control_start_in !== 1) begin
          @(posedge clk);
      end
  end 
end 
 
//------------------------Write file----------------------- 
 
// Write data to file 
 
initial begin : write_latch_9_file_proc 
  integer fp; 
  integer factor; 
  integer transaction_idx; 
  reg [latch_9_c_bitwidth - 1 : 0] tmp_cache_mem; 
  reg [ 100*8 : 1] str;
  integer i; 
  transaction_idx = 0; 
  count_seperate_factor_by_bitwidth (latch_9_c_bitwidth , factor);
  while(1) begin 
      @(posedge clk);
      while (latch_9_read_data_finish !== 1 || TRAN_control_transaction_done_in === 1) begin
          @(posedge clk);
      end
      # 0.1;
      fp = $fopen(`TV_OUT_latch_9, "a"); 
      if(fp == 0) begin       // Failed to open file 
          $display("Failed to open file \"%s\"!", `TV_OUT_latch_9); 
          $finish; 
      end 
      $fdisplay(fp, "[[transaction]] %d", transaction_idx);
      for (i = 0; i < (latch_9_DEPTH - latch_9_DEPTH % factor); i = i + 1) begin
          if (factor == 4) begin
              if (i%factor == 0) begin
                  tmp_cache_mem = mem_latch_9[i/factor][7:0];
              end
              if (i%factor == 1) begin
                  tmp_cache_mem = mem_latch_9[i/factor][15:8];
              end
              if (i%factor == 2) begin
                  tmp_cache_mem = mem_latch_9[i/factor][23:16];
              end
              if (i%factor == 3) begin
                  tmp_cache_mem = mem_latch_9[i/factor][31:24];
              end
              $fdisplay(fp,"0x%x",tmp_cache_mem);
          end
          if (factor == 2) begin
              if (i%factor == 0) begin
                  tmp_cache_mem = mem_latch_9[i/factor][15:0];
              end
              if (i%factor == 1) begin
                  tmp_cache_mem = mem_latch_9[i/factor][31:16];
              end
              $fdisplay(fp,"0x%x",tmp_cache_mem);
          end
          if (factor == 1) begin
              $fdisplay(fp,"0x%x",mem_latch_9[i]);
          end
      end 
      if (factor == 4) begin
          if ((latch_9_DEPTH - 1) % factor == 2) begin
              $fdisplay(fp,"0x%x",mem_latch_9[latch_9_DEPTH / factor][7:0]);
              $fdisplay(fp,"0x%x",mem_latch_9[latch_9_DEPTH / factor][15:8]);
              $fdisplay(fp,"0x%x",mem_latch_9[latch_9_DEPTH / factor][23:16]);
          end
          if ((latch_9_DEPTH - 1) % factor == 1) begin
              $fdisplay(fp,"0x%x",mem_latch_9[latch_9_DEPTH / factor][7:0]);
              $fdisplay(fp,"0x%x",mem_latch_9[latch_9_DEPTH / factor][15:8]);
          end
          if ((latch_9_DEPTH - 1) % factor == 0) begin
              $fdisplay(fp,"0x%x",mem_latch_9[latch_9_DEPTH / factor][7:0]);
          end
      end
      if (factor == 2) begin
          if ((latch_9_DEPTH - 1) % factor == 0) begin
              $fdisplay(fp,"0x%x",mem_latch_9[latch_9_DEPTH / factor][15:0]);
          end
      end
      $fdisplay(fp, "[[/transaction]]");
      transaction_idx = transaction_idx + 1;
      $fclose(fp); 
      while (TRAN_control_start_in !== 1) begin
          @(posedge clk);
      end
  end 
end 
 
//------------------------Write file----------------------- 
 
// Write data to file 
 
initial begin : write_latch_10_file_proc 
  integer fp; 
  integer factor; 
  integer transaction_idx; 
  reg [latch_10_c_bitwidth - 1 : 0] tmp_cache_mem; 
  reg [ 100*8 : 1] str;
  integer i; 
  transaction_idx = 0; 
  count_seperate_factor_by_bitwidth (latch_10_c_bitwidth , factor);
  while(1) begin 
      @(posedge clk);
      while (latch_10_read_data_finish !== 1 || TRAN_control_transaction_done_in === 1) begin
          @(posedge clk);
      end
      # 0.1;
      fp = $fopen(`TV_OUT_latch_10, "a"); 
      if(fp == 0) begin       // Failed to open file 
          $display("Failed to open file \"%s\"!", `TV_OUT_latch_10); 
          $finish; 
      end 
      $fdisplay(fp, "[[transaction]] %d", transaction_idx);
      for (i = 0; i < (latch_10_DEPTH - latch_10_DEPTH % factor); i = i + 1) begin
          if (factor == 4) begin
              if (i%factor == 0) begin
                  tmp_cache_mem = mem_latch_10[i/factor][7:0];
              end
              if (i%factor == 1) begin
                  tmp_cache_mem = mem_latch_10[i/factor][15:8];
              end
              if (i%factor == 2) begin
                  tmp_cache_mem = mem_latch_10[i/factor][23:16];
              end
              if (i%factor == 3) begin
                  tmp_cache_mem = mem_latch_10[i/factor][31:24];
              end
              $fdisplay(fp,"0x%x",tmp_cache_mem);
          end
          if (factor == 2) begin
              if (i%factor == 0) begin
                  tmp_cache_mem = mem_latch_10[i/factor][15:0];
              end
              if (i%factor == 1) begin
                  tmp_cache_mem = mem_latch_10[i/factor][31:16];
              end
              $fdisplay(fp,"0x%x",tmp_cache_mem);
          end
          if (factor == 1) begin
              $fdisplay(fp,"0x%x",mem_latch_10[i]);
          end
      end 
      if (factor == 4) begin
          if ((latch_10_DEPTH - 1) % factor == 2) begin
              $fdisplay(fp,"0x%x",mem_latch_10[latch_10_DEPTH / factor][7:0]);
              $fdisplay(fp,"0x%x",mem_latch_10[latch_10_DEPTH / factor][15:8]);
              $fdisplay(fp,"0x%x",mem_latch_10[latch_10_DEPTH / factor][23:16]);
          end
          if ((latch_10_DEPTH - 1) % factor == 1) begin
              $fdisplay(fp,"0x%x",mem_latch_10[latch_10_DEPTH / factor][7:0]);
              $fdisplay(fp,"0x%x",mem_latch_10[latch_10_DEPTH / factor][15:8]);
          end
          if ((latch_10_DEPTH - 1) % factor == 0) begin
              $fdisplay(fp,"0x%x",mem_latch_10[latch_10_DEPTH / factor][7:0]);
          end
      end
      if (factor == 2) begin
          if ((latch_10_DEPTH - 1) % factor == 0) begin
              $fdisplay(fp,"0x%x",mem_latch_10[latch_10_DEPTH / factor][15:0]);
          end
      end
      $fdisplay(fp, "[[/transaction]]");
      transaction_idx = transaction_idx + 1;
      $fclose(fp); 
      while (TRAN_control_start_in !== 1) begin
          @(posedge clk);
      end
  end 
end 
 
//------------------------Write file----------------------- 
 
// Write data to file 
 
initial begin : write_latch_11_file_proc 
  integer fp; 
  integer factor; 
  integer transaction_idx; 
  reg [latch_11_c_bitwidth - 1 : 0] tmp_cache_mem; 
  reg [ 100*8 : 1] str;
  integer i; 
  transaction_idx = 0; 
  count_seperate_factor_by_bitwidth (latch_11_c_bitwidth , factor);
  while(1) begin 
      @(posedge clk);
      while (latch_11_read_data_finish !== 1 || TRAN_control_transaction_done_in === 1) begin
          @(posedge clk);
      end
      # 0.1;
      fp = $fopen(`TV_OUT_latch_11, "a"); 
      if(fp == 0) begin       // Failed to open file 
          $display("Failed to open file \"%s\"!", `TV_OUT_latch_11); 
          $finish; 
      end 
      $fdisplay(fp, "[[transaction]] %d", transaction_idx);
      for (i = 0; i < (latch_11_DEPTH - latch_11_DEPTH % factor); i = i + 1) begin
          if (factor == 4) begin
              if (i%factor == 0) begin
                  tmp_cache_mem = mem_latch_11[i/factor][7:0];
              end
              if (i%factor == 1) begin
                  tmp_cache_mem = mem_latch_11[i/factor][15:8];
              end
              if (i%factor == 2) begin
                  tmp_cache_mem = mem_latch_11[i/factor][23:16];
              end
              if (i%factor == 3) begin
                  tmp_cache_mem = mem_latch_11[i/factor][31:24];
              end
              $fdisplay(fp,"0x%x",tmp_cache_mem);
          end
          if (factor == 2) begin
              if (i%factor == 0) begin
                  tmp_cache_mem = mem_latch_11[i/factor][15:0];
              end
              if (i%factor == 1) begin
                  tmp_cache_mem = mem_latch_11[i/factor][31:16];
              end
              $fdisplay(fp,"0x%x",tmp_cache_mem);
          end
          if (factor == 1) begin
              $fdisplay(fp,"0x%x",mem_latch_11[i]);
          end
      end 
      if (factor == 4) begin
          if ((latch_11_DEPTH - 1) % factor == 2) begin
              $fdisplay(fp,"0x%x",mem_latch_11[latch_11_DEPTH / factor][7:0]);
              $fdisplay(fp,"0x%x",mem_latch_11[latch_11_DEPTH / factor][15:8]);
              $fdisplay(fp,"0x%x",mem_latch_11[latch_11_DEPTH / factor][23:16]);
          end
          if ((latch_11_DEPTH - 1) % factor == 1) begin
              $fdisplay(fp,"0x%x",mem_latch_11[latch_11_DEPTH / factor][7:0]);
              $fdisplay(fp,"0x%x",mem_latch_11[latch_11_DEPTH / factor][15:8]);
          end
          if ((latch_11_DEPTH - 1) % factor == 0) begin
              $fdisplay(fp,"0x%x",mem_latch_11[latch_11_DEPTH / factor][7:0]);
          end
      end
      if (factor == 2) begin
          if ((latch_11_DEPTH - 1) % factor == 0) begin
              $fdisplay(fp,"0x%x",mem_latch_11[latch_11_DEPTH / factor][15:0]);
          end
      end
      $fdisplay(fp, "[[/transaction]]");
      transaction_idx = transaction_idx + 1;
      $fclose(fp); 
      while (TRAN_control_start_in !== 1) begin
          @(posedge clk);
      end
  end 
end 
 
//------------------------Write file----------------------- 
 
// Write data to file 
 
initial begin : write_latch_12_file_proc 
  integer fp; 
  integer factor; 
  integer transaction_idx; 
  reg [latch_12_c_bitwidth - 1 : 0] tmp_cache_mem; 
  reg [ 100*8 : 1] str;
  integer i; 
  transaction_idx = 0; 
  count_seperate_factor_by_bitwidth (latch_12_c_bitwidth , factor);
  while(1) begin 
      @(posedge clk);
      while (latch_12_read_data_finish !== 1 || TRAN_control_transaction_done_in === 1) begin
          @(posedge clk);
      end
      # 0.1;
      fp = $fopen(`TV_OUT_latch_12, "a"); 
      if(fp == 0) begin       // Failed to open file 
          $display("Failed to open file \"%s\"!", `TV_OUT_latch_12); 
          $finish; 
      end 
      $fdisplay(fp, "[[transaction]] %d", transaction_idx);
      for (i = 0; i < (latch_12_DEPTH - latch_12_DEPTH % factor); i = i + 1) begin
          if (factor == 4) begin
              if (i%factor == 0) begin
                  tmp_cache_mem = mem_latch_12[i/factor][7:0];
              end
              if (i%factor == 1) begin
                  tmp_cache_mem = mem_latch_12[i/factor][15:8];
              end
              if (i%factor == 2) begin
                  tmp_cache_mem = mem_latch_12[i/factor][23:16];
              end
              if (i%factor == 3) begin
                  tmp_cache_mem = mem_latch_12[i/factor][31:24];
              end
              $fdisplay(fp,"0x%x",tmp_cache_mem);
          end
          if (factor == 2) begin
              if (i%factor == 0) begin
                  tmp_cache_mem = mem_latch_12[i/factor][15:0];
              end
              if (i%factor == 1) begin
                  tmp_cache_mem = mem_latch_12[i/factor][31:16];
              end
              $fdisplay(fp,"0x%x",tmp_cache_mem);
          end
          if (factor == 1) begin
              $fdisplay(fp,"0x%x",mem_latch_12[i]);
          end
      end 
      if (factor == 4) begin
          if ((latch_12_DEPTH - 1) % factor == 2) begin
              $fdisplay(fp,"0x%x",mem_latch_12[latch_12_DEPTH / factor][7:0]);
              $fdisplay(fp,"0x%x",mem_latch_12[latch_12_DEPTH / factor][15:8]);
              $fdisplay(fp,"0x%x",mem_latch_12[latch_12_DEPTH / factor][23:16]);
          end
          if ((latch_12_DEPTH - 1) % factor == 1) begin
              $fdisplay(fp,"0x%x",mem_latch_12[latch_12_DEPTH / factor][7:0]);
              $fdisplay(fp,"0x%x",mem_latch_12[latch_12_DEPTH / factor][15:8]);
          end
          if ((latch_12_DEPTH - 1) % factor == 0) begin
              $fdisplay(fp,"0x%x",mem_latch_12[latch_12_DEPTH / factor][7:0]);
          end
      end
      if (factor == 2) begin
          if ((latch_12_DEPTH - 1) % factor == 0) begin
              $fdisplay(fp,"0x%x",mem_latch_12[latch_12_DEPTH / factor][15:0]);
          end
      end
      $fdisplay(fp, "[[/transaction]]");
      transaction_idx = transaction_idx + 1;
      $fclose(fp); 
      while (TRAN_control_start_in !== 1) begin
          @(posedge clk);
      end
  end 
end 
 
//------------------------Write file----------------------- 
 
// Write data to file 
 
initial begin : write_latch_13_file_proc 
  integer fp; 
  integer factor; 
  integer transaction_idx; 
  reg [latch_13_c_bitwidth - 1 : 0] tmp_cache_mem; 
  reg [ 100*8 : 1] str;
  integer i; 
  transaction_idx = 0; 
  count_seperate_factor_by_bitwidth (latch_13_c_bitwidth , factor);
  while(1) begin 
      @(posedge clk);
      while (latch_13_read_data_finish !== 1 || TRAN_control_transaction_done_in === 1) begin
          @(posedge clk);
      end
      # 0.1;
      fp = $fopen(`TV_OUT_latch_13, "a"); 
      if(fp == 0) begin       // Failed to open file 
          $display("Failed to open file \"%s\"!", `TV_OUT_latch_13); 
          $finish; 
      end 
      $fdisplay(fp, "[[transaction]] %d", transaction_idx);
      for (i = 0; i < (latch_13_DEPTH - latch_13_DEPTH % factor); i = i + 1) begin
          if (factor == 4) begin
              if (i%factor == 0) begin
                  tmp_cache_mem = mem_latch_13[i/factor][7:0];
              end
              if (i%factor == 1) begin
                  tmp_cache_mem = mem_latch_13[i/factor][15:8];
              end
              if (i%factor == 2) begin
                  tmp_cache_mem = mem_latch_13[i/factor][23:16];
              end
              if (i%factor == 3) begin
                  tmp_cache_mem = mem_latch_13[i/factor][31:24];
              end
              $fdisplay(fp,"0x%x",tmp_cache_mem);
          end
          if (factor == 2) begin
              if (i%factor == 0) begin
                  tmp_cache_mem = mem_latch_13[i/factor][15:0];
              end
              if (i%factor == 1) begin
                  tmp_cache_mem = mem_latch_13[i/factor][31:16];
              end
              $fdisplay(fp,"0x%x",tmp_cache_mem);
          end
          if (factor == 1) begin
              $fdisplay(fp,"0x%x",mem_latch_13[i]);
          end
      end 
      if (factor == 4) begin
          if ((latch_13_DEPTH - 1) % factor == 2) begin
              $fdisplay(fp,"0x%x",mem_latch_13[latch_13_DEPTH / factor][7:0]);
              $fdisplay(fp,"0x%x",mem_latch_13[latch_13_DEPTH / factor][15:8]);
              $fdisplay(fp,"0x%x",mem_latch_13[latch_13_DEPTH / factor][23:16]);
          end
          if ((latch_13_DEPTH - 1) % factor == 1) begin
              $fdisplay(fp,"0x%x",mem_latch_13[latch_13_DEPTH / factor][7:0]);
              $fdisplay(fp,"0x%x",mem_latch_13[latch_13_DEPTH / factor][15:8]);
          end
          if ((latch_13_DEPTH - 1) % factor == 0) begin
              $fdisplay(fp,"0x%x",mem_latch_13[latch_13_DEPTH / factor][7:0]);
          end
      end
      if (factor == 2) begin
          if ((latch_13_DEPTH - 1) % factor == 0) begin
              $fdisplay(fp,"0x%x",mem_latch_13[latch_13_DEPTH / factor][15:0]);
          end
      end
      $fdisplay(fp, "[[/transaction]]");
      transaction_idx = transaction_idx + 1;
      $fclose(fp); 
      while (TRAN_control_start_in !== 1) begin
          @(posedge clk);
      end
  end 
end 
 
//------------------------Write file----------------------- 
 
// Write data to file 
 
initial begin : write_latch_14_file_proc 
  integer fp; 
  integer factor; 
  integer transaction_idx; 
  reg [latch_14_c_bitwidth - 1 : 0] tmp_cache_mem; 
  reg [ 100*8 : 1] str;
  integer i; 
  transaction_idx = 0; 
  count_seperate_factor_by_bitwidth (latch_14_c_bitwidth , factor);
  while(1) begin 
      @(posedge clk);
      while (latch_14_read_data_finish !== 1 || TRAN_control_transaction_done_in === 1) begin
          @(posedge clk);
      end
      # 0.1;
      fp = $fopen(`TV_OUT_latch_14, "a"); 
      if(fp == 0) begin       // Failed to open file 
          $display("Failed to open file \"%s\"!", `TV_OUT_latch_14); 
          $finish; 
      end 
      $fdisplay(fp, "[[transaction]] %d", transaction_idx);
      for (i = 0; i < (latch_14_DEPTH - latch_14_DEPTH % factor); i = i + 1) begin
          if (factor == 4) begin
              if (i%factor == 0) begin
                  tmp_cache_mem = mem_latch_14[i/factor][7:0];
              end
              if (i%factor == 1) begin
                  tmp_cache_mem = mem_latch_14[i/factor][15:8];
              end
              if (i%factor == 2) begin
                  tmp_cache_mem = mem_latch_14[i/factor][23:16];
              end
              if (i%factor == 3) begin
                  tmp_cache_mem = mem_latch_14[i/factor][31:24];
              end
              $fdisplay(fp,"0x%x",tmp_cache_mem);
          end
          if (factor == 2) begin
              if (i%factor == 0) begin
                  tmp_cache_mem = mem_latch_14[i/factor][15:0];
              end
              if (i%factor == 1) begin
                  tmp_cache_mem = mem_latch_14[i/factor][31:16];
              end
              $fdisplay(fp,"0x%x",tmp_cache_mem);
          end
          if (factor == 1) begin
              $fdisplay(fp,"0x%x",mem_latch_14[i]);
          end
      end 
      if (factor == 4) begin
          if ((latch_14_DEPTH - 1) % factor == 2) begin
              $fdisplay(fp,"0x%x",mem_latch_14[latch_14_DEPTH / factor][7:0]);
              $fdisplay(fp,"0x%x",mem_latch_14[latch_14_DEPTH / factor][15:8]);
              $fdisplay(fp,"0x%x",mem_latch_14[latch_14_DEPTH / factor][23:16]);
          end
          if ((latch_14_DEPTH - 1) % factor == 1) begin
              $fdisplay(fp,"0x%x",mem_latch_14[latch_14_DEPTH / factor][7:0]);
              $fdisplay(fp,"0x%x",mem_latch_14[latch_14_DEPTH / factor][15:8]);
          end
          if ((latch_14_DEPTH - 1) % factor == 0) begin
              $fdisplay(fp,"0x%x",mem_latch_14[latch_14_DEPTH / factor][7:0]);
          end
      end
      if (factor == 2) begin
          if ((latch_14_DEPTH - 1) % factor == 0) begin
              $fdisplay(fp,"0x%x",mem_latch_14[latch_14_DEPTH / factor][15:0]);
          end
      end
      $fdisplay(fp, "[[/transaction]]");
      transaction_idx = transaction_idx + 1;
      $fclose(fp); 
      while (TRAN_control_start_in !== 1) begin
          @(posedge clk);
      end
  end 
end 
 
//------------------------Write file----------------------- 
 
// Write data to file 
 
initial begin : write_latch_15_file_proc 
  integer fp; 
  integer factor; 
  integer transaction_idx; 
  reg [latch_15_c_bitwidth - 1 : 0] tmp_cache_mem; 
  reg [ 100*8 : 1] str;
  integer i; 
  transaction_idx = 0; 
  count_seperate_factor_by_bitwidth (latch_15_c_bitwidth , factor);
  while(1) begin 
      @(posedge clk);
      while (latch_15_read_data_finish !== 1 || TRAN_control_transaction_done_in === 1) begin
          @(posedge clk);
      end
      # 0.1;
      fp = $fopen(`TV_OUT_latch_15, "a"); 
      if(fp == 0) begin       // Failed to open file 
          $display("Failed to open file \"%s\"!", `TV_OUT_latch_15); 
          $finish; 
      end 
      $fdisplay(fp, "[[transaction]] %d", transaction_idx);
      for (i = 0; i < (latch_15_DEPTH - latch_15_DEPTH % factor); i = i + 1) begin
          if (factor == 4) begin
              if (i%factor == 0) begin
                  tmp_cache_mem = mem_latch_15[i/factor][7:0];
              end
              if (i%factor == 1) begin
                  tmp_cache_mem = mem_latch_15[i/factor][15:8];
              end
              if (i%factor == 2) begin
                  tmp_cache_mem = mem_latch_15[i/factor][23:16];
              end
              if (i%factor == 3) begin
                  tmp_cache_mem = mem_latch_15[i/factor][31:24];
              end
              $fdisplay(fp,"0x%x",tmp_cache_mem);
          end
          if (factor == 2) begin
              if (i%factor == 0) begin
                  tmp_cache_mem = mem_latch_15[i/factor][15:0];
              end
              if (i%factor == 1) begin
                  tmp_cache_mem = mem_latch_15[i/factor][31:16];
              end
              $fdisplay(fp,"0x%x",tmp_cache_mem);
          end
          if (factor == 1) begin
              $fdisplay(fp,"0x%x",mem_latch_15[i]);
          end
      end 
      if (factor == 4) begin
          if ((latch_15_DEPTH - 1) % factor == 2) begin
              $fdisplay(fp,"0x%x",mem_latch_15[latch_15_DEPTH / factor][7:0]);
              $fdisplay(fp,"0x%x",mem_latch_15[latch_15_DEPTH / factor][15:8]);
              $fdisplay(fp,"0x%x",mem_latch_15[latch_15_DEPTH / factor][23:16]);
          end
          if ((latch_15_DEPTH - 1) % factor == 1) begin
              $fdisplay(fp,"0x%x",mem_latch_15[latch_15_DEPTH / factor][7:0]);
              $fdisplay(fp,"0x%x",mem_latch_15[latch_15_DEPTH / factor][15:8]);
          end
          if ((latch_15_DEPTH - 1) % factor == 0) begin
              $fdisplay(fp,"0x%x",mem_latch_15[latch_15_DEPTH / factor][7:0]);
          end
      end
      if (factor == 2) begin
          if ((latch_15_DEPTH - 1) % factor == 0) begin
              $fdisplay(fp,"0x%x",mem_latch_15[latch_15_DEPTH / factor][15:0]);
          end
      end
      $fdisplay(fp, "[[/transaction]]");
      transaction_idx = transaction_idx + 1;
      $fclose(fp); 
      while (TRAN_control_start_in !== 1) begin
          @(posedge clk);
      end
  end 
end 
 
endmodule
