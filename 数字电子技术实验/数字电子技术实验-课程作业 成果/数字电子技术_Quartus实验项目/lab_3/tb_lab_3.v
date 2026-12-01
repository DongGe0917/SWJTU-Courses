`timescale 1ns / 1ns

// ============================================================================
// 测试模块：3位计数器+译码器仿真测试
// 功能描述：
//   测试 wld_1602_3 顶层模块的功能：
//   1. 先强制复位计数器为 0
//   2. 开启使能，观察 0→1→2→...→7→0 的循环计数
//   3. 暂停使能，观察计数保持
//   4. 重复开启/暂停
//   同时监视 codeout 译码输出变化。
// 时间刻度：1ns 单位, 1ns 精度
// 时钟周期：20ns (50MHz)
// ============================================================================
module wld_1602_3_tb;

    //接口声明
    reg clk;      // 时钟
    reg en;       // 计数使能
    wire [2:0] Q; // 3位计数输出
    wire [6:0] codeout; // 7段译码输出

    // 例化待测设计 
    wld_1602_3 uut (
        .clk(clk),
        .en(en),
        .Q(Q),
        .codeout(codeout)
    );

    // 时钟产生逻辑 
    initial begin
        clk = 0;
    end
    always #10 clk = ~clk; // 每10ns翻转一次，产生50MHz时钟

    initial begin
									// 初始化
        en = 0;

        force uut.comb_3.Q = 3'd0;
        #25;
        release uut.comb_3.Q;

        while(1) begin
            $display("--- 开启计数使能 ---");
            en = 1;         
            #200;           //持续运行 200ns 
            
            $display("--- 暂停计数使能 ---");
            en = 0;         
            #50;            // 暂停 50ns

        end
    end

    // 监视信号变化
    initial begin
        $monitor("Time: %0t | Q: %d | Codeout: %b | en: %b", $time, Q, codeout, en);
    end

endmodule