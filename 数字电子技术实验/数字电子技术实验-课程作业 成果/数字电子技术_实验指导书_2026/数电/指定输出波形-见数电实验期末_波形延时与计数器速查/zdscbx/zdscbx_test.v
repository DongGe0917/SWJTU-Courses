
`timescale 1ns/1ns

module zdscbx_test();
reg CP;
reg CLR;
wire OUT;

 initial
 begin
	CP=0;
	CLR=1;
	#5000000;
	CLR=0;
	#5000000;
	CLR=1;
	
 end
 
 always #10 CP=~CP;

 zdscbx test(
	.CP(CP),
	.CLR(CLR),
	.OUT(OUT)
 );
 endmodule
 
