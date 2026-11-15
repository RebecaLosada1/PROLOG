valor(w1, 1).
valor(W, X) :- conectado(W, V), valor(V, X).
conectado(w2, w1).
conectado(w3, w2).

solve_traza(Meta) :- solve_traza(Meta, 1).

solve_traza(true, _) :- !.
solve_traza((A, B), N) :- !,
    solve_traza(A, N),
    solve_traza(B, N).
solve_traza(A, N) :-
    clause(A, B),
    N1 is N + 1,
    solve_traza(B, N1),
    tab(N), write(N), write(' '), write(A), nl.

solve_traza(true) :- !.
solve_traza((A, B)) :- !, solve_traza(A), solve_traza(B).
solve_traza(A) :-
    write('Call: '), write(A), nl,
    clause(A, B),
    solve_traza(B),
    write('Exit: '), write(B), nl.