%% ============================================================
% 习题2.2：傅里叶变换与反变换
% 2.2.1：单边指数信号 f(t)=e^(-5t)u(t) 的傅里叶变换
% 2.2.2：矩形脉冲（Sa函数）的反傅里叶变换
% ============================================================
%%习题2.2.1
syms t w
% 定义单边指数信号
f1 = exp(-5*t) * heaviside(t);

% 调用 fourier 函数计算傅里叶变换
F1 = fourier(f1, t, w);
disp('--- 2.2.1MATLAB 自动计算的傅里叶变换结果 ---');
disp(['F(jw) = ', char(F1)]); 
figure(1);
subplot(2,1,1);
% 绘制时域波形：单边指数信号
fplot(f1, [-1 4], 'b', 'LineWidth', 1.5, 'MeshDensity', 500);
title('单边指数信号时域波形 f(t) = e^{-5t}u(t)');
xlabel('时间 t'); ylabel('f(t)');
ylim([-0.1 1.1]); 
grid on;


subplot(2,1,2);
% 绘制幅度频谱 |F(jω)|
fplot(abs(F1), [-20 20], 'r', 'LineWidth', 1.5);
title('由 fourier 函数计算得到的幅度谱 |F(j\omega)|');
xlabel('角频率 \omega'); ylabel('|F(j\omega)|');
grid on;

%%习题 2.2.2
syms t w
% 定义矩形脉冲的频谱：F(jω) = τ·Sa(ωτ/2)，其中 τ=5
tau = 5; 
F2 = tau * (sin(w * tau / 2) / (w * tau / 2));

% 调用 ifourier 函数进行反傅里叶变换，得到时域矩形脉冲
f2 = ifourier(F2, w, t);
disp('--- 2.2.2 MATLAB 自动计算的反傅里叶变换结果 ---');
disp(['f(t) = ', char(f2)]);

figure(2);

subplot(2,1,1);
% 绘制反变换得到的时域矩形脉冲
fplot(f2, [-3 3], 'g', 'LineWidth', 1.5);
ylim([-0.2 1.2]);
title('由 ifourier 函数计算得到的时域矩形脉冲 f(t)');
xlabel('时间 t'); ylabel('f(t)');
grid on;

% 绘制幅度频谱图（Sa函数形状）
subplot(2,1,2);
fplot(abs(F2), [-20 20], 'm', 'LineWidth', 1.5, 'MeshDensity', 500);
title('抽样函数幅度频谱图 |F(j\omega)|');
xlabel('角频率 \omega'); ylabel('|F(j\omega)|');
ylim([-0.5 3.5]); 
grid on;
