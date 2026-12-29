// SPDX-License-Identifier: Apache-2.0
`timescale 1ns/1ps
// One 28-byte metadata prefix per frame. AXIS byte zero is data[7:0].
module pkt_fwd #(
    parameter INDEX_BITS = 10,
    parameter HLS_LAYOUT = 1,
    parameter ENCAP_UDP = 0
)(
    input wire clk, input wire rst,
    input wire [511:0] s_data, input wire [63:0] s_keep,
    input wire s_last, input wire s_valid, output wire s_ready,
    output wire [511:0] m_data, output wire [63:0] m_keep,
    output wire m_last, output wire m_valid, input wire m_ready,
    input wire enable, input wire [23:0] vni,
    input wire [47:0] outer_dst_mac, outer_src_mac,
    input wire [15:0] udp_src, udp_dst,
    input wire map_we, map_dst, map_valid,
    input wire [31:0] map_key, map_value
);
    wire unused_encapsulated;
    pkt_fwd_core #(.INDEX_BITS(INDEX_BITS), .HLS_LAYOUT(HLS_LAYOUT),
                   .ENCAP_UDP(ENCAP_UDP)) core(
        clk,rst,s_data,s_keep,s_last,s_valid,s_ready,m_data,m_keep,m_last,m_valid,m_ready,
        enable,vni,outer_dst_mac,outer_src_mac,udp_src,udp_dst,
        map_we,map_dst,map_valid,map_key,map_value,unused_encapsulated);
endmodule

module pkt_fwd_core #(
    parameter INDEX_BITS = 10,
    parameter HLS_LAYOUT = 1,
    parameter ENCAP_UDP = 0
)(
    input wire clk, input wire rst,
    input wire [511:0] s_data, input wire [63:0] s_keep,
    input wire s_last, input wire s_valid, output wire s_ready,
    output wire [511:0] m_data, output wire [63:0] m_keep,
    output wire m_last, output wire m_valid, input wire m_ready,
    input wire enable, input wire [23:0] vni,
    input wire [47:0] outer_dst_mac, outer_src_mac,
    input wire [15:0] udp_src, udp_dst,
    input wire map_we, map_dst, map_valid,
    input wire [31:0] map_key, map_value,
    output wire m_encapsulated
);
    // Separate direct-mapped source/destination tables with full tags.
    localparam DEPTH = 1 << INDEX_BITS;
    reg [63:0] src_table [0:DEPTH-1], dst_table [0:DEPTH-1];
    reg [DEPTH-1:0] src_valid, dst_valid;
    wire [INDEX_BITS-1:0] wr = map_key[INDEX_BITS-1:0];
    always @(posedge clk) begin
        if (rst) begin
            src_valid <= 0;
            dst_valid <= 0;
        end else if (map_we) begin
            if (map_dst) begin
                dst_table[wr] <= {map_key,map_value};
                dst_valid[wr] <= map_valid;
            end else begin
                src_table[wr] <= {map_key,map_value};
                src_valid[wr] <= map_valid;
            end
        end
    end

    function [31:0] swap32;
        input [31:0] x;
        begin swap32 = {x[7:0],x[15:8],x[23:16],x[31:24]}; end
    endfunction
    wire [31:0] src = swap32(s_data[54*8 +: 32]);
    wire [31:0] dst = swap32(s_data[58*8 +: 32]);
    wire [INDEX_BITS-1:0] si = src[INDEX_BITS-1:0], di = dst[INDEX_BITS-1:0];
    wire [63:0] sm = src_table[si], dm = dst_table[di];
    wire [31:0] sip = src_valid[si] && sm[63:32]==src ? sm[31:0] : src;
    wire [31:0] dip = dst_valid[di] && dm[63:32]==dst ? dm[31:0] : dst;
    wire [13:0] frame_len = s_data[37:24];
    wire [15:0] ip_len = {2'b0,frame_len} + 16'd36;
    wire [15:0] udp_len = ip_len - 16'd20;
    wire [19:0] sum = 20'h4500 + ip_len + 20'h4011 +
                       sip[31:16] + sip[15:0] + dip[31:16] + dip[15:0];
    wire [16:0] fold = {1'b0,sum[15:0]} + sum[19:16];
    wire [15:0] csum = ~(fold[15:0] + fold[16]);
    wire [399:0] header = {outer_dst_mac,outer_src_mac,16'h0800,
        16'h4500,ip_len,32'b0,16'h4011,csum,sip,dip,
        udp_src,udp_dst,udp_len,16'b0,32'h08000000,vni,8'b0};
    wire [399:0] bytes;
    genvar i;
    generate for (i=0;i<50;i=i+1) begin : pack
        assign bytes[i*8 +: 8] = header[399-i*8 -: 8];
    end endgenerate
    wire [223:0] meta = {s_data[223:38],frame_len+14'd50,s_data[23:0]};
    wire eligible = enable && (&s_keep[61:0]) && frame_len>=34 && frame_len<=16333 &&
        s_data[335:320]==16'h0008 && s_data[343:336]==8'h45 &&
        ((ENCAP_UDP && !HLS_LAYOUT && s_data[415:408]==17) ||
         (s_data[415:408]==6 && (!HLS_LAYOUT || (frame_len>=54 && !s_last))));

    reg first, second, tunnel, flush, valid, last;
    reg [511:0] data;
    reg [63:0] keep;
    reg [399:0] carry;
    reg [49:0] carry_keep;
    wire insert = first ? eligible : tunnel;
    // Concatenation creates a 114-byte sliding window. Retain upper 50 bytes.
    // Original TCP test layout inserts a duplicate L2/L3 header and
    // 16 marker bytes after the first 82 bytes (including metadata).
    wire [15:0] old_len = {s_data[359:352],s_data[367:360]};
    wire [15:0] new_len = old_len + 16'd50;
    wire [511:0] updated = {s_data[511:368],new_len[7:0],new_len[15:8],
                            s_data[351:224],meta};
    wire [399:0] extra = {64'hefbeaddeefbeadde,64'h0d600d600d600d60,
                          swap32(dip),swap32(sip),s_data[431:224]};
    wire [911:0] window = first ?
        (HLS_LAYOUT ? {extra,updated} : {s_data[511:224],bytes,meta}) :
        (HLS_LAYOUT && second ? {s_data[511:144],carry,s_data[143:0]} : {s_data,carry});
    wire [113:0] mask = first ?
        (HLS_LAYOUT ? {{50{1'b1}},s_keep} : {s_keep[63:28],{78{1'b1}}}) :
        (HLS_LAYOUT && second ? {s_keep[63:18],carry_keep,s_keep[17:0]} : {s_keep,carry_keep});
    wire spill = insert && s_last && (|mask[113:64]);
    assign s_ready = !rst && !flush && (!valid || m_ready);
    assign m_data=data;
    assign m_keep=keep;
    assign m_last=last;
    assign m_valid=valid;
    assign m_encapsulated=tunnel;
    always @(posedge clk) begin
        if (rst) begin
            first <= 1;
            second <= 0;
            flush <= 0;
            valid <= 0;
            tunnel <= 0;
        end else if (!valid || m_ready) begin
            valid <= flush || s_valid;
            if (flush) begin
                data <= {112'b0,carry};
                keep <= {14'b0,carry_keep};
                last <= 1;
                flush <= 0;
            end else if (s_valid) begin
                if (first) tunnel <= eligible;
                first <= s_last;
                second <= first && !s_last;
                data <= insert ? window[511:0] : s_data;
                keep <= insert ? mask[63:0] : s_keep;
                last <= s_last && !spill;
                carry <= window[911:512];
                carry_keep <= mask[113:64];
                flush <= spill;
            end
        end
    end
endmodule
