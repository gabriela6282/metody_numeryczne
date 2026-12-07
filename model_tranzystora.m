clc; clear; close all;

%model uproszczony punktu pracy tranzystora
%porównac iteracyjną metodę Newtona dla równania nieliniowego z bisekcją 
%opisać ograniczenia modelu 

Is = 1e-14; VT = 0.02585; VCC = 5; RC = 1000; 
VBE = 0.68;

%pomijamy prąd bazy
Ic = Is*exp(VBE/VT);
Vce = VCC - Ic*RC;

%metoda newtona 
%bierzemy jakieś V, rysujemy styczną do wykresu 
%sprawdzamy gdzie styczna przecina oś poziomą
N = 8; V = 0.7; 
VN = zeros(1,N);

for k = 1:N
    fV  = Is*exp(V/VT) - (VCC - V)/RC;     % wartość funkcji
    dfV = Is/VT*exp(V/VT) + 1/RC;          % pochodna
    V = V - fV/dfV;
    VN(k) = V;
end

%metoda bisekcji
M = 30; a = 0; b = 1; 
VB = zeros(1, M);

for k = 1:M
    c = (a + b)/2;
    fa = Is*exp(a/VT) - (VCC - a)/RC;
    fc = Is*exp(c/VT) - (VCC - c)/RC;

    if fa*fc <= 0
        b = c;
    else
        a = c;
    end
    VB(k) = (a + b)/2;
end

%wyniki 
V_newton = VN(N)
V_bisekcja = VB(M)
Ic_B = (VCC - V_newton)/RC

%rozwiązanie odniesienia: Newton z dużą liczbą iteracji
V = 0.7;
for k = 1:50
    fV  = Is*exp(V/VT) - (VCC - V)/RC;
    dfV = Is/VT*exp(V/VT) + 1/RC;
    V = V - fV/dfV;
end
V_ref = V;
%błędy
errN = abs(VN - V_ref);
errB = abs(VB - V_ref);
%wykres z
figure(1);
plot(1:N, log10(max(errN, 1e-16)), 'bo-');
hold on; grid on;
plot(1:M, log10(max(errB, 1e-16)), 'rs-');
xlabel('numer iteracji'); ylabel('log_{10}(błąd) [V]');
legend('Newton', 'bisekcja');
title('Zbieżność metod');

%tabelka do sprawozdania 

%tabelka do sprawozdania
nr = [1; 2; 3; 4; 5; 8];     %iteracje dla obu metod
tab1 = table(nr, VN(nr)', errN(nr)', VB(nr)', errB(nr)', ...
    'VariableNames', {'nr', 'V_Newton', 'Blad_Newton', 'V_bisekcja', 'Blad_bisekcja'});

format long
tab1


