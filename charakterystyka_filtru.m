clc; clear; close all;

%usuwamy szukany punkt z danych 
f = [0.1 0.2 0.5 1 5 10];
H = [0.999 0.996 0.970 0.894 0.371 0.196];

%wiemy, jakie są oczekiwane wyniki 
Hcel = 0.707; f_cel = 2;

%potrzebujemy też f w skali logarytmicznej 
f_log = log10(f);

%wielomiany interpolacyjne 
%polyfit zwraca wektor współczynników wielomianu
n = length(f) - 1;
p_f = polyfit(f, H, n); %n to stopień wielominau
p_log = polyfit(f_log, H, n);

%siatki do wykresów 
s1 = linspace(0.1,10,300); %min, max, ilość punktów 
%dla logarytmów to samo, tylko w skali logarytmicznej 
s2 = linspace(log10(0.1), log10(10), 300);

%robimy wielomiany pomiędzy punktami używajac polyval 
wiel_f = polyval(p_f, s1);
wiel_log = polyval(p_log, s2);

%używamy funkcji żeby zrobić to spline 
spline_f = spline(f, H, s1);
spline_log = spline(f_log, H, s2);

%rozwiązujemy równanie H(f) - 0,707 = 0 metodą bisekcji 

M = 40; a = 1; b = 5;
for k = 1:M
    c = (a+b)/2;
    %liczymy jak daleko jest krzywa od poziomu 0,707 
    %na kończu i początku przedziału 
    fa = polyval(p_f, a) - Hcel;
    fc = polyval(p_f, c) - Hcel;

    if fa*fc <= 0
        b = c;
    else
        a = c;
    end 

end 

f_wiel_f = (a+b)/2

%tak samo dla splajnu 

a = 1;  b = 5;
for k = 1:M
    c = (a + b)/2;
    fa = spline(f, H, a) - Hcel;
    fc = spline(f, H, c) - Hcel;

    if fa*fc <= 0
        b = c;
    else
        a = c;
    end
end
f_spl_f = (a + b)/2;

%bisekcja dla wielomianu, oś log10(f)
a = log10(1); b = log10(5);
for k = 1:M
    c = (a+b)/2;
    fa = polyval(p_log, a) - Hcel;
    fc = polyval(p_log, c) - Hcel;
    if fa*fc <= 0
        b = c;
    else
        a = c;
    end
end
f_wiel_log = 10^((a+b)/2);

%bisekcja dla splajnu, oś log10(f)
a = log10(1); b = log10(5);
for k = 1:M
    c = (a+b)/2;
    fa = spline(f_log, H, a) - Hcel;
    fc = spline(f_log, H, c) - Hcel;
    if fa*fc <= 0
        b = c;
    else
        a = c;
    end
end
f_spl_log = 10^((a+b)/2);



%wyniki 
wyniki = [f_wiel_f, f_spl_f, f_wiel_log, f_spl_log]

%błąd bezwzględny [kHz]
blad_abs = abs(wyniki - f_cel)
%błąd względny [%]
blad_wzg = abs(wyniki - f_cel) / f_cel * 100

%wykresy 
figure(1);

subplot(2,2,1);
plot(f, H, 'ko', s1, wiel_f, 'b-');
hold on; grid on;
plot(f_cel, Hcel, 'rx');
plot(f_wiel_f, Hcel, 'g*');
xlabel('f [kHz]'); ylabel('|H|');
title('Wielomian, oś: f');

subplot(2,2,2);
plot(f, H, 'ko', s1, spline_f, 'b-');
hold on; grid on;
plot(f_cel, Hcel, 'rx');
plot(f_spl_f, Hcel, 'g*');
xlabel('f [kHz]'); ylabel('|H|');
title('Splajn, oś: f');

subplot(2,2,3);
plot(f_log, H, 'ko', s2, wiel_log, 'b-');
hold on; grid on;
plot(log10(f_cel), Hcel, 'rx');
plot(log10(f_wiel_log), Hcel, 'g*');
xlabel('log_{10}(f)'); ylabel('|H|');
title('Wielomian, oś: log10(f)');

subplot(2,2,4);
plot(f_log, H, 'ko', s2, spline_log, 'b-');
hold on; grid on;
plot(log10(f_cel), Hcel, 'rx');
plot(log10(f_spl_log), Hcel, 'g*');
xlabel('log_{10}(f)'); ylabel('|H|');
title('Splajn, oś: log10(f)');

%tabelka do sprawozdania 
metoda = {'wielomian, f'; 'splajn, f'; 'wielomian, log10(f)'; 'splajn, log10(f)'};
tabela = table(metoda, wyniki', blad_abs', blad_wzg', ...
    'VariableNames', {'Metoda', 'f_znal_kHz', 'Blad_abs_kHz', 'Blad_wzg_proc'})