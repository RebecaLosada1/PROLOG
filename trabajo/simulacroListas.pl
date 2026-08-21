borrar_repes([],[]).
borrar_repes([H|Cola1], [H|Cola2]):-
    borrar(H,Cola1,R),
    !,
    borrar_repes(R,Cola2).

borrar(X,[],[]).
borrar(X,[H|T],[H|R1]):-
    H \= X,
    borrar(X,T,R1).
borrar(X,[X|T],R):-
    borrar(X,T,R).

fila(0,L):-false.

fila(1,[1]).

fila(X, F):-
  X > 1,
  X1 is X-1,
  fila(X1,FilaAnterior),
  funcionAux(FilaAnterior,FilaNueva),
  F = [1|FilaNueva].

funcionAux([X],[X]).
funcionAux([X,Y|Resto],[Suma|NuevoResto]):-
    Suma is X+Y,
    funcionAux([Y|Resto],NuevoResto).

unalista([],[]).
unalista([H|T],R):-
    eslista(H),
    !,
    unalista(H,R1),
    unalista(T,R2),
    concatenar(R1,R2,R).
unalista([H|T],R):-
    \+ eslista(H),
    unalista(T,R1),
    R = [H|R1].

eslista([]).
eslista([_|T]):-
    eslista(T).

concatenar([],L,L).
concatenar([X|L1], L2, [X|L3]):-
    concatenar(L1,L2,L3).