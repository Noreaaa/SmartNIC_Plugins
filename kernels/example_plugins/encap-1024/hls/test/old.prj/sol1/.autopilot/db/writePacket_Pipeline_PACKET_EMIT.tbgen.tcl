set moduleName writePacket_Pipeline_PACKET_EMIT
set isTopModule 0
set isCombinational 0
set isDatapathOnly 0
set isPipelined 1
set pipeline_type none
set FunctionProtocol ap_ctrl_hs
set isOneStateSeq 0
set ProfileFlag 0
set StallSigGenFlag 0
set isEnableWaveformDebug 1
set C_modelName {writePacket_Pipeline_PACKET_EMIT}
set C_modelType { void 0 }
set C_modelArgList {
	{ last int 1 regular  }
	{ nextState int 32 regular  }
	{ num_pkt int 32 regular  }
	{ outStrm_V_data_V int 512 regular {axi_s 1 volatile  { outStrm Data } }  }
	{ outStrm_V_keep_V int 64 regular {axi_s 1 volatile  { outStrm Keep } }  }
	{ outStrm_V_strb_V int 64 regular {axi_s 1 volatile  { outStrm Strb } }  }
	{ outStrm_V_last_V int 1 regular {axi_s 1 volatile  { outStrm Last } }  }
	{ dup2Strm4 int 513 regular {fifo 0 volatile }  }
	{ keepStrm5 int 64 regular {fifo 0 volatile }  }
	{ last_1_out int 1 regular {pointer 1}  }
	{ nextState_1_out int 32 regular {pointer 1}  }
	{ num_pkt_1_out int 32 regular {pointer 1}  }
}
set C_modelArgMapList {[ 
	{ "Name" : "last", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "nextState", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "num_pkt", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "outStrm_V_data_V", "interface" : "axis", "bitwidth" : 512, "direction" : "WRITEONLY"} , 
 	{ "Name" : "outStrm_V_keep_V", "interface" : "axis", "bitwidth" : 64, "direction" : "WRITEONLY"} , 
 	{ "Name" : "outStrm_V_strb_V", "interface" : "axis", "bitwidth" : 64, "direction" : "WRITEONLY"} , 
 	{ "Name" : "outStrm_V_last_V", "interface" : "axis", "bitwidth" : 1, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dup2Strm4", "interface" : "fifo", "bitwidth" : 513, "direction" : "READONLY"} , 
 	{ "Name" : "keepStrm5", "interface" : "fifo", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "last_1_out", "interface" : "wire", "bitwidth" : 1, "direction" : "WRITEONLY"} , 
 	{ "Name" : "nextState_1_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "num_pkt_1_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 27
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ dup2Strm4_dout sc_in sc_lv 513 signal 7 } 
	{ dup2Strm4_empty_n sc_in sc_logic 1 signal 7 } 
	{ dup2Strm4_read sc_out sc_logic 1 signal 7 } 
	{ keepStrm5_dout sc_in sc_lv 64 signal 8 } 
	{ keepStrm5_empty_n sc_in sc_logic 1 signal 8 } 
	{ keepStrm5_read sc_out sc_logic 1 signal 8 } 
	{ outStrm_TREADY sc_in sc_logic 1 outacc 3 } 
	{ last sc_in sc_lv 1 signal 0 } 
	{ nextState sc_in sc_lv 32 signal 1 } 
	{ num_pkt sc_in sc_lv 32 signal 2 } 
	{ outStrm_TDATA sc_out sc_lv 512 signal 3 } 
	{ outStrm_TVALID sc_out sc_logic 1 outvld 6 } 
	{ outStrm_TKEEP sc_out sc_lv 64 signal 4 } 
	{ outStrm_TSTRB sc_out sc_lv 64 signal 5 } 
	{ outStrm_TLAST sc_out sc_lv 1 signal 6 } 
	{ last_1_out sc_out sc_lv 1 signal 9 } 
	{ last_1_out_ap_vld sc_out sc_logic 1 outvld 9 } 
	{ nextState_1_out sc_out sc_lv 32 signal 10 } 
	{ nextState_1_out_ap_vld sc_out sc_logic 1 outvld 10 } 
	{ num_pkt_1_out sc_out sc_lv 32 signal 11 } 
	{ num_pkt_1_out_ap_vld sc_out sc_logic 1 outvld 11 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "dup2Strm4_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":513, "type": "signal", "bundle":{"name": "dup2Strm4", "role": "dout" }} , 
 	{ "name": "dup2Strm4_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dup2Strm4", "role": "empty_n" }} , 
 	{ "name": "dup2Strm4_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dup2Strm4", "role": "read" }} , 
 	{ "name": "keepStrm5_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "keepStrm5", "role": "dout" }} , 
 	{ "name": "keepStrm5_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "keepStrm5", "role": "empty_n" }} , 
 	{ "name": "keepStrm5_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "keepStrm5", "role": "read" }} , 
 	{ "name": "outStrm_TREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "outacc", "bundle":{"name": "outStrm_V_data_V", "role": "default" }} , 
 	{ "name": "last", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "last", "role": "default" }} , 
 	{ "name": "nextState", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "nextState", "role": "default" }} , 
 	{ "name": "num_pkt", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "num_pkt", "role": "default" }} , 
 	{ "name": "outStrm_TDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":512, "type": "signal", "bundle":{"name": "outStrm_V_data_V", "role": "default" }} , 
 	{ "name": "outStrm_TVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "outStrm_V_last_V", "role": "default" }} , 
 	{ "name": "outStrm_TKEEP", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "outStrm_V_keep_V", "role": "default" }} , 
 	{ "name": "outStrm_TSTRB", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "outStrm_V_strb_V", "role": "default" }} , 
 	{ "name": "outStrm_TLAST", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "outStrm_V_last_V", "role": "default" }} , 
 	{ "name": "last_1_out", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "last_1_out", "role": "default" }} , 
 	{ "name": "last_1_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "last_1_out", "role": "ap_vld" }} , 
 	{ "name": "nextState_1_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "nextState_1_out", "role": "default" }} , 
 	{ "name": "nextState_1_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "nextState_1_out", "role": "ap_vld" }} , 
 	{ "name": "num_pkt_1_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "num_pkt_1_out", "role": "default" }} , 
 	{ "name": "num_pkt_1_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "num_pkt_1_out", "role": "ap_vld" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1"],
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
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.flow_control_loop_pipe_sequential_init_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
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
		num_pkt_1_out {Type O LastRead -1 FirstWrite 1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "-1", "Max" : "-1"}
	, {"Name" : "Interval", "Min" : "-1", "Max" : "-1"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	last { ap_none {  { last in_data 0 1 } } }
	nextState { ap_none {  { nextState in_data 0 32 } } }
	num_pkt { ap_none {  { num_pkt in_data 0 32 } } }
	outStrm_V_data_V { axis {  { outStrm_TREADY out_acc 0 1 }  { outStrm_TDATA out_data 1 512 } } }
	outStrm_V_keep_V { axis {  { outStrm_TKEEP out_data 1 64 } } }
	outStrm_V_strb_V { axis {  { outStrm_TSTRB out_data 1 64 } } }
	outStrm_V_last_V { axis {  { outStrm_TVALID out_vld 1 1 }  { outStrm_TLAST out_data 1 1 } } }
	dup2Strm4 { ap_fifo {  { dup2Strm4_dout fifo_data 0 513 }  { dup2Strm4_empty_n fifo_status 0 1 }  { dup2Strm4_read fifo_update 1 1 } } }
	keepStrm5 { ap_fifo {  { keepStrm5_dout fifo_data 0 64 }  { keepStrm5_empty_n fifo_status 0 1 }  { keepStrm5_read fifo_update 1 1 } } }
	last_1_out { ap_vld {  { last_1_out out_data 1 1 }  { last_1_out_ap_vld out_vld 1 1 } } }
	nextState_1_out { ap_vld {  { nextState_1_out out_data 1 32 }  { nextState_1_out_ap_vld out_vld 1 1 } } }
	num_pkt_1_out { ap_vld {  { num_pkt_1_out out_data 1 32 }  { num_pkt_1_out_ap_vld out_vld 1 1 } } }
}
set moduleName writePacket_Pipeline_PACKET_EMIT
set isTopModule 0
set isCombinational 0
set isDatapathOnly 0
set isPipelined 1
set pipeline_type none
set FunctionProtocol ap_ctrl_hs
set isOneStateSeq 0
set ProfileFlag 0
set StallSigGenFlag 0
set isEnableWaveformDebug 1
set C_modelName {writePacket_Pipeline_PACKET_EMIT}
set C_modelType { void 0 }
set C_modelArgList {
	{ last int 1 regular  }
	{ nextState int 32 regular  }
	{ num_pkt int 32 regular  }
	{ outStrm_V_data_V int 512 regular {axi_s 1 volatile  { outStrm Data } }  }
	{ outStrm_V_keep_V int 64 regular {axi_s 1 volatile  { outStrm Keep } }  }
	{ outStrm_V_strb_V int 64 regular {axi_s 1 volatile  { outStrm Strb } }  }
	{ outStrm_V_last_V int 1 regular {axi_s 1 volatile  { outStrm Last } }  }
	{ dup2Strm4 int 513 regular {fifo 0 volatile }  }
	{ keepStrm5 int 64 regular {fifo 0 volatile }  }
	{ last_1_out int 1 regular {pointer 1}  }
	{ nextState_1_out int 32 regular {pointer 1}  }
	{ num_pkt_1_out int 32 regular {pointer 1}  }
}
set C_modelArgMapList {[ 
	{ "Name" : "last", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "nextState", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "num_pkt", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "outStrm_V_data_V", "interface" : "axis", "bitwidth" : 512, "direction" : "WRITEONLY"} , 
 	{ "Name" : "outStrm_V_keep_V", "interface" : "axis", "bitwidth" : 64, "direction" : "WRITEONLY"} , 
 	{ "Name" : "outStrm_V_strb_V", "interface" : "axis", "bitwidth" : 64, "direction" : "WRITEONLY"} , 
 	{ "Name" : "outStrm_V_last_V", "interface" : "axis", "bitwidth" : 1, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dup2Strm4", "interface" : "fifo", "bitwidth" : 513, "direction" : "READONLY"} , 
 	{ "Name" : "keepStrm5", "interface" : "fifo", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "last_1_out", "interface" : "wire", "bitwidth" : 1, "direction" : "WRITEONLY"} , 
 	{ "Name" : "nextState_1_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "num_pkt_1_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 27
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ dup2Strm4_dout sc_in sc_lv 513 signal 7 } 
	{ dup2Strm4_empty_n sc_in sc_logic 1 signal 7 } 
	{ dup2Strm4_read sc_out sc_logic 1 signal 7 } 
	{ keepStrm5_dout sc_in sc_lv 64 signal 8 } 
	{ keepStrm5_empty_n sc_in sc_logic 1 signal 8 } 
	{ keepStrm5_read sc_out sc_logic 1 signal 8 } 
	{ outStrm_TREADY sc_in sc_logic 1 outacc 3 } 
	{ last sc_in sc_lv 1 signal 0 } 
	{ nextState sc_in sc_lv 32 signal 1 } 
	{ num_pkt sc_in sc_lv 32 signal 2 } 
	{ outStrm_TDATA sc_out sc_lv 512 signal 3 } 
	{ outStrm_TVALID sc_out sc_logic 1 outvld 6 } 
	{ outStrm_TKEEP sc_out sc_lv 64 signal 4 } 
	{ outStrm_TSTRB sc_out sc_lv 64 signal 5 } 
	{ outStrm_TLAST sc_out sc_lv 1 signal 6 } 
	{ last_1_out sc_out sc_lv 1 signal 9 } 
	{ last_1_out_ap_vld sc_out sc_logic 1 outvld 9 } 
	{ nextState_1_out sc_out sc_lv 32 signal 10 } 
	{ nextState_1_out_ap_vld sc_out sc_logic 1 outvld 10 } 
	{ num_pkt_1_out sc_out sc_lv 32 signal 11 } 
	{ num_pkt_1_out_ap_vld sc_out sc_logic 1 outvld 11 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "dup2Strm4_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":513, "type": "signal", "bundle":{"name": "dup2Strm4", "role": "dout" }} , 
 	{ "name": "dup2Strm4_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dup2Strm4", "role": "empty_n" }} , 
 	{ "name": "dup2Strm4_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dup2Strm4", "role": "read" }} , 
 	{ "name": "keepStrm5_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "keepStrm5", "role": "dout" }} , 
 	{ "name": "keepStrm5_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "keepStrm5", "role": "empty_n" }} , 
 	{ "name": "keepStrm5_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "keepStrm5", "role": "read" }} , 
 	{ "name": "outStrm_TREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "outacc", "bundle":{"name": "outStrm_V_data_V", "role": "default" }} , 
 	{ "name": "last", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "last", "role": "default" }} , 
 	{ "name": "nextState", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "nextState", "role": "default" }} , 
 	{ "name": "num_pkt", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "num_pkt", "role": "default" }} , 
 	{ "name": "outStrm_TDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":512, "type": "signal", "bundle":{"name": "outStrm_V_data_V", "role": "default" }} , 
 	{ "name": "outStrm_TVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "outStrm_V_last_V", "role": "default" }} , 
 	{ "name": "outStrm_TKEEP", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "outStrm_V_keep_V", "role": "default" }} , 
 	{ "name": "outStrm_TSTRB", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "outStrm_V_strb_V", "role": "default" }} , 
 	{ "name": "outStrm_TLAST", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "outStrm_V_last_V", "role": "default" }} , 
 	{ "name": "last_1_out", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "last_1_out", "role": "default" }} , 
 	{ "name": "last_1_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "last_1_out", "role": "ap_vld" }} , 
 	{ "name": "nextState_1_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "nextState_1_out", "role": "default" }} , 
 	{ "name": "nextState_1_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "nextState_1_out", "role": "ap_vld" }} , 
 	{ "name": "num_pkt_1_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "num_pkt_1_out", "role": "default" }} , 
 	{ "name": "num_pkt_1_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "num_pkt_1_out", "role": "ap_vld" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1"],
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
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.flow_control_loop_pipe_sequential_init_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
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
		num_pkt_1_out {Type O LastRead -1 FirstWrite 1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "-1", "Max" : "-1"}
	, {"Name" : "Interval", "Min" : "-1", "Max" : "-1"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	last { ap_none {  { last in_data 0 1 } } }
	nextState { ap_none {  { nextState in_data 0 32 } } }
	num_pkt { ap_none {  { num_pkt in_data 0 32 } } }
	outStrm_V_data_V { axis {  { outStrm_TREADY out_acc 0 1 }  { outStrm_TDATA out_data 1 512 } } }
	outStrm_V_keep_V { axis {  { outStrm_TKEEP out_data 1 64 } } }
	outStrm_V_strb_V { axis {  { outStrm_TSTRB out_data 1 64 } } }
	outStrm_V_last_V { axis {  { outStrm_TVALID out_vld 1 1 }  { outStrm_TLAST out_data 1 1 } } }
	dup2Strm4 { ap_fifo {  { dup2Strm4_dout fifo_data 0 513 }  { dup2Strm4_empty_n fifo_status 0 1 }  { dup2Strm4_read fifo_update 1 1 } } }
	keepStrm5 { ap_fifo {  { keepStrm5_dout fifo_data 0 64 }  { keepStrm5_empty_n fifo_status 0 1 }  { keepStrm5_read fifo_update 1 1 } } }
	last_1_out { ap_vld {  { last_1_out out_data 1 1 }  { last_1_out_ap_vld out_vld 1 1 } } }
	nextState_1_out { ap_vld {  { nextState_1_out out_data 1 32 }  { nextState_1_out_ap_vld out_vld 1 1 } } }
	num_pkt_1_out { ap_vld {  { num_pkt_1_out out_data 1 32 }  { num_pkt_1_out_ap_vld out_vld 1 1 } } }
}
