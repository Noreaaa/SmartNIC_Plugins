assign_bd_address -target_address_space /plugin_cfg_axil [get_bd_addr_segs uninet_rx/s_axi/Reg0] -range 64K -offset 0xFF020000 -force
assign_bd_address -target_address_space /plugin_cfg_axil [get_bd_addr_segs uninet_tx/s_axi/Reg0] -range 64K -offset 0xFF030000 -force
