`timescale 1ns / 1ns

module test_wld_1602_exam;

    reg clk;
    reg rst_n;   // 增加复位信号
    reg Key1;
    wire P_out;

    // 例化
    wld_1602_exam uut(
        .clk(clk),
        .rst_n(rst_n),
        .Key1(Key1),
        .P_out(P_out)
    );

    // 25MHz 时钟：周期 40ns
    initial clk = 1'b0;
    always #20 clk = ~clk;

    initial begin
        // 初始化信号
        rst_n = 1'b0;   // 开始时处于复位状态
        Key1 = 1'b1; 
        #100;           // 保持复位 100ns
        
        rst_n = 1'b1;   // 释放复位
        #1000;

        // 模拟第 1 次按键 -> 切换到 2kHz
        Key1 = 1'b0; #2000; Key1 = 1'b1;
        #2000000; // 延时 2ms 观察波形

        // 模拟第 2 次按键 -> 切换到 3kHz
        Key1 = 1'b0; #2000; Key1 = 1'b1;
        #2000000; 

        // 模拟第 3 次按键 -> 切换到 4kHz
        Key1 = 1'b0; #2000; Key1 = 1'b1;
        #2000000; 

        // 模拟第 4 次按键 -> 回到 1kHz
        Key1 = 1'b0; #2000; Key1 = 1'b1;
        #2000000;

        $stop;
    end

endmodule