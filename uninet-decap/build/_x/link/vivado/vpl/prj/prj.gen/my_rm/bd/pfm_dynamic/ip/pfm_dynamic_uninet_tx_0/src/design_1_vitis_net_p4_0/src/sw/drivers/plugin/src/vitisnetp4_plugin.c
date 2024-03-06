/*
-- (c) Copyright 2018 Xilinx, Inc. All rights reserved.
--
-- This file contains confidential and proprietary information
-- of Xilinx, Inc. and is protected under U.S. and
-- international copyright and other intellectual property
-- laws.
--
-- DISCLAIMER
-- This disclaimer is not a license and does not grant any
-- rights to the materials distributed herewith. Except as
-- otherwise provided in a valid license issued to you by
-- Xilinx, and to the maximum extent permitted by applicable
-- law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
-- WITH ALL FAULTS, AND XILINX HEREBY DISCLAIMS ALL WARRANTIES
-- AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
-- BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
-- INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
-- (2) Xilinx shall not be liable (whether in contract or tort,
-- including negligence, or under any other theory of
-- liability) for any loss or damage of any kind or nature
-- related to, arising under or in connection with these
-- materials, including for any direct, or any indirect,
-- special, incidental, or consequential loss or damage
-- (including loss of data, profits, goodwill, or any type of
-- loss or damage suffered as a result of any action brought
-- by a third party) even if such damage or loss was
-- reasonably foreseeable or Xilinx had been advised of the
-- possibility of the same.
--
-- CRITICAL APPLICATIONS
-- Xilinx products are not designed or intended to be fail-
-- safe, or for use in any application requiring fail-safe
-- performance, such as life-support or safety devices or
-- systems, Class III medical devices, nuclear facilities,
-- applications related to the deployment of airbags, or any
-- other applications that could lead to death, personal
-- injury, or severe property or environmental damage
-- (individually and collectively, "Critical
-- Applications"). Customer assumes the sole risk and
-- liability of any use of Xilinx products in Critical
-- Applications, subject only to applicable laws and
-- regulations governing limitations on product liability.
--
-- THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
-- PART OF THIS FILE AT ALL TIMES.
--------------------------------------------------------------------------------
--
-- Vendor         : Xilinx
-- Revision       : $Revision: #1 $
-- Date           : $DateTime: 2021/03/23 10:58:14 $
-- Last Author    : $Author: jaimeh $
--
--------------------------------------------------------------------------------
-- Description : Implementation of plugin
--
*/
/****************************************************************************************************************************************************/
/* SECTION: Header includes */
/****************************************************************************************************************************************************/
#include <string.h>
#include <stdbool.h>
#include <string.h>
#include <stdarg.h>
#include <alloca.h>
#include "vitisnetp4_plugin.h"
#include "tiny_cam.h"
#include "plugin_priv.h"

/****************************************************************************************************************************************************/
/* SECTION: Constants/macros */
/****************************************************************************************************************************************************/
/*
* See XN-200372-PS-E-Plugin specification for configuration data in a continuous byte format.
* Internal only
*/
typedef struct XilVitisNetP4PluginConfig
{
    uint32_t ConfigVersion;
    uint64_t Flags;
    uint8_t  mode;
    uint32_t NumEntries;
    uint8_t  NumMasks;
    uint16_t KeySizeBits;
    uint16_t ResponseSizeBits;
    uint8_t  Endian;
    uint8_t  MemType;
    uint8_t  OptimizationType;
    uint8_t  PrioritySizeBits;
    uint32_t RamSizeKbytes;
    uint32_t RamFrequencyHz;
    uint32_t LookupFrequencyHz;
    uint32_t LookupsPerSec;
    uint16_t FormatStringLength;
    uint32_t TotalSize;
    char* FormatStrPtr;
}XilVitisNetP4PluginConfig;

/****************************************************************************************************************************************************/
/* SECTION: Type defintions */
/****************************************************************************************************************************************************/
struct XilVitisNetP4PluginCamPrivateCtx 
{
    uint32_t ConfigVersion;
    uint64_t Flags;
    uint32_t KeySizeBits;
    uint32_t KeySizeInBytes;
    XilVitisNetP4CamDriverUnion CamDriver;
    /* Pointers to the CAM driver context - only one is valid, all others are NULL */
    XilVitisNetP4DcamCtx* DcamCtxPtr;
    XilVitisNetP4BcamCtx* BcamCtxPtr;
    XilVitisNetP4TcamCtx* TcamCtxPtr;
    XilVitisNetP4StcamCtx* StcamCtxPtr;
    XilVitisNetP4TinyTcamCtx* TinyTcamCtxPtr;
    XilVitisNetP4TinyBcamCtx* TinyBcamCtxPtr;
    XilVitisNetP4CamType Mode; /* Mode used to determine which driver pointer to select */
    XilVitisNetP4Endian Endian;
};

/****************************************************************************************************************************************************/
/* SECTION: Local function declarations */
/****************************************************************************************************************************************************/
static XilVitisNetP4ReturnType PluginPrivInit(XilVitisNetP4PluginCamCtx* CtxPtr, const XilVitisNetP4EnvIf* EnvIfPtr, const uintptr_t BaseAddr, const void* ConfigDataPtr, size_t ConfigSizeBytes);
static XilVitisNetP4ReturnType PluginPrivGetConfigData(XilVitisNetP4PluginCamPrivateCtx* CtxPtr, XilVitisNetP4CamConfig* CamConfigPtr, const void* ConfigDataPtr, size_t ConfigSizeBytes);
static XilVitisNetP4ReturnType PluginPrivCreateCamDrv(XilVitisNetP4PluginCamPrivateCtx* CtxPtr, XilVitisNetP4CamConfig* CamConfigPtr, const XilVitisNetP4EnvIf* EnvIfPtr);
static XilVitisNetP4ReturnType PluginPrivGetHeapSize(XilVitisNetP4PluginCamPrivateCtx* PrivateCtxPtr, XilVitisNetP4CamConfig* CamConfigPtr, XilVitisNetP4EnvIf* EnvIfPtr, uint64_t* HeapSizePtr);
static XilVitisNetP4ReturnType PluginPrivDestroyCamDrv(XilVitisNetP4PluginCamPrivateCtx* PrivateCtxPtr);
static XilVitisNetP4ReturnType PluginPrivGetIoRegSize(const void* ConfigDataPtr, size_t ConfigSizeBytes, uint64_t* IoRangePtr);
static void PluginPrivGetBaseAddr(XilVitisNetP4CamConfig* CamConfigPtr, const uintptr_t BaseAddr);
static XilVitisNetP4ReturnType PluginPrivGetCamPropertiesData(const void* ConfigDataPtr, size_t ConfigSizeBytes, XilVitisNetP4PluginCamProperties* CamPropertiesPtr);
static XilVitisNetP4ReturnType PluginPrivGetMaxAllocBytesData(const void* ConfigDataPtr, size_t ConfigSizeBytes, uint64_t* MaxNumBytesAllocatedPtr);
//static XilVitisNetP4ReturnType PluginPrivValidateAddress(XilVitisNetP4PluginConfig* CfgPtr);
static XilVitisNetP4ReturnType PluginPrivValidateFlags(XilVitisNetP4PluginConfig* CfgPtr);
static XilVitisNetP4ReturnType PluginPrivValidiateKeySizeInBits(XilVitisNetP4PluginConfig* CtxPtr, XilVitisNetP4CamConfig* CamConfigPtr);
static XilVitisNetP4ReturnType PluginPrivParseConfigDataAndValidate(XilVitisNetP4CamConfig* CamConfigPtr, const uint8_t** DataPtr, XilVitisNetP4PluginConfig* CfgPtr, size_t ConfigSizeBytes);
static XilVitisNetP4ReturnType PluginPrivGetKeySizeAndValidate(XilVitisNetP4CamConfig* CamConfigPtr, XilVitisNetP4PluginConfig* CfgPtr);
static XilVitisNetP4ReturnType PluginPrivParseFormatString(const uint8_t** DataPtr, XilVitisNetP4PluginConfig* CfgPtr, size_t ConfigSizeBytes);
static XilVitisNetP4ReturnType PluginPrivParseConfigData(const uint8_t** DataPtr, XilVitisNetP4PluginConfig* CfgPtr, size_t ConfigSizeBytes);
static XilVitisNetP4ReturnType PluginPrivParseData(const uint8_t** DataPtr, XilVitisNetP4PluginConfig* CfgPtr);
static XilVitisNetP4ReturnType PluginPrivGetNextUint8Element(const uint8_t** DataPtr, XilVitisNetP4PluginConfig* CfgPtr, uint8_t* ElementPtr);
static XilVitisNetP4ReturnType PluginPrivGetNextUint16Element(const uint8_t** DataPtr, XilVitisNetP4PluginConfig* CfgPtr, uint16_t* ElementPtr);
static XilVitisNetP4ReturnType PluginPrivGetNextUint32Element(const uint8_t** DataPtr, XilVitisNetP4PluginConfig* CfgPtr, uint32_t* ElementPtr);
static XilVitisNetP4ReturnType PluginPrivGetNextUint64Element(const uint8_t** DataPtr, XilVitisNetP4PluginConfig* CfgPtr, uint64_t* ElementPtr);
static XilVitisNetP4ReturnType PluginPrivValidateConfigData(XilVitisNetP4CamConfig* CamConfigPtr, XilVitisNetP4PluginConfig* CfgPtr, size_t ConfigSizeBytes);
static XilVitisNetP4ReturnType PluginPrivValidateSize(XilVitisNetP4PluginConfig* CfgPtr, size_t ConfigSizeBytes);
static XilVitisNetP4ReturnType PluginPrivValidateVersion(XilVitisNetP4PluginConfig* CfgPtr);
static XilVitisNetP4ReturnType PluginPrivValidateMode(XilVitisNetP4PluginConfig* CfgPtr);
static int PluginPrivConvertErrCode(XilVitisNetP4ReturnType ErrCode);
static uint32_t PluginPrivCnrtBitsToBytes(uint32_t* BitSizePtr);
static void PluginPrivMovePtrToNextElement(const uint8_t** DataPtr, XilVitisNetP4PluginConfig* CfgPtr, uint32_t NumBytesToMove);
static XilVitisNetP4ReturnType PluginPrivGetUint8FromSrc(const uint8_t* SrcPtr, uint8_t* DstPtr);
static XilVitisNetP4ReturnType PluginPrivGetUint16FromBigEndianSrc(const uint8_t* SrcPtr, uint16_t* DstPtr);
static XilVitisNetP4ReturnType PluginPrivGetUint32FromBigEndianSrc(const uint8_t* SrcPtr, uint32_t* DstPtr);
static XilVitisNetP4ReturnType PluginPrivGetUint16FromLittleEndianSrc(const uint8_t* SrcPtr, uint32_t* DstPtr);
static XilVitisNetP4ReturnType PluginPrivGetUint64FromBigEndianSrc(const uint8_t* SrcPtr, uint64_t* DstPtr);
static XilVitisNetP4ReturnType PluginPrivDcamGetKey(XilVitisNetP4PluginCamCtx* CtxPtr, uint8_t* KeyPtr, uint32_t* DcamKeyValPtr);
static XilVitisNetP4ReturnType PluginPrivInsert(XilVitisNetP4PluginCamCtx* CtxPtr, const void* KeyPtr, const void* MaskPtr, unsigned Priority, const void* ResponsePtr);
static XilVitisNetP4ReturnType PluginPrivUpdate(XilVitisNetP4PluginCamCtx* CtxPtr, const void* KeyPtr, const void* MaskPtr, const void* ResponsePtr);
static XilVitisNetP4ReturnType PluginPrivDelete(XilVitisNetP4PluginCamCtx* CtxPtr, const void* KeyPtr, const void* MaskPtr);
static XilVitisNetP4ReturnType PluginPrivLookup(XilVitisNetP4PluginCamCtx* CtxPtr, const void* KeyPtr, void* ResponsePtr);
static XilVitisNetP4ReturnType PluginPrivGetByKey(XilVitisNetP4PluginCamCtx* CtxPtr, const void* KeyPtr, const void* MaskPtr, unsigned* PriorityPtr, void* ResponsePtr);
static XilVitisNetP4ReturnType PluginPrivReset(XilVitisNetP4PluginCamCtx* CtxPtr);
static XilVitisNetP4ReturnType PluginPrivGetCamOperationArgs(XilVitisNetP4PluginConfig* CfgPtr, XilVitisNetP4PluginCamProperties* CamPropertiesPtr);

/****************************************************************************************************************************************************/
/* SECTION: Global function definitions  */
/****************************************************************************************************************************************************/
int XilVitisNetP4PluginCamInit(XilVitisNetP4PluginCamCtx* CtxPtr, const XilVitisNetP4EnvIf* EnvIfPtr, const uintptr_t BaseAddr ,const void* ConfigDataPtr, size_t ConfigSizeBytes)
{
    int Result = 0;
    XilVitisNetP4ReturnType Ret = XIL_VITIS_NET_P4_SUCCESS;

    if ((CtxPtr == NULL) || (EnvIfPtr == NULL) || (ConfigDataPtr == NULL))
    {
        Ret = XIL_VITIS_NET_P4_CAM_ERR_NULL_POINTER; 
        goto convert_err_code;
    }

    if (ConfigSizeBytes < VITISNETP4_PLUGIN_MIN_SIZE)
    {
        Ret= XIL_VITIS_NET_P4_REGISTER_ERR_INVALID_DATA_SIZE;
        goto convert_err_code;
    }

    Ret = PluginPrivInit(CtxPtr, EnvIfPtr, BaseAddr, ConfigDataPtr, ConfigSizeBytes);

convert_err_code:
    Result = PluginPrivConvertErrCode(Ret);

    return Result;
}


int XilVitisNetP4PluginCamExit(XilVitisNetP4PluginCamCtx* CtxPtr)
{
    int Result = 0;
    XilVitisNetP4ReturnType Ret = XIL_VITIS_NET_P4_SUCCESS;

    if (CtxPtr == NULL)
    {
        Ret = XIL_VITIS_NET_P4_CAM_ERR_NULL_POINTER;
        goto convert_err_code;
    }

    if (CtxPtr->PrivateCtxPtr == NULL)
    {
        Ret = XIL_VITIS_NET_P4_CAM_ERR_NULL_POINTER;
        goto convert_err_code;
    }

    Ret = PluginPrivDestroyCamDrv(CtxPtr->PrivateCtxPtr);

    if (Ret == XIL_VITIS_NET_P4_SUCCESS)
    {
        free(CtxPtr->PrivateCtxPtr);
        CtxPtr->PrivateCtxPtr = NULL;
    }

convert_err_code:
    Result = PluginPrivConvertErrCode(Ret);
    
    return Result;
}


int XilVitisNetP4PluginCamInsert(XilVitisNetP4PluginCamCtx* CtxPtr,
                            const void*           KeyPtr,
                            const void*           MaskPtr,
                            unsigned              Priority,
                            const void*           ResponsePtr)
{
    int Result = 0;
    XilVitisNetP4ReturnType Ret = XIL_VITIS_NET_P4_SUCCESS;

    if ((CtxPtr == NULL) || (KeyPtr == NULL) ||(ResponsePtr==NULL))
    {
        Ret = XIL_VITIS_NET_P4_CAM_ERR_NULL_POINTER;
        goto convert_err_code;
    }

    if ((CtxPtr->PrivateCtxPtr->Mode == XIL_VITIS_NET_P4_CAM_BCAM) ||
        (CtxPtr->PrivateCtxPtr->Mode == XIL_VITIS_NET_P4_CAM_DCAM) ||
        (CtxPtr->PrivateCtxPtr->Mode == XIL_VITIS_NET_P4_CAM_TINY_BCAM))
    {
        if (MaskPtr != NULL)
        {
            Ret = XIL_VITIS_NET_P4_INTERRUPT_ERR_INVALID_ELEMENT_ID; 
            goto convert_err_code;
        }
    }
    else
    {
        if (MaskPtr == NULL)
        {
            Ret = XIL_VITIS_NET_P4_CAM_ERR_NULL_POINTER;
            goto convert_err_code;
        }
    }

    Ret = PluginPrivInsert(CtxPtr, KeyPtr, MaskPtr, Priority, ResponsePtr);

convert_err_code:
    Result = PluginPrivConvertErrCode(Ret);
    return Result;
}


int XilVitisNetP4PluginCamUpdate(XilVitisNetP4PluginCamCtx* CtxPtr,
                            const void* KeyPtr,
                            const void* MaskPtr,
                            const void* ResponsePtr)
{
    int Result = 0;
    XilVitisNetP4ReturnType Ret = XIL_VITIS_NET_P4_SUCCESS;

    if ((CtxPtr == NULL) || (KeyPtr == NULL) || (ResponsePtr == NULL))
    {
        Ret = XIL_VITIS_NET_P4_CAM_ERR_NULL_POINTER;
        goto convert_err_code;
    }

    if ((CtxPtr->PrivateCtxPtr->Mode == XIL_VITIS_NET_P4_CAM_BCAM) ||
        (CtxPtr->PrivateCtxPtr->Mode == XIL_VITIS_NET_P4_CAM_DCAM) ||
        (CtxPtr->PrivateCtxPtr->Mode == XIL_VITIS_NET_P4_CAM_TINY_BCAM))
    {
        if (MaskPtr != NULL)
        {
            Ret = XIL_VITIS_NET_P4_INTERRUPT_ERR_INVALID_ELEMENT_ID;
            goto convert_err_code;
        }
    }
    else
    {
        if (MaskPtr == NULL)
        {
            Ret = XIL_VITIS_NET_P4_CAM_ERR_NULL_POINTER;
            goto convert_err_code;
        }
    }

    Ret = PluginPrivUpdate(CtxPtr, KeyPtr, MaskPtr, ResponsePtr);

convert_err_code:
    Result = PluginPrivConvertErrCode(Ret);
    return Result;
}

int XilVitisNetP4PluginCamDelete(XilVitisNetP4PluginCamCtx* CtxPtr, const void* KeyPtr, const void* MaskPtr)
{
    int Result = 0;
    XilVitisNetP4ReturnType Ret = XIL_VITIS_NET_P4_SUCCESS;

    if ((CtxPtr == NULL) || (KeyPtr == NULL))
    {
        Ret = XIL_VITIS_NET_P4_CAM_ERR_NULL_POINTER;
        goto convert_err_code;
    }

    if ((CtxPtr->PrivateCtxPtr->Mode == XIL_VITIS_NET_P4_CAM_BCAM) ||
        (CtxPtr->PrivateCtxPtr->Mode == XIL_VITIS_NET_P4_CAM_DCAM) ||
        (CtxPtr->PrivateCtxPtr->Mode == XIL_VITIS_NET_P4_CAM_TINY_BCAM))
    {
        if (MaskPtr != NULL)
        {
            Ret = XIL_VITIS_NET_P4_INTERRUPT_ERR_INVALID_ELEMENT_ID; 
            goto convert_err_code;
        }
    }
    else
    {
        if (MaskPtr == NULL)
        {
            Ret = XIL_VITIS_NET_P4_CAM_ERR_NULL_POINTER;
            goto convert_err_code;
        }
    }

    Ret = PluginPrivDelete(CtxPtr, KeyPtr, MaskPtr);

convert_err_code:
    Result = PluginPrivConvertErrCode(Ret);
    return Result;
}



int XilVitisNetP4PluginCamLookup(XilVitisNetP4PluginCamCtx* CtxPtr, const void* KeyPtr, void* ResponsePtr)
{
    int Result = 0;
    XilVitisNetP4ReturnType Ret = XIL_VITIS_NET_P4_SUCCESS;

    if ((CtxPtr == NULL) || (KeyPtr == NULL) || (ResponsePtr == NULL))
    {
        Ret = XIL_VITIS_NET_P4_CAM_ERR_NULL_POINTER;
        goto convert_err_code;
    }

    Ret = PluginPrivLookup(CtxPtr, KeyPtr, ResponsePtr);

convert_err_code:
    Result = PluginPrivConvertErrCode(Ret);
    return Result;
}


int XilVitisNetP4PluginCamGetByKey(XilVitisNetP4PluginCamCtx* CtxPtr,
                              const void* KeyPtr,
                              const void* MaskPtr,
                              unsigned*   PriorityPtr,
                              void* ResponsePtr)
{
    int Result = 0;
    XilVitisNetP4ReturnType Ret = XIL_VITIS_NET_P4_SUCCESS;

    if ((CtxPtr == NULL) || (KeyPtr == NULL) || (ResponsePtr == NULL))
    {
        Ret = XIL_VITIS_NET_P4_CAM_ERR_NULL_POINTER;
        goto convert_err_code;
    }

    if ((CtxPtr->PrivateCtxPtr->Mode == XIL_VITIS_NET_P4_CAM_BCAM) ||
        (CtxPtr->PrivateCtxPtr->Mode == XIL_VITIS_NET_P4_CAM_DCAM) ||
        (CtxPtr->PrivateCtxPtr->Mode == XIL_VITIS_NET_P4_CAM_TINY_BCAM))
    {
        if (MaskPtr != NULL)
        {
            Ret = XIL_VITIS_NET_P4_INTERRUPT_ERR_INVALID_ELEMENT_ID;
            goto convert_err_code;
        }
    }
    else
    {
        if (MaskPtr == NULL)
        {
            Ret = XIL_VITIS_NET_P4_CAM_ERR_NULL_POINTER;
            goto convert_err_code;
        }
    }

    Ret = PluginPrivGetByKey(CtxPtr, KeyPtr, MaskPtr, PriorityPtr, ResponsePtr);

convert_err_code:
    Result = PluginPrivConvertErrCode(Ret);
    return Result;
}



int XilVitisNetP4PluginCamReset(XilVitisNetP4PluginCamCtx* CtxPtr)
{
    int Result = 0;
    XilVitisNetP4ReturnType Ret = XIL_VITIS_NET_P4_SUCCESS;

    if (CtxPtr == NULL) 
    {
        Ret = XIL_VITIS_NET_P4_CAM_ERR_NULL_POINTER;
        goto convert_err_code;
    }

    Ret = PluginPrivReset(CtxPtr);

convert_err_code:
    Result = PluginPrivConvertErrCode(Ret);
    return Result;
}



int XilVitisNetP4PluginCamGetMaxAllocBytes(const void* ConfigDataPtr,
                                      size_t ConfigSizeBytes,
                                      uint64_t* MaxNumBytesAllocatedPtr)
{
    int Result = 0;
    XilVitisNetP4ReturnType Ret = XIL_VITIS_NET_P4_SUCCESS;

    if ((ConfigDataPtr == NULL) || (MaxNumBytesAllocatedPtr == NULL))
    {
        Ret = XIL_VITIS_NET_P4_CAM_ERR_NULL_POINTER;
        goto convert_err_code;
    }

    if (ConfigSizeBytes < VITISNETP4_PLUGIN_MIN_SIZE)
    {
        Ret = XIL_VITIS_NET_P4_REGISTER_ERR_INVALID_DATA_SIZE;
        goto convert_err_code;
    }

    Ret = PluginPrivGetMaxAllocBytesData(ConfigDataPtr, ConfigSizeBytes, MaxNumBytesAllocatedPtr);

convert_err_code:
    Result = PluginPrivConvertErrCode(Ret);
    return Result;
}



int XilVitisNetP4PluginGetCamProperties(const void* ConfigDataPtr,
                                   size_t ConfigSizeBytes,
                                   XilVitisNetP4PluginCamProperties* CamPropertiesPtr)
{
    int Result = 0;
    XilVitisNetP4ReturnType Ret = XIL_VITIS_NET_P4_SUCCESS;  


    if ((ConfigDataPtr == NULL) || (CamPropertiesPtr == NULL))
    {
        Ret = XIL_VITIS_NET_P4_CAM_ERR_NULL_POINTER;
        goto convert_err_code;
    }

    if (ConfigSizeBytes < VITISNETP4_PLUGIN_MIN_SIZE)
    {
        Ret = XIL_VITIS_NET_P4_REGISTER_ERR_INVALID_DATA_SIZE;
        goto convert_err_code;
    }

    Ret = PluginPrivGetCamPropertiesData(ConfigDataPtr, ConfigSizeBytes, CamPropertiesPtr);

convert_err_code:
    Result = PluginPrivConvertErrCode(Ret);
    return Result;
}


int XilVitisNetP4PluginGetIoRegSize(const void* ConfigDataPtr,
                                     size_t ConfigSizeBytes,
                                    uint64_t* IoRegSizePtr)
{
    int Result = 0;
    XilVitisNetP4ReturnType Ret = XIL_VITIS_NET_P4_SUCCESS;
    
    if ((ConfigDataPtr == NULL) || (IoRegSizePtr == NULL))
    {
        Ret = XIL_VITIS_NET_P4_CAM_ERR_NULL_POINTER;
        goto convert_err_code;
    }

    if (ConfigSizeBytes < VITISNETP4_PLUGIN_MIN_SIZE)
    {
        Ret = XIL_VITIS_NET_P4_REGISTER_ERR_INVALID_DATA_SIZE;
        goto convert_err_code;
    }

    Ret = PluginPrivGetIoRegSize(ConfigDataPtr, ConfigSizeBytes, IoRegSizePtr);

convert_err_code:
    Result = PluginPrivConvertErrCode(Ret);
    return Result;
}

/****************************************************************************************************************************************************/
/* SECTION: Local function definitions */
/****************************************************************************************************************************************************/
static XilVitisNetP4ReturnType PluginPrivInit(XilVitisNetP4PluginCamCtx* CtxPtr, const XilVitisNetP4EnvIf* EnvIfPtr, const uintptr_t BaseAddr, const void* ConfigDataPtr, size_t ConfigSizeBytes)
{
    XilVitisNetP4ReturnType Ret = XIL_VITIS_NET_P4_SUCCESS;
    XilVitisNetP4PluginCamPrivateCtx* PrivateCtxPtr = NULL;
    XilVitisNetP4CamConfig* CamConfigPtr; /* Cam configuration data. This is extracted from the config data passed by the user */
    
    PrivateCtxPtr = (XilVitisNetP4PluginCamPrivateCtx*) calloc(1, sizeof(XilVitisNetP4PluginCamPrivateCtx));
    if (PrivateCtxPtr == NULL)
    {
        Ret = XIL_VITIS_NET_P4_CAM_ERR_NULL_POINTER;
        goto free_priv_mem_and_exit;
    }

    /* Extract configuration data passed from the user */
    CamConfigPtr = (XilVitisNetP4CamConfig*) calloc(1, sizeof(XilVitisNetP4CamConfig));
    if (CamConfigPtr == NULL)
    {
        Ret = XIL_VITIS_NET_P4_CAM_ERR_NULL_POINTER;
        goto free_mem_and_exit;
    }

    Ret = PluginPrivGetConfigData(PrivateCtxPtr, CamConfigPtr, ConfigDataPtr, ConfigSizeBytes);

    /* Set up the cam driver instance */
    if (Ret == XIL_VITIS_NET_P4_SUCCESS)
    {
        PluginPrivGetBaseAddr(CamConfigPtr, BaseAddr);
        Ret = PluginPrivCreateCamDrv(PrivateCtxPtr, CamConfigPtr, EnvIfPtr);
    }
    else
    {
        goto free_mem_and_exit;
    }

    if (Ret == 0)
    {
        CtxPtr->PrivateCtxPtr = PrivateCtxPtr;
    }
    else
    {
        free(PrivateCtxPtr);
    }

    free(CamConfigPtr->FormatStringPtr);
    free(CamConfigPtr);

    return Ret;

free_mem_and_exit:
    if (CamConfigPtr != NULL)
    {
        if (CamConfigPtr->FormatStringPtr != NULL)
        {
            free(CamConfigPtr->FormatStringPtr);
        }
    }
    free(CamConfigPtr);
    
free_priv_mem_and_exit:
    free(PrivateCtxPtr);

    return Ret;
}

static XilVitisNetP4ReturnType PluginPrivGetMaxAllocBytesData(const void* ConfigDataPtr, size_t ConfigSizeBytes, uint64_t* MaxNumBytesAllocatedPtr)
{
    XilVitisNetP4ReturnType Ret = XIL_VITIS_NET_P4_SUCCESS;
    XilVitisNetP4PluginCamPrivateCtx* PrivateCtxPtr = NULL;
    XilVitisNetP4CamConfig* CamConfigPtr; /* VitisNetP4 Cam configuration extracted from the config metadata that has been passed by the user */
    XilVitisNetP4EnvIf EnvIf;

    PrivateCtxPtr = (XilVitisNetP4PluginCamPrivateCtx*) alloca(sizeof(XilVitisNetP4PluginCamPrivateCtx));
    if (PrivateCtxPtr == NULL)
    {
        Ret = XIL_VITIS_NET_P4_CAM_ERR_NULL_POINTER;
        goto free_priv_mem_and_exit;
    }

    CamConfigPtr = (XilVitisNetP4CamConfig*) alloca(sizeof(XilVitisNetP4CamConfig));
    if (CamConfigPtr == NULL)
    {
        Ret = XIL_VITIS_NET_P4_CAM_ERR_NULL_POINTER;
        goto free_mem_and_exit;
    }
    
    /* The private context must be populated, so extract configuration data passed from the user */
    Ret = PluginPrivGetConfigData(PrivateCtxPtr, CamConfigPtr, ConfigDataPtr, ConfigSizeBytes);

    /* Set up the cam driver instance */
    if (Ret == XIL_VITIS_NET_P4_SUCCESS)
    {
        Ret = PluginPrivGetHeapSize(PrivateCtxPtr, CamConfigPtr, &EnvIf, MaxNumBytesAllocatedPtr);
    }
    
    *MaxNumBytesAllocatedPtr += sizeof(XilVitisNetP4CamConfig) + sizeof(XilVitisNetP4PluginCamPrivateCtx);

    free(CamConfigPtr->FormatStringPtr);

free_mem_and_exit:
    //free(CamConfigPtr);
free_priv_mem_and_exit:
    //free(PrivateCtxPtr);
    
    return Ret;
}

static XilVitisNetP4ReturnType PluginPrivGetCamPropertiesData(const void* ConfigDataPtr, size_t ConfigSizeBytes, XilVitisNetP4PluginCamProperties* CamPropertiesPtr)
{
    const uint8_t* DataPtr = (uint8_t*)(ConfigDataPtr);
    XilVitisNetP4PluginConfig* CfgPtr;
    XilVitisNetP4ReturnType Ret = XIL_VITIS_NET_P4_SUCCESS;

    CfgPtr = (XilVitisNetP4PluginConfig*) calloc(1, sizeof(XilVitisNetP4PluginConfig));
    if (CfgPtr == NULL)
    {
        Ret = XIL_VITIS_NET_P4_BUILD_INFO_ERR_MALLOC_FAILED;
    }

    if (Ret == XIL_VITIS_NET_P4_SUCCESS)
    {
        Ret = PluginPrivParseConfigData(&DataPtr, CfgPtr, ConfigSizeBytes);
    }

    if (Ret == XIL_VITIS_NET_P4_SUCCESS)
    {
        //Ret = CopyUint32ToBigEndianDst(&(CfgPtr->NumEntries), (uint8_t*)&(CamPropertiesPtr->NumEntries));
        CamPropertiesPtr->NumEntries = CfgPtr->NumEntries;
        CamPropertiesPtr->ResponseSizeBits = (uint32_t)(CfgPtr->ResponseSizeBits);
        CamPropertiesPtr->KeySizeBits = (uint32_t)(CfgPtr->KeySizeBits);
    }
    
    if (Ret == XIL_VITIS_NET_P4_SUCCESS)
    {
        Ret = PluginPrivGetCamOperationArgs(CfgPtr, CamPropertiesPtr);
    }
    free(CfgPtr);

    return Ret;
}


static void PluginPrivGetBaseAddr(XilVitisNetP4CamConfig* CamConfigPtr, const uintptr_t BaseAddr)
{
    CamConfigPtr->BaseAddr = BaseAddr;
}

static XilVitisNetP4ReturnType PluginPrivGetIoRegSize(const void* ConfigDataPtr, size_t ConfigSizeBytes, uint64_t* IoRangePtr)
{
    XIL_VITIS_NET_P4_UNUSED_ARG(ConfigDataPtr);
    XIL_VITIS_NET_P4_UNUSED_ARG(ConfigSizeBytes);

    *IoRangePtr = PLUGIN_CAM_SIZE;

    return XIL_VITIS_NET_P4_SUCCESS;
}

static XilVitisNetP4ReturnType PluginPrivGetConfigData(XilVitisNetP4PluginCamPrivateCtx* CtxPtr, XilVitisNetP4CamConfig* CamConfigPtr, const void* ConfigDataPtr, size_t ConfigSizeBytes)
{
    XilVitisNetP4ReturnType Result = XIL_VITIS_NET_P4_SUCCESS;
    XilVitisNetP4PluginConfig* CfgPtr;
    const uint8_t* DataPtr = (uint8_t*)(ConfigDataPtr);

    CfgPtr = (XilVitisNetP4PluginConfig*) calloc(1, sizeof(XilVitisNetP4PluginConfig));
    if (CfgPtr == NULL)
    {
        return XIL_VITIS_NET_P4_BUILD_INFO_ERR_MALLOC_FAILED;
    }
    
    Result = PluginPrivParseConfigDataAndValidate(CamConfigPtr, &DataPtr, CfgPtr, ConfigSizeBytes);
    if (Result != XIL_VITIS_NET_P4_SUCCESS)
    {
        goto free_config_ptr;
    }

    /* Data is parsed and validated so populate the contexts */
    CtxPtr->ConfigVersion               = CfgPtr->ConfigVersion;
    CtxPtr->Flags                       = CfgPtr->Flags;
    CtxPtr->Mode                        = (XilVitisNetP4CamType)(CfgPtr->mode);
    CamConfigPtr->NumEntries            = CfgPtr->NumEntries;
    CamConfigPtr->NumMasks              = CfgPtr->NumMasks;
    CtxPtr->KeySizeBits                 = CfgPtr->KeySizeBits;
    CtxPtr->KeySizeInBytes              = PluginPrivCnrtBitsToBytes(&(CtxPtr->KeySizeBits));
    CamConfigPtr->ResponseSizeBits      = CfgPtr->ResponseSizeBits;
    CtxPtr->Endian                      = (XilVitisNetP4Endian)(CfgPtr->Endian);
    CamConfigPtr->Endian                = (XilVitisNetP4Endian)(CfgPtr->Endian);
    CamConfigPtr->MemType               = (XilVitisNetP4CamMemType)(CfgPtr->MemType);
    CamConfigPtr->OptimizationType      = (XilVitisNetP4CamOptimizationType)(CfgPtr->OptimizationType);
    CamConfigPtr->PrioritySizeBits      = CfgPtr->PrioritySizeBits;
    CamConfigPtr->RamSizeKbytes         = CfgPtr->RamSizeKbytes;
    CamConfigPtr->RamFrequencyHz        = CfgPtr->RamFrequencyHz;
    CamConfigPtr->LookupFrequencyHz     = CfgPtr->LookupFrequencyHz;
    CamConfigPtr->LookupsPerSec         = CfgPtr->LookupsPerSec;

free_config_ptr:
    free(CfgPtr);

    return Result;
}

static XilVitisNetP4ReturnType PluginPrivParseFormatString(const uint8_t** DataPtr, XilVitisNetP4PluginConfig* CfgPtr, size_t ConfigSizeBytes)
{
    XilVitisNetP4ReturnType Ret = XIL_VITIS_NET_P4_SUCCESS;
    char FinalChar;
    uint16_t StrLength;
    char** StrPtr;

    Ret = PluginPrivGetUint16FromBigEndianSrc(*DataPtr, &StrLength);
    
    /* Check that the string length is correct */
    if (Ret == XIL_VITIS_NET_P4_SUCCESS)
    {
        if ((StrLength < VITISNETP4_PLUGIN_FORMAT_STRING_MIN_NUM_CHARS) || 
            (StrLength != (uint16_t)(ConfigSizeBytes - VITISNETP4_PLUGIN_FORMAT_STR_LENGTH_OFFSET)))
        {
            Ret = XIL_VITIS_NET_P4_INTERRUPT_ERR_INVALID_ELEMENT_ID;
        }
    }

    /* Check that the final character is a null character */
    if (Ret == XIL_VITIS_NET_P4_SUCCESS)
    {
        PluginPrivMovePtrToNextElement(DataPtr, CfgPtr, sizeof(uint16_t));
        FinalChar = ((char*)(*DataPtr))[StrLength - 1];
        if (FinalChar != '\0') /* final character must be a null pointer */
        {
            Ret = XIL_VITIS_NET_P4_INTERRUPT_ERR_INVALID_ELEMENT_ID;
        }
    }
   
    if (Ret == XIL_VITIS_NET_P4_SUCCESS)
    {
        /* String is valid, therefore update the context without pointing beyond the array */
        CfgPtr->FormatStringLength = StrLength;
        CfgPtr->TotalSize += StrLength;
        StrPtr = &(CfgPtr->FormatStrPtr);
        *StrPtr = (char*)*DataPtr;
    }

    return Ret;
}


/***
 * The data must be parsed in the same order that it was filled. This is propietary to the specification.                                                   
 * Data is supplied in big endian format. However, it is unknown what the endianness will be of machine upon which the application is run.               
 * Therefore the data is parsed byte-by-byte and it is then cast to the relevant type (uint16_t, uint32_t, uint64_t). 
 * The cast ensures that the data has the same endianness as the application.
 * According as the parsing pointer bounces along the data, it is null-checked and a counter is incremented.                                                
 * 
 * @param[in,out] DataPtr Pointer to the Metadata that is being passed from the calling party
 * 
 * @param[in] CfgPtr Pointer to the plugin configuration data that will be extracted from the metadata
 *
 * @param[in] ConfigSizeBytes The size of CAM metadata i.e. configuration data in bytes
 *
 * @return XIL_VITIS_NET_P4_SUCCESS if successful, otherwise an error code.
 */
 static XilVitisNetP4ReturnType PluginPrivParseConfigData(const uint8_t** DataPtr, XilVitisNetP4PluginConfig* CfgPtr, size_t ConfigSizeBytes)
 {
     XilVitisNetP4ReturnType Ret = XIL_VITIS_NET_P4_SUCCESS;

     Ret = PluginPrivParseData(DataPtr, CfgPtr);
     if (Ret == XIL_VITIS_NET_P4_SUCCESS)
     {
         Ret = PluginPrivParseFormatString(DataPtr, CfgPtr, ConfigSizeBytes);
     }

     return Ret;
 }

 static XilVitisNetP4ReturnType PluginPrivParseConfigDataAndValidate(XilVitisNetP4CamConfig* CamConfigPtr, const uint8_t** DataPtr, XilVitisNetP4PluginConfig* CfgPtr, size_t ConfigSizeBytes)
 {
     XilVitisNetP4ReturnType Ret = XIL_VITIS_NET_P4_SUCCESS;

     Ret = PluginPrivParseConfigData(DataPtr, CfgPtr, ConfigSizeBytes);
     if (Ret == XIL_VITIS_NET_P4_SUCCESS)
     {
         Ret = PluginPrivValidateConfigData(CamConfigPtr, CfgPtr, ConfigSizeBytes);
     }

     return Ret;
 }

 static XilVitisNetP4ReturnType PluginPrivGetKeySizeAndValidate(XilVitisNetP4CamConfig* CamConfigPtr, XilVitisNetP4PluginConfig* CfgPtr)
 {
     XilVitisNetP4ReturnType Ret = XIL_VITIS_NET_P4_SUCCESS;

     CamConfigPtr->FormatStringPtr = (char*) calloc(CfgPtr->FormatStringLength, sizeof(char));
     if (CamConfigPtr->FormatStringPtr == NULL)
     {
         Ret = XIL_VITIS_NET_P4_BUILD_INFO_ERR_MALLOC_FAILED;
         goto fail_plugin_calloc_frmtstr;
     }
     memcpy(CamConfigPtr->FormatStringPtr, CfgPtr->FormatStrPtr, CfgPtr->FormatStringLength);

     Ret = PluginPrivValidiateKeySizeInBits(CfgPtr, CamConfigPtr);
     if (Ret != XIL_VITIS_NET_P4_SUCCESS)
     {
         goto fail_plugin_calloc_frmtstr;
     }
 
     return Ret;

 fail_plugin_calloc_frmtstr:
     free(CamConfigPtr->FormatStringPtr);
     CamConfigPtr->FormatStringPtr = NULL;

     return Ret;
 }

 //static XilVitisNetP4ReturnType PluginPrivValidateAddress(XilVitisNetP4PluginConfig* CfgPtr)
 //{
 //    XilVitisNetP4ReturnType Ret = XIL_VITIS_NET_P4_SUCCESS;
 //
 //    XIL_VITIS_NET_P4_UNUSED_ARG(CfgPtr);
 //    //if (CfgPtr->HighAddress < (CfgPtr->BaseAddress + PLUGIN_HI_ADDR_MIN))
 //    //{
 //    //    Ret = XIL_VITIS_NET_P4_INTERRUPT_ERR_INVALID_ELEMENT_ID;
 //    //}
 //
 //    return Ret;
 //}

 static XilVitisNetP4ReturnType PluginPrivValidateFlags(XilVitisNetP4PluginConfig* CfgPtr)
 {
     XilVitisNetP4ReturnType Ret = XIL_VITIS_NET_P4_SUCCESS;

     if (CfgPtr->Flags != 0) 
     {
         Ret = XIL_VITIS_NET_P4_INTERRUPT_ERR_INVALID_ELEMENT_ID;
     }

     return Ret;
 }

 static XilVitisNetP4ReturnType PluginPrivValidiateKeySizeInBits(XilVitisNetP4PluginConfig* CtxPtr, XilVitisNetP4CamConfig* CamConfigPtr)
 {
     XilVitisNetP4ReturnType Ret = XIL_VITIS_NET_P4_SUCCESS;
     uint32_t FormatStrKeySizeBits = 0;

     Ret = XilVitisNetP4CamGetKeyLengthInBits(CamConfigPtr->FormatStringPtr, &FormatStrKeySizeBits);

     if (Ret == XIL_VITIS_NET_P4_SUCCESS)
     {
         if (FormatStrKeySizeBits != (uint32_t) CtxPtr->KeySizeBits)
         {
             Ret = XIL_VITIS_NET_P4_INTERRUPT_ERR_INVALID_ELEMENT_ID;
         }
     }

     /* validate key size if DCAM */
     if ((Ret == XIL_VITIS_NET_P4_SUCCESS) && (CtxPtr->mode == (uint8_t)XIL_VITIS_NET_P4_CAM_DCAM))
     {
         if (CtxPtr->KeySizeBits > XIL_VITIS_NET_P4_DCAM_MAX_KEY_SIZE_BITS)
         {
             Ret = XIL_VITIS_NET_P4_INTERRUPT_ERR_INVALID_ELEMENT_ID;
         }
     }

     return Ret;
 }

static XilVitisNetP4ReturnType PluginPrivGetNextUint8Element(const uint8_t** DataPtr, XilVitisNetP4PluginConfig* CfgPtr, uint8_t* ElementPtr)
{
    XilVitisNetP4ReturnType Ret = XIL_VITIS_NET_P4_SUCCESS;

    Ret = PluginPrivGetUint8FromSrc(*DataPtr, ElementPtr);
    if (Ret == XIL_VITIS_NET_P4_SUCCESS)
    {
        PluginPrivMovePtrToNextElement(DataPtr, CfgPtr, sizeof(uint8_t));
    }

    return Ret;
}

static XilVitisNetP4ReturnType PluginPrivGetNextUint16Element(const uint8_t** DataPtr, XilVitisNetP4PluginConfig* CfgPtr, uint16_t* ElementPtr)
{
    XilVitisNetP4ReturnType Ret = XIL_VITIS_NET_P4_SUCCESS;

    Ret = PluginPrivGetUint16FromBigEndianSrc(*DataPtr, ElementPtr);
    if (Ret == XIL_VITIS_NET_P4_SUCCESS)
    {
        PluginPrivMovePtrToNextElement(DataPtr, CfgPtr, sizeof(uint16_t));
    }

    return Ret;
}

static XilVitisNetP4ReturnType PluginPrivGetNextUint32Element(const uint8_t** DataPtr, XilVitisNetP4PluginConfig* CfgPtr, uint32_t* ElementPtr)
{
    XilVitisNetP4ReturnType Ret = XIL_VITIS_NET_P4_SUCCESS;

    Ret = PluginPrivGetUint32FromBigEndianSrc(*DataPtr, ElementPtr);
    if (Ret == XIL_VITIS_NET_P4_SUCCESS)
    {
        PluginPrivMovePtrToNextElement(DataPtr, CfgPtr, sizeof(uint32_t));
    }

    return Ret;
}

static XilVitisNetP4ReturnType PluginPrivGetNextUint64Element(const uint8_t** DataPtr, XilVitisNetP4PluginConfig* CfgPtr, uint64_t* ElementPtr)
{
    XilVitisNetP4ReturnType Ret = XIL_VITIS_NET_P4_SUCCESS;

    Ret = PluginPrivGetUint64FromBigEndianSrc(*DataPtr, ElementPtr);
    if (Ret == XIL_VITIS_NET_P4_SUCCESS)
    {
        PluginPrivMovePtrToNextElement(DataPtr, CfgPtr, sizeof(uint64_t));
    }

    return Ret;
}

/* parse the config data that has been passed. The order of parsing must match the specification */
static XilVitisNetP4ReturnType PluginPrivParseData(const uint8_t** DataPtr, XilVitisNetP4PluginConfig* CfgPtr)
{
    XilVitisNetP4ReturnType Ret = XIL_VITIS_NET_P4_SUCCESS;

    Ret = PluginPrivGetNextUint32Element(DataPtr, CfgPtr, &(CfgPtr->ConfigVersion));
    
    if (Ret == XIL_VITIS_NET_P4_SUCCESS)
    {
        Ret = PluginPrivGetNextUint64Element(DataPtr, CfgPtr, &(CfgPtr->Flags));
    }

    if (Ret == XIL_VITIS_NET_P4_SUCCESS)
    {
        Ret = PluginPrivGetNextUint8Element(DataPtr, CfgPtr, &(CfgPtr->mode));
    }

    if (Ret == XIL_VITIS_NET_P4_SUCCESS)
    {
        Ret = PluginPrivGetNextUint32Element(DataPtr, CfgPtr, &(CfgPtr->NumEntries));
    }

    if (Ret == XIL_VITIS_NET_P4_SUCCESS)
    {
        Ret = PluginPrivGetNextUint8Element(DataPtr, CfgPtr, &(CfgPtr->NumMasks));
    }

    if (Ret == XIL_VITIS_NET_P4_SUCCESS)
    {
        Ret = PluginPrivGetNextUint16Element(DataPtr, CfgPtr, &(CfgPtr->KeySizeBits));
    }

    if (Ret == XIL_VITIS_NET_P4_SUCCESS)
    {
        Ret = PluginPrivGetNextUint16Element(DataPtr, CfgPtr, &(CfgPtr->ResponseSizeBits));
    }

    if (Ret == XIL_VITIS_NET_P4_SUCCESS)
    {
        Ret = PluginPrivGetNextUint8Element(DataPtr, CfgPtr, &(CfgPtr->Endian));
    }

    if (Ret == XIL_VITIS_NET_P4_SUCCESS)
    {
        Ret = PluginPrivGetNextUint8Element(DataPtr, CfgPtr, &(CfgPtr->MemType));
    }

    if (Ret == XIL_VITIS_NET_P4_SUCCESS)
    {
        Ret = PluginPrivGetNextUint8Element(DataPtr, CfgPtr, &(CfgPtr->OptimizationType));
    }

    if (Ret == XIL_VITIS_NET_P4_SUCCESS)
    {
        Ret = PluginPrivGetNextUint8Element(DataPtr, CfgPtr, &(CfgPtr->PrioritySizeBits));
    }

    if (Ret == XIL_VITIS_NET_P4_SUCCESS)
    {
        Ret = PluginPrivGetNextUint32Element(DataPtr, CfgPtr, &(CfgPtr->RamSizeKbytes));
    }

    if (Ret == XIL_VITIS_NET_P4_SUCCESS)
    {
        Ret = PluginPrivGetNextUint32Element(DataPtr, CfgPtr, &(CfgPtr->RamFrequencyHz));
    }

    if (Ret == XIL_VITIS_NET_P4_SUCCESS)
    {
        Ret = PluginPrivGetNextUint32Element(DataPtr, CfgPtr, &(CfgPtr->LookupFrequencyHz));
    }

    if (Ret == XIL_VITIS_NET_P4_SUCCESS)
    {
        Ret = PluginPrivGetNextUint32Element(DataPtr, CfgPtr, &(CfgPtr->LookupsPerSec));
    }

    return Ret;
}

static XilVitisNetP4ReturnType GetUint8(const uint8_t* SrcPtr, uint8_t* DstPtr)
{
    /* The function is static, however SrcPtr is the configuration metadata, therefore it is external and must be validated.*/
    if (SrcPtr == NULL)
    {
        return XIL_VITIS_NET_P4_CAM_ERR_NULL_POINTER;
    }

    *DstPtr = *SrcPtr;

    return XIL_VITIS_NET_P4_SUCCESS;
}

static void PluginPrivMovePtrToNextElement(const uint8_t** DataPtr, XilVitisNetP4PluginConfig* CfgPtr, uint32_t NumBytesToMove)
{
    *DataPtr = *DataPtr + NumBytesToMove;
    CfgPtr->TotalSize += NumBytesToMove;
}

static XilVitisNetP4ReturnType PluginPrivCreateCamDrv(XilVitisNetP4PluginCamPrivateCtx* PrivateCtxPtr, XilVitisNetP4CamConfig* CamConfigPtr, const XilVitisNetP4EnvIf* EnvIfPtr)
{
    XilVitisNetP4ReturnType Result = XIL_VITIS_NET_P4_SUCCESS;

    switch (PrivateCtxPtr->Mode)
    {
        case XIL_VITIS_NET_P4_CAM_BCAM:
            PrivateCtxPtr->BcamCtxPtr = &(PrivateCtxPtr->CamDriver.BcamCtx);
            Result = XilVitisNetP4BcamInit(PrivateCtxPtr->BcamCtxPtr, EnvIfPtr, CamConfigPtr);
            break;

        case XIL_VITIS_NET_P4_CAM_STCAM:
            PrivateCtxPtr->StcamCtxPtr = &(PrivateCtxPtr->CamDriver.StcamCtx);
            Result = XilVitisNetP4StcamInit(PrivateCtxPtr->StcamCtxPtr, EnvIfPtr, CamConfigPtr);
            break;

        case XIL_VITIS_NET_P4_CAM_TCAM:
            PrivateCtxPtr->TcamCtxPtr = &(PrivateCtxPtr->CamDriver.TcamCtx);
            Result = XilVitisNetP4TcamInit(PrivateCtxPtr->TcamCtxPtr, EnvIfPtr, CamConfigPtr);
            break;
        
        case XIL_VITIS_NET_P4_CAM_DCAM:
            PrivateCtxPtr->DcamCtxPtr = &(PrivateCtxPtr->CamDriver.DcamCtx);
            Result = XilVitisNetP4DcamInit(PrivateCtxPtr->DcamCtxPtr, EnvIfPtr, CamConfigPtr);
            break;
        
        case XIL_VITIS_NET_P4_CAM_TINY_BCAM:
            PrivateCtxPtr->TinyBcamCtxPtr = &(PrivateCtxPtr->CamDriver.TinyBcamCtx);
            Result = XilVitisNetP4TinyBcamInit(PrivateCtxPtr->TinyBcamCtxPtr, EnvIfPtr, CamConfigPtr);
            break;

        case XIL_VITIS_NET_P4_CAM_TINY_TCAM:
            PrivateCtxPtr->TinyTcamCtxPtr = &(PrivateCtxPtr->CamDriver.TinyTcamCtx);
            Result = XilVitisNetP4TinyTcamInit(PrivateCtxPtr->TinyTcamCtxPtr, EnvIfPtr, CamConfigPtr);
            break;

        default:
            Result = XIL_VITIS_NET_P4_TABLE_ERR_INVALID_TABLE_MODE;
            break;
    }

    return Result;
}

static XilVitisNetP4ReturnType PluginPrivGetHeapSize(XilVitisNetP4PluginCamPrivateCtx* PrivateCtxPtr, XilVitisNetP4CamConfig* CamConfigPtr, XilVitisNetP4EnvIf* EnvIfPtr, uint64_t* HeapSizePtr)
{
    XilVitisNetP4ReturnType Result = XIL_VITIS_NET_P4_SUCCESS;
    
    XilVitisNetP4StubEnvIf(EnvIfPtr);
    switch (PrivateCtxPtr->Mode)
    {
        case XIL_VITIS_NET_P4_CAM_BCAM:
            PrivateCtxPtr->BcamCtxPtr = &(PrivateCtxPtr->CamDriver.BcamCtx);
            Result = XilVitisNetP4CamGetMaxHeapSize((void*) PrivateCtxPtr->BcamCtxPtr, EnvIfPtr, CamConfigPtr, XIL_VITIS_NET_P4_CAM_BCAM, HeapSizePtr);
            break;

        case XIL_VITIS_NET_P4_CAM_STCAM:
            PrivateCtxPtr->StcamCtxPtr = &(PrivateCtxPtr->CamDriver.StcamCtx);
            Result = XilVitisNetP4CamGetMaxHeapSize((void*) PrivateCtxPtr->StcamCtxPtr, EnvIfPtr, CamConfigPtr, XIL_VITIS_NET_P4_CAM_STCAM, HeapSizePtr);
            break;

        case XIL_VITIS_NET_P4_CAM_TCAM:
            PrivateCtxPtr->TcamCtxPtr = &(PrivateCtxPtr->CamDriver.TcamCtx);
            Result = XilVitisNetP4CamGetMaxHeapSize((void*) PrivateCtxPtr->TcamCtxPtr, EnvIfPtr, CamConfigPtr, XIL_VITIS_NET_P4_CAM_TCAM, HeapSizePtr);
            break;

        case XIL_VITIS_NET_P4_CAM_DCAM:
            PrivateCtxPtr->DcamCtxPtr = &(PrivateCtxPtr->CamDriver.DcamCtx);
            Result = XilVitisNetP4CamGetMaxHeapSize((void*) PrivateCtxPtr->DcamCtxPtr, EnvIfPtr, CamConfigPtr, XIL_VITIS_NET_P4_CAM_DCAM, HeapSizePtr);
            break;

        case XIL_VITIS_NET_P4_CAM_TINY_BCAM:
            PrivateCtxPtr->TinyBcamCtxPtr = &(PrivateCtxPtr->CamDriver.TinyBcamCtx);
            Result = XilVitisNetP4CamGetMaxHeapSize((void*) PrivateCtxPtr->TinyBcamCtxPtr, EnvIfPtr, CamConfigPtr, XIL_VITIS_NET_P4_CAM_TINY_BCAM, HeapSizePtr);
            break;

        case XIL_VITIS_NET_P4_CAM_TINY_TCAM:
            PrivateCtxPtr->TinyTcamCtxPtr = &(PrivateCtxPtr->CamDriver.TinyTcamCtx);
            Result = XilVitisNetP4CamGetMaxHeapSize(PrivateCtxPtr->TinyTcamCtxPtr, EnvIfPtr, CamConfigPtr, XIL_VITIS_NET_P4_CAM_TINY_TCAM, HeapSizePtr);
            break;

        default:
            Result = XIL_VITIS_NET_P4_TABLE_ERR_INVALID_TABLE_MODE;
            break;
    }

    return Result;
}

static XilVitisNetP4ReturnType PluginPrivDestroyCamDrv(XilVitisNetP4PluginCamPrivateCtx* PrivateCtxPtr)
{
    XilVitisNetP4ReturnType Result = XIL_VITIS_NET_P4_SUCCESS;

    switch (PrivateCtxPtr->Mode)
    {
        case XIL_VITIS_NET_P4_CAM_DCAM:
            Result = XilVitisNetP4DcamExit(PrivateCtxPtr->DcamCtxPtr);
            break;

        case XIL_VITIS_NET_P4_CAM_BCAM:
            Result = XilVitisNetP4BcamExit(PrivateCtxPtr->BcamCtxPtr);
            break;

        case XIL_VITIS_NET_P4_CAM_STCAM:
            Result = XilVitisNetP4StcamExit(PrivateCtxPtr->StcamCtxPtr);
            break;

        case XIL_VITIS_NET_P4_CAM_TCAM:
            Result = XilVitisNetP4TcamExit(PrivateCtxPtr->TcamCtxPtr);
            break;

        case XIL_VITIS_NET_P4_CAM_TINY_BCAM:
            Result = XilVitisNetP4TinyBcamExit(PrivateCtxPtr->TinyBcamCtxPtr);
            break;

        case XIL_VITIS_NET_P4_CAM_TINY_TCAM:
            Result = XilVitisNetP4TinyTcamExit(PrivateCtxPtr->TinyTcamCtxPtr);
            break;

        default:
            Result = XIL_VITIS_NET_P4_TABLE_ERR_INVALID_TABLE_MODE;
            break;
    }

    return Result;
}

static XilVitisNetP4ReturnType PluginPrivValidateConfigData(XilVitisNetP4CamConfig* CamConfigPtr, XilVitisNetP4PluginConfig* CfgPtr, size_t ConfigSizeBytes)
{
    XilVitisNetP4ReturnType Ret = XIL_VITIS_NET_P4_SUCCESS;

    Ret = PluginPrivValidateFlags(CfgPtr);

    if (Ret == XIL_VITIS_NET_P4_SUCCESS)
    {
        Ret = PluginPrivValidateSize(CfgPtr, ConfigSizeBytes);
    }

    if (Ret == XIL_VITIS_NET_P4_SUCCESS)
    {
        Ret = PluginPrivValidateVersion(CfgPtr);
    }

    if (Ret == XIL_VITIS_NET_P4_SUCCESS)
    {
        /* Copy the Format String to Cam Config */
        Ret = PluginPrivGetKeySizeAndValidate(CamConfigPtr, CfgPtr);
    }

    if (Ret == XIL_VITIS_NET_P4_SUCCESS)
    {
        Ret = PluginPrivValidateMode(CfgPtr);
    }

    return Ret;
}

static XilVitisNetP4ReturnType PluginPrivValidateSize(XilVitisNetP4PluginConfig* CfgPtr, size_t ConfigSizeBytes)
{
    XilVitisNetP4ReturnType Ret = XIL_VITIS_NET_P4_SUCCESS;

    if (CfgPtr->TotalSize != ConfigSizeBytes)
    {
        Ret = XIL_VITIS_NET_P4_REGISTER_ERR_INVALID_DATA_SIZE;
    }

    return Ret;
}

/* support all versions less than or equal to the current major.minor version */
static XilVitisNetP4ReturnType PluginPrivValidateVersion(XilVitisNetP4PluginConfig* CfgPtr)
{
    XilVitisNetP4ReturnType Ret = XIL_VITIS_NET_P4_SUCCESS;
    uint8_t MajorVersion = 0;
    uint8_t MinorVersion = 0;

    MajorVersion = (uint8_t) (CfgPtr->ConfigVersion >> XIL_VITIS_NET_P4_BYTE3_SHIFT) & XIL_VITIS_NET_P4_BYTE0_MASK;
    MinorVersion = (uint8_t) (CfgPtr->ConfigVersion >> XIL_VITIS_NET_P4_BYTE2_SHIFT) & XIL_VITIS_NET_P4_BYTE0_MASK;

    if (MajorVersion == PLUGIN_MAJOR_VERSION)
    {
        if (MinorVersion > PLUGIN_MINOR_VERSION)
        {
            Ret = XIL_VITIS_NET_P4_TARGET_ERR_INCOMPATIBLE_SW_HW;
        }
    }
    else
    {
        return XIL_VITIS_NET_P4_TARGET_ERR_INCOMPATIBLE_SW_HW;
    }

    return Ret;
}

static XilVitisNetP4ReturnType PluginPrivValidateMode(XilVitisNetP4PluginConfig* CfgPtr)
{
    XilVitisNetP4ReturnType Ret = XIL_VITIS_NET_P4_SUCCESS;

    switch ((XilVitisNetP4CamType)(CfgPtr->mode))
    {
        case XIL_VITIS_NET_P4_CAM_BCAM:
        case XIL_VITIS_NET_P4_CAM_STCAM:
        case XIL_VITIS_NET_P4_CAM_TCAM:
        case XIL_VITIS_NET_P4_CAM_DCAM:
        case XIL_VITIS_NET_P4_CAM_TINY_BCAM:
        case XIL_VITIS_NET_P4_CAM_TINY_TCAM:
            break;

        default:
            Ret = XIL_VITIS_NET_P4_INTERRUPT_ERR_INVALID_ELEMENT_ID;
    }

    return Ret;
}



/* Convert from VITISNETP4 error codes to a corresponding linux error code  */
static int PluginPrivConvertErrCode(XilVitisNetP4ReturnType ErrCode)
{
    int Return;

    switch (ErrCode)
    {
        case XIL_VITIS_NET_P4_SUCCESS:
            Return = 0;
            break;

        case XIL_VITIS_NET_P4_REGISTER_ERR_INVALID_DATA_SIZE:
        case XIL_VITIS_NET_P4_TABLE_ERR_INVALID_TABLE_MODE:
            Return = -EBADMSG;
            break;

        case XIL_VITIS_NET_P4_CAM_ERR_NULL_POINTER:
        case XIL_VITIS_NET_P4_GENERAL_ERR_NULL_PARAM:
        case XIL_VITIS_NET_P4_BUILD_INFO_ERR_MALLOC_FAILED:
        case XIL_VITIS_NET_P4_GENERAL_ERR_INTERNAL_ASSERTION:
        case XIL_VITIS_NET_P4_GENERAL_ERR_INVALID_CONTEXT:
            Return = -ENOMEM;
            break;

        case XIL_VITIS_NET_P4_INTERRUPT_ERR_INVALID_ELEMENT_ID:
        case XIL_VITIS_NET_P4_TARGET_ERR_INCOMPATIBLE_SW_HW:
            Return = -EINVAL;
            break;
        
        case XIL_VITIS_NET_P4_CAM_ERR_DUPLICATE_FOUND:
            Return = -EEXIST;
            break;

        case XIL_VITIS_NET_P4_GENERAL_ERR_INVALID_ENVIRONMENT_INTERFACE:
            Return = -EIO;
            break;

        case XIL_VITIS_NET_P4_CAM_ERR_KEY_NOT_FOUND:
            Return = -ENOENT;
            break;

        default:
            Return = -1; // unknown error
            break;
    }

    return Return;
}

static XilVitisNetP4ReturnType PluginPrivInsert(XilVitisNetP4PluginCamCtx* CtxPtr,
                                               const void*    KeyPtr,
                                               const void*    MaskPtr,
                                               unsigned       Priority,
                                               const void*    ResponsePtr)

{
    XilVitisNetP4ReturnType Result = XIL_VITIS_NET_P4_SUCCESS;
    XilVitisNetP4PluginCamPrivateCtx* PrivateCtxPtr = CtxPtr->PrivateCtxPtr;
    uint32_t DcamKeyVal = 0;

    switch (PrivateCtxPtr->Mode)
    {
        case XIL_VITIS_NET_P4_CAM_DCAM:
            PluginPrivDcamGetKey(CtxPtr, (uint8_t*) KeyPtr, &DcamKeyVal);
            Result = XilVitisNetP4DcamInsert(PrivateCtxPtr->DcamCtxPtr, DcamKeyVal, (uint8_t*)ResponsePtr);
            break;

        case XIL_VITIS_NET_P4_CAM_BCAM:
            Result = XilVitisNetP4BcamInsert(PrivateCtxPtr->BcamCtxPtr, (uint8_t*)KeyPtr, (uint8_t*)ResponsePtr);
            break;

        case XIL_VITIS_NET_P4_CAM_STCAM:
            Result = XilVitisNetP4StcamInsert(PrivateCtxPtr->StcamCtxPtr, (uint8_t*)KeyPtr, (uint8_t*)MaskPtr, (uint32_t)Priority, (uint8_t*)ResponsePtr);
            break;

        case XIL_VITIS_NET_P4_CAM_TCAM:
            Result = XilVitisNetP4TcamInsert(PrivateCtxPtr->TcamCtxPtr, (uint8_t*)KeyPtr, (uint8_t*)MaskPtr, (uint32_t)Priority, (uint8_t*)ResponsePtr);
            break;

        case XIL_VITIS_NET_P4_CAM_TINY_BCAM:
            Result = XilVitisNetP4TinyBcamInsert(PrivateCtxPtr->TinyBcamCtxPtr, (uint8_t*)KeyPtr, (uint8_t*) ResponsePtr);
            break;

        case XIL_VITIS_NET_P4_CAM_TINY_TCAM:
            Result = XilVitisNetP4TinyTcamInsert(PrivateCtxPtr->TinyTcamCtxPtr, (uint8_t*)KeyPtr, (uint8_t*)MaskPtr, (uint32_t)Priority, (uint8_t*)ResponsePtr);
            break;

        default:
            Result = XIL_VITIS_NET_P4_TABLE_ERR_INVALID_TABLE_MODE;
            break;
    }

    return Result;
}


static XilVitisNetP4ReturnType PluginPrivUpdate(XilVitisNetP4PluginCamCtx* CtxPtr,
                                               const void* KeyPtr,
                                               const void* MaskPtr,
                                               const void* ResponsePtr)

{
    XilVitisNetP4ReturnType Result = XIL_VITIS_NET_P4_SUCCESS;
    XilVitisNetP4PluginCamPrivateCtx* PrivateCtxPtr = CtxPtr->PrivateCtxPtr;
    uint32_t DcamKeyVal = 0;

    switch (PrivateCtxPtr->Mode)
    {
        case XIL_VITIS_NET_P4_CAM_DCAM:
            PluginPrivDcamGetKey(CtxPtr, (uint8_t*) KeyPtr, &DcamKeyVal);
            Result = XilVitisNetP4DcamUpdate(PrivateCtxPtr->DcamCtxPtr, DcamKeyVal, (uint8_t*) ResponsePtr);
            break;

        case XIL_VITIS_NET_P4_CAM_BCAM:
            Result = XilVitisNetP4BcamUpdate(PrivateCtxPtr->BcamCtxPtr, (uint8_t*) KeyPtr, (uint8_t*) ResponsePtr);
            break;

        case XIL_VITIS_NET_P4_CAM_STCAM:
            Result = XilVitisNetP4StcamUpdate(PrivateCtxPtr->StcamCtxPtr, (uint8_t*)KeyPtr, (uint8_t*)MaskPtr, (uint8_t*)ResponsePtr);
            break;

        case XIL_VITIS_NET_P4_CAM_TCAM:
            Result = XilVitisNetP4TcamUpdate(PrivateCtxPtr->TcamCtxPtr, (uint8_t*)KeyPtr, (uint8_t*)MaskPtr, (uint8_t*)ResponsePtr);
            break;

        case XIL_VITIS_NET_P4_CAM_TINY_BCAM:
            Result = XilVitisNetP4TinyBcamUpdate(PrivateCtxPtr->TinyBcamCtxPtr, (uint8_t*)KeyPtr, (uint8_t*)ResponsePtr);
            break;

        case XIL_VITIS_NET_P4_CAM_TINY_TCAM:
            Result = XilVitisNetP4TinyTcamUpdate(PrivateCtxPtr->TinyTcamCtxPtr, (uint8_t*)KeyPtr, (uint8_t*)MaskPtr, (uint8_t*)ResponsePtr);
            break;

        default:
            Result = XIL_VITIS_NET_P4_TABLE_ERR_INVALID_TABLE_MODE;
            break;
    }

    return Result;
}


static XilVitisNetP4ReturnType PluginPrivDelete(XilVitisNetP4PluginCamCtx* CtxPtr, const void* KeyPtr, const void* MaskPtr)
{
    XilVitisNetP4ReturnType Result = XIL_VITIS_NET_P4_SUCCESS;
    XilVitisNetP4PluginCamPrivateCtx* PrivateCtxPtr = CtxPtr->PrivateCtxPtr;
    uint32_t DcamKeyVal = 0;

    switch (PrivateCtxPtr->Mode)
    {
        case XIL_VITIS_NET_P4_CAM_DCAM:
            PluginPrivDcamGetKey(CtxPtr, (uint8_t*) KeyPtr, &DcamKeyVal);
            Result = XilVitisNetP4DcamDelete(PrivateCtxPtr->DcamCtxPtr, DcamKeyVal);
            break;

        case XIL_VITIS_NET_P4_CAM_BCAM:
            Result = XilVitisNetP4BcamDelete(PrivateCtxPtr->BcamCtxPtr, (uint8_t*) KeyPtr);
            break;

        case XIL_VITIS_NET_P4_CAM_STCAM:
            Result = XilVitisNetP4StcamDelete(PrivateCtxPtr->StcamCtxPtr, (uint8_t*) KeyPtr, (uint8_t*) MaskPtr);
            break;

        case XIL_VITIS_NET_P4_CAM_TCAM:
            Result = XilVitisNetP4TcamDelete(PrivateCtxPtr->TcamCtxPtr, (uint8_t*) KeyPtr, (uint8_t*) MaskPtr);
            break;

        case XIL_VITIS_NET_P4_CAM_TINY_BCAM:
            Result = XilVitisNetP4TinyBcamDelete(PrivateCtxPtr->TinyBcamCtxPtr, (uint8_t*) KeyPtr);
            break;

        case XIL_VITIS_NET_P4_CAM_TINY_TCAM:
            Result = XilVitisNetP4TinyTcamDelete(PrivateCtxPtr->TinyTcamCtxPtr, (uint8_t*) KeyPtr, (uint8_t*) MaskPtr);
            break;

        default:
            Result = XIL_VITIS_NET_P4_TABLE_ERR_INVALID_TABLE_MODE;
            break;
    }

    return Result;
}

static XilVitisNetP4ReturnType PluginPrivLookup(XilVitisNetP4PluginCamCtx* CtxPtr,
                                               const void* KeyPtr,
                                               void*       ResponsePtr)

{
    XilVitisNetP4ReturnType Result = XIL_VITIS_NET_P4_SUCCESS;
    XilVitisNetP4PluginCamPrivateCtx* PrivateCtxPtr = CtxPtr->PrivateCtxPtr;
    uint32_t DcamKeyVal = 0;

    switch (PrivateCtxPtr->Mode)
    {
        case XIL_VITIS_NET_P4_CAM_DCAM:
            PluginPrivDcamGetKey(CtxPtr, (uint8_t*) KeyPtr, &DcamKeyVal);
            Result = XilVitisNetP4DcamLookup(PrivateCtxPtr->DcamCtxPtr, DcamKeyVal, (uint8_t*) ResponsePtr);
            break;

        case XIL_VITIS_NET_P4_CAM_STCAM:
            Result = XilVitisNetP4StcamLookup(PrivateCtxPtr->StcamCtxPtr, (uint8_t*) KeyPtr,(uint8_t*) ResponsePtr);
            break;

        case XIL_VITIS_NET_P4_CAM_TCAM:
            Result = XilVitisNetP4TcamLookup(PrivateCtxPtr->TcamCtxPtr, (uint8_t*) KeyPtr, (uint8_t*) ResponsePtr);
            break;

        case XIL_VITIS_NET_P4_CAM_BCAM:
            Result = XilVitisNetP4BcamGetByKey(PrivateCtxPtr->BcamCtxPtr, (uint8_t*) KeyPtr, (uint8_t*) ResponsePtr);
            break;

        case XIL_VITIS_NET_P4_CAM_TINY_BCAM:
            Result = XilVitisNetP4TinyBcamGetByKey(PrivateCtxPtr->TinyBcamCtxPtr, (uint8_t*) KeyPtr, (uint8_t*) ResponsePtr);
            break;

        case XIL_VITIS_NET_P4_CAM_TINY_TCAM: // TBD
        //{
        //    uint8_t* TinyTcamResponseMaskPtr;
        //    uint32_t TinyTcamPriority;
        //    Result = XilVitisNetP4TinyTcamGetByKey(PrivateCtxPtr->TinyTcamCtxPtr, (uint8_t*) KeyPtr, TinyTcamResponseMaskPtr, &TinyTcamPriority, (uint8_t*) ResponsePtr);
        //    break;
        //}

        default:
            Result = XIL_VITIS_NET_P4_TABLE_ERR_INVALID_TABLE_MODE;
            break;
    }

    return Result;
}


static XilVitisNetP4ReturnType PluginPrivGetByKey(XilVitisNetP4PluginCamCtx*     CtxPtr,
                                                 const void*           KeyPtr,
                                                 const void*           MaskPtr,
                                                 unsigned*             PriorityPtr,
                                                 void*                 ResponsePtr)
{
    XilVitisNetP4ReturnType Result = XIL_VITIS_NET_P4_SUCCESS;
    XilVitisNetP4PluginCamPrivateCtx* PrivateCtxPtr = CtxPtr->PrivateCtxPtr;
    uint32_t DcamKeyVal = 0;

    switch (PrivateCtxPtr->Mode)
    {
        case XIL_VITIS_NET_P4_CAM_DCAM:
            PluginPrivDcamGetKey(CtxPtr, (uint8_t*) KeyPtr, &DcamKeyVal);
            Result = XilVitisNetP4DcamLookup(PrivateCtxPtr->DcamCtxPtr, DcamKeyVal, (uint8_t*)ResponsePtr);
            break;

        case XIL_VITIS_NET_P4_CAM_BCAM:
            Result = XilVitisNetP4BcamGetByKey(PrivateCtxPtr->BcamCtxPtr, (uint8_t*) KeyPtr, (uint8_t*) ResponsePtr);
            break;

        case XIL_VITIS_NET_P4_CAM_STCAM:
            Result = XilVitisNetP4StcamGetByKey(PrivateCtxPtr->StcamCtxPtr, (uint8_t*) KeyPtr, (uint8_t*) MaskPtr, PriorityPtr, (uint8_t*) ResponsePtr);
            break;

        case XIL_VITIS_NET_P4_CAM_TCAM:
            Result = XilVitisNetP4TcamGetByKey(PrivateCtxPtr->TcamCtxPtr, (uint8_t*) KeyPtr, (uint8_t*) MaskPtr, PriorityPtr, (uint8_t*) ResponsePtr);
            break;

        case XIL_VITIS_NET_P4_CAM_TINY_BCAM:
            Result = XilVitisNetP4TinyBcamGetByKey(PrivateCtxPtr->TinyBcamCtxPtr, (uint8_t*) KeyPtr, (uint8_t*)ResponsePtr);
            break;

        case XIL_VITIS_NET_P4_CAM_TINY_TCAM:
            Result = XilVitisNetP4TinyTcamGetByKey(PrivateCtxPtr->TinyTcamCtxPtr, (uint8_t*) KeyPtr, (uint8_t*) MaskPtr, PriorityPtr, (uint8_t*)ResponsePtr);
            break;

        default:
            Result = XIL_VITIS_NET_P4_TABLE_ERR_INVALID_TABLE_MODE;
            break;
    }

    return Result;
}

static XilVitisNetP4ReturnType PluginPrivReset(XilVitisNetP4PluginCamCtx* CtxPtr)
{
    XilVitisNetP4ReturnType Result = XIL_VITIS_NET_P4_SUCCESS;
    XilVitisNetP4PluginCamPrivateCtx* PrivateCtxPtr = CtxPtr->PrivateCtxPtr;

    switch (PrivateCtxPtr->Mode)
    {
        case XIL_VITIS_NET_P4_CAM_DCAM:
            Result = XilVitisNetP4DcamReset(PrivateCtxPtr->DcamCtxPtr);
            break;

        case XIL_VITIS_NET_P4_CAM_BCAM:
            Result = XilVitisNetP4BcamReset(PrivateCtxPtr->BcamCtxPtr);
            break;

        case XIL_VITIS_NET_P4_CAM_STCAM:
            Result = XilVitisNetP4StcamReset(PrivateCtxPtr->StcamCtxPtr);
            break;

        case XIL_VITIS_NET_P4_CAM_TCAM:
            Result = XilVitisNetP4TcamReset(PrivateCtxPtr->TcamCtxPtr);
            break;

        case XIL_VITIS_NET_P4_CAM_TINY_BCAM:
            Result = XilVitisNetP4TinyBcamReset(PrivateCtxPtr->TinyBcamCtxPtr);
            break;

        case XIL_VITIS_NET_P4_CAM_TINY_TCAM:
            Result = XilVitisNetP4TinyTcamReset(PrivateCtxPtr->TinyTcamCtxPtr);
            break;

        default:
            Result = XIL_VITIS_NET_P4_TABLE_ERR_INVALID_TABLE_MODE;
            break;
    }

    return Result;
}

static XilVitisNetP4ReturnType PluginPrivGetCamOperationArgs(XilVitisNetP4PluginConfig* CfgPtr, XilVitisNetP4PluginCamProperties* CamPropertiesPtr)
{
    XilVitisNetP4ReturnType Result = XIL_VITIS_NET_P4_SUCCESS;

    switch (CfgPtr->mode)
    {
        case XIL_VITIS_NET_P4_CAM_DCAM:
            CamPropertiesPtr->CamOpArgs.UseKey      = true;
            CamPropertiesPtr->CamOpArgs.UseMask     = false;
            CamPropertiesPtr->CamOpArgs.UsePriority = false;
            CamPropertiesPtr->CamOpArgs.UseResponse = true;
            break;

        case XIL_VITIS_NET_P4_CAM_BCAM:
            CamPropertiesPtr->CamOpArgs.UseKey      = true;
            CamPropertiesPtr->CamOpArgs.UseMask     = false;
            CamPropertiesPtr->CamOpArgs.UsePriority = false;
            CamPropertiesPtr->CamOpArgs.UseResponse = true;
            break;

        case XIL_VITIS_NET_P4_CAM_STCAM:
            CamPropertiesPtr->CamOpArgs.UseKey      = true;
            CamPropertiesPtr->CamOpArgs.UseMask     = true;
            CamPropertiesPtr->CamOpArgs.UsePriority = true;
            CamPropertiesPtr->CamOpArgs.UseResponse = true;
            break;

        case XIL_VITIS_NET_P4_CAM_TCAM:
            CamPropertiesPtr->CamOpArgs.UseKey      = true;
            CamPropertiesPtr->CamOpArgs.UseMask     = true;
            CamPropertiesPtr->CamOpArgs.UsePriority = true;
            CamPropertiesPtr->CamOpArgs.UseResponse = true;
            break;

        case XIL_VITIS_NET_P4_CAM_TINY_BCAM:
            CamPropertiesPtr->CamOpArgs.UseKey      = true;
            CamPropertiesPtr->CamOpArgs.UseMask     = false;
            CamPropertiesPtr->CamOpArgs.UsePriority = false;
            CamPropertiesPtr->CamOpArgs.UseResponse = true;
            break;

        case XIL_VITIS_NET_P4_CAM_TINY_TCAM:
            CamPropertiesPtr->CamOpArgs.UseKey      = true;
            CamPropertiesPtr->CamOpArgs.UseMask     = true;
            CamPropertiesPtr->CamOpArgs.UsePriority = true;
            CamPropertiesPtr->CamOpArgs.UseResponse = true;
            break;

        default:
            Result = XIL_VITIS_NET_P4_TABLE_ERR_INVALID_TABLE_MODE;
            break;
    }

    return Result;
}

static XilVitisNetP4ReturnType PluginPrivGetUint8FromSrc(const uint8_t* SrcPtr, uint8_t* DstPtr)
{
    return (GetUint8(SrcPtr, DstPtr));
}

static XilVitisNetP4ReturnType PluginPrivGetUint16FromBigEndianSrc(const uint8_t* SrcPtr, uint16_t* DstPtr)
{
    XilVitisNetP4ReturnType Ret = XIL_VITIS_NET_P4_SUCCESS;
    uint8_t Byte0 = 0;
    uint8_t Byte1 = 0;

    Ret = GetUint8(SrcPtr, &Byte0);
    if (Ret == XIL_VITIS_NET_P4_SUCCESS)
    {
        Ret = GetUint8(&SrcPtr[1], &Byte1);
    }

    if (Ret == XIL_VITIS_NET_P4_SUCCESS)
    {
        *DstPtr = (uint16_t) Byte1 |
                  ((uint16_t) Byte0 << XIL_VITIS_NET_P4_BYTE1_SHIFT);
    }

    return Ret;
}

static XilVitisNetP4ReturnType PluginPrivGetUint32FromBigEndianSrc(const uint8_t* SrcPtr, uint32_t* DstPtr)
{
    XilVitisNetP4ReturnType Ret = XIL_VITIS_NET_P4_SUCCESS;
    uint8_t Byte0 = 0;
    uint8_t Byte1 = 0;
    uint8_t Byte2 = 0;
    uint8_t Byte3 = 0;

    Ret = GetUint8(SrcPtr, &Byte0);
    if (Ret == XIL_VITIS_NET_P4_SUCCESS)
    {
        Ret = GetUint8(&SrcPtr[1], &Byte1);
    }

    if (Ret == XIL_VITIS_NET_P4_SUCCESS)
    {
        Ret = GetUint8(&SrcPtr[2], &Byte2);
    }

    if (Ret == XIL_VITIS_NET_P4_SUCCESS)
    {
        Ret = GetUint8(&SrcPtr[3], &Byte3);
    }

    if (Ret == XIL_VITIS_NET_P4_SUCCESS)
    {
        *DstPtr = (uint32_t) Byte3 |
                  ((uint32_t) Byte2 << XIL_VITIS_NET_P4_BYTE1_SHIFT) |
                  ((uint32_t) Byte1 << XIL_VITIS_NET_P4_BYTE2_SHIFT) |
                  ((uint32_t) Byte0 << XIL_VITIS_NET_P4_BYTE3_SHIFT);
    }

    return Ret;
}

static XilVitisNetP4ReturnType PluginPrivGetUint16FromLittleEndianSrc(const uint8_t* SrcPtr, uint32_t* DstPtr)
{
    XilVitisNetP4ReturnType Ret = XIL_VITIS_NET_P4_SUCCESS;
    uint8_t Byte0 = 0;
    uint8_t Byte1 = 0;

    Ret = GetUint8(SrcPtr, &Byte0);
    if (Ret == XIL_VITIS_NET_P4_SUCCESS)
    {
        Ret = GetUint8(&SrcPtr[1], &Byte1);
    }

    if (Ret == XIL_VITIS_NET_P4_SUCCESS)
    {
        *DstPtr = (uint32_t) Byte0 | ((uint32_t) Byte1 << XIL_VITIS_NET_P4_BYTE1_SHIFT);
    }

    return Ret;
}


/*
* Retrieve big endian uint64_t value byte by byte, then recreate and cast as a uint64_t to ensure it assumes the
* same endianess as the API
*/
static XilVitisNetP4ReturnType PluginPrivGetUint64FromBigEndianSrc(const uint8_t* SrcPtr, uint64_t* DstPtr)
{
    XilVitisNetP4ReturnType Ret = XIL_VITIS_NET_P4_SUCCESS;
    uint8_t Byte0 = 0;
    uint8_t Byte1 = 0;
    uint8_t Byte2 = 0;
    uint8_t Byte3 = 0;
    uint8_t Byte4 = 0;
    uint8_t Byte5 = 0;
    uint8_t Byte6 = 0;
    uint8_t Byte7 = 0;

    Ret = GetUint8(SrcPtr, &Byte0);
    if (Ret == XIL_VITIS_NET_P4_SUCCESS)
    {
        Ret = GetUint8(&SrcPtr[1], &Byte1);
    }

    if (Ret == XIL_VITIS_NET_P4_SUCCESS)
    {
        Ret = GetUint8(&SrcPtr[2], &Byte2);
    }

    if (Ret == XIL_VITIS_NET_P4_SUCCESS)
    {
        Ret = GetUint8(&SrcPtr[3], &Byte3);
    }

    if (Ret == XIL_VITIS_NET_P4_SUCCESS)
    {
        Ret = GetUint8(&SrcPtr[4], &Byte4);
    }

    if (Ret == XIL_VITIS_NET_P4_SUCCESS)
    {
        Ret = GetUint8(&SrcPtr[5], &Byte5);
    }

    if (Ret == XIL_VITIS_NET_P4_SUCCESS)
    {
        Ret = GetUint8(&SrcPtr[6], &Byte6);
    }

    if (Ret == XIL_VITIS_NET_P4_SUCCESS)
    {
        Ret = GetUint8(&SrcPtr[7], &Byte7);
    }

    if (Ret == XIL_VITIS_NET_P4_SUCCESS)
    {
        *DstPtr = Byte7 |
            ((uint64_t) Byte6 << XIL_VITIS_NET_P4_BYTE1_SHIFT) |
            ((uint64_t) Byte5 << XIL_VITIS_NET_P4_BYTE2_SHIFT) |
            ((uint64_t) Byte4 << XIL_VITIS_NET_P4_BYTE3_SHIFT) |
            ((uint64_t) Byte3 << XIL_VITIS_NET_P4_BYTE4_SHIFT) |
            ((uint64_t) Byte2 << XIL_VITIS_NET_P4_BYTE5_SHIFT) |
            ((uint64_t) Byte1 << XIL_VITIS_NET_P4_BYTE6_SHIFT) |
            ((uint64_t) Byte0 << XIL_VITIS_NET_P4_BYTE7_SHIFT);
    }

    return Ret;
}

static XilVitisNetP4ReturnType PluginPrivDcamGetKey(XilVitisNetP4PluginCamCtx* CtxPtr, uint8_t* KeyPtr, uint32_t* DcamKeyValPtr)
{
    XilVitisNetP4ReturnType Ret = XIL_VITIS_NET_P4_SUCCESS;

    /* The endianness is unknown and needs to discerned so that we can extract the key correctly */
    /* We must only read the key size in bytes from the to avoid reading outside the memory boundary*/
    switch (CtxPtr->PrivateCtxPtr->Endian)
    {
        case XIL_VITIS_NET_P4_LITTLE_ENDIAN:
            switch (CtxPtr->PrivateCtxPtr->KeySizeInBytes)
            {
                case XIL_VITIS_NET_P4_KEY_SIZE_1_BYTE:
                    Ret = PluginPrivGetUint8FromSrc(KeyPtr, (uint8_t*)DcamKeyValPtr);
                    break;

                case XIL_VITIS_NET_P4_KEY_SIZE_2_BYTE:
                    Ret = PluginPrivGetUint16FromLittleEndianSrc(KeyPtr, DcamKeyValPtr);
                    break;

                default:
                    Ret = XIL_VITIS_NET_P4_INTERRUPT_ERR_INVALID_ELEMENT_ID;
            }
            break;

        case XIL_VITIS_NET_P4_BIG_ENDIAN:
            switch (CtxPtr->PrivateCtxPtr->KeySizeInBytes)
            {
                case XIL_VITIS_NET_P4_KEY_SIZE_1_BYTE:
                    Ret = PluginPrivGetUint8FromSrc(KeyPtr, (uint8_t*)DcamKeyValPtr);
                    break;

                case XIL_VITIS_NET_P4_KEY_SIZE_2_BYTE:
                    Ret = PluginPrivGetUint16FromBigEndianSrc(KeyPtr, (uint16_t*)DcamKeyValPtr);
                    break;

                default:
                    Ret = XIL_VITIS_NET_P4_INTERRUPT_ERR_INVALID_ELEMENT_ID;
            }
            break;

        default:
            Ret = XIL_VITIS_NET_P4_INTERRUPT_ERR_INVALID_ELEMENT_ID;
            break;
    }

    return Ret;
}

static uint32_t PluginPrivCnrtBitsToBytes(uint32_t* BitSizePtr)
{
    uint32_t ByteSize = *BitSizePtr / XIL_VITIS_NET_P4_BITS_PER_BYTE;
    uint32_t BitRemaining = *BitSizePtr % XIL_VITIS_NET_P4_BITS_PER_BYTE;

    if (BitRemaining > 0)
    {
        ByteSize++;
    }

    return ByteSize;
}