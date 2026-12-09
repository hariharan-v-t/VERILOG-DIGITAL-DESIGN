`timescale 1ns / 1ps


module Priority_encoder(i,v,o);
input [3:0]i;
input v;
output reg [1:0]o;
always@(*)
begin
if(v&&i[3])
o=2'b11;
else if(v&&i[2])
o=2'b10;
else if(v&&i[1])
o=2'b01;
else
o=2'b00;
end

endmodule
