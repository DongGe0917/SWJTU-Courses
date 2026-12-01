%% ============================================================
% 习题4-3：离散时间信号的 Z 变换
% (1) f1(n) = u(n)          → F1(z) = z/(z-1)
% (2) f2(n) = a^n·u(n)      → F2(z) = z/(z-a)
% (3) f3(n) = 0.5n·[u(n)-u(n-5)] （有限长序列，手动求和）
% (4) f4(n) = a^n·cos(nπ/2)·u(n)
% ============================================================
%% ================== 第三题 ==================
syms n z a

fprintf('\n==== 第三题 z 变换计算结果 ====\n');

% (1) f1(n) = u(n)
f1 = 1; % 在单边 z 变换中，u(n) 的值等价于 1
F1 = ztrans(f1, n, z);
fprintf('(1) F1(z) = %s\n', char(simplify(F1)));

% (2) f2(n) = a^n * u(n)
f2 = a^n;
F2 = ztrans(f2, n, z);
fprintf('(2) F2(z) = %s\n', char(simplify(F2)));

% (3) f3(n) = 0.5n * [u(n) - u(n-5)] (时域有限序列，n范围为0到4)
%    用 symsum 直接求和：Σ 0.5·n·z^(-n), n=0~4
F3 = symsum(0.5 * n * z^(-n), n, 0, 4);
fprintf('(3) F3(z) = %s\n', char(simplify(F3)));

% (4) f4(n) = a^n * cos(n*pi/2) * u(n)
f4 = a^n * cos(n * pi / 2);
F4 = ztrans(f4, n, z);
fprintf('(4) F4(z) = %s\n', char(simplify(F4)));
