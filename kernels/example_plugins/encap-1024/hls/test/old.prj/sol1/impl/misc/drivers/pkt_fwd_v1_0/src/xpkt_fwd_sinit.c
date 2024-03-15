// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2021.1 (64-bit)
// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// ==============================================================
#ifndef __linux__

#include "xstatus.h"
#include "xparameters.h"
#include "xpkt_fwd.h"

extern XPkt_fwd_Config XPkt_fwd_ConfigTable[];

XPkt_fwd_Config *XPkt_fwd_LookupConfig(u16 DeviceId) {
	XPkt_fwd_Config *ConfigPtr = NULL;

	int Index;

	for (Index = 0; Index < XPAR_XPKT_FWD_NUM_INSTANCES; Index++) {
		if (XPkt_fwd_ConfigTable[Index].DeviceId == DeviceId) {
			ConfigPtr = &XPkt_fwd_ConfigTable[Index];
			break;
		}
	}

	return ConfigPtr;
}

int XPkt_fwd_Initialize(XPkt_fwd *InstancePtr, u16 DeviceId) {
	XPkt_fwd_Config *ConfigPtr;

	Xil_AssertNonvoid(InstancePtr != NULL);

	ConfigPtr = XPkt_fwd_LookupConfig(DeviceId);
	if (ConfigPtr == NULL) {
		InstancePtr->IsReady = 0;
		return (XST_DEVICE_NOT_FOUND);
	}

	return XPkt_fwd_CfgInitialize(InstancePtr, ConfigPtr);
}

#endif

