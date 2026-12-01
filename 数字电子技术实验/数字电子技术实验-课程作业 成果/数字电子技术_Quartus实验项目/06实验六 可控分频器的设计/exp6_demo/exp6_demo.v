module dzx_2345_6(clk,en,Q,c0);
input clk,en;
output reg c0;
output reg [13:0] Q;
always @(posedge clk)
if (!en)
 begin
 c0<=0; 
 Q<=0;
 end 
 else
 if (Q<10660)
    Q<=Q+1;   
 else  
   begin
     Q<=0;
    c0<=~c0;
    end  
 endmodule
