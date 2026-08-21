borrar_repes([],[]).
borrar_repes([X],[X]).
borrar_repes([H1|T],T1):-
    contiene(H1,T),
    borrar_repes(T,T1).

borrar_repes([H|T],[H|T1]):-
    \+ contiene(H,T),
    borrar_repes(T,T1).

contiene(X,[X]).
contiene(X,[X|T]).
contiene(X,[H|T]):-
    contiene(X,T).