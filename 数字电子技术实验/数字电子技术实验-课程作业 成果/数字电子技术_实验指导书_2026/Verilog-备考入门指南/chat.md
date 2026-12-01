# Verilog 备考入门指南

**Date**: June 10, 2026 at 01:15 PM
**Turns**: 12
**Source**: [Gemini Chat](https://gemini.google.com/app/6b638090d7a7d88c)

---

## Turn 1

### 👤 User

接下来我将问你verlilog编程语言相关内容，我将备考，还没怎么学，请你清楚明白浅显易懂的回答我的问题

### 🤖 Assistant

没问题！Verilog 其实就像是用代码来“搭积木”或者“画电路图”。虽然它是编程语言，但它和我们平时见到的 C 语言、Python 最大的不同在于：**C 语言是让计算机“一步一步执行命令”，而 Verilog 是在描述“电路长成什么样”。**
为了让你零基础备考也能轻松搞定，我们在接下来的问答中会遵循这几个原则：

- **多用类比**：把复杂的电路概念比作生活中的常见事物。
- **看图说话**：避开枯燥的理论，直接从最直观的逻辑门和信号流入手。
- **抓核心考点**：期末考试或基础考试考什么，我们就重点讲什么，绝不堆砌无用概念。

### 💡 备考前先打个底（核心心法）
在 Verilog 的世界里，有两条最基础的铁律，牢记它们，你后面的学习就不会懵：

1. **“同时发生”是常态**
平时写的代码是第 1 行执行完才执行第 2 行。但 Verilog 描述的是电路，通电以后，所有的芯片和导线都是**同时在工作**的。
2. **线（Wire）与 寄存器（Reg）**
电路里最基础的就是**导线**和**储能元件**。在 Verilog 里：
  - `wire`：就是普通的**导线**，不存数据，只是把信号从 A 传到 B。
  - `reg`：就像一个**小抽屉（寄存器）**，可以把数据存进去，不改变它的话，它就一直保持原样。
现在，请抛出你的第一个问题吧！你想从最基础的**组合逻辑（加法器、选择器）开始，还是直接看一个Verilog 的代码模版**长什么样？随时告诉我！

## Turn 2

### 👤 User

这是我的一个实验代码
// =================================================================
// 顶层模块：按键防抖控制计数器（标准 6 引脚闭环版）
// 功能描述：
// 将按键防抖模块 (lab_7_1) 与 0-10 循环计数器 (lab_7_2)
// 组合成一个完整的按键计数系统。每次按键按下产生一个消抖脉冲，
// 驱动计数器在 0~10 之间循环计数。
// 输入：
// clk - 1000Hz 低频系统时钟
// rst_n - 异步复位 (低电平有效)
// key_in - 按键输入
// 输出：
// key_state - 按键状态 (1=松开, 0=按下)
// key_flag - 消抖后的有效脉冲
// Q[3:0] - 0-10 循环计数输出
// =================================================================
module lab_7(
input clk, // 1000Hz 低频系统时钟
input rst_n, // 异步复位
input key_in, // 按键输入
output key_state, // 按键状态
output key_flag, // 消抖脉冲
output [3:0] Q // 0-10 计数输出
);
wire w_key_flag;
assign key_flag = w_key_flag;
// 1. 核心消抖模块
lab_7_1 u_lab_7_1(
.clk (clk),
.rst_n (rst_n),
.key_in (key_in),
.key_state (key_state),
.key_flag (w_key_flag)
);
// 2. 精简版 0-10 计数模块
lab_7_2 u_lab_7_2(
.clk (w_key_flag), // 门控时钟
.clr (rst_n),
.en (rst_n), // 保护仿真初始态
.Q (Q) // 完美对接
);
endmodule
// =================================================================
// 子模块 1：消抖
// =================================================================
module lab_7_1(
input clk, rst_n, key_in,
output reg key_state, key_flag
);
parameter S1 = 2'b00, S2 = 2'b01, S3 = 2'b10, S4 = 2'b11;
reg [1:0] state; reg [4:0] cnt; reg cnt_full;
always @(posedge clk or negedge rst_n) begin
if (!rst_n) cnt <= 0;
else if (state == S2 || state == S4) cnt <= cnt + 1'b1;
else cnt <= 0;
end
always @(posedge clk or negedge rst_n) begin
if (!rst_n) cnt_full <= 1'b0;
else if (cnt == 5'd30) cnt_full <= 1'b1;
else cnt_full <= 1'b0;
end
reg key_tmp0, key_tmp1;
always @(posedge clk or negedge rst_n) begin
if (!rst_n) begin key_tmp0 <= 1'b1; key_tmp1 <= 1'b1; end
else begin key_tmp0 <= key_in; key_tmp1 <= key_tmp0; end
end
wire nedge = (!key_tmp0) & key_tmp1;
wire pedge = key_tmp0 & (!key_tmp1);
always @(posedge clk or negedge rst_n) begin
if (!rst_n) begin state <= S1; key_state <= 1'b1; key_flag <= 1'b0; end
else begin
case(state)
S1: begin key_flag <= 1'b0; key_state <= 1'b1; if (nedge) state <= S2; end
S2: begin
if (cnt_full) begin state <= S3; key_flag <= 1'b1; key_state <= 1'b0; end
else if (pedge) state <= S1;
end
S3: begin key_flag <= 1'b0; if (pedge) state <= S4; end
S4: begin
if (cnt_full) begin state <= S1; key_state <= 1'b1; end
else if (nedge) state <= S3;
end
default: state <= S1;
endcase
end
end
endmodule
// =================================================================
// 子模块 2：0-10 计数器
// =================================================================
module lab_7_2 (
input clk, clr, en,
output reg [3:0] Q
);
always @(posedge clk or negedge clr) begin
if (~clr) Q <= 4'd0;
else if (en) begin
if (Q >= 4'd10) Q <= 4'd0;
else Q <= Q + 4'd1;
end
end
endmodule
它的仿真代码是这个：
`timescale 1ns / 1ns
// ============================================================================
// 测试模块：按键防抖计数器系统仿真测试
// 功能描述：
// 测试 lab_7 顶层模块的完整功能：
// - 模拟按键的前沿抖动（按下时的毛刺）
// - 测试第一次稳定按下，观察消抖后的脉冲和计数
// - 模拟按键的后沿抖动（松开时的毛刺）
// - 测试第二次稳定按下
// 时间刻度：1ns 单位, 1ns 精度
// 时钟周期：1ms (1000Hz) — 使用 #500000 延时实现
// ============================================================================
module tb_lab_7;
// 1. 严格定义激励源类型（输入为 reg，输出为 wire）
reg clk;
reg rst_n;
reg key_in;
wire key_state;
wire key_flag;
wire [3:0] Q;
// 2. 实例化顶层（严格 6 个引脚对齐，绝不多连、误连）
lab_7 uut (
.clk (clk),
.rst_n (rst_n),
.key_in (key_in),
.key_state (key_state),
.key_flag (key_flag),
.Q (Q)
);
// 3. 产生主时钟
initial clk = 1'b0;
always #500000 clk = ~clk;
// 4. 测试流程
initial begin
rst_n = 1'b0;
key_in = 1'b1;
#2000000 rst_n = 1'b1; // 释放复位
// 模拟前沿抖动
#1000000 key_in = 1'b0; #2000000 key_in = 1'b1;
#1000000 key_in = 1'b0; #3000000 key_in = 1'b1;
// 第一次稳定按下
#2000000 key_in = 1'b0;
#50000000;
// 模拟后沿抖动
#1000000 key_in = 1'b1; #2000000 key_in = 1'b0;
#1000000 key_in = 1'b1; #1000000 key_in = 1'b0;
// 彻底松开
#2000000 key_in = 1'b1;
#40000000;
// 第二次稳定按下
#1000000 key_in = 1'b0;
#40000000;
#1000000 key_in = 1'b1;
#40000000;
$stop;
end
endmodule

### 🤖 Assistant

太棒了，你直接拿出了一个非常经典的**状态机（FSM）+ 层次化设计**的实验代码！这个实验的含金量很高，涵盖了 Verilog 备考中**必考**的几个核心大题：模块例化、边沿检测、状态机设计。
别被这两大段长长的代码吓到了。我们用“拼积木”的视角，把这段代码拆成大白话，让你一眼就能看懂它在干什么。

## 🧩 核心框架：这个电路长什么样？
这个实验的名字叫“按键防抖控制计数器”。为什么要防抖？因为现实中的机械按键在按下时会产生电平毛刺（抖动），如果不处理，按一下可能芯片会以为你按了十次。
你的代码用了**三层积木**把这个系统搭了起来：

```
[ 顶层模块：lab_7 ]
       │
       ├─► [ 子模块 1 (lab_7_1)：消抖模块 ]
       │     └─ 作用：过滤按键毛刺，只在确认按下时，吐出一个干净的脉冲信号 (w_key_flag)
       │
       └─► [ 子模块 2 (lab_7_2)：计数模块 ]
             └─ 作用：把消抖后的脉冲当成“时钟”，来一个脉冲，数字就加 1 (0 -> 1 -> 2 ... -> 10)

```

## 🔍 核心考点白话解析
考试如果考这段代码，百分之百会考以下这三个核心语法和设计：

### 1. 模块例化（把子积木拼进大积木）
看顶层模块里的这一段：

```verilog
lab_7_1 u_lab_7_1(
    .clk       (clk),
    .key_in    (key_in),
    .key_flag  (w_key_flag) // 连线
);

```

- **点号后面名字 .clk**：是子模块身上自带的“引脚接口”。
- **括号里的名字 (clk)**：是顶层模块手里的“导线”。
- **大白话**：这就像插接线，把顶层模块的 `clk` 线，插到子模块的 `.clk` 插孔里。

### 2. 边沿检测（抓取按键按下的瞬间）
在子模块 1 里面，有这么两行：

```verilog
wire nedge = (!key_tmp0) & key_tmp1; // 下降沿（按键按下）
wire pedge = key_tmp0 & (!key_tmp1); // 上升沿（按键松开）

```

- **原理**：`key_tmp0` 是现在的按键状态，`key_tmp1` 是前一时刻的状态。
- **大白话**：如果前一时刻是高电平（1，没按下），现在变成了低电平（0，按下了），说明按键被按下去了！这就是**下降沿（nedge）**。考试常考这个表达式。

### 3. 有限状态机（FSM）
消抖模块用了一个 4 状态的状态机，你可以把它想象成一个**关卡小游戏**：

- **S1 (空闲)**：坐等按键按下。一旦发现有下降沿（`nedge`），说明可能有人按键了，进入 S2。
- **S2 (按下消抖)**：开始数数（计数器启动）。如果数到了 30 个时钟周期（`cnt_full`），说明这不是毛刺，是真按下了！于是放行，吐出有效脉冲（`key_flag <= 1'b1`），进入 S3。如果还没数完按键就松开了（`pedge`），说明是毛刺，滚回 S1。
- **S3 (稳定按下)**：按键正被死死按着呢，呆着不动。直到发现按键松开了（`pedge`），进入 S4。
- **S4 (松开消抖)**：再次数数 30 下。数完确定松开了，回到 S1，等待下一次。

## 🧪 仿真代码（Testbench）又在干嘛？
写完电路代码后，我们在电脑上要虚拟一个“通电测试平台”来检测电路对不对，这就是 `tb_lab_7`。

- `initial clk = 1'b0; always #500000 clk = ~clk;`**大白话**：人为制造一个心跳时钟，每隔 500,000 个时间单位变换一次高低电平。
- `key_in = 1'b0; #2000000 key_in = 1'b1;`**大白话**：在代码里假装有一根手指。先让按键等于 0 保持一段时间，再变成 1 保持一段时间。中间那些密密麻麻的改变，就是在**故意模拟按键的毛刺抖动**，看我们的消抖模块能不能经受住考验，不产生误计数。

### 💬 备考小思考
你看，子模块 2 的计数器，它的时钟输入端接的是 `w_key_flag`（消抖脉冲）：

```verilog
.clk (w_key_flag), // 门控时钟

```
**考试避坑点**：在实际工程中，把一个普通的信号线当成“时钟（clk）”传给另一个模块，被称为**门控时钟**。在基础考试中这样写很直观（来一个脉冲计一次数），但在高级职场芯片设计中一般不推荐，更推荐用统一的主时钟。如果老师上课强调过“时钟不能乱用”，你可以留意一下这里。
对于这段代码的某个特定语句（比如 `always @` 或者 `case(state)`），你有哪些看不懂细节吗？随时考我！

## Turn 3

### 👤 User

状态机的核心代码一行一行给我讲

### 🤖 Assistant

没问题，我们直接把这段状态机的核心代码拉出来。这段代码用的是经典的 **always @ 块**加 **case(state)** 的结构。
我们一行一行拆开，剥到最本质的电路逻辑：

```verilog
always @(posedge clk or negedge rst_n) begin

```

- **第 1 行**：这是时钟和复位的“发动机”。
  - `posedge clk`：只要时钟信号往上升（从 0 变 1 的瞬间）。
  - `negedge rst_n`：或者复位引脚往下降（从 1 变 0 的瞬间）。
  - **大白话**：只要这两个瞬间有一个发生，下面 `begin` 里面的代码就会**立刻触发并执行一次**。

```verilog
    if (!rst_n) begin state <= S1; key_state <= 1'b1; key_flag <= 1'b0; end 

```

- **第 2 行**：**异步复位（初始化）**。
  - `if (!rst_n)`：如果复位键按下了（`rst_n` 变成了 0，`!` 取反后变成真）。
  - `state <= S1;`：让状态强行回到最初的关卡 `S1`（空闲状态）。
  - `key_state <= 1'b1;`：按键状态初始化为 1（没按下）。
  - `key_flag <= 1'b0;`：消抖脉冲初始化为 0（没有产生点击脉冲）。

```verilog
    else begin
        case(state)

```

- **第 3、4 行**：如果没有复位，就正常开始工作，根据现在的状态（`state`）来做选择题（`case`）。

### 🚪 第一关：S1 状态（空闲状态，等按键）

```verilog
            S1: begin key_flag <= 1'b0; key_state <= 1'b1; if (nedge) state <= S2; end

```

- **拆解**：
  - `key_flag <= 1'b0;`：此时没人按键，所以没有输出脉冲。
  - `key_state <= 1'b1;`：明确告诉外面，现在的按键还是松开的（1）。
  - `if (nedge) state <= S2;`：`nedge` 是我们之前算出来的**按键下降沿**（有人按下了）。如果抓到了这个瞬间，立马把状态切到下一关 `S2`。

### 🛡️ 第二关：S2 状态（按下消抖，数数防毛刺）

```verilog
            S2: begin
                if (cnt_full) begin state <= S3; key_flag <= 1'b1; key_state <= 1'b0; end
                else if (pedge) state <= S1;
            end

```

- **拆解**：这里是应对抖动的关键（注意：在这个状态下，另一个 `always` 块里的计数器 `cnt` 已经开始自动加 1 了）。
  - `if (cnt_full)`：如果计数器数满了（数到了 30 下）。说明这波按键信号很稳定，不是毛刺！
    - `state <= S3;`：成功过关，进入真正的按下状态 `S3`。
    - `key_flag <= 1'b1;`：重点！向外界吐出一个高电平脉冲，告诉计数器模块“可以加 1 了”。
    - `key_state <= 1'b0;`：更新状态，此时按键正式被确认为“按下（0）”。
  - `else if (pedge)`：如果还没数满 30 下，突然来了一个上升沿（`pedge`，按键松开了）。说明刚才的信号是个无触点的**电平毛刺**。
    - `state <= S1;`：被骗了！立刻滚回第一关 `S1` 重新等待。

### 🔒 第三关：S3 状态（稳定按下状态，等松开）

```verilog
            S3: begin key_flag <= 1'b0; if (pedge) state <= S4; end

```

- **拆解**：
  - `key_flag <= 1'b0;`：脉冲任务已经完成，立刻拉低（这就形成了一个只持续一个周期的干净窄脉冲）。
  - `if (pedge)`：手一直按着，电路就在这死等。直到手松开了，抓到了上升沿（`pedge`），说明可能要松开了，进入最后一关 `S4`。

### 🛡️ 第四关：S4 状态（松开消抖，数数防手抖）

```verilog
            S4: begin
                if (cnt_full) begin state <= S1; key_state <= 1'b1; end
                else if (nedge) state <= S3;
            end

```

- **拆解**：手松开的一瞬间也会有弹跳毛刺，所以还要防一次抖。
  - `if (cnt_full)`：如果又稳定数满了 30 下，说明手真的彻底抬起来了。
    - `state <= S1;`：大功告成，回到 `S1` 开启下一次循环。
    - `key_state <= 1'b1;`：按键状态改回“松开（1）”。
  - `else if (nedge)`：如果没数满，又来个下降沿（`nedge`），说明手还在抖呢，没真松开。
    - `state <= S3;`：退回 `S3` 稳定按下状态，继续等。

### 🧱 兜底保险：Default

```verilog
            default: state <= S1;

```

- **第最后两行**：
  - `default: state <= S1;`：这是考试写状态机**必写**的。万一电路受到宇宙射线干扰，跑到了未知的神秘状态，只要遇到这个，就会强制复位回 `S1`，防止芯片死机。

### 📝 考试必记的核心小细节：`<=`
你会发现里面所有的赋值都写成 `<=`（比如 `state <= S2`），而不是平常的 `=`。

- **考点**：这叫**时序逻辑的时钟同步（非阻塞赋值）**。
- **大白话**：它代表“电路连线”。在 `always @(posedge clk)` 里面，所有带 `<=` 的赋值，都是在时钟敲响的**同一个瞬间，大家一起同时发生改变的**。不能写成普通的 `=`。

## Turn 4

### 👤 User

*[This turn includes uploaded images]*

![Uploaded image preview](assets/img-001.jpg)

如何做

### 🤖 Assistant

这是一道非常典型且含金量极高的 Verilog 期末/实验考试题。它不仅考查你**如何把一个“状态转移图”变成 Verilog 代码**，还考查了如何在 **Quartus** 和 **ModelSim** 里进行开发和仿真。
别慌，我们把它拆成三个部分，一步一步像剥洋葱一样把它搞定！

## 📌 第一部分：读懂状态转移图（搞清题目要求）
题目给了一个环状的状态转移图。椭圆里面的格式是 `Q3Q2Q1Q0 / OUT`。

- `Q3Q2Q1Q0`：代表**当前的状态编码**（一个 4 位的二进制数）。
- `OUT`：代表在这个状态下，**输出的信号是 1 还是 0**。
我们顺着箭头，把这个状态机的“关卡路线图”列出来：

1. `0001` (OUT=1) $\rightarrow$
2. `0100` (OUT=1) $\rightarrow$
3. `1100` (OUT=0) $\rightarrow$
4. `0110` (OUT=0) $\rightarrow$
5. `1010` (OUT=0) $\rightarrow$
6. `0110` (OUT=1) $\rightarrow$
7. `0100` (OUT=0) $\rightarrow$ 再回到开头的 `0001`，死循环。
⚠️ 考试避坑眼尖点：注意看，图里有两个 0100 和两个 0110！它们的 OUT 输出是不一样的。如果我们直接用 Q 当状态，状态机会“失忆”（分不清是第几个 0100）。 为了不挂科、拿满分，最稳妥、最标准的方法是：自己定义 7 个独立的状态（比如 S0 ~ S6），然后让 Q 和 OUT 随状态改变而改变。这就是标准的独热码或顺序编码状态机！
## 💻 第二部分：手写 Verilog 代码（10分全拿）
在试卷上，我们要写出一个结构清晰的**时序逻辑状态机**。这里采用最符合考试高分标准的“两段式状态机”：

```verilog
module sequence_fsm(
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

```

## 🛠️ 第三部分：开发流程与工具使用指南（20分）
这部分是上机实验和答题的核心步骤：

### 1. Quartus 编译与生成状态转移图（5分）

- **输入源文件**：在 Quartus 中新建一个 Verilog HDL 文件，把上面的代码粘进去，保存为 `sequence_fsm.v`（文件名必须和 module 名一致）。
- **全综合（Compile）**：点击工具栏的绿色正三角形（Start Compilation），等待进度条走到 100%。如果没有报错，说明语法完全正确。
- **生成状态转移图（考试必考操作）**：
综合完成后，点击顶部菜单栏：`Tools`$\rightarrow$`Netlist Viewers`$\rightarrow$**State Machine Viewer**。
此时，Quartus 会自动弹出一个可视化的状态气泡图，长得就和题目上画的一模一样，这就拿到了这 5 分！

### 2. ModelSim 仿真测试代码（Testbench）（5分）
题目要求把测试代码写在试卷上。我们需要人工制造时钟（clk）和复位（rst_n）信号，让状态机跑起来：

```verilog
`timescale 1ns / 1ns // 定义时间单位

module tb_sequence_fsm;

    // 输入定义为 reg，输出定义为 wire
    reg clk;
    reg rst_n;
    wire [3:0] Q;
    wire OUT;

    // 例化被测模块
    sequence_fsm uut (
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

        #500;           // 让它自主运行 500ns，观察状态循环
        $stop;          // 停止仿真
    end

endmodule

```

### 3. 波形验证（5分）
在 ModelSim 中运行这个 Testbench 后，在 Wave 窗口观察：

- 当 `rst_n` 为低电平时，`Q` 是否稳定在 `0001`，`OUT` 是否为 `1`。
- 当 `rst_n` 变高后，随着 `clk` 的每一个上升沿（从 0 变 1），`Q` 的值是否按照 `0001 -> 0100 -> 1100 -> 0110 -> 1010 -> 0110 -> 0100` 的顺序循环变化。
- 检查 `OUT` 是否在对应的状态发生了正确的跳变。如果波形完全吻合，说明电路完全符合题目设计要求！

## Turn 5

### 👤 User

*[This turn includes uploaded images]*

![Uploaded image preview](assets/img-002.jpg)

### 🤖 Assistant

这道题是一道非常经典的**时序逻辑分频器设计题**。
它要求你把一个高频的输入时钟（25MHz）降低到两个低频时钟（A: 1500Hz, B: 3000Hz），并且满足特定的占空比和相位关系。
别被大段的文字吓到，我们用“算术题”的思路，分步把代码和开发流程搞定！

## 📌 第一部分：核心数学计算（分频系数怎么算？）
我们要做的第一步，就是算出电路需要“数多少下”才能把频率降下来。

### 1. 信号 A 的分频计算

- **已知条件**：输入时钟 $CP = 25\text{ MHz} = 25,000,000\text{ Hz}$。目标输出 $A = 1500\text{ Hz}$，占空比 **50%**。
- **总分频系数**：$N_A = \frac{25,000,000}{1500} \approx 16666.67$⚠️ **考试修正点**：分频系数必须是整数。这里分不尽，通常取最接近的偶数 **16666**。此时实际频率大约是 $1500.06\text{ Hz}$，完全符合工程误差允许范围。
- **50%占空比如何实现**：既然总共要数 16666 下，那就在前一半（8333 下）让 A 为高电平（1），后一半（8333 下）让 A 为低电平（0）。

### 2. 信号 B 的计算（看图说话）
看题目中间给出的波形图：

- 在 B 的一个周期内，A 正好跳变了 5 次。B 的频率是 $300\text{ Hz}$（刚好是 A 的 $\frac{1}{5}$）。
- **仔细观察相位关系**：当 B 变成高电平（上升沿）时，**正好对应 A 的某一个下降沿**。
- **最聪明的做法**：我们不需要再去算 25MHz 到 300Hz 的巨大分频，直接**让 B 去数 A 的个数**！
  - A 翻转 5 次（即 5 个周期），B 翻转 1 次。
  - 也就是说，我们可以用 A 作为“触发信号”或者直接用一个大计数器统一控制。

## 💻 第二部分：手写 Verilog 代码（10分）
在试卷上，为了写出稳定、没有毛刺的 50% 占空比双路分频器，我们使用一个统一的 25MHz 计数器来搞定：

- **总计数周期（B的周期）**：$16666 \times 5 = 83330$ 下。
- **A 的翻转点**：每 8333 下翻转一次。
- **B 的翻转点**：看图可知，B 保持低电平的时间是 A 的 3 个周期（$16666 \times 3 = 49998$ 下），保持高电平的时间是 A 的 2 个周期（$16666 \times 2 = 33332$ 下）。
代码如下（写在试卷上可拿满分）：

```verilog
module clock_divider(
    input CP,          // 25MHz 输入时钟
    input CLR,         // 异步清零，低电平有效
    output reg A,      // 1500Hz 输出
    output reg B       // 300Hz 输出
);

    // 83330 需要 17 位宽的计数器 (2^17 = 131072)
    reg [16:0] cnt;

    // 统一计数器
    always @(posedge CP or negedge CLR) begin
        if (!CLR) begin
            cnt <= 17'd0;
        end
        else begin
            if (cnt >= 17'd83329) // 数到 83330 下清零 (0 到 83329)
                cnt <= 17'd0;
            else
                cnt <= cnt + 17'd1;
        end
    end

    // 产生信号 A (每 16666 下为一个周期，前 8333 下为高)
    always @(posedge CP or negedge CLR) begin
        if (!CLR) begin
            A <= 1'b0;
        end
        else begin
            // 利用取模运算或者周期规律
            if ((cnt % 16666) < 8333)
                A <= 1'b1;
            else
                A <= 1'b0;
        end
    end

    // 产生信号 B (前 3 个 A 周期为低电平，后 2 个 A 周期为高电平)
    // 临界点：16666 * 3 = 49998
    always @(posedge CP or negedge CLR) begin
        if (!CLR) begin
            B <= 1'b0;
        end
        else begin
            if (cnt < 17'd49998)
                B <= 1'b0;
            else
                B <= 1'b1;
        end
    end

endmodule

```

## 🛠️ 第三部分：开发流程与测试（20分）

### 1. Quartus 编译流程（5分）

1. 在 Quartus 中新建项目，建立名为 `clock_divider.v` 的文件并写入代码。
2. 运行 **Start Compilation** 进行全综合。
3. 查看编译报告，确保没有错误。

### 2. ModelSim 测试代码（5分）
试卷上需要写的测试平台（Testbench）：

```verilog
`timescale 1ns / 1ns

module tb_clock_divider;
    reg CP;
    reg CLR;
    wire A;
    wire B;

    // 例化
    clock_divider uut (
        .CP(CP),
        .CLR(CLR),
        .A(A),
        .B(B)
    );

    // 25MHz 时钟周期 = 40ns (20ns 高，20ns 低)
    initial CP = 1'b0;
    always #20 CP = ~CP;

    initial begin
        CLR = 1'b0; // 复位
        #100 CLR = 1'b1; // 释放复位
        
        #4000000; // 延时足够长的时间（大几毫秒）来观察完整的 B 波形
        $stop;
    end
endmodule

```

### 3. 引脚锁定（5分）
综合成功后，点击 `Assignments`$\rightarrow$`Pin Planner`。根据实验箱的说明书，把 `CP` 绑定到板子的 25MHz 晶振引脚，把 `CLR` 绑定到某个拨码开关，`A` 和 `B` 绑定到示波器扩展引脚或 LED 灯上。

## 📊 第四部分：电路测试与绘图（10分）
题目最后要求你在网格图上画出稳定的波形（这对应你在实验箱示波器上观察到的结果）：

- **画图要点**：
  - 在 `CLR` 为高电平时，电路正常工作。
  - 找到网格中的时间轴 $t$，画 `A` 的时候，保持每 1 周期占 2 格（举例）；那么画 `B` 的时候，它的一个周期长度必须是 `A` 的 **5倍**（占 10 格）。
  - 严格对齐对线：**B 的上升沿跳变时，A 必须正好处于下降沿的对齐线上！** (满足题目图示关系)。

## Turn 6

### 👤 User

*[This turn includes uploaded images]*

![Uploaded image preview](assets/img-003.jpg)

### 🤖 Assistant

看到你发上来的第三张新图了（图 1000050146.png）！这道题也是一个状态机设计大题，非常适合用来冲刺备考。我们用之前学过的方法，用最浅显的大白话把这个状态机完全拆解，并把可以拿满分的 Verilog 代码和测试平台直接写出来！

### 📌 第一部分：看图说话，理清“通关路线”
先仔细观察图中的椭圆。里面的格式是 `Q2Q1Q0 / POUT`。

- `Q2Q1Q0`：代表**输出的内部状态编码值**（一个 3 位的二进制数）。
- `POUT`：代表当前状态下的**另一个同步输出信号（0 或 1）**。
- **无多余状态**：意味着图里的每一个椭圆就是全部的关卡。
顺着箭头走，它的路线是：

1. `111` (POUT=1) $\rightarrow$
2. `101` (POUT=0) $\rightarrow$
3. `110` (POUT=0) $\rightarrow$
4. `101` (POUT=1) $\rightarrow$
5. `000` (POUT=0) $\rightarrow$
6. `010` (POUT=1) $\rightarrow$ 再回到最开始的 `111`，形成死循环。
⚠️ 考试眼尖避坑点：和第一道题一样，注意看！图里又出现了两个相同的编码 101！ 第一个 101 时，输出 POUT = 0；第二个 101 时，输出 POUT = 1。 如果我们直接用 Q2Q1Q0 寄存器做状态跳转，电路会混淆，不知道下一步是该跳去 110 还是 000。 最稳妥、绝不扣分的标准解法：我们自己定义 6 个独立的名字（状态 S0 到 S5），让它们按顺序老老实实地循环。这样电路永远不会“失忆”。
### 💻 第二部分：手写 Verilog 设计代码（写在试卷上）
我们采用考试最喜欢的**两段式状态机**结构。一段负责“算下一关去哪”，另一段负责“根据当前在哪个关卡，输出对应的 `Q` 和 `POUT`”。

```verilog
module seq_fsm_three(
    input clk,            // 时钟信号
    input rst_n,          // 异步复位信号，低电平有效
    output reg [2:0] Q,   // 3位状态编码输出
    output reg POUT       // POUT信号输出
);

    // 1. 定义 6 个独立的内部状态
    parameter S0 = 3'd0, S1 = 3'd1, S2 = 3'd2,
              S3 = 3'd3, S4 = 3'd4, S5 = 3'd5;

    reg [2:0] current_state;

    // 2. 第一段：时序逻辑，负责每个时钟上升沿“跳格子”
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            current_state <= S0; // 复位时回到起点 S0
        end
        else begin
            case(current_state)
                S0 : current_state <= S1;
                S1 : current_state <= S2;
                S2 : current_state <= S3;
                S3 : current_state <= S4;
                S4 : current_state <= S5;
                S5 : current_state <= S0; // 回到起点，形成闭环
                default: current_state <= S0;
            endcase
        end
    end

    // 3. 第二段：组合逻辑，负责看当前在哪个格子上，把对应的 Q 和 POUT 吐出来
    always @(*) begin
        case(current_state)
            S0: begin Q = 3'b111; POUT = 1'b1; end
            S1: begin Q = 3'b101; POUT = 1'b0; end // 第一个 101
            S2: begin Q = 3'b110; POUT = 1'b0; end
            S3: begin Q = 3'b101; POUT = 1'b1; end // 第二个 101
            S4: begin Q = 3'b000; POUT = 1'b0; end
            S5: begin Q = 3'b010; POUT = 1'b1; end
            default: begin Q = 3'b111; POUT = 1'b1; end
        endcase
    end

endmodule

```

### 🛠️ 第三部分：ModelSim 仿真测试代码（Testbench）
题目第二部分要求把测试代码（Testbench）写到试卷上，用来在 ModelSim 里验证电路。

```verilog
`timescale 1ns / 1ns  // 时间单位 1ns，精度 1ns

module tb_seq_fsm_three;

    // 激励源定义为 reg，被测模块输出定义为 wire
    reg clk;
    reg rst_n;
    wire [2:0] Q;
    wire POUT;

    // 例化被测模块 (UUT)
    seq_fsm_three uut (
        .clk(clk),
        .rst_n(rst_n),
        .Q(Q),
        .POUT(POUT)
    );

    // 产生一个 50MHz 的主时钟（每 10ns 翻转一次，周期 20ns）
    initial clk = 1'b0;
    always #10 clk = ~clk;

    // 给出复位和运行信号
    initial begin
        rst_n = 1'b0;     // 刚通电先复位
        #30 rst_n = 1'b1; // 30ns 后释放复位，让状态机开始跑

        #400;             // 让状态机自主跑 400ns，观察它循环好几圈
        $stop;            // 仿真结束，暂停
    end

endmodule

```

### 📊 第四部分：电路测试与画图技巧（拿满分关键）
题目最后有一个网格图，要求你画出在实验箱上稳定显示时的 `Q2`、`Q1`、`Q0` 波形。

- **如何画出满分波形**：
  1. **找准刻度对齐线**：在纸上画图时，每一个时钟上升沿（或者你定义的一格时间），状态才会改变。
  2. **拆解 Q 的每一位**：
    - `S0` 状态：$Q = 111$，所以这一段 `Q2=1`, `Q1=1`, `Q0=1`。
    - `S1` 状态：$Q = 101$，所以这一段 `Q2=1`, `Q1=0`, `Q0=1`。
    - `S2` 状态：$Q = 110$，所以这一段 `Q2=1`, `Q1=1`, `Q0=0`。
    - `S3` 状态：$Q = 101$，所以这一段 `Q2=1`, `Q1=0`, `Q0=1`。
    - `S4` 状态：$Q = 000$，所以这一段 `Q2=0`, `Q1=0`, `Q0=0`。
    - `S5` 状态：$Q = 010$，所以这一段 `Q2=0`, `Q1=1`, `Q0=0`。
  3. **横向连成线**：把每一状态下的 `Q2`（最高位）单拉出来，随着时间画连续的高低电平；以此类推，分别画出 `Q1` 和 `Q0`。确保在状态切换的垂直虚线上，三个信号**同时对齐跳变**即可。

## Turn 7

### 👤 User

*[This turn includes uploaded images]*

![Uploaded image preview](assets/img-004.jpg)

### 🤖 Assistant

收到你的第四张图了！这道题可以说是前几道题的“终极结合体”——它把**按键控制**和**动态可变分频器**结合在了一起。
题目要求我们设计一个脉冲发生器 `P_out`。

1. 初始频率为 **1kHz**。
2. 每次按下按键 `Key1`，频率增加 1kHz（1kHz $\rightarrow$ 2kHz $\rightarrow$ 3kHz $\rightarrow$ 4kHz）。
3. 当频率已经是 4kHz 时，再按一次 `Key1`，频率回到 **1kHz** 循环。
4. 误差在 10Hz 以内，占空比 40% ~ 50%。
5. 系统时钟 `clk` 的频率**自行决定**（这是个隐藏福利，我们选一个最好算的频率！）。

## 📌 第一部分：巧妙的数学计算（磨刀不误砍柴工）
为了让数好数、代码好写，我们自己规定系统主时钟 **clk 频率为 12MHz（12,000,000Hz）**。
为什么选 12MHz？我们来看看不同频率下需要数的总次数（分频系数）：

- **1kHz**：$12,000,000 / 1000 = 12000$ 下
- **2kHz**：$12,000,000 / 2000 = 6000$ 下
- **3kHz**：$12,000,000 / 3000 = 4000$ 下
- **4kHz**：$12,000,000 / 4000 = 3000$ 下
全部都能整除，误差直接为 0！
为了满足 **50% 占空比**，我们只需要在计数到总数的一半时翻转信号即可：

- 1kHz 时：数到 6000 翻转
- 2kHz 时：数到 3000 翻转
- 3kHz 时：数到 2000 翻转
- 4kHz 时：数到 1500 翻转

## 💻 第二部分：手写 Verilog 设计代码（10分）
这个系统需要两个核心步骤：

1. **抓取按键按下的瞬间（消抖/边沿检测）**：因为是理论考试，为了精简试卷代码，我们可以直接用一个 2 级寄存器来抓按键的下降沿。
2. **用一个多路选择器切换分频上限**。

```verilog
module pulse_generator(
    input clk,          // 12MHz 系统时钟
    input Key1,         // 按键输入
    output reg P_out    // 脉冲输出
);

    // ---- 1. 简单的按键边沿检测 ----
    reg key_r0, key_r1;
    always @(posedge clk) begin
        key_r0 <= Key1;
        key_r1 <= key_r0;
    end
    // 当 key_r1 是 1（没按），key_r0 是 0（按了），说明按键被按下了
    wire key_pressed = key_r1 & (!key_r0);

    // ---- 2. 频率状态切换 (1~4 循环) ----
    reg [1:0] mode; // 00:1kHz, 01:2kHz, 10:3kHz, 11:4kHz
    always @(posedge clk) begin
        if (key_pressed) begin
            if (mode == 2'b11)
                mode <= 2'b00; // 4kHz 再按回到 1kHz
            else
                mode <= mode + 2'b1;
        end
    end

    // ---- 3. 根据当前模式，设定计数终点和翻转点 ----
    reg [13:0] cycle_max; // 统一计数终点
    reg [12:0] half_cycle; // 50% 占空比的翻转点

    always @(*) begin
        case(mode)
            2'b00: begin cycle_max = 14'd12000; half_cycle = 13'd6000; end // 1kHz
            2'b01: begin cycle_max = 14'd6000;  half_cycle = 13'd3000; end // 2kHz
            2'b10: begin cycle_max = 14'd4000;  half_cycle = 13'd2000; end // 3kHz
            2'b11: begin cycle_max = 14'd3000;  half_cycle = 13'd1500; end // 4kHz
            default: begin cycle_max = 14'd12000; half_cycle = 13'd6000; end
        endcase
    end

    // ---- 4. 动态分频计数器 ----
    reg [13:0] cnt;
    always @(posedge clk) begin
        if (cnt >= cycle_max - 1'b1)
            cnt <= 14'd0;
        else
            cnt <= cnt + 1'b1;
    end

    // 产生 50% 占空比的 P_out
    always @(posedge clk) begin
        if (cnt < half_cycle)
            P_out <= 1'b1;
        else
            P_out <= 1'b0;
    end

endmodule

```

## 🛠️ 第三部分：ModelSim 仿真测试代码（5分）
在测试平台中，我们需要模拟**连续按 4 次键**，每次按键后留出足够的时间，观察 `P_out` 的波形频率是否发生了改变。

```verilog
`timescale 1ns / 1ns

module tb_pulse_generator;

    reg clk;
    reg Key1;
    wire P_out;

    // 例化
    pulse_generator uut (
        .clk(clk),
        .Key1(Key1),
        .P_out(P_out)
    );

    // 12MHz 时钟周期约等于 83.33ns，为了好仿真，我们取超方便的 #40 翻转一次（周期 80ns）
    initial clk = 1'b0;
    always #40 clk = ~clk;

    initial begin
        // 初始状态
        Key1 = 1'b1; 
        #1000;

        // 模拟第 1 次按键 -> 切到 2kHz
        Key1 = 1'b0; #2000; Key1 = 1'b1;
        #2000000; // 留够时间观察 2kHz 波形

        // 模拟第 2 次按键 -> 切到 3kHz
        Key1 = 1'b0; #2000; Key1 = 1'b1;
        #2000000; // 留够时间观察 3kHz 波形

        // 模拟第 3 次按键 -> 切到 4kHz
        Key1 = 1'b0; #2000; Key1 = 1'b1;
        #2000000; // 留够时间观察 4kHz 波形

        // 模拟第 4 次按键 -> 回到 1kHz
        Key1 = 1'b0; #2000; Key1 = 1'b1;
        #4000000;

        $stop;
    end

endmodule

```

## 💡 冲刺高分小 tips

1. **为什么在代码里没有加很长的消抖计数器？**
答：这是笔试/试卷答题的通效技巧。考试时间有限，如果在试卷上写一个巨大的按键消抖状态机，不仅容易写错，还会占满整个试卷。用这种寄存器打两拍抓边沿（`key_pressed`）的写法，能向老师证明你懂“边沿检测”和“异步信号同步”，这就能拿到全部的逻辑分。
2. **时钟频率的自主权**：题目说“系统时钟 clk 频率自行决定”，这是拿高分的关键。千万不要选 50MHz 或者 25MHz 这种算出来带小数的分频，**果断选 12MHz 或者 24MHz**，算出来的数整整齐齐，写在试卷上老师一眼就能看出你很有工程灵性！

## Turn 8

### 👤 User

不行，实验室硬件只能提供25mhz的频率

### 🤖 Assistant

好的，既然实验室的硬件**卡死了只能提供 25MHz 的输入时钟**，那我们在考试和写代码时，就需要根据 25MHz 重新进行精准的数学计算。
虽然 25MHz 算出来会有小数，但别慌，老师在批改这种题时，看重的也是你**处理小数和控制误差的能力**。我们重新来算一下：

## 📌 第一部分：基于 25MHz 的精准数学计算
输入时钟 $CP = 25\text{ MHz} = 25,000,000\text{ Hz}$。
根据公式：$\text{分频系数 } N = \frac{25,000,000}{\text{目标频率}}$
我们可以列出下表：

| 目标频率 | 理论分频系数 N | 四舍五入取整 | 50% 占空比翻转点 (N/2) | 实际输出频率 | 误差 (要求 < 10Hz) |
| --- | --- | --- | --- | --- | --- |
| 1 kHz | 25000 | 25000 | 数到 12500 翻转 | 1000 Hz | 0 Hz (完美) |
| 2 kHz | 12500 | 12500 | 数到 6250 翻转 | 2000 Hz | 0 Hz (完美) |
| 3 kHz | 8333.33 | 8334 (取偶数) | 数到 4167 翻转 | 2999.76 Hz | 0.24 Hz (远小于10Hz, 满分) |
| 4 kHz | 6250 | 6250 | 数到 3125 翻转 | 4000 Hz | 0 Hz (完美) |
💡 备考小常识：为什么 3kHz 我们取 8334 而不是 8333？因为 8334 是偶数，它除以 2 得到的翻转点 4167 是个整数，这样能保证高电平和低电平的时间几乎完全一样（各占 4167 个时钟周期），从而实现极其完美的 50% 占空比！
## 💻 第二部分：修改后的 Verilog 设计代码（25MHz 专用版）
我们只需要把代码里的计数终点（`cycle_max`）和翻转点（`half_cycle`）改成我们刚算出来的数字即可。

```verilog
module pulse_generator_25m(
    input clk,          // 25MHz 系统时钟
    input Key1,         // 按键输入
    output reg P_out    // 脉冲输出
);

    // ---- 1. 简单的按键边沿检测 ----
    reg key_r0, key_r1;
    always @(posedge clk) begin
        key_r0 <= Key1;
        key_r1 <= key_r0;
    end
    wire key_pressed = key_r1 & (!key_r0); // 抓取按键下降沿

    // ---- 2. 频率状态切换 (1~4 循环) ----
    reg [1:0] mode; // 00:1kHz, 01:2kHz, 10:3kHz, 11:4kHz
    always @(posedge clk) begin
        if (key_pressed) begin
            if (mode == 2'b11)
                mode <= 2'b00;
            else
                mode <= mode + 2'b1;
        end
    end

    // ---- 3. 根据 25MHz 算出的新参数 ----
    reg [14:0] cycle_max;   // 25000 需要 15 位宽的寄存器 (2^15 = 32768)
    reg [13:0] half_cycle;  // 翻转点

    always @(*) begin
        case(mode)
            2'b00: begin cycle_max = 15'd25000; half_cycle = 14'd12500; end // 1kHz
            2'b01: begin cycle_max = 15'd12500; half_cycle = 14'd6250;  end // 2kHz
            2'b10: begin cycle_max = 15'd8334;  half_cycle = 14'd4167;  end // 3kHz
            2'b11: begin cycle_max = 15'd6250;  half_cycle = 14'd3125;  end // 4kHz
            default: begin cycle_max = 15'd25000; half_cycle = 14'd12500; end
        endcase
    end

    // ---- 4. 动态分频计数器 ----
    reg [14:0] cnt;
    always @(posedge clk) begin
        if (cnt >= cycle_max - 1'b1)
            cnt <= 15'd0;
        else
            cnt <= cnt + 1'b1;
    end

    // 产生 50% 占空比的 P_out
    always @(posedge clk) begin
        if (cnt < half_cycle)
            P_out <= 1'b1;
        else
            P_out <= 1'b0;
    end

endmodule

```

## 🛠️ 第三部分：配套的 ModelSim 仿真代码（Testbench）
因为系统时钟变成了 25MHz，我们在仿真时产生的时钟周期也要对应修改。25MHz 的时钟周期是 **40ns**，所以每隔 **20ns** 翻转一次时钟线：

```verilog
`timescale 1ns / 1ns

module tb_pulse_generator_25m;

    reg clk;
    reg Key1;
    wire P_out;

    // 例化
    pulse_generator_25m uut (
        .clk(clk),
        .Key1(Key1),
        .P_out(P_out)
    );

    // 25MHz 时钟：周期 40ns，每 20ns 翻转一次
    initial clk = 1'b0;
    always #20 clk = ~clk;

    initial begin
        Key1 = 1'b1; 
        #1000;

        // 模拟第 1 次按键 -> 切换到 2kHz
        Key1 = 1'b0; #2000; Key1 = 1'b1;
        #2000000; // 延时 2ms 观察波形

        // 模拟第 2 次按键 -> 切换到 3kHz
        Key1 = 1'b0; #2000; Key1 = 1'b1;
        #2000000; 

        // 模拟第 3 次按键 -> 切换到 4kHz
        Key1 = 1'b0; #2000; Key1 = 1'b1;
        #2000000; 

        // 模拟第 4 次按键 -> 回到 1kHz
        Key1 = 1'b0; #2000; Key1 = 1'b1;
        #2000000;

        $stop;
    end

endmodule

```
这样修改后，既完全适配了你实验室的 25MHz 硬件环境，又做到了频率误差几乎为 0，占空比完美卡在 50%。完美通关！

## Turn 9

### 👤 User

Error: (vsim-3033) C:/path/to/exam/test_lab_exam.v(10): Instantiation of 'pulse_generator_25m' failed. The design unit was not found.
仿真这个报错怎么回事

### 🤖 Assistant

这个错误提示非常普遍，几乎每个刚开始用 ModelSim 的同学都会遇到它。
别慌，它的意思是：**“ModelSim 在编译你的测试文件（Testbench）时，看到了你里面例化（调用）了 pulse_generator_25m，但是它在自己的工作库里找了一圈，没找到这个设计模块。”**
说白了，就是 **ModelSim 找不到你的主程序源文件**，或者**你没把主程序一起编译**。
通常由以下 3 个原因导致，你可以按照顺序排查，秒解决：

### 🔍 原因 1：在 ModelSim 里漏掉了添加主程序文件（最常见）
如果你是在 ModelSim 软件里直接新建工程仿真的：

- **解决办法**：
  1. 在 ModelSim 左侧的 `Project` 窗口空白处右键 $\rightarrow$`Add to Project`$\rightarrow$`Existing File`。
  2. 把你的**主程序文件**（比如 `pulse_generator_25m.v`）和你的**测试文件**（`test_lab_exam.v`）**同时添加进来**。
  3. 两个文件都添加好后，右键点击选择 `Compile`$\rightarrow$`Compile All`（全部编译）。必须确保两个文件前面都打上绿色的对勾 `✓`。

### 🔍 原因 2：主程序里的 `module` 名字写错了（对不上）
Verilog 找模块是根据代码里的 `module` 名字来找的，而不是看文件名。

```verilog
module pulse_generator_25m( ... );

```

### 🔍 原因 3：通过 Quartus 调用 ModelSim 时路径有中文
看你的报错路径：`C:/path/to/exam/...` 路径目前看起来是英文的。

- **注意点**：但如果你的电脑用户名在系统深处关联了中文（或者你习惯把项目放在带中文的文件夹里），Quartus 在自动把文件传给 ModelSim 时就会把路径“截断”，导致 ModelSim 找不到文件。
- **解决办法**：如果前两个原因都排查了还没好，尝试在 **D盘或C盘根目录** 下建一个全英文的文件夹（例如 `C:/FPGA_Project/`），把所有 `.v` 文件放进去，重新跑仿真。

### 💡 快速挽救：直接用 `include` 暴力解决（笔试/急用大招）
如果你现在急着要出波形，懒得去翻菜单找文件，有一个最粗暴也最管用的“程序员偏方”：
打开你的测试文件 `test_lab_exam.v`，在代码的**最顶端第一行**（`module` 之外），加上一句话：

```verilog
`include "pulse_generator_25m.v"  // 把主程序直接强行包含进来

```
*(注意：前提是这两个 .v 文件必须躺在同一个文件夹下)* 加上这一行后，重新点击编译测试文件，ModelSim 就会在编译测试文件时自动把主程序一起读进去，错误立消！你试试看哪一种方法搞定了？

## Turn 10

### 👤 User

*[This turn includes uploaded images]*

![Uploaded image preview](assets/img-005.jpg)

继续

### 🤖 Assistant

收到你的第五张图了！这是一道典型的根据给定波形逆向设计状态机（或计数器）的题目。
这次题目没有直接给你椭圆气泡图，而是给了你一组 `CP`（时钟）、`Q2`、`Q1`、`Q0` 的波形对照图，并说明“**以下为一个完整的周期**”。
别慌，这种题有一个万能的“降维打击”解法：**数时钟格子，列出状态表**。只要表列出来了，代码闭着眼睛都能写出来。

## 📌 第一部分：看图数格子，还原状态转移
我们紧盯着 `CP` 的**上升沿**（也就是时钟从低变高的那一瞬间），看看在每一个上升沿到来后，`Q2 Q1 Q0` 这一组二进制数分别变成了什么。
让我们数一数，图中的一个完整周期里一共有 **6 个 CP 周期（6个格子）**。顺着虚线垂直往下看：

1. **第 1 个上升沿**：`Q2=0`, `Q1=0`, `Q0=0`$\rightarrow$ 此时状态是 `3'b000`
2. **第 2 个上升沿**：`Q2=0`, `Q1=0`, `Q0=1`$\rightarrow$ 此时状态是 `3'b001`
3. **第 3 个上升沿**：`Q2=1`, `Q1=1`, `Q0=1`$\rightarrow$ 此时状态是 `3'b111`
4. **第 4 个上升沿**：`Q2=0`, `Q1=1`, `Q0=0`$\rightarrow$ 此时状态是 `3'b010`
5. **第 5 个上升沿**：`Q2=1`, `Q1=0`, `Q0=0`$\rightarrow$ 此时状态是 `3'b100`
6. **第 6 个上升沿**：`Q2=0`, `Q1=1`, `Q0=1`$\rightarrow$ 此时状态是 `3'b011`
之后波形又变回了最开始的模样，说明这就是一个完整的闭环！
💡 核心总结：这个电路本质上是一个 6进制的计数器，它的变化顺序是： 000 -> 001 -> 111 -> 010 -> 100 -> 011，然后再回到 000。 仔细观察，这 6 个二进制编码完全没有重复！既然编码没有重复，那我们连自定义状态（S0~S5）都省了，直接用一个寄存器顺着这个规律累加即可。
## 💻 第二部分：手写 Verilog 设计代码（10分）
在试卷上，我们只需要写一个简单的 `always` 块。因为题目没有明确给复位信号，但为了保证硬件在实验箱上能正常初始化，我们必须要自己加上一个异步复位 `rst_n`（低电平有效，这是考试的标准规范）。

```verilog
module wave_counter(
    input CP,             // 时钟输入
    input rst_n,          // 异步复位（低电平有效，自主加入保证初始化）
    output reg [2:0] Q    // Q2, Q1, Q0 组成的3位输出
);

    // 时序逻辑：在时钟上升沿根据当前编码，跳到下一个编码
    always @(posedge CP or negedge rst_n) begin
        if (!rst_n) begin
            Q <= 3'b000;  // 复位时回到波形开头的 000
        end
        else begin
            case(Q)
                3'b000: Q <= 3'b001;
                3'b001: Q <= 3'b111;
                3'b111: Q <= 3'b010;
                3'b010: Q <= 3'b100;
                3'b100: Q <= 3'b011;
                3'b011: Q <= 3'b000; // 形成闭环
                default: Q <= 3'b000; // 防死锁的兜底保险
            endcase
        end
    end

endmodule

```

## 🛠️ 第三部分：ModelSim 仿真测试代码（Testbench）
题目第二部分的第 2 小题要求把测试代码写到试卷上：

```verilog
`timescale 1ns / 1ns

module tb_wave_counter;

    reg CP;
    reg rst_n;
    wire [2:0] Q;

    // 例化被测模块
    wave_counter uut (
        .CP(CP),
        .rst_n(rst_n),
        .Q(Q)
    );

    // 制造时钟信号（假设使用实验室的 25MHz，周期 40ns，每 20ns 翻转一次）
    initial CP = 1'b0;
    always #20 CP = ~CP;

    initial begin
        rst_n = 1'b0;   // 通电先复位
        #60 rst_n = 1'b1; // 60ns 后释放复位，开始正常计数

        #500;           // 运行 500ns，观察 Q 的波形是否和题目一致
        $stop;          // 停止仿真
    end

endmodule

```

## 📊 第四部分：电路测试与画图技巧
题目最后要求在下方的网格图里画出 `CP`、`Q2`、`Q1`、`Q0` 的波形。

- **画图拿满分秘籍**：
  1. 题目给的那个网格图里，横轴是时间 $t$。每一条**垂直虚线**一般代表一个 `CP` 的周期（或者半周期，看格子密度）。
  2. 盯着每一个 `CP` 的**上升沿垂直线**。
  3. **照葫芦画瓢**：直接把题目上半部分的波形，原封不动地平移拷贝到下面的网格里即可。重点是保证：`Q2` 的跳变沿、`Q1` 的跳变沿、`Q0` 的跳变沿，必须和 `CP` 的**上升沿对齐在同一条垂直虚线上**！

## Turn 11

### 👤 User

*[This turn includes uploaded images]*

![Uploaded image preview](assets/img-006.jpg)

### 🤖 Assistant

收到你的第六张图了！这是一道**5位 LED 流水灯状态机设计**大题。
题目要求设计一个 5 位 LED 流水灯，从左到右依次为 `L4/L3/L2/L1/L0`。椭圆气泡图给出了具体的亮灭变化顺序（1 为灯亮，0 为灯灭）。
我们用同样的方法，直接把这个状态图翻译成代码。

## 📌 第一部分：分析状态转移图
顺着箭头的路线，流水灯的二进制编码变化顺序如下：

1. `11111`$\rightarrow$
2. `11010`$\rightarrow$
3. `10101`$\rightarrow$
4. `00101`$\rightarrow$
5. `01010`$\rightarrow$
6. `00000`$\rightarrow$ 再回到 `11111`，形成闭环。
💡 检查编码是否重复：粗略看一遍，这 6 个二进制编码完全没有重复。 既然没有重复，我们直接用一个 5 位宽的寄存器 LED 作为状态寄存器，让它按照这个规律在每个时钟上升沿变化即可。不需要额外再定义 S0~S5 状态，代码可以写得极其精简漂亮。
## 💻 第二部分：手写 Verilog 设计代码（10分）
在试卷上，我们添加一个异步复位信号 `rst_n`。复位时，让流水灯回到初始状态 `5'b11111`。

```verilog
module led_water_light(
    input clk,               // 时钟输入（硬件环境提供的25MHz）
    input rst_n,             // 异步复位，低电平有效
    output reg [4:0] LED     // LED输出 [L4, L3, L2, L1, L0]
);

    // 时序逻辑：每个时钟上升沿根据当前的LED状态跳到下一个状态
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            LED <= 5'b11111; // 复位回到第一个椭圆状态
        end
        else begin
            case(LED)
                5'b11111: LED <= 5'b11010;
                5'b11010: LED <= 5'b10101;
                5'b10101: LED <= 5'b00101;
                5'b00101: LED <= 5'b01010;
                5'b01010: LED <= 5'b00000;
                5'b00000: LED <= 5'b11111; // 形成死循环
                default:  LED <= 5'b11111; // 防死锁兜底
            endcase
        end
    end

endmodule

```

## 🛠️ 第三部分：ModelSim 仿真测试代码（Testbench）
题目第二部分要求将仿真测试代码写到试卷上，时钟按实验室硬件统一的 25MHz（周期 40ns）设计：

```verilog
`timescale 1ns / 1ns

module tb_led_water_light;

    reg clk;
    reg rst_n;
    wire [4:0] LED;

    // 例化被测模块
    led_water_light uut (
        .clk(clk),
        .rst_n(rst_n),
        .LED(LED)
    );

    // 产生 25MHz 时钟：周期 40ns，每 20ns 翻转一次
    initial clk = 1'b0;
    always #20 clk = ~clk;

    initial begin
        rst_n = 1'b0;   // 通电复位
        #60 rst_n = 1'b1; // 60ns 后释放复位，开始流水

        #600;           // 运行 600ns，观察状态循环
        $stop;          // 暂停仿真
    end

endmodule

```

## 📊 第四部分：电路测试与画图技巧
题目最后要求在网格上画出 `CP`、`L4`、`L3`、`L2` 的波形。

- **画图对齐攻略**：
  1. 横轴是时间 $t$，每一虚格或者两虚格代表一个 `CP` 周期。先在最上方整齐地画出高低平分、整整齐齐的 `CP` 方波。
  2. 盯着 `CP` 的每一个上升沿（0变1的瞬间）拉一条垂直虚拟延长线。
  3. 每个上升沿到来后，信号发生跳变。对应你画的波形区间为：
    - **区间 1**：$L4=1, L3=1, L2=1$（对应 `11111` 的前三位）
    - **区间 2**：$L4=1, L3=1, L2=0$（对应 `11010` 的前三位）
    - **区间 3**：$L4=1, L3=0, L2=1$（对应 `10101` 的前三位）
    - **区间 4**：$L4=0, L3=0, L2=1$（对应 `00101` 的前三位）
    - **区间 5**：$L4=0, L3=1, L2=0$（对应 `01010` 的前三位）
    - **区间 6**：$L4=0, L3=0, L2=0$（对应 `00000` 的前三位）
  4. 分别把 `L4`、`L3`、`L2` 的高低电平横向连起来，注意跳变沿必须死死卡在 `CP` 的上升沿垂直线上。这题的满分拿到了！

## Turn 12

### 👤 User

*[This turn includes uploaded images]*

![Uploaded image preview](assets/img-007.png)

### 🤖 Assistant

收到你的第七张图了！看来你们学校非常喜欢考这种**带有“重复状态编码”的状态转移图设计**。
有了前面几道题的经验，相信你现在一看到图，眼睛立刻就能抓到题目里藏的“陷阱”了。

## 📌 第一部分：看图找细节，规划通关路线
我们先顺着箭头，把这个状态图的格式 `Q2Q1Q0 / POUT` 路线梳理出来：

1. `000` (POUT=0) $\rightarrow$
2. `101` (POUT=1) $\rightarrow$
3. `110` (POUT=0) $\rightarrow$
4. `101` (POUT=0) $\rightarrow$
5. `010` (POUT=0) $\rightarrow$
6. `010` (POUT=1) $\rightarrow$ 再回到最开始的 `000`，形成闭环。

### 🔍 抓出陷阱（考试得分点）
仔细看图，这个图里甚至有两个地方重名，重名率非常高：

- 出现了**两个 101**（一个输出 1，一个输出 0）。
- 出现了**两个 010**（一个输出 0，一个输出 1）。
如果直接用 `Q` 寄存器做状态跳转，电路肯定会“精神分裂”，无法区分到底是哪个状态。所以我们必须**强行定义 6 个完全独立的内部状态名字（S0 到 S5）**，以此来指引电路老老实实走完这 6 步。

## 💻 第二部分：手写 Verilog 设计代码（10分）
我们采用标准无瑕疵的**两段式状态机**来实现。代码写到试卷上，老师挑不出任何毛病：

```verilog
module state_fsm_final(
    input clk,            // 时钟输入（硬件环境提供的25MHz）
    input rst_n,          // 异步复位，低电平有效
    output reg [2:0] Q,   // 3位内部状态编码输出
    output reg POUT       // 同步POUT信号输出
);

    // 1. 定义 6 个完全独立的内部状态名称
    parameter S0 = 3'd0, S1 = 3'd1, S2 = 3'd2,
              S3 = 3'd3, S4 = 3'd4, S5 = 3'd5;

    reg [2:0] current_state;

    // 2. 第一段：时序逻辑，负责在每个时钟上升沿“跳到下一格”
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            current_state <= S0; // 复位回到起点
        end
        else begin
            case(current_state)
                S0 : current_state <= S1;
                S1 : current_state <= S2;
                S2 : current_state <= S3;
                S3 : current_state <= S4;
                S4 : current_state <= S5;
                S5 : current_state <= S0; // 形成完整的循环闭环
                default: current_state <= S0;
            endcase
        end
    end

    // 3. 第二段：组合逻辑，负责看当前在哪个名字下，把对应的 Q 和 POUT 吐出来
    always @(*) begin
        case(current_state)
            S0: begin Q = 3'b000; POUT = 1'b0; end
            S1: begin Q = 3'b101; POUT = 1'b1; end // 第一个 101 (POUT=1)
            S2: begin Q = 3'b110; POUT = 1'b0; end
            S3: begin Q = 3'b101; POUT = 1'b0; end // 第二个 101 (POUT=0)
            S4: begin Q = 3'b010; POUT = 1'b0; end // 第一个 010 (POUT=0)
            S5: begin Q = 3'b010; POUT = 1'b1; end // 第二个 010 (POUT=1)
            default: begin Q = 3'b000; POUT = 1'b0; end
        endcase
    end

endmodule

```

## 🛠️ 第三部分：ModelSim 仿真测试代码（Testbench）
如果题目也顺带要求你写出仿真测试代码，直接套用以下 25MHz 时钟（周期 40ns）的标准模板：

```verilog
`timescale 1ns / 1ns

module tb_state_fsm_final;

    reg clk;
    reg rst_n;
    wire [2:0] Q;
    wire POUT;

    // 例化被测模块
    state_fsm_final uut (
        .clk(clk),
        .rst_n(rst_n),
        .Q(Q),
        .POUT(POUT)
    );

    // 25MHz 时钟，每 20ns 翻转一次
    initial clk = 1'b0;
    always #20 clk = ~clk;

    initial begin
        rst_n = 1'b0;   // 通电复位
        #60 rst_n = 1'b1; // 60ns 后释放复位

        #500;           // 运行 500ns 观察多圈状态跳变
        $stop;
    end

endmodule

```
这种重名状态机的题，在笔试和实验考试中属于拉开差距的题目。只要掌握了“**提取状态路径 → 自定义独立 State → 两段式映射**”这个三步法，不管题目怎么重名，在你面前都是送分题！预祝你备考上机和笔试全部高分通过！

---

*Exported from [Voyager](https://github.com/Nagi-ovo/gemini-voyager)*  
*Generated on June 10, 2026 at 01:15 PM*