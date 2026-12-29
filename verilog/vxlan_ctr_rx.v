// SPDX-License-Identifier: Apache-2.0
`timescale 1ns/1ps
// Classify two beats before releasing either. Decrypt the inner frame,
// then remove the outer 50 bytes and restore the metadata length.
module vxlan_ctr_rx(
    input wire clk, rst,
    input wire [511:0] s_data, input wire [63:0] s_keep,
    input wire s_last, s_valid, output wire s_ready,
    output wire [511:0] m_data, output wire [63:0] m_keep,
    output wire m_last, m_valid, input wire m_ready,
    input wire enable, input wire [23:0] vni, input wire [15:0] udp_dst,
    input wire [127:0] key, initial_counter
);
    localparam FIRST=0, SECOND=1, HEAD=2, NEXT=3, BODY=4, DRAIN=5, FLUSH=6;
    reg [2:0] state;
    reg [576:0] head, second;
    reg [127:0] packet_key, packet_counter;
    reg [23:0] packet_vni;
    reg [15:0] packet_port;
    reg candidate, tunnel;
    wire [13:0] length = s_data[37:24];
    wire [15:0] ip_len = {s_data[359:352],s_data[367:360]};
    wire [15:0] port = {s_data[7:0],s_data[15:8]};
    wire [15:0] udp_len = {s_data[23:16],s_data[31:24]};
    wire [23:0] id = {s_data[87:80],s_data[95:88],s_data[103:96]};
    wire [576:0] incoming = {s_last,s_keep,s_data};
    wire [576:0] beat = state==HEAD ? head : state==NEXT ? second : incoming;
    wire feed = state==HEAD || state==NEXT || (state==BODY && s_valid);
    wire cipher_ready, plain_valid, plain_last;
    wire [511:0] plain;
    wire [63:0] plain_keep;
    wire consume = feed && (tunnel ? cipher_ready : m_ready);
    assign s_ready = !rst && (state==FIRST || state==SECOND ||
                     (state==BODY && (tunnel ? cipher_ready : m_ready)));

    // The first decrypted beat contains only metadata and outer headers.
    // Each following beat contributes 50 bytes and leaves 14 for the next.
    reg first_plain;
    reg [111:0] carry;
    reg [13:0] carry_keep;
    wire plain_ready = first_plain || m_ready;
    ctr_stream #(.VXLAN_PAYLOAD(1)) decrypt(
        clk,rst,beat[511:0],beat[575:512],beat[576],feed && tunnel,cipher_ready,
        plain,plain_keep,plain_last,plain_valid,plain_ready,packet_key,packet_counter);

    wire [223:0] meta = {head[223:38],head[37:24]-14'd50,head[23:0]};
    reg first_inner;
    wire [511:0] joined = first_inner ? {plain[399:112],meta} : {plain[399:0],carry};
    wire [63:0] joined_keep = first_inner ?
        {plain_keep[49:14],{28{1'b1}}} : {plain_keep[49:0],carry_keep};
    wire spill = |plain_keep[63:50];
    wire flush = state==FLUSH;
    assign m_valid = tunnel ? (flush || (plain_valid && !first_plain)) : feed;
    assign m_data = !tunnel ? beat[511:0] : flush ? {400'b0,carry} : joined;
    assign m_keep = !tunnel ? beat[575:512] : flush ? {50'b0,carry_keep} : joined_keep;
    assign m_last = !tunnel ? beat[576] : flush || (plain_last && !spill);

    always @(posedge clk) begin
        if (rst) begin
            state <= FIRST;
            tunnel <= 0;
            packet_key <= 0;
            packet_counter <= 0;
            first_plain <= 1;
            first_inner <= 1;
        end else begin
            case (state)
                FIRST: if (s_valid) begin
                    head <= incoming;
                    packet_key <= key;
                    packet_counter <= initial_counter;
                    packet_vni <= vni;
                    packet_port <= udp_dst;
                    candidate <= enable && (&s_keep) && length>=64 &&
                        s_data[343:320]==24'h450008 && s_data[415:408]==17 &&
                        (s_data[391:384] & 8'h3f)==0 && s_data[399:392]==0 &&
                        ip_len==length-16'd14;
                    tunnel <= 0;
                    first_plain <= 1;
                    first_inner <= 1;
                    state <= s_last ? HEAD : SECOND;
                end
                SECOND: if (s_valid) begin
                    second <= incoming;
                    tunnel <= candidate && (&s_keep[27:0]) && port==packet_port &&
                        udp_len==head[37:24]-16'd34 && s_data[79:48]==32'h00000008 &&
                        id==packet_vni && s_data[111:104]==0;
                    state <= HEAD;
                end
                HEAD: if (consume) state <= head[576] ? FIRST : NEXT;
                NEXT, BODY: if (consume) begin
                    if (beat[576]) state <= tunnel ? DRAIN : FIRST;
                    else state <= BODY;
                end
                DRAIN: if (plain_valid && plain_ready && plain_last)
                    state <= spill ? FLUSH : FIRST;
                FLUSH: if (m_ready) state <= FIRST;
                default: state <= FIRST;
            endcase
            if (plain_valid && plain_ready) begin
                first_plain <= 0;
                if (!first_plain) begin
                    first_inner <= 0;
                    carry <= plain[511:400];
                    carry_keep <= plain_keep[63:50];
                end
            end
        end
    end
endmodule
