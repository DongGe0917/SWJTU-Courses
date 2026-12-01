module ztj2(
input clk,
output reg OUT
);

reg [3:0] Q;
reg [2:0] state;

always@(posedge clk)
begin
	if(state<6)
	state<=state+1'd1;
	else state<=3'd0;
end

always@(state)
	begin
	case(state)
	3'd0:{Q,OUT}<=5'b0001_1;
	3'd1:{Q,OUT}<=5'b0100_1;
	3'd2:{Q,OUT}<=5'b1100_0;
	3'd3:{Q,OUT}<=5'b0110_0;
	3'd4:{Q,OUT}<=5'b1010_0;
	3'd5:{Q,OUT}<=5'b0110_1;
	3'd6:{Q,OUT}<=5'b0100_0;
	default:{Q,OUT}<=5'b0001_1;
	endcase
	end


endmodule
