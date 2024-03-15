// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2021.1 (64-bit)
// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// ==============================================================

`timescale 1 ns / 1 ps

`define TV_OUT_outStrm_TDATA "../tv/rtldatafile/rtl.pkt_fwd.autotvout_outStrm_V_data_V.dat"
`define EGRESS_STATUS_outStrm_TDATA "../tv/stream_size/stream_egress_status_outStrm_V_data_V.dat"
`define TV_OUT_outStrm_TKEEP "../tv/rtldatafile/rtl.pkt_fwd.autotvout_outStrm_V_keep_V.dat"
`define EGRESS_STATUS_outStrm_TKEEP "../tv/stream_size/stream_egress_status_outStrm_V_keep_V.dat"
`define TV_OUT_outStrm_TSTRB "../tv/rtldatafile/rtl.pkt_fwd.autotvout_outStrm_V_strb_V.dat"
`define EGRESS_STATUS_outStrm_TSTRB "../tv/stream_size/stream_egress_status_outStrm_V_strb_V.dat"
`define TV_OUT_outStrm_TLAST "../tv/rtldatafile/rtl.pkt_fwd.autotvout_outStrm_V_last_V.dat"
`define EGRESS_STATUS_outStrm_TLAST "../tv/stream_size/stream_egress_status_outStrm_V_last_V.dat"

`define AUTOTB_TRANSACTION_NUM 1

module AESL_axi_s_outStrm (
    input clk,
    input reset,
    input [512 - 1:0] TRAN_outStrm_TDATA,
    input [64 - 1:0] TRAN_outStrm_TKEEP,
    input [64 - 1:0] TRAN_outStrm_TSTRB,
    input TRAN_outStrm_TLAST,
    input TRAN_outStrm_TVALID,
    output TRAN_outStrm_TREADY,
    input ready,
    input done,
    output [31:0] transaction);

    wire TRAN_outStrm_TVALID_temp;
    wire outStrm_TDATA_full;
    wire outStrm_TDATA_empty;
    reg outStrm_TDATA_write_en;
    reg [512 - 1:0] outStrm_TDATA_write_data;
    reg outStrm_TDATA_read_en;
    wire [512 - 1:0] outStrm_TDATA_read_data;
    
    fifo #(145, 512) fifo_outStrm_TDATA (
        .reset(1'b0),
        .write_clock(clk),
        .write_en(outStrm_TDATA_write_en),
        .write_data(outStrm_TDATA_write_data),
        .read_clock(clk),
        .read_en(outStrm_TDATA_read_en),
        .read_data(outStrm_TDATA_read_data),
        .full(outStrm_TDATA_full),
        .empty(outStrm_TDATA_empty));
    
    always @ (*) begin
        outStrm_TDATA_write_en <= TRAN_outStrm_TVALID;
        outStrm_TDATA_write_data <= TRAN_outStrm_TDATA;
        outStrm_TDATA_read_en <= 0;
    end
    wire outStrm_TKEEP_full;
    wire outStrm_TKEEP_empty;
    reg outStrm_TKEEP_write_en;
    reg [64 - 1:0] outStrm_TKEEP_write_data;
    reg outStrm_TKEEP_read_en;
    wire [64 - 1:0] outStrm_TKEEP_read_data;
    
    fifo #(145, 64) fifo_outStrm_TKEEP (
        .reset(1'b0),
        .write_clock(clk),
        .write_en(outStrm_TKEEP_write_en),
        .write_data(outStrm_TKEEP_write_data),
        .read_clock(clk),
        .read_en(outStrm_TKEEP_read_en),
        .read_data(outStrm_TKEEP_read_data),
        .full(outStrm_TKEEP_full),
        .empty(outStrm_TKEEP_empty));
    
    always @ (*) begin
        outStrm_TKEEP_write_en <= TRAN_outStrm_TVALID;
        outStrm_TKEEP_write_data <= TRAN_outStrm_TKEEP;
        outStrm_TKEEP_read_en <= 0;
    end
    wire outStrm_TSTRB_full;
    wire outStrm_TSTRB_empty;
    reg outStrm_TSTRB_write_en;
    reg [64 - 1:0] outStrm_TSTRB_write_data;
    reg outStrm_TSTRB_read_en;
    wire [64 - 1:0] outStrm_TSTRB_read_data;
    
    fifo #(145, 64) fifo_outStrm_TSTRB (
        .reset(1'b0),
        .write_clock(clk),
        .write_en(outStrm_TSTRB_write_en),
        .write_data(outStrm_TSTRB_write_data),
        .read_clock(clk),
        .read_en(outStrm_TSTRB_read_en),
        .read_data(outStrm_TSTRB_read_data),
        .full(outStrm_TSTRB_full),
        .empty(outStrm_TSTRB_empty));
    
    always @ (*) begin
        outStrm_TSTRB_write_en <= TRAN_outStrm_TVALID;
        outStrm_TSTRB_write_data <= TRAN_outStrm_TSTRB;
        outStrm_TSTRB_read_en <= 0;
    end
    wire outStrm_TLAST_full;
    wire outStrm_TLAST_empty;
    reg outStrm_TLAST_write_en;
    reg [1 - 1:0] outStrm_TLAST_write_data;
    reg outStrm_TLAST_read_en;
    wire [1 - 1:0] outStrm_TLAST_read_data;
    
    fifo #(145, 1) fifo_outStrm_TLAST (
        .reset(1'b0),
        .write_clock(clk),
        .write_en(outStrm_TLAST_write_en),
        .write_data(outStrm_TLAST_write_data),
        .read_clock(clk),
        .read_en(outStrm_TLAST_read_en),
        .read_data(outStrm_TLAST_read_data),
        .full(outStrm_TLAST_full),
        .empty(outStrm_TLAST_empty));
    
    always @ (*) begin
        outStrm_TLAST_write_en <= TRAN_outStrm_TVALID;
        outStrm_TLAST_write_data <= TRAN_outStrm_TLAST;
        outStrm_TLAST_read_en <= 0;
    end
    assign TRAN_outStrm_TVALID = TRAN_outStrm_TVALID_temp;

    
    assign TRAN_outStrm_TREADY = ~(outStrm_TDATA_full || outStrm_TKEEP_full || outStrm_TSTRB_full || outStrm_TLAST_full);
    
    function is_blank_char(input [7:0] in_char);
        if (in_char == " " || in_char == "\011" || in_char == "\012" || in_char == "\015") begin
            is_blank_char = 1;
        end else begin
            is_blank_char = 0;
        end
    endfunction
    
    function [1047:0] read_token(input integer fp);
        integer ret;
        begin
            read_token = "";
                    ret = 0;
                    ret = $fscanf(fp,"%s",read_token);
        end
    endfunction
    
    function [1047:0] rm_0x(input [1047:0] token);
        reg [1047:0] token_tmp;
        integer i;
        begin
            token_tmp = "";
            for (i = 0; token[15:0] != "0x"; token = token >> 8) begin
                token_tmp = (token[7:0] << (8 * i)) | token_tmp;
                i = i + 1;
            end
            rm_0x = token_tmp;
        end
    endfunction
    
    reg done_1;
    
    always @ (posedge clk or reset) begin
        if (~reset) begin
            done_1 <= 0;
        end else begin
            done_1 <= done;
        end
    end
    
    reg [31:0] transaction_save_outStrm_TDATA;
    
    assign transaction = transaction_save_outStrm_TDATA;
    
    initial begin : AXI_stream_receiver_outStrm_TDATA
        integer fp;
        reg [512 - 1:0] data;
        reg [8 * 5:1] str;
        
        transaction_save_outStrm_TDATA = 0;
        fifo_outStrm_TDATA.clear();
        wait (reset === 1);
        forever begin
            @ (negedge clk);
            if (done_1 == 1) begin
                fp = $fopen(`TV_OUT_outStrm_TDATA, "a");
                if (fp == 0) begin // Failed to open file
                    $display("ERROR: Failed to open file \"%s\"!", `TV_OUT_outStrm_TDATA);
                    $finish;
                end
                $fdisplay(fp, "[[transaction]] %d", transaction_save_outStrm_TDATA);
                while (~fifo_outStrm_TDATA.empty) begin
                    fifo_outStrm_TDATA.pop(data);
                    $fdisplay(fp, "0x%x", data);
                end
                $fdisplay(fp, "[[/transaction]]");
                transaction_save_outStrm_TDATA = transaction_save_outStrm_TDATA + 1;
                fifo_outStrm_TDATA.clear();
                $fclose(fp);
            end
        end
    end
    
    reg [31:0] transaction_save_outStrm_TKEEP;
    
    initial begin : AXI_stream_receiver_outStrm_TKEEP
        integer fp;
        reg [64 - 1:0] data;
        reg [8 * 5:1] str;
        
        transaction_save_outStrm_TKEEP = 0;
        fifo_outStrm_TKEEP.clear();
        wait (reset === 1);
        forever begin
            @ (negedge clk);
            if (done_1 == 1) begin
                fp = $fopen(`TV_OUT_outStrm_TKEEP, "a");
                if (fp == 0) begin // Failed to open file
                    $display("ERROR: Failed to open file \"%s\"!", `TV_OUT_outStrm_TKEEP);
                    $finish;
                end
                $fdisplay(fp, "[[transaction]] %d", transaction_save_outStrm_TKEEP);
                while (~fifo_outStrm_TKEEP.empty) begin
                    fifo_outStrm_TKEEP.pop(data);
                    $fdisplay(fp, "0x%x", data);
                end
                $fdisplay(fp, "[[/transaction]]");
                transaction_save_outStrm_TKEEP = transaction_save_outStrm_TKEEP + 1;
                fifo_outStrm_TKEEP.clear();
                $fclose(fp);
            end
        end
    end
    
    reg [31:0] transaction_save_outStrm_TSTRB;
    
    initial begin : AXI_stream_receiver_outStrm_TSTRB
        integer fp;
        reg [64 - 1:0] data;
        reg [8 * 5:1] str;
        
        transaction_save_outStrm_TSTRB = 0;
        fifo_outStrm_TSTRB.clear();
        wait (reset === 1);
        forever begin
            @ (negedge clk);
            if (done_1 == 1) begin
                fp = $fopen(`TV_OUT_outStrm_TSTRB, "a");
                if (fp == 0) begin // Failed to open file
                    $display("ERROR: Failed to open file \"%s\"!", `TV_OUT_outStrm_TSTRB);
                    $finish;
                end
                $fdisplay(fp, "[[transaction]] %d", transaction_save_outStrm_TSTRB);
                while (~fifo_outStrm_TSTRB.empty) begin
                    fifo_outStrm_TSTRB.pop(data);
                    $fdisplay(fp, "0x%x", data);
                end
                $fdisplay(fp, "[[/transaction]]");
                transaction_save_outStrm_TSTRB = transaction_save_outStrm_TSTRB + 1;
                fifo_outStrm_TSTRB.clear();
                $fclose(fp);
            end
        end
    end
    
    reg [31:0] transaction_save_outStrm_TLAST;
    
    initial begin : AXI_stream_receiver_outStrm_TLAST
        integer fp;
        reg [1 - 1:0] data;
        reg [8 * 5:1] str;
        
        transaction_save_outStrm_TLAST = 0;
        fifo_outStrm_TLAST.clear();
        wait (reset === 1);
        forever begin
            @ (negedge clk);
            if (done_1 == 1) begin
                fp = $fopen(`TV_OUT_outStrm_TLAST, "a");
                if (fp == 0) begin // Failed to open file
                    $display("ERROR: Failed to open file \"%s\"!", `TV_OUT_outStrm_TLAST);
                    $finish;
                end
                $fdisplay(fp, "[[transaction]] %d", transaction_save_outStrm_TLAST);
                while (~fifo_outStrm_TLAST.empty) begin
                    fifo_outStrm_TLAST.pop(data);
                    $fdisplay(fp, "0x%x", data);
                end
                $fdisplay(fp, "[[/transaction]]");
                transaction_save_outStrm_TLAST = transaction_save_outStrm_TLAST + 1;
                fifo_outStrm_TLAST.clear();
                $fclose(fp);
            end
        end
    end

endmodule
