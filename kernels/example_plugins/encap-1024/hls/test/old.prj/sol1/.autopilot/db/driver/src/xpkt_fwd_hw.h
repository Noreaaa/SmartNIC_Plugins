// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2021.1 (64-bit)
// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// ==============================================================
// control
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

#define XPKT_FWD_CONTROL_ADDR_LATCH_0_DATA     0x018
#define XPKT_FWD_CONTROL_BITS_LATCH_0_DATA     32
#define XPKT_FWD_CONTROL_ADDR_LATCH_0_CTRL     0x01c
#define XPKT_FWD_CONTROL_ADDR_LATCH_1_DATA     0x028
#define XPKT_FWD_CONTROL_BITS_LATCH_1_DATA     32
#define XPKT_FWD_CONTROL_ADDR_LATCH_1_CTRL     0x02c
#define XPKT_FWD_CONTROL_ADDR_LATCH_2_DATA     0x038
#define XPKT_FWD_CONTROL_BITS_LATCH_2_DATA     32
#define XPKT_FWD_CONTROL_ADDR_LATCH_2_CTRL     0x03c
#define XPKT_FWD_CONTROL_ADDR_LATCH_3_DATA     0x048
#define XPKT_FWD_CONTROL_BITS_LATCH_3_DATA     32
#define XPKT_FWD_CONTROL_ADDR_LATCH_3_CTRL     0x04c
#define XPKT_FWD_CONTROL_ADDR_LATCH_4_DATA     0x058
#define XPKT_FWD_CONTROL_BITS_LATCH_4_DATA     32
#define XPKT_FWD_CONTROL_ADDR_LATCH_4_CTRL     0x05c
#define XPKT_FWD_CONTROL_ADDR_LATCH_5_DATA     0x068
#define XPKT_FWD_CONTROL_BITS_LATCH_5_DATA     32
#define XPKT_FWD_CONTROL_ADDR_LATCH_5_CTRL     0x06c
#define XPKT_FWD_CONTROL_ADDR_LATCH_6_DATA     0x078
#define XPKT_FWD_CONTROL_BITS_LATCH_6_DATA     32
#define XPKT_FWD_CONTROL_ADDR_LATCH_6_CTRL     0x07c
#define XPKT_FWD_CONTROL_ADDR_LATCH_7_DATA     0x088
#define XPKT_FWD_CONTROL_BITS_LATCH_7_DATA     32
#define XPKT_FWD_CONTROL_ADDR_LATCH_7_CTRL     0x08c
#define XPKT_FWD_CONTROL_ADDR_LATCH_8_DATA     0x098
#define XPKT_FWD_CONTROL_BITS_LATCH_8_DATA     32
#define XPKT_FWD_CONTROL_ADDR_LATCH_8_CTRL     0x09c
#define XPKT_FWD_CONTROL_ADDR_LATCH_9_DATA     0x0a8
#define XPKT_FWD_CONTROL_BITS_LATCH_9_DATA     32
#define XPKT_FWD_CONTROL_ADDR_LATCH_9_CTRL     0x0ac
#define XPKT_FWD_CONTROL_ADDR_LATCH_10_DATA    0x0b8
#define XPKT_FWD_CONTROL_BITS_LATCH_10_DATA    32
#define XPKT_FWD_CONTROL_ADDR_LATCH_10_CTRL    0x0bc
#define XPKT_FWD_CONTROL_ADDR_LATCH_11_DATA    0x0c8
#define XPKT_FWD_CONTROL_BITS_LATCH_11_DATA    32
#define XPKT_FWD_CONTROL_ADDR_LATCH_11_CTRL    0x0cc
#define XPKT_FWD_CONTROL_ADDR_LATCH_12_DATA    0x0d8
#define XPKT_FWD_CONTROL_BITS_LATCH_12_DATA    32
#define XPKT_FWD_CONTROL_ADDR_LATCH_12_CTRL    0x0dc
#define XPKT_FWD_CONTROL_ADDR_LATCH_13_DATA    0x0e8
#define XPKT_FWD_CONTROL_BITS_LATCH_13_DATA    32
#define XPKT_FWD_CONTROL_ADDR_LATCH_13_CTRL    0x0ec
#define XPKT_FWD_CONTROL_ADDR_LATCH_14_DATA    0x0f8
#define XPKT_FWD_CONTROL_BITS_LATCH_14_DATA    32
#define XPKT_FWD_CONTROL_ADDR_LATCH_14_CTRL    0x0fc
#define XPKT_FWD_CONTROL_ADDR_LATCH_15_DATA    0x108
#define XPKT_FWD_CONTROL_BITS_LATCH_15_DATA    32
#define XPKT_FWD_CONTROL_ADDR_LATCH_15_CTRL    0x10c
#define XPKT_FWD_CONTROL_ADDR_UDPDESTPORT_BASE 0x010
#define XPKT_FWD_CONTROL_ADDR_UDPDESTPORT_HIGH 0x017
#define XPKT_FWD_CONTROL_WIDTH_UDPDESTPORT     16
#define XPKT_FWD_CONTROL_DEPTH_UDPDESTPORT     4
#define XPKT_FWD_CONTROL_ADDR_TABLE_R_BASE     0x200
#define XPKT_FWD_CONTROL_ADDR_TABLE_R_HIGH     0x3ff
#define XPKT_FWD_CONTROL_WIDTH_TABLE_R         16
#define XPKT_FWD_CONTROL_DEPTH_TABLE_R         256

