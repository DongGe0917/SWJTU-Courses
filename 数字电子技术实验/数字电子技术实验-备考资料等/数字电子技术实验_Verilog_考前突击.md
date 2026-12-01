# 数电 Verilog 考前突击指南 · 基于邮件考纲

> 按老师邮件要求：**层级描述 + 行为描述**为重点（数据流已考半期），以下按第4/5/6章末节组织。

---

## 一、三种描述风格速览（考纲定位）

| 风格 | 关键词 | 抽象级 | 考情 |
|:----|:-------|:------:|:----|
| **结构描述**（门级） | `and/or/not` 实例化 | 低 | 了解即可 |
| **数据流描述** | `assign` 连续赋值 | 中 | ✅ **半期已考**，简单复习 |
| **行为描述** | `always @(...) + if/case` | **高** | ⚠️ **期末重点** |
| **层级描述**（层次化） | 模块实例化调用子模块 | 中 | ⚠️ **期末重点** |

---

## 二、第4章 · 组合逻辑HDL ★★★★★

### 2.1 行为描述：数据选择器（MUX）⭐

**用 `always` + `case` 实现 4选1 MUX**：

```verilog
module mux4to1_beh(
    input      [3:0] D,   // 4路数据输入
    input      [1:0] S,   // 2位地址选择
    output reg        Y   // always块内赋值 → reg
);
    always @(*) begin     // 2001语法：@(*) 自动包含所有敏感信号
        case (S)
            2'b00:   Y = D[0];
            2'b01:   Y = D[1];
            2'b10:   Y = D[2];
            2'b11:   Y = D[3];
            default: Y = 1'bx;
        endcase
    end
endmodule
```

**用 `always` + `if-else` 实现 2选1 MUX**：

```verilog
module mux2to1_beh(
    input  D0, D1, S,
    output reg Y
);
    always @(*) begin
        if (S)    Y = D1;
        else      Y = D0;
    end
endmodule
```

> ⚠️ **注意**：`always @(*)` 中必须用 `reg` 声明输出；组合逻辑用 **阻塞赋值 `=`**。

### 2.2 层级描述：半加器 → 全加器 → 4位加法器 ⭐⭐⭐

这是**层次化/层级描述**的经典考题——自底向上逐级调用。

**第1层——半加器（门级结构描述）**：

```verilog
module half_adder(
    input  a, b,
    output s, co        // s = 和, co = 进位
);
    xor (s, a, b);      // s = a ⊕ b
    and (co, a, b);     // co = a · b
endmodule
```

**第2层——全加器（调用半加器）**：

```verilog
module full_adder(
    input  a, b, ci,    // ci = 低位进位
    output s, co        // co = 向高位进位
);
    wire s1, c1, c2;

    // 实例化两个半加器 + 一个或门
    half_adder u1 (a,    b,    s1, c1);
    half_adder u2 (s1,   ci,   s,  c2);
    or         u3 (co,   c1,   c2);
endmodule
```

**第3层——4位加法器（调用全加器）**：

```verilog
module adder4(
    input  [3:0] A, B,
    input        ci,
    output [3:0] S,
    output       co
);
    wire c1, c2, c3;  // 内部进位

    full_adder u0 (A[0], B[0], ci,    S[0], c1);
    full_adder u1 (A[1], B[1], c1,    S[1], c2);
    full_adder u2 (A[2], B[2], c2,    S[2], c3);
    full_adder u3 (A[3], B[3], c3,    S[3], co);
endmodule
```

> **层级描述特点**：顶层不写逻辑实现，只做"搭积木"——实例化子模块、连线。考试中可能给一个子模块代码，让你补全顶层模块的实例化。

### 2.3 数据流描述快速回顾（半期已考）

```verilog
// 2选1 MUX
assign Y = S ? D1 : D0;

// 全加器
assign S  = A ^ B ^ Ci;
assign Co = (A & B) | (A ^ B) & Ci;

// 3线-8线译码器
assign Y = ~(1 << A);   // 或 for循环
```

---

## 三、第5章 · 锁存器与触发器HDL ★★★★

### 3.1 always 敏感信号表写法 ⭐

老师特别强调：**使用逗号分隔的 2001 版语法**。

```verilog
// ✅ 推荐（2001版，逗号分隔）
always @(a, b, c) begin
    Y = a & b & c;
end

// ✅ 更推荐：@(*) 自动包含所有输入信号
always @(*) begin
    Y = a & b & c;
end

// ❌ 不推荐（1995版，or分隔——已过时）
always @(a or b or c) begin
    Y = a & b & c;
end
```

> 考试建议统一用 `@(*)`，最简洁安全。

### 3.2 同步复位 vs 异步复位 ⭐⭐

**同步复位**（复位信号不在敏感列表中，只在时钟沿检查）：

```verilog
// 同步复位：敏感列表只有 posedge clk
always @(posedge clk) begin
    if (rst)    Q <= 1'b0;   // rst=1 时清零
    else        Q <= D;
end
```

**异步复位**（复位信号在敏感列表中，随时响应）：

```verilog
// 异步复位：敏感列表包含 posedge clk 和 negedge rst_n
always @(posedge clk, negedge rst_n) begin
    if (!rst_n) Q <= 1'b0;   // rst_n=0 立即清零（不等待时钟）
    else        Q <= D;
end
```

对比表：

| 类型 | 敏感列表 | 复位何时生效 | 代码特征 |
|:----|:---------|:------------:|:---------|
| **同步复位** | `posedge clk` | 时钟沿 + rst有效 | if(rst) 在 always 内部 |
| **异步复位** | `posedge clk, negedge rst_n` | **随时**（不依赖时钟） | rst_n 在敏感列表中 |

### 3.3 阻塞赋值 vs 非阻塞赋值 —— 电路结构差异 ⭐⭐⭐

**铁律**：

| 场景 | 赋值 | 综合结果 |
|:----|:----:|:--------|
| 组合逻辑 `always @(*)` | **阻塞 `=`** | 组合门电路 |
| 时序逻辑 `always @(posedge clk)` | **非阻塞 `<=`** | 触发器 |

**经典对比题**——移位寄存器的两种写法：

```verilog
// ❌ 错误：时序逻辑用阻塞赋值（综合出错误电路）
always @(posedge clk) begin
    Q1 = D;      // 立即更新
    Q2 = Q1;     // Q1已经变成D，所以Q2也变成D
end
// 结果：Q1和Q2同时变成D（本该隔一个时钟传递！）

// ✅ 正确：时序逻辑用非阻塞赋值
always @(posedge clk) begin
    Q1 <= D;     // 记录"Q1要变成D"
    Q2 <= Q1;    // 记录"Q2要变成当前Q1"
end
// 结果：Q1←D, Q2←旧Q1（真正实现移位）
```

### 3.4 完整D触发器模板

```verilog
module dff(
    input        clk, rst_n,   // 时钟、异步复位（低有效）
    input        D,
    output reg   Q
);
    always @(posedge clk, negedge rst_n) begin
        if (!rst_n) Q <= 1'b0;
        else        Q <= D;
    end
endmodule
```

> 第5.6节中**锁存器例子老师说可略过**，重点掌握触发器的同步/异步复位写法。

---

## 四、第6章 · 时序逻辑HDL ★★★★★

### 4.1 计数器 ⭐⭐⭐

**同步二进制加计数器**（使能控制）：

```verilog
module counter_sync(
    input        clk, rst_n,
    input        ce,           // 计数使能
    output reg [3:0] cnt
);
    always @(posedge clk, negedge rst_n) begin
        if (!rst_n)
            cnt <= 4'b0000;
        else if (ce)
            cnt <= cnt + 1;   // 使能时加1
        // else: 保持
    end
endmodule
```

**带进位输出的计数器**（配合74161理解）：

```verilog
module counter_carry(
    input        clk, rst_n, ce,
    output reg [3:0] cnt,
    output           rco        // 进位输出（计满1111时=1）
);
    always @(posedge clk, negedge rst_n) begin
        if (!rst_n)
            cnt <= 4'b0000;
        else if (ce)
            cnt <= cnt + 1;
    end

    assign rco = ce & (cnt == 4'b1111);
endmodule
```

### 4.2 状态机与序列检测器 ⭐⭐⭐

老师强调**状态机、序列检测器**是第6章代码重点。这是典型的**多个always块的行为描述**。

**Mealy型 序列检测器**（检测 "101"）：

```verilog
module seq_detector(
    input        clk, rst_n,
    input        din,          // 串行输入
    output reg   found         // 检测到101时输出1
);
    // 状态编码
    localparam IDLE = 2'b00,
               S1   = 2'b01,
               S2   = 2'b10;

    reg [1:0] state, next;

    // ① 时序逻辑：状态更新（敏感列表有时钟）
    always @(posedge clk, negedge rst_n) begin
        if (!rst_n)     state <= IDLE;
        else            state <= next;
    end

    // ② 组合逻辑：次态和输出（敏感列表用 @(*)）
    always @(*) begin
        next  = state;     // 默认保持
        found = 1'b0;      // 默认输出0
        case (state)
            IDLE: begin
                if (din == 1) next = S1;
                else          next = IDLE;
            end
            S1: begin
                if (din == 0) next = S2;
                else          next = S1;   // 重叠情况
            end
            S2: begin
                if (din == 1) begin
                    next  = IDLE;          // 检测成功，回到初始
                    found = 1'b1;          // Mealy：输出随输入变
                end
                else
                    next = IDLE;
            end
        endcase
    end
endmodule
```

> **关键点**：两个 always 块——① **时序 always**（`<=` 非阻塞）更新状态；② **组合 always**（`=` 阻塞）算次态和输出。这就是"多个always的行为描述方法"。

### 4.3 状态机的简化模板（Moore型）

```verilog
module moore_fsm(
    input        clk, rst_n,
    input        din,
    output reg   dout
);
    localparam [1:0] A = 2'b00, B = 2'b01, C = 2'b10;
    reg [1:0] state, next;

    // 状态寄存器
    always @(posedge clk, negedge rst_n)
        if (!rst_n) state <= A;
        else        state <= next;

    // 次态逻辑
    always @(*) begin
        next = state;
        case (state)
            A: if (din) next = B;
            B: if (!din) next = C;
            C: next = A;
        endcase
    end

    // 输出逻辑（Moore型：仅与现态有关）
    always @(*) begin
        case (state)
            C:    dout = 1'b1;
            default: dout = 1'b0;
        endcase
    end
endmodule
```

> Moore型用 **三个 always 块**（状态+次态+输出）更清晰，老师说的"多个always行为描述"就是指这种风格。

### 4.4 移位寄存器快速复习

```verilog
// 8位右移移位寄存器
module shift_reg(
    input        clk, rst_n,
    input        din,          // 串行输入
    output reg [7:0] q
);
    always @(posedge clk, negedge rst_n) begin
        if (!rst_n)
            q <= 8'b00000000;
        else begin
            q[7:1] <= q[6:0];   // 高位 = 低位的前值
            q[0]   <= din;      // 最低位 = 新输入
        end
    end
endmodule
```

---

## 五、考试易错点总结

### 5.1 语法易错

| 错误 | 正确 |
|:----|:-----|
| `always @(a or b or c)`（1995语法） | `always @(a, b, c)` 或 `always @(*)` |
| always 块内赋值用 `wire` | always 块内用 **`reg`** |
| 时序逻辑用 `=` | 时序逻辑用 **`<=`** |
| case 缺 `default` | 补上 `default:` 避免锁存器 |

### 5.2 硬件理解易错

| 描述 | 综合结果 | 说明 |
|:----|:--------|:------|
| `always @(*) if(a) Y=1;` | **锁存器** ❌ | 缺 else，保持原值 |
| `always @(*) if(a) Y=1; else Y=0;` | 组合逻辑 ✅ | if-else 完整 |
| `always @(*) case(S) ... endcase` | 组合逻辑 ✅ | case 分支完整 |
| `always @(*) case(S) ... endcase // 缺default` | **锁存器** ❌ | 少分支=保持 |

### 5.3 2001版语法规范（老师说用这个！）

```verilog
// ✅ 敏感列表用逗号
always @(a, b, c) begin ... end

// ✅ 端口声明用 ANSI 风格（input/output 写在括号内）
module mux (
    input  [1:0] S,
    input  [3:0] D,
    output reg   Y
);
```

---

## 六、考前必背代码模板

| 电路 | 模板骨架 |
|:----|:---------|
| **MUX** | `always @(*) case(S) ... endcase` |
| **全加器层级** | `half_adder → full_adder → adder4`（模块实例化） |
| **D触发器** | `always @(posedge clk, negedge rst_n) if(!rst_n) Q<=0; else Q<=D;` |
| **计数器** | `always @(posedge clk, negedge rst_n) if(!rst_n) cnt<=0; else if(ce) cnt<=cnt+1;` |
| **序列检测器** | 两个 always：① `posedge clk` 非阻塞更新状态；② `@(*)` 阻塞算次态+输出 |
| **移位寄存器** | `always @(posedge clk) {q, din} <= {q[6:0], din};` |

---

## 七、大题常见题型

### 题型1：补全代码（层级描述）

给出半加器模块，要求补全全加器或4位加法器的实例化部分 → 练习上面的 2.2 节

### 题型2：写行为描述

给一个功能描述（如"检测101序列"或"模12计数器"），要求写出完整 Verilog 模块 → 练习上面的 4.1/4.2 节

### 题型3：指出错误/分析电路

给一段代码，要求指出阻塞/非阻塞错误、敏感列表问题、是否综合出锁存器 → 练习上面的 5.1/5.2 节

### 题型4：嵌入大题的 HDL 子问题

在时序电路分析大题中，要求用 Verilog 描述该电路的功能 → 需掌握 计数器 + D触发器 的基本模板
