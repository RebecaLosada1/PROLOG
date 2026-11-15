redcad([],[]).
redcad([X|L],[X,N|R]):-
    contarconsecutivos(X,[X|L],N),
    borrarconsecutivos(X,L,L2),
    redcad(L2,R).

contarconsecutivos(X,[],0).
contarconsecutivos(X,[Y|L],0):-
    X\=Y.
contarconsecutivos(X,[X|L],N):-
    contarconsecutivos(X,L,N1),
    N is N1+1.

borrarconsecutivos(X,[],[]).
borrarconsecutivos(X,[Y|L],[Y|L]):-
    X\=Y.
borrarconsecutivos(X,[X|L],L2):-
    borrarconsecutivos(X,L,L2). 