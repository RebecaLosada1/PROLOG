aplanar([],[]).
aplanar([H|T],L):-
    eslista(H),
    aplanar(H,L1),
    aplanar(T,L2),
    !,
    concatenar(L1,L2,L).

aplanar([H|T],L):-
    \+ eslista(H),
    aplanar(T,L1),
    !,
    concatenar([H],L1,L).

eslista([]).
eslista([_|T]):-
    eslista(T).

concatenar([],L,L).
concatenar([X|L1],L2,[X|L3]):-
    concatenar(L1,L2,L3).