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
-- Description : private header file to store cam top common declarations
--
--------------------------------------------------------------------------------
*/

#ifndef PLUGIN_PRIV_H
#define PLUGIN_PRIV_H
/****************************************************************************************************************************************************/
/* SECTION: Header includes */
/****************************************************************************************************************************************************/

#ifdef __cplusplus
extern "C" {
#endif

/****************************************************************************************************************************************************/
/* SECTION: Constants */
/****************************************************************************************************************************************************/

/****************************************************************************************************************************************************/
/* SECTION: Type definitions */
/****************************************************************************************************************************************************/
/*
* Format of the data array is as follows
  config_version       u32
  flags                u64
  mode                 u8
  num_entries          u32
  num_masks            u8
  key_size_bits        u16
  response_size_bits   u16
  endian               u8
  mem_type             u8
  optimization_type    u8
  priority_size_bits   u8
  ram_size_kbytes      u32
  ram_frequency_hz     u32
  lookup_frequency_hz  u32
  lookups_per_sec      u32
  format_string_length u16 
*/

#define VITISNETP4_PLUGIN_FORMAT_STRING_MIN_NUM_CHARS 3 /* Minimum number or characters in the string, this includes the null character */
#define VITISNETP4_PLUGIN_MIN_SIZE (sizeof(uint32_t) +\
                                    sizeof(uint64_t) +\
                                    sizeof(uint8_t) +\
                                    sizeof(uint32_t) +\
                                    sizeof(uint8_t) +\
                                    sizeof(uint16_t) +\
                                    sizeof(uint16_t) +\
                                    sizeof(uint8_t) +\
                                    sizeof(uint8_t) +\
                                    sizeof(uint8_t) +\
                                    sizeof(uint8_t) +\
                                    sizeof(uint32_t) +\
                                    sizeof(uint32_t) +\
                                    sizeof(uint32_t) +\
                                    sizeof(uint32_t) +\
                                    sizeof(uint16_t) +\
                                    VITISNETP4_PLUGIN_FORMAT_STRING_MIN_NUM_CHARS)
#define VITISNETP4_PLUGIN_FORMAT_STR_LENGTH_OFFSET (VITISNETP4_PLUGIN_MIN_SIZE - VITISNETP4_PLUGIN_FORMAT_STRING_MIN_NUM_CHARS)

#define PLUGIN_MAJOR_VERSION (2)
#define PLUGIN_MINOR_VERSION (0)
#define PLUGIN_CAM_SIZE (0x2000)
#define XIL_VITIS_NET_P4_DCAM_MAX_KEY_SIZE_BITS   (16)


#ifdef __cplusplus
}
#endif

#endif // PLUGIN_PRIV_H