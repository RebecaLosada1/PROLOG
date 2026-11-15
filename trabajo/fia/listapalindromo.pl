invertir([],[]).
invertir([H|T],R):-
    invertir(T,R1),
    concatenar(R1,[H],R).

concatenar([],L,L).
concatenar([X|L1],L2,[X|L3]):-
    concatenar(L1,L2,L3).

palindromo([]).
palindromo([H|T]):-
    invertir([H|T],[H|T]).