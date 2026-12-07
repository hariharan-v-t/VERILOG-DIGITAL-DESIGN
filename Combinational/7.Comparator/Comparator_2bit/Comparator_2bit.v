`timescale 1ns / 1ps
module Comparator_2bit(A1,A0,B1,B0,L,E,G);
input A1,A0,B1,B0;
output L,E,G;
wire[1:0]w;
assign  w[1]=!(A0^B0);
assign  w[0]=!(A1^B1);
assign  E=w[1]&w[0];
assign  L=(A1&(!B1))||(w[0]&A0&(!B0));
assign  G=((!A1)&B1)||(w[0]&(!A0)&B0);
endmodule
