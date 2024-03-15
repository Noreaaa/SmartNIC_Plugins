set moduleName storeLast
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
set C_modelName {storeLast}
set C_modelType { void 0 }
set C_modelArgList {
	{ dup3Strm3 int 513 regular {fifo 0 volatile }  }
	{ latch_0 int 32 regular {pointer 1}  }
	{ latch_1 int 32 regular {pointer 1}  }
	{ latch_2 int 32 regular {pointer 1}  }
	{ latch_3 int 32 regular {pointer 1}  }
	{ latch_4 int 32 regular {pointer 1}  }
	{ latch_5 int 32 regular {pointer 1}  }
	{ latch_6 int 32 regular {pointer 1}  }
	{ latch_7 int 32 regular {pointer 1}  }
	{ latch_8 int 32 regular {pointer 1}  }
	{ latch_9 int 32 regular {pointer 1}  }
	{ latch_10 int 32 regular {pointer 1}  }
	{ latch_11 int 32 regular {pointer 1}  }
	{ latch_12 int 32 regular {pointer 1}  }
	{ latch_13 int 32 regular {pointer 1}  }
	{ latch_14 int 32 regular {pointer 1}  }
	{ latch_15 int 32 regular {pointer 1}  }
}
set C_modelArgMapList {[ 
	{ "Name" : "dup3Strm3", "interface" : "fifo", "bitwidth" : 513, "direction" : "READONLY"} , 
 	{ "Name" : "latch_0", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "latch_1", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "latch_2", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "latch_3", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "latch_4", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "latch_5", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "latch_6", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "latch_7", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "latch_8", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "latch_9", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "latch_10", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "latch_11", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "latch_12", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "latch_13", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "latch_14", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "latch_15", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 42
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_continue sc_in sc_logic 1 continue -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ dup3Strm3_dout sc_in sc_lv 513 signal 0 } 
	{ dup3Strm3_empty_n sc_in sc_logic 1 signal 0 } 
	{ dup3Strm3_read sc_out sc_logic 1 signal 0 } 
	{ latch_0 sc_out sc_lv 32 signal 1 } 
	{ latch_0_ap_vld sc_out sc_logic 1 outvld 1 } 
	{ latch_1 sc_out sc_lv 32 signal 2 } 
	{ latch_1_ap_vld sc_out sc_logic 1 outvld 2 } 
	{ latch_2 sc_out sc_lv 32 signal 3 } 
	{ latch_2_ap_vld sc_out sc_logic 1 outvld 3 } 
	{ latch_3 sc_out sc_lv 32 signal 4 } 
	{ latch_3_ap_vld sc_out sc_logic 1 outvld 4 } 
	{ latch_4 sc_out sc_lv 32 signal 5 } 
	{ latch_4_ap_vld sc_out sc_logic 1 outvld 5 } 
	{ latch_5 sc_out sc_lv 32 signal 6 } 
	{ latch_5_ap_vld sc_out sc_logic 1 outvld 6 } 
	{ latch_6 sc_out sc_lv 32 signal 7 } 
	{ latch_6_ap_vld sc_out sc_logic 1 outvld 7 } 
	{ latch_7 sc_out sc_lv 32 signal 8 } 
	{ latch_7_ap_vld sc_out sc_logic 1 outvld 8 } 
	{ latch_8 sc_out sc_lv 32 signal 9 } 
	{ latch_8_ap_vld sc_out sc_logic 1 outvld 9 } 
	{ latch_9 sc_out sc_lv 32 signal 10 } 
	{ latch_9_ap_vld sc_out sc_logic 1 outvld 10 } 
	{ latch_10 sc_out sc_lv 32 signal 11 } 
	{ latch_10_ap_vld sc_out sc_logic 1 outvld 11 } 
	{ latch_11 sc_out sc_lv 32 signal 12 } 
	{ latch_11_ap_vld sc_out sc_logic 1 outvld 12 } 
	{ latch_12 sc_out sc_lv 32 signal 13 } 
	{ latch_12_ap_vld sc_out sc_logic 1 outvld 13 } 
	{ latch_13 sc_out sc_lv 32 signal 14 } 
	{ latch_13_ap_vld sc_out sc_logic 1 outvld 14 } 
	{ latch_14 sc_out sc_lv 32 signal 15 } 
	{ latch_14_ap_vld sc_out sc_logic 1 outvld 15 } 
	{ latch_15 sc_out sc_lv 32 signal 16 } 
	{ latch_15_ap_vld sc_out sc_logic 1 outvld 16 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_continue", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "continue", "bundle":{"name": "ap_continue", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "dup3Strm3_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":513, "type": "signal", "bundle":{"name": "dup3Strm3", "role": "dout" }} , 
 	{ "name": "dup3Strm3_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dup3Strm3", "role": "empty_n" }} , 
 	{ "name": "dup3Strm3_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dup3Strm3", "role": "read" }} , 
 	{ "name": "latch_0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "latch_0", "role": "default" }} , 
 	{ "name": "latch_0_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "latch_0", "role": "ap_vld" }} , 
 	{ "name": "latch_1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "latch_1", "role": "default" }} , 
 	{ "name": "latch_1_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "latch_1", "role": "ap_vld" }} , 
 	{ "name": "latch_2", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "latch_2", "role": "default" }} , 
 	{ "name": "latch_2_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "latch_2", "role": "ap_vld" }} , 
 	{ "name": "latch_3", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "latch_3", "role": "default" }} , 
 	{ "name": "latch_3_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "latch_3", "role": "ap_vld" }} , 
 	{ "name": "latch_4", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "latch_4", "role": "default" }} , 
 	{ "name": "latch_4_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "latch_4", "role": "ap_vld" }} , 
 	{ "name": "latch_5", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "latch_5", "role": "default" }} , 
 	{ "name": "latch_5_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "latch_5", "role": "ap_vld" }} , 
 	{ "name": "latch_6", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "latch_6", "role": "default" }} , 
 	{ "name": "latch_6_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "latch_6", "role": "ap_vld" }} , 
 	{ "name": "latch_7", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "latch_7", "role": "default" }} , 
 	{ "name": "latch_7_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "latch_7", "role": "ap_vld" }} , 
 	{ "name": "latch_8", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "latch_8", "role": "default" }} , 
 	{ "name": "latch_8_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "latch_8", "role": "ap_vld" }} , 
 	{ "name": "latch_9", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "latch_9", "role": "default" }} , 
 	{ "name": "latch_9_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "latch_9", "role": "ap_vld" }} , 
 	{ "name": "latch_10", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "latch_10", "role": "default" }} , 
 	{ "name": "latch_10_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "latch_10", "role": "ap_vld" }} , 
 	{ "name": "latch_11", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "latch_11", "role": "default" }} , 
 	{ "name": "latch_11_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "latch_11", "role": "ap_vld" }} , 
 	{ "name": "latch_12", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "latch_12", "role": "default" }} , 
 	{ "name": "latch_12_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "latch_12", "role": "ap_vld" }} , 
 	{ "name": "latch_13", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "latch_13", "role": "default" }} , 
 	{ "name": "latch_13_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "latch_13", "role": "ap_vld" }} , 
 	{ "name": "latch_14", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "latch_14", "role": "default" }} , 
 	{ "name": "latch_14_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "latch_14", "role": "ap_vld" }} , 
 	{ "name": "latch_15", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "latch_15", "role": "default" }} , 
 	{ "name": "latch_15_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "latch_15", "role": "ap_vld" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1"],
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
		"Port" : [
			{"Name" : "dup3Strm3", "Type" : "Fifo", "Direction" : "I", "DependentProc" : "0", "DependentChan" : "0", "DependentChanDepth" : "32", "DependentChanType" : "0"},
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
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.flow_control_loop_pipe_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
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
	dup3Strm3 { ap_fifo {  { dup3Strm3_dout fifo_data 0 513 }  { dup3Strm3_empty_n fifo_status 0 1 }  { dup3Strm3_read fifo_update 1 1 } } }
	latch_0 { ap_vld {  { latch_0 out_data 1 32 }  { latch_0_ap_vld out_vld 1 1 } } }
	latch_1 { ap_vld {  { latch_1 out_data 1 32 }  { latch_1_ap_vld out_vld 1 1 } } }
	latch_2 { ap_vld {  { latch_2 out_data 1 32 }  { latch_2_ap_vld out_vld 1 1 } } }
	latch_3 { ap_vld {  { latch_3 out_data 1 32 }  { latch_3_ap_vld out_vld 1 1 } } }
	latch_4 { ap_vld {  { latch_4 out_data 1 32 }  { latch_4_ap_vld out_vld 1 1 } } }
	latch_5 { ap_vld {  { latch_5 out_data 1 32 }  { latch_5_ap_vld out_vld 1 1 } } }
	latch_6 { ap_vld {  { latch_6 out_data 1 32 }  { latch_6_ap_vld out_vld 1 1 } } }
	latch_7 { ap_vld {  { latch_7 out_data 1 32 }  { latch_7_ap_vld out_vld 1 1 } } }
	latch_8 { ap_vld {  { latch_8 out_data 1 32 }  { latch_8_ap_vld out_vld 1 1 } } }
	latch_9 { ap_vld {  { latch_9 out_data 1 32 }  { latch_9_ap_vld out_vld 1 1 } } }
	latch_10 { ap_vld {  { latch_10 out_data 1 32 }  { latch_10_ap_vld out_vld 1 1 } } }
	latch_11 { ap_vld {  { latch_11 out_data 1 32 }  { latch_11_ap_vld out_vld 1 1 } } }
	latch_12 { ap_vld {  { latch_12 out_data 1 32 }  { latch_12_ap_vld out_vld 1 1 } } }
	latch_13 { ap_vld {  { latch_13 out_data 1 32 }  { latch_13_ap_vld out_vld 1 1 } } }
	latch_14 { ap_vld {  { latch_14 out_data 1 32 }  { latch_14_ap_vld out_vld 1 1 } } }
	latch_15 { ap_vld {  { latch_15 out_data 1 32 }  { latch_15_ap_vld out_vld 1 1 } } }
}
set moduleName storeLast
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
set C_modelName {storeLast}
set C_modelType { void 0 }
set C_modelArgList {
	{ dup3Strm3 int 513 regular {fifo 0 volatile }  }
	{ latch_0 int 32 regular {pointer 1}  }
	{ latch_1 int 32 regular {pointer 1}  }
	{ latch_2 int 32 regular {pointer 1}  }
	{ latch_3 int 32 regular {pointer 1}  }
	{ latch_4 int 32 regular {pointer 1}  }
	{ latch_5 int 32 regular {pointer 1}  }
	{ latch_6 int 32 regular {pointer 1}  }
	{ latch_7 int 32 regular {pointer 1}  }
	{ latch_8 int 32 regular {pointer 1}  }
	{ latch_9 int 32 regular {pointer 1}  }
	{ latch_10 int 32 regular {pointer 1}  }
	{ latch_11 int 32 regular {pointer 1}  }
	{ latch_12 int 32 regular {pointer 1}  }
	{ latch_13 int 32 regular {pointer 1}  }
	{ latch_14 int 32 regular {pointer 1}  }
	{ latch_15 int 32 regular {pointer 1}  }
}
set C_modelArgMapList {[ 
	{ "Name" : "dup3Strm3", "interface" : "fifo", "bitwidth" : 513, "direction" : "READONLY"} , 
 	{ "Name" : "latch_0", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "latch_1", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "latch_2", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "latch_3", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "latch_4", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "latch_5", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "latch_6", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "latch_7", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "latch_8", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "latch_9", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "latch_10", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "latch_11", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "latch_12", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "latch_13", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "latch_14", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "latch_15", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 42
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_continue sc_in sc_logic 1 continue -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ dup3Strm3_dout sc_in sc_lv 513 signal 0 } 
	{ dup3Strm3_empty_n sc_in sc_logic 1 signal 0 } 
	{ dup3Strm3_read sc_out sc_logic 1 signal 0 } 
	{ latch_0 sc_out sc_lv 32 signal 1 } 
	{ latch_0_ap_vld sc_out sc_logic 1 outvld 1 } 
	{ latch_1 sc_out sc_lv 32 signal 2 } 
	{ latch_1_ap_vld sc_out sc_logic 1 outvld 2 } 
	{ latch_2 sc_out sc_lv 32 signal 3 } 
	{ latch_2_ap_vld sc_out sc_logic 1 outvld 3 } 
	{ latch_3 sc_out sc_lv 32 signal 4 } 
	{ latch_3_ap_vld sc_out sc_logic 1 outvld 4 } 
	{ latch_4 sc_out sc_lv 32 signal 5 } 
	{ latch_4_ap_vld sc_out sc_logic 1 outvld 5 } 
	{ latch_5 sc_out sc_lv 32 signal 6 } 
	{ latch_5_ap_vld sc_out sc_logic 1 outvld 6 } 
	{ latch_6 sc_out sc_lv 32 signal 7 } 
	{ latch_6_ap_vld sc_out sc_logic 1 outvld 7 } 
	{ latch_7 sc_out sc_lv 32 signal 8 } 
	{ latch_7_ap_vld sc_out sc_logic 1 outvld 8 } 
	{ latch_8 sc_out sc_lv 32 signal 9 } 
	{ latch_8_ap_vld sc_out sc_logic 1 outvld 9 } 
	{ latch_9 sc_out sc_lv 32 signal 10 } 
	{ latch_9_ap_vld sc_out sc_logic 1 outvld 10 } 
	{ latch_10 sc_out sc_lv 32 signal 11 } 
	{ latch_10_ap_vld sc_out sc_logic 1 outvld 11 } 
	{ latch_11 sc_out sc_lv 32 signal 12 } 
	{ latch_11_ap_vld sc_out sc_logic 1 outvld 12 } 
	{ latch_12 sc_out sc_lv 32 signal 13 } 
	{ latch_12_ap_vld sc_out sc_logic 1 outvld 13 } 
	{ latch_13 sc_out sc_lv 32 signal 14 } 
	{ latch_13_ap_vld sc_out sc_logic 1 outvld 14 } 
	{ latch_14 sc_out sc_lv 32 signal 15 } 
	{ latch_14_ap_vld sc_out sc_logic 1 outvld 15 } 
	{ latch_15 sc_out sc_lv 32 signal 16 } 
	{ latch_15_ap_vld sc_out sc_logic 1 outvld 16 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_continue", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "continue", "bundle":{"name": "ap_continue", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "dup3Strm3_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":513, "type": "signal", "bundle":{"name": "dup3Strm3", "role": "dout" }} , 
 	{ "name": "dup3Strm3_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dup3Strm3", "role": "empty_n" }} , 
 	{ "name": "dup3Strm3_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dup3Strm3", "role": "read" }} , 
 	{ "name": "latch_0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "latch_0", "role": "default" }} , 
 	{ "name": "latch_0_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "latch_0", "role": "ap_vld" }} , 
 	{ "name": "latch_1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "latch_1", "role": "default" }} , 
 	{ "name": "latch_1_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "latch_1", "role": "ap_vld" }} , 
 	{ "name": "latch_2", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "latch_2", "role": "default" }} , 
 	{ "name": "latch_2_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "latch_2", "role": "ap_vld" }} , 
 	{ "name": "latch_3", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "latch_3", "role": "default" }} , 
 	{ "name": "latch_3_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "latch_3", "role": "ap_vld" }} , 
 	{ "name": "latch_4", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "latch_4", "role": "default" }} , 
 	{ "name": "latch_4_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "latch_4", "role": "ap_vld" }} , 
 	{ "name": "latch_5", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "latch_5", "role": "default" }} , 
 	{ "name": "latch_5_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "latch_5", "role": "ap_vld" }} , 
 	{ "name": "latch_6", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "latch_6", "role": "default" }} , 
 	{ "name": "latch_6_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "latch_6", "role": "ap_vld" }} , 
 	{ "name": "latch_7", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "latch_7", "role": "default" }} , 
 	{ "name": "latch_7_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "latch_7", "role": "ap_vld" }} , 
 	{ "name": "latch_8", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "latch_8", "role": "default" }} , 
 	{ "name": "latch_8_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "latch_8", "role": "ap_vld" }} , 
 	{ "name": "latch_9", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "latch_9", "role": "default" }} , 
 	{ "name": "latch_9_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "latch_9", "role": "ap_vld" }} , 
 	{ "name": "latch_10", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "latch_10", "role": "default" }} , 
 	{ "name": "latch_10_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "latch_10", "role": "ap_vld" }} , 
 	{ "name": "latch_11", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "latch_11", "role": "default" }} , 
 	{ "name": "latch_11_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "latch_11", "role": "ap_vld" }} , 
 	{ "name": "latch_12", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "latch_12", "role": "default" }} , 
 	{ "name": "latch_12_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "latch_12", "role": "ap_vld" }} , 
 	{ "name": "latch_13", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "latch_13", "role": "default" }} , 
 	{ "name": "latch_13_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "latch_13", "role": "ap_vld" }} , 
 	{ "name": "latch_14", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "latch_14", "role": "default" }} , 
 	{ "name": "latch_14_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "latch_14", "role": "ap_vld" }} , 
 	{ "name": "latch_15", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "latch_15", "role": "default" }} , 
 	{ "name": "latch_15_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "latch_15", "role": "ap_vld" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1"],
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
		"Port" : [
			{"Name" : "dup3Strm3", "Type" : "Fifo", "Direction" : "I", "DependentProc" : "0", "DependentChan" : "0", "DependentChanDepth" : "32", "DependentChanType" : "0"},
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
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.flow_control_loop_pipe_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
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
	dup3Strm3 { ap_fifo {  { dup3Strm3_dout fifo_data 0 513 }  { dup3Strm3_empty_n fifo_status 0 1 }  { dup3Strm3_read fifo_update 1 1 } } }
	latch_0 { ap_vld {  { latch_0 out_data 1 32 }  { latch_0_ap_vld out_vld 1 1 } } }
	latch_1 { ap_vld {  { latch_1 out_data 1 32 }  { latch_1_ap_vld out_vld 1 1 } } }
	latch_2 { ap_vld {  { latch_2 out_data 1 32 }  { latch_2_ap_vld out_vld 1 1 } } }
	latch_3 { ap_vld {  { latch_3 out_data 1 32 }  { latch_3_ap_vld out_vld 1 1 } } }
	latch_4 { ap_vld {  { latch_4 out_data 1 32 }  { latch_4_ap_vld out_vld 1 1 } } }
	latch_5 { ap_vld {  { latch_5 out_data 1 32 }  { latch_5_ap_vld out_vld 1 1 } } }
	latch_6 { ap_vld {  { latch_6 out_data 1 32 }  { latch_6_ap_vld out_vld 1 1 } } }
	latch_7 { ap_vld {  { latch_7 out_data 1 32 }  { latch_7_ap_vld out_vld 1 1 } } }
	latch_8 { ap_vld {  { latch_8 out_data 1 32 }  { latch_8_ap_vld out_vld 1 1 } } }
	latch_9 { ap_vld {  { latch_9 out_data 1 32 }  { latch_9_ap_vld out_vld 1 1 } } }
	latch_10 { ap_vld {  { latch_10 out_data 1 32 }  { latch_10_ap_vld out_vld 1 1 } } }
	latch_11 { ap_vld {  { latch_11 out_data 1 32 }  { latch_11_ap_vld out_vld 1 1 } } }
	latch_12 { ap_vld {  { latch_12 out_data 1 32 }  { latch_12_ap_vld out_vld 1 1 } } }
	latch_13 { ap_vld {  { latch_13 out_data 1 32 }  { latch_13_ap_vld out_vld 1 1 } } }
	latch_14 { ap_vld {  { latch_14 out_data 1 32 }  { latch_14_ap_vld out_vld 1 1 } } }
	latch_15 { ap_vld {  { latch_15 out_data 1 32 }  { latch_15_ap_vld out_vld 1 1 } } }
}
