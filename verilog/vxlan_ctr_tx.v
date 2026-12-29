// SPDX-License-Identifier: Apache-2.0
`timescale 1ns/1ps
// Encapsulate first, then apply CTR to the complete inner Ethernet frame.
module vxlan_ctr_tx #(parameter INDEX_BITS=10)(
    input wire clk, rst,
    input wire [511:0] s_data, input wire [63:0] s_keep,
    input wire s_last, s_valid, output wire s_ready,
    output wire [511:0] m_data, output wire [63:0] m_keep,
    output wire m_last, m_valid, input wire m_ready,
    input wire enable, input wire [23:0] vni,
    input wire [47:0] outer_dst_mac, outer_src_mac,
    input wire [15:0] udp_src, udp_dst,
    input wire map_we, map_dst, map_valid,
    input wire [31:0] map_key, map_value,
    input wire [127:0] key, initial_counter
);
    wire [511:0] tunnel_data, encrypted_data;
    wire [63:0] tunnel_keep, encrypted_keep;
    wire tunnel_last, tunnel_valid, tunnel_ready, encapsulated;
    wire encrypted_last, encrypted_valid, cipher_ready;
    reg [127:0] saved_key, saved_counter;
    reg first;

    // Match the single registered encapsulator output, even across stalls.
    always @(posedge clk) begin
        if (rst) begin
            first <= 1;
            saved_key <= 0;
            saved_counter <= 0;
        end else if (s_valid && s_ready) begin
            if (first) begin
                saved_key <= key;
                saved_counter <= initial_counter;
            end
            first <= s_last;
        end
    end

    pkt_fwd_core #(.INDEX_BITS(INDEX_BITS), .HLS_LAYOUT(0), .ENCAP_UDP(1)) vxlan(
        clk,rst,s_data,s_keep,s_last,s_valid,s_ready,
        tunnel_data,tunnel_keep,tunnel_last,tunnel_valid,tunnel_ready,
        enable,vni,outer_dst_mac,outer_src_mac,udp_src,udp_dst,
        map_we,map_dst,map_valid,map_key,map_value,encapsulated);

    ctr_stream #(.VXLAN_PAYLOAD(1)) cipher(
        clk,rst,tunnel_data,tunnel_keep,tunnel_last,tunnel_valid && encapsulated,
        cipher_ready,encrypted_data,encrypted_keep,encrypted_last,encrypted_valid,
        m_ready,saved_key,saved_counter);

    // A bypass frame must wait for any previous cipher output to drain.
    wire bypass = !encapsulated && cipher_ready;
    assign tunnel_ready = cipher_ready && (encapsulated || m_ready);
    assign m_valid = bypass ? tunnel_valid : encrypted_valid;
    assign m_data = bypass ? tunnel_data : encrypted_data;
    assign m_keep = bypass ? tunnel_keep : encrypted_keep;
    assign m_last = bypass ? tunnel_last : encrypted_last;
endmodule
