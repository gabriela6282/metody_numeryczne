%   Zestaw 1 Zadanie 1
%   Gabriela Mańczyk, Mikołaj Pado
%   28.10.2026

clc; clear;

%   Wprowadzenie przypadków (Nazwa, Napięcie [V], Rezystancja [Ohm])
cases = {
    "A", 5.0, 1000;
    "B", 5.0, 0.01;
    "C", 5.0, 10e6;
};

delta_U = 0.001;
delta_R = 0.005;

%   Formatowanie tabeli
fprintf("%-10s | %-15s | %-24s | %-16s | %-13s | %-24s\n", ...
    "Przypadek", "Prąd nominalny", "Zakres prądu", ...
    "Błąd bezwzględny", "Błąd względny","Parametr dominujący");

%   Pętla obliczeniowa
for i = 1:size(cases,1)
    name = cases{i,1};
    U = cases{i,2};
    R = cases{i,3};

    I_nom = U/R;     % Wartość prądu bez zaburzeń

    %   Przypadki skrajne
    U_min = U*(1-delta_U);
    U_max = U*(1+delta_U);
    R_min = R*(1-delta_R);
    R_max = R*(1+delta_R);
    I_min = U_min/R_max;
    I_max = U_max/R_min;

    %   Błędy
    I_bezwg = max(abs(I_max - I_nom), abs(I_min - I_nom));
    I_wzg = (I_bezwg / I_nom)*100;

    %   Parametry dominujące (Propagacja niepewności)
    U_dom = delta_U^2;
    R_dom = delta_R^2;

    if U_dom > R_dom
        dominant = "Napięcie (U)";
    elseif U_dom < R_dom
        dominant = "Rezystancja (R)";
    else
        dominant = "Równy udział obu parametrów";
    end

    %   Formatowanie i wyświetlanie wyników
    format = sprintf('[%.4e, %.4e]', I_min, I_max);
    fprintf("%-10s | %-15.4e | %-24s | %-16.4e | %-12.4f%% | %-24s\n" ...
        ,name, I_nom, format, I_bezwg, I_wzg, dominant);

end