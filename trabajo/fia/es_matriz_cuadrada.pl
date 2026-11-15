es_matriz_cuad([],0).
es_matriz_cuad([H|T],N):-
    longitud([H|T],L),
    todas_longitud_l([H|T],L),
    N is L.

todas_longitud_l([],_).
todas_longitud_l([H|T],L):-
    longitud(H,L),
    todas_longitud_l(T,L).

longitud([],0).
longitud([H|T],N):-
    longitud(T,N1),
    N is N1 + 1.