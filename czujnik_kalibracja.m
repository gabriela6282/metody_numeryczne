clc; clear; close all

%analiza niepewności kalibracji: T = czulosc*U - offset
U = 1.5;          %błąd pomiaru +/- 5mV
czulosc = 100;    %współczynnik czułości +/- 1 C/V
offset = 20;      %+/- 0.5 stopnia
%5mV = 0.005V

%wartości skrajne parametrów
czulosc_min = 99;
czulosc_max = 101;
offset_min = 19.5;
offset_max = 20.5;
U_min = 1.5 - 0.005;
U_max = 1.5 + 0.005;

%temperatura dla wartości podanych w zadaniu
T = czulosc*U - offset

%skrajny zakres wyniku (najgorszy przypadek)
%offset jest odejmowany, więc dla T_max bierzemy offset_min
T_max = czulosc_max*U_max - offset_min
%najmniejsza czułość i napięcie i największy odejmowany offset 
T_min = czulosc_min*U_min - offset_max

%błędy
blad = (T_max - T_min)/2              %błąd bezwzględny [°C]
blad_wzg = blad/T*100                 %błąd względny [%]

%wpływ każdego parametru osobno
%zmieniamy tylko jeden parametr w równaniu, reszta nominalna
T_U       = czulosc*U_max - offset;
T_czulosc = czulosc_max*U - offset;
T_offset  = czulosc*U - offset_min;
wplyw_U       = T_U - T;
wplyw_czulosc = T_czulosc - T;
wplyw_offset  = T_offset - T;

%porównanie udziału parametrów w wyniku 
wplywy = [wplyw_U, wplyw_czulosc, wplyw_offset]
udzial = wplywy/sum(wplywy)*100       %udział w sumie wpływów [%]

%tabela wpływu parametrów
parametr   = {'Napięcie U'; 'Czułość S'; 'Offset T_0'};
tolerancja = {'±0.005 V'; '±1 °C/V'; '±0.5 °C'};
T_zm = [T_U; T_czulosc; T_offset];     %temperatura po zmianie jednego parametru
tabela = table(parametr, tolerancja, T_zm, wplywy', udzial', ...
    'VariableNames', {'Parametr', 'Tolerancja', 'T_C', 'dT_C', 'Udzial_proc'})