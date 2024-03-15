// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2021.1 (64-bit)
// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// ==============================================================
/***************************** Include Files *********************************/
#include "xpkt_fwd.h"

/************************** Function Implementation *************************/
#ifndef __linux__
int XPkt_fwd_CfgInitialize(XPkt_fwd *InstancePtr, XPkt_fwd_Config *ConfigPtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(ConfigPtr != NULL);

    InstancePtr->Control_BaseAddress = ConfigPtr->Control_BaseAddress;
    InstancePtr->IsReady = XIL_COMPONENT_IS_READY;

    return XST_SUCCESS;
}
#endif

u32 XPkt_fwd_Get_latch_0(XPkt_fwd *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPkt_fwd_ReadReg(InstancePtr->Control_BaseAddress, XPKT_FWD_CONTROL_ADDR_LATCH_0_DATA);
    return Data;
}

u32 XPkt_fwd_Get_latch_0_vld(XPkt_fwd *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPkt_fwd_ReadReg(InstancePtr->Control_BaseAddress, XPKT_FWD_CONTROL_ADDR_LATCH_0_CTRL);
    return Data & 0x1;
}

u32 XPkt_fwd_Get_latch_1(XPkt_fwd *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPkt_fwd_ReadReg(InstancePtr->Control_BaseAddress, XPKT_FWD_CONTROL_ADDR_LATCH_1_DATA);
    return Data;
}

u32 XPkt_fwd_Get_latch_1_vld(XPkt_fwd *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPkt_fwd_ReadReg(InstancePtr->Control_BaseAddress, XPKT_FWD_CONTROL_ADDR_LATCH_1_CTRL);
    return Data & 0x1;
}

u32 XPkt_fwd_Get_latch_2(XPkt_fwd *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPkt_fwd_ReadReg(InstancePtr->Control_BaseAddress, XPKT_FWD_CONTROL_ADDR_LATCH_2_DATA);
    return Data;
}

u32 XPkt_fwd_Get_latch_2_vld(XPkt_fwd *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPkt_fwd_ReadReg(InstancePtr->Control_BaseAddress, XPKT_FWD_CONTROL_ADDR_LATCH_2_CTRL);
    return Data & 0x1;
}

u32 XPkt_fwd_Get_latch_3(XPkt_fwd *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPkt_fwd_ReadReg(InstancePtr->Control_BaseAddress, XPKT_FWD_CONTROL_ADDR_LATCH_3_DATA);
    return Data;
}

u32 XPkt_fwd_Get_latch_3_vld(XPkt_fwd *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPkt_fwd_ReadReg(InstancePtr->Control_BaseAddress, XPKT_FWD_CONTROL_ADDR_LATCH_3_CTRL);
    return Data & 0x1;
}

u32 XPkt_fwd_Get_latch_4(XPkt_fwd *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPkt_fwd_ReadReg(InstancePtr->Control_BaseAddress, XPKT_FWD_CONTROL_ADDR_LATCH_4_DATA);
    return Data;
}

u32 XPkt_fwd_Get_latch_4_vld(XPkt_fwd *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPkt_fwd_ReadReg(InstancePtr->Control_BaseAddress, XPKT_FWD_CONTROL_ADDR_LATCH_4_CTRL);
    return Data & 0x1;
}

u32 XPkt_fwd_Get_latch_5(XPkt_fwd *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPkt_fwd_ReadReg(InstancePtr->Control_BaseAddress, XPKT_FWD_CONTROL_ADDR_LATCH_5_DATA);
    return Data;
}

u32 XPkt_fwd_Get_latch_5_vld(XPkt_fwd *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPkt_fwd_ReadReg(InstancePtr->Control_BaseAddress, XPKT_FWD_CONTROL_ADDR_LATCH_5_CTRL);
    return Data & 0x1;
}

u32 XPkt_fwd_Get_latch_6(XPkt_fwd *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPkt_fwd_ReadReg(InstancePtr->Control_BaseAddress, XPKT_FWD_CONTROL_ADDR_LATCH_6_DATA);
    return Data;
}

u32 XPkt_fwd_Get_latch_6_vld(XPkt_fwd *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPkt_fwd_ReadReg(InstancePtr->Control_BaseAddress, XPKT_FWD_CONTROL_ADDR_LATCH_6_CTRL);
    return Data & 0x1;
}

u32 XPkt_fwd_Get_latch_7(XPkt_fwd *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPkt_fwd_ReadReg(InstancePtr->Control_BaseAddress, XPKT_FWD_CONTROL_ADDR_LATCH_7_DATA);
    return Data;
}

u32 XPkt_fwd_Get_latch_7_vld(XPkt_fwd *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPkt_fwd_ReadReg(InstancePtr->Control_BaseAddress, XPKT_FWD_CONTROL_ADDR_LATCH_7_CTRL);
    return Data & 0x1;
}

u32 XPkt_fwd_Get_latch_8(XPkt_fwd *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPkt_fwd_ReadReg(InstancePtr->Control_BaseAddress, XPKT_FWD_CONTROL_ADDR_LATCH_8_DATA);
    return Data;
}

u32 XPkt_fwd_Get_latch_8_vld(XPkt_fwd *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPkt_fwd_ReadReg(InstancePtr->Control_BaseAddress, XPKT_FWD_CONTROL_ADDR_LATCH_8_CTRL);
    return Data & 0x1;
}

u32 XPkt_fwd_Get_latch_9(XPkt_fwd *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPkt_fwd_ReadReg(InstancePtr->Control_BaseAddress, XPKT_FWD_CONTROL_ADDR_LATCH_9_DATA);
    return Data;
}

u32 XPkt_fwd_Get_latch_9_vld(XPkt_fwd *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPkt_fwd_ReadReg(InstancePtr->Control_BaseAddress, XPKT_FWD_CONTROL_ADDR_LATCH_9_CTRL);
    return Data & 0x1;
}

u32 XPkt_fwd_Get_latch_10(XPkt_fwd *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPkt_fwd_ReadReg(InstancePtr->Control_BaseAddress, XPKT_FWD_CONTROL_ADDR_LATCH_10_DATA);
    return Data;
}

u32 XPkt_fwd_Get_latch_10_vld(XPkt_fwd *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPkt_fwd_ReadReg(InstancePtr->Control_BaseAddress, XPKT_FWD_CONTROL_ADDR_LATCH_10_CTRL);
    return Data & 0x1;
}

u32 XPkt_fwd_Get_latch_11(XPkt_fwd *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPkt_fwd_ReadReg(InstancePtr->Control_BaseAddress, XPKT_FWD_CONTROL_ADDR_LATCH_11_DATA);
    return Data;
}

u32 XPkt_fwd_Get_latch_11_vld(XPkt_fwd *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPkt_fwd_ReadReg(InstancePtr->Control_BaseAddress, XPKT_FWD_CONTROL_ADDR_LATCH_11_CTRL);
    return Data & 0x1;
}

u32 XPkt_fwd_Get_latch_12(XPkt_fwd *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPkt_fwd_ReadReg(InstancePtr->Control_BaseAddress, XPKT_FWD_CONTROL_ADDR_LATCH_12_DATA);
    return Data;
}

u32 XPkt_fwd_Get_latch_12_vld(XPkt_fwd *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPkt_fwd_ReadReg(InstancePtr->Control_BaseAddress, XPKT_FWD_CONTROL_ADDR_LATCH_12_CTRL);
    return Data & 0x1;
}

u32 XPkt_fwd_Get_latch_13(XPkt_fwd *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPkt_fwd_ReadReg(InstancePtr->Control_BaseAddress, XPKT_FWD_CONTROL_ADDR_LATCH_13_DATA);
    return Data;
}

u32 XPkt_fwd_Get_latch_13_vld(XPkt_fwd *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPkt_fwd_ReadReg(InstancePtr->Control_BaseAddress, XPKT_FWD_CONTROL_ADDR_LATCH_13_CTRL);
    return Data & 0x1;
}

u32 XPkt_fwd_Get_latch_14(XPkt_fwd *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPkt_fwd_ReadReg(InstancePtr->Control_BaseAddress, XPKT_FWD_CONTROL_ADDR_LATCH_14_DATA);
    return Data;
}

u32 XPkt_fwd_Get_latch_14_vld(XPkt_fwd *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPkt_fwd_ReadReg(InstancePtr->Control_BaseAddress, XPKT_FWD_CONTROL_ADDR_LATCH_14_CTRL);
    return Data & 0x1;
}

u32 XPkt_fwd_Get_latch_15(XPkt_fwd *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPkt_fwd_ReadReg(InstancePtr->Control_BaseAddress, XPKT_FWD_CONTROL_ADDR_LATCH_15_DATA);
    return Data;
}

u32 XPkt_fwd_Get_latch_15_vld(XPkt_fwd *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPkt_fwd_ReadReg(InstancePtr->Control_BaseAddress, XPKT_FWD_CONTROL_ADDR_LATCH_15_CTRL);
    return Data & 0x1;
}

u32 XPkt_fwd_Get_udpDestPort_BaseAddress(XPkt_fwd *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Control_BaseAddress + XPKT_FWD_CONTROL_ADDR_UDPDESTPORT_BASE);
}

u32 XPkt_fwd_Get_udpDestPort_HighAddress(XPkt_fwd *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Control_BaseAddress + XPKT_FWD_CONTROL_ADDR_UDPDESTPORT_HIGH);
}

u32 XPkt_fwd_Get_udpDestPort_TotalBytes(XPkt_fwd *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (XPKT_FWD_CONTROL_ADDR_UDPDESTPORT_HIGH - XPKT_FWD_CONTROL_ADDR_UDPDESTPORT_BASE + 1);
}

u32 XPkt_fwd_Get_udpDestPort_BitWidth(XPkt_fwd *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XPKT_FWD_CONTROL_WIDTH_UDPDESTPORT;
}

u32 XPkt_fwd_Get_udpDestPort_Depth(XPkt_fwd *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XPKT_FWD_CONTROL_DEPTH_UDPDESTPORT;
}

u32 XPkt_fwd_Write_udpDestPort_Words(XPkt_fwd *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XPKT_FWD_CONTROL_ADDR_UDPDESTPORT_HIGH - XPKT_FWD_CONTROL_ADDR_UDPDESTPORT_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(int *)(InstancePtr->Control_BaseAddress + XPKT_FWD_CONTROL_ADDR_UDPDESTPORT_BASE + (offset + i)*4) = *(data + i);
    }
    return length;
}

u32 XPkt_fwd_Read_udpDestPort_Words(XPkt_fwd *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XPKT_FWD_CONTROL_ADDR_UDPDESTPORT_HIGH - XPKT_FWD_CONTROL_ADDR_UDPDESTPORT_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(int *)(InstancePtr->Control_BaseAddress + XPKT_FWD_CONTROL_ADDR_UDPDESTPORT_BASE + (offset + i)*4);
    }
    return length;
}

u32 XPkt_fwd_Write_udpDestPort_Bytes(XPkt_fwd *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XPKT_FWD_CONTROL_ADDR_UDPDESTPORT_HIGH - XPKT_FWD_CONTROL_ADDR_UDPDESTPORT_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(char *)(InstancePtr->Control_BaseAddress + XPKT_FWD_CONTROL_ADDR_UDPDESTPORT_BASE + offset + i) = *(data + i);
    }
    return length;
}

u32 XPkt_fwd_Read_udpDestPort_Bytes(XPkt_fwd *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XPKT_FWD_CONTROL_ADDR_UDPDESTPORT_HIGH - XPKT_FWD_CONTROL_ADDR_UDPDESTPORT_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(char *)(InstancePtr->Control_BaseAddress + XPKT_FWD_CONTROL_ADDR_UDPDESTPORT_BASE + offset + i);
    }
    return length;
}

u32 XPkt_fwd_Get_table_r_BaseAddress(XPkt_fwd *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Control_BaseAddress + XPKT_FWD_CONTROL_ADDR_TABLE_R_BASE);
}

u32 XPkt_fwd_Get_table_r_HighAddress(XPkt_fwd *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Control_BaseAddress + XPKT_FWD_CONTROL_ADDR_TABLE_R_HIGH);
}

u32 XPkt_fwd_Get_table_r_TotalBytes(XPkt_fwd *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (XPKT_FWD_CONTROL_ADDR_TABLE_R_HIGH - XPKT_FWD_CONTROL_ADDR_TABLE_R_BASE + 1);
}

u32 XPkt_fwd_Get_table_r_BitWidth(XPkt_fwd *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XPKT_FWD_CONTROL_WIDTH_TABLE_R;
}

u32 XPkt_fwd_Get_table_r_Depth(XPkt_fwd *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XPKT_FWD_CONTROL_DEPTH_TABLE_R;
}

u32 XPkt_fwd_Write_table_r_Words(XPkt_fwd *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XPKT_FWD_CONTROL_ADDR_TABLE_R_HIGH - XPKT_FWD_CONTROL_ADDR_TABLE_R_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(int *)(InstancePtr->Control_BaseAddress + XPKT_FWD_CONTROL_ADDR_TABLE_R_BASE + (offset + i)*4) = *(data + i);
    }
    return length;
}

u32 XPkt_fwd_Read_table_r_Words(XPkt_fwd *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XPKT_FWD_CONTROL_ADDR_TABLE_R_HIGH - XPKT_FWD_CONTROL_ADDR_TABLE_R_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(int *)(InstancePtr->Control_BaseAddress + XPKT_FWD_CONTROL_ADDR_TABLE_R_BASE + (offset + i)*4);
    }
    return length;
}

u32 XPkt_fwd_Write_table_r_Bytes(XPkt_fwd *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XPKT_FWD_CONTROL_ADDR_TABLE_R_HIGH - XPKT_FWD_CONTROL_ADDR_TABLE_R_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(char *)(InstancePtr->Control_BaseAddress + XPKT_FWD_CONTROL_ADDR_TABLE_R_BASE + offset + i) = *(data + i);
    }
    return length;
}

u32 XPkt_fwd_Read_table_r_Bytes(XPkt_fwd *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XPKT_FWD_CONTROL_ADDR_TABLE_R_HIGH - XPKT_FWD_CONTROL_ADDR_TABLE_R_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(char *)(InstancePtr->Control_BaseAddress + XPKT_FWD_CONTROL_ADDR_TABLE_R_BASE + offset + i);
    }
    return length;
}

