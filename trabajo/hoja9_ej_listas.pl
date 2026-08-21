%optimización ejercicios corte para que no siga buscando más
% soluciones cuando ya ha encontrado la que buscaba
%ej1 sumar2en2
sumar2en2([],[]):-!.
sumar2en2([X],[X]):-!.
sumar2en2([H1,H2|T],L):-
    H is H1+H2,
    sumar2en2(T,L1),
    concatenar([H],L1,L), !.

concatenar([],L,L).
concatenar([X|L1],L2,[X|L3]):-
    concatenar(L1,L2,L3).

%ej2 pasar un numero decimal a binario
dec_bin(0,[]):-!.
dec_bin(X,L):-
    X>0,
    X1 is X // 2,
    L1 is X mod 2,
    dec_bin(X1,L2),
    concatenar(L2,[L1],L),
    !.

%ej3 contar las veces que aparece un elemento en la lista.
contar(X,[],0):-!.
contar(X,[H|T],R):-
    X \= H,
    contar(X,T,R),
    !.
contar(X,[X|T],R):-
    contar(X,T,R1),
    R is R1 +1.

%ej4 decir si una lista tiene todos sus elementos iguales
todos_iguales([]):-!.
todos_iguales([X]):-!.
todos_iguales([X1,X1|T]):-
    todos_iguales([X1|T]).

%ej5 transformar un numero natural en una lista de sus cifras
cifras_lista(X,[X]):-
    X < 10,
    !.
cifras_lista(X,L):-
    X >= 10,
    L1 is X mod 10,
    L2 is X // 10,
    cifras_lista(L2,L3),
    concatenar(L3,[L1],L).

%ej6 rotar una lista una posicion a la derecha
rotar_derecha([],[]):-!.
rotar_derecha([X],[X]):-!.
rotar_derecha([H|T],R):-
    ultimo([H|T],L),
    primeros([H|T], P),
    concatenar([L],P,R),
    !.

%ejercicio auxiliar primeros
primeros([X],[]).
primeros([H|T], L):-
    primeros(T,L1),
    concatenar([H],L1, L).
%ejercicio auxiliar ultimo
ultimo(X,[X]).
ultimo(X,[H|T]):-
    ultimo(X,T), !.

%ej7 rotar una lista n posiciones a la derecha
rotar_derecha_posiciones([],_,[]):-!.
rotar_derecha_posiciones([X],_,[X]):-!.
rotar_derecha_posiciones([H|T],N,K):-
    N > 0,
    rotar_derecha([H|T],R),
    N1 is N-1,
    rotar_derecha_posiciones(R,N1,K),!.

%ej8 construir una lista con un elemento repetido N veces
repetir(X,0,[]):-!.
repetir(X,N,R):-
    N>0,
    N1 is N-1,
    repetir(X,N1,X1),
    concatenar([X],X1,R), !.

%ej9 ejercicio sobre not
bueno(juanluis).
bueno(francisco).
caro(juanluis).
razonable(Restaurante):-not(caro(Restaurante)).

