`timescale 1ns / 1ps


module Ring_Counter_tb;
reg clk,rst;
wire [3:0]q;
Ring_counter dut(clk,rst,q);
initial clk=0;
always #5 clk=~clk;
initial
begin
rst=1;
#10 rst=0;
#80 $finish;
end
initial
$monitor("time=%0t,clk=%b,rst=%b,q=%b",$time,clk,rst,q);
endmodule
