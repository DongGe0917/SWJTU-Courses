module zkbssjgb(CLK, COUT);//6Mhz分频为1khz后，占空比40、30、20、10循环变化

input CLK;
output reg COUT;

reg [17:0] count1;//用于1khz分频器计数
reg [1:0] state;//描述4个占空比状态
reg [1:0] count2;//用于4ms的计数（即4个COUT的时间）
parameter NUM = 6000000/1000;//分频系数
reg [2:0] n;//描述占空比 取4,3,2,1

//初始化
initial
begin
    COUT <= 1'b0;
    count1 <= 18'd0;
    state <= 2'd0;
    count2 <= 2'd0;
    n <= 3'd4;
end

//分频器
always@(posedge CLK)
begin
    if(count1< NUM*n/10)
        begin
            COUT   <= 1'b1;
            count1 <= count1 + 18'd1;
        end
    else if(count1< NUM)
        begin
            COUT    <= 1'b0;
            count1 <= count1 + 18'd1;
        end
    else
        count1 <= 18'd0;
end

//状态选择器
always@(posedge COUT)
begin
    if(count2 < 2'd3)
        count2 <= count2 +2'd1;
    else if(state < 2'd3)
        begin
            state <= state + 2'd1;
            count2 <= 2'd0;
        end
    else
        begin
            state <= 2'd0;
            count2 <= 2'd0;
        end
end

//占空比选择器
always@(state)
begin
    case(state)
    2'd0: n <= 3'd4;
    2'd1: n <= 3'd3;
    2'd2: n <= 3'd2;
    2'd3: n <= 3'd1;
    default:n <= 3'd4;
    endcase
end
endmodule



