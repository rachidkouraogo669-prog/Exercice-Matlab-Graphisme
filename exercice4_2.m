% Exercice 4.2 : courbes z1, z2, z3 pour x, y dans [0, 2*pi]
clear; clc; close all;

x = linspace(0, 2*pi, 100);
y = linspace(0, 2*pi, 15);      % une courbe par valeur de y
[X, Y] = meshgrid(x, y);

Z1 = sin(X) + cos(Y);
Z2 = sin(X) .* cos(Y);
Z3 = sin(X).^2 - cos(Y).^2;

% Chaque colonne de Z' est une courbe en fonction de x
figure;

subplot(1, 3, 1);
plot(x, Z1', 'k');
axis([0 2*pi -2 2]);
title('z_1 = sin(x) + cos(y)');

subplot(1, 3, 2);
plot(x, Z2', 'k');
axis([0 2*pi -1 1]);
title('z_2 = sin(x) cos(y)');

subplot(1, 3, 3);
plot(x, Z3', 'k');
axis([0 2*pi -1 1]);
title('z_3 = sin^2(x) - cos^2(y)');
