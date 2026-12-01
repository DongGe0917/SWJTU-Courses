`timescale 1ns/1ns

module ztj1_test;
reg clk;
reg sel;
wire A;
wire B;
wire C;
 initial
 begin
	clk=0;
	sel=0;
	#200
	sel=1;
	#5000;
 end
 
 always #10 clk=~clk;

 ztj1 test(
	.clk(clk),
	.sel(sel),
	.A(A),
	.B(B),
	.C(C)
 );
 endmodule
 
 