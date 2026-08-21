borrar_repes([],[]).
borrar_repes([H|T],R):-
    contiene(T,H),
    borrar_repes(T,R).

borrar_repes([H|T], [H|R1]) :-
    borrar_repes(T, R1).

contiene([X|_], X). 
contiene([_|T], X) :-
    contiene(T, X).
    