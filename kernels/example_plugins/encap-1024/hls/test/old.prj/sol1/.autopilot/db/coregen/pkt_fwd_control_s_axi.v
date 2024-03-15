// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2021.1 (64-bit)
// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// ==============================================================
`timescale 1ns/1ps
module pkt_fwd_control_s_axi
#(parameter
    C_S_AXI_ADDR_WIDTH = 10,
    C_S_AXI_DATA_WIDTH = 32
)(
    input  wire                          ACLK,
    input  wire                          ARESET,
    input  wire                          ACLK_EN,
    input  wire [C_S_AXI_ADDR_WIDTH-1:0] AWADDR,
    input  wire                          AWVALID,
    output wire                          AWREADY,
    input  wire [C_S_AXI_DATA_WIDTH-1:0] WDATA,
    input  wire [C_S_AXI_DATA_WIDTH/8-1:0] WSTRB,
    input  wire                          WVALID,
    output wire                          WREADY,
    output wire [1:0]                    BRESP,
    output wire                          BVALID,
    input  wire                          BREADY,
    input  wire [C_S_AXI_ADDR_WIDTH-1:0] ARADDR,
    input  wire                          ARVALID,
    output wire                          ARREADY,
    output wire [C_S_AXI_DATA_WIDTH-1:0] RDATA,
    output wire [1:0]                    RRESP,
    output wire                          RVALID,
    input  wire                          RREADY,
    input  wire [1:0]                    udpDestPort_address0,
    input  wire                          udpDestPort_ce0,
    input  wire                          udpDestPort_we0,
    input  wire [15:0]                   udpDestPort_d0,
    input  wire [31:0]                   latch_0,
    input  wire                          latch_0_ap_vld,
    input  wire [31:0]                   latch_1,
    input  wire                          latch_1_ap_vld,
    input  wire [31:0]                   latch_2,
    input  wire                          latch_2_ap_vld,
    input  wire [31:0]                   latch_3,
    input  wire                          latch_3_ap_vld,
    input  wire [31:0]                   latch_4,
    input  wire                          latch_4_ap_vld,
    input  wire [31:0]                   latch_5,
    input  wire                          latch_5_ap_vld,
    input  wire [31:0]                   latch_6,
    input  wire                          latch_6_ap_vld,
    input  wire [31:0]                   latch_7,
    input  wire                          latch_7_ap_vld,
    input  wire [31:0]                   latch_8,
    input  wire                          latch_8_ap_vld,
    input  wire [31:0]                   latch_9,
    input  wire                          latch_9_ap_vld,
    input  wire [31:0]                   latch_10,
    input  wire                          latch_10_ap_vld,
    input  wire [31:0]                   latch_11,
    input  wire                          latch_11_ap_vld,
    input  wire [31:0]                   latch_12,
    input  wire                          latch_12_ap_vld,
    input  wire [31:0]                   latch_13,
    input  wire                          latch_13_ap_vld,
    input  wire [31:0]                   latch_14,
    input  wire                          latch_14_ap_vld,
    input  wire [31:0]                   latch_15,
    input  wire                          latch_15_ap_vld,
    input  wire [7:0]                    table_r_address0,
    input  wire                          table_r_ce0,
    input  wire                          table_r_we0,
    input  wire [15:0]                   table_r_d0
);
//------------------------Address Info-------------------
// 0x000 : reserved
// 0x004 : reserved
// 0x008 : reserved
// 0x00c : reserved
// 0x018 : Data signal of latch_0
//         bit 31~0 - latch_0[31:0] (Read)
// 0x01c : Control signal of latch_0
//         bit 0  - latch_0_ap_vld (Read/COR)
//         others - reserved
// 0x028 : Data signal of latch_1
//         bit 31~0 - latch_1[31:0] (Read)
// 0x02c : Control signal of latch_1
//         bit 0  - latch_1_ap_vld (Read/COR)
//         others - reserved
// 0x038 : Data signal of latch_2
//         bit 31~0 - latch_2[31:0] (Read)
// 0x03c : Control signal of latch_2
//         bit 0  - latch_2_ap_vld (Read/COR)
//         others - reserved
// 0x048 : Data signal of latch_3
//         bit 31~0 - latch_3[31:0] (Read)
// 0x04c : Control signal of latch_3
//         bit 0  - latch_3_ap_vld (Read/COR)
//         others - reserved
// 0x058 : Data signal of latch_4
//         bit 31~0 - latch_4[31:0] (Read)
// 0x05c : Control signal of latch_4
//         bit 0  - latch_4_ap_vld (Read/COR)
//         others - reserved
// 0x068 : Data signal of latch_5
//         bit 31~0 - latch_5[31:0] (Read)
// 0x06c : Control signal of latch_5
//         bit 0  - latch_5_ap_vld (Read/COR)
//         others - reserved
// 0x078 : Data signal of latch_6
//         bit 31~0 - latch_6[31:0] (Read)
// 0x07c : Control signal of latch_6
//         bit 0  - latch_6_ap_vld (Read/COR)
//         others - reserved
// 0x088 : Data signal of latch_7
//         bit 31~0 - latch_7[31:0] (Read)
// 0x08c : Control signal of latch_7
//         bit 0  - latch_7_ap_vld (Read/COR)
//         others - reserved
// 0x098 : Data signal of latch_8
//         bit 31~0 - latch_8[31:0] (Read)
// 0x09c : Control signal of latch_8
//         bit 0  - latch_8_ap_vld (Read/COR)
//         others - reserved
// 0x0a8 : Data signal of latch_9
//         bit 31~0 - latch_9[31:0] (Read)
// 0x0ac : Control signal of latch_9
//         bit 0  - latch_9_ap_vld (Read/COR)
//         others - reserved
// 0x0b8 : Data signal of latch_10
//         bit 31~0 - latch_10[31:0] (Read)
// 0x0bc : Control signal of latch_10
//         bit 0  - latch_10_ap_vld (Read/COR)
//         others - reserved
// 0x0c8 : Data signal of latch_11
//         bit 31~0 - latch_11[31:0] (Read)
// 0x0cc : Control signal of latch_11
//         bit 0  - latch_11_ap_vld (Read/COR)
//         others - reserved
// 0x0d8 : Data signal of latch_12
//         bit 31~0 - latch_12[31:0] (Read)
// 0x0dc : Control signal of latch_12
//         bit 0  - latch_12_ap_vld (Read/COR)
//         others - reserved
// 0x0e8 : Data signal of latch_13
//         bit 31~0 - latch_13[31:0] (Read)
// 0x0ec : Control signal of latch_13
//         bit 0  - latch_13_ap_vld (Read/COR)
//         others - reserved
// 0x0f8 : Data signal of latch_14
//         bit 31~0 - latch_14[31:0] (Read)
// 0x0fc : Control signal of latch_14
//         bit 0  - latch_14_ap_vld (Read/COR)
//         others - reserved
// 0x108 : Data signal of latch_15
//         bit 31~0 - latch_15[31:0] (Read)
// 0x10c : Control signal of latch_15
//         bit 0  - latch_15_ap_vld (Read/COR)
//         others - reserved
// 0x010 ~
// 0x017 : Memory 'udpDestPort' (4 * 16b)
//         Word n : bit [15: 0] - udpDestPort[2n]
//                  bit [31:16] - udpDestPort[2n+1]
// 0x200 ~
// 0x3ff : Memory 'table_r' (256 * 16b)
//         Word n : bit [15: 0] - table_r[2n]
//                  bit [31:16] - table_r[2n+1]
// (SC = Self Clear, COR = Clear on Read, TOW = Toggle on Write, COH = Clear on Handshake)

//------------------------Parameter----------------------
localparam
    ADDR_LATCH_0_DATA_0   = 10'h018,
    ADDR_LATCH_0_CTRL     = 10'h01c,
    ADDR_LATCH_1_DATA_0   = 10'h028,
    ADDR_LATCH_1_CTRL     = 10'h02c,
    ADDR_LATCH_2_DATA_0   = 10'h038,
    ADDR_LATCH_2_CTRL     = 10'h03c,
    ADDR_LATCH_3_DATA_0   = 10'h048,
    ADDR_LATCH_3_CTRL     = 10'h04c,
    ADDR_LATCH_4_DATA_0   = 10'h058,
    ADDR_LATCH_4_CTRL     = 10'h05c,
    ADDR_LATCH_5_DATA_0   = 10'h068,
    ADDR_LATCH_5_CTRL     = 10'h06c,
    ADDR_LATCH_6_DATA_0   = 10'h078,
    ADDR_LATCH_6_CTRL     = 10'h07c,
    ADDR_LATCH_7_DATA_0   = 10'h088,
    ADDR_LATCH_7_CTRL     = 10'h08c,
    ADDR_LATCH_8_DATA_0   = 10'h098,
    ADDR_LATCH_8_CTRL     = 10'h09c,
    ADDR_LATCH_9_DATA_0   = 10'h0a8,
    ADDR_LATCH_9_CTRL     = 10'h0ac,
    ADDR_LATCH_10_DATA_0  = 10'h0b8,
    ADDR_LATCH_10_CTRL    = 10'h0bc,
    ADDR_LATCH_11_DATA_0  = 10'h0c8,
    ADDR_LATCH_11_CTRL    = 10'h0cc,
    ADDR_LATCH_12_DATA_0  = 10'h0d8,
    ADDR_LATCH_12_CTRL    = 10'h0dc,
    ADDR_LATCH_13_DATA_0  = 10'h0e8,
    ADDR_LATCH_13_CTRL    = 10'h0ec,
    ADDR_LATCH_14_DATA_0  = 10'h0f8,
    ADDR_LATCH_14_CTRL    = 10'h0fc,
    ADDR_LATCH_15_DATA_0  = 10'h108,
    ADDR_LATCH_15_CTRL    = 10'h10c,
    ADDR_UDPDESTPORT_BASE = 10'h010,
    ADDR_UDPDESTPORT_HIGH = 10'h017,
    ADDR_TABLE_R_BASE     = 10'h200,
    ADDR_TABLE_R_HIGH     = 10'h3ff,
    WRIDLE                = 2'd0,
    WRDATA                = 2'd1,
    WRRESP                = 2'd2,
    WRRESET               = 2'd3,
    RDIDLE                = 2'd0,
    RDDATA                = 2'd1,
    RDRESET               = 2'd2,
    ADDR_BITS                = 10;

//------------------------Local signal-------------------
    reg  [1:0]                    wstate = WRRESET;
    reg  [1:0]                    wnext;
    reg  [ADDR_BITS-1:0]          waddr;
    wire [C_S_AXI_DATA_WIDTH-1:0] wmask;
    wire                          aw_hs;
    wire                          w_hs;
    reg  [1:0]                    rstate = RDRESET;
    reg  [1:0]                    rnext;
    reg  [C_S_AXI_DATA_WIDTH-1:0] rdata;
    wire                          ar_hs;
    wire [ADDR_BITS-1:0]          raddr;
    // internal registers
    reg                           int_latch_0_ap_vld;
    reg  [31:0]                   int_latch_0 = 'b0;
    reg                           int_latch_1_ap_vld;
    reg  [31:0]                   int_latch_1 = 'b0;
    reg                           int_latch_2_ap_vld;
    reg  [31:0]                   int_latch_2 = 'b0;
    reg                           int_latch_3_ap_vld;
    reg  [31:0]                   int_latch_3 = 'b0;
    reg                           int_latch_4_ap_vld;
    reg  [31:0]                   int_latch_4 = 'b0;
    reg                           int_latch_5_ap_vld;
    reg  [31:0]                   int_latch_5 = 'b0;
    reg                           int_latch_6_ap_vld;
    reg  [31:0]                   int_latch_6 = 'b0;
    reg                           int_latch_7_ap_vld;
    reg  [31:0]                   int_latch_7 = 'b0;
    reg                           int_latch_8_ap_vld;
    reg  [31:0]                   int_latch_8 = 'b0;
    reg                           int_latch_9_ap_vld;
    reg  [31:0]                   int_latch_9 = 'b0;
    reg                           int_latch_10_ap_vld;
    reg  [31:0]                   int_latch_10 = 'b0;
    reg                           int_latch_11_ap_vld;
    reg  [31:0]                   int_latch_11 = 'b0;
    reg                           int_latch_12_ap_vld;
    reg  [31:0]                   int_latch_12 = 'b0;
    reg                           int_latch_13_ap_vld;
    reg  [31:0]                   int_latch_13 = 'b0;
    reg                           int_latch_14_ap_vld;
    reg  [31:0]                   int_latch_14 = 'b0;
    reg                           int_latch_15_ap_vld;
    reg  [31:0]                   int_latch_15 = 'b0;
    // memory signals
    wire [0:0]                    int_udpDestPort_address0;
    wire                          int_udpDestPort_ce0;
    wire [3:0]                    int_udpDestPort_be0;
    wire [31:0]                   int_udpDestPort_d0;
    wire [31:0]                   int_udpDestPort_q0;
    wire [0:0]                    int_udpDestPort_address1;
    wire                          int_udpDestPort_ce1;
    wire                          int_udpDestPort_we1;
    wire [3:0]                    int_udpDestPort_be1;
    wire [31:0]                   int_udpDestPort_d1;
    wire [31:0]                   int_udpDestPort_q1;
    reg                           int_udpDestPort_read;
    reg                           int_udpDestPort_write;
    reg  [0:0]                    int_udpDestPort_shift0;
    wire [6:0]                    int_table_r_address0;
    wire                          int_table_r_ce0;
    wire [3:0]                    int_table_r_be0;
    wire [31:0]                   int_table_r_d0;
    wire [31:0]                   int_table_r_q0;
    wire [6:0]                    int_table_r_address1;
    wire                          int_table_r_ce1;
    wire                          int_table_r_we1;
    wire [3:0]                    int_table_r_be1;
    wire [31:0]                   int_table_r_d1;
    wire [31:0]                   int_table_r_q1;
    reg                           int_table_r_read;
    reg                           int_table_r_write;
    reg  [0:0]                    int_table_r_shift0;

//------------------------Instantiation------------------
// int_udpDestPort
pkt_fwd_control_s_axi_ram #(
    .MEM_STYLE ( "auto" ),
    .MEM_TYPE  ( "T2P" ),
    .BYTES     ( 4 ),
    .DEPTH     ( 2 )
) int_udpDestPort (
    .clk0      ( ACLK ),
    .address0  ( int_udpDestPort_address0 ),
    .ce0       ( int_udpDestPort_ce0 ),
    .we0       ( int_udpDestPort_be0 ),
    .d0        ( int_udpDestPort_d0 ),
    .q0        ( int_udpDestPort_q0 ),
    .clk1      ( ACLK ),
    .address1  ( int_udpDestPort_address1 ),
    .ce1       ( int_udpDestPort_ce1 ),
    .we1       ( int_udpDestPort_be1 ),
    .d1        ( int_udpDestPort_d1 ),
    .q1        ( int_udpDestPort_q1 )
);
// int_table_r
pkt_fwd_control_s_axi_ram #(
    .MEM_STYLE ( "auto" ),
    .MEM_TYPE  ( "T2P" ),
    .BYTES     ( 4 ),
    .DEPTH     ( 128 )
) int_table_r (
    .clk0      ( ACLK ),
    .address0  ( int_table_r_address0 ),
    .ce0       ( int_table_r_ce0 ),
    .we0       ( int_table_r_be0 ),
    .d0        ( int_table_r_d0 ),
    .q0        ( int_table_r_q0 ),
    .clk1      ( ACLK ),
    .address1  ( int_table_r_address1 ),
    .ce1       ( int_table_r_ce1 ),
    .we1       ( int_table_r_be1 ),
    .d1        ( int_table_r_d1 ),
    .q1        ( int_table_r_q1 )
);


//------------------------AXI write fsm------------------
assign AWREADY = (wstate == WRIDLE);
assign WREADY  = (wstate == WRDATA) && (!ar_hs);
assign BRESP   = 2'b00;  // OKAY
assign BVALID  = (wstate == WRRESP);
assign wmask   = { {8{WSTRB[3]}}, {8{WSTRB[2]}}, {8{WSTRB[1]}}, {8{WSTRB[0]}} };
assign aw_hs   = AWVALID & AWREADY;
assign w_hs    = WVALID & WREADY;

// wstate
always @(posedge ACLK) begin
    if (ARESET)
        wstate <= WRRESET;
    else if (ACLK_EN)
        wstate <= wnext;
end

// wnext
always @(*) begin
    case (wstate)
        WRIDLE:
            if (AWVALID)
                wnext = WRDATA;
            else
                wnext = WRIDLE;
        WRDATA:
            if (w_hs)
                wnext = WRRESP;
            else
                wnext = WRDATA;
        WRRESP:
            if (BREADY)
                wnext = WRIDLE;
            else
                wnext = WRRESP;
        default:
            wnext = WRIDLE;
    endcase
end

// waddr
always @(posedge ACLK) begin
    if (ACLK_EN) begin
        if (aw_hs)
            waddr <= AWADDR[ADDR_BITS-1:0];
    end
end

//------------------------AXI read fsm-------------------
assign ARREADY = (rstate == RDIDLE);
assign RDATA   = rdata;
assign RRESP   = 2'b00;  // OKAY
assign RVALID  = (rstate == RDDATA) & !int_udpDestPort_read & !int_table_r_read;
assign ar_hs   = ARVALID & ARREADY;
assign raddr   = ARADDR[ADDR_BITS-1:0];

// rstate
always @(posedge ACLK) begin
    if (ARESET)
        rstate <= RDRESET;
    else if (ACLK_EN)
        rstate <= rnext;
end

// rnext
always @(*) begin
    case (rstate)
        RDIDLE:
            if (ARVALID)
                rnext = RDDATA;
            else
                rnext = RDIDLE;
        RDDATA:
            if (RREADY & RVALID)
                rnext = RDIDLE;
            else
                rnext = RDDATA;
        default:
            rnext = RDIDLE;
    endcase
end

// rdata
always @(posedge ACLK) begin
    if (ACLK_EN) begin
        if (ar_hs) begin
            rdata <= 'b0;
            case (raddr)
                ADDR_LATCH_0_DATA_0: begin
                    rdata <= int_latch_0[31:0];
                end
                ADDR_LATCH_0_CTRL: begin
                    rdata[0] <= int_latch_0_ap_vld;
                end
                ADDR_LATCH_1_DATA_0: begin
                    rdata <= int_latch_1[31:0];
                end
                ADDR_LATCH_1_CTRL: begin
                    rdata[0] <= int_latch_1_ap_vld;
                end
                ADDR_LATCH_2_DATA_0: begin
                    rdata <= int_latch_2[31:0];
                end
                ADDR_LATCH_2_CTRL: begin
                    rdata[0] <= int_latch_2_ap_vld;
                end
                ADDR_LATCH_3_DATA_0: begin
                    rdata <= int_latch_3[31:0];
                end
                ADDR_LATCH_3_CTRL: begin
                    rdata[0] <= int_latch_3_ap_vld;
                end
                ADDR_LATCH_4_DATA_0: begin
                    rdata <= int_latch_4[31:0];
                end
                ADDR_LATCH_4_CTRL: begin
                    rdata[0] <= int_latch_4_ap_vld;
                end
                ADDR_LATCH_5_DATA_0: begin
                    rdata <= int_latch_5[31:0];
                end
                ADDR_LATCH_5_CTRL: begin
                    rdata[0] <= int_latch_5_ap_vld;
                end
                ADDR_LATCH_6_DATA_0: begin
                    rdata <= int_latch_6[31:0];
                end
                ADDR_LATCH_6_CTRL: begin
                    rdata[0] <= int_latch_6_ap_vld;
                end
                ADDR_LATCH_7_DATA_0: begin
                    rdata <= int_latch_7[31:0];
                end
                ADDR_LATCH_7_CTRL: begin
                    rdata[0] <= int_latch_7_ap_vld;
                end
                ADDR_LATCH_8_DATA_0: begin
                    rdata <= int_latch_8[31:0];
                end
                ADDR_LATCH_8_CTRL: begin
                    rdata[0] <= int_latch_8_ap_vld;
                end
                ADDR_LATCH_9_DATA_0: begin
                    rdata <= int_latch_9[31:0];
                end
                ADDR_LATCH_9_CTRL: begin
                    rdata[0] <= int_latch_9_ap_vld;
                end
                ADDR_LATCH_10_DATA_0: begin
                    rdata <= int_latch_10[31:0];
                end
                ADDR_LATCH_10_CTRL: begin
                    rdata[0] <= int_latch_10_ap_vld;
                end
                ADDR_LATCH_11_DATA_0: begin
                    rdata <= int_latch_11[31:0];
                end
                ADDR_LATCH_11_CTRL: begin
                    rdata[0] <= int_latch_11_ap_vld;
                end
                ADDR_LATCH_12_DATA_0: begin
                    rdata <= int_latch_12[31:0];
                end
                ADDR_LATCH_12_CTRL: begin
                    rdata[0] <= int_latch_12_ap_vld;
                end
                ADDR_LATCH_13_DATA_0: begin
                    rdata <= int_latch_13[31:0];
                end
                ADDR_LATCH_13_CTRL: begin
                    rdata[0] <= int_latch_13_ap_vld;
                end
                ADDR_LATCH_14_DATA_0: begin
                    rdata <= int_latch_14[31:0];
                end
                ADDR_LATCH_14_CTRL: begin
                    rdata[0] <= int_latch_14_ap_vld;
                end
                ADDR_LATCH_15_DATA_0: begin
                    rdata <= int_latch_15[31:0];
                end
                ADDR_LATCH_15_CTRL: begin
                    rdata[0] <= int_latch_15_ap_vld;
                end
            endcase
        end
        else if (int_udpDestPort_read) begin
            rdata <= int_udpDestPort_q1;
        end
        else if (int_table_r_read) begin
            rdata <= int_table_r_q1;
        end
    end
end


//------------------------Register logic-----------------
// int_latch_0
always @(posedge ACLK) begin
    if (ARESET)
        int_latch_0 <= 0;
    else if (ACLK_EN) begin
        if (latch_0_ap_vld)
            int_latch_0 <= latch_0;
    end
end

// int_latch_0_ap_vld
always @(posedge ACLK) begin
    if (ARESET)
        int_latch_0_ap_vld <= 1'b0;
    else if (ACLK_EN) begin
        if (latch_0_ap_vld)
            int_latch_0_ap_vld <= 1'b1;
        else if (ar_hs && raddr == ADDR_LATCH_0_CTRL)
            int_latch_0_ap_vld <= 1'b0; // clear on read
    end
end

// int_latch_1
always @(posedge ACLK) begin
    if (ARESET)
        int_latch_1 <= 0;
    else if (ACLK_EN) begin
        if (latch_1_ap_vld)
            int_latch_1 <= latch_1;
    end
end

// int_latch_1_ap_vld
always @(posedge ACLK) begin
    if (ARESET)
        int_latch_1_ap_vld <= 1'b0;
    else if (ACLK_EN) begin
        if (latch_1_ap_vld)
            int_latch_1_ap_vld <= 1'b1;
        else if (ar_hs && raddr == ADDR_LATCH_1_CTRL)
            int_latch_1_ap_vld <= 1'b0; // clear on read
    end
end

// int_latch_2
always @(posedge ACLK) begin
    if (ARESET)
        int_latch_2 <= 0;
    else if (ACLK_EN) begin
        if (latch_2_ap_vld)
            int_latch_2 <= latch_2;
    end
end

// int_latch_2_ap_vld
always @(posedge ACLK) begin
    if (ARESET)
        int_latch_2_ap_vld <= 1'b0;
    else if (ACLK_EN) begin
        if (latch_2_ap_vld)
            int_latch_2_ap_vld <= 1'b1;
        else if (ar_hs && raddr == ADDR_LATCH_2_CTRL)
            int_latch_2_ap_vld <= 1'b0; // clear on read
    end
end

// int_latch_3
always @(posedge ACLK) begin
    if (ARESET)
        int_latch_3 <= 0;
    else if (ACLK_EN) begin
        if (latch_3_ap_vld)
            int_latch_3 <= latch_3;
    end
end

// int_latch_3_ap_vld
always @(posedge ACLK) begin
    if (ARESET)
        int_latch_3_ap_vld <= 1'b0;
    else if (ACLK_EN) begin
        if (latch_3_ap_vld)
            int_latch_3_ap_vld <= 1'b1;
        else if (ar_hs && raddr == ADDR_LATCH_3_CTRL)
            int_latch_3_ap_vld <= 1'b0; // clear on read
    end
end

// int_latch_4
always @(posedge ACLK) begin
    if (ARESET)
        int_latch_4 <= 0;
    else if (ACLK_EN) begin
        if (latch_4_ap_vld)
            int_latch_4 <= latch_4;
    end
end

// int_latch_4_ap_vld
always @(posedge ACLK) begin
    if (ARESET)
        int_latch_4_ap_vld <= 1'b0;
    else if (ACLK_EN) begin
        if (latch_4_ap_vld)
            int_latch_4_ap_vld <= 1'b1;
        else if (ar_hs && raddr == ADDR_LATCH_4_CTRL)
            int_latch_4_ap_vld <= 1'b0; // clear on read
    end
end

// int_latch_5
always @(posedge ACLK) begin
    if (ARESET)
        int_latch_5 <= 0;
    else if (ACLK_EN) begin
        if (latch_5_ap_vld)
            int_latch_5 <= latch_5;
    end
end

// int_latch_5_ap_vld
always @(posedge ACLK) begin
    if (ARESET)
        int_latch_5_ap_vld <= 1'b0;
    else if (ACLK_EN) begin
        if (latch_5_ap_vld)
            int_latch_5_ap_vld <= 1'b1;
        else if (ar_hs && raddr == ADDR_LATCH_5_CTRL)
            int_latch_5_ap_vld <= 1'b0; // clear on read
    end
end

// int_latch_6
always @(posedge ACLK) begin
    if (ARESET)
        int_latch_6 <= 0;
    else if (ACLK_EN) begin
        if (latch_6_ap_vld)
            int_latch_6 <= latch_6;
    end
end

// int_latch_6_ap_vld
always @(posedge ACLK) begin
    if (ARESET)
        int_latch_6_ap_vld <= 1'b0;
    else if (ACLK_EN) begin
        if (latch_6_ap_vld)
            int_latch_6_ap_vld <= 1'b1;
        else if (ar_hs && raddr == ADDR_LATCH_6_CTRL)
            int_latch_6_ap_vld <= 1'b0; // clear on read
    end
end

// int_latch_7
always @(posedge ACLK) begin
    if (ARESET)
        int_latch_7 <= 0;
    else if (ACLK_EN) begin
        if (latch_7_ap_vld)
            int_latch_7 <= latch_7;
    end
end

// int_latch_7_ap_vld
always @(posedge ACLK) begin
    if (ARESET)
        int_latch_7_ap_vld <= 1'b0;
    else if (ACLK_EN) begin
        if (latch_7_ap_vld)
            int_latch_7_ap_vld <= 1'b1;
        else if (ar_hs && raddr == ADDR_LATCH_7_CTRL)
            int_latch_7_ap_vld <= 1'b0; // clear on read
    end
end

// int_latch_8
always @(posedge ACLK) begin
    if (ARESET)
        int_latch_8 <= 0;
    else if (ACLK_EN) begin
        if (latch_8_ap_vld)
            int_latch_8 <= latch_8;
    end
end

// int_latch_8_ap_vld
always @(posedge ACLK) begin
    if (ARESET)
        int_latch_8_ap_vld <= 1'b0;
    else if (ACLK_EN) begin
        if (latch_8_ap_vld)
            int_latch_8_ap_vld <= 1'b1;
        else if (ar_hs && raddr == ADDR_LATCH_8_CTRL)
            int_latch_8_ap_vld <= 1'b0; // clear on read
    end
end

// int_latch_9
always @(posedge ACLK) begin
    if (ARESET)
        int_latch_9 <= 0;
    else if (ACLK_EN) begin
        if (latch_9_ap_vld)
            int_latch_9 <= latch_9;
    end
end

// int_latch_9_ap_vld
always @(posedge ACLK) begin
    if (ARESET)
        int_latch_9_ap_vld <= 1'b0;
    else if (ACLK_EN) begin
        if (latch_9_ap_vld)
            int_latch_9_ap_vld <= 1'b1;
        else if (ar_hs && raddr == ADDR_LATCH_9_CTRL)
            int_latch_9_ap_vld <= 1'b0; // clear on read
    end
end

// int_latch_10
always @(posedge ACLK) begin
    if (ARESET)
        int_latch_10 <= 0;
    else if (ACLK_EN) begin
        if (latch_10_ap_vld)
            int_latch_10 <= latch_10;
    end
end

// int_latch_10_ap_vld
always @(posedge ACLK) begin
    if (ARESET)
        int_latch_10_ap_vld <= 1'b0;
    else if (ACLK_EN) begin
        if (latch_10_ap_vld)
            int_latch_10_ap_vld <= 1'b1;
        else if (ar_hs && raddr == ADDR_LATCH_10_CTRL)
            int_latch_10_ap_vld <= 1'b0; // clear on read
    end
end

// int_latch_11
always @(posedge ACLK) begin
    if (ARESET)
        int_latch_11 <= 0;
    else if (ACLK_EN) begin
        if (latch_11_ap_vld)
            int_latch_11 <= latch_11;
    end
end

// int_latch_11_ap_vld
always @(posedge ACLK) begin
    if (ARESET)
        int_latch_11_ap_vld <= 1'b0;
    else if (ACLK_EN) begin
        if (latch_11_ap_vld)
            int_latch_11_ap_vld <= 1'b1;
        else if (ar_hs && raddr == ADDR_LATCH_11_CTRL)
            int_latch_11_ap_vld <= 1'b0; // clear on read
    end
end

// int_latch_12
always @(posedge ACLK) begin
    if (ARESET)
        int_latch_12 <= 0;
    else if (ACLK_EN) begin
        if (latch_12_ap_vld)
            int_latch_12 <= latch_12;
    end
end

// int_latch_12_ap_vld
always @(posedge ACLK) begin
    if (ARESET)
        int_latch_12_ap_vld <= 1'b0;
    else if (ACLK_EN) begin
        if (latch_12_ap_vld)
            int_latch_12_ap_vld <= 1'b1;
        else if (ar_hs && raddr == ADDR_LATCH_12_CTRL)
            int_latch_12_ap_vld <= 1'b0; // clear on read
    end
end

// int_latch_13
always @(posedge ACLK) begin
    if (ARESET)
        int_latch_13 <= 0;
    else if (ACLK_EN) begin
        if (latch_13_ap_vld)
            int_latch_13 <= latch_13;
    end
end

// int_latch_13_ap_vld
always @(posedge ACLK) begin
    if (ARESET)
        int_latch_13_ap_vld <= 1'b0;
    else if (ACLK_EN) begin
        if (latch_13_ap_vld)
            int_latch_13_ap_vld <= 1'b1;
        else if (ar_hs && raddr == ADDR_LATCH_13_CTRL)
            int_latch_13_ap_vld <= 1'b0; // clear on read
    end
end

// int_latch_14
always @(posedge ACLK) begin
    if (ARESET)
        int_latch_14 <= 0;
    else if (ACLK_EN) begin
        if (latch_14_ap_vld)
            int_latch_14 <= latch_14;
    end
end

// int_latch_14_ap_vld
always @(posedge ACLK) begin
    if (ARESET)
        int_latch_14_ap_vld <= 1'b0;
    else if (ACLK_EN) begin
        if (latch_14_ap_vld)
            int_latch_14_ap_vld <= 1'b1;
        else if (ar_hs && raddr == ADDR_LATCH_14_CTRL)
            int_latch_14_ap_vld <= 1'b0; // clear on read
    end
end

// int_latch_15
always @(posedge ACLK) begin
    if (ARESET)
        int_latch_15 <= 0;
    else if (ACLK_EN) begin
        if (latch_15_ap_vld)
            int_latch_15 <= latch_15;
    end
end

// int_latch_15_ap_vld
always @(posedge ACLK) begin
    if (ARESET)
        int_latch_15_ap_vld <= 1'b0;
    else if (ACLK_EN) begin
        if (latch_15_ap_vld)
            int_latch_15_ap_vld <= 1'b1;
        else if (ar_hs && raddr == ADDR_LATCH_15_CTRL)
            int_latch_15_ap_vld <= 1'b0; // clear on read
    end
end


//------------------------Memory logic-------------------
// udpDestPort
assign int_udpDestPort_address0 = udpDestPort_address0 >> 1;
assign int_udpDestPort_ce0      = udpDestPort_ce0;
assign int_udpDestPort_address1 = ar_hs? raddr[2:2] : waddr[2:2];
assign int_udpDestPort_ce1      = ar_hs | (int_udpDestPort_write & WVALID);
assign int_udpDestPort_we1      = int_udpDestPort_write & w_hs;
assign int_udpDestPort_be1      = int_udpDestPort_we1 ? WSTRB : 'b0;
assign int_udpDestPort_d1       = WDATA;
// table_r
assign int_table_r_address0     = table_r_address0 >> 1;
assign int_table_r_ce0          = table_r_ce0;
assign int_table_r_address1     = ar_hs? raddr[8:2] : waddr[8:2];
assign int_table_r_ce1          = ar_hs | (int_table_r_write & WVALID);
assign int_table_r_we1          = int_table_r_write & w_hs;
assign int_table_r_be1          = int_table_r_we1 ? WSTRB : 'b0;
assign int_table_r_d1           = WDATA;
// int_udpDestPort_read
always @(posedge ACLK) begin
    if (ARESET)
        int_udpDestPort_read <= 1'b0;
    else if (ACLK_EN) begin
        if (ar_hs && raddr >= ADDR_UDPDESTPORT_BASE && raddr <= ADDR_UDPDESTPORT_HIGH)
            int_udpDestPort_read <= 1'b1;
        else
            int_udpDestPort_read <= 1'b0;
    end
end

// int_udpDestPort_write
always @(posedge ACLK) begin
    if (ARESET)
        int_udpDestPort_write <= 1'b0;
    else if (ACLK_EN) begin
        if (aw_hs && AWADDR[ADDR_BITS-1:0] >= ADDR_UDPDESTPORT_BASE && AWADDR[ADDR_BITS-1:0] <= ADDR_UDPDESTPORT_HIGH)
            int_udpDestPort_write <= 1'b1;
        else if (w_hs)
            int_udpDestPort_write <= 1'b0;
    end
end

// int_udpDestPort_shift0
always @(posedge ACLK) begin
    if (ARESET)
        int_udpDestPort_shift0 <= 1'b0;
    else if (ACLK_EN) begin
        if (udpDestPort_ce0)
            int_udpDestPort_shift0 <= udpDestPort_address0[0];
    end
end

// int_table_r_read
always @(posedge ACLK) begin
    if (ARESET)
        int_table_r_read <= 1'b0;
    else if (ACLK_EN) begin
        if (ar_hs && raddr >= ADDR_TABLE_R_BASE && raddr <= ADDR_TABLE_R_HIGH)
            int_table_r_read <= 1'b1;
        else
            int_table_r_read <= 1'b0;
    end
end

// int_table_r_write
always @(posedge ACLK) begin
    if (ARESET)
        int_table_r_write <= 1'b0;
    else if (ACLK_EN) begin
        if (aw_hs && AWADDR[ADDR_BITS-1:0] >= ADDR_TABLE_R_BASE && AWADDR[ADDR_BITS-1:0] <= ADDR_TABLE_R_HIGH)
            int_table_r_write <= 1'b1;
        else if (w_hs)
            int_table_r_write <= 1'b0;
    end
end

// int_table_r_shift0
always @(posedge ACLK) begin
    if (ARESET)
        int_table_r_shift0 <= 1'b0;
    else if (ACLK_EN) begin
        if (table_r_ce0)
            int_table_r_shift0 <= table_r_address0[0];
    end
end


endmodule


`timescale 1ns/1ps

module pkt_fwd_control_s_axi_ram
#(parameter
    MEM_STYLE = "auto",
    MEM_TYPE  = "S2P",
    BYTES  = 4,
    DEPTH  = 256,
    AWIDTH = log2(DEPTH)
) (
    input  wire               clk0,
    input  wire [AWIDTH-1:0]  address0,
    input  wire               ce0,
    input  wire [BYTES-1:0]   we0,
    input  wire [BYTES*8-1:0] d0,
    output reg  [BYTES*8-1:0] q0,
    input  wire               clk1,
    input  wire [AWIDTH-1:0]  address1,
    input  wire               ce1,
    input  wire [BYTES-1:0]   we1,
    input  wire [BYTES*8-1:0] d1,
    output reg  [BYTES*8-1:0] q1
);
//------------------------ Parameters -------------------
localparam
    BYTE_WIDTH = 8,
    PORT0 = (MEM_TYPE == "S2P") ? "WO" : ((MEM_TYPE == "2P") ? "RO" : "RW"),
    PORT1 = (MEM_TYPE == "S2P") ? "RO" : "RW";
//------------------------Local signal-------------------
(* ram_style = MEM_STYLE*)
reg  [BYTES*8-1:0] mem[0:DEPTH-1];
wire re0, re1;
//------------------------Task and function--------------
function integer log2;
    input integer x;
    integer n, m;
begin
    n = 1;
    m = 2;
    while (m < x) begin
        n = n + 1;
        m = m * 2;
    end
    log2 = n;
end
endfunction
//------------------------Body---------------------------
generate
    if (MEM_STYLE == "hls_ultra" && PORT0 == "RW") begin
        assign re0 = ce0 & ~|we0;
    end else begin
        assign re0 = ce0;
    end
endgenerate

generate
    if (MEM_STYLE == "hls_ultra" && PORT1 == "RW") begin
        assign re1 = ce1 & ~|we1;
    end else begin
        assign re1 = ce1;
    end
endgenerate

// read port 0
generate if (PORT0 != "WO") begin
    always @(posedge clk0) begin
        if (re0) q0 <= mem[address0];
    end
end
endgenerate

// read port 1
generate if (PORT1 != "WO") begin
    always @(posedge clk1) begin
        if (re1) q1 <= mem[address1];
    end
end
endgenerate

integer i;
// write port 0
generate if (PORT0 != "RO") begin
    always @(posedge clk0) begin
        if (ce0)
        for (i = 0; i < BYTES; i = i + 1)
            if (we0[i])
                mem[address0][i*BYTE_WIDTH +: BYTE_WIDTH] <= d0[i*BYTE_WIDTH +: BYTE_WIDTH];
    end
end
endgenerate

// write port 1
generate if (PORT1 != "RO") begin
    always @(posedge clk1) begin
        if (ce1)
        for (i = 0; i < BYTES; i = i + 1)
            if (we1[i])
                mem[address1][i*BYTE_WIDTH +: BYTE_WIDTH] <= d1[i*BYTE_WIDTH +: BYTE_WIDTH];
    end
end
endgenerate

endmodule

