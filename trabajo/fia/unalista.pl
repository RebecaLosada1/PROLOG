unalista([],[]).
unalista([H|T],[H|L]):-
    \+ eslista(H),
    unalista(T,L),
    !.
unalista([H|T],L):-
    eslista(H),
    unalista(H,L1),
    unalista(T,L2),
    !,
    concatenar(L1,L2,L).

eslista([]).
eslista([_|T]):-
    eslista(T).

concatenar([],L,L).
concatenar([X|L1], L2, [X|L3]):-
    concatenar(L1,L2,L3).
