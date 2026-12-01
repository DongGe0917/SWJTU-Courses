%% ============================================================
% 习题2.3：系统的频域分析
% 2.3.1：全通系统的幅度/相位响应  H(jω)=(1-jω)/(1+jω)
% 2.3.2：单位冲激响应 h(t)（拉普拉斯反变换 + 绘图）
% 2.3.3：输入 f(t)=e^(-3t)u(t) 时的零状态响应
% ============================================================
clear; clc;
%%习题 2.3.1
w = -20:0.1:20;
% 根据公式计算系统频率响应 H(jw)
H_jw = (1 - 1i*w) ./ (1 + 1i*w);
% 计算幅度和相位
mag = abs(H_jw);
phase = angle(H_jw); 

figure(1);
subplot(2,1,1);
% 绘制幅度响应（全通特性，幅值恒为1）
plot(w, mag, 'b', 'LineWidth', 1.5);
ylim([0 1.5]); 
title('系统幅度响应 |H(j\omega)| (全通特性)');
xlabel('角频率 \omega'); ylabel('幅度');
grid on;

subplot(2,1,2);
% 绘制相位响应曲线
plot(w, phase, 'r', 'LineWidth', 1.5);
title('系统相位响应 \phi(\omega)');
xlabel('角频率 \omega'); ylabel('相位 (rad)');
grid on;

%%习题2.3.2
syms s t
% 系统函数 H(s) = (-s+1)/(s+1)
H_s = (-s + 1) / (s + 1);
% 拉普拉斯反变换求冲激响应 h(t)
h_t = ilaplace(H_s, s, t);

disp('--- (b) 系统单位冲激响应的解析式 ---');
disp(['h(t) = ', char(h_t)]);
sys = tf([-1 1], [1 1]); 
figure(2);
% 绘制 0~5 秒的冲激响应波形
impulse(sys, 5); % 0 到 5 秒的冲激响应
title('系统的单位冲激响应 h(t) (注意 t=0 处的冲激并未完全显示)');
grid on;

%%习题2.3.3
t3 = 0:0.01:5;
num = [-1 1];
den = [1 1];
sys = tf(num, den);
% 定义输入信号 f(t) = e^(-3t) * u(t)
f_input = exp(-3*t3); 
% 用 lsim 仿真系统的零状态响应
y_response = lsim(sys, f_input, t3);
% 在同一张图上绘制输入与输出对比
figure(3);
plot(t3, f_input, 'b--', 'LineWidth', 1.5); hold on;
plot(t3, y_response, 'r', 'LineWidth', 1.5);
title('输入信号与系统的零状态响应对比');
xlabel('时间 t'); ylabel('幅值');
legend('输入信号 f(t)', '零状态响应 y(t)');
grid on;
