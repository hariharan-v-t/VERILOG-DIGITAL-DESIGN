`timescale 1ns / 1ps

module Comparator_2bit_tb();

    reg A1,A0,B1,B0;
    wire L,E,G;

    Comparator_2bit dut(A1,A0,B1,B0,L,E,G);

    initial
    begin
        A1=0; A0=0; B1=0; B0=0;
        #5 B1=0; B0=1;
        #5 B1=1; B0=0;
        #5 B1=1; B0=1;

        #5 A1=0; A0=1; B1=0; B0=0;
        #5 B1=0; B0=1;
        #5 B1=1; B0=0;
        #5 B1=1; B0=1;

        #5 A1=1; A0=0; B1=0; B0=0;
        #5 B1=0; B0=1;
        #5 B1=1; B0=0;
        #5 B1=1; B0=1;

        #5 A1=1; A0=1; B1=0; B0=0;
        #5 B1=0; B0=1;
        #5 B1=1; B0=0;
        #5 B1=1; B0=1;

        #10 $finish;
    end

    initial
        $monitor("time=%0t,A=%b%b,B=%b%b,L=%b,E=%b,G=%b",
                  $time,A1,A0,B1,B0,L,E,G);

endmodule
