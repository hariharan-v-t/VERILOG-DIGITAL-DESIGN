`timescale 1ns / 1ps
module Priority_encoder_tb;
reg [3:0]i;
reg v;
wire [1:0]o;
  Priority_encoder dut(i,v,o);
initial
begin
  v=1'b1;
i=4'b0000;
#5 i=4'b0001;
#5 i=4'b0011;
#5 i=4'b0111;
#5 i=4'b1111;
#5 i=4'b0110;
#5 i=4'b1010;
#5 i=4'b0101;
#10 $finish;
end
initial
$monitor("time=%0t,i=%b,v=%b,o=%b",$time,i,v,o);
endmodule