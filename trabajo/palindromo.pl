palindromo([]).
palindromo([_]).
palindromo([H|T]):-
    invertir([H|T],L1),
    [H|T] == L1.

invertir([],[]).
invertir([H|T],L1):-
    invertir(T,T1),
    concatenar(T1,[H],L1).

concatenar([],L,L).
concatenar([X|L1],L2,[X|L3]):-
    concatenar(L1,L2,L3).