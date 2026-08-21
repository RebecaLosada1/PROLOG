burbuja(Original,Ordenada):-
    burbuja_aux(Original,Nueva),
    !,
    burbuja(Nueva,Ordenada).

burbuja_aux([H1,H2|T1],[H2,H1|T1]):-
    H1 > H2.

burbuja_aux([H1|T],[H1|T1]):-
    burbuja_aux(T,T1).

burbuja(L,L).