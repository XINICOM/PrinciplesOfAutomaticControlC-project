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

%% task 3-2 TDD
L_o = tf(10, [0.1, 1, 0]);
PHI_o = feedback(L_o, 1);
figure();
step(PHI_o);
result = stepinfo(PHI_o);
fprintf("调整时间：%.3f\n超调量：%.3f%%\n\n", ...
    result.SettlingTime, ...
    result.Overshoot);
figure();
margin(L_o);

% try new dominant pole
Kc = 2;
Tz = 0.1;
Tp = 0.025;
f = [0, 0, 10 * Kc * Tz, 10 * Kc] + conv([Tp, 1], [0.1, 1, 0]);
r = roots(f);
disp(r);
figure;
set(gcf, 'Position', [200, 200, 600, 600]);
plot(real(r), imag(r), 'rx', 'MarkerSize', 10, 'LineWidth', 2);
xline(0, '--', "Color", [0.5, 0.5, 0.5], "LineWidth", 0.5);
yline(0, '--', "Color", [0.5, 0.5, 0.5], "LineWidth", 0.5);
axis equal;
Tz = 0;
Tp = 0;
Kc_array = linspace(0.1, 1, 15);
figure;
set(gcf, 'Position', [200, 200, 600, 600]);
hold on;
grid on;
colors = parula(length(Kc_array));

for i = 1:length(Kc_array)
    Kc = Kc_array(i);
    f = [0, 0, 10 * Kc * Tz, 10 * Kc] + conv([Tp, 1], [0.1, 1, 0]);
    r = roots(f);
    plot(real(r), imag(r), '.', 'Color', colors(i, :), 'MarkerSize', 8, 'LineWidth', 1.5);
end

xline(0, '--', "Color", [0.5, 0.5, 0.5], "LineWidth", 1);
yline(0, '--', "Color", [0.5, 0.5, 0.5], "LineWidth", 1);
axis equal;
colormap(parula);
hold off;

figure();

for a = 1:length(Kc_array)
    Kc = Kc_array(a);
    L = tf([10 * Kc * Tz, 10 * Kc], conv([0.1, 1, 0], [Tp, 1]));
    P = feedback(L, 1);
    [y, t] = step(P);
    plot(t, y, 'Color', colors(a, :), 'LineWidth', 0.5);
    hold on;
end

yline(1, '--', "Color", [0.5, 0.5, 0.5], "LineWidth", 0.5);
yline(1.1, 'r--', "LineWidth", 0.5);
hold off;
Tz = 0;
Kc = 0.5;
Tp_array = linspace(0, 1, 15);
figure;
set(gcf, 'Position', [200, 200, 600, 600]);
hold on;
grid on;
colors = parula(length(Tp_array));

for i = 1:length(Tp_array)
    Tp = Tp_array(i);
    f = [0, 0, 10 * Kc * Tz, 10 * Kc] + conv([Tp, 1], [0.1, 1, 0]);
    r = roots(f);
    plot(real(r), imag(r), '.', 'Color', colors(i, :), 'MarkerSize', 8, 'LineWidth', 1.5);
end

%
figure();

for a = 1:length(Tp_array)
    Tp = Tp_array(a);
    L = tf([10 * Kc * Tz, 10 * Kc], conv([0.1, 1, 0], [Tp, 1]));
    P = feedback(L, 1);
    [y, t] = step(P);
    plot(t, y, 'Color', colors(a, :), 'LineWidth', 0.5);
    hold on;
end

yline(1, '--', "Color", [0.5, 0.5, 0.5], "LineWidth", 0.5);
yline(1.1, 'r--', "LineWidth", 0.5);
hold off;

Tz_array = linspace(0.0675, 0.0692, 25);
Kc = 0.5;
Tp = 0.05;
figure;
set(gcf, 'Position', [200, 200, 600, 600]);
hold on;
grid on;
colors = parula(length(Tz_array));

for i = 1:length(Tz_array)
    Tz = Tz_array(i);
    f = [0, 0, 10 * Kc * Tz, 10 * Kc] + conv([Tp, 1], [0.1, 1, 0]);
    r = roots(f);
    plot(real(r), imag(r), 'x', 'Color', colors(i, :), 'MarkerSize', 8, 'LineWidth', 1.5);

    g = [Tz, 1];
    gr = roots(g);
    plot(real(gr), imag(gr), 'o', 'Color', colors(i, :), 'MarkerSize', 8, 'LineWidth', 1.5);
end

%
figure();

for a = 1:length(Tz_array)
    Tz = Tz_array(a);
    L = tf([10 * Kc * Tz, 10 * Kc], conv([0.1, 1, 0], [Tp, 1]));
    P = feedback(L, 1);
    [y, t] = step(P);
    plot(t, y, 'Color', colors(a, :), 'LineWidth', 0.5);
    hold on;

    result = stepinfo(P);
    fprintf("Tz = %f\n\t调整时间：%.3f\t\n超调量：%.3f%%\n\n", Tz, ...
        result.SettlingTime, ...
        result.Overshoot);
end

yline(1, '--', "Color", [0.5, 0.5, 0.5], "LineWidth", 0.5);
yline(1.1, 'r--', "LineWidth", 0.5);
hold off;
