sumar2en2([],[]):-!.
sumar2en2([X],[X]):- !.
sumar2en2([X, Y | Z], L):-
    !,
    L = [A|B],
    A is X + Y,
    sumar2en2(Z,B).

dec_bin(0, []) :- !.
dec_bin(1, [1]) :- !.
dec_bin(X, L) :-
    X > 1,
    !,
    Resto is X mod 2, 
    Cociente is X // 2,
    dec_bin(Cociente, L1),
    concatenar(L1, [Resto], L).

concatenar([], L, L) :- !.
concatenar([X|L1], L2, [X|L3]) :-
    concatenar(L1, L2, L3).
