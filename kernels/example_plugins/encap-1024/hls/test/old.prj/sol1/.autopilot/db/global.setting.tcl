
set TopModule "pkt_fwd"
set ClockPeriod 2.5
set ClockList ap_clk
set HasVivadoClockPeriod 0
set CombLogicFlag 0
set PipelineFlag 1
set DataflowTaskPipelineFlag 1
set TrivialPipelineFlag 0
set noPortSwitchingFlag 0
set FloatingPointFlag 0
set FftOrFirFlag 0
set NbRWValue 1
set intNbAccess 1
set NewDSPMapping 1
set HasDSPModule 0
set ResetLevelFlag 0
set ResetStyle control
set ResetSyncFlag 1
set ResetRegisterFlag 0
set ResetVariableFlag 0
set ResetRegisterNum 0
set FsmEncStyle onehot
set MaxFanout 0
set RtlPrefix {}
set RtlSubPrefix pkt_fwd_
set ExtraCCFlags {}
set ExtraCLdFlags {}
set SynCheckOptions {}
set PresynOptions {}
set PreprocOptions {}
set SchedOptions {}
set BindOptions {}
set RtlGenOptions {}
set RtlWriterOptions {}
set CbcGenFlag {}
set CasGenFlag {}
set CasMonitorFlag {}
set AutoSimOptions {}
set ExportMCPathFlag 0
set SCTraceFileName mytrace
set SCTraceFileFormat vcd
set SCTraceOption all
set TargetInfo xcvu23p:-vsva1365:-2LV-e
set SourceFiles {sc {} c ../../../pkt_fwd.cpp}
set SourceFlags {sc {} C {} c {{ -I../../../.  -I../../../include/hw/.  -D__SMARTNIC_PKT_FWD_DEBUG__=1 -DTEST_PKT_NUM=64} {}}}
set DirectiveFile /home/billdai2/kernels/example_plugins/encap-128/hls/test/pkt_fwd.prj/sol1/sol1.directive
set TBFiles {verilog {../../test.cpp ../../test_nop.bin ../../test_drop.bin} bc {../../test.cpp ../../test_nop.bin ../../test_drop.bin} vhdl {../../test.cpp ../../test_nop.bin ../../test_drop.bin} sc {../../test.cpp ../../test_nop.bin ../../test_drop.bin} cas {../../test.cpp ../../test_nop.bin ../../test_drop.bin} c {}}
set SpecLanguage C
set TVInFiles {bc {} c {} sc {} cas {} vhdl {} verilog {}}
set TVOutFiles {bc {} c {} sc {} cas {} vhdl {} verilog {}}
set TBTops {verilog {} bc {} sc {} vhdl {} c {} cas {}}
set TBInstNames {verilog {} bc {} sc {} vhdl {} c {} cas {}}
set XDCFiles {}
set ExtraGlobalOptions {"area_timing" 1 "clock_gate" 1 "impl_flow" map "power_gate" 0}
set TBTVFileNotFound {}
set AppFile ../hls.app
set ApsFile sol1.aps
set AvePath ../..
set DefaultPlatform DefaultPlatform
set multiClockList {}
set SCPortClockMap {}
set intNbAccess 1
set PlatformFiles {{DefaultPlatform {xilinx/virtexuplus/virtexuplus}}}
set HPFPO 0
