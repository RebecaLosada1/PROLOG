conscad([],[]).
conscad([X,1],[X]).
conscad([X,Y|T],L):-
    anadirYveces(X,Y,R),
    conscad(T,L1),
    !,
    concatenar(R,L1,L). 

anadirYveces(X,0,[]).
anadirYveces(X,1,[X]).
anadirYveces(X,Y,R):-
    Y > 1,
    Y2 is Y-1,
    anadirYveces(X,Y2,R1),
    !,
    R = [X|R1].

concatenar([],L,L).
concatenar([X|L1], L2, [X|L3]):-
    concatenar(L1,L2,L3).