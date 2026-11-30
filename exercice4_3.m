% Exercice 4.3 : courbes de niveau blanches sur une surface
clear; clc; close all;

[X, Y] = meshgrid(-2:.25:2);
Z = X.*exp(-X.^2 - Y.^2);

surf(X, Y, Z, 'facecolor', 'interp');
colormap bone;

hold on;
contour3(X, Y, Z, 30, 'w');     % 30 courbes de niveau en blanc
hold off;

xlabel('x');
ylabel('y');
zlabel('z');
title('Lignes de niveau sur une surface');
