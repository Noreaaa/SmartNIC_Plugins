`timescale 1ns/1ps
// Four lockstep lanes, common key per beat. Sink must always accept results.
module aes512(input ap_clk, ap_rst, ap_start,
 input [511:0] block_r, input [127:0] key,
 output [511:0] ap_return, output ap_ready, ap_done);
 wire [3:0] ready, done;
 assign ap_ready = &ready;
 assign ap_done = &done;
 genvar i;
 generate for(i=0;i<4;i=i+1) begin: lane
   aes_pipe core(.ap_clk(ap_clk),.ap_rst(ap_rst),.ap_start(ap_start),
     .block_r(block_r[128*i+:128]),.key(key),.ap_return(ap_return[128*i+:128]),
     .ap_done(done[i]),.ap_ready(ready[i]),.ap_idle());
 end endgenerate
endmodule
