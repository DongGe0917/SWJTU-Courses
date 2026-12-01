%% ============================================================
% 习题2.1：周期三角波信号的傅里叶级数分析
% 计算直流分量 a0、余弦分量 an，并绘制双边幅度谱
% ============================================================
%%习题2.1
syms t;
syms n positive;
% 定义周期 T = 2π，基频 ω0 = 1
T = 2*sym(pi); 
w0 = 2*sym(pi)/T; 
% 定义三角波函数：f(t) = 1 - (2/π)·|t|，在 [-π, π] 上
f = 1 - (2/sym(pi))*abs(t);
% 计算直流分量 a0
a0 = (1/T) * int(f, t, -sym(pi), sym(pi));
% 计算余弦分量 an
an = (2/T) * int(f * cos(n*w0*t), t, -sym(pi), sym(pi));
disp('--- 傅里叶级数计算结果 ---');
fprintf('直流分量 a0 = %s\n', char(simplify(a0)));
disp('余弦分量 an = ');
disp(simplify(an));


% 设置绘制的谐波次数范围 (从 -10 次到 10 次谐波)
n_range = -10:10;
Cn = zeros(size(n_range));

% 按奇偶性填充各次谐波的幅度系数 Cn
for i = 1:length(n_range)
    curr_n = n_range(i);
    if curr_n == 0
        Cn(i) = 0; % a0 = 0
    elseif mod(curr_n, 2) ~= 0 % 奇数谐波
        % Cn = an / 2 = 4 / (pi^2 * n^2)
        Cn(i) = 4 / (pi^2 * curr_n^2);
    else % 偶数谐波
        Cn(i) = 0;
    end
end

% 用茎秆图绘制双边幅度谱
figure;
stem(n_range, Cn, 'filled', 'LineWidth', 1.5, 'MarkerSize', 5);
title('周期三角波信号的双边幅度谱 |C_n|');
xlabel('谐波次数 n (\omega_0)');
ylabel('幅度 |C_n|');
xlim([-11 11]);
ylim([0 0.45]);
grid on;
