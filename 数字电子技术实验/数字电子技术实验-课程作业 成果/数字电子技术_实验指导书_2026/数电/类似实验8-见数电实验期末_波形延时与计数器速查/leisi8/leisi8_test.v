`timescale 1ns/1ns

module leisi8_test();
reg clk;
reg f0;                                       
wire f1;
 
//初始化
initial                                                
begin                                                  
    clk = 1'b0;
    f0 = 1'b0;
    #300000
    f0 = 1'b1;
	 #300000
    f0 = 1'b0;
	 #900000
    f0 = 1'b1;
	 #100000
    f0 = 1'b0;
	 #900000
	 f0 = 1'b1;
	 #80000
	 f0 = 1'b0;
	 #900000
	 f0 = 1'b1;
	 #400000
	 f0 = 1'b0;
end

always #10 clk=~clk;                                                                                                                                                                                                                                                                        

                   
leisi8 test(
    .clk(clk),
    .f0(f0),
    .f1(f1)
);
                                            
endmodule
