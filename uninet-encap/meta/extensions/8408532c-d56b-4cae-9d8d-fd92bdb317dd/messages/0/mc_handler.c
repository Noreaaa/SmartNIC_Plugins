// SPDX-License-Identifier: Apache-2.0
// X-SPDX-Copyright-Text: (c) Copyright 2021 Xilinx, Inc.

#include <stdint.h>
#include <stdlib.h>
#include <errno.h>
#include <xsmartnic_ebpf_api_mc.h>
#include "../../../../uninet.h"

extern struct xnice_cam MATCH_UNINET;
extern struct xnice_cam BLACKLIST_UNINET;

int handler(struct xnice_plugin_mcmsg_md *ctx)
{
  struct xsn_uninet_table_op *arg = ctx->payload;
  struct xnice_cam *cam;
  switch (arg->table_id) {
    case UNINET_TABLE_MATCH:
      cam = &MATCH_UNINET;
      break;
    case UNINET_TABLE_BLACKLIST:
      cam = &BLACKLIST_UNINET;
      break;
    default:
      return -EINVAL;
  }
  unsigned zero = 0;
  switch (arg->op) {
    case UNINET_OP_DELETE:
      return xnice_cam_delete(cam, &arg->key, NULL);
    case UNINET_OP_INSERT:
      return xnice_cam_insert(cam, &arg->key, NULL, 0, &zero);
    case UNINET_OP_RESET:
      return xnice_cam_reset(cam);
  }
  return -EINVAL;
}
