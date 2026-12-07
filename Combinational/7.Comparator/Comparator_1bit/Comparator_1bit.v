`timescale 1ns / 1ps
module Comparator_1bit(L,E,G,A,B);
output L,E,G;
input A,B;
assign L=((!A)&B);
assign E=!(A^B);
assign G=(A&(!B));
endmodule
