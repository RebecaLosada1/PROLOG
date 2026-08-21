fila(1, [1]) :- !.
fila(2, [1, 1]) :- !.
fila(X, L) :-
    X > 2,
    X1 is X - 1,
    fila(X1, L1),
    siguiente(L1, L_en_medio),
    L = [1 | L_en_medio], 
    !.

siguiente([_], [1]) :- !. 
siguiente([A, B | Resto], [Suma | Res]) :-
    Suma is A + B,
    siguiente([B | Resto], Res).