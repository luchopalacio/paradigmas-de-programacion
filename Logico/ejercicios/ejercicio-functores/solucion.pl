% codo(Color).
% canio(Color, Longitud).
% canilla(Tipo, Color, Ancho).

codo(rojo).

canio(rojo, 3).

canilla(triangular, rojo, 4).

% 1- 
precioPieza(codo(_), 5).

precioPieza(canio(_, Longitud), Precio) :-
    Precio is Longitud * 3.

precioPieza(canilla(triangular, _,_), 20).

precioPieza(canilla(Tipo, _, Ancho), 12) :-
    Tipo \= triangular, 
    Ancho =< 5.

precioPieza(canilla(Tipo,_,Ancho), 15) :-
    Tipo \= triangular, 
    Ancho > 5.

precioCanieria([], 0).

precioCanieria([Pieza|Resto], PrecioTotal) :-
    precioPieza(Pieza, PrecioPieza),
    precioCanieria(Resto, PrecioResto),
    PrecioTotal is PrecioPieza + PrecioResto.

% 2-

color(codo(Color), Color).
color(canio(Color, _), Color).
color(canilla(_, Color, _), Color).
color(extremo(_, Color), Color).

coloresCompatibles(Color, Color).
coloresCompatibles(azul, rojo).
coloresCompatibles(rojo, negro).

puedoEnchufar(Pieza1, Pieza2) :-
    colorDerecha(Pieza1, Color1), 
    colorIzquierda(Pieza2, Color2),
    coloresCompatibles(Color1, Color2).

% predicado para punto 5
puedoEnchufar(extremo(izquierdo, Color1), Pieza2) :-
    colorIzquierda(Pieza2, Color2),
    coloresCompatibles(Color1, Color2).

puedoEnchufar(Pieza1, extremo(derecho, Color2)) :-
    colorDerecha(Pieza1, Color1),
    coloresCompatibles(Color1, Color2).

% Predicado para obtener el color de una pieza a la izquierda (tanto para listas como para piezas individuales)
colorIzquierda(Pieza, Color) :-
    color(Pieza, Color).
    
colorIzquierda([PrimerPieza | _], Color) :-
    color(PrimerPieza, Color).

% Predicado recursivo auxiliar para obtener el ultimo elemento de una lista
ultimaPieza([Pieza], Pieza).

ultimaPieza([_|Piezas], Pieza) :-
    ultimaPieza(Piezas, Pieza).

% Predicado para obtener el color de una pieza a la derecha (tanto para listas como para piezas individuales)
colorDerecha(Pieza, Color) :-
    color(Pieza, Color).

colorDerecha(Canieria, Color) :-
    ultimaPieza(Canieria, Pieza),
    color(Pieza, Color).

% 4- 

canieriaBienArmada([Pieza1, Pieza2]) :-
    puedoEnchufar(Pieza1, Pieza2).

canieriaBienArmada([Pieza1, Pieza2 | Resto]) :-
    puedoEnchufar(Pieza1, Pieza2),
    canieriaBienArmada([Pieza2|Resto]).

% 7-

% predicados auxiliares
sacar(Pieza, [Pieza | Resto], Resto).

sacar(Pieza, [Otra | Resto], [Otra | RestoSinPieza]) :-
    sacar(Pieza, Resto, RestoSinPieza).

ordenar([],[]).

ordenar(Piezas, [Pieza | RestoOrdenado]) :-
    sacar(Pieza, Piezas, Resto),
    ordenar(Resto, RestoOrdenado).

% predicado principal
armarCanierias(Piezas, Canieria) :-
    ordenar(Piezas, Canieria),
    canieriaBienArmada(Canieria).
