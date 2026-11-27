vuelo('ARG845', 30, [
    escala(rosario, 0),
    tramo(2),
    escala(buenosAires, 0)
]).

vuelo('MH101', 95, [
    escala(kualaLumpur, 0),
    tramo(9),
    escala(capeTown, 2),
    tramo(15),
    escala(buenosAires, 0)
]).

vuelo('DLH470', 60, [
    escala(berlin, 0),
    tramo(9),
    escala(washington, 2),
    tramo(2),
    escala(nuevaYork, 0)
]).

vuelo('AAL1803', 250, [
    escala(nuevaYork, 0),
    tramo(1),
    escala(washington, 2),
    tramo(3),
    escala(ottawa, 3),
    tramo(15),
    escala(londres, 4),
    tramo(1),
    escala(paris, 0)
]).

vuelo('BLE849', 175, [
    escala(paris, 0),
    tramo(2),
    escala(berlin, 1),
    tramo(3),
    escala(kiev, 2),
    tramo(2),
    escala(moscu, 4),
    tramo(5),
    escala(seul, 2),
    tramo(3),
    escala(tokyo, 0)
]).

vuelo('NPO556', 150, [
    escala(kiev, 0),
    tramo(1),
    escala(moscu, 3),
    tramo(5),
    escala(nuevaDelhi, 6),
    tramo(2),
    escala(hongKong, 4),
    tramo(2),
    escala(shanghai, 5),
    tramo(3),
    escala(tokyo, 0)
]).

vuelo('DSM3450', 75, [
    escala(santiagoDeChile, 0),
    tramo(1),
    escala(buenosAires, 2),
    tramo(7),
    escala(washington, 4),
    tramo(15),
    escala(berlin, 3),
    tramo(15),
    escala(tokyo, 0)
]).

% vuelo(Codigo de vuelo, capacidad en toneladas, [lista de destinos]).
% lista de destinos: escala(ciudad, tiempo de espera), tramo(tiempo en vuelo)


% 1

% predicado recursivo auxiliar:
% caso base
sumarHoras([], 0).

% caso escalas
sumarHoras([escala(_, Horas)|Resto], TiempoTotal) :-
    sumarHoras(Resto, TiempoRestante),
    TiempoTotal is Horas + TiempoRestante.

% caso tramos
sumarHoras([tramo(Horas)|Resto], TiempoTotal):-
    sumarHoras(Resto, TiempoRestante),
    TiempoTotal is Horas + TiempoRestante.

% predicado principal
tiempoTotalVuelo(Vuelo, TiempoTotal) :-
    vuelo(Vuelo, _, Destinos),
    sumarHoras(Destinos, TiempoTotal).

% 2

escalaAburrida(Vuelo, Ciudad) :-
    vuelo(Vuelo, _, Destinos),
    member(escala(Ciudad, Horas), Destinos),
    Horas > 3.

% 3

ciudadesAburridas(Vuelo, Ciudades) :-
    findall(Ciudad, escalaAburrida(Vuelo, Ciudad), Ciudades).

% 4

horasEnElAire([], 0).

horasEnElAire([tramo(Horas)|Resto], HorasTotales) :-
    horasEnElAire(Resto, HorasRestantes),
    HorasTotales is Horas + HorasRestantes.

horasEnElAire([escala(_, _)|Resto], TiempoTotal) :-  % ignora las escalas
    horasEnElAire(Resto, TiempoTotal).      

vueloLargo(Vuelo) :-
    vuelo(Vuelo, _, Destinos),
    horasEnElAire(Destinos, HorasAire),
    HorasAire >= 10.
   
% 5

escalaDeVuelo(Vuelo, Ciudad) :-
    vuelo(Vuelo, _, Destinos),
    member(escala(Ciudad, _), Destinos).

conectados(Vuelo, OtroVuelo) :-
    escalaDeVuelo(Vuelo, Ciudad),
    escalaDeVuelo(OtroVuelo, Ciudad),
    Vuelo \= OtroVuelo.

% 6
bandaDeTres(Vuelo1, Vuelo2, Vuelo3) :-
    conectados(Vuelo1, Vuelo2),
    conectados(Vuelo2, Vuelo3),
    Vuelo1 \= Vuelo3.

% 7

% Auxiliar para quedarnos solo con los nombres de las ciudades
ciudadesDeVuelo([], []).
ciudadesDeVuelo([escala(Ciudad, _)|Resto], [Ciudad|RestoCiudades]) :-
    ciudadesDeVuelo(Resto, RestoCiudades).
ciudadesDeVuelo([tramo(_)|Resto], RestoCiudades) :-
    ciudadesDeVuelo(Resto, RestoCiudades).

% Predicado principal
distanciaEnEscalas(Ciudad1, Ciudad2, Distancia) :-
    vuelo(_, _, Destinos),
    ciudadesDeVuelo(Destinos, Ciudades),
    nth1(Pos1, Ciudades, Ciudad1),
    nth1(Pos2, Ciudades, Ciudad2),
    Ciudad1 \= Ciudad2,
    Distancia is abs(Pos1 - Pos2).

% 8
vueloLento(Vuelo) :-
    vuelo(Vuelo, _, Destinos),
    not(vueloLargo(Vuelo)),
    forall(member(escala(Ciudad, _), Destinos), escalaAburrida(Vuelo, Ciudad)).

