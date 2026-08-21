aplanar_n([H|T],0,[H|T]).
aplanar_n([],_,[]).
aplanar_n([H|T],N,R):-
    N > 0,
    eslista(H),
    N1 is N -1,
    aplanar_n(T,N1,R1),
    concatenar(H,R1,R).

aplanar_n([H|T],N,R):-
    N > 0,
    \+ eslista(H),
    aplanar_n(T,N,R1),
    concatenar([H],R1,R).

eslista([]).
eslista([_|T]):-
    eslista(T).

concatenar([],L,L).
concatenar([X|L1],L2,[X|L3]):-
    concatenar(L1,L2,L3).