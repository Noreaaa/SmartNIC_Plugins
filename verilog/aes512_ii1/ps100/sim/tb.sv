`timescale 1ns/1ps
module MMCME2_BASE #(parameter CLKIN1_PERIOD=8.0,CLKFBOUT_MULT_F=8.0,CLKOUT0_DIVIDE_F=20.0)(input CLKIN1,CLKFBIN,RST,PWRDWN,output CLKFBOUT,CLKOUT0,LOCKED);
reg c=0; always #6.667 c=~c; assign CLKOUT0=c;
assign LOCKED=1;
endmodule
module BUFG(input I,output O); assign O=I; endmodule
module BSCANE2 #(parameter JTAG_CHAIN=1)(output CAPTURE,SHIFT,SEL,DRCK,input TDO); endmodule
module tb;
 reg clk=0;
 always #4 clk=~clk;
 wire [3:0] led;
 board uut(clk,led);
 initial begin #50000; $fatal(1,"timeout"); end
 initial begin
    wait(uut.finished==1); #100;
    force uut.locked=0; #400; release uut.locked;
    wait(uut.finished==3); #100;
    if(uut.loss!==1 || uut.rises!==0 || uut.starts!==1 || uut.failed!==0 || uut.mismatch!==0) $fatal;
    $display("PASS 3 runs during one reference lock loss with no reset");
    force uut.frst=0; #200; release uut.frst;
    wait(uut.finished==4); #100;
    if(uut.rises!==1 || uut.starts!==2 || uut.matched!==1 || uut.failed!==0) $fatal;
    $display("PASS injected PS reset counted");
    $finish;
 end
endmodule
module PS7(output [3:0] FCLKCLK,FCLKRESETN,input [3:0] FCLKCLKTRIGN,input FPGAIDLEN);
reg c=0; always #5 c=~c;
assign FCLKCLK={3'b0,c};
assign FCLKRESETN=4'hf;
endmodule

