sin([],[]).
sin([X],[X]).
sin([X,X|T],Res):-
    sin([X|T],Res).

sin([X,Y|T],[X|Res]):-
    X \= Y,
    sin([Y|T],Res).