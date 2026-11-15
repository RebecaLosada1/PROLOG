mi_reverse([],[]).
mi_reverse([H|T], R):-
    mi_reverse(T,R1),
    concatenar(R1,[H],R).

concatenar([],L,L).
concatenar([X|L1], L2, [X|L3]):-
    concatenar(L1,L2,L3).
