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
-- Description : Header file for top level of VitisNetP4 CAM driver
--
--------------------------------------------------------------------------------
*/

/**
 * Plugin API's
 *
 * @file plugin.h
 * @addtogroup vitisnetp4_plugin SNIC VitisNetP4plugin public API
 * @{
 *
 */
#ifndef VITISNETP4_PLUGIN_H
#define VITISNETP4_PLUGIN_H

/****************************************************************************************************************************************************/
/* SECTION: Header includes */
/****************************************************************************************************************************************************/
#include "stdbool.h"
#include "cam_top.h"
#include "vitisnetp4_common.h"
#include <errno.h>
#ifdef __cplusplus
extern "C" {
#endif

/****************************************************************************************************************************************************/
/* SECTION: Constants */
/****************************************************************************************************************************************************/


/****************************************************************************************************************************************************/
/* SECTION: Type definitions */
/****************************************************************************************************************************************************/

/** Specifies the Arguments needed by a CAM which depends on the underlying implementation mode of the CAM
 * e.g. BCAM only needs use the Key and Response arguments for CAM operations
 */
typedef struct XilVitisNetP4CamOperationArgs
{
    bool UseKey;
    bool UseMask;
    bool UsePriority;
    bool UseResponse;
} XilVitisNetP4CamOperationArgs;



typedef struct XilVitisNetP4PluginCamProperties
{
    XilVitisNetP4CamOperationArgs CamOpArgs;
    uint32_t NumEntries;
    uint32_t KeySizeBits;
    uint32_t ResponseSizeBits;
} XilVitisNetP4PluginCamProperties;

/** Forward declaration to support context structure declaration */
typedef struct XilVitisNetP4PluginCamPrivateCtx XilVitisNetP4PluginCamPrivateCtx;

/** Holds context information needed by the table driver's API */
typedef struct XilVitisNetP4PluginCamCtx
{
    XilVitisNetP4PluginCamPrivateCtx* PrivateCtxPtr; /**< Internal context data used by driver implementation */
} XilVitisNetP4PluginCamCtx;



/****************************************************************************************************************************************************/
/* SECTION: Global function prototypes */
/****************************************************************************************************************************************************/
/**
* Initialization function for the CAM driver API
*
* @param[in,out] CtxPtr Pointer to an uninitialized CAM driver context structure instance.
* Is populated by function execution.
* @param[in] EnvIfPtr Pointer to environment interface definition
* 
* @param[in] BaseAddr Pointer to 
* 
* @param[in] ConfigDataPtr Pointer to byte array that stores the CAM configuration data
*
* @param[in] ConfigSizeBytes The size of CAM configuration data in bytes
*
* @return 0 if successful, otherwise an error code.
*/
int XilVitisNetP4PluginCamInit(XilVitisNetP4PluginCamCtx * CtxPtr,
                               const XilVitisNetP4EnvIf * EnvIfPtr,
                               const uintptr_t BaseAddr,
                               const void* ConfigDataPtr,
                               const size_t ConfigSizeBytes);

 /**
 * Destroy the CAM driver instance
 *
 * All memory allocated by \ref XilVitisNetP4PluginCamInit is released.
 *
 * @param[in] CtxPtr Pointer to the CAM driver instance context
 *
 * @return 0 if successful, otherwise an error code.
 */
int XilVitisNetP4PluginCamExit(XilVitisNetP4PluginCamCtx * CtxPtr);

 /**
 * Inserts an entry into the CAM instance.
 *
 * If an existing matching entry is found, the function fails by returning error code -EEXIST.
 * If an existing matching entry is not found, then it is inserted in the CAM instance.
 *
 * When the CAM has an implementation mode of DCAM, BCAM or TinyBCAM the following parameters are not used:
 * - /p MaskPtr, which must be set to NULL
 * - /p Priority, which is ignored by the function
 *
 * @param[in] CtxPtr Pointer to the CAM instance context
 *
 * @param[in] KeyPtr Pointer to byte array holding the key for the entry
 *
 * @param[in] MaskPtr Pointer to byte array holding the mask for the entry
 *
 * @param[in] Priority The priority of the entry. If multiple matches occur, the winning matching
 * entry is determined based on the priority value. The entry with the lowest priority
 * wins. If there are multiple matches with the same lowest priority,
 * any of them becomes the winner.
 *
 * @param[in] ResponsePtr Pointer to byte array holding the response of the entry
 *
 * @return 0 on success, or a negative error value.
 */
 int XilVitisNetP4PluginCamInsert(XilVitisNetP4PluginCamCtx * CtxPtr,
                                 const void* KeyPtr,
                                 const void* MaskPtr,
                                 unsigned    Priority,
                                 const void* ResponsePtr);

/**
* Updates an entry in the CAM instance.
*
* If the entry is found, the response is updated. If the entry is not found,
* the function fails with error code -ENOENT.
*
* When the CAM has an implementation mode of DCAM, BCAM or TinyBCAM the following parameters are not used:
* - /p MaskPtr, which must be set to NULL
*
* @param[in] CtxPtr Pointer to the CAM instance context
*
* @param[in] KeyPtr Pointer to byte array holding the key for the entry
*
* @param[in] MaskPtr Pointer to byte array holding the mask for the entry
*
* @param[in] ResponsePtr Pointer to byte array holding the response of the entry
*
* @return 0 on success, or a negative error value.
*/
int XilVitisNetP4PluginCamUpdate(XilVitisNetP4PluginCamCtx * CtxPtr,
                                 const void* KeyPtr,
                                 const void* MaskPtr,
                                 const void* ResponsePtr);
 /**
 * Delete an entry with the specified key from the CAM instance.
 *
 * When the CAM has an implementation mode of DCAM, BCAM or TinyBCAM the following parameters are not used:
 * - /p MaskPtr, which must be set to NULL
 *
 * If an entry is not found, the function fails with error code -ENOENT.
 *
 * @param[in] CtxPtr Pointer to the CAM instance context
 *
 * @param[in] KeyPtr Pointer to byte array holding the key to be deleted
 *
 * @param[in] MaskPtr Pointer to byte array holding the mask to be deleted
 *
 * @return 0 on success, or a negative error value.
 */
int XilVitisNetP4PluginCamDelete(XilVitisNetP4PluginCamCtx * CtxPtr, const void* KeyPtr, const void* MaskPtr);

     
 /**
 * Looks up an entry in the CAM instance.
 *
 * This function provides the same response as if a lookup had been performed in hardware.
 * If an entry is not found, the function returns -ENOENT.
 *
 * @param[in] CtxPtr Pointer to the CAM instance context
 *
 * @param[in] KeyPtr Pointer to byte array holding the key to lookup
 *
 * @param[out] ResponsePtr Pointer to byte array with storage for the response that is read
 *
 * @return 0 on success, or a negative error value.
 */
int XilVitisNetP4PluginCamLookup(XilVitisNetP4PluginCamCtx * CtxPtr, const void* KeyPtr, void* ResponsePtr);


/**
 * Gets an entry from the CAM instance with the specified key
 * If an entry is not found, the function fails with error code -ENOENT.
 *
 * When the CAM has an implementation mode of BCAM or DCAM the following parameters are not used:
 * - @p MaskPtr, which must be set to NULL
 * - @p PriorityPtr, which must be set to NULL
 *
 * @param[in] CtxPtr Pointer to the CAM instance context
 *
 * @param[in] KeyPtr Pointer to byte array holding the key to search for
 *
 * @param[in] MaskPtr Pointer to byte array holding the mask to search for
 *
 * @param[out] PriorityPtr Pointer to integer with storage for the priority of the entry that is read
 *
 * @param[out] ResponsePtr Pointer to byte array with storage for the response that is read
 *
 * @return 0 on success, or a negative error value.
 */
int XilVitisNetP4PluginCamGetByKey(XilVitisNetP4PluginCamCtx * CtxPtr,
                                   const void*  KeyPtr,
                                   const void*  MaskPtr,
                                   unsigned*    PriorityPtr,
                                   void*        ResponsePtr);


/**
 * Resets a CAM instance.
 *
 * All existing entries in the CAM (if any) are deleted
 *
 * @param[in] CtxPtr Pointer to the CAM instance context
 *
 * @return 0 on success, or a negative error value.
 */
int XilVitisNetP4PluginCamReset(XilVitisNetP4PluginCamCtx * CtxPtr);
 

/*
* Plugin Helper APIs
* These are additional API functions that supplied to obtain metadata information in relating to a CAM Driver
* instance.Note that these functions extract information from the CAM configuration data and are intended to
* be called prior to initialising the CAM Driver associated with the CAM configuration data.
*/

/** 
* Retrieve the maximum number of bytes that can be allocated from heap memory by the CAM
* driver with the associated configuration
*
* @param[in] ConfigDataPtr Pointer to byte array that stores the CAM configuration data
*
* @param[in] ConfigSizeBytes The size of CAM configuration data in bytes
*
* @param[out] MaxNumBytesAllocatedPtr Stores the maximum number of bytes allocated
*
* @return XIL_VITIS_NET_P4_SUCCESS if successful, otherwise an error code.
* 
*/
int XilVitisNetP4PluginCamGetMaxAllocBytes(const void* ConfigDataPtr,
                                           const size_t ConfigSizeBytes,
                                           uint64_t * MaxNumBytesAllocatedPtr);
 
 
 /**
 * Retrieve the CAM properties that describe or influences CAM entries from CAM Configuration
 *
 * @param[in] ConfigDataPtr Pointer to byte array that stores the CAM configuration data
 *
 * @param[in] ConfigSizeBytes The size of CAM configuration data in bytes
 *
 * @param[out] CamPropertiesPtr Pointer to structure that stores the CAM properties
 *
 * @return 0 on success, or a negative error value.
 */
 int XilVitisNetP4PluginGetCamProperties(const void* ConfigDataPtr,
                                         const size_t ConfigSizeBytes,
                                         XilVitisNetP4PluginCamProperties* CamPropertiesPtr);


 /**
 * Retrieve the address range used by the CAM driver's to access registers from CAM Configuration
 *
 * @param[in] ConfigDataPtr Pointer to byte array that stores the CAM configuration data
 *
 * @param[in] ConfigSizeBytes The size of CAM configuration data in bytes
 *
 * @param[out] IoRegSizePtr Pointer to the IO Register Size
 *
 * @return 0 on success, or a negative error value.
 */
 int XilVitisNetP4PluginGetIoRegSize(const void* ConfigDataPtr,
                                     const size_t ConfigSizeBytes,
                                     uint64_t* IoRegSizePtr);
 

#ifdef __cplusplus
}
#endif

#endif //VITISNETP4_PLUGIN_H
/** @} */
