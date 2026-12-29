// SPDX-License-Identifier: Apache-2.0
`timescale 1ns/1ps
module tb;
    reg clk=0, rst=1;
    always #5 clk=~clk;
    reg [576:0] stimulus[0:4095], expected[0:4095];
    integer n_in,n_out, sent=0, seen=0, cycles=0;
    reg [31:0] seed=32'hcd54f3ee;
    reg ready=0, valid=0, load=0, dst=0;
    reg [127:0] base=0;
    wire [576:0] inbeat=stimulus[sent];
    wire [511:0] data;
    wire [63:0] keep;
    wire last, ov, ir;
    wire [576:0] outbeat={last,keep,data};
    wire take=valid && ir;
    wire [127:0] key=128'h000102030405060708090a0b0c0d0e0f;
`ifdef LOOPBACK
    wire [511:0] link_data;
    wire [63:0] link_keep;
    wire link_last, link_valid, link_ready;
    reg [127:0] rx_base=0;
    always @(posedge clk)
        if (rst) rx_base <= 0;
        else if (link_valid && link_ready && link_last) rx_base <= rx_base+128'd4096;
    vxlan_ctr_tx tx(clk,rst,inbeat[511:0],inbeat[575:512],inbeat[576],valid,ir,
        link_data,link_keep,link_last,link_valid,link_ready,1'b1,24'h123456,
        48'h112233445566,48'haabbccddeeff,16'd12345,16'd4789,load,dst,1'b1,
        dst ? 32'h0a000002 : 32'h0a000001,dst ? 32'hc0000202 : 32'hc0000201,key,base);
    vxlan_ctr_rx rx(clk,rst,link_data,link_keep,link_last,link_valid,link_ready,
        data,keep,last,ov,ready,1'b1,24'h123456,16'd4789,key,rx_base);
`elsif RX
    vxlan_ctr_rx dut(clk,rst,inbeat[511:0],inbeat[575:512],inbeat[576],valid,ir,
        data,keep,last,ov,ready,1'b1,24'h123456,16'd4789,key,base);
`elsif COMBINED
    vxlan_ctr_tx dut(clk,rst,inbeat[511:0],inbeat[575:512],inbeat[576],valid,ir,
        data,keep,last,ov,ready,1'b1,24'h123456,48'h112233445566,48'haabbccddeeff,
        16'd12345,16'd4789,load,dst,1'b1,dst ? 32'h0a000002 : 32'h0a000001,
        dst ? 32'hc0000202 : 32'hc0000201,key,base);
`elsif VX
    pkt_fwd #(.HLS_LAYOUT(`LAYOUT),.ENCAP_UDP(1)) dut(clk,rst,inbeat[511:0],inbeat[575:512],inbeat[576],valid,ir,
        data,keep,last,ov,ready,1'b1,24'h123456,48'h112233445566,48'haabbccddeeff,
        16'd12345,16'd4789,load,dst,1'b1,dst ? 32'h0a000002 : 32'h0a000001,
        dst ? 32'hc0000202 : 32'hc0000201);
`else
    `DUT #(.HLS_LAYOUT(`LAYOUT)) dut(clk,rst,inbeat[511:0],inbeat[575:512],inbeat[576],
        valid,ir,data,keep,last,ov,ready,key,base);
`endif
    initial begin
        if (!$value$plusargs("in=%d",n_in) || !$value$plusargs("out=%d",n_out)) $finish;
        $readmemh("in.hex",stimulus,0,n_in-1);
        $readmemh("out.hex",expected,0,n_out-1);
        if ($test$plusargs("trace")) begin
            $dumpfile("trace.vcd");
            $dumpvars(1,tb);
        end
        repeat(3) @(negedge clk);
        rst=0;
        load=1;
        @(negedge clk);
        dst=1;
        @(negedge clk);
        load=0;
        valid=1;
    end
    reg stalled=0;
    reg [576:0] held;
    integer j, drain=0;
    always @(posedge clk) if (!rst && !load) begin
        cycles <= cycles+1;
        seed <= {seed[30:0],seed[31]^seed[21]^seed[1]^seed[0]};
        ready <= seed[3] || seed[5];
        if (stalled && (ov!==1 || held!==outbeat)) begin
            $display("FAIL output changed during stall"); $finish;
        end
        stalled <= ov && !ready;
        held <= outbeat;
        if (take) begin
            sent <= sent+1;
            if (inbeat[576]) base <= base+128'd4096;
        end
        if (take || !valid)
            valid <= (sent+take < n_in) && (seed[7] || seed[9]);
        if (ov && ready) begin
            if (seen>=n_out || {last,keep}!==expected[seen][576:512]) begin
                $display("FAIL framing beat %d",seen); $finish;
            end
            for (j=0;j<64;j=j+1)
                if (keep[j] && data[8*j +: 8]!==expected[seen][8*j +: 8]) begin
                    $display("FAIL beat %d byte %d got %h expected %h",seen,j,
                        data[8*j +: 8],expected[seen][8*j +: 8]); $finish;
                end
            seen <= seen+1;
        end
        if (seen==n_out && sent==n_in) drain <= drain+1;
        if (drain==64) begin $display("PASS beats=%d cycles=%d",seen,cycles); $finish; end
        if (cycles>250000) begin $display("FAIL timeout"); $finish; end
    end
endmodule
