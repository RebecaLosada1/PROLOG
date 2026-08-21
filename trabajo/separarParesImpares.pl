separarParesImpares([],[],[]).
separarParesImpares([H|T],[H|Pares],Impares):-
    H mod 2 =:= 0,
    separarParesImpares(T,Pares,Impares),
    !.

separarParesImpares([H|T],Pares,[H|Impares]):-
    H mod 2 =\= 0,
    separarParesImpares(T,Pares,Impares),
    !.