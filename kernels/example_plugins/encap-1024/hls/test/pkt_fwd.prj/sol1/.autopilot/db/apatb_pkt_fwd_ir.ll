; ModuleID = '/home/billdai2/kernels/example_plugins/encap-1024/hls/test/pkt_fwd.prj/sol1/.autopilot/db/a.g.ld.5.gdce.bc'
source_filename = "llvm-link"
target datalayout = "e-m:e-i64:64-i128:128-i256:256-i512:512-i1024:1024-i2048:2048-i4096:4096-n8:16:32:64-S128-v16:16-v24:32-v32:32-v48:64-v96:128-v192:256-v256:256-v512:512-v1024:1024"
target triple = "fpga64-xilinx-none"

%"class.hls::stream.17" = type { %"struct.hls::axis" }
%"struct.hls::axis" = type { %struct.ap_uint.18, %struct.ap_uint.21, %struct.ap_uint.21, %struct.ap_uint.24, %struct.ap_uint.24, %struct.ap_uint.24, %struct.ap_uint.24 }
%struct.ap_uint.18 = type { %struct.ap_int_base.19 }
%struct.ap_int_base.19 = type { %struct.ssdm_int.20 }
%struct.ssdm_int.20 = type { i512 }
%struct.ap_uint.21 = type { %struct.ap_int_base.22 }
%struct.ap_int_base.22 = type { %struct.ssdm_int.23 }
%struct.ssdm_int.23 = type { i64 }
%struct.ap_uint.24 = type { %struct.ap_int_base.25 }
%struct.ap_int_base.25 = type { %struct.ssdm_int.26 }
%struct.ssdm_int.26 = type { i1 }

; Function Attrs: noinline
define void @apatb_pkt_fwd_ir(i16* %table, i16* %udpDestPort, i32* %latch, %"class.hls::stream.17"* %inStrm, %"class.hls::stream.17"* %outStrm) local_unnamed_addr #0 {
entry:
  %table_copy = alloca [256 x i16], align 512
  %udpDestPort_copy = alloca [4 x i16], align 512
  %latch_copy_0 = alloca i32, align 512
  %latch_copy_1 = alloca i32, align 512
  %latch_copy_2 = alloca i32, align 512
  %latch_copy_3 = alloca i32, align 512
  %latch_copy_4 = alloca i32, align 512
  %latch_copy_5 = alloca i32, align 512
  %latch_copy_6 = alloca i32, align 512
  %latch_copy_7 = alloca i32, align 512
  %latch_copy_8 = alloca i32, align 512
  %latch_copy_9 = alloca i32, align 512
  %latch_copy_10 = alloca i32, align 512
  %latch_copy_11 = alloca i32, align 512
  %latch_copy_12 = alloca i32, align 512
  %latch_copy_13 = alloca i32, align 512
  %latch_copy_14 = alloca i32, align 512
  %latch_copy_15 = alloca i32, align 512
  %inStrm_copy.data = alloca i512
  %inStrm_copy.keep = alloca i64
  %inStrm_copy.strb = alloca i64
  %inStrm_copy.last = alloca i1
  %outStrm_copy.data = alloca i512
  %outStrm_copy.keep = alloca i64
  %outStrm_copy.strb = alloca i64
  %outStrm_copy.last = alloca i1
  %0 = bitcast i16* %table to [256 x i16]*
  %1 = bitcast i16* %udpDestPort to [4 x i16]*
  %2 = bitcast i32* %latch to [16 x i32]*
  call void @copy_in([256 x i16]* %0, [256 x i16]* nonnull align 512 %table_copy, [4 x i16]* %1, [4 x i16]* nonnull align 512 %udpDestPort_copy, [16 x i32]* %2, i32* nonnull align 512 %latch_copy_0, i32* nonnull align 512 %latch_copy_1, i32* nonnull align 512 %latch_copy_2, i32* nonnull align 512 %latch_copy_3, i32* nonnull align 512 %latch_copy_4, i32* nonnull align 512 %latch_copy_5, i32* nonnull align 512 %latch_copy_6, i32* nonnull align 512 %latch_copy_7, i32* nonnull align 512 %latch_copy_8, i32* nonnull align 512 %latch_copy_9, i32* nonnull align 512 %latch_copy_10, i32* nonnull align 512 %latch_copy_11, i32* nonnull align 512 %latch_copy_12, i32* nonnull align 512 %latch_copy_13, i32* nonnull align 512 %latch_copy_14, i32* nonnull align 512 %latch_copy_15, %"class.hls::stream.17"* %inStrm, i512* %inStrm_copy.data, i64* %inStrm_copy.keep, i64* %inStrm_copy.strb, i1* %inStrm_copy.last, %"class.hls::stream.17"* %outStrm, i512* %outStrm_copy.data, i64* %outStrm_copy.keep, i64* %outStrm_copy.strb, i1* %outStrm_copy.last)
  %3 = getelementptr inbounds [256 x i16], [256 x i16]* %table_copy, i32 0, i32 0
  %4 = getelementptr inbounds [4 x i16], [4 x i16]* %udpDestPort_copy, i32 0, i32 0
  call void @apatb_pkt_fwd_hw(i16* %3, i16* %4, i32* %latch_copy_0, i32* %latch_copy_1, i32* %latch_copy_2, i32* %latch_copy_3, i32* %latch_copy_4, i32* %latch_copy_5, i32* %latch_copy_6, i32* %latch_copy_7, i32* %latch_copy_8, i32* %latch_copy_9, i32* %latch_copy_10, i32* %latch_copy_11, i32* %latch_copy_12, i32* %latch_copy_13, i32* %latch_copy_14, i32* %latch_copy_15, i512* %inStrm_copy.data, i64* %inStrm_copy.keep, i64* %inStrm_copy.strb, i1* %inStrm_copy.last, i512* %outStrm_copy.data, i64* %outStrm_copy.keep, i64* %outStrm_copy.strb, i1* %outStrm_copy.last)
  call void @copy_out([256 x i16]* %0, [256 x i16]* nonnull align 512 %table_copy, [4 x i16]* %1, [4 x i16]* nonnull align 512 %udpDestPort_copy, [16 x i32]* %2, i32* nonnull align 512 %latch_copy_0, i32* nonnull align 512 %latch_copy_1, i32* nonnull align 512 %latch_copy_2, i32* nonnull align 512 %latch_copy_3, i32* nonnull align 512 %latch_copy_4, i32* nonnull align 512 %latch_copy_5, i32* nonnull align 512 %latch_copy_6, i32* nonnull align 512 %latch_copy_7, i32* nonnull align 512 %latch_copy_8, i32* nonnull align 512 %latch_copy_9, i32* nonnull align 512 %latch_copy_10, i32* nonnull align 512 %latch_copy_11, i32* nonnull align 512 %latch_copy_12, i32* nonnull align 512 %latch_copy_13, i32* nonnull align 512 %latch_copy_14, i32* nonnull align 512 %latch_copy_15, %"class.hls::stream.17"* %inStrm, i512* %inStrm_copy.data, i64* %inStrm_copy.keep, i64* %inStrm_copy.strb, i1* %inStrm_copy.last, %"class.hls::stream.17"* %outStrm, i512* %outStrm_copy.data, i64* %outStrm_copy.keep, i64* %outStrm_copy.strb, i1* %outStrm_copy.last)
  ret void
}

; Function Attrs: argmemonly noinline
define internal fastcc void @onebyonecpy_hls.p0a256i16([256 x i16]* noalias align 512, [256 x i16]* noalias readonly) unnamed_addr #1 {
entry:
  %2 = icmp eq [256 x i16]* %0, null
  %3 = icmp eq [256 x i16]* %1, null
  %4 = or i1 %2, %3
  br i1 %4, label %ret, label %copy

copy:                                             ; preds = %entry
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %copy
  %for.loop.idx3 = phi i64 [ 0, %copy ], [ %for.loop.idx.next, %for.loop ]
  %dst.addr.gep1 = getelementptr [256 x i16], [256 x i16]* %0, i64 0, i64 %for.loop.idx3
  %5 = bitcast i16* %dst.addr.gep1 to i8*
  %src.addr.gep2 = getelementptr [256 x i16], [256 x i16]* %1, i64 0, i64 %for.loop.idx3
  %6 = bitcast i16* %src.addr.gep2 to i8*
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %5, i8* align 1 %6, i64 2, i1 false)
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx3, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, 256
  br i1 %exitcond, label %for.loop, label %ret

ret:                                              ; preds = %for.loop, %entry
  ret void
}

; Function Attrs: argmemonly nounwind
declare void @llvm.memcpy.p0i8.p0i8.i64(i8* nocapture writeonly, i8* nocapture readonly, i64, i1) #2

; Function Attrs: argmemonly noinline
define internal fastcc void @onebyonecpy_hls.p0a4i16([4 x i16]* noalias align 512, [4 x i16]* noalias readonly) unnamed_addr #1 {
entry:
  %2 = icmp eq [4 x i16]* %0, null
  %3 = icmp eq [4 x i16]* %1, null
  %4 = or i1 %2, %3
  br i1 %4, label %ret, label %copy

copy:                                             ; preds = %entry
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %copy
  %for.loop.idx3 = phi i64 [ 0, %copy ], [ %for.loop.idx.next, %for.loop ]
  %dst.addr.gep1 = getelementptr [4 x i16], [4 x i16]* %0, i64 0, i64 %for.loop.idx3
  %5 = bitcast i16* %dst.addr.gep1 to i8*
  %src.addr.gep2 = getelementptr [4 x i16], [4 x i16]* %1, i64 0, i64 %for.loop.idx3
  %6 = bitcast i16* %src.addr.gep2 to i8*
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %5, i8* align 1 %6, i64 2, i1 false)
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx3, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, 4
  br i1 %exitcond, label %for.loop, label %ret

ret:                                              ; preds = %for.loop, %entry
  ret void
}

; Function Attrs: nounwind
declare void @llvm.assume(i1) #3

; Function Attrs: argmemonly noinline
define internal void @onebyonecpy_hls.p0a16i32.76.77(i32* noalias align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" %_0, i32* noalias align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" %_1, i32* noalias align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" %_2, i32* noalias align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" %_3, i32* noalias align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" %_4, i32* noalias align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" %_5, i32* noalias align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" %_6, i32* noalias align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" %_7, i32* noalias align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" %_8, i32* noalias align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" %_9, i32* noalias align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" %_10, i32* noalias align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" %_11, i32* noalias align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" %_12, i32* noalias align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" %_13, i32* noalias align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" %_14, i32* noalias align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" %_15, [16 x i32]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1") #1 {
entry:
  %1 = icmp eq i32* %_0, null
  %2 = icmp eq [16 x i32]* %0, null
  %3 = or i1 %1, %2
  br i1 %3, label %ret, label %copy

copy:                                             ; preds = %entry
  %_01 = bitcast i32* %_0 to i8*
  %_16 = bitcast i32* %_1 to i8*
  %_27 = bitcast i32* %_2 to i8*
  %_38 = bitcast i32* %_3 to i8*
  %_49 = bitcast i32* %_4 to i8*
  %_510 = bitcast i32* %_5 to i8*
  %_611 = bitcast i32* %_6 to i8*
  %_712 = bitcast i32* %_7 to i8*
  %_813 = bitcast i32* %_8 to i8*
  %_914 = bitcast i32* %_9 to i8*
  %_1015 = bitcast i32* %_10 to i8*
  %_1116 = bitcast i32* %_11 to i8*
  %_1217 = bitcast i32* %_12 to i8*
  %_1318 = bitcast i32* %_13 to i8*
  %_1419 = bitcast i32* %_14 to i8*
  %_1520 = bitcast i32* %_15 to i8*
  br label %for.loop

for.loop:                                         ; preds = %.exit, %copy
  %for.loop.idx3 = phi i64 [ 0, %copy ], [ %for.loop.idx.next, %.exit ]
  %src.addr.gep2 = getelementptr [16 x i32], [16 x i32]* %0, i64 0, i64 %for.loop.idx3
  %4 = bitcast i32* %src.addr.gep2 to i8*
  switch i64 %for.loop.idx3, label %.case.15 [
    i64 0, label %.case.0
    i64 1, label %.case.1
    i64 2, label %.case.2
    i64 3, label %.case.3
    i64 4, label %.case.4
    i64 5, label %.case.5
    i64 6, label %.case.6
    i64 7, label %.case.7
    i64 8, label %.case.8
    i64 9, label %.case.9
    i64 10, label %.case.10
    i64 11, label %.case.11
    i64 12, label %.case.12
    i64 13, label %.case.13
    i64 14, label %.case.14
  ]

.case.0:                                          ; preds = %for.loop
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %_01, i8* align 1 %4, i64 4, i1 false)
  br label %.exit

.case.1:                                          ; preds = %for.loop
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %_16, i8* align 1 %4, i64 4, i1 false)
  br label %.exit

.case.2:                                          ; preds = %for.loop
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %_27, i8* align 1 %4, i64 4, i1 false)
  br label %.exit

.case.3:                                          ; preds = %for.loop
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %_38, i8* align 1 %4, i64 4, i1 false)
  br label %.exit

.case.4:                                          ; preds = %for.loop
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %_49, i8* align 1 %4, i64 4, i1 false)
  br label %.exit

.case.5:                                          ; preds = %for.loop
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %_510, i8* align 1 %4, i64 4, i1 false)
  br label %.exit

.case.6:                                          ; preds = %for.loop
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %_611, i8* align 1 %4, i64 4, i1 false)
  br label %.exit

.case.7:                                          ; preds = %for.loop
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %_712, i8* align 1 %4, i64 4, i1 false)
  br label %.exit

.case.8:                                          ; preds = %for.loop
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %_813, i8* align 1 %4, i64 4, i1 false)
  br label %.exit

.case.9:                                          ; preds = %for.loop
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %_914, i8* align 1 %4, i64 4, i1 false)
  br label %.exit

.case.10:                                         ; preds = %for.loop
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %_1015, i8* align 1 %4, i64 4, i1 false)
  br label %.exit

.case.11:                                         ; preds = %for.loop
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %_1116, i8* align 1 %4, i64 4, i1 false)
  br label %.exit

.case.12:                                         ; preds = %for.loop
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %_1217, i8* align 1 %4, i64 4, i1 false)
  br label %.exit

.case.13:                                         ; preds = %for.loop
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %_1318, i8* align 1 %4, i64 4, i1 false)
  br label %.exit

.case.14:                                         ; preds = %for.loop
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %_1419, i8* align 1 %4, i64 4, i1 false)
  br label %.exit

.case.15:                                         ; preds = %for.loop
  %5 = icmp eq i64 %for.loop.idx3, 15
  call void @llvm.assume(i1 %5)
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %_1520, i8* align 1 %4, i64 4, i1 false)
  br label %.exit

.exit:                                            ; preds = %.case.15, %.case.14, %.case.13, %.case.12, %.case.11, %.case.10, %.case.9, %.case.8, %.case.7, %.case.6, %.case.5, %.case.4, %.case.3, %.case.2, %.case.1, %.case.0
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx3, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, 16
  br i1 %exitcond, label %for.loop, label %ret

ret:                                              ; preds = %.exit, %entry
  ret void
}

; Function Attrs: argmemonly noinline
define internal void @copy_in([256 x i16]* readonly "orig.arg.no"="0", [256 x i16]* noalias align 512 "orig.arg.no"="1", [4 x i16]* readonly "orig.arg.no"="2", [4 x i16]* noalias align 512 "orig.arg.no"="3", [16 x i32]* readonly "orig.arg.no"="4", i32* noalias align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" %_0, i32* noalias align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" %_1, i32* noalias align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" %_2, i32* noalias align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" %_3, i32* noalias align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" %_4, i32* noalias align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" %_5, i32* noalias align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" %_6, i32* noalias align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" %_7, i32* noalias align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" %_8, i32* noalias align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" %_9, i32* noalias align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" %_10, i32* noalias align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" %_11, i32* noalias align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" %_12, i32* noalias align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" %_13, i32* noalias align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" %_14, i32* noalias align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" %_15, %"class.hls::stream.17"* "orig.arg.no"="6", i512* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="22.0" %_V_data_V, i64* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="22.1" %_V_keep_V, i64* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="22.2" %_V_strb_V, i1* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="22.3" %_V_last_V, %"class.hls::stream.17"* "orig.arg.no"="8", i512* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="9" "unpacked"="24.0" %_V_data_V1, i64* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="9" "unpacked"="24.1" %_V_keep_V2, i64* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="9" "unpacked"="24.2" %_V_strb_V3, i1* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="9" "unpacked"="24.3" %_V_last_V4) #4 {
entry:
  call fastcc void @onebyonecpy_hls.p0a256i16([256 x i16]* align 512 %1, [256 x i16]* %0)
  call fastcc void @onebyonecpy_hls.p0a4i16([4 x i16]* align 512 %3, [4 x i16]* %2)
  call void @onebyonecpy_hls.p0a16i32.76.77(i32* align 512 %_0, i32* align 512 %_1, i32* align 512 %_2, i32* align 512 %_3, i32* align 512 %_4, i32* align 512 %_5, i32* align 512 %_6, i32* align 512 %_7, i32* align 512 %_8, i32* align 512 %_9, i32* align 512 %_10, i32* align 512 %_11, i32* align 512 %_12, i32* align 512 %_13, i32* align 512 %_14, i32* align 512 %_15, [16 x i32]* %4)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream.17.99"(i512* %_V_data_V, i64* %_V_keep_V, i64* %_V_strb_V, i1* %_V_last_V, %"class.hls::stream.17"* %5)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream.17.99"(i512* %_V_data_V1, i64* %_V_keep_V2, i64* %_V_strb_V3, i1* %_V_last_V4, %"class.hls::stream.17"* %6)
  ret void
}

; Function Attrs: argmemonly noinline
define internal void @onebyonecpy_hls.p0a16i32.84.85([16 x i32]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0", i32* noalias readonly align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" %_0, i32* noalias readonly align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" %_1, i32* noalias readonly align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" %_2, i32* noalias readonly align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" %_3, i32* noalias readonly align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" %_4, i32* noalias readonly align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" %_5, i32* noalias readonly align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" %_6, i32* noalias readonly align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" %_7, i32* noalias readonly align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" %_8, i32* noalias readonly align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" %_9, i32* noalias readonly align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" %_10, i32* noalias readonly align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" %_11, i32* noalias readonly align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" %_12, i32* noalias readonly align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" %_13, i32* noalias readonly align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" %_14, i32* noalias readonly align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" %_15) #1 {
entry:
  %1 = icmp eq [16 x i32]* %0, null
  %2 = icmp eq i32* %_0, null
  %3 = or i1 %1, %2
  br i1 %3, label %ret, label %copy

copy:                                             ; preds = %entry
  %_01 = bitcast i32* %_0 to i8*
  %_16 = bitcast i32* %_1 to i8*
  %_27 = bitcast i32* %_2 to i8*
  %_38 = bitcast i32* %_3 to i8*
  %_49 = bitcast i32* %_4 to i8*
  %_510 = bitcast i32* %_5 to i8*
  %_611 = bitcast i32* %_6 to i8*
  %_712 = bitcast i32* %_7 to i8*
  %_813 = bitcast i32* %_8 to i8*
  %_914 = bitcast i32* %_9 to i8*
  %_1015 = bitcast i32* %_10 to i8*
  %_1116 = bitcast i32* %_11 to i8*
  %_1217 = bitcast i32* %_12 to i8*
  %_1318 = bitcast i32* %_13 to i8*
  %_1419 = bitcast i32* %_14 to i8*
  %_1520 = bitcast i32* %_15 to i8*
  br label %for.loop

for.loop:                                         ; preds = %.exit, %copy
  %for.loop.idx3 = phi i64 [ 0, %copy ], [ %for.loop.idx.next, %.exit ]
  %dst.addr.gep1 = getelementptr [16 x i32], [16 x i32]* %0, i64 0, i64 %for.loop.idx3
  %4 = bitcast i32* %dst.addr.gep1 to i8*
  switch i64 %for.loop.idx3, label %.case.15 [
    i64 0, label %.case.0
    i64 1, label %.case.1
    i64 2, label %.case.2
    i64 3, label %.case.3
    i64 4, label %.case.4
    i64 5, label %.case.5
    i64 6, label %.case.6
    i64 7, label %.case.7
    i64 8, label %.case.8
    i64 9, label %.case.9
    i64 10, label %.case.10
    i64 11, label %.case.11
    i64 12, label %.case.12
    i64 13, label %.case.13
    i64 14, label %.case.14
  ]

.case.0:                                          ; preds = %for.loop
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %4, i8* align 1 %_01, i64 4, i1 false)
  br label %.exit

.case.1:                                          ; preds = %for.loop
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %4, i8* align 1 %_16, i64 4, i1 false)
  br label %.exit

.case.2:                                          ; preds = %for.loop
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %4, i8* align 1 %_27, i64 4, i1 false)
  br label %.exit

.case.3:                                          ; preds = %for.loop
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %4, i8* align 1 %_38, i64 4, i1 false)
  br label %.exit

.case.4:                                          ; preds = %for.loop
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %4, i8* align 1 %_49, i64 4, i1 false)
  br label %.exit

.case.5:                                          ; preds = %for.loop
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %4, i8* align 1 %_510, i64 4, i1 false)
  br label %.exit

.case.6:                                          ; preds = %for.loop
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %4, i8* align 1 %_611, i64 4, i1 false)
  br label %.exit

.case.7:                                          ; preds = %for.loop
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %4, i8* align 1 %_712, i64 4, i1 false)
  br label %.exit

.case.8:                                          ; preds = %for.loop
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %4, i8* align 1 %_813, i64 4, i1 false)
  br label %.exit

.case.9:                                          ; preds = %for.loop
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %4, i8* align 1 %_914, i64 4, i1 false)
  br label %.exit

.case.10:                                         ; preds = %for.loop
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %4, i8* align 1 %_1015, i64 4, i1 false)
  br label %.exit

.case.11:                                         ; preds = %for.loop
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %4, i8* align 1 %_1116, i64 4, i1 false)
  br label %.exit

.case.12:                                         ; preds = %for.loop
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %4, i8* align 1 %_1217, i64 4, i1 false)
  br label %.exit

.case.13:                                         ; preds = %for.loop
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %4, i8* align 1 %_1318, i64 4, i1 false)
  br label %.exit

.case.14:                                         ; preds = %for.loop
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %4, i8* align 1 %_1419, i64 4, i1 false)
  br label %.exit

.case.15:                                         ; preds = %for.loop
  %5 = icmp eq i64 %for.loop.idx3, 15
  call void @llvm.assume(i1 %5)
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %4, i8* align 1 %_1520, i64 4, i1 false)
  br label %.exit

.exit:                                            ; preds = %.case.15, %.case.14, %.case.13, %.case.12, %.case.11, %.case.10, %.case.9, %.case.8, %.case.7, %.case.6, %.case.5, %.case.4, %.case.3, %.case.2, %.case.1, %.case.0
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx3, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, 16
  br i1 %exitcond, label %for.loop, label %ret

ret:                                              ; preds = %.exit, %entry
  ret void
}

; Function Attrs: argmemonly noinline
define internal void @copy_out([256 x i16]* "orig.arg.no"="0", [256 x i16]* noalias readonly align 512 "orig.arg.no"="1", [4 x i16]* "orig.arg.no"="2", [4 x i16]* noalias readonly align 512 "orig.arg.no"="3", [16 x i32]* "orig.arg.no"="4", i32* noalias readonly align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" %_0, i32* noalias readonly align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" %_1, i32* noalias readonly align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" %_2, i32* noalias readonly align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" %_3, i32* noalias readonly align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" %_4, i32* noalias readonly align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" %_5, i32* noalias readonly align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" %_6, i32* noalias readonly align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" %_7, i32* noalias readonly align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" %_8, i32* noalias readonly align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" %_9, i32* noalias readonly align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" %_10, i32* noalias readonly align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" %_11, i32* noalias readonly align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" %_12, i32* noalias readonly align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" %_13, i32* noalias readonly align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" %_14, i32* noalias readonly align 512 "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" %_15, %"class.hls::stream.17"* "orig.arg.no"="6", i512* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="22.0" %_V_data_V, i64* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="22.1" %_V_keep_V, i64* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="22.2" %_V_strb_V, i1* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="22.3" %_V_last_V, %"class.hls::stream.17"* "orig.arg.no"="8", i512* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="9" "unpacked"="24.0" %_V_data_V1, i64* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="9" "unpacked"="24.1" %_V_keep_V2, i64* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="9" "unpacked"="24.2" %_V_strb_V3, i1* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="9" "unpacked"="24.3" %_V_last_V4) #5 {
entry:
  call fastcc void @onebyonecpy_hls.p0a256i16([256 x i16]* %0, [256 x i16]* align 512 %1)
  call fastcc void @onebyonecpy_hls.p0a4i16([4 x i16]* %2, [4 x i16]* align 512 %3)
  call void @onebyonecpy_hls.p0a16i32.84.85([16 x i32]* %4, i32* align 512 %_0, i32* align 512 %_1, i32* align 512 %_2, i32* align 512 %_3, i32* align 512 %_4, i32* align 512 %_5, i32* align 512 %_6, i32* align 512 %_7, i32* align 512 %_8, i32* align 512 %_9, i32* align 512 %_10, i32* align 512 %_11, i32* align 512 %_12, i32* align 512 %_13, i32* align 512 %_14, i32* align 512 %_15)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream.17"(%"class.hls::stream.17"* %5, i512* %_V_data_V, i64* %_V_keep_V, i64* %_V_strb_V, i1* %_V_last_V)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream.17"(%"class.hls::stream.17"* %6, i512* %_V_data_V1, i64* %_V_keep_V2, i64* %_V_strb_V3, i1* %_V_last_V4)
  ret void
}

; Function Attrs: argmemonly noinline
define internal fastcc void @"onebyonecpy_hls.p0class.hls::stream.17"(%"class.hls::stream.17"* noalias align 512 "fpga.caller.interfaces"="layout_transformed", i512* noalias "fpga.caller.interfaces"="layout_transformed" "unpacked"="1.0" %_V_data_V, i64* noalias "fpga.caller.interfaces"="layout_transformed" "unpacked"="1.1" %_V_keep_V, i64* noalias "fpga.caller.interfaces"="layout_transformed" "unpacked"="1.2" %_V_strb_V, i1* noalias "fpga.caller.interfaces"="layout_transformed" "unpacked"="1.3" %_V_last_V) unnamed_addr #1 {
entry:
  %1 = icmp eq %"class.hls::stream.17"* %0, null
  %2 = or i1 %1, false
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  call fastcc void @"streamcpy_hls.p0class.hls::stream.17.93"(%"class.hls::stream.17"* nonnull align 512 %0, i512* %_V_data_V, i64* %_V_keep_V, i64* %_V_strb_V, i1* %_V_last_V)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline
define internal fastcc void @"streamcpy_hls.p0class.hls::stream.17.93"(%"class.hls::stream.17"* noalias nocapture align 512 "fpga.caller.interfaces"="layout_transformed", i512* noalias nocapture "fpga.caller.interfaces"="layout_transformed" "unpacked"="1.0" %_V_data_V, i64* noalias nocapture "fpga.caller.interfaces"="layout_transformed" "unpacked"="1.1" %_V_keep_V, i64* noalias nocapture "fpga.caller.interfaces"="layout_transformed" "unpacked"="1.2" %_V_strb_V, i1* noalias nocapture "fpga.caller.interfaces"="layout_transformed" "unpacked"="1.3" %_V_last_V) unnamed_addr #6 {
entry:
  %1 = alloca %"class.hls::stream.17"
  %2 = alloca i512
  %3 = alloca i64
  %4 = alloca i64
  %5 = alloca i1
  br label %empty

empty:                                            ; preds = %push, %entry
  %6 = bitcast i512* %_V_data_V to i8*
  %7 = call i1 @fpga_fifo_not_empty_64(i8* %6)
  br i1 %7, label %push, label %ret

push:                                             ; preds = %empty
  %8 = bitcast i512* %2 to i8*
  %9 = bitcast i512* %_V_data_V to i8*
  call void @fpga_fifo_pop_64(i8* %8, i8* %9)
  %10 = load volatile i512, i512* %2
  %11 = getelementptr inbounds %"class.hls::stream.17", %"class.hls::stream.17"* %1, i32 0, i32 0, i32 0
  %12 = bitcast %struct.ap_uint.18* %11 to i512*
  store i512 %10, i512* %12
  %13 = bitcast i64* %4 to i8*
  %14 = bitcast i64* %_V_keep_V to i8*
  call void @fpga_fifo_pop_8(i8* %13, i8* %14)
  %15 = load volatile i64, i64* %4
  %16 = getelementptr inbounds %"class.hls::stream.17", %"class.hls::stream.17"* %1, i32 0, i32 0, i32 1
  %17 = bitcast %struct.ap_uint.21* %16 to i64*
  store i64 %15, i64* %17
  %18 = bitcast i64* %3 to i8*
  %19 = bitcast i64* %_V_strb_V to i8*
  call void @fpga_fifo_pop_8(i8* %18, i8* %19)
  %20 = load volatile i64, i64* %3
  %21 = getelementptr inbounds %"class.hls::stream.17", %"class.hls::stream.17"* %1, i32 0, i32 0, i32 2
  %22 = bitcast %struct.ap_uint.21* %21 to i64*
  store i64 %20, i64* %22
  %23 = bitcast i1* %5 to i8*
  %24 = bitcast i1* %_V_last_V to i8*
  call void @fpga_fifo_pop_1(i8* %23, i8* %24)
  %25 = bitcast i1* %5 to i8*
  %26 = load i8, i8* %25
  %27 = trunc i8 %26 to i1
  %28 = getelementptr inbounds %"class.hls::stream.17", %"class.hls::stream.17"* %1, i32 0, i32 0, i32 4
  %29 = bitcast %struct.ap_uint.24* %28 to i1*
  store i1 %27, i1* %29
  %30 = bitcast %"class.hls::stream.17"* %1 to i8*
  %31 = bitcast %"class.hls::stream.17"* %0 to i8*
  call void @fpga_fifo_push_128(i8* %30, i8* %31)
  br label %empty, !llvm.loop !5

ret:                                              ; preds = %empty
  ret void
}

; Function Attrs: argmemonly noinline
define internal fastcc void @"onebyonecpy_hls.p0class.hls::stream.17.99"(i512* noalias "fpga.caller.interfaces"="layout_transformed" "unpacked"="0.0" %_V_data_V, i64* noalias "fpga.caller.interfaces"="layout_transformed" "unpacked"="0.1" %_V_keep_V, i64* noalias "fpga.caller.interfaces"="layout_transformed" "unpacked"="0.2" %_V_strb_V, i1* noalias "fpga.caller.interfaces"="layout_transformed" "unpacked"="0.3" %_V_last_V, %"class.hls::stream.17"* noalias "fpga.caller.interfaces"="layout_transformed") unnamed_addr #1 {
entry:
  %1 = icmp eq %"class.hls::stream.17"* %0, null
  %2 = or i1 false, %1
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  call fastcc void @"streamcpy_hls.p0class.hls::stream.17.102"(i512* %_V_data_V, i64* %_V_keep_V, i64* %_V_strb_V, i1* %_V_last_V, %"class.hls::stream.17"* nonnull %0)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline
define internal fastcc void @"streamcpy_hls.p0class.hls::stream.17.102"(i512* noalias nocapture "fpga.caller.interfaces"="layout_transformed" "unpacked"="0.0" %_V_data_V, i64* noalias nocapture "fpga.caller.interfaces"="layout_transformed" "unpacked"="0.1" %_V_keep_V, i64* noalias nocapture "fpga.caller.interfaces"="layout_transformed" "unpacked"="0.2" %_V_strb_V, i1* noalias nocapture "fpga.caller.interfaces"="layout_transformed" "unpacked"="0.3" %_V_last_V, %"class.hls::stream.17"* noalias nocapture "fpga.caller.interfaces"="layout_transformed") unnamed_addr #6 {
entry:
  %1 = alloca %"class.hls::stream.17"
  %2 = alloca %"class.hls::stream.17"
  br label %empty

empty:                                            ; preds = %push, %entry
  %3 = bitcast %"class.hls::stream.17"* %0 to i8*
  %4 = call i1 @fpga_fifo_not_empty_128(i8* %3)
  br i1 %4, label %push, label %ret

push:                                             ; preds = %empty
  %5 = bitcast %"class.hls::stream.17"* %2 to i8*
  %6 = bitcast %"class.hls::stream.17"* %0 to i8*
  call void @fpga_fifo_pop_128(i8* %5, i8* %6)
  %7 = load volatile %"class.hls::stream.17", %"class.hls::stream.17"* %2
  store %"class.hls::stream.17" %7, %"class.hls::stream.17"* %1
  %8 = getelementptr inbounds %"class.hls::stream.17", %"class.hls::stream.17"* %1, i32 0, i32 0, i32 0
  %9 = bitcast %struct.ap_uint.18* %8 to i512*
  %10 = bitcast i512* %9 to i8*
  %11 = bitcast i512* %_V_data_V to i8*
  call void @fpga_fifo_push_64(i8* %10, i8* %11)
  %12 = getelementptr inbounds %"class.hls::stream.17", %"class.hls::stream.17"* %1, i32 0, i32 0, i32 1
  %13 = bitcast %struct.ap_uint.21* %12 to i64*
  %14 = bitcast i64* %13 to i8*
  %15 = bitcast i64* %_V_keep_V to i8*
  call void @fpga_fifo_push_8(i8* %14, i8* %15)
  %16 = getelementptr inbounds %"class.hls::stream.17", %"class.hls::stream.17"* %1, i32 0, i32 0, i32 2
  %17 = bitcast %struct.ap_uint.21* %16 to i64*
  %18 = bitcast i64* %17 to i8*
  %19 = bitcast i64* %_V_strb_V to i8*
  call void @fpga_fifo_push_8(i8* %18, i8* %19)
  %20 = getelementptr inbounds %"class.hls::stream.17", %"class.hls::stream.17"* %1, i32 0, i32 0, i32 4
  %21 = bitcast %struct.ap_uint.24* %20 to i1*
  %22 = bitcast i1* %21 to i8*
  %23 = bitcast i1* %_V_last_V to i8*
  call void @fpga_fifo_push_1(i8* %22, i8* %23)
  br label %empty, !llvm.loop !5

ret:                                              ; preds = %empty
  ret void
}

declare void @apatb_pkt_fwd_hw(i16*, i16*, i32*, i32*, i32*, i32*, i32*, i32*, i32*, i32*, i32*, i32*, i32*, i32*, i32*, i32*, i32*, i32*, i512*, i64*, i64*, i1*, i512*, i64*, i64*, i1*)

define void @pkt_fwd_hw_stub_wrapper(i16*, i16*, i32*, i32*, i32*, i32*, i32*, i32*, i32*, i32*, i32*, i32*, i32*, i32*, i32*, i32*, i32*, i32*, i512*, i64*, i64*, i1*, i512*, i64*, i64*, i1*) #7 {
entry:
  %26 = alloca [16 x i32]
  %27 = alloca %"class.hls::stream.17"
  %28 = alloca %"class.hls::stream.17"
  %29 = bitcast i16* %0 to [256 x i16]*
  %30 = bitcast i16* %1 to [4 x i16]*
  call void @copy_out([256 x i16]* null, [256 x i16]* %29, [4 x i16]* null, [4 x i16]* %30, [16 x i32]* %26, i32* %2, i32* %3, i32* %4, i32* %5, i32* %6, i32* %7, i32* %8, i32* %9, i32* %10, i32* %11, i32* %12, i32* %13, i32* %14, i32* %15, i32* %16, i32* %17, %"class.hls::stream.17"* %27, i512* %18, i64* %19, i64* %20, i1* %21, %"class.hls::stream.17"* %28, i512* %22, i64* %23, i64* %24, i1* %25)
  %31 = bitcast [256 x i16]* %29 to i16*
  %32 = bitcast [4 x i16]* %30 to i16*
  %33 = bitcast [16 x i32]* %26 to i32*
  call void @pkt_fwd_hw_stub(i16* %31, i16* %32, i32* %33, %"class.hls::stream.17"* %27, %"class.hls::stream.17"* %28)
  call void @copy_in([256 x i16]* null, [256 x i16]* %29, [4 x i16]* null, [4 x i16]* %30, [16 x i32]* %26, i32* %2, i32* %3, i32* %4, i32* %5, i32* %6, i32* %7, i32* %8, i32* %9, i32* %10, i32* %11, i32* %12, i32* %13, i32* %14, i32* %15, i32* %16, i32* %17, %"class.hls::stream.17"* %27, i512* %18, i64* %19, i64* %20, i1* %21, %"class.hls::stream.17"* %28, i512* %22, i64* %23, i64* %24, i1* %25)
  ret void
}

declare void @pkt_fwd_hw_stub(i16*, i16*, i32*, %"class.hls::stream.17"*, %"class.hls::stream.17"*)

declare i1 @fpga_fifo_not_empty_128(i8*)

declare i1 @fpga_fifo_not_empty_64(i8*)

declare void @fpga_fifo_pop_128(i8*, i8*)

declare void @fpga_fifo_pop_64(i8*, i8*)

declare void @fpga_fifo_pop_8(i8*, i8*)

declare void @fpga_fifo_pop_1(i8*, i8*)

declare void @fpga_fifo_push_128(i8*, i8*)

declare void @fpga_fifo_push_64(i8*, i8*)

declare void @fpga_fifo_push_8(i8*, i8*)

declare void @fpga_fifo_push_1(i8*, i8*)

attributes #0 = { noinline "fpga.wrapper.func"="wrapper" }
attributes #1 = { argmemonly noinline "fpga.wrapper.func"="onebyonecpy_hls" }
attributes #2 = { argmemonly nounwind }
attributes #3 = { nounwind }
attributes #4 = { argmemonly noinline "fpga.wrapper.func"="copyin" }
attributes #5 = { argmemonly noinline "fpga.wrapper.func"="copyout" }
attributes #6 = { argmemonly noinline "fpga.wrapper.func"="streamcpy_hls" }
attributes #7 = { "fpga.wrapper.func"="stub" }

!llvm.dbg.cu = !{}
!llvm.ident = !{!0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0}
!llvm.module.flags = !{!1, !2, !3}
!blackbox_cfg = !{!4}

!0 = !{!"clang version 7.0.0 "}
!1 = !{i32 2, !"Dwarf Version", i32 4}
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{}
!5 = distinct !{!5, !6}
!6 = !{!"llvm.loop.rotate.disable"}
