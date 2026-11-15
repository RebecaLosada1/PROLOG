%   EJERCICIO 1

%apilar las c
mueve(q0, c, [z], q1, [c,z]).
mueve(q1, c, [c|Resto], q1, [c,c|Resto]).

%primer bloque abba
mueve(q1, a, [c|Resto], q2, Resto).
mueve(q2, b, Resto, q3, Resto).
mueve(q3, b, Resto, q4, Resto).
mueve(q4, a, Resto, q5, Resto).

%si hay mas c hay mas abba
mueve(q5, a, [c|Resto], q2, Resto).

%si no hay mas c puede tener bloque ab
mueve(q5, a, [z], q6, [z]).
mueve(q6, b, [z], q5, [z]).

transita(q5, [], [z], qf, [z]) :- !.
transita(Qi, [X|Y], P, QF, Paux) :-
    mueve(Qi, X, P, Q1, Paux1),
    transita(Q1,Y, Paux1, QF, Paux).

acepta(Cadena, Resultado) :- transita(q0, Cadena, [z], QF, [z]), QF == qf, !, Resultado is 1.
acepta(_,0).

%  EJERCICIO 2

solve_traza(Meta) :- solve_traza_nivel(Meta, 0).
solve_traza_nivel(true, _) :- !.

solve_traza_nivel((A, B), Prf) :- !,
    solve_traza_nivel(A, Prf),
    solve_traza_nivel(B, Prf).

solve_traza_nivel(A, _) :- predicate_property(A, built_in), !, call(A).
solve_traza_nivel(A, Prf) :- !,
    Prf1 is Prf + 1,
    clause(A, B),
    solve_traza_nivel(B, Prf1),
    Espacios is 3 * Prf1,
    tab(Espacios), write(Prf1), tab(1), write(A), nl.

%   EJERCICIO 3

solve_Pmax(A, Pmax) :- solve_traza_nivel_Pmax(A, 0, Pmax).
solve_traza_nivel_Pmax(true, _, _) :- !.

solve_traza_nivel_Pmax((A,B), Prf, Pmax) :- !, Prf < Pmax,
    solve_traza_nivel_Pmax(A, Prf, Pmax),
    solve_traza_nivel_Pmax(B, Prf, Pmax).

solve_traza_nivel_Pmax(A, _, _) :- predicate_property(A, built_in), !, call(A).
solve_traza_nivel_Pmax(A, Prf, Pmax) :- !, Prf < Pmax, Prf1 is Prf + 1,
    clause(A,B),
    solve_traza_nivel_Pmax(B, Prf1, Pmax),
    Espacios is 3 * Prf1,
    tab(Espacios), write(Prf1), tab(1), write(A), nl.
