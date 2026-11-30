% Exercice 4.1 : courbes de f(x) = K*x^3 sur [-10, 10]
clear; clc; close all;

x = linspace(-10, 10, 200);
K = [-5 -2.5 0 2.5 5];      % n = 5 valeurs de K dans [-5, 5]

figure;
hold on;
for i = 1:length(K)
    plot(x, K(i)*x.^3);
end
hold off;

grid on;
xlabel('x');
ylabel('f(x) = K x^3');
title('Courbes de f(x) = K x^3 pour plusieurs valeurs de K');
legend('K = -5', 'K = -2.5', 'K = 0', 'K = 2.5', 'K = 5');
