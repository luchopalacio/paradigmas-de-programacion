puntajes(hernan,[3,5,8,6,9]).
puntajes(julio,[9,7,3,9,10,2]).
puntajes(ruben,[3,5,3,8,3]).
puntajes(roque,[7,10,10]).

quePuntaje(Jugador, Salto, Puntaje) :-
    puntajes(Jugador, Puntajes),
    nth1(Salto, Puntajes, Puntaje).

estaDescalificado(Jugador) :-
    puntajes(Jugador, Puntajes),
    length(Puntajes, CantidadSaltos),
    CantidadSaltos > 5.

sumaLista([], 0).

sumaLista([Cabeza|Cola], Suma) :-
    sumaLista(Cola, SumaResto),
    Suma is Cabeza + SumaResto.

tieneDosSaltosOptimos(Jugador) :-
    quePuntaje(Jugador, Salto1, Puntaje1),
    quePuntaje(Jugador, Salto2, Puntaje2),
    Salto1 < Salto2,       % se asegura que sean saltos distintos y no duplicar trabajo
    Puntaje1 >= 8,
    Puntaje2 >= 8.

tieneDosSaltosOptimosAlt(Jugador) :-
    puntajes(Jugador, Puntajes),
    findall(P, (member(P, Puntajes), P >= 8), BuenosPuntajes),
    length(BuenosPuntajes, Cantidad),
    Cantidad >= 2.

clasificoALaFinal(Jugador) :-
    not(estaDescalificado(Jugador)),
    puntajes(Jugador, Puntajes),
    sumaLista(Puntajes, Suma),
    Suma >= 28.

clasificoALaFinal(Jugador) :-
    not(estaDescalificado(Jugador)),
    tieneDosSaltosOptimos(Jugador).
