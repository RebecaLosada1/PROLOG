%apilo las primeras a 
mueve(q0, a, [z], q1, [a,z]).
mueve(q1, a, [a|Resto], q1, [a,a|Resto]).

%apilo las b quitando las a y cuando no haya mas a meto las b
mueve(q1, b, [a|Resto], q2, Resto).
mueve(q2, b, [a|Resto], q2, Resto).
mueve(q2, b, [z], q3, [b,z]).
mueve(q3, b, [b|Resto], q3, [b,b|Resto]).

%apilo las c quitando las b
mueve(q3, c, [b|Resto], q4, Resto).
mueve(q4, c, [b|Resto], q4, Resto).

transita(q4, [], [z], qf, [z]) :- !. %con la cadena vacia y el fondo de la pila siempre
transita(Qi, [X|Y], Pila, QF, Paux):-
    mueve(Qi, X, Pila, Q1, Paux1),
    transita(Q1,Y,Paux1,QF,Paux).

acepta(Cadena,Resultado) :- transita(q0, Cadena, [z], QF, [z]), QF == qf, !, Resultado is 1.
acepta(_,0).