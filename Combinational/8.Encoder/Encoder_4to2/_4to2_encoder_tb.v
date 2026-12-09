`timescale 1ns / 1ps
module _4to2_encoder_tb;
  reg [3:0]i;
  wire [1:0]o;
  _4to2_encoder dut(i,o);
  initial
    begin
      i=4'b0001;
    #5  i=4'b0010;
    #5  i=4'b0100;
    #5  i=4'b1000;
      #10 $finish;
    end
  initial
    $monitor("time=%0t,i=%b,o=%b",$time,i,o);
endmodule