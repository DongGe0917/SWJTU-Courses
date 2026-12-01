%% ============================================================
% 习题3-3：系统复频域分析与响应计算
% 系统 H(s) = (s+5)/(s²+6s+8)
% (a) 单位冲激响应 h(t)
% (b) 单位阶跃响应 g(t)
% (c) 输入 f(t)=e^(-t)u(t) 时的零状态响应
% ============================================================
%% 习题3-3：系统复频域分析与响应计算
clc; clear;
syms s t;
% 系统函数 H(s) = (s+5)/(s²+6s+8)
num_H = [1, 5];                   
den_H = [1, 6, 8];               
H = poly2sym(num_H, s) / poly2sym(den_H, s);

% (a) 求解系统的单位冲激响应 h(t)
fprintf('\n---- (a) 系统的单位冲激响应 h(t) ----\n');
h = ilaplace(H, s, t);
fprintf('h(t) = \n'); disp(h);


% (b) 求解系统的单位阶跃响应 g(t) = L^(-1){H(s)/s}
fprintf('\n---- (b) 系统的单位阶跃响应 g(t) ----\n');
C_step = H / s;
g = ilaplace(C_step, s, t);
fprintf('g(t) = \n'); disp(g);


% (c) 求解输入 f(t) = e^(-t)u(t) 时系统的零状态响应 y_zs(t)
% Y_zs(s) = H(s) * F(s)，其中 F(s) = 1/(s+1)
fprintf('\n---- (c) 输入 f(t) = e^(-t)u(t) 时的系统零状态响应 y_zs(t) ----\n');
F_input = 1 / (s + 1);
Y_zs = H * F_input;
y_zs = ilaplace(Y_zs, s, t);
fprintf('y_zs(t) = \n'); disp(y_zs);
