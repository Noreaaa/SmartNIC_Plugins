// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2021.1 (64-bit)
// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// ==============================================================
 `timescale 1ns/1ps


`define AUTOTB_DUT      pkt_fwd
`define AUTOTB_DUT_INST AESL_inst_pkt_fwd
`define AUTOTB_TOP      apatb_pkt_fwd_top
`define AUTOTB_LAT_RESULT_FILE "pkt_fwd.result.lat.rb"
`define AUTOTB_PER_RESULT_TRANS_FILE "pkt_fwd.performance.result.transaction.xml"
`define AUTOTB_TOP_INST AESL_inst_apatb_pkt_fwd_top
`define AUTOTB_MAX_ALLOW_LATENCY  15000000
`define AUTOTB_CLOCK_PERIOD_DIV2 1.25

`define AESL_DEPTH_table_r 1
`define AESL_DEPTH_udpDestPort 1
`define AESL_DEPTH_latch_0 1
`define AESL_DEPTH_latch_1 1
`define AESL_DEPTH_latch_2 1
`define AESL_DEPTH_latch_3 1
`define AESL_DEPTH_latch_4 1
`define AESL_DEPTH_latch_5 1
`define AESL_DEPTH_latch_6 1
`define AESL_DEPTH_latch_7 1
`define AESL_DEPTH_latch_8 1
`define AESL_DEPTH_latch_9 1
`define AESL_DEPTH_latch_10 1
`define AESL_DEPTH_latch_11 1
`define AESL_DEPTH_latch_12 1
`define AESL_DEPTH_latch_13 1
`define AESL_DEPTH_latch_14 1
`define AESL_DEPTH_latch_15 1
`define AESL_DEPTH_inStrm_V_data_V 1
`define AESL_DEPTH_inStrm_V_keep_V 1
`define AESL_DEPTH_inStrm_V_strb_V 1
`define AESL_DEPTH_inStrm_V_last_V 1
`define AESL_DEPTH_outStrm_V_data_V 1
`define AESL_DEPTH_outStrm_V_keep_V 1
`define AESL_DEPTH_outStrm_V_strb_V 1
`define AESL_DEPTH_outStrm_V_last_V 1
`define AUTOTB_TVIN_inStrm_V_data_V  "./c.pkt_fwd.autotvin_inStrm_V_data_V.dat"
`define AUTOTB_TVIN_inStrm_V_keep_V  "./c.pkt_fwd.autotvin_inStrm_V_keep_V.dat"
`define AUTOTB_TVIN_inStrm_V_strb_V  "./c.pkt_fwd.autotvin_inStrm_V_strb_V.dat"
`define AUTOTB_TVIN_inStrm_V_last_V  "./c.pkt_fwd.autotvin_inStrm_V_last_V.dat"
`define AUTOTB_TVIN_outStrm_V_data_V  "./c.pkt_fwd.autotvin_outStrm_V_data_V.dat"
`define AUTOTB_TVIN_outStrm_V_keep_V  "./c.pkt_fwd.autotvin_outStrm_V_keep_V.dat"
`define AUTOTB_TVIN_outStrm_V_strb_V  "./c.pkt_fwd.autotvin_outStrm_V_strb_V.dat"
`define AUTOTB_TVIN_outStrm_V_last_V  "./c.pkt_fwd.autotvin_outStrm_V_last_V.dat"
`define AUTOTB_TVIN_inStrm_V_data_V_out_wrapc  "./rtl.pkt_fwd.autotvin_inStrm_V_data_V.dat"
`define AUTOTB_TVIN_inStrm_V_keep_V_out_wrapc  "./rtl.pkt_fwd.autotvin_inStrm_V_keep_V.dat"
`define AUTOTB_TVIN_inStrm_V_strb_V_out_wrapc  "./rtl.pkt_fwd.autotvin_inStrm_V_strb_V.dat"
`define AUTOTB_TVIN_inStrm_V_last_V_out_wrapc  "./rtl.pkt_fwd.autotvin_inStrm_V_last_V.dat"
`define AUTOTB_TVIN_outStrm_V_data_V_out_wrapc  "./rtl.pkt_fwd.autotvin_outStrm_V_data_V.dat"
`define AUTOTB_TVIN_outStrm_V_keep_V_out_wrapc  "./rtl.pkt_fwd.autotvin_outStrm_V_keep_V.dat"
`define AUTOTB_TVIN_outStrm_V_strb_V_out_wrapc  "./rtl.pkt_fwd.autotvin_outStrm_V_strb_V.dat"
`define AUTOTB_TVIN_outStrm_V_last_V_out_wrapc  "./rtl.pkt_fwd.autotvin_outStrm_V_last_V.dat"
`define AUTOTB_TVOUT_latch_0  "./c.pkt_fwd.autotvout_latch_0.dat"
`define AUTOTB_TVOUT_latch_1  "./c.pkt_fwd.autotvout_latch_1.dat"
`define AUTOTB_TVOUT_latch_2  "./c.pkt_fwd.autotvout_latch_2.dat"
`define AUTOTB_TVOUT_latch_3  "./c.pkt_fwd.autotvout_latch_3.dat"
`define AUTOTB_TVOUT_latch_4  "./c.pkt_fwd.autotvout_latch_4.dat"
`define AUTOTB_TVOUT_latch_5  "./c.pkt_fwd.autotvout_latch_5.dat"
`define AUTOTB_TVOUT_latch_6  "./c.pkt_fwd.autotvout_latch_6.dat"
`define AUTOTB_TVOUT_latch_7  "./c.pkt_fwd.autotvout_latch_7.dat"
`define AUTOTB_TVOUT_latch_8  "./c.pkt_fwd.autotvout_latch_8.dat"
`define AUTOTB_TVOUT_latch_9  "./c.pkt_fwd.autotvout_latch_9.dat"
`define AUTOTB_TVOUT_latch_10  "./c.pkt_fwd.autotvout_latch_10.dat"
`define AUTOTB_TVOUT_latch_11  "./c.pkt_fwd.autotvout_latch_11.dat"
`define AUTOTB_TVOUT_latch_12  "./c.pkt_fwd.autotvout_latch_12.dat"
`define AUTOTB_TVOUT_latch_13  "./c.pkt_fwd.autotvout_latch_13.dat"
`define AUTOTB_TVOUT_latch_14  "./c.pkt_fwd.autotvout_latch_14.dat"
`define AUTOTB_TVOUT_latch_15  "./c.pkt_fwd.autotvout_latch_15.dat"
`define AUTOTB_TVOUT_outStrm_V_data_V  "./c.pkt_fwd.autotvout_outStrm_V_data_V.dat"
`define AUTOTB_TVOUT_outStrm_V_keep_V  "./c.pkt_fwd.autotvout_outStrm_V_keep_V.dat"
`define AUTOTB_TVOUT_outStrm_V_strb_V  "./c.pkt_fwd.autotvout_outStrm_V_strb_V.dat"
`define AUTOTB_TVOUT_outStrm_V_last_V  "./c.pkt_fwd.autotvout_outStrm_V_last_V.dat"
`define AUTOTB_TVOUT_latch_0_out_wrapc  "./impl_rtl.pkt_fwd.autotvout_latch_0.dat"
`define AUTOTB_TVOUT_latch_1_out_wrapc  "./impl_rtl.pkt_fwd.autotvout_latch_1.dat"
`define AUTOTB_TVOUT_latch_2_out_wrapc  "./impl_rtl.pkt_fwd.autotvout_latch_2.dat"
`define AUTOTB_TVOUT_latch_3_out_wrapc  "./impl_rtl.pkt_fwd.autotvout_latch_3.dat"
`define AUTOTB_TVOUT_latch_4_out_wrapc  "./impl_rtl.pkt_fwd.autotvout_latch_4.dat"
`define AUTOTB_TVOUT_latch_5_out_wrapc  "./impl_rtl.pkt_fwd.autotvout_latch_5.dat"
`define AUTOTB_TVOUT_latch_6_out_wrapc  "./impl_rtl.pkt_fwd.autotvout_latch_6.dat"
`define AUTOTB_TVOUT_latch_7_out_wrapc  "./impl_rtl.pkt_fwd.autotvout_latch_7.dat"
`define AUTOTB_TVOUT_latch_8_out_wrapc  "./impl_rtl.pkt_fwd.autotvout_latch_8.dat"
`define AUTOTB_TVOUT_latch_9_out_wrapc  "./impl_rtl.pkt_fwd.autotvout_latch_9.dat"
`define AUTOTB_TVOUT_latch_10_out_wrapc  "./impl_rtl.pkt_fwd.autotvout_latch_10.dat"
`define AUTOTB_TVOUT_latch_11_out_wrapc  "./impl_rtl.pkt_fwd.autotvout_latch_11.dat"
`define AUTOTB_TVOUT_latch_12_out_wrapc  "./impl_rtl.pkt_fwd.autotvout_latch_12.dat"
`define AUTOTB_TVOUT_latch_13_out_wrapc  "./impl_rtl.pkt_fwd.autotvout_latch_13.dat"
`define AUTOTB_TVOUT_latch_14_out_wrapc  "./impl_rtl.pkt_fwd.autotvout_latch_14.dat"
`define AUTOTB_TVOUT_latch_15_out_wrapc  "./impl_rtl.pkt_fwd.autotvout_latch_15.dat"
`define AUTOTB_TVOUT_outStrm_V_data_V_out_wrapc  "./impl_rtl.pkt_fwd.autotvout_outStrm_V_data_V.dat"
`define AUTOTB_TVOUT_outStrm_V_keep_V_out_wrapc  "./impl_rtl.pkt_fwd.autotvout_outStrm_V_keep_V.dat"
`define AUTOTB_TVOUT_outStrm_V_strb_V_out_wrapc  "./impl_rtl.pkt_fwd.autotvout_outStrm_V_strb_V.dat"
`define AUTOTB_TVOUT_outStrm_V_last_V_out_wrapc  "./impl_rtl.pkt_fwd.autotvout_outStrm_V_last_V.dat"
module `AUTOTB_TOP;

parameter AUTOTB_TRANSACTION_NUM = 1;
parameter PROGRESS_TIMEOUT = 10000000;
parameter LATENCY_ESTIMATION = -1;
parameter LENGTH_table_r = 256;
parameter LENGTH_udpDestPort = 4;
parameter LENGTH_latch_0 = 1;
parameter LENGTH_latch_1 = 1;
parameter LENGTH_latch_2 = 1;
parameter LENGTH_latch_3 = 1;
parameter LENGTH_latch_4 = 1;
parameter LENGTH_latch_5 = 1;
parameter LENGTH_latch_6 = 1;
parameter LENGTH_latch_7 = 1;
parameter LENGTH_latch_8 = 1;
parameter LENGTH_latch_9 = 1;
parameter LENGTH_latch_10 = 1;
parameter LENGTH_latch_11 = 1;
parameter LENGTH_latch_12 = 1;
parameter LENGTH_latch_13 = 1;
parameter LENGTH_latch_14 = 1;
parameter LENGTH_latch_15 = 1;
parameter LENGTH_inStrm_V_data_V = 145;
parameter LENGTH_inStrm_V_keep_V = 145;
parameter LENGTH_inStrm_V_strb_V = 145;
parameter LENGTH_inStrm_V_last_V = 145;
parameter LENGTH_outStrm_V_data_V = 145;
parameter LENGTH_outStrm_V_keep_V = 145;
parameter LENGTH_outStrm_V_strb_V = 145;
parameter LENGTH_outStrm_V_last_V = 145;

task read_token;
    input integer fp;
    output reg [1047 : 0] token;
    integer ret;
    begin
        token = "";
        ret = 0;
        ret = $fscanf(fp,"%s",token);
    end
endtask

task post_check;
    input integer fp1;
    input integer fp2;
    reg [1047 : 0] token1;
    reg [1047 : 0] token2;
    reg [1047 : 0] golden;
    reg [1047 : 0] result;
    integer ret;
    begin
        read_token(fp1, token1);
        read_token(fp2, token2);
        if (token1 != "[[[runtime]]]" || token2 != "[[[runtime]]]") begin
            $display("ERROR: Simulation using HLS TB failed.");
            $finish;
        end
        read_token(fp1, token1);
        read_token(fp2, token2);
        while (token1 != "[[[/runtime]]]" && token2 != "[[[/runtime]]]") begin
            if (token1 != "[[transaction]]" || token2 != "[[transaction]]") begin
                $display("ERROR: Simulation using HLS TB failed.");
                  $finish;
            end
            read_token(fp1, token1);  // skip transaction number
            read_token(fp2, token2);  // skip transaction number
              read_token(fp1, token1);
              read_token(fp2, token2);
            while(token1 != "[[/transaction]]" && token2 != "[[/transaction]]") begin
                ret = $sscanf(token1, "0x%x", golden);
                  if (ret != 1) begin
                      $display("Failed to parse token!");
                    $display("ERROR: Simulation using HLS TB failed.");
                      $finish;
                  end
                ret = $sscanf(token2, "0x%x", result);
                  if (ret != 1) begin
                      $display("Failed to parse token!");
                    $display("ERROR: Simulation using HLS TB failed.");
                      $finish;
                  end
                if(golden != result) begin
                      $display("%x (expected) vs. %x (actual) - mismatch", golden, result);
                    $display("ERROR: Simulation using HLS TB failed.");
                      $finish;
                end
                  read_token(fp1, token1);
                  read_token(fp2, token2);
            end
              read_token(fp1, token1);
              read_token(fp2, token2);
        end
    end
endtask

reg AESL_clock;
reg rst;
reg dut_rst;
reg start;
reg ce;
reg tb_continue;
wire AESL_start;
wire AESL_reset;
wire AESL_ce;
wire AESL_ready;
wire AESL_idle;
wire AESL_continue;
wire AESL_done;
reg AESL_done_delay = 0;
reg AESL_done_delay2 = 0;
reg AESL_ready_delay = 0;
wire ready;
wire ready_wire;
wire [9 : 0] control_AWADDR;
wire  control_AWVALID;
wire  control_AWREADY;
wire  control_WVALID;
wire  control_WREADY;
wire [31 : 0] control_WDATA;
wire [3 : 0] control_WSTRB;
wire [9 : 0] control_ARADDR;
wire  control_ARVALID;
wire  control_ARREADY;
wire  control_RVALID;
wire  control_RREADY;
wire [31 : 0] control_RDATA;
wire [1 : 0] control_RRESP;
wire  control_BVALID;
wire  control_BREADY;
wire [1 : 0] control_BRESP;
wire [511 : 0] inStrm_TDATA;
wire [63 : 0] inStrm_TKEEP;
wire [63 : 0] inStrm_TSTRB;
wire [0 : 0] inStrm_TLAST;
wire [511 : 0] outStrm_TDATA;
wire [63 : 0] outStrm_TKEEP;
wire [63 : 0] outStrm_TSTRB;
wire [0 : 0] outStrm_TLAST;
wire  inStrm_TVALID;
wire  inStrm_TREADY;
wire ap_start;
wire  outStrm_TVALID;
wire  outStrm_TREADY;
wire ap_done;
wire ap_ready;
wire ap_idle;
integer done_cnt = 0;
integer AESL_ready_cnt = 0;
integer ready_cnt = 0;
reg ready_initial;
reg ready_initial_n;
reg ready_last_n;
reg ready_delay_last_n;
reg done_delay_last_n;
reg interface_done = 0;
wire control_read_data_finish;
wire AESL_slave_start;
reg AESL_slave_start_lock = 0;
wire AESL_slave_write_start_in;
wire AESL_slave_write_start_finish;
reg AESL_slave_ready;
wire AESL_slave_output_done;
wire AESL_slave_done;
reg ready_rise = 0;
reg start_rise = 0;
reg slave_start_status = 0;
reg slave_done_status = 0;
reg ap_done_lock = 0;

wire ap_clk;
wire ap_rst_n;
wire ap_rst_n_n;

`AUTOTB_DUT `AUTOTB_DUT_INST(
    .s_axi_control_AWADDR(control_AWADDR),
    .s_axi_control_AWVALID(control_AWVALID),
    .s_axi_control_AWREADY(control_AWREADY),
    .s_axi_control_WVALID(control_WVALID),
    .s_axi_control_WREADY(control_WREADY),
    .s_axi_control_WDATA(control_WDATA),
    .s_axi_control_WSTRB(control_WSTRB),
    .s_axi_control_ARADDR(control_ARADDR),
    .s_axi_control_ARVALID(control_ARVALID),
    .s_axi_control_ARREADY(control_ARREADY),
    .s_axi_control_RVALID(control_RVALID),
    .s_axi_control_RREADY(control_RREADY),
    .s_axi_control_RDATA(control_RDATA),
    .s_axi_control_RRESP(control_RRESP),
    .s_axi_control_BVALID(control_BVALID),
    .s_axi_control_BREADY(control_BREADY),
    .s_axi_control_BRESP(control_BRESP),
    .ap_clk(ap_clk),
    .ap_rst_n(ap_rst_n),
    .inStrm_TDATA(inStrm_TDATA),
    .inStrm_TKEEP(inStrm_TKEEP),
    .inStrm_TSTRB(inStrm_TSTRB),
    .inStrm_TLAST(inStrm_TLAST),
    .outStrm_TDATA(outStrm_TDATA),
    .outStrm_TKEEP(outStrm_TKEEP),
    .outStrm_TSTRB(outStrm_TSTRB),
    .outStrm_TLAST(outStrm_TLAST),
    .inStrm_TVALID(inStrm_TVALID),
    .inStrm_TREADY(inStrm_TREADY),
    .ap_start(ap_start),
    .outStrm_TVALID(outStrm_TVALID),
    .outStrm_TREADY(outStrm_TREADY),
    .ap_done(ap_done),
    .ap_ready(ap_ready),
    .ap_idle(ap_idle));

// Assignment for control signal
assign ap_clk = AESL_clock;
assign ap_rst_n = dut_rst;
assign ap_rst_n_n = ~dut_rst;
assign AESL_reset = rst;
assign ap_start = AESL_slave_start | AESL_slave_start_lock;
assign AESL_start = start;
assign AESL_ready = ap_ready;
assign AESL_idle = ap_idle;
assign AESL_ce = ce;
assign AESL_continue = tb_continue;
  assign AESL_slave_write_start_in = slave_start_status ;
  assign AESL_slave_write_start_finish = AESL_slave_write_start_in;
  assign AESL_slave_start = AESL_slave_write_start_finish;
  assign AESL_slave_done =  1  & control_read_data_finish;
  assign AESL_done = (ap_done_lock | ap_done) & AESL_slave_done & slave_done_status;
  assign AESL_slave_output_done = ap_done;

always @(posedge AESL_clock)
begin
    if(AESL_reset === 0)
    begin
        AESL_slave_start_lock <= 0;
    end
    else begin
        if (AESL_ready == 1) begin
            AESL_slave_start_lock <= 0;
        end
        else if (AESL_slave_start == 1) begin
            AESL_slave_start_lock <= 1;
        end
    end
end

always @(posedge AESL_clock)
begin
    if(AESL_reset === 0)
    begin
        ap_done_lock <= 0;
    end
    else begin
        if (AESL_done == 1) begin
            ap_done_lock <= 0;
        end
        else if (ap_done == 1) begin
            ap_done_lock <= 1;
        end
    end
end

always @(posedge AESL_clock)
begin
    if(AESL_reset === 0)
    begin
        slave_start_status <= 1;
    end
    else begin
        if (AESL_start == 1 ) begin
            start_rise = 1;
        end
        if (start_rise == 1 && AESL_done == 1 ) begin
            slave_start_status <= 1;
        end
        if (AESL_slave_write_start_in == 1 && AESL_done == 0) begin 
            slave_start_status <= 0;
            start_rise = 0;
        end
    end
end

always @(posedge AESL_clock)
begin
    if(AESL_reset === 0)
    begin
        AESL_slave_ready <= 0;
        ready_rise = 0;
    end
    else begin
        if (AESL_ready == 1 ) begin
            ready_rise = 1;
        end
        if (ready_rise == 1 && AESL_done_delay == 1 ) begin
            AESL_slave_ready <= 1;
        end
        if (AESL_slave_ready == 1) begin 
            AESL_slave_ready <= 0;
            ready_rise = 0;
        end
    end
end

always @ (posedge AESL_clock)
begin
    if (AESL_done == 1) begin
        slave_done_status <= 0;
    end
    else if (AESL_slave_done == 1 ) begin
        slave_done_status <= 1;
    end
end
    always @(posedge AESL_clock) begin
        if (AESL_reset === 0) begin
        end else begin
            if (AESL_done !== 1 && AESL_done !== 0) begin
                $display("ERROR: Control signal AESL_done is invalid!");
                $finish;
            end
        end
    end
    always @(posedge AESL_clock) begin
        if (AESL_reset === 0) begin
        end else begin
            if (AESL_ready !== 1 && AESL_ready !== 0) begin
                $display("ERROR: Control signal AESL_ready is invalid!");
                $finish;
            end
        end
    end


























reg [31:0] ap_c_n_tvin_trans_num_inStrm_V_data_V;

reg inStrm_ready_reg; // for self-sync

wire inStrm_ready;
wire inStrm_done;
wire [31:0] inStrm_transaction;
wire axi_s_inStrm_TVALID;
wire axi_s_inStrm_TREADY;

AESL_axi_s_inStrm AESL_AXI_S_inStrm(
    .clk(AESL_clock),
    .reset(AESL_reset),
    .TRAN_inStrm_TDATA(inStrm_TDATA),
    .TRAN_inStrm_TKEEP(inStrm_TKEEP),
    .TRAN_inStrm_TSTRB(inStrm_TSTRB),
    .TRAN_inStrm_TLAST(inStrm_TLAST),
    .TRAN_inStrm_TVALID(axi_s_inStrm_TVALID),
    .TRAN_inStrm_TREADY(axi_s_inStrm_TREADY),
    .ready(inStrm_ready),
    .done(inStrm_done),
    .transaction(inStrm_transaction));

assign inStrm_ready = ready;
assign inStrm_done = 0;

assign inStrm_TVALID = axi_s_inStrm_TVALID;

assign axi_s_inStrm_TREADY = inStrm_TREADY;
reg [31:0] ap_c_n_tvin_trans_num_outStrm_V_data_V;

reg outStrm_ready_reg; // for self-sync

wire outStrm_ready;
wire outStrm_done;
wire [31:0] outStrm_transaction;
wire axi_s_outStrm_TVALID;
wire axi_s_outStrm_TREADY;

AESL_axi_s_outStrm AESL_AXI_S_outStrm(
    .clk(AESL_clock),
    .reset(AESL_reset),
    .TRAN_outStrm_TDATA(outStrm_TDATA),
    .TRAN_outStrm_TKEEP(outStrm_TKEEP),
    .TRAN_outStrm_TSTRB(outStrm_TSTRB),
    .TRAN_outStrm_TLAST(outStrm_TLAST),
    .TRAN_outStrm_TVALID(axi_s_outStrm_TVALID),
    .TRAN_outStrm_TREADY(axi_s_outStrm_TREADY),
    .ready(outStrm_ready),
    .done(outStrm_done),
    .transaction(outStrm_transaction));

assign outStrm_ready = 0;
assign outStrm_done = AESL_done;

assign axi_s_outStrm_TVALID = outStrm_TVALID;

reg reg_outStrm_TREADY;
initial begin : gen_reg_outStrm_TREADY_process
    integer proc_rand;
    reg_outStrm_TREADY = axi_s_outStrm_TREADY;
    while(1)
    begin
        @(axi_s_outStrm_TREADY);
        reg_outStrm_TREADY = axi_s_outStrm_TREADY;
    end
end


assign outStrm_TREADY = reg_outStrm_TREADY;

AESL_axi_slave_control AESL_AXI_SLAVE_control(
    .clk   (AESL_clock),
    .reset (AESL_reset),
    .TRAN_s_axi_control_AWADDR (control_AWADDR),
    .TRAN_s_axi_control_AWVALID (control_AWVALID),
    .TRAN_s_axi_control_AWREADY (control_AWREADY),
    .TRAN_s_axi_control_WVALID (control_WVALID),
    .TRAN_s_axi_control_WREADY (control_WREADY),
    .TRAN_s_axi_control_WDATA (control_WDATA),
    .TRAN_s_axi_control_WSTRB (control_WSTRB),
    .TRAN_s_axi_control_ARADDR (control_ARADDR),
    .TRAN_s_axi_control_ARVALID (control_ARVALID),
    .TRAN_s_axi_control_ARREADY (control_ARREADY),
    .TRAN_s_axi_control_RVALID (control_RVALID),
    .TRAN_s_axi_control_RREADY (control_RREADY),
    .TRAN_s_axi_control_RDATA (control_RDATA),
    .TRAN_s_axi_control_RRESP (control_RRESP),
    .TRAN_s_axi_control_BVALID (control_BVALID),
    .TRAN_s_axi_control_BREADY (control_BREADY),
    .TRAN_s_axi_control_BRESP (control_BRESP),
    .TRAN_control_read_data_finish(control_read_data_finish),
    .TRAN_control_ready_in (AESL_slave_ready),
    .TRAN_control_done_in (AESL_slave_output_done),
    .TRAN_control_idle_in (AESL_idle),
    .TRAN_control_transaction_done_in (AESL_done_delay),
    .TRAN_control_start_in  (AESL_slave_start)
);

initial begin : generate_AESL_ready_cnt_proc
    AESL_ready_cnt = 0;
    wait(AESL_reset === 1);
    while(AESL_ready_cnt != AUTOTB_TRANSACTION_NUM) begin
        while(AESL_ready !== 1) begin
            @(posedge AESL_clock);
            # 0.4;
        end
        @(negedge AESL_clock);
        AESL_ready_cnt = AESL_ready_cnt + 1;
        @(posedge AESL_clock);
        # 0.4;
    end
end

    event next_trigger_ready_cnt;
    
    initial begin : gen_ready_cnt
        ready_cnt = 0;
        wait (AESL_reset === 1);
        forever begin
            @ (posedge AESL_clock);
            if (ready == 1) begin
                if (ready_cnt < AUTOTB_TRANSACTION_NUM) begin
                    ready_cnt = ready_cnt + 1;
                end
            end
            -> next_trigger_ready_cnt;
        end
    end
    
    wire all_finish = (done_cnt == AUTOTB_TRANSACTION_NUM);
    
    // done_cnt
    always @ (posedge AESL_clock) begin
        if (~AESL_reset) begin
            done_cnt <= 0;
        end else begin
            if (AESL_done == 1) begin
                if (done_cnt < AUTOTB_TRANSACTION_NUM) begin
                    done_cnt <= done_cnt + 1;
                end
            end
        end
    end
    
    initial begin : finish_simulation
        integer fp1;
        integer fp2;
        wait (all_finish == 1);
        // last transaction is saved at negedge right after last done
        repeat(6) @ (posedge AESL_clock);
    fp1 = $fopen("./rtl.pkt_fwd.autotvout_outStrm_V_data_V.dat", "r");
    fp2 = $fopen("./impl_rtl.pkt_fwd.autotvout_outStrm_V_data_V.dat", "r");
    if(fp1 == 0)        // Failed to open file
        $display("Failed to open file \"./rtl.pkt_fwd.autotvout_outStrm_V_data_V.dat\"!");
    else if(fp2 == 0)
        $display("Failed to open file \"./impl_rtl.pkt_fwd.autotvout_outStrm_V_data_V.dat\"!");
    else begin
        $display("Comparing rtl.pkt_fwd.autotvout_outStrm_V_data_V.dat with impl_rtl.pkt_fwd.autotvout_outStrm_V_data_V.dat");
        post_check(fp1, fp2);
    end
    $fclose(fp1);
    $fclose(fp2);
    fp1 = $fopen("./rtl.pkt_fwd.autotvout_outStrm_V_keep_V.dat", "r");
    fp2 = $fopen("./impl_rtl.pkt_fwd.autotvout_outStrm_V_keep_V.dat", "r");
    if(fp1 == 0)        // Failed to open file
        $display("Failed to open file \"./rtl.pkt_fwd.autotvout_outStrm_V_keep_V.dat\"!");
    else if(fp2 == 0)
        $display("Failed to open file \"./impl_rtl.pkt_fwd.autotvout_outStrm_V_keep_V.dat\"!");
    else begin
        $display("Comparing rtl.pkt_fwd.autotvout_outStrm_V_keep_V.dat with impl_rtl.pkt_fwd.autotvout_outStrm_V_keep_V.dat");
        post_check(fp1, fp2);
    end
    $fclose(fp1);
    $fclose(fp2);
    fp1 = $fopen("./rtl.pkt_fwd.autotvout_outStrm_V_strb_V.dat", "r");
    fp2 = $fopen("./impl_rtl.pkt_fwd.autotvout_outStrm_V_strb_V.dat", "r");
    if(fp1 == 0)        // Failed to open file
        $display("Failed to open file \"./rtl.pkt_fwd.autotvout_outStrm_V_strb_V.dat\"!");
    else if(fp2 == 0)
        $display("Failed to open file \"./impl_rtl.pkt_fwd.autotvout_outStrm_V_strb_V.dat\"!");
    else begin
        $display("Comparing rtl.pkt_fwd.autotvout_outStrm_V_strb_V.dat with impl_rtl.pkt_fwd.autotvout_outStrm_V_strb_V.dat");
        post_check(fp1, fp2);
    end
    $fclose(fp1);
    $fclose(fp2);
    fp1 = $fopen("./rtl.pkt_fwd.autotvout_outStrm_V_last_V.dat", "r");
    fp2 = $fopen("./impl_rtl.pkt_fwd.autotvout_outStrm_V_last_V.dat", "r");
    if(fp1 == 0)        // Failed to open file
        $display("Failed to open file \"./rtl.pkt_fwd.autotvout_outStrm_V_last_V.dat\"!");
    else if(fp2 == 0)
        $display("Failed to open file \"./impl_rtl.pkt_fwd.autotvout_outStrm_V_last_V.dat\"!");
    else begin
        $display("Comparing rtl.pkt_fwd.autotvout_outStrm_V_last_V.dat with impl_rtl.pkt_fwd.autotvout_outStrm_V_last_V.dat");
        post_check(fp1, fp2);
    end
    $fclose(fp1);
    $fclose(fp2);
        $display("Simulation Passed.");
        $finish;
    end
    
initial begin
    AESL_clock = 0;
    forever #`AUTOTB_CLOCK_PERIOD_DIV2 AESL_clock = ~AESL_clock;
end


reg end_inStrm_V_data_V;
reg [31:0] size_inStrm_V_data_V;
reg [31:0] size_inStrm_V_data_V_backup;
reg end_inStrm_V_keep_V;
reg [31:0] size_inStrm_V_keep_V;
reg [31:0] size_inStrm_V_keep_V_backup;
reg end_inStrm_V_strb_V;
reg [31:0] size_inStrm_V_strb_V;
reg [31:0] size_inStrm_V_strb_V_backup;
reg end_inStrm_V_last_V;
reg [31:0] size_inStrm_V_last_V;
reg [31:0] size_inStrm_V_last_V_backup;
reg end_outStrm_V_data_V;
reg [31:0] size_outStrm_V_data_V;
reg [31:0] size_outStrm_V_data_V_backup;
reg end_outStrm_V_keep_V;
reg [31:0] size_outStrm_V_keep_V;
reg [31:0] size_outStrm_V_keep_V_backup;
reg end_outStrm_V_strb_V;
reg [31:0] size_outStrm_V_strb_V;
reg [31:0] size_outStrm_V_strb_V_backup;
reg end_outStrm_V_last_V;
reg [31:0] size_outStrm_V_last_V;
reg [31:0] size_outStrm_V_last_V_backup;
reg end_latch_0;
reg [31:0] size_latch_0;
reg [31:0] size_latch_0_backup;
reg end_latch_1;
reg [31:0] size_latch_1;
reg [31:0] size_latch_1_backup;
reg end_latch_2;
reg [31:0] size_latch_2;
reg [31:0] size_latch_2_backup;
reg end_latch_3;
reg [31:0] size_latch_3;
reg [31:0] size_latch_3_backup;
reg end_latch_4;
reg [31:0] size_latch_4;
reg [31:0] size_latch_4_backup;
reg end_latch_5;
reg [31:0] size_latch_5;
reg [31:0] size_latch_5_backup;
reg end_latch_6;
reg [31:0] size_latch_6;
reg [31:0] size_latch_6_backup;
reg end_latch_7;
reg [31:0] size_latch_7;
reg [31:0] size_latch_7_backup;
reg end_latch_8;
reg [31:0] size_latch_8;
reg [31:0] size_latch_8_backup;
reg end_latch_9;
reg [31:0] size_latch_9;
reg [31:0] size_latch_9_backup;
reg end_latch_10;
reg [31:0] size_latch_10;
reg [31:0] size_latch_10_backup;
reg end_latch_11;
reg [31:0] size_latch_11;
reg [31:0] size_latch_11_backup;
reg end_latch_12;
reg [31:0] size_latch_12;
reg [31:0] size_latch_12_backup;
reg end_latch_13;
reg [31:0] size_latch_13;
reg [31:0] size_latch_13_backup;
reg end_latch_14;
reg [31:0] size_latch_14;
reg [31:0] size_latch_14_backup;
reg end_latch_15;
reg [31:0] size_latch_15;
reg [31:0] size_latch_15_backup;

initial begin : initial_process
    integer proc_rand;
    rst = 0;
    # 100;
    repeat(0+3) @ (posedge AESL_clock);
    rst = 1;
end
initial begin : initial_process_for_dut_rst
    integer proc_rand;
    dut_rst = 0;
    # 100;
    repeat(3) @ (posedge AESL_clock);
    dut_rst = 1;
end
initial begin : start_process
    integer proc_rand;
    reg [31:0] start_cnt;
    ce = 1;
    start = 0;
    start_cnt = 0;
    wait (AESL_reset === 1);
    @ (posedge AESL_clock);
    #0 start = 1;
    start_cnt = start_cnt + 1;
    forever begin
        if (start_cnt >= AUTOTB_TRANSACTION_NUM + 1) begin
            #0 start = 0;
        end
        @ (posedge AESL_clock);
        if (AESL_ready) begin
            start_cnt = start_cnt + 1;
        end
    end
end

always @(AESL_done)
begin
    tb_continue = AESL_done;
end

initial begin : ready_initial_process
    ready_initial = 0;
    wait (AESL_start === 1);
    ready_initial = 1;
    @(posedge AESL_clock);
    ready_initial = 0;
end

always @(posedge AESL_clock)
begin
    if(AESL_reset === 0)
      AESL_ready_delay = 0;
  else
      AESL_ready_delay = AESL_ready;
end
initial begin : ready_last_n_process
  ready_last_n = 1;
  wait(ready_cnt == AUTOTB_TRANSACTION_NUM)
  @(posedge AESL_clock);
  ready_last_n <= 0;
end

always @(posedge AESL_clock)
begin
    if(AESL_reset === 0)
      ready_delay_last_n = 0;
  else
      ready_delay_last_n <= ready_last_n;
end
assign ready = (ready_initial | AESL_ready_delay);
assign ready_wire = ready_initial | AESL_ready_delay;
initial begin : done_delay_last_n_process
  done_delay_last_n = 1;
  while(done_cnt < AUTOTB_TRANSACTION_NUM)
      @(posedge AESL_clock);
  # 0.1;
  done_delay_last_n = 0;
end

always @(posedge AESL_clock)
begin
    if(AESL_reset === 0)
  begin
      AESL_done_delay <= 0;
      AESL_done_delay2 <= 0;
  end
  else begin
      AESL_done_delay <= AESL_done & done_delay_last_n;
      AESL_done_delay2 <= AESL_done_delay;
  end
end
always @(posedge AESL_clock)
begin
    if(AESL_reset === 0)
      interface_done = 0;
  else begin
      # 0.01;
      if(ready === 1 && ready_cnt > 0 && ready_cnt < AUTOTB_TRANSACTION_NUM)
          interface_done = 1;
      else if(AESL_done_delay === 1 && done_cnt == AUTOTB_TRANSACTION_NUM)
          interface_done = 1;
      else
          interface_done = 0;
  end
end

reg dump_tvout_finish_latch_0;

initial begin : dump_tvout_runtime_sign_latch_0
    integer fp;
    dump_tvout_finish_latch_0 = 0;
    fp = $fopen(`AUTOTB_TVOUT_latch_0_out_wrapc, "w");
    if (fp == 0) begin
        $display("Failed to open file \"%s\"!", `AUTOTB_TVOUT_latch_0_out_wrapc);
        $display("ERROR: Simulation using HLS TB failed.");
        $finish;
    end
    $fdisplay(fp,"[[[runtime]]]");
    $fclose(fp);
    wait (done_cnt == AUTOTB_TRANSACTION_NUM);
    // last transaction is saved at negedge right after last done
    repeat(5) @ (posedge AESL_clock);
    fp = $fopen(`AUTOTB_TVOUT_latch_0_out_wrapc, "a");
    if (fp == 0) begin
        $display("Failed to open file \"%s\"!", `AUTOTB_TVOUT_latch_0_out_wrapc);
        $display("ERROR: Simulation using HLS TB failed.");
        $finish;
    end
    $fdisplay(fp,"[[[/runtime]]]");
    $fclose(fp);
    dump_tvout_finish_latch_0 = 1;
end


reg dump_tvout_finish_latch_1;

initial begin : dump_tvout_runtime_sign_latch_1
    integer fp;
    dump_tvout_finish_latch_1 = 0;
    fp = $fopen(`AUTOTB_TVOUT_latch_1_out_wrapc, "w");
    if (fp == 0) begin
        $display("Failed to open file \"%s\"!", `AUTOTB_TVOUT_latch_1_out_wrapc);
        $display("ERROR: Simulation using HLS TB failed.");
        $finish;
    end
    $fdisplay(fp,"[[[runtime]]]");
    $fclose(fp);
    wait (done_cnt == AUTOTB_TRANSACTION_NUM);
    // last transaction is saved at negedge right after last done
    repeat(5) @ (posedge AESL_clock);
    fp = $fopen(`AUTOTB_TVOUT_latch_1_out_wrapc, "a");
    if (fp == 0) begin
        $display("Failed to open file \"%s\"!", `AUTOTB_TVOUT_latch_1_out_wrapc);
        $display("ERROR: Simulation using HLS TB failed.");
        $finish;
    end
    $fdisplay(fp,"[[[/runtime]]]");
    $fclose(fp);
    dump_tvout_finish_latch_1 = 1;
end


reg dump_tvout_finish_latch_2;

initial begin : dump_tvout_runtime_sign_latch_2
    integer fp;
    dump_tvout_finish_latch_2 = 0;
    fp = $fopen(`AUTOTB_TVOUT_latch_2_out_wrapc, "w");
    if (fp == 0) begin
        $display("Failed to open file \"%s\"!", `AUTOTB_TVOUT_latch_2_out_wrapc);
        $display("ERROR: Simulation using HLS TB failed.");
        $finish;
    end
    $fdisplay(fp,"[[[runtime]]]");
    $fclose(fp);
    wait (done_cnt == AUTOTB_TRANSACTION_NUM);
    // last transaction is saved at negedge right after last done
    repeat(5) @ (posedge AESL_clock);
    fp = $fopen(`AUTOTB_TVOUT_latch_2_out_wrapc, "a");
    if (fp == 0) begin
        $display("Failed to open file \"%s\"!", `AUTOTB_TVOUT_latch_2_out_wrapc);
        $display("ERROR: Simulation using HLS TB failed.");
        $finish;
    end
    $fdisplay(fp,"[[[/runtime]]]");
    $fclose(fp);
    dump_tvout_finish_latch_2 = 1;
end


reg dump_tvout_finish_latch_3;

initial begin : dump_tvout_runtime_sign_latch_3
    integer fp;
    dump_tvout_finish_latch_3 = 0;
    fp = $fopen(`AUTOTB_TVOUT_latch_3_out_wrapc, "w");
    if (fp == 0) begin
        $display("Failed to open file \"%s\"!", `AUTOTB_TVOUT_latch_3_out_wrapc);
        $display("ERROR: Simulation using HLS TB failed.");
        $finish;
    end
    $fdisplay(fp,"[[[runtime]]]");
    $fclose(fp);
    wait (done_cnt == AUTOTB_TRANSACTION_NUM);
    // last transaction is saved at negedge right after last done
    repeat(5) @ (posedge AESL_clock);
    fp = $fopen(`AUTOTB_TVOUT_latch_3_out_wrapc, "a");
    if (fp == 0) begin
        $display("Failed to open file \"%s\"!", `AUTOTB_TVOUT_latch_3_out_wrapc);
        $display("ERROR: Simulation using HLS TB failed.");
        $finish;
    end
    $fdisplay(fp,"[[[/runtime]]]");
    $fclose(fp);
    dump_tvout_finish_latch_3 = 1;
end


reg dump_tvout_finish_latch_4;

initial begin : dump_tvout_runtime_sign_latch_4
    integer fp;
    dump_tvout_finish_latch_4 = 0;
    fp = $fopen(`AUTOTB_TVOUT_latch_4_out_wrapc, "w");
    if (fp == 0) begin
        $display("Failed to open file \"%s\"!", `AUTOTB_TVOUT_latch_4_out_wrapc);
        $display("ERROR: Simulation using HLS TB failed.");
        $finish;
    end
    $fdisplay(fp,"[[[runtime]]]");
    $fclose(fp);
    wait (done_cnt == AUTOTB_TRANSACTION_NUM);
    // last transaction is saved at negedge right after last done
    repeat(5) @ (posedge AESL_clock);
    fp = $fopen(`AUTOTB_TVOUT_latch_4_out_wrapc, "a");
    if (fp == 0) begin
        $display("Failed to open file \"%s\"!", `AUTOTB_TVOUT_latch_4_out_wrapc);
        $display("ERROR: Simulation using HLS TB failed.");
        $finish;
    end
    $fdisplay(fp,"[[[/runtime]]]");
    $fclose(fp);
    dump_tvout_finish_latch_4 = 1;
end


reg dump_tvout_finish_latch_5;

initial begin : dump_tvout_runtime_sign_latch_5
    integer fp;
    dump_tvout_finish_latch_5 = 0;
    fp = $fopen(`AUTOTB_TVOUT_latch_5_out_wrapc, "w");
    if (fp == 0) begin
        $display("Failed to open file \"%s\"!", `AUTOTB_TVOUT_latch_5_out_wrapc);
        $display("ERROR: Simulation using HLS TB failed.");
        $finish;
    end
    $fdisplay(fp,"[[[runtime]]]");
    $fclose(fp);
    wait (done_cnt == AUTOTB_TRANSACTION_NUM);
    // last transaction is saved at negedge right after last done
    repeat(5) @ (posedge AESL_clock);
    fp = $fopen(`AUTOTB_TVOUT_latch_5_out_wrapc, "a");
    if (fp == 0) begin
        $display("Failed to open file \"%s\"!", `AUTOTB_TVOUT_latch_5_out_wrapc);
        $display("ERROR: Simulation using HLS TB failed.");
        $finish;
    end
    $fdisplay(fp,"[[[/runtime]]]");
    $fclose(fp);
    dump_tvout_finish_latch_5 = 1;
end


reg dump_tvout_finish_latch_6;

initial begin : dump_tvout_runtime_sign_latch_6
    integer fp;
    dump_tvout_finish_latch_6 = 0;
    fp = $fopen(`AUTOTB_TVOUT_latch_6_out_wrapc, "w");
    if (fp == 0) begin
        $display("Failed to open file \"%s\"!", `AUTOTB_TVOUT_latch_6_out_wrapc);
        $display("ERROR: Simulation using HLS TB failed.");
        $finish;
    end
    $fdisplay(fp,"[[[runtime]]]");
    $fclose(fp);
    wait (done_cnt == AUTOTB_TRANSACTION_NUM);
    // last transaction is saved at negedge right after last done
    repeat(5) @ (posedge AESL_clock);
    fp = $fopen(`AUTOTB_TVOUT_latch_6_out_wrapc, "a");
    if (fp == 0) begin
        $display("Failed to open file \"%s\"!", `AUTOTB_TVOUT_latch_6_out_wrapc);
        $display("ERROR: Simulation using HLS TB failed.");
        $finish;
    end
    $fdisplay(fp,"[[[/runtime]]]");
    $fclose(fp);
    dump_tvout_finish_latch_6 = 1;
end


reg dump_tvout_finish_latch_7;

initial begin : dump_tvout_runtime_sign_latch_7
    integer fp;
    dump_tvout_finish_latch_7 = 0;
    fp = $fopen(`AUTOTB_TVOUT_latch_7_out_wrapc, "w");
    if (fp == 0) begin
        $display("Failed to open file \"%s\"!", `AUTOTB_TVOUT_latch_7_out_wrapc);
        $display("ERROR: Simulation using HLS TB failed.");
        $finish;
    end
    $fdisplay(fp,"[[[runtime]]]");
    $fclose(fp);
    wait (done_cnt == AUTOTB_TRANSACTION_NUM);
    // last transaction is saved at negedge right after last done
    repeat(5) @ (posedge AESL_clock);
    fp = $fopen(`AUTOTB_TVOUT_latch_7_out_wrapc, "a");
    if (fp == 0) begin
        $display("Failed to open file \"%s\"!", `AUTOTB_TVOUT_latch_7_out_wrapc);
        $display("ERROR: Simulation using HLS TB failed.");
        $finish;
    end
    $fdisplay(fp,"[[[/runtime]]]");
    $fclose(fp);
    dump_tvout_finish_latch_7 = 1;
end


reg dump_tvout_finish_latch_8;

initial begin : dump_tvout_runtime_sign_latch_8
    integer fp;
    dump_tvout_finish_latch_8 = 0;
    fp = $fopen(`AUTOTB_TVOUT_latch_8_out_wrapc, "w");
    if (fp == 0) begin
        $display("Failed to open file \"%s\"!", `AUTOTB_TVOUT_latch_8_out_wrapc);
        $display("ERROR: Simulation using HLS TB failed.");
        $finish;
    end
    $fdisplay(fp,"[[[runtime]]]");
    $fclose(fp);
    wait (done_cnt == AUTOTB_TRANSACTION_NUM);
    // last transaction is saved at negedge right after last done
    repeat(5) @ (posedge AESL_clock);
    fp = $fopen(`AUTOTB_TVOUT_latch_8_out_wrapc, "a");
    if (fp == 0) begin
        $display("Failed to open file \"%s\"!", `AUTOTB_TVOUT_latch_8_out_wrapc);
        $display("ERROR: Simulation using HLS TB failed.");
        $finish;
    end
    $fdisplay(fp,"[[[/runtime]]]");
    $fclose(fp);
    dump_tvout_finish_latch_8 = 1;
end


reg dump_tvout_finish_latch_9;

initial begin : dump_tvout_runtime_sign_latch_9
    integer fp;
    dump_tvout_finish_latch_9 = 0;
    fp = $fopen(`AUTOTB_TVOUT_latch_9_out_wrapc, "w");
    if (fp == 0) begin
        $display("Failed to open file \"%s\"!", `AUTOTB_TVOUT_latch_9_out_wrapc);
        $display("ERROR: Simulation using HLS TB failed.");
        $finish;
    end
    $fdisplay(fp,"[[[runtime]]]");
    $fclose(fp);
    wait (done_cnt == AUTOTB_TRANSACTION_NUM);
    // last transaction is saved at negedge right after last done
    repeat(5) @ (posedge AESL_clock);
    fp = $fopen(`AUTOTB_TVOUT_latch_9_out_wrapc, "a");
    if (fp == 0) begin
        $display("Failed to open file \"%s\"!", `AUTOTB_TVOUT_latch_9_out_wrapc);
        $display("ERROR: Simulation using HLS TB failed.");
        $finish;
    end
    $fdisplay(fp,"[[[/runtime]]]");
    $fclose(fp);
    dump_tvout_finish_latch_9 = 1;
end


reg dump_tvout_finish_latch_10;

initial begin : dump_tvout_runtime_sign_latch_10
    integer fp;
    dump_tvout_finish_latch_10 = 0;
    fp = $fopen(`AUTOTB_TVOUT_latch_10_out_wrapc, "w");
    if (fp == 0) begin
        $display("Failed to open file \"%s\"!", `AUTOTB_TVOUT_latch_10_out_wrapc);
        $display("ERROR: Simulation using HLS TB failed.");
        $finish;
    end
    $fdisplay(fp,"[[[runtime]]]");
    $fclose(fp);
    wait (done_cnt == AUTOTB_TRANSACTION_NUM);
    // last transaction is saved at negedge right after last done
    repeat(5) @ (posedge AESL_clock);
    fp = $fopen(`AUTOTB_TVOUT_latch_10_out_wrapc, "a");
    if (fp == 0) begin
        $display("Failed to open file \"%s\"!", `AUTOTB_TVOUT_latch_10_out_wrapc);
        $display("ERROR: Simulation using HLS TB failed.");
        $finish;
    end
    $fdisplay(fp,"[[[/runtime]]]");
    $fclose(fp);
    dump_tvout_finish_latch_10 = 1;
end


reg dump_tvout_finish_latch_11;

initial begin : dump_tvout_runtime_sign_latch_11
    integer fp;
    dump_tvout_finish_latch_11 = 0;
    fp = $fopen(`AUTOTB_TVOUT_latch_11_out_wrapc, "w");
    if (fp == 0) begin
        $display("Failed to open file \"%s\"!", `AUTOTB_TVOUT_latch_11_out_wrapc);
        $display("ERROR: Simulation using HLS TB failed.");
        $finish;
    end
    $fdisplay(fp,"[[[runtime]]]");
    $fclose(fp);
    wait (done_cnt == AUTOTB_TRANSACTION_NUM);
    // last transaction is saved at negedge right after last done
    repeat(5) @ (posedge AESL_clock);
    fp = $fopen(`AUTOTB_TVOUT_latch_11_out_wrapc, "a");
    if (fp == 0) begin
        $display("Failed to open file \"%s\"!", `AUTOTB_TVOUT_latch_11_out_wrapc);
        $display("ERROR: Simulation using HLS TB failed.");
        $finish;
    end
    $fdisplay(fp,"[[[/runtime]]]");
    $fclose(fp);
    dump_tvout_finish_latch_11 = 1;
end


reg dump_tvout_finish_latch_12;

initial begin : dump_tvout_runtime_sign_latch_12
    integer fp;
    dump_tvout_finish_latch_12 = 0;
    fp = $fopen(`AUTOTB_TVOUT_latch_12_out_wrapc, "w");
    if (fp == 0) begin
        $display("Failed to open file \"%s\"!", `AUTOTB_TVOUT_latch_12_out_wrapc);
        $display("ERROR: Simulation using HLS TB failed.");
        $finish;
    end
    $fdisplay(fp,"[[[runtime]]]");
    $fclose(fp);
    wait (done_cnt == AUTOTB_TRANSACTION_NUM);
    // last transaction is saved at negedge right after last done
    repeat(5) @ (posedge AESL_clock);
    fp = $fopen(`AUTOTB_TVOUT_latch_12_out_wrapc, "a");
    if (fp == 0) begin
        $display("Failed to open file \"%s\"!", `AUTOTB_TVOUT_latch_12_out_wrapc);
        $display("ERROR: Simulation using HLS TB failed.");
        $finish;
    end
    $fdisplay(fp,"[[[/runtime]]]");
    $fclose(fp);
    dump_tvout_finish_latch_12 = 1;
end


reg dump_tvout_finish_latch_13;

initial begin : dump_tvout_runtime_sign_latch_13
    integer fp;
    dump_tvout_finish_latch_13 = 0;
    fp = $fopen(`AUTOTB_TVOUT_latch_13_out_wrapc, "w");
    if (fp == 0) begin
        $display("Failed to open file \"%s\"!", `AUTOTB_TVOUT_latch_13_out_wrapc);
        $display("ERROR: Simulation using HLS TB failed.");
        $finish;
    end
    $fdisplay(fp,"[[[runtime]]]");
    $fclose(fp);
    wait (done_cnt == AUTOTB_TRANSACTION_NUM);
    // last transaction is saved at negedge right after last done
    repeat(5) @ (posedge AESL_clock);
    fp = $fopen(`AUTOTB_TVOUT_latch_13_out_wrapc, "a");
    if (fp == 0) begin
        $display("Failed to open file \"%s\"!", `AUTOTB_TVOUT_latch_13_out_wrapc);
        $display("ERROR: Simulation using HLS TB failed.");
        $finish;
    end
    $fdisplay(fp,"[[[/runtime]]]");
    $fclose(fp);
    dump_tvout_finish_latch_13 = 1;
end


reg dump_tvout_finish_latch_14;

initial begin : dump_tvout_runtime_sign_latch_14
    integer fp;
    dump_tvout_finish_latch_14 = 0;
    fp = $fopen(`AUTOTB_TVOUT_latch_14_out_wrapc, "w");
    if (fp == 0) begin
        $display("Failed to open file \"%s\"!", `AUTOTB_TVOUT_latch_14_out_wrapc);
        $display("ERROR: Simulation using HLS TB failed.");
        $finish;
    end
    $fdisplay(fp,"[[[runtime]]]");
    $fclose(fp);
    wait (done_cnt == AUTOTB_TRANSACTION_NUM);
    // last transaction is saved at negedge right after last done
    repeat(5) @ (posedge AESL_clock);
    fp = $fopen(`AUTOTB_TVOUT_latch_14_out_wrapc, "a");
    if (fp == 0) begin
        $display("Failed to open file \"%s\"!", `AUTOTB_TVOUT_latch_14_out_wrapc);
        $display("ERROR: Simulation using HLS TB failed.");
        $finish;
    end
    $fdisplay(fp,"[[[/runtime]]]");
    $fclose(fp);
    dump_tvout_finish_latch_14 = 1;
end


reg dump_tvout_finish_latch_15;

initial begin : dump_tvout_runtime_sign_latch_15
    integer fp;
    dump_tvout_finish_latch_15 = 0;
    fp = $fopen(`AUTOTB_TVOUT_latch_15_out_wrapc, "w");
    if (fp == 0) begin
        $display("Failed to open file \"%s\"!", `AUTOTB_TVOUT_latch_15_out_wrapc);
        $display("ERROR: Simulation using HLS TB failed.");
        $finish;
    end
    $fdisplay(fp,"[[[runtime]]]");
    $fclose(fp);
    wait (done_cnt == AUTOTB_TRANSACTION_NUM);
    // last transaction is saved at negedge right after last done
    repeat(5) @ (posedge AESL_clock);
    fp = $fopen(`AUTOTB_TVOUT_latch_15_out_wrapc, "a");
    if (fp == 0) begin
        $display("Failed to open file \"%s\"!", `AUTOTB_TVOUT_latch_15_out_wrapc);
        $display("ERROR: Simulation using HLS TB failed.");
        $finish;
    end
    $fdisplay(fp,"[[[/runtime]]]");
    $fclose(fp);
    dump_tvout_finish_latch_15 = 1;
end


reg dump_tvout_finish_outStrm_V_data_V;

initial begin : dump_tvout_runtime_sign_outStrm_V_data_V
    integer fp;
    dump_tvout_finish_outStrm_V_data_V = 0;
    fp = $fopen(`AUTOTB_TVOUT_outStrm_V_data_V_out_wrapc, "w");
    if (fp == 0) begin
        $display("Failed to open file \"%s\"!", `AUTOTB_TVOUT_outStrm_V_data_V_out_wrapc);
        $display("ERROR: Simulation using HLS TB failed.");
        $finish;
    end
    $fdisplay(fp,"[[[runtime]]]");
    $fclose(fp);
    wait (done_cnt == AUTOTB_TRANSACTION_NUM);
    // last transaction is saved at negedge right after last done
    repeat(5) @ (posedge AESL_clock);
    fp = $fopen(`AUTOTB_TVOUT_outStrm_V_data_V_out_wrapc, "a");
    if (fp == 0) begin
        $display("Failed to open file \"%s\"!", `AUTOTB_TVOUT_outStrm_V_data_V_out_wrapc);
        $display("ERROR: Simulation using HLS TB failed.");
        $finish;
    end
    $fdisplay(fp,"[[[/runtime]]]");
    $fclose(fp);
    dump_tvout_finish_outStrm_V_data_V = 1;
end


reg dump_tvout_finish_outStrm_V_keep_V;

initial begin : dump_tvout_runtime_sign_outStrm_V_keep_V
    integer fp;
    dump_tvout_finish_outStrm_V_keep_V = 0;
    fp = $fopen(`AUTOTB_TVOUT_outStrm_V_keep_V_out_wrapc, "w");
    if (fp == 0) begin
        $display("Failed to open file \"%s\"!", `AUTOTB_TVOUT_outStrm_V_keep_V_out_wrapc);
        $display("ERROR: Simulation using HLS TB failed.");
        $finish;
    end
    $fdisplay(fp,"[[[runtime]]]");
    $fclose(fp);
    wait (done_cnt == AUTOTB_TRANSACTION_NUM);
    // last transaction is saved at negedge right after last done
    repeat(5) @ (posedge AESL_clock);
    fp = $fopen(`AUTOTB_TVOUT_outStrm_V_keep_V_out_wrapc, "a");
    if (fp == 0) begin
        $display("Failed to open file \"%s\"!", `AUTOTB_TVOUT_outStrm_V_keep_V_out_wrapc);
        $display("ERROR: Simulation using HLS TB failed.");
        $finish;
    end
    $fdisplay(fp,"[[[/runtime]]]");
    $fclose(fp);
    dump_tvout_finish_outStrm_V_keep_V = 1;
end


reg dump_tvout_finish_outStrm_V_strb_V;

initial begin : dump_tvout_runtime_sign_outStrm_V_strb_V
    integer fp;
    dump_tvout_finish_outStrm_V_strb_V = 0;
    fp = $fopen(`AUTOTB_TVOUT_outStrm_V_strb_V_out_wrapc, "w");
    if (fp == 0) begin
        $display("Failed to open file \"%s\"!", `AUTOTB_TVOUT_outStrm_V_strb_V_out_wrapc);
        $display("ERROR: Simulation using HLS TB failed.");
        $finish;
    end
    $fdisplay(fp,"[[[runtime]]]");
    $fclose(fp);
    wait (done_cnt == AUTOTB_TRANSACTION_NUM);
    // last transaction is saved at negedge right after last done
    repeat(5) @ (posedge AESL_clock);
    fp = $fopen(`AUTOTB_TVOUT_outStrm_V_strb_V_out_wrapc, "a");
    if (fp == 0) begin
        $display("Failed to open file \"%s\"!", `AUTOTB_TVOUT_outStrm_V_strb_V_out_wrapc);
        $display("ERROR: Simulation using HLS TB failed.");
        $finish;
    end
    $fdisplay(fp,"[[[/runtime]]]");
    $fclose(fp);
    dump_tvout_finish_outStrm_V_strb_V = 1;
end


reg dump_tvout_finish_outStrm_V_last_V;

initial begin : dump_tvout_runtime_sign_outStrm_V_last_V
    integer fp;
    dump_tvout_finish_outStrm_V_last_V = 0;
    fp = $fopen(`AUTOTB_TVOUT_outStrm_V_last_V_out_wrapc, "w");
    if (fp == 0) begin
        $display("Failed to open file \"%s\"!", `AUTOTB_TVOUT_outStrm_V_last_V_out_wrapc);
        $display("ERROR: Simulation using HLS TB failed.");
        $finish;
    end
    $fdisplay(fp,"[[[runtime]]]");
    $fclose(fp);
    wait (done_cnt == AUTOTB_TRANSACTION_NUM);
    // last transaction is saved at negedge right after last done
    repeat(5) @ (posedge AESL_clock);
    fp = $fopen(`AUTOTB_TVOUT_outStrm_V_last_V_out_wrapc, "a");
    if (fp == 0) begin
        $display("Failed to open file \"%s\"!", `AUTOTB_TVOUT_outStrm_V_last_V_out_wrapc);
        $display("ERROR: Simulation using HLS TB failed.");
        $finish;
    end
    $fdisplay(fp,"[[[/runtime]]]");
    $fclose(fp);
    dump_tvout_finish_outStrm_V_last_V = 1;
end


////////////////////////////////////////////
// progress and performance
////////////////////////////////////////////

task wait_start();
    while (~AESL_start) begin
        @ (posedge AESL_clock);
    end
endtask

reg [31:0] clk_cnt = 0;
reg AESL_ready_p1;
reg AESL_start_p1;

always @ (posedge AESL_clock) begin
    if (AESL_reset == 0) begin
        clk_cnt <= 32'h0;
        AESL_ready_p1 <= 1'b0;
        AESL_start_p1 <= 1'b0;
    end
    else begin
        clk_cnt <= clk_cnt + 1;
        AESL_ready_p1 <= AESL_ready;
        AESL_start_p1 <= AESL_start;
    end
end

reg [31:0] start_timestamp [0:AUTOTB_TRANSACTION_NUM - 1];
reg [31:0] start_cnt;
reg [31:0] ready_timestamp [0:AUTOTB_TRANSACTION_NUM - 1];
reg [31:0] ap_ready_cnt;
reg [31:0] finish_timestamp [0:AUTOTB_TRANSACTION_NUM - 1];
reg [31:0] finish_cnt;
reg [31:0] lat_total;
event report_progress;

always @(posedge AESL_clock)
begin
    if (finish_cnt == AUTOTB_TRANSACTION_NUM - 1 && AESL_done == 1'b1)
        lat_total = clk_cnt - start_timestamp[0];
end

initial begin
    start_cnt = 0;
    finish_cnt = 0;
    ap_ready_cnt = 0;
    wait (AESL_reset == 1);
    wait_start();
    start_timestamp[start_cnt] = clk_cnt;
    start_cnt = start_cnt + 1;
    if (AESL_done) begin
        finish_timestamp[finish_cnt] = clk_cnt;
        finish_cnt = finish_cnt + 1;
    end
    -> report_progress;
    forever begin
        @ (posedge AESL_clock);
        if (start_cnt < AUTOTB_TRANSACTION_NUM) begin
            if ((AESL_start && AESL_ready_p1)||(AESL_start && ~AESL_start_p1)) begin
                start_timestamp[start_cnt] = clk_cnt;
                start_cnt = start_cnt + 1;
            end
        end
        if (ap_ready_cnt < AUTOTB_TRANSACTION_NUM) begin
            if (AESL_start_p1 && AESL_ready_p1) begin
                ready_timestamp[ap_ready_cnt] = clk_cnt;
                ap_ready_cnt = ap_ready_cnt + 1;
            end
        end
        if (finish_cnt < AUTOTB_TRANSACTION_NUM) begin
            if (AESL_done) begin
                finish_timestamp[finish_cnt] = clk_cnt;
                finish_cnt = finish_cnt + 1;
            end
        end
        -> report_progress;
    end
end

reg [31:0] progress_timeout;

initial begin : simulation_progress
    real intra_progress;
    wait (AESL_reset == 1);
    progress_timeout = PROGRESS_TIMEOUT;
    $display("////////////////////////////////////////////////////////////////////////////////////");
    $display("// Inter-Transaction Progress: Completed Transaction / Total Transaction");
    $display("// Intra-Transaction Progress: Measured Latency / Latency Estimation * 100%%");
    $display("//");
    $display("// RTL Simulation : \"Inter-Transaction Progress\" [\"Intra-Transaction Progress\"] @ \"Simulation Time\"");
    $display("////////////////////////////////////////////////////////////////////////////////////");
    print_progress();
    while (finish_cnt < AUTOTB_TRANSACTION_NUM) begin
        @ (report_progress);
        if (finish_cnt < AUTOTB_TRANSACTION_NUM) begin
            if (AESL_done) begin
                print_progress();
                progress_timeout = PROGRESS_TIMEOUT;
            end else begin
                if (progress_timeout == 0) begin
                    print_progress();
                    progress_timeout = PROGRESS_TIMEOUT;
                end else begin
                    progress_timeout = progress_timeout - 1;
                end
            end
        end
    end
    print_progress();
    $display("////////////////////////////////////////////////////////////////////////////////////");
    calculate_performance();
end

task get_intra_progress(output real intra_progress);
    begin
        if (start_cnt > finish_cnt) begin
            intra_progress = clk_cnt - start_timestamp[finish_cnt];
        end else if(finish_cnt > 0) begin
            intra_progress = LATENCY_ESTIMATION;
        end else begin
            intra_progress = 0;
        end
        intra_progress = intra_progress / LATENCY_ESTIMATION;
    end
endtask

task print_progress();
    real intra_progress;
    begin
        if (LATENCY_ESTIMATION > 0) begin
            get_intra_progress(intra_progress);
            $display("// RTL Simulation : %0d / %0d [%2.2f%%] @ \"%0t\"", finish_cnt, AUTOTB_TRANSACTION_NUM, intra_progress * 100, $time);
        end else begin
            $display("// RTL Simulation : %0d / %0d [n/a] @ \"%0t\"", finish_cnt, AUTOTB_TRANSACTION_NUM, $time);
        end
    end
endtask

task calculate_performance();
    integer i;
    integer fp;
    reg [31:0] latency [0:AUTOTB_TRANSACTION_NUM - 1];
    reg [31:0] latency_min;
    reg [31:0] latency_max;
    reg [31:0] latency_total;
    reg [31:0] latency_average;
    reg [31:0] interval [0:AUTOTB_TRANSACTION_NUM - 2];
    reg [31:0] interval_min;
    reg [31:0] interval_max;
    reg [31:0] interval_total;
    reg [31:0] interval_average;
    reg [31:0] total_execute_time;
    begin
        latency_min = -1;
        latency_max = 0;
        latency_total = 0;
        interval_min = -1;
        interval_max = 0;
        interval_total = 0;
        total_execute_time = lat_total;

        for (i = 0; i < AUTOTB_TRANSACTION_NUM; i = i + 1) begin
            // calculate latency
            latency[i] = finish_timestamp[i] - start_timestamp[i];
            if (latency[i] > latency_max) latency_max = latency[i];
            if (latency[i] < latency_min) latency_min = latency[i];
            latency_total = latency_total + latency[i];
            // calculate interval
            if (AUTOTB_TRANSACTION_NUM == 1) begin
                interval[i] = 0;
                interval_max = 0;
                interval_min = 0;
                interval_total = 0;
            end else if (i < AUTOTB_TRANSACTION_NUM - 1) begin
                interval[i] = start_timestamp[i + 1] - start_timestamp[i];
                if (interval[i] > interval_max) interval_max = interval[i];
                if (interval[i] < interval_min) interval_min = interval[i];
                interval_total = interval_total + interval[i];
            end
        end

        latency_average = latency_total / AUTOTB_TRANSACTION_NUM;
        if (AUTOTB_TRANSACTION_NUM == 1) begin
            interval_average = 0;
        end else begin
            interval_average = interval_total / (AUTOTB_TRANSACTION_NUM - 1);
        end

        fp = $fopen(`AUTOTB_LAT_RESULT_FILE, "w");

        $fdisplay(fp, "$MAX_LATENCY = \"%0d\"", latency_max);
        $fdisplay(fp, "$MIN_LATENCY = \"%0d\"", latency_min);
        $fdisplay(fp, "$AVER_LATENCY = \"%0d\"", latency_average);
        $fdisplay(fp, "$MAX_THROUGHPUT = \"%0d\"", interval_max);
        $fdisplay(fp, "$MIN_THROUGHPUT = \"%0d\"", interval_min);
        $fdisplay(fp, "$AVER_THROUGHPUT = \"%0d\"", interval_average);
        $fdisplay(fp, "$TOTAL_EXECUTE_TIME = \"%0d\"", total_execute_time);

        $fclose(fp);

        fp = $fopen(`AUTOTB_PER_RESULT_TRANS_FILE, "w");

        $fdisplay(fp, "%20s%16s%16s", "", "latency", "interval");
        if (AUTOTB_TRANSACTION_NUM == 1) begin
            i = 0;
            $fdisplay(fp, "transaction%8d:%16d%16d", i, latency[i], interval[i]);
        end else begin
            for (i = 0; i < AUTOTB_TRANSACTION_NUM; i = i + 1) begin
                if (i < AUTOTB_TRANSACTION_NUM - 1) begin
                    $fdisplay(fp, "transaction%8d:%16d%16d", i, latency[i], interval[i]);
                end else begin
                    $fdisplay(fp, "transaction%8d:%16d               x", i, latency[i]);
                end
            end
        end

        $fclose(fp);
    end
endtask


////////////////////////////////////////////
// Dependence Check
////////////////////////////////////////////

`ifndef POST_SYN

`endif

AESL_deadlock_detector deadlock_detector(
    .dl_reset(AESL_reset),
    .all_finish(all_finish),
    .dl_clock(AESL_clock));


AESL_deadlock_kernel_monitor_top kernel_monitor_top(
    .kernel_monitor_reset(~AESL_reset),
    .kernel_monitor_clock(AESL_clock));

///////////////////////////////////////////////////////
// dataflow status monitor
///////////////////////////////////////////////////////
dataflow_monitor U_dataflow_monitor(
    .clock(AESL_clock),
    .reset(~rst),
    .finish(all_finish));

`include "fifo_para.vh"

endmodule
