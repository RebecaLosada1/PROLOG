suma_lista([],0).
suma_lista([H|T],S):-
    suma_lista(T,S1),
    S is S1 + H.

producto_lista([],1).
producto_lista([H|T],PR):-
    producto_lista(T,PR1),
    PR is PR1*H.