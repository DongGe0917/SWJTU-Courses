`timescale 1ns / 1ns

// ============================================================================
// 测试模块：虫群通信系统仿真测试
// 功能描述：
//   测试 wld_1602_8 顶层模块在不同条件下的行为：
//   阶段一 - 信虫模式 (p=0)：虫后信号逐渐衰老（脉宽变窄、周期变长）
//   阶段二 - 哨虫边界安全模式 (p=1, sta=0)：产生双脉冲
//   阶段三 - 哨虫边界敌袭模式 (p=1, sta=1)：产生三脉冲
// 时间刻度：1ns 单位, 1ns 精度
// ============================================================================
module test_wld_1602_8;


    reg clk;
    reg f0;
    reg p;
    reg sta;
    
    wire f1;
    wire f2;

    // 实例化被测设计 
    wld_1602_8 uut (
        .clk(clk),
        .f0(f0),
        .p(p),
        .sta(sta),
        .f1(f1),
        .f2(f2)
    );

    // 产生 6MHz 系统时钟 
    always begin
        #83.33 clk = ~clk;
    end

    // 定义产生单个 f0 脉冲的任务 (Task)，方便控制不同的周期和脉宽
    task send_f0_pulse(input integer high_time_us, input integer period_us);
        begin
            f0 = 1'b1;
            #(high_time_us * 1000); 				  // 高电平时间
            f0 = 1'b0;
            #((period_us - high_time_us) * 1000); // 低电平时间
        end
    endtask

    initial begin
        // 初始化信号
        clk = 0;
        f0 = 0;
        p = 0;
        sta = 0; 
        #200; 

        // 阶段一：信虫模式 (p=0) - 展现 f0 逐渐衰老的变化
      
        // 脉冲 1：正常状态（高电平 0.3ms, 周期 1.0ms）
        send_f0_pulse(300, 1000); 
        
        // 脉冲 2：繁殖季状态（高电平 0.5ms, 周期 1.0ms）
        send_f0_pulse(500, 1000); 
        
        // 脉冲 3：开始衰老（高电平减小至 0.2ms, 周期增大至 1.2ms）
        send_f0_pulse(200, 1200); 
        
        // 脉冲 4：严重衰老临死（高电平极窄 0.05ms, 周期拉大至 1.5ms）
        send_f0_pulse(50, 1500); 

        // 阶段二：哨虫模式-边界安全 (p=1, sta=0)

        p = 1'b1;
        sta = 1'b0;
        
        // 此时虫后信号恢复稳定
        send_f0_pulse(300, 1000); 
        send_f0_pulse(300, 1000); 
		  
        // 阶段三：哨虫模式-敌人来犯 (p=1, sta=1)

        sta = 1'b1;
        
        send_f0_pulse(250, 1000); 
        send_f0_pulse(225, 1000); 
        send_f0_pulse(75, 1000);  
        send_f0_pulse(280, 1000); 
        // 结束仿真
        #1000;
        $stop;
    end

endmodule