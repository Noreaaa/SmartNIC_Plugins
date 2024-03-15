# This script segment is generated automatically by AutoPilot

set axilite_register_dict [dict create]
set port_control {
udpDestPort { 
	dir X
	width 16
	depth 4
	mode ap_memory
	offset 16
	offset_end 23
	core_op ram_1p
	core_impl auto
	core_latency 1
	byte_write 0
}
latch_0 { 
	dir O
	width 32
	depth 1
	mode ap_vld
	offset 24
	offset_end 31
}
latch_1 { 
	dir O
	width 32
	depth 1
	mode ap_vld
	offset 40
	offset_end 47
}
latch_2 { 
	dir O
	width 32
	depth 1
	mode ap_vld
	offset 56
	offset_end 63
}
latch_3 { 
	dir O
	width 32
	depth 1
	mode ap_vld
	offset 72
	offset_end 79
}
latch_4 { 
	dir O
	width 32
	depth 1
	mode ap_vld
	offset 88
	offset_end 95
}
latch_5 { 
	dir O
	width 32
	depth 1
	mode ap_vld
	offset 104
	offset_end 111
}
latch_6 { 
	dir O
	width 32
	depth 1
	mode ap_vld
	offset 120
	offset_end 127
}
latch_7 { 
	dir O
	width 32
	depth 1
	mode ap_vld
	offset 136
	offset_end 143
}
latch_8 { 
	dir O
	width 32
	depth 1
	mode ap_vld
	offset 152
	offset_end 159
}
latch_9 { 
	dir O
	width 32
	depth 1
	mode ap_vld
	offset 168
	offset_end 175
}
latch_10 { 
	dir O
	width 32
	depth 1
	mode ap_vld
	offset 184
	offset_end 191
}
latch_11 { 
	dir O
	width 32
	depth 1
	mode ap_vld
	offset 200
	offset_end 207
}
latch_12 { 
	dir O
	width 32
	depth 1
	mode ap_vld
	offset 216
	offset_end 223
}
latch_13 { 
	dir O
	width 32
	depth 1
	mode ap_vld
	offset 232
	offset_end 239
}
latch_14 { 
	dir O
	width 32
	depth 1
	mode ap_vld
	offset 248
	offset_end 255
}
latch_15 { 
	dir O
	width 32
	depth 1
	mode ap_vld
	offset 264
	offset_end 271
}
table_r { 
	dir X
	width 16
	depth 256
	mode ap_memory
	offset 512
	offset_end 1023
	core_op ram_1p
	core_impl auto
	core_latency 1
	byte_write 0
}
}
dict set axilite_register_dict control $port_control


