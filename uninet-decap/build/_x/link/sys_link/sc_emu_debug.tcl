set trace_signals(kernel_group) {
  uninet_tx {s_axi*ARADDR s_axi*RDATA s_axi*RVALID s_axi*RREADY s_axi*AWADDR s_axi*WDATA s_axi*WVALID s_axi*WREADY m_axis_*in s_axis_*out} {}
  uninet_rx {s_axi*ARADDR s_axi*RDATA s_axi*RVALID s_axi*RREADY s_axi*AWADDR s_axi*WDATA s_axi*WVALID s_axi*WREADY m_axis_*in s_axis_*out} {}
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
