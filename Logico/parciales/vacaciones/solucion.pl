% vacacionaEn(Persona, Lugar).

vacacionaEn(dodain, villa_pehuenia).
vacacionaEn(dodain, san_martin_de_los_andes).
vacacionaEn(dodain, esquel).
vacacionaEn(dodain, sarmiento).
vacacionaEn(dodain, camarones).
vacacionaEn(dodain, playas_doradas).

vacacionaEn(alf, bariloche).
vacacionaEn(alf, san_martin_de_los_andes).
vacacionaEn(alf, el_bolson).

vacacionaEn(nico, mar_del_plata).

vacacionaEn(vale, calafate).
vacacionaEn(vale, el_bolson).

vacacionaEn(martu, Destino) :-
    vacacionaEn(nico, Destino).

vacacionaEn(martu, Destino) :-
    vacacionaEn(alf, Destino).

% 2
atraccion(esquel, parque_nacional(los_alerces)).
atraccion(esquel, excursion(trochita)).
atraccion(esquel, excursion(trevelin)).
atraccion(villa_pehuenia, cerro(batea_mahuida, 2000)).
atraccion(villa_pehuenia, cuerpo_de_agua(moquehue, pescable, 14)).
atraccion(villa_pehuenia, cuerpo_de_agua(alumine, pescable, 19)).

esCopada(cerro(_, Altura)) :-
    Altura > 2000.

esCopada(cuerpo_de_agua(_, pescable, _)).

esCopada(cuerpo_de_agua(_, _, Temperatura)) :-
    Temperatura > 20.

esCopada(playa(Diferencia)) :-
    Diferencia < 5.

esCopada(excursion(Nombre)) :-
    atom_length(Nombre, Letras),
    Letras > 7.

esCopada(parque_nacional(_)).
   
tieneUnaAtraccionCopada(Lugar) :-
    atraccion(Lugar, Atraccion),
    esCopada(Atraccion).

vacacionesCopadas(Persona) :-
    vacacionaEn(Persona, _),
    forall(
            vacacionaEn(Persona, Lugar), 
            tieneUnaAtraccionCopada(Lugar)
        ). 


% 3
persona(Persona) :-
    distinct(Persona, vacacionaEn(Persona, _)).

seCruzaron(Persona1, Persona2) :-
    vacacionaEn(Persona1, Lugar),
    vacacionaEn(Persona2, Lugar),
    Persona1 \= Persona2.

noSeCruzaron(Persona1, Persona2) :-
    persona(Persona1),
    persona(Persona2),
    Persona1 \= Persona2,
    not(seCruzaron(Persona1, Persona2)).

% 4

costo(sarmiento, 100).
costo(esquel, 150).
costo(san_martin_de_los_andes, 150).
costo(villa_pehuenia, 180).
costo(bariloche, 140).
costo(calafate, 240).
costo(el_bolson, 145).
costo(mar_del_plata, 140).
costo(playas_doradas, 170).
costo(camarones, 135).

lugarGasolero(Lugar) :-
    costo(Lugar, Costo),
    Costo < 160.

vacacionesGasoleras(Persona) :-
    persona(Persona),
    forall(
        vacacionaEn(Persona, Lugar), 
        lugarGasolero(Lugar)
        ).

% 5
extraer(Cabeza, [Cabeza | Cola], Cola).
extraer(Elemento, [Cabeza | Cola], [Cabeza | Resto]) :-
    extraer(Elemento, Cola, Resto).

armarItinerario([], []).
armarItinerario(Lugares, [LugarSeleccionado | RestoItinerario]) :-
    extraer(LugarSeleccionado, Lugares, LugaresRestantes),
    armarItinerario(LugaresRestantes, RestoItinerario).

itinerarioPosible(Persona, Itinerario) :-
    persona(Persona),
    findall(Lugar, vacacionaEn(Persona, Lugar), Lugares),
    armarItinerario(Lugares, Itinerario).

