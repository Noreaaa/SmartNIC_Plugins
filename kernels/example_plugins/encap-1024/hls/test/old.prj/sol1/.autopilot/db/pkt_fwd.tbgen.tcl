set moduleName pkt_fwd
set isTopModule 1
set isCombinational 0
set isDatapathOnly 0
set isPipelined 1
set pipeline_type dataflow
set FunctionProtocol ap_ctrl_hs
set isOneStateSeq 0
set ProfileFlag 0
set StallSigGenFlag 0
set isEnableWaveformDebug 1
set C_modelName {pkt_fwd}
set C_modelType { void 0 }
set C_modelArgList {
	{ table_r int 16 unused {axi_slave 3}  }
	{ udpDestPort int 16 unused {axi_slave 3}  }
	{ latch_0 int 32 regular {axi_slave 1}  }
	{ latch_1 int 32 regular {axi_slave 1}  }
	{ latch_2 int 32 regular {axi_slave 1}  }
	{ latch_3 int 32 regular {axi_slave 1}  }
	{ latch_4 int 32 regular {axi_slave 1}  }
	{ latch_5 int 32 regular {axi_slave 1}  }
	{ latch_6 int 32 regular {axi_slave 1}  }
	{ latch_7 int 32 regular {axi_slave 1}  }
	{ latch_8 int 32 regular {axi_slave 1}  }
	{ latch_9 int 32 regular {axi_slave 1}  }
	{ latch_10 int 32 regular {axi_slave 1}  }
	{ latch_11 int 32 regular {axi_slave 1}  }
	{ latch_12 int 32 regular {axi_slave 1}  }
	{ latch_13 int 32 regular {axi_slave 1}  }
	{ latch_14 int 32 regular {axi_slave 1}  }
	{ latch_15 int 32 regular {axi_slave 1}  }
	{ inStrm_V_data_V int 512 regular {axi_s 0 volatile  { inStrm Data } }  }
	{ inStrm_V_keep_V int 64 regular {axi_s 0 volatile  { inStrm Keep } }  }
	{ inStrm_V_strb_V int 64 regular {axi_s 0 volatile  { inStrm Strb } }  }
	{ inStrm_V_last_V int 1 regular {axi_s 0 volatile  { inStrm Last } }  }
	{ outStrm_V_data_V int 512 regular {axi_s 1 volatile  { outStrm Data } }  }
	{ outStrm_V_keep_V int 64 regular {axi_s 1 volatile  { outStrm Keep } }  }
	{ outStrm_V_strb_V int 64 regular {axi_s 1 volatile  { outStrm Strb } }  }
	{ outStrm_V_last_V int 1 regular {axi_s 1 volatile  { outStrm Last } }  }
}
set C_modelArgMapList {[ 
	{ "Name" : "table_r", "interface" : "axi_slave", "bundle":"control","type":"ap_memory","bitwidth" : 16, "direction" : "NONE", "offset" : {"in":512}, "offset_end" : {"in":1023}} , 
 	{ "Name" : "udpDestPort", "interface" : "axi_slave", "bundle":"control","type":"ap_memory","bitwidth" : 16, "direction" : "NONE", "offset" : {"in":16}, "offset_end" : {"in":23}} , 
 	{ "Name" : "latch_0", "interface" : "axi_slave", "bundle":"control","type":"ap_vld","bitwidth" : 32, "direction" : "WRITEONLY", "offset" : {"out":24}, "offset_end" : {"out":31}} , 
 	{ "Name" : "latch_1", "interface" : "axi_slave", "bundle":"control","type":"ap_vld","bitwidth" : 32, "direction" : "WRITEONLY", "offset" : {"out":40}, "offset_end" : {"out":47}} , 
 	{ "Name" : "latch_2", "interface" : "axi_slave", "bundle":"control","type":"ap_vld","bitwidth" : 32, "direction" : "WRITEONLY", "offset" : {"out":56}, "offset_end" : {"out":63}} , 
 	{ "Name" : "latch_3", "interface" : "axi_slave", "bundle":"control","type":"ap_vld","bitwidth" : 32, "direction" : "WRITEONLY", "offset" : {"out":72}, "offset_end" : {"out":79}} , 
 	{ "Name" : "latch_4", "interface" : "axi_slave", "bundle":"control","type":"ap_vld","bitwidth" : 32, "direction" : "WRITEONLY", "offset" : {"out":88}, "offset_end" : {"out":95}} , 
 	{ "Name" : "latch_5", "interface" : "axi_slave", "bundle":"control","type":"ap_vld","bitwidth" : 32, "direction" : "WRITEONLY", "offset" : {"out":104}, "offset_end" : {"out":111}} , 
 	{ "Name" : "latch_6", "interface" : "axi_slave", "bundle":"control","type":"ap_vld","bitwidth" : 32, "direction" : "WRITEONLY", "offset" : {"out":120}, "offset_end" : {"out":127}} , 
 	{ "Name" : "latch_7", "interface" : "axi_slave", "bundle":"control","type":"ap_vld","bitwidth" : 32, "direction" : "WRITEONLY", "offset" : {"out":136}, "offset_end" : {"out":143}} , 
 	{ "Name" : "latch_8", "interface" : "axi_slave", "bundle":"control","type":"ap_vld","bitwidth" : 32, "direction" : "WRITEONLY", "offset" : {"out":152}, "offset_end" : {"out":159}} , 
 	{ "Name" : "latch_9", "interface" : "axi_slave", "bundle":"control","type":"ap_vld","bitwidth" : 32, "direction" : "WRITEONLY", "offset" : {"out":168}, "offset_end" : {"out":175}} , 
 	{ "Name" : "latch_10", "interface" : "axi_slave", "bundle":"control","type":"ap_vld","bitwidth" : 32, "direction" : "WRITEONLY", "offset" : {"out":184}, "offset_end" : {"out":191}} , 
 	{ "Name" : "latch_11", "interface" : "axi_slave", "bundle":"control","type":"ap_vld","bitwidth" : 32, "direction" : "WRITEONLY", "offset" : {"out":200}, "offset_end" : {"out":207}} , 
 	{ "Name" : "latch_12", "interface" : "axi_slave", "bundle":"control","type":"ap_vld","bitwidth" : 32, "direction" : "WRITEONLY", "offset" : {"out":216}, "offset_end" : {"out":223}} , 
 	{ "Name" : "latch_13", "interface" : "axi_slave", "bundle":"control","type":"ap_vld","bitwidth" : 32, "direction" : "WRITEONLY", "offset" : {"out":232}, "offset_end" : {"out":239}} , 
 	{ "Name" : "latch_14", "interface" : "axi_slave", "bundle":"control","type":"ap_vld","bitwidth" : 32, "direction" : "WRITEONLY", "offset" : {"out":248}, "offset_end" : {"out":255}} , 
 	{ "Name" : "latch_15", "interface" : "axi_slave", "bundle":"control","type":"ap_vld","bitwidth" : 32, "direction" : "WRITEONLY", "offset" : {"out":264}, "offset_end" : {"out":271}} , 
 	{ "Name" : "inStrm_V_data_V", "interface" : "axis", "bitwidth" : 512, "direction" : "READONLY"} , 
 	{ "Name" : "inStrm_V_keep_V", "interface" : "axis", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "inStrm_V_strb_V", "interface" : "axis", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "inStrm_V_last_V", "interface" : "axis", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "outStrm_V_data_V", "interface" : "axis", "bitwidth" : 512, "direction" : "WRITEONLY"} , 
 	{ "Name" : "outStrm_V_keep_V", "interface" : "axis", "bitwidth" : 64, "direction" : "WRITEONLY"} , 
 	{ "Name" : "outStrm_V_strb_V", "interface" : "axis", "bitwidth" : 64, "direction" : "WRITEONLY"} , 
 	{ "Name" : "outStrm_V_last_V", "interface" : "axis", "bitwidth" : 1, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 35
set portList { 
	{ s_axi_control_AWVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_AWREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_AWADDR sc_in sc_lv 10 signal -1 } 
	{ s_axi_control_WVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_WREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_WDATA sc_in sc_lv 32 signal -1 } 
	{ s_axi_control_WSTRB sc_in sc_lv 4 signal -1 } 
	{ s_axi_control_ARVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_ARREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_ARADDR sc_in sc_lv 10 signal -1 } 
	{ s_axi_control_RVALID sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_RREADY sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_RDATA sc_out sc_lv 32 signal -1 } 
	{ s_axi_control_RRESP sc_out sc_lv 2 signal -1 } 
	{ s_axi_control_BVALID sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_BREADY sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_BRESP sc_out sc_lv 2 signal -1 } 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst_n sc_in sc_logic 1 reset -1 active_low_sync } 
	{ inStrm_TDATA sc_in sc_lv 512 signal 18 } 
	{ inStrm_TKEEP sc_in sc_lv 64 signal 19 } 
	{ inStrm_TSTRB sc_in sc_lv 64 signal 20 } 
	{ inStrm_TLAST sc_in sc_lv 1 signal 21 } 
	{ outStrm_TDATA sc_out sc_lv 512 signal 22 } 
	{ outStrm_TKEEP sc_out sc_lv 64 signal 23 } 
	{ outStrm_TSTRB sc_out sc_lv 64 signal 24 } 
	{ outStrm_TLAST sc_out sc_lv 1 signal 25 } 
	{ inStrm_TVALID sc_in sc_logic 1 invld 21 } 
	{ inStrm_TREADY sc_out sc_logic 1 inacc 21 } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ outStrm_TVALID sc_out sc_logic 1 outvld 25 } 
	{ outStrm_TREADY sc_in sc_logic 1 outacc 25 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
}
set NewPortList {[ 
	{ "name": "s_axi_control_AWADDR", "direction": "in", "datatype": "sc_lv", "bitwidth":10, "type": "signal", "bundle":{"name": "control", "role": "AWADDR" },"address":[{"name":"udpDestPort","role":"data","value":"16"},{"name":"table_r","role":"data","value":"512"}] },
	{ "name": "s_axi_control_AWVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "AWVALID" } },
	{ "name": "s_axi_control_AWREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "AWREADY" } },
	{ "name": "s_axi_control_WVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "WVALID" } },
	{ "name": "s_axi_control_WREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "WREADY" } },
	{ "name": "s_axi_control_WDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "control", "role": "WDATA" } },
	{ "name": "s_axi_control_WSTRB", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "control", "role": "WSTRB" } },
	{ "name": "s_axi_control_ARADDR", "direction": "in", "datatype": "sc_lv", "bitwidth":10, "type": "signal", "bundle":{"name": "control", "role": "ARADDR" },"address":[{"name":"udpDestPort","role":"data","value":"16"},{"name":"latch_0","role":"data","value":"24"}, {"name":"latch_0","role":"valid","value":"28","valid_bit":"0"},{"name":"latch_1","role":"data","value":"40"}, {"name":"latch_1","role":"valid","value":"44","valid_bit":"0"},{"name":"latch_2","role":"data","value":"56"}, {"name":"latch_2","role":"valid","value":"60","valid_bit":"0"},{"name":"latch_3","role":"data","value":"72"}, {"name":"latch_3","role":"valid","value":"76","valid_bit":"0"},{"name":"latch_4","role":"data","value":"88"}, {"name":"latch_4","role":"valid","value":"92","valid_bit":"0"},{"name":"latch_5","role":"data","value":"104"}, {"name":"latch_5","role":"valid","value":"108","valid_bit":"0"},{"name":"latch_6","role":"data","value":"120"}, {"name":"latch_6","role":"valid","value":"124","valid_bit":"0"},{"name":"latch_7","role":"data","value":"136"}, {"name":"latch_7","role":"valid","value":"140","valid_bit":"0"},{"name":"latch_8","role":"data","value":"152"}, {"name":"latch_8","role":"valid","value":"156","valid_bit":"0"},{"name":"latch_9","role":"data","value":"168"}, {"name":"latch_9","role":"valid","value":"172","valid_bit":"0"},{"name":"latch_10","role":"data","value":"184"}, {"name":"latch_10","role":"valid","value":"188","valid_bit":"0"},{"name":"latch_11","role":"data","value":"200"}, {"name":"latch_11","role":"valid","value":"204","valid_bit":"0"},{"name":"latch_12","role":"data","value":"216"}, {"name":"latch_12","role":"valid","value":"220","valid_bit":"0"},{"name":"latch_13","role":"data","value":"232"}, {"name":"latch_13","role":"valid","value":"236","valid_bit":"0"},{"name":"latch_14","role":"data","value":"248"}, {"name":"latch_14","role":"valid","value":"252","valid_bit":"0"},{"name":"latch_15","role":"data","value":"264"}, {"name":"latch_15","role":"valid","value":"268","valid_bit":"0"},{"name":"table_r","role":"data","value":"512"}] },
	{ "name": "s_axi_control_ARVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "ARVALID" } },
	{ "name": "s_axi_control_ARREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "ARREADY" } },
	{ "name": "s_axi_control_RVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "RVALID" } },
	{ "name": "s_axi_control_RREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "RREADY" } },
	{ "name": "s_axi_control_RDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "control", "role": "RDATA" } },
	{ "name": "s_axi_control_RRESP", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "control", "role": "RRESP" } },
	{ "name": "s_axi_control_BVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "BVALID" } },
	{ "name": "s_axi_control_BREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "BREADY" } },
	{ "name": "s_axi_control_BRESP", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "control", "role": "BRESP" } }, 
 	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst_n", "role": "default" }} , 
 	{ "name": "inStrm_TDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":512, "type": "signal", "bundle":{"name": "inStrm_V_data_V", "role": "default" }} , 
 	{ "name": "inStrm_TKEEP", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "inStrm_V_keep_V", "role": "default" }} , 
 	{ "name": "inStrm_TSTRB", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "inStrm_V_strb_V", "role": "default" }} , 
 	{ "name": "inStrm_TLAST", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "inStrm_V_last_V", "role": "default" }} , 
 	{ "name": "outStrm_TDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":512, "type": "signal", "bundle":{"name": "outStrm_V_data_V", "role": "default" }} , 
 	{ "name": "outStrm_TKEEP", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "outStrm_V_keep_V", "role": "default" }} , 
 	{ "name": "outStrm_TSTRB", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "outStrm_V_strb_V", "role": "default" }} , 
 	{ "name": "outStrm_TLAST", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "outStrm_V_last_V", "role": "default" }} , 
 	{ "name": "inStrm_TVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "invld", "bundle":{"name": "inStrm_V_last_V", "role": "default" }} , 
 	{ "name": "inStrm_TREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "inacc", "bundle":{"name": "inStrm_V_last_V", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "outStrm_TVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "outStrm_V_last_V", "role": "default" }} , 
 	{ "name": "outStrm_TREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "outacc", "bundle":{"name": "outStrm_V_last_V", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "2", "8", "15", "17", "18", "19", "20", "21"],
		"CDFG" : "pkt_fwd",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "Dataflow", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "1",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "1",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"InputProcess" : [
			{"ID" : "2", "Name" : "dupStrm_U0"}],
		"OutputProcess" : [
			{"ID" : "8", "Name" : "writePacket_U0"},
			{"ID" : "15", "Name" : "storeLast_U0"}],
		"Port" : [
			{"Name" : "table_r", "Type" : "Memory", "Direction" : "X"},
			{"Name" : "udpDestPort", "Type" : "Memory", "Direction" : "X"},
			{"Name" : "latch_0", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "15", "SubInstance" : "storeLast_U0", "Port" : "latch_0"}]},
			{"Name" : "latch_1", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "15", "SubInstance" : "storeLast_U0", "Port" : "latch_1"}]},
			{"Name" : "latch_2", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "15", "SubInstance" : "storeLast_U0", "Port" : "latch_2"}]},
			{"Name" : "latch_3", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "15", "SubInstance" : "storeLast_U0", "Port" : "latch_3"}]},
			{"Name" : "latch_4", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "15", "SubInstance" : "storeLast_U0", "Port" : "latch_4"}]},
			{"Name" : "latch_5", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "15", "SubInstance" : "storeLast_U0", "Port" : "latch_5"}]},
			{"Name" : "latch_6", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "15", "SubInstance" : "storeLast_U0", "Port" : "latch_6"}]},
			{"Name" : "latch_7", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "15", "SubInstance" : "storeLast_U0", "Port" : "latch_7"}]},
			{"Name" : "latch_8", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "15", "SubInstance" : "storeLast_U0", "Port" : "latch_8"}]},
			{"Name" : "latch_9", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "15", "SubInstance" : "storeLast_U0", "Port" : "latch_9"}]},
			{"Name" : "latch_10", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "15", "SubInstance" : "storeLast_U0", "Port" : "latch_10"}]},
			{"Name" : "latch_11", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "15", "SubInstance" : "storeLast_U0", "Port" : "latch_11"}]},
			{"Name" : "latch_12", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "15", "SubInstance" : "storeLast_U0", "Port" : "latch_12"}]},
			{"Name" : "latch_13", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "15", "SubInstance" : "storeLast_U0", "Port" : "latch_13"}]},
			{"Name" : "latch_14", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "15", "SubInstance" : "storeLast_U0", "Port" : "latch_14"}]},
			{"Name" : "latch_15", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "15", "SubInstance" : "storeLast_U0", "Port" : "latch_15"}]},
			{"Name" : "inStrm_V_data_V", "Type" : "Axis", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "2", "SubInstance" : "dupStrm_U0", "Port" : "inStrm_V_data_V"}]},
			{"Name" : "inStrm_V_keep_V", "Type" : "Axis", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "2", "SubInstance" : "dupStrm_U0", "Port" : "inStrm_V_keep_V"}]},
			{"Name" : "inStrm_V_strb_V", "Type" : "Axis", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "2", "SubInstance" : "dupStrm_U0", "Port" : "inStrm_V_strb_V"}]},
			{"Name" : "inStrm_V_last_V", "Type" : "Axis", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "2", "SubInstance" : "dupStrm_U0", "Port" : "inStrm_V_last_V"}]},
			{"Name" : "outStrm_V_data_V", "Type" : "Axis", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "8", "SubInstance" : "writePacket_U0", "Port" : "outStrm_V_data_V"}]},
			{"Name" : "outStrm_V_keep_V", "Type" : "Axis", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "8", "SubInstance" : "writePacket_U0", "Port" : "outStrm_V_keep_V"}]},
			{"Name" : "outStrm_V_strb_V", "Type" : "Axis", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "8", "SubInstance" : "writePacket_U0", "Port" : "outStrm_V_strb_V"}]},
			{"Name" : "outStrm_V_last_V", "Type" : "Axis", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "8", "SubInstance" : "writePacket_U0", "Port" : "outStrm_V_last_V"}]}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.control_s_axi_U", "Parent" : "0"},
	{"ID" : "2", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.dupStrm_U0", "Parent" : "0", "Child" : ["3", "4", "5", "6", "7"],
		"CDFG" : "dupStrm",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "1",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "1",
		"Port" : [
			{"Name" : "inStrm_V_data_V", "Type" : "Axis", "Direction" : "I"},
			{"Name" : "inStrm_V_keep_V", "Type" : "Axis", "Direction" : "I"},
			{"Name" : "inStrm_V_strb_V", "Type" : "Axis", "Direction" : "I"},
			{"Name" : "inStrm_V_last_V", "Type" : "Axis", "Direction" : "I"},
			{"Name" : "dup2Strm4", "Type" : "Fifo", "Direction" : "O", "DependentProc" : "8", "DependentChan" : "17", "DependentChanDepth" : "32", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "dup2Strm4_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "dup3Strm3", "Type" : "Fifo", "Direction" : "O", "DependentProc" : "15", "DependentChan" : "18", "DependentChanDepth" : "32", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "dup3Strm3_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "keepStrm5", "Type" : "Fifo", "Direction" : "O", "DependentProc" : "8", "DependentChan" : "19", "DependentChanDepth" : "32", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "keepStrm5_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "LOOP_DUP_STRM", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter0", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "1"}}]},
	{"ID" : "3", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.dupStrm_U0.flow_control_loop_pipe_U", "Parent" : "2"},
	{"ID" : "4", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.dupStrm_U0.regslice_both_inStrm_V_data_V_U", "Parent" : "2"},
	{"ID" : "5", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.dupStrm_U0.regslice_both_inStrm_V_keep_V_U", "Parent" : "2"},
	{"ID" : "6", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.dupStrm_U0.regslice_both_inStrm_V_strb_V_U", "Parent" : "2"},
	{"ID" : "7", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.dupStrm_U0.regslice_both_inStrm_V_last_V_U", "Parent" : "2"},
	{"ID" : "8", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.writePacket_U0", "Parent" : "0", "Child" : ["9", "11", "12", "13", "14"],
		"CDFG" : "writePacket",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"StartSource" : "2",
		"StartFifo" : "start_for_writePacket_U0_U",
		"Port" : [
			{"Name" : "dup2Strm4", "Type" : "Fifo", "Direction" : "I", "DependentProc" : "2", "DependentChan" : "17", "DependentChanDepth" : "32", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "9", "SubInstance" : "grp_writePacket_Pipeline_PACKET_EMIT_fu_76", "Port" : "dup2Strm4", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "keepStrm5", "Type" : "Fifo", "Direction" : "I", "DependentProc" : "2", "DependentChan" : "19", "DependentChanDepth" : "32", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "9", "SubInstance" : "grp_writePacket_Pipeline_PACKET_EMIT_fu_76", "Port" : "keepStrm5", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "outStrm_V_data_V", "Type" : "Axis", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "9", "SubInstance" : "grp_writePacket_Pipeline_PACKET_EMIT_fu_76", "Port" : "outStrm_V_data_V", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "outStrm_V_keep_V", "Type" : "Axis", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "9", "SubInstance" : "grp_writePacket_Pipeline_PACKET_EMIT_fu_76", "Port" : "outStrm_V_keep_V", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "outStrm_V_strb_V", "Type" : "Axis", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "9", "SubInstance" : "grp_writePacket_Pipeline_PACKET_EMIT_fu_76", "Port" : "outStrm_V_strb_V", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "outStrm_V_last_V", "Type" : "Axis", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "9", "SubInstance" : "grp_writePacket_Pipeline_PACKET_EMIT_fu_76", "Port" : "outStrm_V_last_V", "Inst_start_state" : "2", "Inst_end_state" : "3"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_198_1", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "5", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state4"], "QuitState" : ["ap_ST_fsm_state2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_state5"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "9", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.writePacket_U0.grp_writePacket_Pipeline_PACKET_EMIT_fu_76", "Parent" : "8", "Child" : ["10"],
		"CDFG" : "writePacket_Pipeline_PACKET_EMIT",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"Port" : [
			{"Name" : "last", "Type" : "None", "Direction" : "I"},
			{"Name" : "nextState", "Type" : "None", "Direction" : "I"},
			{"Name" : "num_pkt", "Type" : "None", "Direction" : "I"},
			{"Name" : "outStrm_V_data_V", "Type" : "Axis", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "outStrm_TDATA_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "outStrm_V_keep_V", "Type" : "Axis", "Direction" : "O"},
			{"Name" : "outStrm_V_strb_V", "Type" : "Axis", "Direction" : "O"},
			{"Name" : "outStrm_V_last_V", "Type" : "Axis", "Direction" : "O"},
			{"Name" : "dup2Strm4", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "dup2Strm4_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "keepStrm5", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "keepStrm5_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "last_1_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "nextState_1_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "num_pkt_1_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "PACKET_EMIT", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "10", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.writePacket_U0.grp_writePacket_Pipeline_PACKET_EMIT_fu_76.flow_control_loop_pipe_sequential_init_U", "Parent" : "9"},
	{"ID" : "11", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.writePacket_U0.regslice_both_outStrm_V_data_V_U", "Parent" : "8"},
	{"ID" : "12", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.writePacket_U0.regslice_both_outStrm_V_keep_V_U", "Parent" : "8"},
	{"ID" : "13", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.writePacket_U0.regslice_both_outStrm_V_strb_V_U", "Parent" : "8"},
	{"ID" : "14", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.writePacket_U0.regslice_both_outStrm_V_last_V_U", "Parent" : "8"},
	{"ID" : "15", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.storeLast_U0", "Parent" : "0", "Child" : ["16"],
		"CDFG" : "storeLast",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "1",
		"StartSource" : "2",
		"StartFifo" : "start_for_storeLast_U0_U",
		"Port" : [
			{"Name" : "dup3Strm3", "Type" : "Fifo", "Direction" : "I", "DependentProc" : "2", "DependentChan" : "18", "DependentChanDepth" : "32", "DependentChanType" : "0"},
			{"Name" : "latch_0", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "latch_1", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "latch_2", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "latch_3", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "latch_4", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "latch_5", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "latch_6", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "latch_7", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "latch_8", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "latch_9", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "latch_10", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "latch_11", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "latch_12", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "latch_13", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "latch_14", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "latch_15", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_477_1", "PipelineType" : "NotSupport"}]},
	{"ID" : "16", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.storeLast_U0.flow_control_loop_pipe_U", "Parent" : "15"},
	{"ID" : "17", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.dup2Strm_U", "Parent" : "0"},
	{"ID" : "18", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.dup3Strm_U", "Parent" : "0"},
	{"ID" : "19", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.keepStrm_U", "Parent" : "0"},
	{"ID" : "20", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.start_for_writePacket_U0_U", "Parent" : "0"},
	{"ID" : "21", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.start_for_storeLast_U0_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	pkt_fwd {
		table_r {Type X LastRead -1 FirstWrite -1}
		udpDestPort {Type X LastRead -1 FirstWrite -1}
		latch_0 {Type O LastRead -1 FirstWrite 0}
		latch_1 {Type O LastRead -1 FirstWrite 0}
		latch_2 {Type O LastRead -1 FirstWrite 0}
		latch_3 {Type O LastRead -1 FirstWrite 0}
		latch_4 {Type O LastRead -1 FirstWrite 0}
		latch_5 {Type O LastRead -1 FirstWrite 0}
		latch_6 {Type O LastRead -1 FirstWrite 0}
		latch_7 {Type O LastRead -1 FirstWrite 0}
		latch_8 {Type O LastRead -1 FirstWrite 0}
		latch_9 {Type O LastRead -1 FirstWrite 0}
		latch_10 {Type O LastRead -1 FirstWrite 0}
		latch_11 {Type O LastRead -1 FirstWrite 0}
		latch_12 {Type O LastRead -1 FirstWrite 0}
		latch_13 {Type O LastRead -1 FirstWrite 0}
		latch_14 {Type O LastRead -1 FirstWrite 0}
		latch_15 {Type O LastRead -1 FirstWrite 0}
		inStrm_V_data_V {Type I LastRead 0 FirstWrite -1}
		inStrm_V_keep_V {Type I LastRead 0 FirstWrite -1}
		inStrm_V_strb_V {Type I LastRead 0 FirstWrite -1}
		inStrm_V_last_V {Type I LastRead 0 FirstWrite -1}
		outStrm_V_data_V {Type O LastRead -1 FirstWrite 1}
		outStrm_V_keep_V {Type O LastRead -1 FirstWrite 1}
		outStrm_V_strb_V {Type O LastRead -1 FirstWrite 1}
		outStrm_V_last_V {Type O LastRead -1 FirstWrite 1}}
	dupStrm {
		inStrm_V_data_V {Type I LastRead 0 FirstWrite -1}
		inStrm_V_keep_V {Type I LastRead 0 FirstWrite -1}
		inStrm_V_strb_V {Type I LastRead 0 FirstWrite -1}
		inStrm_V_last_V {Type I LastRead 0 FirstWrite -1}
		dup2Strm4 {Type O LastRead -1 FirstWrite 1}
		dup3Strm3 {Type O LastRead -1 FirstWrite 1}
		keepStrm5 {Type O LastRead -1 FirstWrite 1}}
	writePacket {
		dup2Strm4 {Type I LastRead 0 FirstWrite -1}
		keepStrm5 {Type I LastRead 1 FirstWrite -1}
		outStrm_V_data_V {Type O LastRead -1 FirstWrite 1}
		outStrm_V_keep_V {Type O LastRead -1 FirstWrite 1}
		outStrm_V_strb_V {Type O LastRead -1 FirstWrite 1}
		outStrm_V_last_V {Type O LastRead -1 FirstWrite 1}}
	writePacket_Pipeline_PACKET_EMIT {
		last {Type I LastRead 0 FirstWrite -1}
		nextState {Type I LastRead 0 FirstWrite -1}
		num_pkt {Type I LastRead 0 FirstWrite -1}
		outStrm_V_data_V {Type O LastRead -1 FirstWrite 1}
		outStrm_V_keep_V {Type O LastRead -1 FirstWrite 1}
		outStrm_V_strb_V {Type O LastRead -1 FirstWrite 1}
		outStrm_V_last_V {Type O LastRead -1 FirstWrite 1}
		dup2Strm4 {Type I LastRead 0 FirstWrite -1}
		keepStrm5 {Type I LastRead 1 FirstWrite -1}
		last_1_out {Type O LastRead -1 FirstWrite 1}
		nextState_1_out {Type O LastRead -1 FirstWrite 1}
		num_pkt_1_out {Type O LastRead -1 FirstWrite 1}}
	storeLast {
		dup3Strm3 {Type I LastRead 0 FirstWrite -1}
		latch_0 {Type O LastRead -1 FirstWrite 0}
		latch_1 {Type O LastRead -1 FirstWrite 0}
		latch_2 {Type O LastRead -1 FirstWrite 0}
		latch_3 {Type O LastRead -1 FirstWrite 0}
		latch_4 {Type O LastRead -1 FirstWrite 0}
		latch_5 {Type O LastRead -1 FirstWrite 0}
		latch_6 {Type O LastRead -1 FirstWrite 0}
		latch_7 {Type O LastRead -1 FirstWrite 0}
		latch_8 {Type O LastRead -1 FirstWrite 0}
		latch_9 {Type O LastRead -1 FirstWrite 0}
		latch_10 {Type O LastRead -1 FirstWrite 0}
		latch_11 {Type O LastRead -1 FirstWrite 0}
		latch_12 {Type O LastRead -1 FirstWrite 0}
		latch_13 {Type O LastRead -1 FirstWrite 0}
		latch_14 {Type O LastRead -1 FirstWrite 0}
		latch_15 {Type O LastRead -1 FirstWrite 0}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "-1", "Max" : "-1"}
	, {"Name" : "Interval", "Min" : "-1", "Max" : "-1"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	inStrm_V_data_V { axis {  { inStrm_TDATA in_data 0 512 } } }
	inStrm_V_keep_V { axis {  { inStrm_TKEEP in_data 0 64 } } }
	inStrm_V_strb_V { axis {  { inStrm_TSTRB in_data 0 64 } } }
	inStrm_V_last_V { axis {  { inStrm_TLAST in_data 0 1 }  { inStrm_TVALID in_vld 0 1 }  { inStrm_TREADY in_acc 1 1 } } }
	outStrm_V_data_V { axis {  { outStrm_TDATA out_data 1 512 } } }
	outStrm_V_keep_V { axis {  { outStrm_TKEEP out_data 1 64 } } }
	outStrm_V_strb_V { axis {  { outStrm_TSTRB out_data 1 64 } } }
	outStrm_V_last_V { axis {  { outStrm_TLAST out_data 1 1 }  { outStrm_TVALID out_vld 1 1 }  { outStrm_TREADY out_acc 0 1 } } }
}

set busDeadlockParameterList { 
}

# RTL port scheduling information:
set fifoSchedulingInfoList { 
}

# RTL bus port read request latency information:
set busReadReqLatencyList { 
}

# RTL bus port write response latency information:
set busWriteResLatencyList { 
}

# RTL array port load latency information:
set memoryLoadLatencyList { 
}
set moduleName pkt_fwd
set isTopModule 1
set isCombinational 0
set isDatapathOnly 0
set isPipelined 1
set pipeline_type dataflow
set FunctionProtocol ap_ctrl_hs
set isOneStateSeq 0
set ProfileFlag 0
set StallSigGenFlag 0
set isEnableWaveformDebug 1
set C_modelName {pkt_fwd}
set C_modelType { void 0 }
set C_modelArgList {
	{ table_r int 16 unused {axi_slave 3}  }
	{ udpDestPort int 16 unused {axi_slave 3}  }
	{ latch_0 int 32 regular {axi_slave 1}  }
	{ latch_1 int 32 regular {axi_slave 1}  }
	{ latch_2 int 32 regular {axi_slave 1}  }
	{ latch_3 int 32 regular {axi_slave 1}  }
	{ latch_4 int 32 regular {axi_slave 1}  }
	{ latch_5 int 32 regular {axi_slave 1}  }
	{ latch_6 int 32 regular {axi_slave 1}  }
	{ latch_7 int 32 regular {axi_slave 1}  }
	{ latch_8 int 32 regular {axi_slave 1}  }
	{ latch_9 int 32 regular {axi_slave 1}  }
	{ latch_10 int 32 regular {axi_slave 1}  }
	{ latch_11 int 32 regular {axi_slave 1}  }
	{ latch_12 int 32 regular {axi_slave 1}  }
	{ latch_13 int 32 regular {axi_slave 1}  }
	{ latch_14 int 32 regular {axi_slave 1}  }
	{ latch_15 int 32 regular {axi_slave 1}  }
	{ inStrm_V_data_V int 512 regular {axi_s 0 volatile  { inStrm Data } }  }
	{ inStrm_V_keep_V int 64 regular {axi_s 0 volatile  { inStrm Keep } }  }
	{ inStrm_V_strb_V int 64 regular {axi_s 0 volatile  { inStrm Strb } }  }
	{ inStrm_V_last_V int 1 regular {axi_s 0 volatile  { inStrm Last } }  }
	{ outStrm_V_data_V int 512 regular {axi_s 1 volatile  { outStrm Data } }  }
	{ outStrm_V_keep_V int 64 regular {axi_s 1 volatile  { outStrm Keep } }  }
	{ outStrm_V_strb_V int 64 regular {axi_s 1 volatile  { outStrm Strb } }  }
	{ outStrm_V_last_V int 1 regular {axi_s 1 volatile  { outStrm Last } }  }
}
set C_modelArgMapList {[ 
	{ "Name" : "table_r", "interface" : "axi_slave", "bundle":"control","type":"ap_memory","bitwidth" : 16, "direction" : "NONE", "offset" : {"in":512}, "offset_end" : {"in":1023}} , 
 	{ "Name" : "udpDestPort", "interface" : "axi_slave", "bundle":"control","type":"ap_memory","bitwidth" : 16, "direction" : "NONE", "offset" : {"in":16}, "offset_end" : {"in":23}} , 
 	{ "Name" : "latch_0", "interface" : "axi_slave", "bundle":"control","type":"ap_vld","bitwidth" : 32, "direction" : "WRITEONLY", "offset" : {"out":24}, "offset_end" : {"out":31}} , 
 	{ "Name" : "latch_1", "interface" : "axi_slave", "bundle":"control","type":"ap_vld","bitwidth" : 32, "direction" : "WRITEONLY", "offset" : {"out":40}, "offset_end" : {"out":47}} , 
 	{ "Name" : "latch_2", "interface" : "axi_slave", "bundle":"control","type":"ap_vld","bitwidth" : 32, "direction" : "WRITEONLY", "offset" : {"out":56}, "offset_end" : {"out":63}} , 
 	{ "Name" : "latch_3", "interface" : "axi_slave", "bundle":"control","type":"ap_vld","bitwidth" : 32, "direction" : "WRITEONLY", "offset" : {"out":72}, "offset_end" : {"out":79}} , 
 	{ "Name" : "latch_4", "interface" : "axi_slave", "bundle":"control","type":"ap_vld","bitwidth" : 32, "direction" : "WRITEONLY", "offset" : {"out":88}, "offset_end" : {"out":95}} , 
 	{ "Name" : "latch_5", "interface" : "axi_slave", "bundle":"control","type":"ap_vld","bitwidth" : 32, "direction" : "WRITEONLY", "offset" : {"out":104}, "offset_end" : {"out":111}} , 
 	{ "Name" : "latch_6", "interface" : "axi_slave", "bundle":"control","type":"ap_vld","bitwidth" : 32, "direction" : "WRITEONLY", "offset" : {"out":120}, "offset_end" : {"out":127}} , 
 	{ "Name" : "latch_7", "interface" : "axi_slave", "bundle":"control","type":"ap_vld","bitwidth" : 32, "direction" : "WRITEONLY", "offset" : {"out":136}, "offset_end" : {"out":143}} , 
 	{ "Name" : "latch_8", "interface" : "axi_slave", "bundle":"control","type":"ap_vld","bitwidth" : 32, "direction" : "WRITEONLY", "offset" : {"out":152}, "offset_end" : {"out":159}} , 
 	{ "Name" : "latch_9", "interface" : "axi_slave", "bundle":"control","type":"ap_vld","bitwidth" : 32, "direction" : "WRITEONLY", "offset" : {"out":168}, "offset_end" : {"out":175}} , 
 	{ "Name" : "latch_10", "interface" : "axi_slave", "bundle":"control","type":"ap_vld","bitwidth" : 32, "direction" : "WRITEONLY", "offset" : {"out":184}, "offset_end" : {"out":191}} , 
 	{ "Name" : "latch_11", "interface" : "axi_slave", "bundle":"control","type":"ap_vld","bitwidth" : 32, "direction" : "WRITEONLY", "offset" : {"out":200}, "offset_end" : {"out":207}} , 
 	{ "Name" : "latch_12", "interface" : "axi_slave", "bundle":"control","type":"ap_vld","bitwidth" : 32, "direction" : "WRITEONLY", "offset" : {"out":216}, "offset_end" : {"out":223}} , 
 	{ "Name" : "latch_13", "interface" : "axi_slave", "bundle":"control","type":"ap_vld","bitwidth" : 32, "direction" : "WRITEONLY", "offset" : {"out":232}, "offset_end" : {"out":239}} , 
 	{ "Name" : "latch_14", "interface" : "axi_slave", "bundle":"control","type":"ap_vld","bitwidth" : 32, "direction" : "WRITEONLY", "offset" : {"out":248}, "offset_end" : {"out":255}} , 
 	{ "Name" : "latch_15", "interface" : "axi_slave", "bundle":"control","type":"ap_vld","bitwidth" : 32, "direction" : "WRITEONLY", "offset" : {"out":264}, "offset_end" : {"out":271}} , 
 	{ "Name" : "inStrm_V_data_V", "interface" : "axis", "bitwidth" : 512, "direction" : "READONLY"} , 
 	{ "Name" : "inStrm_V_keep_V", "interface" : "axis", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "inStrm_V_strb_V", "interface" : "axis", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "inStrm_V_last_V", "interface" : "axis", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "outStrm_V_data_V", "interface" : "axis", "bitwidth" : 512, "direction" : "WRITEONLY"} , 
 	{ "Name" : "outStrm_V_keep_V", "interface" : "axis", "bitwidth" : 64, "direction" : "WRITEONLY"} , 
 	{ "Name" : "outStrm_V_strb_V", "interface" : "axis", "bitwidth" : 64, "direction" : "WRITEONLY"} , 
 	{ "Name" : "outStrm_V_last_V", "interface" : "axis", "bitwidth" : 1, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 35
set portList { 
	{ s_axi_control_AWVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_AWREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_AWADDR sc_in sc_lv 10 signal -1 } 
	{ s_axi_control_WVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_WREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_WDATA sc_in sc_lv 32 signal -1 } 
	{ s_axi_control_WSTRB sc_in sc_lv 4 signal -1 } 
	{ s_axi_control_ARVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_ARREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_ARADDR sc_in sc_lv 10 signal -1 } 
	{ s_axi_control_RVALID sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_RREADY sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_RDATA sc_out sc_lv 32 signal -1 } 
	{ s_axi_control_RRESP sc_out sc_lv 2 signal -1 } 
	{ s_axi_control_BVALID sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_BREADY sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_BRESP sc_out sc_lv 2 signal -1 } 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst_n sc_in sc_logic 1 reset -1 active_low_sync } 
	{ inStrm_TDATA sc_in sc_lv 512 signal 18 } 
	{ inStrm_TKEEP sc_in sc_lv 64 signal 19 } 
	{ inStrm_TSTRB sc_in sc_lv 64 signal 20 } 
	{ inStrm_TLAST sc_in sc_lv 1 signal 21 } 
	{ outStrm_TDATA sc_out sc_lv 512 signal 22 } 
	{ outStrm_TKEEP sc_out sc_lv 64 signal 23 } 
	{ outStrm_TSTRB sc_out sc_lv 64 signal 24 } 
	{ outStrm_TLAST sc_out sc_lv 1 signal 25 } 
	{ inStrm_TVALID sc_in sc_logic 1 invld 21 } 
	{ inStrm_TREADY sc_out sc_logic 1 inacc 21 } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ outStrm_TVALID sc_out sc_logic 1 outvld 25 } 
	{ outStrm_TREADY sc_in sc_logic 1 outacc 25 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
}
set NewPortList {[ 
	{ "name": "s_axi_control_AWADDR", "direction": "in", "datatype": "sc_lv", "bitwidth":10, "type": "signal", "bundle":{"name": "control", "role": "AWADDR" },"address":[{"name":"udpDestPort","role":"data","value":"16"},{"name":"table_r","role":"data","value":"512"}] },
	{ "name": "s_axi_control_AWVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "AWVALID" } },
	{ "name": "s_axi_control_AWREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "AWREADY" } },
	{ "name": "s_axi_control_WVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "WVALID" } },
	{ "name": "s_axi_control_WREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "WREADY" } },
	{ "name": "s_axi_control_WDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "control", "role": "WDATA" } },
	{ "name": "s_axi_control_WSTRB", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "control", "role": "WSTRB" } },
	{ "name": "s_axi_control_ARADDR", "direction": "in", "datatype": "sc_lv", "bitwidth":10, "type": "signal", "bundle":{"name": "control", "role": "ARADDR" },"address":[{"name":"udpDestPort","role":"data","value":"16"},{"name":"latch_0","role":"data","value":"24"}, {"name":"latch_0","role":"valid","value":"28","valid_bit":"0"},{"name":"latch_1","role":"data","value":"40"}, {"name":"latch_1","role":"valid","value":"44","valid_bit":"0"},{"name":"latch_2","role":"data","value":"56"}, {"name":"latch_2","role":"valid","value":"60","valid_bit":"0"},{"name":"latch_3","role":"data","value":"72"}, {"name":"latch_3","role":"valid","value":"76","valid_bit":"0"},{"name":"latch_4","role":"data","value":"88"}, {"name":"latch_4","role":"valid","value":"92","valid_bit":"0"},{"name":"latch_5","role":"data","value":"104"}, {"name":"latch_5","role":"valid","value":"108","valid_bit":"0"},{"name":"latch_6","role":"data","value":"120"}, {"name":"latch_6","role":"valid","value":"124","valid_bit":"0"},{"name":"latch_7","role":"data","value":"136"}, {"name":"latch_7","role":"valid","value":"140","valid_bit":"0"},{"name":"latch_8","role":"data","value":"152"}, {"name":"latch_8","role":"valid","value":"156","valid_bit":"0"},{"name":"latch_9","role":"data","value":"168"}, {"name":"latch_9","role":"valid","value":"172","valid_bit":"0"},{"name":"latch_10","role":"data","value":"184"}, {"name":"latch_10","role":"valid","value":"188","valid_bit":"0"},{"name":"latch_11","role":"data","value":"200"}, {"name":"latch_11","role":"valid","value":"204","valid_bit":"0"},{"name":"latch_12","role":"data","value":"216"}, {"name":"latch_12","role":"valid","value":"220","valid_bit":"0"},{"name":"latch_13","role":"data","value":"232"}, {"name":"latch_13","role":"valid","value":"236","valid_bit":"0"},{"name":"latch_14","role":"data","value":"248"}, {"name":"latch_14","role":"valid","value":"252","valid_bit":"0"},{"name":"latch_15","role":"data","value":"264"}, {"name":"latch_15","role":"valid","value":"268","valid_bit":"0"},{"name":"table_r","role":"data","value":"512"}] },
	{ "name": "s_axi_control_ARVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "ARVALID" } },
	{ "name": "s_axi_control_ARREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "ARREADY" } },
	{ "name": "s_axi_control_RVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "RVALID" } },
	{ "name": "s_axi_control_RREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "RREADY" } },
	{ "name": "s_axi_control_RDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "control", "role": "RDATA" } },
	{ "name": "s_axi_control_RRESP", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "control", "role": "RRESP" } },
	{ "name": "s_axi_control_BVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "BVALID" } },
	{ "name": "s_axi_control_BREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "BREADY" } },
	{ "name": "s_axi_control_BRESP", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "control", "role": "BRESP" } }, 
 	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst_n", "role": "default" }} , 
 	{ "name": "inStrm_TDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":512, "type": "signal", "bundle":{"name": "inStrm_V_data_V", "role": "default" }} , 
 	{ "name": "inStrm_TKEEP", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "inStrm_V_keep_V", "role": "default" }} , 
 	{ "name": "inStrm_TSTRB", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "inStrm_V_strb_V", "role": "default" }} , 
 	{ "name": "inStrm_TLAST", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "inStrm_V_last_V", "role": "default" }} , 
 	{ "name": "outStrm_TDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":512, "type": "signal", "bundle":{"name": "outStrm_V_data_V", "role": "default" }} , 
 	{ "name": "outStrm_TKEEP", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "outStrm_V_keep_V", "role": "default" }} , 
 	{ "name": "outStrm_TSTRB", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "outStrm_V_strb_V", "role": "default" }} , 
 	{ "name": "outStrm_TLAST", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "outStrm_V_last_V", "role": "default" }} , 
 	{ "name": "inStrm_TVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "invld", "bundle":{"name": "inStrm_V_last_V", "role": "default" }} , 
 	{ "name": "inStrm_TREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "inacc", "bundle":{"name": "inStrm_V_last_V", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "outStrm_TVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "outStrm_V_last_V", "role": "default" }} , 
 	{ "name": "outStrm_TREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "outacc", "bundle":{"name": "outStrm_V_last_V", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "2", "8", "15", "17", "18", "19", "20", "21"],
		"CDFG" : "pkt_fwd",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "Dataflow", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "1",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "1",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"InputProcess" : [
			{"ID" : "2", "Name" : "dupStrm_U0"}],
		"OutputProcess" : [
			{"ID" : "8", "Name" : "writePacket_U0"},
			{"ID" : "15", "Name" : "storeLast_U0"}],
		"Port" : [
			{"Name" : "table_r", "Type" : "Memory", "Direction" : "X"},
			{"Name" : "udpDestPort", "Type" : "Memory", "Direction" : "X"},
			{"Name" : "latch_0", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "15", "SubInstance" : "storeLast_U0", "Port" : "latch_0"}]},
			{"Name" : "latch_1", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "15", "SubInstance" : "storeLast_U0", "Port" : "latch_1"}]},
			{"Name" : "latch_2", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "15", "SubInstance" : "storeLast_U0", "Port" : "latch_2"}]},
			{"Name" : "latch_3", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "15", "SubInstance" : "storeLast_U0", "Port" : "latch_3"}]},
			{"Name" : "latch_4", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "15", "SubInstance" : "storeLast_U0", "Port" : "latch_4"}]},
			{"Name" : "latch_5", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "15", "SubInstance" : "storeLast_U0", "Port" : "latch_5"}]},
			{"Name" : "latch_6", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "15", "SubInstance" : "storeLast_U0", "Port" : "latch_6"}]},
			{"Name" : "latch_7", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "15", "SubInstance" : "storeLast_U0", "Port" : "latch_7"}]},
			{"Name" : "latch_8", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "15", "SubInstance" : "storeLast_U0", "Port" : "latch_8"}]},
			{"Name" : "latch_9", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "15", "SubInstance" : "storeLast_U0", "Port" : "latch_9"}]},
			{"Name" : "latch_10", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "15", "SubInstance" : "storeLast_U0", "Port" : "latch_10"}]},
			{"Name" : "latch_11", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "15", "SubInstance" : "storeLast_U0", "Port" : "latch_11"}]},
			{"Name" : "latch_12", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "15", "SubInstance" : "storeLast_U0", "Port" : "latch_12"}]},
			{"Name" : "latch_13", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "15", "SubInstance" : "storeLast_U0", "Port" : "latch_13"}]},
			{"Name" : "latch_14", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "15", "SubInstance" : "storeLast_U0", "Port" : "latch_14"}]},
			{"Name" : "latch_15", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "15", "SubInstance" : "storeLast_U0", "Port" : "latch_15"}]},
			{"Name" : "inStrm_V_data_V", "Type" : "Axis", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "2", "SubInstance" : "dupStrm_U0", "Port" : "inStrm_V_data_V"}]},
			{"Name" : "inStrm_V_keep_V", "Type" : "Axis", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "2", "SubInstance" : "dupStrm_U0", "Port" : "inStrm_V_keep_V"}]},
			{"Name" : "inStrm_V_strb_V", "Type" : "Axis", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "2", "SubInstance" : "dupStrm_U0", "Port" : "inStrm_V_strb_V"}]},
			{"Name" : "inStrm_V_last_V", "Type" : "Axis", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "2", "SubInstance" : "dupStrm_U0", "Port" : "inStrm_V_last_V"}]},
			{"Name" : "outStrm_V_data_V", "Type" : "Axis", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "8", "SubInstance" : "writePacket_U0", "Port" : "outStrm_V_data_V"}]},
			{"Name" : "outStrm_V_keep_V", "Type" : "Axis", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "8", "SubInstance" : "writePacket_U0", "Port" : "outStrm_V_keep_V"}]},
			{"Name" : "outStrm_V_strb_V", "Type" : "Axis", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "8", "SubInstance" : "writePacket_U0", "Port" : "outStrm_V_strb_V"}]},
			{"Name" : "outStrm_V_last_V", "Type" : "Axis", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "8", "SubInstance" : "writePacket_U0", "Port" : "outStrm_V_last_V"}]}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.control_s_axi_U", "Parent" : "0"},
	{"ID" : "2", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.dupStrm_U0", "Parent" : "0", "Child" : ["3", "4", "5", "6", "7"],
		"CDFG" : "dupStrm",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "1",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "1",
		"Port" : [
			{"Name" : "inStrm_V_data_V", "Type" : "Axis", "Direction" : "I"},
			{"Name" : "inStrm_V_keep_V", "Type" : "Axis", "Direction" : "I"},
			{"Name" : "inStrm_V_strb_V", "Type" : "Axis", "Direction" : "I"},
			{"Name" : "inStrm_V_last_V", "Type" : "Axis", "Direction" : "I"},
			{"Name" : "dup2Strm4", "Type" : "Fifo", "Direction" : "O", "DependentProc" : "8", "DependentChan" : "17", "DependentChanDepth" : "32", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "dup2Strm4_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "dup3Strm3", "Type" : "Fifo", "Direction" : "O", "DependentProc" : "15", "DependentChan" : "18", "DependentChanDepth" : "32", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "dup3Strm3_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "keepStrm5", "Type" : "Fifo", "Direction" : "O", "DependentProc" : "8", "DependentChan" : "19", "DependentChanDepth" : "32", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "keepStrm5_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "LOOP_DUP_STRM", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter0", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "1"}}]},
	{"ID" : "3", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.dupStrm_U0.flow_control_loop_pipe_U", "Parent" : "2"},
	{"ID" : "4", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.dupStrm_U0.regslice_both_inStrm_V_data_V_U", "Parent" : "2"},
	{"ID" : "5", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.dupStrm_U0.regslice_both_inStrm_V_keep_V_U", "Parent" : "2"},
	{"ID" : "6", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.dupStrm_U0.regslice_both_inStrm_V_strb_V_U", "Parent" : "2"},
	{"ID" : "7", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.dupStrm_U0.regslice_both_inStrm_V_last_V_U", "Parent" : "2"},
	{"ID" : "8", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.writePacket_U0", "Parent" : "0", "Child" : ["9", "11", "12", "13", "14"],
		"CDFG" : "writePacket",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"StartSource" : "2",
		"StartFifo" : "start_for_writePacket_U0_U",
		"Port" : [
			{"Name" : "dup2Strm4", "Type" : "Fifo", "Direction" : "I", "DependentProc" : "2", "DependentChan" : "17", "DependentChanDepth" : "32", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "9", "SubInstance" : "grp_writePacket_Pipeline_PACKET_EMIT_fu_76", "Port" : "dup2Strm4", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "keepStrm5", "Type" : "Fifo", "Direction" : "I", "DependentProc" : "2", "DependentChan" : "19", "DependentChanDepth" : "32", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "9", "SubInstance" : "grp_writePacket_Pipeline_PACKET_EMIT_fu_76", "Port" : "keepStrm5", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "outStrm_V_data_V", "Type" : "Axis", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "9", "SubInstance" : "grp_writePacket_Pipeline_PACKET_EMIT_fu_76", "Port" : "outStrm_V_data_V", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "outStrm_V_keep_V", "Type" : "Axis", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "9", "SubInstance" : "grp_writePacket_Pipeline_PACKET_EMIT_fu_76", "Port" : "outStrm_V_keep_V", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "outStrm_V_strb_V", "Type" : "Axis", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "9", "SubInstance" : "grp_writePacket_Pipeline_PACKET_EMIT_fu_76", "Port" : "outStrm_V_strb_V", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "outStrm_V_last_V", "Type" : "Axis", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "9", "SubInstance" : "grp_writePacket_Pipeline_PACKET_EMIT_fu_76", "Port" : "outStrm_V_last_V", "Inst_start_state" : "2", "Inst_end_state" : "3"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_198_1", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "5", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state4"], "QuitState" : ["ap_ST_fsm_state2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_state5"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "9", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.writePacket_U0.grp_writePacket_Pipeline_PACKET_EMIT_fu_76", "Parent" : "8", "Child" : ["10"],
		"CDFG" : "writePacket_Pipeline_PACKET_EMIT",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"Port" : [
			{"Name" : "last", "Type" : "None", "Direction" : "I"},
			{"Name" : "nextState", "Type" : "None", "Direction" : "I"},
			{"Name" : "num_pkt", "Type" : "None", "Direction" : "I"},
			{"Name" : "outStrm_V_data_V", "Type" : "Axis", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "outStrm_TDATA_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "outStrm_V_keep_V", "Type" : "Axis", "Direction" : "O"},
			{"Name" : "outStrm_V_strb_V", "Type" : "Axis", "Direction" : "O"},
			{"Name" : "outStrm_V_last_V", "Type" : "Axis", "Direction" : "O"},
			{"Name" : "dup2Strm4", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "dup2Strm4_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "keepStrm5", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "keepStrm5_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "last_1_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "nextState_1_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "num_pkt_1_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "PACKET_EMIT", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "10", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.writePacket_U0.grp_writePacket_Pipeline_PACKET_EMIT_fu_76.flow_control_loop_pipe_sequential_init_U", "Parent" : "9"},
	{"ID" : "11", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.writePacket_U0.regslice_both_outStrm_V_data_V_U", "Parent" : "8"},
	{"ID" : "12", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.writePacket_U0.regslice_both_outStrm_V_keep_V_U", "Parent" : "8"},
	{"ID" : "13", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.writePacket_U0.regslice_both_outStrm_V_strb_V_U", "Parent" : "8"},
	{"ID" : "14", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.writePacket_U0.regslice_both_outStrm_V_last_V_U", "Parent" : "8"},
	{"ID" : "15", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.storeLast_U0", "Parent" : "0", "Child" : ["16"],
		"CDFG" : "storeLast",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "1",
		"StartSource" : "2",
		"StartFifo" : "start_for_storeLast_U0_U",
		"Port" : [
			{"Name" : "dup3Strm3", "Type" : "Fifo", "Direction" : "I", "DependentProc" : "2", "DependentChan" : "18", "DependentChanDepth" : "32", "DependentChanType" : "0"},
			{"Name" : "latch_0", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "latch_1", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "latch_2", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "latch_3", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "latch_4", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "latch_5", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "latch_6", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "latch_7", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "latch_8", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "latch_9", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "latch_10", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "latch_11", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "latch_12", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "latch_13", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "latch_14", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "latch_15", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_477_1", "PipelineType" : "NotSupport"}]},
	{"ID" : "16", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.storeLast_U0.flow_control_loop_pipe_U", "Parent" : "15"},
	{"ID" : "17", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.dup2Strm_U", "Parent" : "0"},
	{"ID" : "18", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.dup3Strm_U", "Parent" : "0"},
	{"ID" : "19", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.keepStrm_U", "Parent" : "0"},
	{"ID" : "20", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.start_for_writePacket_U0_U", "Parent" : "0"},
	{"ID" : "21", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.start_for_storeLast_U0_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	pkt_fwd {
		table_r {Type X LastRead -1 FirstWrite -1}
		udpDestPort {Type X LastRead -1 FirstWrite -1}
		latch_0 {Type O LastRead -1 FirstWrite 0}
		latch_1 {Type O LastRead -1 FirstWrite 0}
		latch_2 {Type O LastRead -1 FirstWrite 0}
		latch_3 {Type O LastRead -1 FirstWrite 0}
		latch_4 {Type O LastRead -1 FirstWrite 0}
		latch_5 {Type O LastRead -1 FirstWrite 0}
		latch_6 {Type O LastRead -1 FirstWrite 0}
		latch_7 {Type O LastRead -1 FirstWrite 0}
		latch_8 {Type O LastRead -1 FirstWrite 0}
		latch_9 {Type O LastRead -1 FirstWrite 0}
		latch_10 {Type O LastRead -1 FirstWrite 0}
		latch_11 {Type O LastRead -1 FirstWrite 0}
		latch_12 {Type O LastRead -1 FirstWrite 0}
		latch_13 {Type O LastRead -1 FirstWrite 0}
		latch_14 {Type O LastRead -1 FirstWrite 0}
		latch_15 {Type O LastRead -1 FirstWrite 0}
		inStrm_V_data_V {Type I LastRead 0 FirstWrite -1}
		inStrm_V_keep_V {Type I LastRead 0 FirstWrite -1}
		inStrm_V_strb_V {Type I LastRead 0 FirstWrite -1}
		inStrm_V_last_V {Type I LastRead 0 FirstWrite -1}
		outStrm_V_data_V {Type O LastRead -1 FirstWrite 1}
		outStrm_V_keep_V {Type O LastRead -1 FirstWrite 1}
		outStrm_V_strb_V {Type O LastRead -1 FirstWrite 1}
		outStrm_V_last_V {Type O LastRead -1 FirstWrite 1}}
	dupStrm {
		inStrm_V_data_V {Type I LastRead 0 FirstWrite -1}
		inStrm_V_keep_V {Type I LastRead 0 FirstWrite -1}
		inStrm_V_strb_V {Type I LastRead 0 FirstWrite -1}
		inStrm_V_last_V {Type I LastRead 0 FirstWrite -1}
		dup2Strm4 {Type O LastRead -1 FirstWrite 1}
		dup3Strm3 {Type O LastRead -1 FirstWrite 1}
		keepStrm5 {Type O LastRead -1 FirstWrite 1}}
	writePacket {
		dup2Strm4 {Type I LastRead 0 FirstWrite -1}
		keepStrm5 {Type I LastRead 1 FirstWrite -1}
		outStrm_V_data_V {Type O LastRead -1 FirstWrite 1}
		outStrm_V_keep_V {Type O LastRead -1 FirstWrite 1}
		outStrm_V_strb_V {Type O LastRead -1 FirstWrite 1}
		outStrm_V_last_V {Type O LastRead -1 FirstWrite 1}}
	writePacket_Pipeline_PACKET_EMIT {
		last {Type I LastRead 0 FirstWrite -1}
		nextState {Type I LastRead 0 FirstWrite -1}
		num_pkt {Type I LastRead 0 FirstWrite -1}
		outStrm_V_data_V {Type O LastRead -1 FirstWrite 1}
		outStrm_V_keep_V {Type O LastRead -1 FirstWrite 1}
		outStrm_V_strb_V {Type O LastRead -1 FirstWrite 1}
		outStrm_V_last_V {Type O LastRead -1 FirstWrite 1}
		dup2Strm4 {Type I LastRead 0 FirstWrite -1}
		keepStrm5 {Type I LastRead 1 FirstWrite -1}
		last_1_out {Type O LastRead -1 FirstWrite 1}
		nextState_1_out {Type O LastRead -1 FirstWrite 1}
		num_pkt_1_out {Type O LastRead -1 FirstWrite 1}}
	storeLast {
		dup3Strm3 {Type I LastRead 0 FirstWrite -1}
		latch_0 {Type O LastRead -1 FirstWrite 0}
		latch_1 {Type O LastRead -1 FirstWrite 0}
		latch_2 {Type O LastRead -1 FirstWrite 0}
		latch_3 {Type O LastRead -1 FirstWrite 0}
		latch_4 {Type O LastRead -1 FirstWrite 0}
		latch_5 {Type O LastRead -1 FirstWrite 0}
		latch_6 {Type O LastRead -1 FirstWrite 0}
		latch_7 {Type O LastRead -1 FirstWrite 0}
		latch_8 {Type O LastRead -1 FirstWrite 0}
		latch_9 {Type O LastRead -1 FirstWrite 0}
		latch_10 {Type O LastRead -1 FirstWrite 0}
		latch_11 {Type O LastRead -1 FirstWrite 0}
		latch_12 {Type O LastRead -1 FirstWrite 0}
		latch_13 {Type O LastRead -1 FirstWrite 0}
		latch_14 {Type O LastRead -1 FirstWrite 0}
		latch_15 {Type O LastRead -1 FirstWrite 0}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "-1", "Max" : "-1"}
	, {"Name" : "Interval", "Min" : "-1", "Max" : "-1"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	inStrm_V_data_V { axis {  { inStrm_TDATA in_data 0 512 } } }
	inStrm_V_keep_V { axis {  { inStrm_TKEEP in_data 0 64 } } }
	inStrm_V_strb_V { axis {  { inStrm_TSTRB in_data 0 64 } } }
	inStrm_V_last_V { axis {  { inStrm_TLAST in_data 0 1 }  { inStrm_TVALID in_vld 0 1 }  { inStrm_TREADY in_acc 1 1 } } }
	outStrm_V_data_V { axis {  { outStrm_TDATA out_data 1 512 } } }
	outStrm_V_keep_V { axis {  { outStrm_TKEEP out_data 1 64 } } }
	outStrm_V_strb_V { axis {  { outStrm_TSTRB out_data 1 64 } } }
	outStrm_V_last_V { axis {  { outStrm_TLAST out_data 1 1 }  { outStrm_TVALID out_vld 1 1 }  { outStrm_TREADY out_acc 0 1 } } }
}

set busDeadlockParameterList { 
}

# RTL port scheduling information:
set fifoSchedulingInfoList { 
}

# RTL bus port read request latency information:
set busReadReqLatencyList { 
}

# RTL bus port write response latency information:
set busWriteResLatencyList { 
}

# RTL array port load latency information:
set memoryLoadLatencyList { 
}
