// ============================================================================
// 按键消抖模块
// 功能描述：
//   通过四状态有限状态机实现按键消抖。消除机械按键按下/松开过程中
//   的毛刺信号，输出稳定的按键状态和单次有效脉冲。
//   消抖时间：30ms (30个时钟周期 @ 1000Hz)
//
// 状态定义：
//   S1 (00) - 松开稳定态：按键处于松开状态，等待按下
//   S2 (01) - 按下消抖态：检测到下降沿后开始30ms计时消除按下毛刺
//   S3 (10) - 按下稳定态：按键处于按下状态，等待松开
//   S4 (11) - 松开消抖态：检测到上升沿后开始30ms计时消除松开毛刺
//
// 输入：
//   clk    - 1000Hz 低频时钟
//   rst_n  - 异步复位 (低电平有效)
//   key_in - 按键原始输入 (含毛刺)
// 输出：
//   key_state - 稳定后的按键状态 (1=松开, 0=按下)
//   key_flag  - 确认按下时的单次有效脉冲
// ============================================================================
// 消抖模块
module wld_1602_7_1(
    input clk,            // clk0 1000Hz 低频时钟
    input rst_n,          // 复位信号
    input key_in,         // 按键输入
    output reg key_state, // 按键状态（1松开，0按下）
    output reg key_flag   // 消抖后确认按下的有效脉冲
);

    // 2位二进制定义4个状态
    parameter S1 = 2'b00; // 松开稳定态
    parameter S2 = 2'b01; // 按下过程毛刺消除态
    parameter S3 = 2'b10; // 按下稳定态
    parameter S4 = 2'b11; // 松开过程毛刺消除态

    reg [1:0] state;      // 状态寄存器
    reg [4:0] cnt;        // 5位计数器，数到30足够了
    reg cnt_full;         // 计数满信号

    // 1. 30ms 计数器逻辑
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            cnt <= 0;
        else if (state == S2 || state == S4) // 仅在消抖状态下计数
            cnt <= cnt + 1'b1;
        else
            cnt <= 0;
    end

    // 2. 计数满信号产生（满30次对应30ms）
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            cnt_full <= 1'b0;
        else if (cnt == 5'd30) // 30ms
            cnt_full <= 1'b1;
        else
            cnt_full <= 1'b0;
    end

    // 3. 边沿检测逻辑
    reg key_tmp0, key_tmp1;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            key_tmp0 <= 1'b1;
            key_tmp1 <= 1'b1;
        end else begin
            key_tmp0 <= key_in;
            key_tmp1 <= key_tmp0;
        end
    end

    wire nedge = (!key_tmp0) & key_tmp1; // 下降沿（按下瞬间）
    wire pedge = key_tmp0 & (!key_tmp1); // 上升沿（松开瞬间）

    // 4. 核心状态机控制
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state <= S1;
            key_state <= 1'b1;
            key_flag <= 1'b0;
        end else begin
            case(state)
                S1: begin
                    key_flag <= 1'b0;
                    key_state <= 1'b1;
                    if (nedge) state <= S2; // 检测到按下，去消抖
                end
                S2: begin
                    if (cnt_full) begin
                        state <= S3;
                        key_flag <= 1'b1;   // 计满30ms，弹出一个有效脉冲
                        key_state <= 1'b0;  // 标记为按下状态
                    end else if (pedge) begin
                        state <= S1;        // 中途有上升沿，判定为毛刺退回
                    end
                end
                S3: begin
                    key_flag <= 1'b0;       // 脉冲及时清零
                    if (pedge) state <= S4; // 检测到松开，去消抖
                end
                S4: begin
                    if (cnt_full) begin
                        state <= S1;
                        key_state <= 1'b1;  // 计满30ms，彻底回到松开态
                    end else if (nedge) begin
                        state <= S3;        // 中途有下降沿，判定为松开毛刺退回
                    end
                end
                default: state <= S1;
            endcase
        end
    end

endmodule