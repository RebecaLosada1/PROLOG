%%%%%%%%%%%%SIMULACRO PROLOG

%Verificar si un número es primo 
primo(N) :- N > 1, nodiv(N, 2).

% nodiv(N, D): Verdadero si N no es divisible por ningún entero desde D hasta N-1
nodiv(N, D) :- D * D > N. % Caso base: no hay divisores posibles hasta la raíz cuadrada
nodiv(N, D) :- 
    D * D =< N,
    N mod D =\= 0, 
    D1 is D + 1, 
    nodiv(N, D1).

%Conjetura de Goldbach 
% conjGB(N, P1, P2): N es par > 2, P1 y P2 son primos que suman N [cite: 17]
conjGB(N, P1, P2) :-
    N > 2,
    N mod 2 =:= 0,
    P1_Aux is 2,
    P2_Aux is N - 2,
    goldbach(N, P1, P2, P1_Aux, P2_Aux).

% goldbach(N, P1, P2, Aux1, Aux2): Busca los primos iterativamente
goldbach(_, P1, P2, P1_Aux, P2_Aux) :-
    primo(P1_Aux),
    primo(P2_Aux),
    P1 is P1_Aux,
    P2 is P2_Aux.
goldbach(N, P1, P2, P1_Aux, _) :-
    P1_Aux < N,
    Next_P1 is P1_Aux + 1,
    Next_P2 is N - Next_P1,
    goldbach(N, P1, P2, Next_P1, Next_P2).





%Contar dígitos de un número natural > 0 
longdec(N, 1) :- 
	N < 10, N > 0.

longdec(N, L) :- 
    N >= 10,
    N1 is N // 10,
    longdec(N1, L1),
    L is L1 + 1.



%Verificar si cumple la suma de potencias
cumple(N) :- 
    N > 0,
    longdec(N, L),
    suma_potencias(N, L, N).

suma_potencias(0, _, 0).
suma_potencias(N, L, SumaTotal) :-
    N > 0,
    Digito is N mod 10,
    Resto is N // 10,
    suma_potencias(Resto, L, SumaSub),
    SumaTotal is (Digito ^ L) + SumaSub. [cite: 47, 58]

%Obtener números en un intervalo 
cumple_inter(I, S, I) :- I =< S, cumple(I).
cumple_inter(I, S, X) :- 
    I < S,
    I1 is I + 1,
    cumple_inter(I1, S, X).






%Caso base: el nodo está vacío 
sumaEnredadera(nada, 0).

%Caso para nodo simple: Valor + suma del hijo 
sumaEnredadera(simple(V, Hijo), Suma) :-
    sumaEnredadera(Hijo, SumaHijo),
    Suma is V + SumaHijo.

%Caso para nodo doble: Valor + suma de ambos hijos 
sumaEnredadera(doble(V, Hijo1, Hijo2), Suma) :-
    sumaEnredadera(Hijo1, S1),
    sumaEnredadera(Hijo2, S2),
    Suma is V + S1 + S2.
