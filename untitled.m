%zad3 zestaw 2

%powinniśmy dostać wartość 0.707 dla f = 2kHz
%zapisujemy częstotliwości najpierw 
f = [0.1 0.2 0.5 1 5 10];
H = [0.999 0.996 0.970 0.894 0.371 0.196];


%musimy zrobić wykres w dziedzinie logarytmicznej jeszcze 
%dziedzina logarytmiczna jest dla f białasy - prawie dobrze ale jeszcze
%zwykły nawias 
f_log = log10([0.1 0.2 0.5 1  5 10]);

%najpierw musimy zrobić wielomiany pomiędzy punktami apparenly 
%szukamy pierwiastka równania H(f) - 0,707 = 0
%metodą bisekcji!!!

%liczymy wielomian dla tych punktów (stopnia 6)
%zwraca wektor współczynników wielomianu 
p = polyfit(f, H, 6);
%robimy siatkę punktów pomiarowych 
xx = linspace(0.1,10,300);
%liczymy wartości wielomianu na siatce, którą policzyliśmy 
%polyval wstawia wartości xx do 
yy = polyval(p, xx);

%wykresy 
figure(1);

subplot(2,2,1); plot(f, H,'b.-'); grid on; hold on;
xlabel('f [Hz]'); ylabel('|H|')
title('Zwykły wykres z pominięciem punktu 0.070')

subplot(2,2,3); plot(f_log, H,'b.-'); grid on; hold on;
xlabel('log10(f)'); ylabel('|H|')
title('Zwykły wykres w skali logarytmicznej')

%nie moge zrobic wykresu yy od f bo wektory mają różną odległość
subplot(2,2,2); plot(yy,xx,'b.-'); grid on; hold on;
xlabel('f [Hz]'); ylabel('H')
title('Wykres dla wielomianu który wygenerowaliśmy')





