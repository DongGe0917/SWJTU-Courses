module leisi8(
    input clk, f0,    // clk频率50MHz,20ns
    output reg f1
);

reg [13:0] count;     // 减小计数器位宽为14位，足够表示15000
reg f0_temp1, f0_temp2;
wire flag;            // flag==1表示f0下降沿来到
reg pulse_active;     // 脉冲生成状态标志

// 同步输入信号，防止亚稳态
always@(posedge clk) begin
    f0_temp1 <= f0;
    f0_temp2 <= f0_temp1;
end

// 检测f0下降沿
assign flag = (f0_temp1 == 0) && (f0_temp2 == 1);

// 主状态机：生成精确的300000ns脉冲
always@(posedge clk) begin
    if(flag) begin                // 检测到下降沿，启动脉冲
        pulse_active <= 1'b1;
        count <= 14'd0;
        f1 <= 1'b1;
    end
    else if(pulse_active) begin   // 脉冲生成中
        if(count < 14'd14999) begin  // 计数到14999，共15000个周期
            count <= count + 1'b1;
            f1 <= 1'b1;           // 保持脉冲高电平
        end
        else begin
            pulse_active <= 1'b0; // 脉冲结束
            count <= 14'd0;
            f1 <= 1'b0;           // 恢复低电平
        end
    end
    else begin                    // 无脉冲生成
        f1 <= f0;
    end
end

endmodule
