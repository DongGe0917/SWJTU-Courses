module ST_1602(
    input CP,        
    input RST,         
    output reg POUT     
);

  
    reg [2:0] cnt;						

    // 时序逻辑：控制计数器循环和复位
    always @(posedge CP or negedge RST) begin
        if (!RST) begin=
            cnt <= 3'd3; 
        end
        else begin
            if (cnt >= 3'd6) begin
                cnt <= 3'd0; 
            end
            else begin
                cnt <= cnt + 3'd1;
            end
        end
    end

    // 时序逻辑：根据计数器的值控制 POUT  的高低电平比例
    always @(posedge CP or negedge RST) begin
        if (!RST) begin
            POUT  <= 1'b1;  
        end
        else begin
            
            if (cnt < 3'd3) begin
                POUT  <= 1'b1;
            end
            else begin
                POUT  <= 1'b0;
            end
        end
    end

endmodule

