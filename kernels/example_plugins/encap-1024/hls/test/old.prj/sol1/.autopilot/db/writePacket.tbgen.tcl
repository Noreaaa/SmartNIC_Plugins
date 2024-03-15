set moduleName writePacket
set isTopModule 0
set isCombinational 0
set isDatapathOnly 0
set isPipelined 0
set pipeline_type none
set FunctionProtocol ap_ctrl_hs
set isOneStateSeq 0
set ProfileFlag 0
set StallSigGenFlag 0
set isEnableWaveformDebug 1
set C_modelName {writePacket}
set C_modelType { void 0 }
set C_modelArgList {
	{ dup2Strm4 int 513 regular {fifo 0 volatile }  }
	{ keepStrm5 int 64 regular {fifo 0 volatile }  }
	{ outStrm_V_data_V int 512 regular {axi_s 1 volatile  { outStrm Data } }  }
	{ outStrm_V_keep_V int 64 regular {axi_s 1 volatile  { outStrm Keep } }  }
	{ outStrm_V_strb_V int 64 regular {axi_s 1 volatile  { outStrm Strb } }  }
	{ outStrm_V_last_V int 1 regular {axi_s 1 volatile  { outStrm Last } }  }
}
set C_modelArgMapList {[ 
	{ "Name" : "dup2Strm4", "interface" : "fifo", "bitwidth" : 513, "direction" : "READONLY"} , 
 	{ "Name" : "keepStrm5", "interface" : "fifo", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "outStrm_V_data_V", "interface" : "axis", "bitwidth" : 512, "direction" : "WRITEONLY"} , 
 	{ "Name" : "outStrm_V_keep_V", "interface" : "axis", "bitwidth" : 64, "direction" : "WRITEONLY"} , 
 	{ "Name" : "outStrm_V_strb_V", "interface" : "axis", "bitwidth" : 64, "direction" : "WRITEONLY"} , 
 	{ "Name" : "outStrm_V_last_V", "interface" : "axis", "bitwidth" : 1, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 19
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_continue sc_in sc_logic 1 continue -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ dup2Strm4_dout sc_in sc_lv 513 signal 0 } 
	{ dup2Strm4_empty_n sc_in sc_logic 1 signal 0 } 
	{ dup2Strm4_read sc_out sc_logic 1 signal 0 } 
	{ keepStrm5_dout sc_in sc_lv 64 signal 1 } 
	{ keepStrm5_empty_n sc_in sc_logic 1 signal 1 } 
	{ keepStrm5_read sc_out sc_logic 1 signal 1 } 
	{ outStrm_TDATA sc_out sc_lv 512 signal 2 } 
	{ outStrm_TVALID sc_out sc_logic 1 outvld 5 } 
	{ outStrm_TREADY sc_in sc_logic 1 outacc 5 } 
	{ outStrm_TKEEP sc_out sc_lv 64 signal 3 } 
	{ outStrm_TSTRB sc_out sc_lv 64 signal 4 } 
	{ outStrm_TLAST sc_out sc_lv 1 signal 5 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_continue", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "continue", "bundle":{"name": "ap_continue", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "dup2Strm4_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":513, "type": "signal", "bundle":{"name": "dup2Strm4", "role": "dout" }} , 
 	{ "name": "dup2Strm4_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dup2Strm4", "role": "empty_n" }} , 
 	{ "name": "dup2Strm4_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dup2Strm4", "role": "read" }} , 
 	{ "name": "keepStrm5_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "keepStrm5", "role": "dout" }} , 
 	{ "name": "keepStrm5_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "keepStrm5", "role": "empty_n" }} , 
 	{ "name": "keepStrm5_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "keepStrm5", "role": "read" }} , 
 	{ "name": "outStrm_TDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":512, "type": "signal", "bundle":{"name": "outStrm_V_data_V", "role": "default" }} , 
 	{ "name": "outStrm_TVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "outStrm_V_last_V", "role": "default" }} , 
 	{ "name": "outStrm_TREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "outacc", "bundle":{"name": "outStrm_V_last_V", "role": "default" }} , 
 	{ "name": "outStrm_TKEEP", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "outStrm_V_keep_V", "role": "default" }} , 
 	{ "name": "outStrm_TSTRB", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "outStrm_V_strb_V", "role": "default" }} , 
 	{ "name": "outStrm_TLAST", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "outStrm_V_last_V", "role": "default" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "3", "4", "5", "6"],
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
		"Port" : [
			{"Name" : "dup2Strm4", "Type" : "Fifo", "Direction" : "I", "DependentProc" : "0", "DependentChan" : "0", "DependentChanDepth" : "32", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_writePacket_Pipeline_PACKET_EMIT_fu_76", "Port" : "dup2Strm4", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "keepStrm5", "Type" : "Fifo", "Direction" : "I", "DependentProc" : "0", "DependentChan" : "0", "DependentChanDepth" : "32", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_writePacket_Pipeline_PACKET_EMIT_fu_76", "Port" : "keepStrm5", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "outStrm_V_data_V", "Type" : "Axis", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_writePacket_Pipeline_PACKET_EMIT_fu_76", "Port" : "outStrm_V_data_V", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "outStrm_V_keep_V", "Type" : "Axis", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_writePacket_Pipeline_PACKET_EMIT_fu_76", "Port" : "outStrm_V_keep_V", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "outStrm_V_strb_V", "Type" : "Axis", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_writePacket_Pipeline_PACKET_EMIT_fu_76", "Port" : "outStrm_V_strb_V", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "outStrm_V_last_V", "Type" : "Axis", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_writePacket_Pipeline_PACKET_EMIT_fu_76", "Port" : "outStrm_V_last_V", "Inst_start_state" : "2", "Inst_end_state" : "3"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_198_1", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "5", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state4"], "QuitState" : ["ap_ST_fsm_state2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_state5"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_writePacket_Pipeline_PACKET_EMIT_fu_76", "Parent" : "0", "Child" : ["2"],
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
	{"ID" : "2", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_writePacket_Pipeline_PACKET_EMIT_fu_76.flow_control_loop_pipe_sequential_init_U", "Parent" : "1"},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_outStrm_V_data_V_U", "Parent" : "0"},
	{"ID" : "4", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_outStrm_V_keep_V_U", "Parent" : "0"},
	{"ID" : "5", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_outStrm_V_strb_V_U", "Parent" : "0"},
	{"ID" : "6", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_outStrm_V_last_V_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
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
		num_pkt_1_out {Type O LastRead -1 FirstWrite 1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "-1", "Max" : "-1"}
	, {"Name" : "Interval", "Min" : "-1", "Max" : "-1"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	dup2Strm4 { ap_fifo {  { dup2Strm4_dout fifo_data 0 513 }  { dup2Strm4_empty_n fifo_status 0 1 }  { dup2Strm4_read fifo_update 1 1 } } }
	keepStrm5 { ap_fifo {  { keepStrm5_dout fifo_data 0 64 }  { keepStrm5_empty_n fifo_status 0 1 }  { keepStrm5_read fifo_update 1 1 } } }
	outStrm_V_data_V { axis {  { outStrm_TDATA out_data 1 512 } } }
	outStrm_V_keep_V { axis {  { outStrm_TKEEP out_data 1 64 } } }
	outStrm_V_strb_V { axis {  { outStrm_TSTRB out_data 1 64 } } }
	outStrm_V_last_V { axis {  { outStrm_TVALID out_vld 1 1 }  { outStrm_TREADY out_acc 0 1 }  { outStrm_TLAST out_data 1 1 } } }
}
set moduleName writePacket
set isTopModule 0
set isCombinational 0
set isDatapathOnly 0
set isPipelined 0
set pipeline_type none
set FunctionProtocol ap_ctrl_hs
set isOneStateSeq 0
set ProfileFlag 0
set StallSigGenFlag 0
set isEnableWaveformDebug 1
set C_modelName {writePacket}
set C_modelType { void 0 }
set C_modelArgList {
	{ dup2Strm4 int 513 regular {fifo 0 volatile }  }
	{ keepStrm5 int 64 regular {fifo 0 volatile }  }
	{ outStrm_V_data_V int 512 regular {axi_s 1 volatile  { outStrm Data } }  }
	{ outStrm_V_keep_V int 64 regular {axi_s 1 volatile  { outStrm Keep } }  }
	{ outStrm_V_strb_V int 64 regular {axi_s 1 volatile  { outStrm Strb } }  }
	{ outStrm_V_last_V int 1 regular {axi_s 1 volatile  { outStrm Last } }  }
}
set C_modelArgMapList {[ 
	{ "Name" : "dup2Strm4", "interface" : "fifo", "bitwidth" : 513, "direction" : "READONLY"} , 
 	{ "Name" : "keepStrm5", "interface" : "fifo", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "outStrm_V_data_V", "interface" : "axis", "bitwidth" : 512, "direction" : "WRITEONLY"} , 
 	{ "Name" : "outStrm_V_keep_V", "interface" : "axis", "bitwidth" : 64, "direction" : "WRITEONLY"} , 
 	{ "Name" : "outStrm_V_strb_V", "interface" : "axis", "bitwidth" : 64, "direction" : "WRITEONLY"} , 
 	{ "Name" : "outStrm_V_last_V", "interface" : "axis", "bitwidth" : 1, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 19
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_continue sc_in sc_logic 1 continue -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ dup2Strm4_dout sc_in sc_lv 513 signal 0 } 
	{ dup2Strm4_empty_n sc_in sc_logic 1 signal 0 } 
	{ dup2Strm4_read sc_out sc_logic 1 signal 0 } 
	{ keepStrm5_dout sc_in sc_lv 64 signal 1 } 
	{ keepStrm5_empty_n sc_in sc_logic 1 signal 1 } 
	{ keepStrm5_read sc_out sc_logic 1 signal 1 } 
	{ outStrm_TDATA sc_out sc_lv 512 signal 2 } 
	{ outStrm_TVALID sc_out sc_logic 1 outvld 5 } 
	{ outStrm_TREADY sc_in sc_logic 1 outacc 5 } 
	{ outStrm_TKEEP sc_out sc_lv 64 signal 3 } 
	{ outStrm_TSTRB sc_out sc_lv 64 signal 4 } 
	{ outStrm_TLAST sc_out sc_lv 1 signal 5 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_continue", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "continue", "bundle":{"name": "ap_continue", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "dup2Strm4_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":513, "type": "signal", "bundle":{"name": "dup2Strm4", "role": "dout" }} , 
 	{ "name": "dup2Strm4_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dup2Strm4", "role": "empty_n" }} , 
 	{ "name": "dup2Strm4_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dup2Strm4", "role": "read" }} , 
 	{ "name": "keepStrm5_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "keepStrm5", "role": "dout" }} , 
 	{ "name": "keepStrm5_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "keepStrm5", "role": "empty_n" }} , 
 	{ "name": "keepStrm5_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "keepStrm5", "role": "read" }} , 
 	{ "name": "outStrm_TDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":512, "type": "signal", "bundle":{"name": "outStrm_V_data_V", "role": "default" }} , 
 	{ "name": "outStrm_TVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "outStrm_V_last_V", "role": "default" }} , 
 	{ "name": "outStrm_TREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "outacc", "bundle":{"name": "outStrm_V_last_V", "role": "default" }} , 
 	{ "name": "outStrm_TKEEP", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "outStrm_V_keep_V", "role": "default" }} , 
 	{ "name": "outStrm_TSTRB", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "outStrm_V_strb_V", "role": "default" }} , 
 	{ "name": "outStrm_TLAST", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "outStrm_V_last_V", "role": "default" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "3", "4", "5", "6"],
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
		"Port" : [
			{"Name" : "dup2Strm4", "Type" : "Fifo", "Direction" : "I", "DependentProc" : "0", "DependentChan" : "0", "DependentChanDepth" : "32", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_writePacket_Pipeline_PACKET_EMIT_fu_76", "Port" : "dup2Strm4", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "keepStrm5", "Type" : "Fifo", "Direction" : "I", "DependentProc" : "0", "DependentChan" : "0", "DependentChanDepth" : "32", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_writePacket_Pipeline_PACKET_EMIT_fu_76", "Port" : "keepStrm5", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "outStrm_V_data_V", "Type" : "Axis", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_writePacket_Pipeline_PACKET_EMIT_fu_76", "Port" : "outStrm_V_data_V", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "outStrm_V_keep_V", "Type" : "Axis", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_writePacket_Pipeline_PACKET_EMIT_fu_76", "Port" : "outStrm_V_keep_V", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "outStrm_V_strb_V", "Type" : "Axis", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_writePacket_Pipeline_PACKET_EMIT_fu_76", "Port" : "outStrm_V_strb_V", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "outStrm_V_last_V", "Type" : "Axis", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_writePacket_Pipeline_PACKET_EMIT_fu_76", "Port" : "outStrm_V_last_V", "Inst_start_state" : "2", "Inst_end_state" : "3"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_198_1", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "5", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state4"], "QuitState" : ["ap_ST_fsm_state2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_state5"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_writePacket_Pipeline_PACKET_EMIT_fu_76", "Parent" : "0", "Child" : ["2"],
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
	{"ID" : "2", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_writePacket_Pipeline_PACKET_EMIT_fu_76.flow_control_loop_pipe_sequential_init_U", "Parent" : "1"},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_outStrm_V_data_V_U", "Parent" : "0"},
	{"ID" : "4", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_outStrm_V_keep_V_U", "Parent" : "0"},
	{"ID" : "5", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_outStrm_V_strb_V_U", "Parent" : "0"},
	{"ID" : "6", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_outStrm_V_last_V_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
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
		num_pkt_1_out {Type O LastRead -1 FirstWrite 1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "-1", "Max" : "-1"}
	, {"Name" : "Interval", "Min" : "-1", "Max" : "-1"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	dup2Strm4 { ap_fifo {  { dup2Strm4_dout fifo_data 0 513 }  { dup2Strm4_empty_n fifo_status 0 1 }  { dup2Strm4_read fifo_update 1 1 } } }
	keepStrm5 { ap_fifo {  { keepStrm5_dout fifo_data 0 64 }  { keepStrm5_empty_n fifo_status 0 1 }  { keepStrm5_read fifo_update 1 1 } } }
	outStrm_V_data_V { axis {  { outStrm_TDATA out_data 1 512 } } }
	outStrm_V_keep_V { axis {  { outStrm_TKEEP out_data 1 64 } } }
	outStrm_V_strb_V { axis {  { outStrm_TSTRB out_data 1 64 } } }
	outStrm_V_last_V { axis {  { outStrm_TVALID out_vld 1 1 }  { outStrm_TREADY out_acc 0 1 }  { outStrm_TLAST out_data 1 1 } } }
}
