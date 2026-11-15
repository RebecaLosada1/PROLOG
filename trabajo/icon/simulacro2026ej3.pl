solve_pmax(Meta, Pmax) :-
    solve_traza_nivel_max(Meta, 0, Pmax).

solve_traza_nivel_max(true, _, _) :- !.

solve_traza_nivel_max((A,B), Prf, Pmax) :-
    !,
    Prf < Pmax,
    solve_traza_nivel_max(A, Prf, Pmax),
    solve_traza_nivel_max(B, Prf, Pmax).

solve_traza_nivel_max(A, _, _) :-
    predicate_property(A, built_in),
    !,
    call(A).

solve_traza_nivel_max(A, Prf, Pmax) :-
    !,
    Prf < Pmax,
    Prf1 is Prf+1,
    clause(A,B),
    solve_traza_nivel_max(B, Prf1, Pmax),
    Espacios is 3*Prf1,
    tab(Espacios),
    write(Prf1),
    tab(1),
    write(A),
    nl.