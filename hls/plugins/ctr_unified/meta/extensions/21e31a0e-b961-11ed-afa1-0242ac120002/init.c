// SPDX-License-Identifier: Apache-2.0
// X-SPDX-Copyright-Text: (c) Copyright 2021 Xilinx, Inc.

#include <xsmartnic_ebpf_api_mc.h>

int handler(struct xnice_plugin_init_md *ctx)
{
  xnice_mac_set_routing(ctx, -1, -1, XSN_CH_ROUTE_HUB_C_PL);
  return 0;
}
