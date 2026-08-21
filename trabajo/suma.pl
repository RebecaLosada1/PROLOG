suma([],0).
suma([H|T],N):-
    eslista(H),
    suma(H,N1),
    suma(T,N2),
    N is N1+N2.

suma([H|T],N):-
    \+eslista(H),
    suma(T,N1),
    N is H + N1.

eslista([]).
eslista([_|T]):-
    eslista(T).