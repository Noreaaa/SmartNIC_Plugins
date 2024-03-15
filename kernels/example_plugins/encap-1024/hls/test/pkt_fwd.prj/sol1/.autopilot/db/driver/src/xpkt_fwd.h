// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2021.1 (64-bit)
// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// ==============================================================
#ifndef XPKT_FWD_H
#define XPKT_FWD_H

#ifdef __cplusplus
extern "C" {
#endif

/***************************** Include Files *********************************/
#ifndef __linux__
#include "xil_types.h"
#include "xil_assert.h"
#include "xstatus.h"
#include "xil_io.h"
#else
#include <stdint.h>
#include <assert.h>
#include <dirent.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <unistd.h>
#include <stddef.h>
#endif
#include "xpkt_fwd_hw.h"

/**************************** Type Definitions ******************************/
#ifdef __linux__
typedef uint8_t u8;
typedef uint16_t u16;
typedef uint32_t u32;
typedef uint64_t u64;
#else
typedef struct {
    u16 DeviceId;
    u32 Control_BaseAddress;
} XPkt_fwd_Config;
#endif

typedef struct {
    u64 Control_BaseAddress;
    u32 IsReady;
} XPkt_fwd;

typedef u32 word_type;

/***************** Macros (Inline Functions) Definitions *********************/
#ifndef __linux__
#define XPkt_fwd_WriteReg(BaseAddress, RegOffset, Data) \
    Xil_Out32((BaseAddress) + (RegOffset), (u32)(Data))
#define XPkt_fwd_ReadReg(BaseAddress, RegOffset) \
    Xil_In32((BaseAddress) + (RegOffset))
#else
#define XPkt_fwd_WriteReg(BaseAddress, RegOffset, Data) \
    *(volatile u32*)((BaseAddress) + (RegOffset)) = (u32)(Data)
#define XPkt_fwd_ReadReg(BaseAddress, RegOffset) \
    *(volatile u32*)((BaseAddress) + (RegOffset))

#define Xil_AssertVoid(expr)    assert(expr)
#define Xil_AssertNonvoid(expr) assert(expr)

#define XST_SUCCESS             0
#define XST_DEVICE_NOT_FOUND    2
#define XST_OPEN_DEVICE_FAILED  3
#define XIL_COMPONENT_IS_READY  1
#endif

/************************** Function Prototypes *****************************/
#ifndef __linux__
int XPkt_fwd_Initialize(XPkt_fwd *InstancePtr, u16 DeviceId);
XPkt_fwd_Config* XPkt_fwd_LookupConfig(u16 DeviceId);
int XPkt_fwd_CfgInitialize(XPkt_fwd *InstancePtr, XPkt_fwd_Config *ConfigPtr);
#else
int XPkt_fwd_Initialize(XPkt_fwd *InstancePtr, const char* InstanceName);
int XPkt_fwd_Release(XPkt_fwd *InstancePtr);
#endif


u32 XPkt_fwd_Get_latch_0(XPkt_fwd *InstancePtr);
u32 XPkt_fwd_Get_latch_0_vld(XPkt_fwd *InstancePtr);
u32 XPkt_fwd_Get_latch_1(XPkt_fwd *InstancePtr);
u32 XPkt_fwd_Get_latch_1_vld(XPkt_fwd *InstancePtr);
u32 XPkt_fwd_Get_latch_2(XPkt_fwd *InstancePtr);
u32 XPkt_fwd_Get_latch_2_vld(XPkt_fwd *InstancePtr);
u32 XPkt_fwd_Get_latch_3(XPkt_fwd *InstancePtr);
u32 XPkt_fwd_Get_latch_3_vld(XPkt_fwd *InstancePtr);
u32 XPkt_fwd_Get_latch_4(XPkt_fwd *InstancePtr);
u32 XPkt_fwd_Get_latch_4_vld(XPkt_fwd *InstancePtr);
u32 XPkt_fwd_Get_latch_5(XPkt_fwd *InstancePtr);
u32 XPkt_fwd_Get_latch_5_vld(XPkt_fwd *InstancePtr);
u32 XPkt_fwd_Get_latch_6(XPkt_fwd *InstancePtr);
u32 XPkt_fwd_Get_latch_6_vld(XPkt_fwd *InstancePtr);
u32 XPkt_fwd_Get_latch_7(XPkt_fwd *InstancePtr);
u32 XPkt_fwd_Get_latch_7_vld(XPkt_fwd *InstancePtr);
u32 XPkt_fwd_Get_latch_8(XPkt_fwd *InstancePtr);
u32 XPkt_fwd_Get_latch_8_vld(XPkt_fwd *InstancePtr);
u32 XPkt_fwd_Get_latch_9(XPkt_fwd *InstancePtr);
u32 XPkt_fwd_Get_latch_9_vld(XPkt_fwd *InstancePtr);
u32 XPkt_fwd_Get_latch_10(XPkt_fwd *InstancePtr);
u32 XPkt_fwd_Get_latch_10_vld(XPkt_fwd *InstancePtr);
u32 XPkt_fwd_Get_latch_11(XPkt_fwd *InstancePtr);
u32 XPkt_fwd_Get_latch_11_vld(XPkt_fwd *InstancePtr);
u32 XPkt_fwd_Get_latch_12(XPkt_fwd *InstancePtr);
u32 XPkt_fwd_Get_latch_12_vld(XPkt_fwd *InstancePtr);
u32 XPkt_fwd_Get_latch_13(XPkt_fwd *InstancePtr);
u32 XPkt_fwd_Get_latch_13_vld(XPkt_fwd *InstancePtr);
u32 XPkt_fwd_Get_latch_14(XPkt_fwd *InstancePtr);
u32 XPkt_fwd_Get_latch_14_vld(XPkt_fwd *InstancePtr);
u32 XPkt_fwd_Get_latch_15(XPkt_fwd *InstancePtr);
u32 XPkt_fwd_Get_latch_15_vld(XPkt_fwd *InstancePtr);
u32 XPkt_fwd_Get_udpDestPort_BaseAddress(XPkt_fwd *InstancePtr);
u32 XPkt_fwd_Get_udpDestPort_HighAddress(XPkt_fwd *InstancePtr);
u32 XPkt_fwd_Get_udpDestPort_TotalBytes(XPkt_fwd *InstancePtr);
u32 XPkt_fwd_Get_udpDestPort_BitWidth(XPkt_fwd *InstancePtr);
u32 XPkt_fwd_Get_udpDestPort_Depth(XPkt_fwd *InstancePtr);
u32 XPkt_fwd_Write_udpDestPort_Words(XPkt_fwd *InstancePtr, int offset, word_type *data, int length);
u32 XPkt_fwd_Read_udpDestPort_Words(XPkt_fwd *InstancePtr, int offset, word_type *data, int length);
u32 XPkt_fwd_Write_udpDestPort_Bytes(XPkt_fwd *InstancePtr, int offset, char *data, int length);
u32 XPkt_fwd_Read_udpDestPort_Bytes(XPkt_fwd *InstancePtr, int offset, char *data, int length);
u32 XPkt_fwd_Get_table_r_BaseAddress(XPkt_fwd *InstancePtr);
u32 XPkt_fwd_Get_table_r_HighAddress(XPkt_fwd *InstancePtr);
u32 XPkt_fwd_Get_table_r_TotalBytes(XPkt_fwd *InstancePtr);
u32 XPkt_fwd_Get_table_r_BitWidth(XPkt_fwd *InstancePtr);
u32 XPkt_fwd_Get_table_r_Depth(XPkt_fwd *InstancePtr);
u32 XPkt_fwd_Write_table_r_Words(XPkt_fwd *InstancePtr, int offset, word_type *data, int length);
u32 XPkt_fwd_Read_table_r_Words(XPkt_fwd *InstancePtr, int offset, word_type *data, int length);
u32 XPkt_fwd_Write_table_r_Bytes(XPkt_fwd *InstancePtr, int offset, char *data, int length);
u32 XPkt_fwd_Read_table_r_Bytes(XPkt_fwd *InstancePtr, int offset, char *data, int length);

#ifdef __cplusplus
}
#endif

#endif
