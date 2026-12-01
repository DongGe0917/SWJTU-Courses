`timescale 1ns/1ns

module zkbssjgb_test();

reg CLK;
wire COUT;

zkbssjgb test(
            .CLK(CLK),
            .COUT(COUT)
);

initial
begin
    CLK = 1'b0;
end

always
begin
    #83//1/6M/2ns
    CLK = ~CLK;
end
endmodule


