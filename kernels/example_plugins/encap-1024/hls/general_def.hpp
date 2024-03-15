// SPDX-License-Identifier: Apache-2.0
// X-SPDX-Copyright-Text: (c) Copyright 2021 Xilinx, Inc.

#ifndef GENERAL_DEF_HPP
#define GENERAL_DEF_HPP

// default destination UDP port
#define DEFAULT_DEST_IP_PORT 0x1234

// width of AXI stream data port
#define AXIS_DATA_WIDTH 512
// width of AXI stream keep port
#define AXIS_KEEP_WIDTH (AXIS_DATA_WIDTH / 8)

// match conditions
#define MATCH_ETHER_TYPE 0x0800
#define MATCH_IP_VERSION 4
#define MATCH_IP_HEADER_LEN 5
#define MATCH_IP_PROTOCOL 17

#define LEN_IP_HEADER 160
// definitions for action ID
#define ACT_ID_NOP 0
#define ACT_ID_DROP 4
#define ACT_ID_MODIFY_FROM_TABLE 5
#define ACT_ID_INSERT_FROM_TABLE 6

// bit length of each field in Ethernet frame
#define LEN_PACKET_META 224
#define LEN_META_CH_LEN 14
//
#define LEN_ETHER_TYPE 16
//
#define LEN_IP_VERSION 4
#define LEN_IP_HEADER_LEN 4
#define LEN_IP_TOTAL_LEN 16
#define LEN_IP_PROTOCOL 8
#define LEN_IP_CHECKSUM 16
//
#define LEN_UDP_DEST_PORT 16
#define LEN_UDP_LEN 16
//
#define LEN_CMD_ACT_ID 8
#define LEN_CMD_TABLE_KEY 8
//
#define LEN_CHECKSUM 32
#define LEN_IP_ADDR 32

// Metadata
#define OFFSET_PACKET_META 0
#define OFFSET_META_CH_LEN 24
#define OFFSET_META_REV_CHECK 15
// Ether header
#define OFFSET_ETHER (OFFSET_PACKET_META + LEN_PACKET_META)
#define OFFSET_ETHER_TYPE ((OFFSET_ETHER + 96) % AXIS_DATA_WIDTH)
// IP header
#define OFFSET_IP (OFFSET_ETHER_TYPE + LEN_ETHER_TYPE)
// -- IP version on MSB side of the byte
#define OFFSET_IP_SRC_ADDR ((32 * 3) % AXIS_DATA_WIDTH)
#define OFFSET_IP_DST_ADDR ((32 * 4) % AXIS_DATA_WIDTH)
#define OFFSET_IP_VERSION ((OFFSET_IP + 4) % AXIS_DATA_WIDTH)
#define OFFSET_IP_HEADER_LEN ((OFFSET_IP + 0) % AXIS_DATA_WIDTH)
#define OFFSET_IP_TOTAL_LEN ((OFFSET_IP + 16) % AXIS_DATA_WIDTH)
#define OFFSET_IP_CHECKSUM ((OFFSET_IP + 80) % AXIS_DATA_WIDTH)
#define OFFSET_IP_PROTOCOL ((OFFSET_IP + 72) % AXIS_DATA_WIDTH)
// UDP header
#define OFFSET_UDP (OFFSET_IP + MATCH_IP_HEADER_LEN * 32)
#define OFFSET_UDP_DEST_PORT ((OFFSET_UDP + 16) % AXIS_DATA_WIDTH)
#define OFFSET_UDP_LEN ((OFFSET_UDP + 32) % AXIS_DATA_WIDTH)
#define OFFSET_UDP_CHECKSUM ((OFFSET_UDP + 48) % AXIS_DATA_WIDTH)
// Command
#define OFFSET_CMD ((OFFSET_UDP + 64) % AXIS_DATA_WIDTH)
#define OFFSET_CMD_ACT_ID ((OFFSET_CMD + 0) % AXIS_DATA_WIDTH)
#define OFFSET_CMD_TABLE_KEY ((OFFSET_CMD + 8) % AXIS_DATA_WIDTH)
// Rest of payload
#define OFFSET_PAYLOAD ((OFFSET_CMD + 16) % AXIS_DATA_WIDTH)

#endif // GENERAL_DEF_HPP
