

> 基于数电课程知识点清单 (第0-10章) 整理

---

## 目录

1. [Verilog HDL 基础概念](#1-verilog-hdl-基础概念)
2. [程序基本结构](#2-程序基本结构)
3. [数据类型：wire 与 reg](#3-数据类型wire-与-reg)
4. [常量与参数](#4-常量与参数)
5. [运算符](#5-运算符)
6. [三种描述方式](#6-三种描述方式)
7. [组合逻辑建模](#7-组合逻辑建模)
8. [时序逻辑建模](#8-时序逻辑建模)
9. [阻塞赋值 vs 非阻塞赋值](#9-阻塞赋值-vs-非阻塞赋值)
10. [常用电路模板速查](#10-常用电路模板速查)
11. [易错点与常见错误](#11-易错点与常见错误)
12. [行为描述深入：always 块](#12-行为描述深入always-块)

---

## 1. Verilog HDL 基础概念

### 什么是 HDL？

**HDL**（Hardware Description Language）即硬件描述语言，用 **写代码的方式来描述硬件电路**，而不是画原理图。这被称为"硬件设计软件化"。

### HDL 的两大处理步骤

| 步骤 | 说明 |
|------|------|
| **逻辑仿真 (Simulation)** | 用仿真软件运行代码，输出波形图，验证功能是否正确 |
| **逻辑综合 (Synthesis)** | 将代码自动转换成门级电路网表，最终映射到芯片 |

### 4 种逻辑值

| 值 | 含义 |
|:--:|:----:|
| `0` | 逻辑假/低电平 |
| `1` | 逻辑真/高电平 |
| `x` 或 `X` | 不确定/未知状态 |
| `z` 或 `Z` | 高阻态 |

---

## 2. 程序基本结构

### 模块结构

```verilog
module 模块名(端口名1, 端口名2, ...);
  端口类型说明(input, output, inout);  // 端口方向声明
  参数定义(parameter ...);              // 可选
  数据类型定义(wire, reg等);            // 内部信号声明
  实例化低层模块和基本门级元件;          // 结构描述
  连续赋值语句(assign ...);             // 数据流描述
  过程块结构(initial 和 always ...);    // 行为描述
endmodule
```

### 基本规则

- 以 `module` 开始，`endmodule` 结束
- 除 `endmodule` 外，每个语句后必须有 **分号 `;`**
- **区分大小写**（关键词全部**小写**）
- 注释：多行 `/* */`，单行 `//`

### 关键词分类速查

| 类别 | 关键词 |
|------|--------|
| 模块 | `module`, `endmodule` |
| 端口 | `input`, `output`, `inout` |
| 数据类型 | `wire`, `reg`, `integer`, `real`, `time`, `parameter` |
| 门级元件 | `and`, `nand`, `or`, `nor`, `xor`, `xnor`, `not`, `buf`, `bufif0`, `bufif1`, `notif0`, `notif1` |
| 语句 | `assign`, `always`, `initial` |
| 控制流 | `if`, `else`, `case`, `casex`, `casez`, `for`, `while`, `repeat`, `forever` |
| 块语句 | `begin`, `end`, `fork`, `join` |
| 触发沿 | `posedge`, `negedge` |
| 编译指令 | `` `define ``, `` `include ``, `` `timescale `` |

---

## 3. 数据类型：wire 与 reg

### wire（线网类型）

| 特性 | 说明 |
|:----:|:------|
| 硬件对应 | **物理导线** |
| 赋值方式 | 只能用 `assign` 连续赋值 |
| 默认值 | `z`（高阻态，相当于导线悬空） |
| 状态保持 | ❌ 无（输出始终根据输入变化而更新） |

```verilog
wire L;                 // 声明一根 1 位导线
wire [7:0] data_bus;    // 8 位宽的数据总线
assign L = a & b;       // 连续赋值，a 或 b 变了 L 立刻变
```

> **注意**：`always` 块内的赋值左边**不能**用 `wire`！

### reg（寄存器类型）

| 特性 | 说明 |
|:----:|:------|
| 硬件对应 | 可能是**触发器/寄存器**，也可能是**导线**（取决于写法） |
| 赋值方式 | 只能在 `always` / `initial` 块内赋值 |
| 默认值 | `x`（未知状态） |
| 状态保持 | ✅ 有（不更新时就保持上次值） |

```verilog
reg Q;                  // 1 位寄存器
reg [3:0] counter;      // 4 位寄存器
```

### wire vs reg 对比总结

| 对比维度 | `wire` | `reg` |
|:-------:|:------:|:-----:|
| 硬件对应 | 物理导线 | 触发器/锁存器（也可能是导线） |
| 默认值 | `z`（高阻） | `x`（未知） |
| 赋值方式 | `assign` | `always` / `initial` |
| 状态保持 | 无 | 有（不更新就保持） |
| 赋值左边位置 | assign 语句 | always 块内 |

### 选择铁律

| 场景 | 声明类型 |
|:----|:--------:|
| `assign` 语句（连续赋值） | ✅ `wire` |
| `always` 块内赋值 | ✅ `reg`（不管综合成组合还是时序逻辑） |

> ⚠️ **reg 不一定综合成寄存器！** 在 `always @(*)` 中赋值的 reg 变量，如果写的是组合逻辑，综合后就是**导线**（组合逻辑）。

---

## 4. 常量与参数

### 常量表示

| 形式 | 示例 | 说明 |
|:----|:----|:------|
| 十进制数 | `30`, `-2` | 直接写十进制整数 |
| 带基数形式 | `<位宽>'<基数符号><数值>` | 明确指定位宽和进制 |
| 基数符号 | `b`/`B`=二进制, `o`/`O`=八进制, `d`/`D`=十进制, `h`/`H`=十六进制 |

```verilog
3'b101           // 3 位二进制数 101
8'he3            // 8 位十六进制数 E3
4'd10            // 4 位十进制数 10
```

### 参数定义

```verilog
parameter 参数名 = 常量表达式;   // 模块内部常量
parameter WIDTH = 8;            // 定义数据位宽
reg [WIDTH-1:0] data;           // 使用参数
```

---

## 5. 运算符

### 运算符分类表

| 类型 | 符号 | 说明 |
|:----:|:----|:------|
| 算术运算符 | `+ - * /` | 加、减、乘、除 |
| 位运算符 | `~` `&` `|` `^` `~^` | 按位取反、与、或、异或、同或 |
| 逻辑运算符 | `!` `&&` `||` | 逻辑非、与、或 |
| 关系运算符 | `> < >= <= == !=` | 比较运算 |
| 缩位运算符 | `&` `~&` `|` `~|` `^` `~^` | 单目，对操作数逐位运算得**1位**结果 |
| 移位运算符 | `>>` `<<` | 右移、左移 |
| 位拼接运算符 | `{ }` | 将多个操作数拼接为一个 |
| 条件运算符 | `?:` | 三目运算符 |

### 运算符优先级（从高到低）

```
取反(! ~ -) → 算术(* / + -) → 移位 → 关系 → 等于 → 缩位 → 逻辑(&& ||) → 条件(?:)
```

### 位运算 vs 缩位运算

| 类型 | 操作数 | 结果位数 | 示例 |
|:----:|:------:|:--------:|:----|
| 位运算 | 两个操作数 | 与操作数相同 | `4'b1010 & 4'b1100 = 4'b1000` |
| 缩位运算 | **单**操作数 | **1位** | `& 4'b1010 = 1'b0`（所有位相与） |

---

## 6. 三种描述方式

同一个电路可以用三种不同抽象层次的"语言"来描述。

### ① 结构描述（门级）—— 最底层，最接近硬件

像搭积木一样实例化基本门元件，然后用导线连接。

**特点**：
- ✅ 精确控制延迟
- ✅ 适合小规模关键路径
- ❌ 设计效率低，大规模电路不实用

### ② 数据流描述 —— 中间层，用逻辑表达式

用 `assign` 语句直接写出输出的逻辑表达式，持续驱动输出。

**特点**：
- ✅ 简洁、易于理解
- ✅ 综合效率高
- ❌ 不能描述时序逻辑

### ③ 行为描述 —— 最高层，最像软件

用 `always @(...)` + `if/else/case` 描述电路的**行为**，不关心底层门级实现。

**特点**：
- ✅ 代码最短，抽象层次最高
- ✅ 可描述复杂时序逻辑
- ✅ 实际工程中最常用

### 三种方式对比

| 维度 | 结构描述 | 数据流描述 | 行为描述 |
|:----:|:--------:|:----------:|:--------:|
| 抽象层次 | 低 | 中 | **高** |
| 代码长度 | 长 | 中 | **短** |
| 关键语法 | 门级实例化 | `assign` | `always` |
| 左边变量类型 | `wire` | `wire` | `reg` |
| 适用场景 | 门级网表 | 组合逻辑 | 时序/复杂组合逻辑 |

> **实际工程中**：三种方式混合使用——顶层行为描述搭框架，关键路径结构描述精确控制，一般逻辑数据流简洁表达。

### 综合示例：2 选 1 数据选择器

**结构描述**：
```verilog
module mux2to1(D0, D1, S, Y);
  input D0, D1, S;
  output Y;
  wire Snot, A, B;
  not U1(Snot, S);
  and U2(A, D0, Snot);
  and U3(B, D1, S);
  or  U4(Y, A, B);
endmodule
```

**数据流描述**：
```verilog
module mux2to1_dataflow(D0, D1, S, Y);
  input D0, D1, S;
  output Y;
  wire Y;
  assign Y = (~S & D0) | (S & D1);
endmodule
```

**行为描述**：
```verilog
module mux2to1_bh(D0, D1, S, Y);
  input D0, D1, S;
  output Y;
  reg Y;
  always @(S or D0 or D1)
    if (S) Y = D1;
    else   Y = D0;
endmodule
```

---

## 7. 组合逻辑建模

### 组合逻辑特征

- 输出只取决于当前输入，与电路原状态无关
- 无记忆单元，无反馈延迟通路

### 数据流描述（assign 语句）

```verilog
// 基本语法
assign 目标 = 表达式;

// 示例：2 选 1 MUX（条件运算符）
assign Y = S ? D1 : D0;

// 示例：2 线-4 线译码器（总线赋值）
assign Y[0] = ~(~A1 & ~A0 & ~E);
assign Y[1] = ~(~A1 &  A0 & ~E);
// ...
```

要点：
- 所有 `assign` 语句**并发执行**，与书写位置无关
- 赋值目标必须是 `wire` 型（标量/向量/位选择/拼接均可）

### 行为描述（always 块）

```verilog
// 组合逻辑模板
always @(*) begin
  // 阻塞赋值 (=)
  // 条件语句 (if-else / case)
end
```

#### 组合逻辑示例速查

| 实例 | 描述方式 | 要点 |
|:----|:---------|:------|
| 2 选 1 MUX | `assign` | `assign Y = S ? D1 : D0` |
| 4 选 1 MUX | `always` + `case` | `case (S)` 选择 D[0]~D[3] |
| 4 线-2 线优先编码器 | `always` + `casex` | `casex (I)` 含无关项匹配 |
| 3 线-8 线译码器 | `always` + `for` | 循环 8 次，`A==k` 时 `Y[k]=0` |
| 七段显示译码器 | `always` + `case` | `4'd0~4'd9` 对应 7 段码 |
| 2 线-4 线译码器 | `assign` | `assign Y = ~({A1,A0} == k)` |

### 门级建模（基本门元件）

| 门类型 | 关键词 | 端口顺序 |
|:------|:-------|:---------|
| 多输入门 | `and`, `nand`, `or`, `nor`, `xor`, `xnor` | `(输出, 输入1, 输入2, ...)` |
| 多输出门 | `not`, `buf` | `(输出1, 输出2, ..., 输入)` |
| 三态门 | `bufif0/1`, `notif0/1` | `(输出, 数据输入, 控制输入)` |

### 开关级建模（CMOS 门描述）

```verilog
// CMOS 反相器
pmos(V0, Vdd, Vi);
nmos(V0, GND, Vi);

// CMOS 传输门
cmos(输出, 输入, TN控制, TP控制);

// 关键词：nmos, pmos, rnmos, rpmos, supply1, supply0
```

### 分模块层次化设计

**设计方法**：自顶向下 (Top-Down) 和自底向上 (Bottom-Up)

**实例——4 位全加器**：
```
半加器（门级描述）→ 全加器（调用半加器）→ 4 位加法器（调用全加器）
```

---

## 8. 时序逻辑建模

### 时序逻辑特征

- 输出取决于当前输入 **和电路原状态**
- 有记忆单元（触发器/锁存器）
- 电路中有反馈

### 锁存器 vs 触发器

| 对比 | 锁存器 (Latch) | 触发器 (Flip-Flop) |
|:----:|:--------------:|:------------------:|
| 敏感方式 | **电平敏感** | **边沿敏感** |
| Verilog 敏感信号 | `@(E)` 或 `@(*)` | `@(posedge CP)` / `@(negedge CP)` |
| 赋值方式 | 阻塞 `=` | 非阻塞 `<=` |

### D 触发器

```verilog
// 基本 D 触发器
always @(posedge clk)
  Q <= D;

// D 触发器（带异步复位，低电平有效）
always @(posedge clk or negedge rst_n)
  if (!rst_n) Q <= 1'b0;
  else        Q <= D;

// D 触发器（带同步复位）
always @(posedge clk)
  if (rst) Q <= 1'b0;
  else     Q <= D;
```

### JK 触发器

```verilog
// JK 触发器特性方程：Q^{n+1} = J·~Q + ~K·Q
always @(posedge clk or negedge rst_n)
  if (!rst_n)       Q <= 1'b0;
  else if (J & K)   Q <= ~Q;    // 翻转
  else if (J & ~K)  Q <= 1'b1;  // 置 1
  else if (~J & K)  Q <= 1'b0;  // 清 0
  // else: J=0, K=0 → 保持
```

### 异步复位 vs 同步复位

| 类型 | 敏感列表 | 说明 |
|:----|:---------|:------|
| **异步清零** | `posedge clk **or negedge rst_n**` | 复位信号**在敏感列表中**，随时响应 |
| **同步清零** | `posedge clk` | 复位信号**放在 always 内部用 `if` 判断**，只在时钟沿响应 |

```verilog
// 异步清零：包含在敏感列表中
always @(posedge clk or negedge rst_n) begin
  if (!rst_n) cnt <= 0;
  else        cnt <= cnt + 1;
end

// 同步清零：只在 always 内部判断
always @(posedge clk) begin
  if (rst_n) cnt <= cnt + 1;
  else       cnt <= 0;
end
```

### 移位寄存器

```verilog
// 右移移位寄存器
always @(posedge clk)
  Q[7:1] <= Q[6:0];     // 高位 = 低位前值
  Q[0]   <= D;           // 最低位 = 串行输入
```

### 计数器

```verilog
// 同步二进制计数器通用模型
always @(posedge clk or negedge clr_n)
  if (!clr_n)     cnt <= 0;
  else if (ce)    cnt <= cnt + 1;    // 使能计数

// 进位输出
assign rco = ce & (&cnt);   // 全 1 时进位
```

---

## 9. 阻塞赋值 vs 非阻塞赋值

这是 Verilog 中最容易混淆的考点。**记住这两条铁律**：

### 对比表格

| 对比项 | 阻塞赋值 `=` | 非阻塞赋值 `<=` |
|:------:|:------------:|:---------------:|
| **用于** | **组合逻辑** | **时序逻辑** |
| **执行方式** | 立即完成，阻塞后面的语句 | 块结束时一起更新 |
| **硬件对应** | 组合逻辑门 | 触发器/寄存器 |

### 阻塞赋值为什么叫"阻塞"

```verilog
always @(*) begin
  A = B;      // ① 执行完 A 立刻变成 B
  C = A;      // ② C 拿到的是更新后的 A（即 B）
end
// 结果：A = B, C = B
```

### 非阻塞赋值为什么"不阻塞"

```verilog
always @(posedge clk) begin
  A <= B;     // ① 记下"A 要变成 B"，但不立即变
  C <= A;     // ② 记下"C 要变成 A（当前值）"
end
// 结果：C = A（旧值），A = B（同时更新）
```

### 错误混用的后果

```verilog
// ❌ 错误：时序逻辑用了阻塞赋值
always @(posedge clk) begin
  Q1 = D;     // 立即变
  Q2 = Q1;    // Q1 已变，Q2 拿到新值
end
// 综合结果：Q1 和 Q2 都是 D（本应隔一个时钟传递！）

// ✅ 正确：时序逻辑用非阻塞赋值
always @(posedge clk) begin
  Q1 <= D;
  Q2 <= Q1;   // Q2 拿到旧 Q1
end
// Q1 在时钟沿取 D，Q2 在时钟沿取上一拍的 Q1
```

### 铁律总结

| 场景 | 赋值符号 | 左侧变量类型 |
|:----|:--------:|:----------:|
| 组合逻辑（`always @(*)`） | `=`（阻塞） | `reg` |
| 组合逻辑（`assign`） | 不用写 `=` | `wire` |
| 时序逻辑（`always @(posedge clk)`） | `<=`（非阻塞） | `reg` |

---

## 10. 常用电路模板速查

| 功能 | 模板 | 敏感列表 | 赋值 |
|:----:|:----|:---------:|:----:|
| **组合逻辑** (always) | `always @(*) Y = a & b;` | `@(*)` | `=` |
| **组合逻辑** (assign) | `assign Y = a & b;` | N/A | wire |
| **D 触发器** | `always @(posedge clk) Q <= D;` | `posedge clk` | `<=` |
| **带复位 D 触发器** | `always @(posedge clk or negedge rst) if(!rst) Q <= 0; else Q <= D;` | `posedge clk, negedge rst` | `<=` |
| **计数器** | `always @(posedge clk) if(rst) cnt <= 0; else cnt <= cnt + 1;` | `posedge clk` | `<=` |
| **移位寄存器** | `always @(posedge clk) begin Q1 <= D; Q2 <= Q1; end` | `posedge clk` | `<=` |
| **多路选择器** | `always @(*) case(S) ... endcase` | `@(*)` | `=` |
| **编码器 (casex)** | `always @(*) casex(I) ... endcase` | `@(*)` | `=` |
| **译码器 (for)** | `always @(*) for(k=0; k<8; k=k+1) ...` | `@(*)` | `=` |

### 完整示例：D 触发器

```verilog
module d_ff (D, CLK, Q, Q_bar);
  input D, CLK;
  output Q, Q_bar;
  reg Q, Q_bar;
  always @(posedge CLK) begin
    Q <= D;
    Q_bar <= ! D;
  end
endmodule
```

---

## 11. 易错点与常见错误

### ❌ 易错 1：用关键词做标识符

```verilog
reg wire;          // ❌ wire 是关键词！
module and(...);   // ❌ and 是关键词！无法编译
```

### ❌ 易错 2：always 块里用 wire

```verilog
always @(*)
  wire Y = a & b;  // ❌ always 块内必须用 reg
```

### ❌ 易错 3：阻塞赋值写时序逻辑

```verilog
always @(posedge clk) begin
  Q1 = D;     // ❌ 时序逻辑必须用 <=
  Q2 = Q1;
end
```

### ❌ 易错 4：敏感列表遗漏信号

```verilog
always @(a or b)    // ❌ 如果 Y = a & b & c，c 变了 Y 不更新！
  Y = a & b & c;

always @(*)          // ✅ @(*) 自动包含所有输入
  Y = a & b & c;
```

### ❌ 易错 5：reg 的误解

```verilog
// 以为 reg 一定会综合成寄存器 → ❌ 不一定！
reg Y;
always @(*)          // 组合逻辑 → 综合成导线
  Y = a & b;
```

### ❌ 易错 6：分号遗漏

```verilog
module test(...)
  input a            // ❌ 漏分号，应在末尾加分号
  ...
endmodule            // ✅ endmodule 后不需要分号
```

---

## 12. 行为描述深入：always 块

### always 块的三种触发方式

| 触发方式 | 写法 | 综合结果 | 应用场景 |
|:--------:|:-----|:--------:|:---------|
| **电平敏感** | `always @(* )` | 组合逻辑 | 多路选择器、译码器 |
| **边沿敏感** | `always @(posedge clk)` | 时序逻辑 | 触发器、计数器 |
| **混合** | `always @(posedge clk or negedge rst)` | 带异步复位的时序逻辑 | 带复位的寄存器 |

### 条件语句

```verilog
// if-else
always @(*)
  if (S) Y = D1;
  else   Y = D0;

// case 语句
always @(*)
  case (S)
    2'b00: Y = D[0];
    2'b01: Y = D[1];
    2'b10: Y = D[2];
    2'b11: Y = D[3];
    default: Y = 1'bx;
  endcase

// casex：将 x/z 值视为无关项（用于优先编码器）
always @(*)
  casex (I)
    4'b1xxx: Y = 2'b11;
    4'b01xx: Y = 2'b10;
    4'b001x: Y = 2'b01;
    4'b0001: Y = 2'b00;
    default: Y = 2'b00;
  endcase
```

### 循环语句

```verilog
// for 循环（常用于译码器）
always @(*)
  for (k = 0; k < 8; k = k + 1)
    Y[k] = (A == k) ? 0 : 1;    // 3 线-8 线译码器
```

### 块语句

| 类型 | 关键词 | 特点 |
|:----:|:------|:------|
| **串行块** | `begin ... end` | 顺序执行（阻塞赋值时有效） |
| **并行块** | `fork ... join` | 同时开始执行 |

---

## 附：各章 Verilog 知识点索引

| 章节 | 内容 | 重要程度 |
|:----|:-----|:--------:|
| 第 2 章 | Verilog 基础（语法、数据类型、运算符、三种描述方式、2选1MUX、D触发器） | ⭐⭐⭐ |
| 第 3 章 | CMOS 门电路的开关级建模（nmos、pmos、cmos） | ⭐⭐ |
| 第 4 章 | 组合逻辑建模（assign、always、case、阻塞/非阻塞、层次化设计） | ⭐⭐⭐⭐⭐ |
| 第 5 章 | 锁存器与触发器描述（电平/边沿敏感、同步/异步清零） | ⭐⭐⭐⭐ |
| 第 6 章 | 时序逻辑建模（计数器、移位寄存器、状态图建模） | ⭐⭐⭐⭐⭐ |
| 第 8 章 | CPLD/FPGA 原理（LUT 实现逻辑函数） | ⭐⭐ |

---
## 13示例代码
### 结构门级描述
module test (
    input  wire a1, a0, b1, b0,  // 输入端口
    output wire F                // 输出端口，门级原语输出必须是 wire
);

    // 1. 内部中间连线（信号线）声明
    wire b1_n, b0_n;             // 非门的输出
    wire A, B, C, D, E;          // 5个与门的输出

    // 2. 实例化非门（求反）
    // 语法：not (输出, 输入);
    not u_not1 (b1_n, b1);
    not u_not2 (b0_n, b0);

    // 3. 实例化5个与门
    // 语法：and (输出, 输入1, 输入2);
    and u_and1 (A, a1, a0);      // 最上面第一个与门
    and u_and2 (B, a1, b1_n);    // 第二个与门
    and u_and3 (C, a0, b1_n);    // 第三个与门
    and u_and4 (D, b1_n, b0_n);  // 第四个与门
    and u_and5 (E, a1, b0_n);    // 第五个与门

    // 4. 实例化最终的大或门
    // 语法：or (输出, 输入1, 输入2, 输入3, ...);
    or u_or1 (F, A, B, C, D, E);

endmodule


### 数据流型描述
module test (
    input  wire a1, a0, b1, b0,
    output wire F
);
    // 行为级：用逻辑表达式直接描述 F 的功能行为
    assign F = (a1 & a0) | (a1 & ~b1) | (a0 & ~b1) | (~b1 & ~b0) | (~b0 & a1); // 假设根据你图中的5个与门输入
endmodule

### 行为描述
module test (
    input  wire [1:0] a, // 把 a1, a0 合并为 2位向量 a
    input  wire [1:0] b, // 把 b1, b0 合并为 2位向量 b
    output reg        F
);

    // 行为级：我只关心输入和输出的关系，底层怎么连线我不管
    always @(*) begin
        if (a >= b)
            F = 1'b1;
        else
            F = 1'b0;
    end
endmodule

