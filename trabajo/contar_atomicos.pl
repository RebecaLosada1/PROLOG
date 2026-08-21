contar_atomicos([],0).
contar_atomicos([H|T],N):-
    eslista(H),
    contar_atomicos(H,N1),
    contar_atomicos(T,N2),
    !,
    N is N1+N2.

contar_atomicos([H|T],N):-
    \+ eslista(H),
    contar_atomicos(T,N1),
    !,
    N is N1+1.

eslista([]).
eslista([_|T]):-
    eslista(T).