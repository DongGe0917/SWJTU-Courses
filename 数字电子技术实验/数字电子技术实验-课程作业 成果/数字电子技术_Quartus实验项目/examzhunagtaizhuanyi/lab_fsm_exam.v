module wld_exam_1602(
    input clk,
    input rst_n,
    output reg [3:0] Q,
    output reg OUT
);

    // 1. 定义 7 个状态（用参数 parameter，考试时一目了然）
    parameter S0 = 3'd0, S1 = 3'd1, S2 = 3'd2, S3 = 3'd3,
              S4 = 3'd4, S5 = 3'd5, S6 = 3'd6;

    reg [2:0] state; // 7个状态，用 3 位宽的寄存器就够了 (0~6)

    // 2. 状态转移逻辑（时序逻辑：每个时钟上升沿跳到下一个状态）
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state <= S0;
        end
        else begin
            case(state)
                S0: state <= S1;
                S1: state <= S2;
                S2: state <= S3;
                S3: state <= S4;
                S4: state <= S5;
                S5: state <= S6;
                S6: state <= S0; // 形成闭环
                default: state <= S0;
            endcase
        end
    end

    // 3. 输出控制逻辑（组合逻辑：根据当前在哪个状态，决定 Q 和 OUT 吐出什么值）
    always @(*) begin
        case(state)
            S0: begin Q = 4'b0001; OUT = 1'b1; end
            S1: begin Q = 4'b0100; OUT = 1'b1; end
            S2: begin Q = 4'b1100; OUT = 1'b0; end
            S3: begin Q = 4'b0110; OUT = 1'b0; end
            S4: begin Q = 4'b1010; OUT = 1'b0; end
            S5: begin Q = 4'b0110; OUT = 1'b1; end
            S6: begin Q = 4'b0100; OUT = 1'b0; end
            default: begin Q = 4'b0001; OUT = 1'b1; end
        endcase
    end

endmodule