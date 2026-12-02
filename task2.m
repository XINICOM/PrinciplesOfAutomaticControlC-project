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

GH_half = tf(5, [0.1, 1, 0]);
GH_normal = tf(10, [0.1, 1, 0]);
GH_double = tf(20, [0.1, 1, 0]);

%% task 2-2 Bode
% half GH data
[~, gamma_05, ~, wc_05] = margin(GH_half);
[~, p_05] = bode(GH_half, wc_05);
% start figure
figure();
bode(GH_half);
grid on;
title("");
subtitle("");
xlabel("$\omega$", "Interpreter", "latex");
ax = findobj(gcf, 'type', 'axes');
ylabel(ax(1), '$\varphi(\omega)\ (deg)$', 'Interpreter', 'latex');
ylabel(ax(2), '$20\lg{|L(\omega)|}\ (dB)$', 'Interpreter', 'latex');
yline(ax(1), -180, '--', 'LineWidth', 0.5, 'Color', [0.5, 0.5, 0.5], 'HandleVisibility', 'off');
yline(ax(2), 0, '--', 'LineWidth', 0.5, 'Color', [0.5, 0.5, 0.5], 'HandleVisibility', 'off');
% half GH anno
xline(ax(1), wc_05, '-.', 'LineWidth', 0.5, 'Color', [0.5, 0.5, 0.5], 'HandleVisibility', 'off');
xline(ax(2), wc_05, '-.', 'LineWidth', 0.5, 'Color', [0.5, 0.5, 0.5], 'HandleVisibility', 'off');
ylim(ax(1), [-190, -80]);
text(ax(1), wc_05, p_05 + 5, ...
    sprintf('$\\gamma_{0.5} = %.1f^\\circ$', gamma_05), ...
    'Color', [0, 0, 0], 'FontSize', 12, 'FontWeight', 'bold', 'Interpreter', 'latex');
hold on;
plot(ax(1), [wc_05, wc_05], [-180, p_05], "LineWidth", 0.75, 'Color', [0, 0, 0], 'HandleVisibility', 'off');
% normal GH data
[~, gamma_1, ~, wc_1] = margin(GH_normal);
[~, p_1] = bode(GH_normal, wc_1);
bode(GH_normal);
% normal GH anno
xline(ax(1), wc_1, '-.', 'LineWidth', 0.5, 'Color', [0.5, 0.5, 0.5], 'HandleVisibility', 'off');
xline(ax(2), wc_1, '-.', 'LineWidth', 0.5, 'Color', [0.5, 0.5, 0.5], 'HandleVisibility', 'off');
text(ax(1), wc_1, p_1 + 5, ...
    sprintf('$\\gamma_1 = %.1f^\\circ$', gamma_1), ...
    'Color', [0, 0, 0], 'FontSize', 12, 'FontWeight', 'bold', 'Interpreter', 'latex');
plot(ax(1), [wc_1, wc_1], [-180, p_1], "LineWidth", 0.75, 'Color', [0, 0, 0], 'HandleVisibility', 'off');
% double GH data
[~, gamma_2, ~, wc_2] = margin(GH_double);
[~, p_2] = bode(GH_double, wc_2);
bode(GH_double);
% double GH anno
xline(ax(1), wc_2, '-.', 'LineWidth', 0.5, 'Color', [0.5, 0.5, 0.5], 'HandleVisibility', 'off');
xline(ax(2), wc_2, '-.', 'LineWidth', 0.5, 'Color', [0.5, 0.5, 0.5], 'HandleVisibility', 'off');
text(ax(1), wc_2, p_2 + 5, ...
    sprintf('$\\gamma_2 = %.1f^\\circ$', gamma_2), ...
    'Color', [0, 0, 0], 'FontSize', 12, 'FontWeight', 'bold', 'Interpreter', 'latex');
plot(ax(1), [wc_2, wc_2], [-180, p_2], "LineWidth", 0.75, 'Color', [0, 0, 0], 'HandleVisibility', 'off');
% legend
set(legend(), "String", ...
    {"$K_p = 0.5$", "$K_p = 1$", "$K_p = 2$"}, ...
    "Interpreter", "latex");
% figure done
hold off;

%% task 2-2 Nyquist
% set figure
figure();
set(gcf, 'Position', [0, 0, 800, 800]);
% draw
h = nyquistplot(GH_half, GH_normal, GH_double);
set(legend(), "String", ...
    {"$K_p = 0.5$", "$K_p = 1$", "$K_p = 2$"}, ...
    "Interpreter", "latex");
h.Characteristics.AllStabilityMargins.Visible = 'on';
title('');
xlabel('$Re$', 'Interpreter', 'latex');
ylabel('$Im$', 'Interpreter', 'latex');
% zoom
xlim([-2, 1]);
ylim([-2, 1]);
% cir
hold on;
drawcircle("Center", [0, 0], "Radius", 1, "Color", [0.5, 0.5, 0.5], "LineWidth", 0.5, "FaceAlpha", 0, "InteractionsAllowed", "none");

%% task 2-4
figure();
set(gcf, 'Position', [100, 100, 900, 900]);
np = nyquistplot(GH_normal);
np.ShowNegativeFrequencies = "off";
title('');
xlabel('$Re$', 'Interpreter', 'latex');
ylabel('$Im$', 'Interpreter', 'latex');
xlim([-10, 55]);
ylim([-55, 10]);
hold on;
theta = linspace(-91.15, 0, 200) * pi / 180;
arc_x = 50 * cos(theta);
arc_y = 50 * sin(theta);
plot(arc_x, arc_y, '--', 'LineWidth', 0.5, 'Color', [0.5, 0.5, 0.5]);
