%apilar las c
mueve(q0, c, [z], q1, [c,z]).
mueve(q1, c, [c|H], q1, [c,c|H]).

%meter el bloque abba
mueve(q1, a, [c|H], q2, [c|H]).
mueve(q2, b, [c|H], q3, [c|H]).
mueve(q3, b, [c|H], q4, [c|H]).
mueve(q4, a, [c|H], q5, H).

% Si quedan c en la pila, comienza otro bloque
mueve(q5, a, [c|H], q2, [c|H]).

% Si ya no quedan c, puede comenzar el sufijo ab
mueve(q5, a, [z], q6, [z]).
mueve(q6, b, [z], q7, [z]).

% Primera posibilidad: c^n (abba)^n
transita(q4, [], [z], qf, [z]).

% Segunda posibilidad: c^n (abba)^n ab
transita(q7, [], [z], qf, [z]).

transita(Qi, [X|Y], M, Qf, N) :-
    mueve(Qi, X, M, Qaux, Maux),
    transita(Qaux, Y, Maux, Qf, N).

acepta(X, Resultado) :- transita(q0, X, [z], Qf, H), Qf = qf, H = [z], !, Resultado is 1.
acepta(_, 0).