set SynModuleInfo {
  {SRCNAME dupStrm MODELNAME dupStrm RTLNAME pkt_fwd_dupStrm
    SUBMODULES {
      {MODELNAME pkt_fwd_regslice_both RTLNAME pkt_fwd_regslice_both BINDTYPE interface TYPE interface_regslice INSTNAME pkt_fwd_regslice_both_U}
      {MODELNAME pkt_fwd_flow_control_loop_pipe RTLNAME pkt_fwd_flow_control_loop_pipe BINDTYPE interface TYPE internal_upc_flow_control INSTNAME pkt_fwd_flow_control_loop_pipe_U}
    }
  }
  {SRCNAME writePacket_Pipeline_PACKET_EMIT MODELNAME writePacket_Pipeline_PACKET_EMIT RTLNAME pkt_fwd_writePacket_Pipeline_PACKET_EMIT
    SUBMODULES {
      {MODELNAME pkt_fwd_flow_control_loop_pipe_sequential_init RTLNAME pkt_fwd_flow_control_loop_pipe_sequential_init BINDTYPE interface TYPE internal_upc_flow_control INSTNAME pkt_fwd_flow_control_loop_pipe_sequential_init_U}
    }
  }
  {SRCNAME writePacket MODELNAME writePacket RTLNAME pkt_fwd_writePacket}
  {SRCNAME storeLast MODELNAME storeLast RTLNAME pkt_fwd_storeLast}
  {SRCNAME pkt_fwd MODELNAME pkt_fwd RTLNAME pkt_fwd IS_TOP 1
    SUBMODULES {
      {MODELNAME pkt_fwd_fifo_w513_d32_S RTLNAME pkt_fwd_fifo_w513_d32_S BINDTYPE storage TYPE fifo IMPL srl LATENCY -1 ALLOW_PRAGMA 1 INSTNAME {$InstName}}
      {MODELNAME pkt_fwd_fifo_w64_d32_S RTLNAME pkt_fwd_fifo_w64_d32_S BINDTYPE storage TYPE fifo IMPL srl LATENCY -1 ALLOW_PRAGMA 1 INSTNAME {$InstName}}
      {MODELNAME pkt_fwd_start_for_writePacket_U0 RTLNAME pkt_fwd_start_for_writePacket_U0 BINDTYPE storage TYPE fifo IMPL srl LATENCY -1 ALLOW_PRAGMA 1 INSTNAME {$InstName}}
      {MODELNAME pkt_fwd_start_for_storeLast_U0 RTLNAME pkt_fwd_start_for_storeLast_U0 BINDTYPE storage TYPE fifo IMPL srl LATENCY -1 ALLOW_PRAGMA 1 INSTNAME {$InstName}}
      {MODELNAME pkt_fwd_control_s_axi RTLNAME pkt_fwd_control_s_axi BINDTYPE interface TYPE interface_s_axilite}
    }
  }
}
