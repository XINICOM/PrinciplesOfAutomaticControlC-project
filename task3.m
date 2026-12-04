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

%% task 3-2
Tp_s = linspace(0, 1/16, 10);
colors = parula(length(Tp_s));

figure();

for current = 1:length(Tp_s)

    if Tp_s(current) <= eps
        continue;
    end

    Kc = 1/20 / Tp_s(current);
    fprintf("Tp = %f\nKc = %f\n\tWn = %f\n\n", ...
        Tp_s(current), Kc, sqrt(10 * Kc / Tp_s(current)));

    L = tf(10 * Kc, [Tp_s(current), 1, 0]);
    Phi = feedback(L, 1);

    [y, t] = step(Phi);
    plot(t, y, 'Color', colors(current, :), 'LineWidth', 0.5);
    hold on;
end

yline(1, '--', 'Color', [0.5, 0.5, 0.5], 'LineWidth', 0.5);
yline(1.1, 'r--', 'LineWidth', 0.5);

xlabel("$t\ (second)$", "Interpreter", "latex");
ylabel("$\theta '(t)$", "Interpreter", "latex");

colormap(parula);
clim([min(Tp_s), max(Tp_s)]);
cb = colorbar;
cb.Label.String = '$T_p$';
cb.Label.Interpreter = "latex";
ticks = linspace(min(Tp_s), max(Tp_s), 5);
cb.Ticks = ticks;
cb.TickLabels = compose('%.3f', ticks);

% Bode
figure();

for i = 1:length(Tp_s)

    if Tp_s(i) <= eps
        continue;
    end

    Kc = 1/20 / Tp_s(i);
    L = tf(10 * Kc, [Tp_s(i), 1, 0]);
    margin(L);

    % set color
    lines = findobj(gca, 'Type', 'Line', 'LineStyle', '-');

    for k = 1:numel(lines)
        line = lines(k);

        if ~any(all(abs(colors - line.Color) < eps, 2)), ...
                set(line, 'Color', colors(i, :));
        end

    end

    hold on;
end

ax = findobj(gcf, 'type', 'axes');
yline(ax(1), -135, 'r--', 'LineWidth', 0.5, 'HandleVisibility', 'off');

title('');
subtitle('');
xlabel("$\omega$", "Interpreter", "latex");
ylabel(ax(1), "$\varphi '(\omega)\ (deg)$", 'Interpreter', 'latex');
ylabel(ax(2), "$20\lg{|L'(\omega)|}\ (dB)$", 'Interpreter', 'latex');
ylim(ax(1), [-190, -80]);
