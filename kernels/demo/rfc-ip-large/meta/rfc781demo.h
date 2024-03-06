// SPDX-License-Identifier: Apache-2.0
// X-SPDX-Copyright-Text: (c) Copyright 2021 Xilinx, Inc.

#ifndef INCLUDED_XSMARTNIC_RFC781DEMO_H_
#define INCLUDED_XSMARTNIC_RFC781DEMO_H_
#include <stdint.h>

static const uint8_t XSN_RFC781DEMO_RX_PLUGIN[] = {
  0xe5, 0xf1, 0x94, 0xae, 0x0b, 0xa1, 0x4e, 0x68,
  0xbf, 0x61, 0x7a, 0x27, 0xf4, 0x21, 0xe2, 0x9d};

static const uint8_t XSN_RFC781DEMO_TX_PLUGIN[] = {
  0x84, 0x08, 0x53, 0x2c, 0xd5, 0x6b, 0x4c, 0xae,
  0x9d, 0x8d, 0xfd, 0x92, 0xbd, 0xb3, 0x17, 0xdd};

struct xsn_rfc781demo_table_op {
  uint8_t table_id;
  uint8_t op;
  uint16_t unused1;
  uint32_t key;
};

struct xsn_rfc781demo_read_counters {
  uint32_t do_reset;
  uint32_t ipv4;
  uint32_t drop;
  uint32_t tstamp_mod;
};

#define XSN_RFC781DEMO_TABLE_OP 0
#define XSN_RFC781DEMO_READ_COUNTERS 1

#define RFC781DEMO_TABLE_MATCH       0
#define RFC781DEMO_TABLE_BLACKLIST   1
#define RFC781DEMO_TABLE_BLACKLIST_1 2
#define RFC781DEMO_TABLE_BLACKLIST_2 3
#define RFC781DEMO_TABLE_BLACKLIST_3 4
#define RFC781DEMO_TABLE_BLACKLIST_4 5
#define RFC781DEMO_TABLE_BLACKLIST_5 6
#define RFC781DEMO_TABLE_BLACKLIST_6 7
#define RFC781DEMO_TABLE_BLACKLIST_7 8
#define RFC781DEMO_TABLE_BLACKLIST_8 9

#define RFC781DEMO_OP_DELETE 0
#define RFC781DEMO_OP_INSERT 1
#define RFC781DEMO_OP_RESET 2

#endif
