
`timescale 1ns/1ns

module zkbsajgb_test();

reg clk;
reg Key1;
wire P_out;

initial
begin
    clk = 1'b0;
	 Key1 = 0;
	 #5000000
	 Key1 = 1;
	  #500000
	 Key1 = 0;
	  #5000000
	 Key1 = 1;
	  #5000000
	 Key1 = 0;
	  #5000000
	 Key1 = 1;
	  #5000000
	 Key1 = 0;
	 
end

always#10 clk = ~clk;
	 
zkbsajgb test(
            .clk(clk),
				.Key1(Key1),
            .P_out(P_out)
);

endmodule

