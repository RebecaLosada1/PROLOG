apila(q0, a, [z], q1, [a,z]).

apila(q0, b, [z], q1, [b,z]).

apila(q1, a, [z], q1, [a,z]).
apila(q1, b, [z], q1, [b,z]).
apila(q1, e, [z], q2, [z]).

apila(q2, a, [a|z], q2, z).
apila(q2, b, [b|z], q2, z).

transita(q2, [], [z], qf, [z]) :- !.
transita(Qi, [X|Y], R, Qf, T) :-
    apila(Qi, X, R, P, S),
    transita(P, Y, S, Qf, T).

acepta(X, Resultado):- (transita(q0, X, [z], Q, _), Q == qf -> Resultado = 1; Resultado = 0).