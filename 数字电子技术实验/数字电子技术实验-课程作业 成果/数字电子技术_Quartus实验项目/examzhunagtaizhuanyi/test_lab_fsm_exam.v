`timescale 1ns / 1ns // 定义时间单位

module test_wld_exam_1602;

    // 输入定义为 reg，输出定义为 wire
    reg clk;
    reg rst_n;
    wire [3:0] Q;
    wire OUT;

    // 例化被测模块
    wld_exam_1602 uut (
        .clk(clk),
        .rst_n(rst_n),
        .Q(Q),
        .OUT(OUT)
    );

    // 产生 50MHz 时钟（每 10ns 翻转一次，周期 20ns）
    initial clk = 1'b0;
    always #10 clk = ~clk;

    // 测试激励输入
    initial begin
        rst_n = 1'b0;   // 刚通电时，先复位
        #40 rst_n = 1'b1; // 40ns 后释放复位，让状态机开始跑

        #5000;           // 让它自主运行 500ns，观察状态循环
        $stop;          // 停止仿真
    end

endmodule