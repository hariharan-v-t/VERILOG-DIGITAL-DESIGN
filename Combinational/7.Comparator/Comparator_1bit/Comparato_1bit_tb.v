`timescale 1ns / 1ps

module Comparator_1bit_tb;

reg A,B;
wire L,E,G;

Comparator_1bit uut(
    .L(L),
    .E(E),
    .G(G),
    .A(A),
    .B(B)
);

initial
begin
    A=0; B=0;
    #10;

    A=0; B=1;
    #10;

    A=1; B=0;
    #10;

    A=1; B=1;
    #10;

    $finish;
end

initial
begin
    $monitor("Time=%0t | A=%b B=%b | L=%b E=%b G=%b",
             $time,A,B,L,E,G);
end

endmodule