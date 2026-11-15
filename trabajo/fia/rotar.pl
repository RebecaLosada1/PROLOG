rotar([X|T],0,[X|T]).
rotar([H|T],N,R):-
    N > 0,
    N1 is N - 1,
    concatenar(T,[H],R1),
    rotar(R1,N1,R).

concatenar([],L,L).
concatenar([X|L1],L2,[X|L3]):-
    concatenar(L1,L2,L3).