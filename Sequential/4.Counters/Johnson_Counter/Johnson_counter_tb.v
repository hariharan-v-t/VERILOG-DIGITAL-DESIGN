module Johnson_counter_tb;
reg clk,rst;
wire [3:0]q;
Johnson_counter dut(.clk(clk),.rst(rst),.q(q));
initial clk=1'b0;
always #5 clk=~clk;
initial
    begin
      rst=1'b1;
      #10 rst=1'b0;
      #150 $finish;
    end
initial
  $monitor("time=%0t,rst=%b,q=%b",$time,rst,q);
endmodule