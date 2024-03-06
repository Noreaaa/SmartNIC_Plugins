// SPDX-License-Identifier: Apache-2.0
// X-SPDX-Copyright-Text: (c) Copyright 2021 Xilinx, Inc.

#include <stdint.h>
#include <xsmartnic_ebpf_api_mc.h>
#include "../../../../uninet.h"

#ifndef BASE
#define BASE 0x30000
#endif

int handler(struct xnice_plugin_mcmsg_md *ctx)
{
  /* The hardware counters are clear-on-read, but we provide continuous
   * counters to the host. The rationale is that there may be more than one
   * host application reading it, so continuous counters allow them all to
   * operate concurrently.
   * To convert from clear-on-read, we stash the old values of all the
   * counters in some per-extension memory that we asked for in meta.json's
   * "mc_extra" property. */
  unsigned *old = ctx->extension_data;
  struct xsn_uninet_read_counters *arg = ctx->payload;
  if (arg->do_reset)
    old[0] = old[1] = old[2] = 0;
  arg->ipv4 = old[0] + xnice_readl(BASE + 0x0c);
  arg->tstamp_mod = old[1] + xnice_readl(BASE + 0x600c);
  arg->drop = old[2] + xnice_readl(BASE + 0x800c);
  if (!arg->do_reset) {
    old[0] = arg->ipv4;
    old[1] = arg->tstamp_mod;
    old[2] = arg->drop;
  }
  return 0;
}
