%   Zestaw 5 Zadanie 1
%   Gabriela Mańczyk, Mikołaj Pado
%   04.11.2026

clc; clear; close all;

%   Wprowadzenie danych początkowych
R = 100;
a = 0;  b = 0.05;
t = linspace(a, b, 1000);
v_t = @(t) 5*exp(-t/0.01);
p = @(t) (v_t(t).^2) / R;     %   Funkcja podcałkowa, moc P = U^2/R
N_wek = [10,20,50,100];     %   Liczba przedziałów

%   1. Rozwiązanie Analityczne
E_analityczne = (-25/20000)*(exp(-200*b)-exp(-200*a));

%   Tablice na wyniki
h_wek = zeros(1, length(N_wek));
E_trapez = zeros(1, length(N_wek));
E_simpson = zeros(1, length(N_wek));
error_trapez = zeros(1, length(N_wek));
error_simpson = zeros(1, length(N_wek));

%   Obliczanie całek
for i=1:length(N_wek)
    N = N_wek(i);
    h = (b-a) / N;    %   Krok siatki
    h_wek(i) = h;

    t_nodes = linspace(a, b, N+1);    %   N+1 węzłów pomiarowych w skali czasu
    y = p(t_nodes);     %   Funkcja podcałkowa z tych węzłów

    %   Całka metodą trapezów
    E_trapez(i) = (h/2) * (y(1) + 2*sum(y(2:end-1)) + y(end));

    %   Całka metodą Simpsona
    E_simpson(i) = (h/3) * (y(1) + 4*sum(y(2:2:end-1)) + 2*sum(y(3:2:end-2)) + y(end));

    %   Błąd względny
    error_trapez(i) = abs(E_trapez(i) - E_analityczne) / abs(E_analityczne) * 100;
    error_simpson(i) = abs(E_simpson(i) - E_analityczne) / abs(E_analityczne) * 100;
end

%   Wyświetlanie wyników i formatowanie tabeli
fprintf("Wartość analityczna E = %.6e J\n\n", E_analityczne);

fprintf("Wartości całki metodą trapezów i Simpsona: \n");
fprintf("%-10s | %-14s | %-18s | %-18s | %-18s | %-18s\n", ...
    "Liczba przedziałów", "Krok siatki", "Całka trapez", "Całka Simpson", ...
    "Błąd trapez", "Błąd Simpson");

for i = 1:length(N_wek)
    fprintf("%-18d | %-14.6e | %-18.6e | %-18.6e | %-18.6e | %-18.6e\n", ...
        N_wek(i), h_wek(i), E_trapez(i), E_simpson(i), error_trapez(i), error_simpson(i));
end

figure(1)
    loglog(h_wek, error_trapez, '-o', "LineWidth", 1.5, "DisplayName", "Metoda Trapezów"); hold on; grid on;
    loglog(h_wek, error_simpson, '-s', "LineWidth", 1.5, "DisplayName", "Metoda Simpsona"); 
    xlabel("Krok czasowy h [s]");
    ylabel("Błąd względny [%]");
    title("Błąd względny całkowania w funkcji kroku czasowego h");
    legend("location", "northwest");
    