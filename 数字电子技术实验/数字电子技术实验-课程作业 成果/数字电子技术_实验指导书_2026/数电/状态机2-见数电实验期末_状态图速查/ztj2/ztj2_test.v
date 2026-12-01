`timescale 1ns/1ns

module ztj2_test();
reg clk;
wire OUT;

 initial
 begin
	clk=1;
 end
 
 always #10 clk=~clk;

 ztj2 test(
	.clk(clk),
	.OUT(OUT)
 );
 endmodule
 
