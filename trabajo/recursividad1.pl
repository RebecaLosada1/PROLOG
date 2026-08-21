linea(a,b).
linea(b,c).
linea(c,d).
linea(b,d).

camino(X,Y):- linea(X,Y).
camino(X,Y):- linea(X,Z), camino(Z,Y).


%%%%%%%%%%%%%%%%E3
factorial(0, 1).

factorial(N, X) :-
    N > 0,           % Aseguramos que N sea positivo
    M is N - 1,      % Calculamos N - 1
    factorial(M, Y), % Llamada recursiva para obtener el factorial de M
    X is Y * N.      % El resultado final es Y multiplicado por N

%%%%%%%%%%%%%%E1
derecha_de(perro, bombilla).
derecha_de(lupa, perro).
derecha_de(casa, coche).
derecha_de(cafe, casa).
derecha_de(balanza, cafe).
derecha_de(llave, tortuga).
derecha_de(semaforo, llave).
derecha_de(martillo, semaforo).

encima_de(bombilla, coche).
encima_de(perro, casa).
encima_de(lupa, cafe).
encima_de(coche, tortuga).
encima_de(casa, llave).
encima_de(cafe, semaforo).
encima_de(balanza, martillo).
encima_de(semaforo, cuchara).
encima_de(cuchara, tenedor).

izquierda_de(X,Y):- derecha_de(Y,X).
debajo_de(X,Y):-encima_de(Y,X). %X esta debajo de Y


%%%%%%%%%%%%%%%%%%%%%E2
derecha(X,Y):- derecha_de(X,Y).
derecha(X,Y):- derecha_de(X,Z), derecha(Z,Y).



%%%%%%%%%%%%%%%%%%%%E4
enlace(a,b,3).
enlace(a,c,2).
enlace(c,d,4).
enlace(c,e,5).
enlace(e,f,6).
enlace(e,g,3).
enlace(g,h,7).

ruta(X,Y,Z):-enlace(X,Y,Z).
ruta(X,Y,Z):-enlace(X,Y,Z), ruta(X,Y,Z).
