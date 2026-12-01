module zdscbx(
input CP,
input CLR,
output reg OUT

);

reg [2:0] count;

always@(posedge CP)
begin
	if(!CLR)
	begin
	count<=3'd0;
	OUT<=1'b0;
	end
	
	else
	begin
		if(count<3'd5)
		count<=count+1'b1;
		else
		count<=3'd0;
	end
	
	case(count)
	3'd2:OUT<=1'b1;
	3'd4:OUT<=1'b1;
	default:	OUT<=1'b0;
	endcase
	
end
endmodule

