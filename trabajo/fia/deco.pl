aplanar([],[]).
aplanar([H|T],L):-
    eslista(H),
    aplanar(H,H1),
    aplanar(T,H2),
    concatenar(H1,H2,L).

aplanar([H|T],[H|T2]):-
    aplanar(T,T2).


concatenar([],L,L).
concatenar([X|L1],L2,[X|L3]):-
    concatenar(L1,L2,L3).


eslista([]).
eslista([_|T]):-
    eslista(T).

minLista([X], X).
minLista([H|T], Min) :-
    minLista(T, M1),
    Min is min(H, M1).

calcularExamen(Lista, Min) :-
    aplanar(Lista, Plana),
    Plana \= [],
    minLista(Plana, Min).