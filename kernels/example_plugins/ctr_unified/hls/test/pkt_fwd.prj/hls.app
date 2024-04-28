<AutoPilot:project xmlns:AutoPilot="com.autoesl.autopilot.project" projectType="C/C++" top="ctr_unified_send" name="pkt_fwd.prj">
    <includePaths/>
    <libraryFlag/>
    <files>
        <file name="../../test.cpp" sc="0" tb="1" cflags=" -I../../../.  -I../../../include/hw/.  -D__SMARTNIC_PKT_FWD_DEBUG__=1 -Wno-unknown-pragmas" csimflags=" -Wno-unknown-pragmas" blackbox="false"/>
        <file name="../../test_nop.bin" sc="0" tb="1" cflags=" -I../../../.  -I../../../include/hw/.  -D__SMARTNIC_PKT_FWD_DEBUG__=1 -Wno-unknown-pragmas" csimflags=" -Wno-unknown-pragmas" blackbox="false"/>
        <file name="../../test_drop.bin" sc="0" tb="1" cflags=" -I../../../.  -I../../../include/hw/.  -D__SMARTNIC_PKT_FWD_DEBUG__=1 -Wno-unknown-pragmas" csimflags=" -Wno-unknown-pragmas" blackbox="false"/>
        <file name="../ctr_unified_send.cpp" sc="0" tb="false" cflags="-I../. -I../include/hw/. -D__SMARTNIC_PKT_FWD_DEBUG__=1 -DTEST_PKT_NUM=5" csimflags="" blackbox="false"/>
    </files>
    <solutions>
        <solution name="sol1" status=""/>
    </solutions>
    <Simulation argv="">
        <SimFlow name="csim" setup="false" optimizeCompile="false" clean="false" ldflags="" mflags=""/>
    </Simulation>
</AutoPilot:project>

