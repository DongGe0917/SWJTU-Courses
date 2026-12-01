// ============================================================================
// 2选1数据选择器 — 门级描述 (Gate-level)
// 功能描述：
//   使用基本逻辑门 (not/and/or) 实现 2 选 1 数据选择器。
//   这是 Verilog 门级建模的典型示例，每个门对应一个实际硬件单元。
//   当 SEL=0 时 L=A；当 SEL=1 时 L=B。
//   逻辑表达式：L = (A & ~SEL) | (B & SEL)
// 输入：
//   A   - 数据输入 0
//   B   - 数据输入 1
//   SEL - 选择控制信号
// 输出：
//   L   - 数据输出
// ============================================================================
//代码 1：Gate-level description of a 2-to-1-line multiplexer
module wld_1602_1_1(A, B, SEL, L);
input A, B, SEL; //定义输入信号
output L;        //定义输出信号
wire selnot, A1, B1 ; //定义内部节点信号：selnot=~SEL, A1=A&~SEL, B1=B&SEL
not U1(selnot, SEL);   //非门：selnot = ~SEL
and U2(A1, A, selnot); //与门：A1 = A & (~SEL)
and U3(B1, B, SEL);    //与门：B1 = B & SEL
or U4(L, A1, B1);      //或门：L = A1 | B1
endmodule