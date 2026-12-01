%% ============================================================
% 习题1.2：连续时间系统的冲激响应与零状态响应
% 系统 H(s) = (-s+3)/(s²+5s+6)，输入 f(t)=cos(t)
% ============================================================
%%习题1.2
t2=0:0.05:30;
% 定义系统传递函数系数
num4=[-1 3];
den4=[1 5 6];
sys4=tf(num4,den4);
% 输入信号：余弦波 cos(t)
f_input=cos(t2);
% 计算系统的单位冲激响应 h(t)
h=impulse(sys4,t2);
figure(1)
subplot(2,1,1)
% 绘制冲激响应波形（上方子图）
plot(t2,h,'LineWidth',1.5)
grid on
xlabel('t(s)')
ylabel('h(t)')

% 用 lsim 仿真系统在输入 f(t)=cos(t) 下的零状态响应
y_response=lsim(sys4,f_input,t2);
figure(2)
subplot(2,1,2)
% 绘制零状态响应波形（下方子图，红色）
plot(t2,y_response,'r','LineWidth',1.5)
grid on
xlabel('t(s)')
ylabel('y(t)')
