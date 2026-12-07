% This file is part of PrinciplesOfAutomaticControlC-project.
% Copyright (C) 2026 周诣成（Yicheng Zhou）XINICOM@outlook.com
%
% This program is free software: you can redistribute it and/or modify
% it under the terms of the GNU General Public License as published by
% the Free Software Foundation, either version 3 of the License, or
% (at your option) any later version.
%
% This program is distributed in the hope that it will be useful,
% but WITHOUT ANY WARRANTY; without even the implied warranty of
% MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
% GNU General Public License for more details.
%
% You should have received a copy of the GNU General Public License
% along with this program. If not, see <https://www.gnu.org/licenses/

clear; clc; close all;

%% task 3-3
L_1 = tf(10, [0.1, 1, 0]);
P_1 = feedback(L_1, 1);

L_2 = tf(10, [0.05, 1, 0]);
P_2 = feedback(L_2, 1);

% step responce
figure();
step(P_1, P_2);
title("");
grid on;
xlabel("t", "Interpreter", "latex");
ylabel("$\theta(t)$", "Interpreter", "latex");
set(legend(), "String", ...
    {"$\Phi_{origin}$", "$\Phi_{new}$"}, "Interpreter", "latex");

% bode
figure();
margin(L_1);
hold on;
margin(L_2);

ax = findobj(gcf, 'type', 'axes');
yline(ax(1), -135, 'r--', 'LineWidth', 0.5, 'HandleVisibility', 'off');
title('');
subtitle('');
xlabel("$\omega$", "Interpreter", "latex");
ylabel(ax(1), "$\varphi '(\omega)\ (deg)$", 'Interpreter', 'latex');
ylabel(ax(2), "$20\lg{|L'(\omega)|}\ (dB)$", 'Interpreter', 'latex');
ylim(ax(1), [-190, -80]);
set(legend(), "String", ...
    {"$\Phi_{origin}$", "$\Phi_{new}$"}, "Interpreter", "latex");

% targets
r_1 = stepinfo(P_1);
r_2 = stepinfo(P_2);

K_ess1 = dcgain(L_1);
ess1 = 1 / (1 + K_ess1);
K_ess2 = dcgain(L_2);
ess2 = 1 / (1 + K_ess2);

fprintf("origin\n\t调整时间：%.3f\n\t超调量：%.3f%%\n\t稳态误差：%f\n\n", ...
    r_1.SettlingTime, ...
    r_1.Overshoot, ...
    ess1);
fprintf("new\n\t调整时间：%.3f\n\t超调量：%.3f%%\n\t稳态误差：%f\n\n", ...
    r_2.SettlingTime, ...
    r_2.Overshoot, ...
    ess2);
