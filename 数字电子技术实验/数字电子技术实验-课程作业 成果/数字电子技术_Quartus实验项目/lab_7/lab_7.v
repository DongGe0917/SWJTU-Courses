// =================================================================
// 顶层模块：按键防抖控制计数器（标准 6 引脚闭环版）
// 功能描述：
//   将按键防抖模块 (wld_1602_7_1) 与 0-10 循环计数器 (wld_1602_7_2)
//   组合成一个完整的按键计数系统。每次按键按下产生一个消抖脉冲，
//   驱动计数器在 0~10 之间循环计数。
// 输入：
//   clk    - 1000Hz 低频系统时钟
//   rst_n  - 异步复位 (低电平有效)
//   key_in - 按键输入
// 输出：
//   key_state - 按键状态 (1=松开, 0=按下)
//   key_flag  - 消抖后的有效脉冲
//   Q[3:0]    - 0-10 循环计数输出
// =================================================================
module wld_1602_7(
    input clk,            // 1000Hz 低频系统时钟
    input rst_n,          // 异步复位
    input key_in,         // 按键输入
    output key_state,     // 按键状态
    output key_flag,      // 消抖脉冲
    output [3:0] Q        // 0-10 计数输出
);

    wire w_key_flag; 

    assign key_flag = w_key_flag;

    // 1. 核心消抖模块
    wld_1602_7_1 u_wld_1602_7_1(
        .clk       (clk),
        .rst_n     (rst_n),
        .key_in    (key_in),
        .key_state (key_state),
        .key_flag  (w_key_flag)
    );

    // 2. 精简版 0-10 计数模块
    wld_1602_7_2 u_wld_1602_7_2(
        .clk      (w_key_flag), // 门控时钟
        .clr      (rst_n),      
        .en       (rst_n),      // 保护仿真初始态
        .Q        (Q)           // 完美对接
    );

endmodule


// =================================================================
// 子模块 1：消抖
// =================================================================
module wld_1602_7_1(
    input clk, rst_n, key_in,
    output reg key_state, key_flag
);
    parameter S1 = 2'b00, S2 = 2'b01, S3 = 2'b10, S4 = 2'b11;
    reg [1:0] state; reg [4:0] cnt; reg cnt_full;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) cnt <= 0;
        else if (state == S2 || state == S4) cnt <= cnt + 1'b1;
        else cnt <= 0;
    end

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) cnt_full <= 1'b0;
        else if (cnt == 5'd30) cnt_full <= 1'b1;
        else cnt_full <= 1'b0;
    end

    reg key_tmp0, key_tmp1;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin key_tmp0 <= 1'b1; key_tmp1 <= 1'b1; end
        else begin key_tmp0 <= key_in; key_tmp1 <= key_tmp0; end
    end

    wire nedge = (!key_tmp0) & key_tmp1;
    wire pedge = key_tmp0 & (!key_tmp1);

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin state <= S1; key_state <= 1'b1; key_flag <= 1'b0; end 
        else begin
            case(state)
                S1: begin key_flag <= 1'b0; key_state <= 1'b1; if (nedge) state <= S2; end
                S2: begin
                    if (cnt_full) begin state <= S3; key_flag <= 1'b1; key_state <= 1'b0; end
                    else if (pedge) state <= S1;
                end
                S3: begin key_flag <= 1'b0; if (pedge) state <= S4; end
                S4: begin
                    if (cnt_full) begin state <= S1; key_state <= 1'b1; end
                    else if (nedge) state <= S3;
                end
                default: state <= S1;
            endcase
        end
    end
endmodule


// =================================================================
// 子模块 2：0-10 计数器
// =================================================================
module wld_1602_7_2 (
    input clk, clr, en,
    output reg [3:0] Q
);
    always @(posedge clk or negedge clr) begin
        if (~clr) Q <= 4'd0;
        else if (en) begin
            if (Q >= 4'd10) Q <= 4'd0;
            else Q <= Q + 4'd1;
        end
    end
endmodule