%%%  Algoritmo backtracking con profundidad máxima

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


