%% Discrete-Time Signal Processing - Worked Examples
% Run this script from the repository root after adding MATLAB to the path.

clear; clc; close all;
addpath(genpath(fullfile(pwd, "MATLAB")));

% Original finite-duration signal
n = -3:4;
x = [1 0 2 4 4 3 2 1];

figure("Name", "Original signal");
stem(n, x, "filled");
grid on;
title("Original signal x[n]");
xlabel("n"); ylabel("Amplitude");

% (a) Right shift by 5 and scale by 4: x1[n] = 4x[n-5]
[n1, x1] = shift_scale(n, x, 5, 4, "right");
figure("Name", "Right shift and scaling");
stem(n1, x1, "filled"); grid on;
title("x_1[n] = 4x[n-5]"); xlabel("n"); ylabel("x_1[n]");

% (b) Left shift by 5 and scale by 2: x2[n] = 2x[n+5]
[n2, x2] = shift_scale(n, x, 5, 2, "left");
figure("Name", "Left shift and scaling");
stem(n2, x2, "filled"); grid on;
title("x_2[n] = 2x[n+5]"); xlabel("n"); ylabel("x_2[n]");

% (c) Linear combination:
% x3[n] = x[n] + 2x[n-5] - 3x[n+4]
n3 = -10:10;
[n3, x3] = linear_combination(n, x, 2, 5, -3, 4, n3);
figure("Name", "Linear combination");
stem(n3, x3, "filled"); grid on;
title("x_3[n] = x[n] + 2x[n-5] - 3x[n+4]");
xlabel("n"); ylabel("x_3[n]");

% (d) Periodic extension over -10 <= n <= 17
n4 = -10:17;
[n4, x4] = periodic_extension(n, x, n4);
figure("Name", "Periodic extension");
stem(n4, x4, "filled"); grid on;
title("Periodic extension of x[n], N = 8");
xlabel("n"); ylabel("x_4[n]");

% (e) Time reversal
[n5, x5] = time_reversal(n, x);
figure("Name", "Time reversal");
stem(n5, x5, "filled"); grid on;
title("Time reversal: x[-n]");
xlabel("n"); ylabel("x_5[n]");
