%transiciones
mueve(q0, a, q2).
mueve(q0, b, q1).
mueve(q1, a, q0).
mueve(q1, b, q3).
mueve(q2, a, q2).
mueve(q2, b, q3).
mueve(q3, a, q0).
mueve(q3, b, q3).

%funcionTransicion
funcionTransicion(Q, [], Q).
funcionTransicion(Q, [S|Resto],QF):-
    mueve(Q, S, Q1),
    funcionTransicion(Q1, Resto, QF).

acepta(Cadena)  :- funcionTransicion(q0, Cadena, q1).
rechaza(Cadena) :- \+ acepta(Cadena).