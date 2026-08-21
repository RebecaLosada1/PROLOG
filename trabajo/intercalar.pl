intercalar([],[],[]).
intercalar([],[H|T],[H|T]).
intercalar([H|T],[],[H|T]).
intercalar([H1|T1],[H2|T2], I):-
    intercalar(T1,T2,I2),
    concatenar([H1],[H2],Aux),
    concatenar(Aux,I2,I).

concatenar([],L,L).
concatenar([X|L1],L2,[X|L3]):-
    concatenar(L1,L2,L3).