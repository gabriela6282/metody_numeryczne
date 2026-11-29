%model uproszczony punktu pracy tranzystora
%porównac iteracyjną metodę Newtona dla równania nieliniowego z bisekcją 
%opisać ograniczenia modelu 

Is = 1e-14; VT = 25.85; VCC = 5; RC = 1000; 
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

%błędy 
errN = abs(VN - V_bisekcja);
errB = abs(VB - V_bisekcja);

