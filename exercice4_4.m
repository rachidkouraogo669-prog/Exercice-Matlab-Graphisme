% Exercice 4.4 : f(x1,x2) = sin(sqrt(x1^2+x2^2)) / sqrt(x1^2+x2^2)
clear; clc; close all;

% Grille grossière contenant le point (0,0)
x = linspace(-1, 1, 21);
[X1, X2] = meshgrid(x, x);
R = sqrt(X1.^2 + X2.^2);

% Sans précaution : en (0,0), on calcule 0/0 = NaN
F = sin(R) ./ R;

figure;
surf(X1, X2, F);
title('Sans précaution : trou en (0,0)');
xlabel('x_1'); ylabel('x_2'); zlabel('f');

% Constat : F(11,11) vaut NaN, donc MATLAB ne trace pas la surface
% autour de l'origine (un trou apparaît). Pourtant, la limite de
% sin(r)/r quand r tend vers 0 est 1.

% Correction : ajouter eps au dénominateur
F2 = sin(R + eps) ./ (R + eps);

figure;
surf(X1, X2, F2);
title('Avec précaution : R + eps');
xlabel('x_1'); ylabel('x_2'); zlabel('f');
