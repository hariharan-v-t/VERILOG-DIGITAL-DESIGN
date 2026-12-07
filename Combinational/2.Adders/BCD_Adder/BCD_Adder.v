 `timescale 1ns / 1ps
module BCD_Adder(a,b,cin,s,cout,o,bcd_cout,k);
input [3:0]a,b;
input cin;
output [3:0]s,o;
output cout,bcd_cout,k;
wire[6:0]w;
fa FA0(a[0],b[0],cin,s[0],w[0]);
fa FA1(a[1],b[1],w[0],s[1],w[1]);
fa FA2(a[2],b[2],w[1],s[2],w[2]);
fa FA3(a[3],b[3],w[2],s[3],cout);
assign k =(cout||(s[3]&&s[2]||s[3]&&s[1]));
fa FA4(s[0],1'b0,1'b0,o[0],w[3]);
fa FA5(s[1],k,w[3],o[1],w[4]);
fa FA6(s[2],k,w[4],o[2],w[5]);
fa FA7(s[3],1'b0,w[5],o[3],w[6]);
assign bcd_cout=k;
endmodule
