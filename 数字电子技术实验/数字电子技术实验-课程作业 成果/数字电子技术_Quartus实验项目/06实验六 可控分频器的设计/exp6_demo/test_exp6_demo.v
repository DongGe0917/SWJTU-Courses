`timescale 10ns/10ns
module test_dzx_2345_6;
reg clk;
reg en;
wire [13:0]  Q;
wire c0;
initial
begin 
   clk=0;
   en=0;
   #5
   en=1;
end

always#1 clk=~clk;
dzx_2345_6  test6 (
        .clk(clk),
       .en(en),
        .Q(Q),
         .c0(c0)
   );
endmodule