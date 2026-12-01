`timescale 1ns / 1ns // 定义时间刻度

// ============================================================================
// 测试模块：3位数码管动态扫描显示系统仿真测试
// 功能描述：
//   测试 wld_1602_6 顶层模块的扫描显示功能。
//   打开使能后，观察 SEL 计数值循环变化以及对应的位选/段选输出。
//   时钟周期：10ns (100MHz)
// 时间刻度：1ns 单位, 1ns 精度
// ============================================================================
module tb_wld_1602_6();

    // 定义输入输出信号
    reg clkin;
    reg en;

    // 输出通常 wire 类型
    wire [1:0] SEL;
    wire [3:0] Y;
    wire [3:0] SEG;
    wire [4:0] seg_high;
    wire [6:0] codeout;

    // 实例化顶层模块
    wld_1602_6 uut (
        .clkin(clkin), 
        .en(en), 
        .SEL(SEL), 
        .Y(Y), 
        .SEG(SEG), 
        .seg_high(seg_high), 
        .codeout(codeout)
    );

    // 生成时钟信号
    always #5 clkin = ~clkin;

    initial begin
        // 初始化
        clkin = 0;
        en = 0;
        
        // 延时后打开使能
        #10;
        en = 1;
     
    end

endmodule