// ============================================================================
// 可编程分频器模块
// 功能描述：
//   根据选择信号 sel 从 50MHz 时钟分频输出不同频率的方波信号。
//   sel=0: 分频输出 1602Hz 信号 (计数上限 = 50MHz/1602 ≈ 31211)
//   sel=1: 分频输出 1160Hz 信号 (计数上限 = 50MHz/1160 ≈ 43103)
//   占空比控制：60% 高电平, 40% 低电平
// 输入：
//   clk_in - 50MHz 输入时钟
//   sel    - 频率选择信号 (0=1602Hz, 1=1160Hz)
// 输出：
//   clk_out - 分频后的输出时钟
//   Q[15:0] - 当前计数值 (用于观察分频进度)
// ============================================================================
module wld_1602_5_1(clk_in,sel,clk_out,Q);
input clk_in;          // 50MHz 输入时钟
input sel;             // 频率选择：0→1602Hz, 1→1160Hz
output reg clk_out;    // 分频输出
output reg [15:0]Q;    // 16位计数器，记录当前计数值

parameter num1 = 50000000/1602;  // sel=0 时的总计数值 (≈31211)
parameter num2 = 50000000/1160;  // sel=1 时的总计数值 (≈43103)

always@(posedge clk_in)
begin
    if(sel)  
		 begin
															// 占空比	控制：计数值达到总数的 60% 之前输出高电平，之后输出低电平
			  if(Q>=(num2*6/10)) clk_out<=0;
			  else clk_out<=1'b1;
				 
															// 未达到上限前不断累加
			  if(Q<num2-1)Q<=Q+1'b1;
			  else
			  begin
					Q<=0;             		     // 计满后归零，开始下个周期
					clk_out<=~clk_out; 			
			  end
		 end
    else   							   		 // 当 sel = 0 时，生成 1602Hz 信号
		 begin
														// 占空比控制：60% 高电平，40% 低电平
			  if(Q>=(num1*6/10))clk_out<=0;
			  else clk_out<=1'b1;
			  
														// 循环计数
			  if(Q<num1-1)Q<=Q+1'b1;
			  else
			  begin
					Q<=0;             			  // 计满归零
					clk_out<=~clk_out; 
			  end
		 end
end
endmodule