// ============================================================================
// 哨虫模块 (Sentinel Insect)
// 功能描述：
//   接收信虫的 f1 脉冲，根据位置 p 和状态 sta 产生不同的输出模式。
//   - 非边界模式 (p=0)：直接透传 f1 信号，哨虫退化为信虫
//   - 边界安全模式 (p=1, sta=0)：检测到 f1 上升沿后，产生双脉冲 (高-低-高)
//   - 边界敌袭模式 (p=1, sta=1)：检测到 f1 上升沿后，产生三脉冲 (高-低-高-低-高)
// 输入：
//   clk - 6MHz 系统时钟
//   f1  - 信虫输出信号
//   p   - 位置控制 (1=边界, 0=非边界)
//   sta - 状态信息 (0=安全, 1=敌人来犯)
// 输出：
//   f2  - 哨虫输出，不同模式下产生不同模式的脉冲串
// ============================================================================
module wld_1602_8_2 (
    input wire clk,
    input wire f1,
    input wire p,
    input wire sta,
    output reg f2
);

    // 边沿检测：捕获 f1 的上升沿
    reg f1_r1, f1_r2;
    wire f1_pos;
    
    always @(posedge clk) begin
        f1_r1 <= f1;
        f1_r2 <= f1_r1;
    end
    assign f1_pos = f1_r1 && !f1_r2;

    // 哨虫状态机与脉冲产生
    reg [11:0] cnt;
    reg count_en;
    reg current_sta; 

    always @(posedge clk) begin
        if (!p) begin
            // 转换为信虫
            f2 <= f1;
            count_en <= 1'b0;
            cnt <= 12'd0;
        end 
        else begin
            // 哨虫模式
            if (f1_pos && !count_en) begin
                count_en <= 1'b1;
                cnt <= 12'd0;
                current_sta <= sta; // 锁存当前 sta 状态
            end 
            else if (count_en) begin
                cnt <= cnt + 1'b1;
                
                if (current_sta == 1'b0) begin
                    // 安全状态：双脉冲 (高-低-高)
                    if (cnt < 12'd600)        f2 <= 1'b1; // 第一个高电平
                    else if (cnt < 12'd1200)  f2 <= 1'b0; // 中间低电平
                    else if (cnt < 12'd1800)  f2 <= 1'b1; // 第二个高电平
                    else begin
                        count_en <= 1'b0;
                        f2 <= 1'b0;
                    end
                end 
                else begin
                    // 敌袭状态：三脉冲 (高-低-高-低-高) 每段 0.1ms @ 6MHz = 600 周期
                    if (cnt < 12'd600)        f2 <= 1'b1; // 第1段：高电平 0.1ms
                    else if (cnt < 12'd1200)  f2 <= 1'b0; // 第2段：低电平 0.1ms
                    else if (cnt < 12'd1800)  f2 <= 1'b1; // 第3段：高电平 0.1ms
                    else if (cnt < 12'd2400)  f2 <= 1'b0; // 第4段：低电平 0.1ms
                    else if (cnt < 12'd3000)  f2 <= 1'b1; // 第5段：高电平 0.1ms
                    else begin                              // 总 0.5ms 结束
                        count_en <= 1'b0;
                        f2 <= 1'b0;
                    end
                end
            end 
            else begin
                f2 <= 1'b0;
            end
        end
    end

endmodule