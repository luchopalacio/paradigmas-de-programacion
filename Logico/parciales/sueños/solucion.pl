% 1
cree(gabriel, campanita).
cree(gabriel, mago_de_oz).
cree(gabriel, cavenaghi).

cree(juan, conejo_de_pascua).

cree(macarena, campanita).
cree(macarena, reyes_magos).
cree(macarena, mago_capria).

suenio(gabriel, loteria([5,9])).
suenio(gabriel, futbolista(arsenal)).

suenio(juan, cantante(100000)).

suenio(macarena, cantante(10000)).

% 2

equipoChico(arsenal).
equipoChico(aldosivi).

dificultadSuenio(cantante(Cantidad), 6) :-
    Cantidad > 500000.

dificultadSuenio(cantante(Cantidad), 4) :-
    Cantidad =< 500000.

dificultadSuenio(loteria(NumerosApostados), Dificultad) :-
    length(NumerosApostados, Cantidad),
    Dificultad is Cantidad * 10.

dificultadSuenio(futbolista(Equipo), 3) :-
    equipoChico(Equipo).

dificultadSuenio(futbolista(Equipo), 16) :-
    not(equipoChico(Equipo)).

dificultadTotal([], 0).

dificultadTotal([Dificultad | RestoDificultades], DificultadTotal) :-
    dificultadTotal(RestoDificultades, DificultadParcial),
    DificultadTotal is Dificultad + DificultadParcial.

esAmbiciosa(Persona) :-
    suenio(Persona, _),
    findall(Dificultad, 
        (suenio(Persona, Suenio), dificultadSuenio(Suenio, Dificultad)),
        Dificultades
    ),
    dificultadTotal(Dificultades, DificultadTotal),
    DificultadTotal > 20.
    
% 3

tieneQuimica(Persona, campanita) :-
    cree(Persona, campanita),
    suenio(Persona, Suenio),
    dificultadSuenio(Suenio, Dificultad),
    Dificultad < 5.

tieneQuimica(Persona, Personaje) :-
    cree(Persona, Personaje),
    Personaje \= campanita,
    forall(suenio(Persona, Suenio), esPuro(Suenio)),
    not(esAmbiciosa(Persona)).

esPuro(futbolista(_)).

esPuro(cantante(Discos)) :-
    Discos < 200000.

% 4

amigo(campanita, reyes_magos).
amigo(campanita, conejo_de_pascua).
amigo(conejo_de_pascua, cavenaghi).

estaEnfermo(campanita).
estaEnfermo(conejo_de_pascua).
estaEnfermo(reyes_magos).

estaDisponible(Personaje) :-
    not(estaEnfermo(Personaje)).

estaDisponible(Personaje) :-
    personajeBackup(Personaje, Backup),
    not(estaEnfermo(Backup)).

personajeBackup(Personaje, Backup) :-
    amigo(Personaje, Backup).

personajeBackup(Personaje, Backup) :-
    amigo(Personaje, Intermedio),
    personajeBackup(Intermedio, Backup).

% predicado principal
puedeAlegrar(Personaje, Persona) :-
    suenio(Persona, _),
    tieneQuimica(Persona, Personaje),
    estaDisponible(Personaje).