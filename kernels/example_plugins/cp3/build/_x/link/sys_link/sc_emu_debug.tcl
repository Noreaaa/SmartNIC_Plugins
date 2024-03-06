set trace_signals(kernel_group) {
  ctr_rec {s_axi_control*ARADDR s_axi_control*RDATA s_axi_control*RVALID s_axi_control*RREADY s_axi_control*AWADDR s_axi_control*WDATA s_axi_control*WVALID s_axi_control*WREADY inStrm_*out outStrm_*in} {}
  ctr_send {s_axi_control*ARADDR s_axi_control*RDATA s_axi_control*RVALID s_axi_control*RREADY s_axi_control*AWADDR s_axi_control*WDATA s_axi_control*WVALID s_axi_control*WREADY inStrm_*out outStrm_*in} {}
}

set trace_signals(kernel) {
  ap_start ap_ready ap_done
}

set trace_signals(adapter) {
  *axis_*tdata *axis_*tvalid *axis_*tready S*WADDR S*WDATA S*ARADDR S*RDATA
}

set trace_signals(datamover) {
  stream_t* reg_bus_awaddr reg_bus_wdata
}
