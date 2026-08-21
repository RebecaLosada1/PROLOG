contiene(X, [X|_]).
contiene(X, [H|T]) :-
    X \= H,
    contiene(X, T).

diferencia([], _, []).
diferencia([H|T], L2, D) :-
    contiene(H, L2), !,
    diferencia(T, L2, D).

diferencia([H|T], L2, [H|D]) :-
    \+ contiene(H, L2),
    diferencia(T, L2, D).

nointer(L1, L2, R) :-
    diferencia(L1, L2, D1),   % elementos solo en L1
    diferencia(L2, L1, D2),   % elementos solo en L2
    append(D1, D2, R).        % concatenar ambas diferencias
