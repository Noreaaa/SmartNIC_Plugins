`timescale 1ns/1ps
module tb;
 reg clk=0,rst=1;
 always #10 clk=~clk;
 reg [1151:0] vec[0:1023];
 integer t=0;
 wire valid=!rst && t<1024;
 wire [1151:0] v=vec[t%1024];
 wire [511:0] y;
 wire ready,done;
 aes512 dut(clk,rst,valid,v[1151:640],v[639:512],y,ready,done);
 initial begin
   $readmemh("vectors.mem",vec);
   repeat(4) @(negedge clk);
   rst=0;
 end
 always @(posedge clk) if(!rst) begin
   if(valid && ready!==1) $fatal(1,"stall %d",t);
   if(dut.done!=={4{t>=10 && t<1034}}) $fatal(1,"lane valid mismatch %d",t);
   if(done && (y!==vec[t-10][511:0] || ^y===1'bx)) $fatal(1,"data mismatch %d",t);
   if(t==1040) begin
     $display("PASS 1024 x 512-bit beats, 4096 AES blocks, inputs 0..1023 outputs 10..1033 latency=10 II=1");
     $finish;
   end
   t<=t+1;
 end
endmodule
