// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2021.1 (64-bit)
// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// ==============================================================

extern "C" void AESL_WRAP_pkt_fwd (
volatile void* table,
volatile void* udpDestPort,
volatile void* latch_0,
volatile void* latch_1,
volatile void* latch_2,
volatile void* latch_3,
volatile void* latch_4,
volatile void* latch_5,
volatile void* latch_6,
volatile void* latch_7,
volatile void* latch_8,
volatile void* latch_9,
volatile void* latch_10,
volatile void* latch_11,
volatile void* latch_12,
volatile void* latch_13,
volatile void* latch_14,
volatile void* latch_15,
hls::stream<struct ap_axis<32, 0, 0, 0 > > (&inStrm),
hls::stream<struct ap_axis<32, 0, 0, 0 > > (&outStrm));
