// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2021.1 (64-bit)
// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// ==============================================================

`timescale 1 ns / 1 ps

`define TV_IN_inStrm_TDATA "../tv/cdatafile/c.pkt_fwd.autotvin_inStrm_V_data_V.dat"
`define INGRESS_STATUS_inStrm_TDATA "../tv/stream_size/stream_ingress_status_inStrm_V_data_V.dat"
`define TV_IN_inStrm_TKEEP "../tv/cdatafile/c.pkt_fwd.autotvin_inStrm_V_keep_V.dat"
`define INGRESS_STATUS_inStrm_TKEEP "../tv/stream_size/stream_ingress_status_inStrm_V_keep_V.dat"
`define TV_IN_inStrm_TSTRB "../tv/cdatafile/c.pkt_fwd.autotvin_inStrm_V_strb_V.dat"
`define INGRESS_STATUS_inStrm_TSTRB "../tv/stream_size/stream_ingress_status_inStrm_V_strb_V.dat"
`define TV_IN_inStrm_TLAST "../tv/cdatafile/c.pkt_fwd.autotvin_inStrm_V_last_V.dat"
`define INGRESS_STATUS_inStrm_TLAST "../tv/stream_size/stream_ingress_status_inStrm_V_last_V.dat"

`define AUTOTB_TRANSACTION_NUM 1

module AESL_axi_s_inStrm (
    input clk,
    input reset,
    output [512 - 1:0] TRAN_inStrm_TDATA,
    output [64 - 1:0] TRAN_inStrm_TKEEP,
    output [64 - 1:0] TRAN_inStrm_TSTRB,
    output TRAN_inStrm_TLAST,
    output TRAN_inStrm_TVALID,
    input TRAN_inStrm_TREADY,
    input ready,
    input done,
    output [31:0] transaction);

    wire TRAN_inStrm_TVALID_temp;
    wire inStrm_TDATA_full;
    wire inStrm_TDATA_empty;
    reg inStrm_TDATA_write_en;
    reg [512 - 1:0] inStrm_TDATA_write_data;
    reg inStrm_TDATA_read_en;
    wire [512 - 1:0] inStrm_TDATA_read_data;
    
    fifo #(145, 512) fifo_inStrm_TDATA (
        .reset(1'b0),
        .write_clock(clk),
        .write_en(inStrm_TDATA_write_en),
        .write_data(inStrm_TDATA_write_data),
        .read_clock(clk),
        .read_en(inStrm_TDATA_read_en),
        .read_data(inStrm_TDATA_read_data),
        .full(inStrm_TDATA_full),
        .empty(inStrm_TDATA_empty));
    
    always @ (*) begin
        inStrm_TDATA_write_en <= 0;
        inStrm_TDATA_read_en <= TRAN_inStrm_TREADY & TRAN_inStrm_TVALID;
    end
    
    assign TRAN_inStrm_TDATA = inStrm_TDATA_read_data;
    wire inStrm_TKEEP_full;
    wire inStrm_TKEEP_empty;
    reg inStrm_TKEEP_write_en;
    reg [64 - 1:0] inStrm_TKEEP_write_data;
    reg inStrm_TKEEP_read_en;
    wire [64 - 1:0] inStrm_TKEEP_read_data;
    
    fifo #(145, 64) fifo_inStrm_TKEEP (
        .reset(1'b0),
        .write_clock(clk),
        .write_en(inStrm_TKEEP_write_en),
        .write_data(inStrm_TKEEP_write_data),
        .read_clock(clk),
        .read_en(inStrm_TKEEP_read_en),
        .read_data(inStrm_TKEEP_read_data),
        .full(inStrm_TKEEP_full),
        .empty(inStrm_TKEEP_empty));
    
    always @ (*) begin
        inStrm_TKEEP_write_en <= 0;
        inStrm_TKEEP_read_en <= TRAN_inStrm_TREADY & TRAN_inStrm_TVALID;
    end
    
    assign TRAN_inStrm_TKEEP = inStrm_TKEEP_read_data;
    wire inStrm_TSTRB_full;
    wire inStrm_TSTRB_empty;
    reg inStrm_TSTRB_write_en;
    reg [64 - 1:0] inStrm_TSTRB_write_data;
    reg inStrm_TSTRB_read_en;
    wire [64 - 1:0] inStrm_TSTRB_read_data;
    
    fifo #(145, 64) fifo_inStrm_TSTRB (
        .reset(1'b0),
        .write_clock(clk),
        .write_en(inStrm_TSTRB_write_en),
        .write_data(inStrm_TSTRB_write_data),
        .read_clock(clk),
        .read_en(inStrm_TSTRB_read_en),
        .read_data(inStrm_TSTRB_read_data),
        .full(inStrm_TSTRB_full),
        .empty(inStrm_TSTRB_empty));
    
    always @ (*) begin
        inStrm_TSTRB_write_en <= 0;
        inStrm_TSTRB_read_en <= TRAN_inStrm_TREADY & TRAN_inStrm_TVALID;
    end
    
    assign TRAN_inStrm_TSTRB = inStrm_TSTRB_read_data;
    wire inStrm_TLAST_full;
    wire inStrm_TLAST_empty;
    reg inStrm_TLAST_write_en;
    reg [1 - 1:0] inStrm_TLAST_write_data;
    reg inStrm_TLAST_read_en;
    wire [1 - 1:0] inStrm_TLAST_read_data;
    
    fifo #(145, 1) fifo_inStrm_TLAST (
        .reset(1'b0),
        .write_clock(clk),
        .write_en(inStrm_TLAST_write_en),
        .write_data(inStrm_TLAST_write_data),
        .read_clock(clk),
        .read_en(inStrm_TLAST_read_en),
        .read_data(inStrm_TLAST_read_data),
        .full(inStrm_TLAST_full),
        .empty(inStrm_TLAST_empty));
    
    always @ (*) begin
        inStrm_TLAST_write_en <= 0;
        inStrm_TLAST_read_en <= TRAN_inStrm_TREADY & TRAN_inStrm_TVALID;
    end
    
    assign TRAN_inStrm_TLAST = inStrm_TLAST_read_data;
    assign TRAN_inStrm_TVALID = TRAN_inStrm_TVALID_temp;

    
    assign TRAN_inStrm_TVALID_temp = ~(inStrm_TDATA_empty || inStrm_TKEEP_empty || inStrm_TSTRB_empty || inStrm_TLAST_empty);
    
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
    
    reg [31:0] transaction_load_inStrm_TDATA;
    
    assign transaction = transaction_load_inStrm_TDATA;
    
    initial begin : AXI_stream_driver_inStrm_TDATA
        integer fp;
        reg [1047:0] token;
        reg [512 - 1:0] data;
        reg [1047:0] data_integer;
        integer fp_ingress_status;
        reg [1047:0] token_ingress_status;
        reg [31:0] ingress_status;
        reg [8 * 5:1] str;
        integer ret;
        
        transaction_load_inStrm_TDATA = 0;
        fifo_inStrm_TDATA.clear();
        wait (reset === 1);
        fp = $fopen(`TV_IN_inStrm_TDATA, "r");
        if (fp == 0) begin // Failed to open file
            $display("ERROR: Failed to open file \"%s\"!", `TV_IN_inStrm_TDATA);
            $finish;
        end
        fp_ingress_status = $fopen(`INGRESS_STATUS_inStrm_TDATA, "r");
        if (fp_ingress_status == 0) begin // Failed to open file
            $display("ERROR: Failed to open file \"%s\"!", `INGRESS_STATUS_inStrm_TDATA);
            $finish;
        end
        token = read_token(fp);
        token_ingress_status = read_token(fp_ingress_status);
        if (token != "[[[runtime]]]") begin
            $display("ERROR: token %s != [[[runtime]]]", token);
            $finish;
        end
        token = read_token(fp); // read 1st "[[transaction]]"
        token_ingress_status = read_token(fp_ingress_status);
        forever begin
            @ (negedge clk);
            if (ready == 1) begin
                if (token != "[[[/runtime]]]") begin
                    if (token != "[[transaction]]") begin
                        $display("ERROR: token %s != [[[transaction]]]", token);
                        $finish;
                    end
                    token = read_token(fp); // skip transaction number
                    token_ingress_status = read_token(fp_ingress_status); // skip transaction number
                    token_ingress_status = read_token(fp_ingress_status); // load ingress status at beginning of transaction
                    fifo_inStrm_TDATA.clear();
                    token = read_token(fp);
                    ret = $sscanf(token_ingress_status, "%d", ingress_status);
                    token_ingress_status = read_token(fp_ingress_status);
                    while (token != "[[/transaction]]") begin
                        if (fifo_inStrm_TDATA.full) begin
                            $display("ERROR: FIFO is full");
                            $finish;
                        end
                        ret = $sscanf(rm_0x(token), "%x", data_integer);
                        data = data_integer;
                        fifo_inStrm_TDATA.push(data);
                        token = read_token(fp);
                        ret = $sscanf(token_ingress_status, "%d", ingress_status);
                        token_ingress_status = read_token(fp_ingress_status);
                    end
                    token = read_token(fp);
                    token_ingress_status = read_token(fp_ingress_status);
                end else begin
                    if (fp != 0) begin
                        $fclose(fp);
                        fp = 0;
                    end
                    if (fp_ingress_status != 0) begin
                        $fclose(fp_ingress_status);
                        fp_ingress_status = 0;
                    end
                end
                transaction_load_inStrm_TDATA = transaction_load_inStrm_TDATA + 1;
            end
        end
    end
    
    reg [31:0] transaction_load_inStrm_TKEEP;
    
    initial begin : AXI_stream_driver_inStrm_TKEEP
        integer fp;
        reg [1047:0] token;
        reg [64 - 1:0] data;
        reg [1047:0] data_integer;
        integer fp_ingress_status;
        reg [1047:0] token_ingress_status;
        reg [31:0] ingress_status;
        reg [8 * 5:1] str;
        integer ret;
        
        transaction_load_inStrm_TKEEP = 0;
        fifo_inStrm_TKEEP.clear();
        wait (reset === 1);
        fp = $fopen(`TV_IN_inStrm_TKEEP, "r");
        if (fp == 0) begin // Failed to open file
            $display("ERROR: Failed to open file \"%s\"!", `TV_IN_inStrm_TKEEP);
            $finish;
        end
        fp_ingress_status = $fopen(`INGRESS_STATUS_inStrm_TKEEP, "r");
        if (fp_ingress_status == 0) begin // Failed to open file
            $display("ERROR: Failed to open file \"%s\"!", `INGRESS_STATUS_inStrm_TKEEP);
            $finish;
        end
        token = read_token(fp);
        token_ingress_status = read_token(fp_ingress_status);
        if (token != "[[[runtime]]]") begin
            $display("ERROR: token %s != [[[runtime]]]", token);
            $finish;
        end
        token = read_token(fp); // read 1st "[[transaction]]"
        token_ingress_status = read_token(fp_ingress_status);
        forever begin
            @ (negedge clk);
            if (ready == 1) begin
                if (token != "[[[/runtime]]]") begin
                    if (token != "[[transaction]]") begin
                        $display("ERROR: token %s != [[[transaction]]]", token);
                        $finish;
                    end
                    token = read_token(fp); // skip transaction number
                    token_ingress_status = read_token(fp_ingress_status); // skip transaction number
                    token_ingress_status = read_token(fp_ingress_status); // load ingress status at beginning of transaction
                    fifo_inStrm_TKEEP.clear();
                    token = read_token(fp);
                    ret = $sscanf(token_ingress_status, "%d", ingress_status);
                    token_ingress_status = read_token(fp_ingress_status);
                    while (token != "[[/transaction]]") begin
                        if (fifo_inStrm_TKEEP.full) begin
                            $display("ERROR: FIFO is full");
                            $finish;
                        end
                        ret = $sscanf(rm_0x(token), "%x", data_integer);
                        data = data_integer;
                        fifo_inStrm_TKEEP.push(data);
                        token = read_token(fp);
                        ret = $sscanf(token_ingress_status, "%d", ingress_status);
                        token_ingress_status = read_token(fp_ingress_status);
                    end
                    token = read_token(fp);
                    token_ingress_status = read_token(fp_ingress_status);
                end else begin
                    if (fp != 0) begin
                        $fclose(fp);
                        fp = 0;
                    end
                    if (fp_ingress_status != 0) begin
                        $fclose(fp_ingress_status);
                        fp_ingress_status = 0;
                    end
                end
                transaction_load_inStrm_TKEEP = transaction_load_inStrm_TKEEP + 1;
            end
        end
    end
    
    reg [31:0] transaction_load_inStrm_TSTRB;
    
    initial begin : AXI_stream_driver_inStrm_TSTRB
        integer fp;
        reg [1047:0] token;
        reg [64 - 1:0] data;
        reg [1047:0] data_integer;
        integer fp_ingress_status;
        reg [1047:0] token_ingress_status;
        reg [31:0] ingress_status;
        reg [8 * 5:1] str;
        integer ret;
        
        transaction_load_inStrm_TSTRB = 0;
        fifo_inStrm_TSTRB.clear();
        wait (reset === 1);
        fp = $fopen(`TV_IN_inStrm_TSTRB, "r");
        if (fp == 0) begin // Failed to open file
            $display("ERROR: Failed to open file \"%s\"!", `TV_IN_inStrm_TSTRB);
            $finish;
        end
        fp_ingress_status = $fopen(`INGRESS_STATUS_inStrm_TSTRB, "r");
        if (fp_ingress_status == 0) begin // Failed to open file
            $display("ERROR: Failed to open file \"%s\"!", `INGRESS_STATUS_inStrm_TSTRB);
            $finish;
        end
        token = read_token(fp);
        token_ingress_status = read_token(fp_ingress_status);
        if (token != "[[[runtime]]]") begin
            $display("ERROR: token %s != [[[runtime]]]", token);
            $finish;
        end
        token = read_token(fp); // read 1st "[[transaction]]"
        token_ingress_status = read_token(fp_ingress_status);
        forever begin
            @ (negedge clk);
            if (ready == 1) begin
                if (token != "[[[/runtime]]]") begin
                    if (token != "[[transaction]]") begin
                        $display("ERROR: token %s != [[[transaction]]]", token);
                        $finish;
                    end
                    token = read_token(fp); // skip transaction number
                    token_ingress_status = read_token(fp_ingress_status); // skip transaction number
                    token_ingress_status = read_token(fp_ingress_status); // load ingress status at beginning of transaction
                    fifo_inStrm_TSTRB.clear();
                    token = read_token(fp);
                    ret = $sscanf(token_ingress_status, "%d", ingress_status);
                    token_ingress_status = read_token(fp_ingress_status);
                    while (token != "[[/transaction]]") begin
                        if (fifo_inStrm_TSTRB.full) begin
                            $display("ERROR: FIFO is full");
                            $finish;
                        end
                        ret = $sscanf(rm_0x(token), "%x", data_integer);
                        data = data_integer;
                        fifo_inStrm_TSTRB.push(data);
                        token = read_token(fp);
                        ret = $sscanf(token_ingress_status, "%d", ingress_status);
                        token_ingress_status = read_token(fp_ingress_status);
                    end
                    token = read_token(fp);
                    token_ingress_status = read_token(fp_ingress_status);
                end else begin
                    if (fp != 0) begin
                        $fclose(fp);
                        fp = 0;
                    end
                    if (fp_ingress_status != 0) begin
                        $fclose(fp_ingress_status);
                        fp_ingress_status = 0;
                    end
                end
                transaction_load_inStrm_TSTRB = transaction_load_inStrm_TSTRB + 1;
            end
        end
    end
    
    reg [31:0] transaction_load_inStrm_TLAST;
    
    initial begin : AXI_stream_driver_inStrm_TLAST
        integer fp;
        reg [1047:0] token;
        reg [1 - 1:0] data;
        reg [1047:0] data_integer;
        integer fp_ingress_status;
        reg [1047:0] token_ingress_status;
        reg [31:0] ingress_status;
        reg [8 * 5:1] str;
        integer ret;
        
        transaction_load_inStrm_TLAST = 0;
        fifo_inStrm_TLAST.clear();
        wait (reset === 1);
        fp = $fopen(`TV_IN_inStrm_TLAST, "r");
        if (fp == 0) begin // Failed to open file
            $display("ERROR: Failed to open file \"%s\"!", `TV_IN_inStrm_TLAST);
            $finish;
        end
        fp_ingress_status = $fopen(`INGRESS_STATUS_inStrm_TLAST, "r");
        if (fp_ingress_status == 0) begin // Failed to open file
            $display("ERROR: Failed to open file \"%s\"!", `INGRESS_STATUS_inStrm_TLAST);
            $finish;
        end
        token = read_token(fp);
        token_ingress_status = read_token(fp_ingress_status);
        if (token != "[[[runtime]]]") begin
            $display("ERROR: token %s != [[[runtime]]]", token);
            $finish;
        end
        token = read_token(fp); // read 1st "[[transaction]]"
        token_ingress_status = read_token(fp_ingress_status);
        forever begin
            @ (negedge clk);
            if (ready == 1) begin
                if (token != "[[[/runtime]]]") begin
                    if (token != "[[transaction]]") begin
                        $display("ERROR: token %s != [[[transaction]]]", token);
                        $finish;
                    end
                    token = read_token(fp); // skip transaction number
                    token_ingress_status = read_token(fp_ingress_status); // skip transaction number
                    token_ingress_status = read_token(fp_ingress_status); // load ingress status at beginning of transaction
                    fifo_inStrm_TLAST.clear();
                    token = read_token(fp);
                    ret = $sscanf(token_ingress_status, "%d", ingress_status);
                    token_ingress_status = read_token(fp_ingress_status);
                    while (token != "[[/transaction]]") begin
                        if (fifo_inStrm_TLAST.full) begin
                            $display("ERROR: FIFO is full");
                            $finish;
                        end
                        ret = $sscanf(rm_0x(token), "%x", data_integer);
                        data = data_integer;
                        fifo_inStrm_TLAST.push(data);
                        token = read_token(fp);
                        ret = $sscanf(token_ingress_status, "%d", ingress_status);
                        token_ingress_status = read_token(fp_ingress_status);
                    end
                    token = read_token(fp);
                    token_ingress_status = read_token(fp_ingress_status);
                end else begin
                    if (fp != 0) begin
                        $fclose(fp);
                        fp = 0;
                    end
                    if (fp_ingress_status != 0) begin
                        $fclose(fp_ingress_status);
                        fp_ingress_status = 0;
                    end
                end
                transaction_load_inStrm_TLAST = transaction_load_inStrm_TLAST + 1;
            end
        end
    end

endmodule
