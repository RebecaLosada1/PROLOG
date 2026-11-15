maximo([X],X):-
    \+ eslista(X).
maximo([H], M) :-
    eslista(H),
    maximo(H, M).

maximo([H|T],M):-
    eslista(H),
    maximo(H, M1),
    maximo(T, M2),
    M1 > M2,
    M is M1.

maximo([H|T],M):-
    eslista(H),
    maximo(H, M1),
    maximo(T, M2),
    M1 < M2,
    M is M2.

maximo([H|T],M):-
    \+ eslista(H),
    maximo(T, M1),
    M1 > H,
    M is M1.

maximo([H|T],M):-
    \+ eslista(H),
    maximo(T, M1),
    M1 < H,
    M is H.

eslista([]).
eslista([_|T]):-
    eslista(T).