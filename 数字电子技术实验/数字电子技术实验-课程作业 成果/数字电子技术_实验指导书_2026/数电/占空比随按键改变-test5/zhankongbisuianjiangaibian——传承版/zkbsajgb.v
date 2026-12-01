module zkbsajgb(
    input clk,
    input Key1,
    output reg P_out
);

reg state;
reg [3:0] n;         // 占空比控制参数
reg [17:0] count;    // 计数器
reg key_reg1, key_reg2; // 按键消抖寄存器
wire key_pressed;    // 消抖后的按键信号

parameter NUM = 50000000/1000; // 50MHz时钟下的1kHz周期(50000个时钟周期)
// 按键消抖
always @(posedge clk) begin
    key_reg1 <= Key1;
    key_reg2 <= key_reg1;
end

assign key_pressed = (~key_reg1) & key_reg2; // 按键按下，检测下降沿

initial begin
    P_out <= 1'b0;
    state <= 1'b0;
    n <= 4'd8;
    count <= 18'b0;
end

// 分频器与占空比控制
always @(posedge clk) begin
    if (count < (NUM * n) / 10) begin
        P_out <= 1'b1;
        count <= count + 1'b1;
    end
    else if (count < NUM) begin
        P_out <= 1'b0;
        count <= count + 1'b1;
    end
    else begin
        count <= 18'b0;
    end
end
// 状态切换
always @(posedge clk) begin
    if (key_pressed) begin
        state <= ~state;
    end
end
// 占空比选择器
always @(posedge clk) begin
    case (state)
        1'b0: n <= 4'd8; // 80%占空比
        1'b1: n <= 4'd2; // 20%占空比
        default: n <= 4'd8;
    endcase
end
endmodule
