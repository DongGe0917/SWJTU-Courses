module wld_1602_exam(
    input clk,          // 25MHz 系统时钟
    input rst_n,        // 异步复位信号，低电平有效
    input Key1,         // 按键输入
    output reg P_out    // 脉冲输出
);

    // ---- 1. 简单的按键边沿检测 ----
    reg key_r0, key_r1;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            key_r0 <= 1'b1;
            key_r1 <= 1'b1;
        end else begin
            key_r0 <= Key1;
            key_r1 <= key_r0;
        end
    end
    wire key_pressed = key_r1 & (!key_r0); // 抓取按键下降沿

    // ---- 2. 频率状态切换 (1~4 循环) ----
    reg [1:0] mode; 
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            mode <= 2'b00; // 复位默认 1kHz
        end else if (key_pressed) begin
            if (mode == 2'b11)
                mode <= 2'b00;
            else
                mode <= mode + 2'b1;
        end
    end

    // ---- 3. 组合逻辑参数译码 ----
    reg [14:0] cycle_max;   
    reg [13:0] half_cycle;  

    always @(*) begin
        case(mode)
            2'b00: begin cycle_max = 15'd25000; half_cycle = 14'd12500; end // 1kHz
            2'b01: begin cycle_max = 15'd12500; half_cycle = 14'd6250;  end // 2kHz
            2'b10: begin cycle_max = 15'd8334;  half_cycle = 14'd4167;  end // 3kHz
            2'b11: begin cycle_max = 15'd6250;  half_cycle = 14'd3125;  end // 4kHz
            default: begin cycle_max = 15'd25000; half_cycle = 14'd12500; end
        endcase
    end

    // ---- 4. 动态分频计数器 ----
    reg [14:0] cnt;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            cnt <= 15'd0;
        end else if (cnt >= cycle_max - 1'b1) begin
            cnt <= 15'd0;
        end else begin
            cnt <= cnt + 1'b1;
        end
    end

    // 产生 50% 占空比的 P_out
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            P_out <= 1'b0;
        end else if (cnt < half_cycle) begin
            P_out <= 1'b1;
        end else begin
            P_out <= 1'b0;
        end
    end

endmodule