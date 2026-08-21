max_lista([X],X).
max_lista([H|T],MA):-
    max_lista(T,MA1),
    H =< MA1,
    MA = MA1,
    !.
max_lista([H|T],MA):-
    max_lista(T,MA1),
    H > MA1,
    MA = H,
    !.

min_lista([X],X).
min_lista([H|T],MI):-
    min_lista(T,MI1),
    H >= MI1,
    MI = MI1,
    !.
min_lista([H|T],MI):-
    min_lista(T,MI1),
    H < MI1,
    MI = H,
    !.