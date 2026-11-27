% distintos paises
paisContinente(argentina, americaDelSur).
paisContinente(bolivia, americaDelSur).
paisContinente(brasil, americaDelSur).
paisContinente(chile, americaDelSur).
paisContinente(ecuador, americaDelSur).
paisContinente(alemania, europa).
paisContinente(espania, europa).
paisContinente(francia, europa).
paisContinente(inglaterra, europa).
paisContinente(aral, asia).
paisContinente(china, asia).
paisContinente(gobi, asia).
paisContinente(india, asia).
paisContinente(iran, asia).

% países importantes
paisImportante(argentina).
paisImportante(kamchatka).
paisImportante(alemania).

% países limítrofes
limitrofes([argentina,brasil]).
limitrofes([bolivia,brasil]).
limitrofes([bolivia,argentina]).
limitrofes([argentina,chile]).
limitrofes([espania,francia]).
limitrofes([alemania,francia]).
limitrofes([nepal,india]).
limitrofes([china,india]).
limitrofes([nepal,china]).
limitrofes([afganistan,china]).
limitrofes([iran,afganistan]).

% distribución en el tablero 
ocupa(argentina, azul, 4).
ocupa(bolivia, rojo, 1).
ocupa(brasil, verde, 4).
ocupa(chile, negro, 3).
ocupa(ecuador, rojo, 2).
ocupa(alemania, azul, 3).
ocupa(espania, azul, 1).
ocupa(francia, azul, 1).
ocupa(inglaterra, azul, 2). 
ocupa(aral, negro, 2).
ocupa(china, verde, 1).
ocupa(gobi, verde, 2).
ocupa(india, rojo, 3).
ocupa(iran, verde, 1).

% continentes
continente(americaDelSur).
continente(europa).
continente(asia).

% objetivos
objetivo(rojo, ocuparContinente(asia)).
objetivo(azul, ocuparPaises([argentina, bolivia, francia, inglaterra, china])).
objetivo(verde, destruirJugador(rojo)).
objetivo(negro, ocuparContinente(europa)).


jugador(Jugador) :-
    ocupa(_, Jugador, _).

% 1
estaEnContinente(Jugador, Continente) :-
    ocupa(Pais, Jugador, _),
    paisContinente(Pais, Continente).

% 2
cantidadPaises(Jugador, CantidadPaises) :-
    jugador(Jugador),
    findall(Pais, ocupa(Pais, Jugador, _), Paises),
    length(Paises, CantidadPaises).

% 3
ocupaContinente(Jugador, Continente) :-
    jugador(Jugador),
    continente(Continente),
    forall(paisContinente(Pais, Continente), ocupa(Pais, Jugador, _)).

% 4

leFaltaOcupar(Jugador, Continente, Pais) :-
    paisContinente(Pais, Continente),
    not(ocupa(Pais, Jugador, _)).

leFaltaMucho(Jugador, Continente) :-
    jugador(Jugador),
    continente(Continente),
    findall(Pais, leFaltaOcupar(Jugador, Continente, Pais), Paises),
    length(Paises, Cantidad),
    Cantidad > 2.

% 5

sonLimitrofes(Pais, OtroPais) :-
    limitrofes([Pais, OtroPais]).

sonLimitrofes(Pais, OtroPais) :-
    limitrofes([OtroPais, Pais]).

% 6

esGroso(Jugador) :-
    jugador(Jugador),
    cumpleCondicion(Jugador).

cumpleCondicion(Jugador) :-
    forall(paisImportante(Pais), ocupa(Pais, Jugador, _)).

cumpleCondicion(Jugador) :-
    cantidadPaises(Jugador, CantidadPaises),
    CantidadPaises > 10.

cumpleCondicion(Jugador) :-
    cantidadEjercitos(Jugador, Ejercitos),
    Ejercitos > 50.

cantidadEjercitos(Jugador, Ejercitos) :-
    findall(Ejercito, ocupa(_, Jugador, Ejercito), ListaEjercitos),
    sumarLista(ListaEjercitos, Ejercitos).

sumarLista([], 0).

sumarLista([Ejercito|Resto], Ejercitos) :-
    sumarLista(Resto, AlgunosEjercitos),
    Ejercitos is Ejercito + AlgunosEjercitos.

% 7
estaEnElHorno(Pais) :-
    ocupa(Pais, Jugador, _),
    jugador(OtroJugador),
    OtroJugador \= Jugador,
    forall(sonLimitrofes(Pais, OtroPais), ocupa(OtroPais, OtroJugador, _)).

% 8

esCaotico(Continente) :-
    continente(Continente),
    findall(Jugador, estaEnContinente(Jugador, Continente), Jugadores),
    filtrarRepetidos(Jugadores, JugadoresFiltrados),
    length(JugadoresFiltrados, Cantidad),
    Cantidad > 3.

filtrarRepetidos([], []).

filtrarRepetidos([Elemento|Resto], Resultado) :-
    member(Elemento, Resto),
    filtrarRepetidos(Resto, Resultado).

filtrarRepetidos([Elemento|Resto], [Elemento|Resultado]) :-
    not(member(Elemento, Resto)),
    filtrarRepetidos(Resto, Resultado).

% 9
capoCannoniere(Jugador) :-
    jugador(Jugador),
    forall(jugador(OtroJugador), noTieneMasPaises(Jugador, OtroJugador)).

noTieneMasPaises(Jugador, OtroJugador) :-
    Jugador \= OtroJugador,
    cantidadPaises(Jugador, Cantidad),
    cantidadPaises(OtroJugador, OtraCantidad),
    Cantidad > OtraCantidad.

noTieneMasPaises(Jugador, Jugador).

% 10
ganadooor(Jugador) :-
    objetivo(Jugador, Objetivo),
    cumplioObjetivo(Jugador, Objetivo).

cumplioObjetivo(Jugador, ocuparContinente(Continente)) :-
    ocupaContinente(Jugador, Continente).

cumplioObjetivo(_, destruirJugador(JugadorDestruido)) :-
    not(ocupa(_, JugadorDestruido, _)).

cumplioObjetivo(Jugador, ocuparPaises(Paises)) :-
    forall(member(Pais, Paises), ocupa(Pais, Jugador, _)).
    

