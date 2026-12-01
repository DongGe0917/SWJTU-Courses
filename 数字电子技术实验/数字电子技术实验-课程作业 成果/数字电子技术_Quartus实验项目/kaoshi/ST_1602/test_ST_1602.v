`timescale 1ns / 1ns
module test_ST_1602;

    reg CP;
    reg RST;
    wire POUT ;


    ST_1602 uut (
        .CP(CP),
        .RST(RST),
        .POUT (POUT )
    );

    // 		4096对应半周期延迟为122070 ns 
    initial begin
        CP = 1'b0;
    end
    always begin
        #122070 CP = ~CP;
    end

    initial begin
        RST = 1'b0;     
        #500000;        
        RST = 1'b1;     
        #15000000;       //运行15ms观察波形
        $stop;
    end

endmodule
