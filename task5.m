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

%% task 5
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

Phi_1 = feedback(G_a, 1);
Phi_2 = feedback(G_b, 1);
Phi_3 = feedback(G_c, 1);
Phi_4 = feedback(G_d, 1);
Phi_5 = feedback(G_e, 1);

% step response
figure();
myColors = [0.00 0.45 0.74;
            0.85 0.33 0.10;
            0.93 0.69 0.13;
            0.49 0.18 0.56;
            0.47 0.67 0.19];

stepplot(Phi_1, '--');
hold on;
stepplot(Phi_2, '--');
stepplot(Phi_3, '--');
stepplot(Phi_4, '--');
stepplot(Phi_5, '--');
stepplot(Phi_a);
stepplot(Phi_b);
stepplot(Phi_c);
stepplot(Phi_d);
sp = stepplot(Phi_e);

for k = 1:numel(sp.Responses)
    sp.Responses(k).Color = myColors(mod(k - 1, 5) + 1, :);
end

title("");
grid on;
xlabel("t", "Interpreter", "latex");
ylabel("$\theta(t)$", "Interpreter", "latex");
set(legend(), "String", ...
    {"$\Phi_{A}$", "$\Phi_{B}$", "$\Phi_{C}$", "$\Phi_{D}$", "$\Phi_{E}$", ...
     "$\Phi_{A}'$", "$\Phi_{B}'$", "$\Phi_{C}'$", "$\Phi_{D}'$", "$\Phi_{E}'$"}, ...
    "Interpreter", "latex");
