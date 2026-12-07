%   Zestaw 5 Zadanie 1
%   Gabriela Mańczyk, Mikołaj Pado
%   05.11.2026

clc; clear; close all;

%   Wprowadzamy wartości początkowe
R = 50;
a = 0; T = 20e-3;
t = linspace(a,T,2000);  %   Oś czasu o długości jednego okresu 20 ms

v_t = @(t) 10*sin(2*pi*50*t)+2*sin(2*pi*150*t);
p_int = @(t) v_t(t).^2;  %   Funkcja podcałkowa
N_wek = [20, 50, 100, 500];

%   Tablice na wyniki
h_wek = zeros(1, length(N_wek));
P_trapez = zeros(1, length(N_wek));
P_simpson = zeros(1, length(N_wek));
err_abs_trapez = zeros(1,length(N_wek));
err_abs_Simpson = zeros(1,length(N_wek));

%   Wynik teoretyczny całki z ortogonalności składowych sinusoidalnych
P_teor = (10^2 + 2^2) / (2 * R);

%   Pętla do obliczania całek
for i=1:length(N_wek)
    N = N_wek(i);
    h = (T-a) / N;
    h_wek(i) = h;

    t_nodes = linspace(a,T,N+1);
    y = p_int(t_nodes);

     %   Całka metodą trapezów
    P_trapez(i) = (1/(R*T)) * ((h/2) * (y(1) + 2*sum(y(2:end-1)) + y(end)));

    %   Całka metodą Simpsona
    P_simpson(i) = (1/(R*T)) * ((h/3) * (y(1) + 4*sum(y(2:2:end-1)) + 2*sum(y(3:2:end-2)) + y(end)));
    
    %   Błędy bezwględne
    err_abs_trapez(i) = abs(P_trapez(i) - P_teor);
    err_abs_Simpson(i) = abs(P_simpson(i) - P_teor);
end

%   Wyświetlanie wyników i formatowanie tabeli
fprintf("Wynik teoretyczny z ortogonalności P = %.6e W\n\n", P_teor);

fprintf("Wartości całki metodą trapezów i Simpsona: \n");
fprintf("%-18s | %-14s | %-18s | %-18s  |  %-18s  |  %-18s\n", ...
    "Liczba przedziałów", "Krok siatki", "Całka trapez [W]", "Całka Simpson [W]", "Błąd trapezu", "Błąd Simpsona");

for i = 1:length(N_wek)
    fprintf("%-18d | %-14.6e | %-18.6e | %-18.6e  |  %-18.6e  |  %-18.6e" + ...
        "\n", ...
        N_wek(i), h_wek(i), P_trapez(i), P_simpson(i), err_abs_trapez(i), err_abs_Simpson(i));
end
