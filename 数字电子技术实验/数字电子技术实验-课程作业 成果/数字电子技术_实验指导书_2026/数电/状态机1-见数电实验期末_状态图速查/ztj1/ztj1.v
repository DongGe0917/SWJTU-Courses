module ztj1(
input clk,
input sel,
output reg A,
output reg B,
output reg C

);
 reg[2:0] state;
 
 initial
 begin
	A<=0;
	B<=0;
	C<=0;
	state<=0;
 end
 
 always@(posedge clk)
 begin
	if(sel==0)
		begin
			if(state<3'd5)
			state<=state+1'b1;
			else state<=3'd0;
		end
	else if(sel==1)
		begin
		case(state)
		3'd0:state<=3'd1;
		3'd1:state<=3'd4;
		3'd4:state<=3'd5;
		3'd5:state<=3'd0;
		default:state<=3'd0;
		endcase
		end
end
 
 always@(state)
 begin
	case(state)
	3'd0:begin A<=1;B<=0;C<=1; end
	3'd1:begin A<=0;B<=1;C<=0; end
	3'd2:begin A<=0;B<=0;C<=1; end
	3'd3:begin A<=1;B<=1;C<=0; end
	3'd4:begin A<=0;B<=0;C<=0; end
	3'd5:begin A<=1;B<=1;C<=1; end
	endcase
 end
 endmodule
 
 