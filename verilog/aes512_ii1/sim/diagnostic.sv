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
 initial begin
    #50000; $fatal(1,"timeout");
 end
 initial begin
    wait(uut.pass); #100;
    force uut.locked=0; #400; release uut.locked;
    wait(uut.finished==2); #100;
    $display("loss=%d rise125=%d falls=%d rises=%d matched=%d cleared=%d",uut.loss,uut.rise125,uut.falls,uut.rises,uut.matched,uut.cleared);
    if(uut.loss!==1 || uut.rise125!==1 || uut.falls!==1 || uut.rises!==1 || uut.matched!==1 || uut.cleared!==1) $fatal;
    force uut.rst=1; #100; release uut.rst;
    wait(uut.finished==3); #100;
    if(uut.rises!==2 || uut.matched!==1 || uut.failed!==0 || uut.mismatch!==0) $fatal;
    $display("PASS independent reset detected, rises=%d matched=%d",uut.rises,uut.matched);
    $finish;
 end
endmodule
