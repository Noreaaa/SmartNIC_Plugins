// SPDX-License-Identifier: Apache-2.0
`timescale 1ns/1ps
// Common symmetric CTR datapath. Supply a fresh non-overlapping counter range
// for each packet under a given key. Inputs sampled with SOP.
module ctr_stream #(parameter HLS_LAYOUT = 0, parameter VXLAN_PAYLOAD = 0)(
    input wire clk, input wire rst,
    input wire [511:0] s_data, input wire [63:0] s_keep,
    input wire s_last, input wire s_valid, output wire s_ready,
    output wire [511:0] m_data, output wire [63:0] m_keep,
    output wire m_last, output wire m_valid, input wire m_ready,
    input wire [127:0] key, initial_counter
);
    localparam IDLE=0, LAUNCH=1, WAIT_AES=2, OUTPUT_BEAT=3;
    reg [1:0] phase, lane;
    reg [127:0] packet_key, counter;
    reg [16:0] pos, limit;
    reg [511:0] data;
    reg [63:0] keep;
    reg last;
    wire [15:0] ip_length = {s_data[359:352],s_data[367:360]};
    wire [127:0] stream, reversed;
    // The inner frame begins 14 bytes into beat two. Use keystream byte
    // zero there and carry the remaining 14 bytes into the following lane.
    reg [111:0] tail;
    wire [127:0] aligned = VXLAN_PAYLOAD ? {tail,stream[127:112]} : stream;
    localparam CLEAR_BYTES = VXLAN_PAYLOAD ? 78 : 70;
    wire done;
    genvar g;
    generate for (g=0;g<16;g=g+1) begin : reverse_counter
        assign reversed[127-8*g -: 8] = counter[8*g +: 8];
    end endgenerate
    aes128 cipher(clk,rst,phase==LAUNCH,HLS_LAYOUT ? reversed : counter,
                  packet_key,stream,done);
    assign s_ready = !rst && phase==IDLE;
    assign m_valid = phase==OUTPUT_BEAT;
    assign m_data = data;
    assign m_keep = keep;
    assign m_last = last;
    integer j;
    always @(posedge clk) begin
        if (rst) begin
            phase <= IDLE;
            pos <= 0;
            packet_key <= 0;
            counter <= 0;
            tail <= 0;
            data <= 0;
        end else case (phase)
            IDLE: if (s_valid) begin
                data <= s_data;
                keep <= s_keep;
                last <= s_last;
                lane <= 0;
                if (pos==0) begin
                    packet_key <= key;
                    tail <= 0;
                    // HLS adds 4 before each beat, including the clear first beat.
                    counter <= initial_counter + (HLS_LAYOUT ? 128'd8 : 128'd0);
                    limit <= 17'd42 + ip_length;
                    phase <= OUTPUT_BEAT;
                end else phase <= LAUNCH;
            end
            LAUNCH: phase <= WAIT_AES;
            WAIT_AES: if (done) begin
                // Constant byte slices keep the write enables local to each lane.
                for (j=0;j<64;j=j+1) begin
                    if (lane==j/16 && keep[j] && pos+j >= CLEAR_BYTES && pos+j < limit)
                        data[8*j +: 8] <= data[8*j +: 8] ^ aligned[127-8*(j%16) -: 8];
                end
                tail <= stream[111:0];
                counter <= counter + 1'b1;
                lane <= lane + 1'b1;
                phase <= lane==3 ? OUTPUT_BEAT : LAUNCH;
            end
            OUTPUT_BEAT: if (m_ready) begin
                pos <= last ? 0 : pos+17'd64;
                phase <= IDLE;
            end
        endcase
    end
endmodule

module ctr_unified_send #(parameter HLS_LAYOUT = 0)(
    input wire clk, input wire rst,
    input wire [511:0] s_data, input wire [63:0] s_keep,
    input wire s_last, input wire s_valid, output wire s_ready,
    output wire [511:0] m_data, output wire [63:0] m_keep,
    output wire m_last, output wire m_valid, input wire m_ready,
    input wire [127:0] key, initial_counter
);
    ctr_stream #(.HLS_LAYOUT(HLS_LAYOUT)) core(
        clk,rst,s_data,s_keep,s_last,s_valid,s_ready,
        m_data,m_keep,m_last,m_valid,m_ready,key,initial_counter);
endmodule

module ctr_unified_rec #(parameter HLS_LAYOUT = 0)(
    input wire clk, input wire rst,
    input wire [511:0] s_data, input wire [63:0] s_keep,
    input wire s_last, input wire s_valid, output wire s_ready,
    output wire [511:0] m_data, output wire [63:0] m_keep,
    output wire m_last, output wire m_valid, input wire m_ready,
    input wire [127:0] key, initial_counter
);
    ctr_stream #(.HLS_LAYOUT(HLS_LAYOUT)) core(
        clk,rst,s_data,s_keep,s_last,s_valid,s_ready,
        m_data,m_keep,m_last,m_valid,m_ready,key,initial_counter);
endmodule
