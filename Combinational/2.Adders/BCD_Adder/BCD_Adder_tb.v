`timescale 1ns / 1ps

module BCD_Adder_tb();

    reg [3:0]a,b;
    reg cin;
    wire [3:0]s,o;
    wire cout,bcd_cout,k;

    BCD_Adder dut(a,b,cin,s,cout,o,bcd_cout,k);

    initial
    begin
        a=2; b=3; cin=0;
        #5 a=4; b=5; cin=0;
        #5 a=5; b=5; cin=0;
        #5 a=7; b=5; cin=0;
        #5 a=8; b=8; cin=0;
        #5 a=9; b=9; cin=0;
        #5 a=9; b=9; cin=1;
        #10 $finish;
    end

    always @(*)
        $display("time=%0t,a=%d,b=%d,cin=%b,s=%b,cout=%b,o=%b,bcd_cout=%b,k=%b",
                  $time,a,b,cin,s,cout,o,bcd_cout,k);

endmodule