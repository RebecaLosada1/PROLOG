calcular([[]|T], Min) :-   % si la cabeza es lista vacía...
    calcular(T, Min).
calcular([H], Min) :-
    ascii(H, Min).
calcular([H|T],Min):-
    ascii(H,Min1),
    calcular(T,Min2),
    Min1 < Min2,
    Min = Min1.
calcular([H|T],Min):-
    ascii(H,Min1),
    calcular(T,Min2),
    Min1 > Min2,
    Min = Min2.

ascii(H,M):-
    \+ eslista(H),
    name(H,N1),
    minimo(N1,M).

ascii(H,M):-
    eslista(H),
    calcular(H,M).

eslista([]).
eslista([_|T]):-
    eslista(T).

minimo([H],H).
minimo([H|T],Min):-
    minimo(T,M1),
    M1 < H,
    Min = M1.

minimo([H|T],Min):-
    minimo(T,M1),
    M1 > H,
    Min = H.