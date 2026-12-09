`timescale 1ns / 1ps
module _4to2_encoder(i,o);
  input [3:0]i;
  output reg[1:0]o;
  always@(*)
    begin
      case(i)
        4'b0001:o=2'b00;
         4'b0010:o=2'b01;
         4'b0100:o=2'b10;
         4'b1000:o=2'b11;
     default:o=2'bxx;
      endcase
    end
endmodule
