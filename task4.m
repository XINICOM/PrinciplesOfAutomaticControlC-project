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

%% task 4
C = tf([0.1, 1], [0.05, 1]);

G_a = tf(10, [0.1, 1, 0]);
G_b = tf(5, [0.1, 1, 0]);
G_c = tf(20, [0.1, 1, 0]);
G_d = tf(10, [0.2, 1, 0]);
G_e = tf(10, [0.05, 1, 0]);

Phi_a = feedback(G_a * C, 1);
Phi_b = feedback(G_b * C, 1);
Phi_c = feedback(G_c * C, 1);
Phi_d = feedback(G_d * C, 1);
Phi_e = feedback(G_e * C, 1);

% step response
figure();
step(Phi_a, Phi_b, Phi_c, Phi_d, Phi_e);
title("");
grid on;
xlabel("t", "Interpreter", "latex");
ylabel("$\theta(t)$", "Interpreter", "latex");
set(legend(), "String", ...
    {"$\Phi_{A}'$", "$\Phi_{B}'$", "$\Phi_{C}'$", ...
     "$\Phi_{D}'$", "$\Phi_{E}'$"}, "Interpreter", "latex");

Phi_array = [Phi_a, Phi_b, Phi_c, Phi_d, Phi_e];
name_array = ['A', 'B', 'C', 'D', 'E'];

for k = 1:length(Phi_array)
    P = Phi_array(k);
    r = stepinfo(P);
    fprintf("Phi'%c\n\t调整时间：%.3f\n\t超调量：%.3f%%\n\n", ...
        name_array(k), ...
        r.SettlingTime, ...
        r.Overshoot);
end

% bode
figure();
margin(G_a * C);
hold on;
G_array = [G_b * C, G_c * C, G_d * C, G_e * C];

for k = 1:length(G_array)
    margin(G_array(k));
end

ax = findobj(gcf, 'type', 'axes');
yline(ax(1), -135, 'r--', 'LineWidth', 0.5, 'HandleVisibility', 'off');
title('');
subtitle('');
xlabel("$\omega$", "Interpreter", "latex");
ylabel(ax(1), "$\varphi (\omega)\ (deg)$", 'Interpreter', 'latex');
ylabel(ax(2), "$20\lg{|L(\omega)|}\ (dB)$", 'Interpreter', 'latex');
ylim(ax(1), [-190, -80]);
set(legend(), "String", ...
    {"$\Phi_{A}'$", "$\Phi_{B}'$", "$\Phi_{C}'$", ...
     "$\Phi_{D}'$", "$\Phi_{E}'$"}, "Interpreter", "latex");
