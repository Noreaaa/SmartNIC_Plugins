set moduleName dupStrm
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
set C_modelName {dupStrm}
set C_modelType { void 0 }
set C_modelArgList {
	{ inStrm_V_data_V int 512 regular {axi_s 0 volatile  { inStrm Data } }  }
	{ inStrm_V_keep_V int 64 regular {axi_s 0 volatile  { inStrm Keep } }  }
	{ inStrm_V_strb_V int 64 regular {axi_s 0 volatile  { inStrm Strb } }  }
	{ inStrm_V_last_V int 1 regular {axi_s 0 volatile  { inStrm Last } }  }
	{ dup2Strm4 int 513 regular {fifo 1 volatile }  }
	{ dup3Strm3 int 513 regular {fifo 1 volatile }  }
	{ keepStrm5 int 64 regular {fifo 1 volatile }  }
}
set C_modelArgMapList {[ 
	{ "Name" : "inStrm_V_data_V", "interface" : "axis", "bitwidth" : 512, "direction" : "READONLY"} , 
 	{ "Name" : "inStrm_V_keep_V", "interface" : "axis", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "inStrm_V_strb_V", "interface" : "axis", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "inStrm_V_last_V", "interface" : "axis", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "dup2Strm4", "interface" : "fifo", "bitwidth" : 513, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dup3Strm3", "interface" : "fifo", "bitwidth" : 513, "direction" : "WRITEONLY"} , 
 	{ "Name" : "keepStrm5", "interface" : "fifo", "bitwidth" : 64, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 25
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ start_full_n sc_in sc_logic 1 signal -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_continue sc_in sc_logic 1 continue -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ dup2Strm4_din sc_out sc_lv 513 signal 4 } 
	{ dup2Strm4_full_n sc_in sc_logic 1 signal 4 } 
	{ dup2Strm4_write sc_out sc_logic 1 signal 4 } 
	{ dup3Strm3_din sc_out sc_lv 513 signal 5 } 
	{ dup3Strm3_full_n sc_in sc_logic 1 signal 5 } 
	{ dup3Strm3_write sc_out sc_logic 1 signal 5 } 
	{ keepStrm5_din sc_out sc_lv 64 signal 6 } 
	{ keepStrm5_full_n sc_in sc_logic 1 signal 6 } 
	{ keepStrm5_write sc_out sc_logic 1 signal 6 } 
	{ start_out sc_out sc_logic 1 signal -1 } 
	{ start_write sc_out sc_logic 1 signal -1 } 
	{ inStrm_TDATA sc_in sc_lv 512 signal 0 } 
	{ inStrm_TVALID sc_in sc_logic 1 invld 3 } 
	{ inStrm_TREADY sc_out sc_logic 1 inacc 3 } 
	{ inStrm_TKEEP sc_in sc_lv 64 signal 1 } 
	{ inStrm_TSTRB sc_in sc_lv 64 signal 2 } 
	{ inStrm_TLAST sc_in sc_lv 1 signal 3 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "start_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "start_full_n", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_continue", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "continue", "bundle":{"name": "ap_continue", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "dup2Strm4_din", "direction": "out", "datatype": "sc_lv", "bitwidth":513, "type": "signal", "bundle":{"name": "dup2Strm4", "role": "din" }} , 
 	{ "name": "dup2Strm4_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dup2Strm4", "role": "full_n" }} , 
 	{ "name": "dup2Strm4_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dup2Strm4", "role": "write" }} , 
 	{ "name": "dup3Strm3_din", "direction": "out", "datatype": "sc_lv", "bitwidth":513, "type": "signal", "bundle":{"name": "dup3Strm3", "role": "din" }} , 
 	{ "name": "dup3Strm3_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dup3Strm3", "role": "full_n" }} , 
 	{ "name": "dup3Strm3_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dup3Strm3", "role": "write" }} , 
 	{ "name": "keepStrm5_din", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "keepStrm5", "role": "din" }} , 
 	{ "name": "keepStrm5_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "keepStrm5", "role": "full_n" }} , 
 	{ "name": "keepStrm5_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "keepStrm5", "role": "write" }} , 
 	{ "name": "start_out", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "start_out", "role": "default" }} , 
 	{ "name": "start_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "start_write", "role": "default" }} , 
 	{ "name": "inStrm_TDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":512, "type": "signal", "bundle":{"name": "inStrm_V_data_V", "role": "default" }} , 
 	{ "name": "inStrm_TVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "invld", "bundle":{"name": "inStrm_V_last_V", "role": "default" }} , 
 	{ "name": "inStrm_TREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "inacc", "bundle":{"name": "inStrm_V_last_V", "role": "default" }} , 
 	{ "name": "inStrm_TKEEP", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "inStrm_V_keep_V", "role": "default" }} , 
 	{ "name": "inStrm_TSTRB", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "inStrm_V_strb_V", "role": "default" }} , 
 	{ "name": "inStrm_TLAST", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "inStrm_V_last_V", "role": "default" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "2", "3", "4", "5"],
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
			{"Name" : "dup2Strm4", "Type" : "Fifo", "Direction" : "O", "DependentProc" : "0", "DependentChan" : "0", "DependentChanDepth" : "32", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "dup2Strm4_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "dup3Strm3", "Type" : "Fifo", "Direction" : "O", "DependentProc" : "0", "DependentChan" : "0", "DependentChanDepth" : "32", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "dup3Strm3_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "keepStrm5", "Type" : "Fifo", "Direction" : "O", "DependentProc" : "0", "DependentChan" : "0", "DependentChanDepth" : "32", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "keepStrm5_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "LOOP_DUP_STRM", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter0", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "1"}}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.flow_control_loop_pipe_U", "Parent" : "0"},
	{"ID" : "2", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_inStrm_V_data_V_U", "Parent" : "0"},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_inStrm_V_keep_V_U", "Parent" : "0"},
	{"ID" : "4", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_inStrm_V_strb_V_U", "Parent" : "0"},
	{"ID" : "5", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_inStrm_V_last_V_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	dupStrm {
		inStrm_V_data_V {Type I LastRead 0 FirstWrite -1}
		inStrm_V_keep_V {Type I LastRead 0 FirstWrite -1}
		inStrm_V_strb_V {Type I LastRead 0 FirstWrite -1}
		inStrm_V_last_V {Type I LastRead 0 FirstWrite -1}
		dup2Strm4 {Type O LastRead -1 FirstWrite 1}
		dup3Strm3 {Type O LastRead -1 FirstWrite 1}
		keepStrm5 {Type O LastRead -1 FirstWrite 1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "-1", "Max" : "-1"}
	, {"Name" : "Interval", "Min" : "-1", "Max" : "-1"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	inStrm_V_data_V { axis {  { inStrm_TDATA in_data 0 512 } } }
	inStrm_V_keep_V { axis {  { inStrm_TKEEP in_data 0 64 } } }
	inStrm_V_strb_V { axis {  { inStrm_TSTRB in_data 0 64 } } }
	inStrm_V_last_V { axis {  { inStrm_TVALID in_vld 0 1 }  { inStrm_TREADY in_acc 1 1 }  { inStrm_TLAST in_data 0 1 } } }
	dup2Strm4 { ap_fifo {  { dup2Strm4_din fifo_data 1 513 }  { dup2Strm4_full_n fifo_status 0 1 }  { dup2Strm4_write fifo_update 1 1 } } }
	dup3Strm3 { ap_fifo {  { dup3Strm3_din fifo_data 1 513 }  { dup3Strm3_full_n fifo_status 0 1 }  { dup3Strm3_write fifo_update 1 1 } } }
	keepStrm5 { ap_fifo {  { keepStrm5_din fifo_data 1 64 }  { keepStrm5_full_n fifo_status 0 1 }  { keepStrm5_write fifo_update 1 1 } } }
}
set moduleName dupStrm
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
set C_modelName {dupStrm}
set C_modelType { void 0 }
set C_modelArgList {
	{ inStrm_V_data_V int 512 regular {axi_s 0 volatile  { inStrm Data } }  }
	{ inStrm_V_keep_V int 64 regular {axi_s 0 volatile  { inStrm Keep } }  }
	{ inStrm_V_strb_V int 64 regular {axi_s 0 volatile  { inStrm Strb } }  }
	{ inStrm_V_last_V int 1 regular {axi_s 0 volatile  { inStrm Last } }  }
	{ dup2Strm4 int 513 regular {fifo 1 volatile }  }
	{ dup3Strm3 int 513 regular {fifo 1 volatile }  }
	{ keepStrm5 int 64 regular {fifo 1 volatile }  }
}
set C_modelArgMapList {[ 
	{ "Name" : "inStrm_V_data_V", "interface" : "axis", "bitwidth" : 512, "direction" : "READONLY"} , 
 	{ "Name" : "inStrm_V_keep_V", "interface" : "axis", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "inStrm_V_strb_V", "interface" : "axis", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "inStrm_V_last_V", "interface" : "axis", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "dup2Strm4", "interface" : "fifo", "bitwidth" : 513, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dup3Strm3", "interface" : "fifo", "bitwidth" : 513, "direction" : "WRITEONLY"} , 
 	{ "Name" : "keepStrm5", "interface" : "fifo", "bitwidth" : 64, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 25
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ start_full_n sc_in sc_logic 1 signal -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_continue sc_in sc_logic 1 continue -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ dup2Strm4_din sc_out sc_lv 513 signal 4 } 
	{ dup2Strm4_full_n sc_in sc_logic 1 signal 4 } 
	{ dup2Strm4_write sc_out sc_logic 1 signal 4 } 
	{ dup3Strm3_din sc_out sc_lv 513 signal 5 } 
	{ dup3Strm3_full_n sc_in sc_logic 1 signal 5 } 
	{ dup3Strm3_write sc_out sc_logic 1 signal 5 } 
	{ keepStrm5_din sc_out sc_lv 64 signal 6 } 
	{ keepStrm5_full_n sc_in sc_logic 1 signal 6 } 
	{ keepStrm5_write sc_out sc_logic 1 signal 6 } 
	{ start_out sc_out sc_logic 1 signal -1 } 
	{ start_write sc_out sc_logic 1 signal -1 } 
	{ inStrm_TDATA sc_in sc_lv 512 signal 0 } 
	{ inStrm_TVALID sc_in sc_logic 1 invld 3 } 
	{ inStrm_TREADY sc_out sc_logic 1 inacc 3 } 
	{ inStrm_TKEEP sc_in sc_lv 64 signal 1 } 
	{ inStrm_TSTRB sc_in sc_lv 64 signal 2 } 
	{ inStrm_TLAST sc_in sc_lv 1 signal 3 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "start_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "start_full_n", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_continue", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "continue", "bundle":{"name": "ap_continue", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "dup2Strm4_din", "direction": "out", "datatype": "sc_lv", "bitwidth":513, "type": "signal", "bundle":{"name": "dup2Strm4", "role": "din" }} , 
 	{ "name": "dup2Strm4_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dup2Strm4", "role": "full_n" }} , 
 	{ "name": "dup2Strm4_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dup2Strm4", "role": "write" }} , 
 	{ "name": "dup3Strm3_din", "direction": "out", "datatype": "sc_lv", "bitwidth":513, "type": "signal", "bundle":{"name": "dup3Strm3", "role": "din" }} , 
 	{ "name": "dup3Strm3_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dup3Strm3", "role": "full_n" }} , 
 	{ "name": "dup3Strm3_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dup3Strm3", "role": "write" }} , 
 	{ "name": "keepStrm5_din", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "keepStrm5", "role": "din" }} , 
 	{ "name": "keepStrm5_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "keepStrm5", "role": "full_n" }} , 
 	{ "name": "keepStrm5_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "keepStrm5", "role": "write" }} , 
 	{ "name": "start_out", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "start_out", "role": "default" }} , 
 	{ "name": "start_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "start_write", "role": "default" }} , 
 	{ "name": "inStrm_TDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":512, "type": "signal", "bundle":{"name": "inStrm_V_data_V", "role": "default" }} , 
 	{ "name": "inStrm_TVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "invld", "bundle":{"name": "inStrm_V_last_V", "role": "default" }} , 
 	{ "name": "inStrm_TREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "inacc", "bundle":{"name": "inStrm_V_last_V", "role": "default" }} , 
 	{ "name": "inStrm_TKEEP", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "inStrm_V_keep_V", "role": "default" }} , 
 	{ "name": "inStrm_TSTRB", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "inStrm_V_strb_V", "role": "default" }} , 
 	{ "name": "inStrm_TLAST", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "inStrm_V_last_V", "role": "default" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "2", "3", "4", "5"],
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
			{"Name" : "dup2Strm4", "Type" : "Fifo", "Direction" : "O", "DependentProc" : "0", "DependentChan" : "0", "DependentChanDepth" : "32", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "dup2Strm4_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "dup3Strm3", "Type" : "Fifo", "Direction" : "O", "DependentProc" : "0", "DependentChan" : "0", "DependentChanDepth" : "32", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "dup3Strm3_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "keepStrm5", "Type" : "Fifo", "Direction" : "O", "DependentProc" : "0", "DependentChan" : "0", "DependentChanDepth" : "32", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "keepStrm5_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "LOOP_DUP_STRM", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter0", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "1"}}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.flow_control_loop_pipe_U", "Parent" : "0"},
	{"ID" : "2", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_inStrm_V_data_V_U", "Parent" : "0"},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_inStrm_V_keep_V_U", "Parent" : "0"},
	{"ID" : "4", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_inStrm_V_strb_V_U", "Parent" : "0"},
	{"ID" : "5", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_inStrm_V_last_V_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	dupStrm {
		inStrm_V_data_V {Type I LastRead 0 FirstWrite -1}
		inStrm_V_keep_V {Type I LastRead 0 FirstWrite -1}
		inStrm_V_strb_V {Type I LastRead 0 FirstWrite -1}
		inStrm_V_last_V {Type I LastRead 0 FirstWrite -1}
		dup2Strm4 {Type O LastRead -1 FirstWrite 1}
		dup3Strm3 {Type O LastRead -1 FirstWrite 1}
		keepStrm5 {Type O LastRead -1 FirstWrite 1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "-1", "Max" : "-1"}
	, {"Name" : "Interval", "Min" : "-1", "Max" : "-1"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	inStrm_V_data_V { axis {  { inStrm_TDATA in_data 0 512 } } }
	inStrm_V_keep_V { axis {  { inStrm_TKEEP in_data 0 64 } } }
	inStrm_V_strb_V { axis {  { inStrm_TSTRB in_data 0 64 } } }
	inStrm_V_last_V { axis {  { inStrm_TVALID in_vld 0 1 }  { inStrm_TREADY in_acc 1 1 }  { inStrm_TLAST in_data 0 1 } } }
	dup2Strm4 { ap_fifo {  { dup2Strm4_din fifo_data 1 513 }  { dup2Strm4_full_n fifo_status 0 1 }  { dup2Strm4_write fifo_update 1 1 } } }
	dup3Strm3 { ap_fifo {  { dup3Strm3_din fifo_data 1 513 }  { dup3Strm3_full_n fifo_status 0 1 }  { dup3Strm3_write fifo_update 1 1 } } }
	keepStrm5 { ap_fifo {  { keepStrm5_din fifo_data 1 64 }  { keepStrm5_full_n fifo_status 0 1 }  { keepStrm5_write fifo_update 1 1 } } }
}
