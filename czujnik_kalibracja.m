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

%nominalna temperatura
T = czulosc*U - offset

%skrajny zakres wyniku (najgorszy przypadek)
%offset jest odejmowany, więc dla T_max bierzemy offset_min
T_max = czulosc_max*U_max - offset_min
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

%zestawienie: kolejno U, czułość, offset
wplywy = [wplyw_U, wplyw_czulosc, wplyw_offset]
udzial = wplywy/sum(wplywy)*100       %udział w sumie wpływów [%]

%wykres wpływu parametrów
figure(1);
bar(wplywy);
grid on;
set(gca, 'XTickLabel', {'U', 'czułość', 'offset'});
ylabel('wpływ na T [°C]');
title('Wpływ pojedynczych parametrów na temperaturę');