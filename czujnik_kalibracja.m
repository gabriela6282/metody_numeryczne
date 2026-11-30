U = 1.5; %błąd pomiaru +/- 5mV 
czulosc = 100; %współczynnik czułości +/- 1 C/V
offset = 20; % +/- 0.5 stopnia

%5mv = 0.005V

%liczymy maksymalne wartosci 
czulosc_min = 99; 
czulosc_max = 101; 
offset_min = 19.5; 
offset_max = 20.5;
U_min = 1.5 - 0.005;
U_max = 1.5 + 0.005;

%teraz jakby dodać 
T = czulosc*U - offset;

%policzyć nominalną temperaturę 
T_max = czulosc_max*U_max - offset_min;
T_min = czulosc_min*U_min - offset_max;
t = max(T_max, T_min)

%błędy 
blad = (T_max-T_min)/2;

%wpływ każdego parametru osobno 
%zmieniamy tylko jeden parametr w równaniu 
T_U       = czulosc*U_max - offset;        
T_czulosc = czulosc_max*U - offset;        
T_offset  = czulosc*U - offset_min; 

wplyw_U       = T_U - T;
wplyw_czulosc = T_czulosc - T;
wplyw_offset  = T_offset - T;




