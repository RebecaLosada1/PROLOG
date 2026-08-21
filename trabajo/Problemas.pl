%%%  Algoritmo backtracking con profundidad m�xima

% resolver (Id_Problema,PMax,Solucion)
resolver_pmax(Problema,PMax,[Eo|Solucion]) :-
	estado_inicial(Problema,Eo),
	resolver_pmax_aux(Problema,Eo,PMax,[Eo],Solucion).

% resolver(Id_Problema,Ei,NumPasos,Visitados,Solucion)
resolver_pmax_aux(Problema,En,_,_,[]) :-
	estado_final(Problema,En).

resolver_pmax_aux(Problema,Ei,NumPasos,Visitados,[En|Es]) :-
	NumPasos > 0,
	NumPasos1 is NumPasos-1,
	mover(Problema,Ei,En),
	no_esta(En,Visitados),
	resolver_pmax_aux(Problema,En,NumPasos1,[En|Visitados],Es).

no_esta(_,[]).
no_esta(X,[Y|Ys]) :-
	X \== Y,
	no_esta(X,Ys).

%ejercicio granjero, lobo, oveja y col cruzan río
estado_inicial(granjero, estado(izq,izq,izq,izq)).
estado_final(granjero, estado(der,der,der,der)).
opuesta(der,izq).
opuesta(izq,der).
seguro(estado(G, L, O, C)) :-
     \+ (L = O, G \= O),   % lobo y oveja no se quedan solos
     \+ (O = C, G \= O).   %col y oveja no se quedan solos


%el granjero cruza solo
mover(granjero,
      estado(G,  L,  O,  C),
      estado(G1, L,  O,  C)) :-
    opuesta(G, G1),
    seguro(estado(G1, L, O, C)).

%el granjero cruza con el lobo
mover(granjero,
      estado(G,  L,  O,  C),
      estado(G1, G1, O,  C)) :-
    L = G,               % el lobo está en el mismo lado que el granjero
    opuesta(G, G1),
    seguro(estado(G1, G1, O, C)).

%el granjero cruza con la oveja
mover(granjero,
      estado(G,  L,  O,  C),
      estado(G1, L,  G1, C)) :-
    O = G,               % la oveja está en el mismo lado que el granjero
    opuesta(G, G1),
    seguro(estado(G1, L, G1, C)).

%el granjero cruza con la col
mover(granjero,
      estado(G,  L,  O,  C),
      estado(G1, L,  O,  G1)) :-
    C = G,               % la col está en el mismo lado que el granjero
    opuesta(G, G1),
    seguro(estado(G1, L, O, G1)).

todas_soluciones :-
    resolver_pmax(granjero, 10, Sol),
    write(Sol), nl,
    fail.
todas_soluciones.
