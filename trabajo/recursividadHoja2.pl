%%%%%%%%%%%%%EJERCICIO1
%%%%%%%%%%%%%apartado (a)
suma(1,1).

suma(N,S):-
	N > 1,
	N1 is N - 1,
	suma(N1,S1),
	S is N + S1.

%%%%%%%%%%%%%apartado (b)
suma_intervalo(M,R,T):-
	M =< R,
	suma(M,T),
	T mod 2 =:= 0.

suma_intervalo(M,R,T):-
	M < R,
	M1 is M + 1,
	suma_intervalo(M1, R, T).
	
%%%%%%%%%%%%%EJERCICIO 2
mcd(X, X, X).

mcd(X, Y, A) :-
    X > Y,
    X1 is X - Y,
    mcd(X1, Y, A).

mcd(X, Y, A) :-
    Y > X,
    Y1 is Y - X,
    mcd(X, Y1, A).	


%%%%%%%%%%%%%EJERCICIO 3
%%%parentesis ej5 p4
potencia(_, 0, 1).
potencia(B, E, R) :-
    E > 0,
    E1 is E - 1,
    potencia(B, E1, R1),
    R is B * R1.

potenciasDeMulti5(I, S, Exp, I, R) :-
    I =< S,
    0 is I mod 5,        
    potencia(I, Exp, R). 

potenciasDeMulti5(I, S, Exp, Num, R) :-
    I < S,
    NextI is I + 1,
    potenciasDeMulti5(NextI, S, Exp, Num, R).

%%%%%%%%%%%%%%EJERCICIO 4
%%%parentesis ej6 p4