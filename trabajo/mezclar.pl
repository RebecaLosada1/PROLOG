mezclar([],[],[]).
mezclar([],[H|T],[H|T]).
mezclar([H|T],[],[H|T]):-!.
mezclar([H|T],[H1|T1],[H|L]):-
    H =< H1,
    mezclar(T,[H1|T1],L),
    !.

mezclar([H|T],[H1|T1],[H1|L]):-
    H1 =< H,
    mezclar([H|T],T1,L),
    !.