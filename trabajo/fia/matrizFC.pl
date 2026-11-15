listaCeros(0,[]).
listaCeros(N,L):-
    N > 0,
    N1 is N-1,
    listaCeros(N1,L1),
    concatenar([0],L1,L).

concatenar([],L,L).
concatenar([X|L1],L2,[X|L3]):-
    concatenar(L1,L2,L3).

matrizCeros(Filas,Columnas,L):-
    Filas > 0,
    listaCeros(Columnas, L1),
    Filas1 is Filas -1,
    matrizCeros(Filas1, Columnas,L).