set SynModuleInfo {
  {SRCNAME updateKey MODELNAME updateKey RTLNAME wrapper_updateKey
    SUBMODULES {
      {MODELNAME wrapper_updateKey_Rcon RTLNAME wrapper_updateKey_Rcon BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME wrapper_flow_control_loop_pipe_sequential_init RTLNAME wrapper_flow_control_loop_pipe_sequential_init BINDTYPE interface TYPE internal_upc_flow_control INSTNAME wrapper_flow_control_loop_pipe_sequential_init_U}
    }
  }
  {SRCNAME process MODELNAME process_r RTLNAME wrapper_process_r
    SUBMODULES {
      {MODELNAME wrapper_mux_164_128_1_1 RTLNAME wrapper_mux_164_128_1_1 BINDTYPE op TYPE mux IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME wrapper_process_r_cipher_0_0 RTLNAME wrapper_process_r_cipher_0_0 BINDTYPE storage TYPE rom_np IMPL lutram LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME wrapper MODELNAME wrapper RTLNAME wrapper IS_TOP 1
    SUBMODULES {
      {MODELNAME wrapper_cipher_0_1 RTLNAME wrapper_cipher_0_1 BINDTYPE storage TYPE rom_np IMPL lutram LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME wrapper_regslice_both RTLNAME wrapper_regslice_both BINDTYPE interface TYPE interface_regslice INSTNAME wrapper_regslice_both_U}
    }
  }
}
