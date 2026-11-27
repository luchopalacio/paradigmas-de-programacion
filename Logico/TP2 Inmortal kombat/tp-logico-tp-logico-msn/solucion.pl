% La solución va acá. Éxitos!

% PUNTO 1

% LUCHADORES
luchador(mora).
luchador(tomi).
luchador(vale).
luchador(mati).
luchador(facu).
luchador(fede).

% DISCIPLINAS
% entrena(Luchador, Disciplina).
% piso(Disciplina, Cinturon) | parado(Disciplina)

entrena(mora, piso(jiu_jitsu, violeta)).
entrena(mora, parado(muay_thai)).

entrena(tomi, parado(muay_thai)).
entrena(tomi, parado(boxeo)).

entrena(vale, piso(judo, marron)).
entrena(vale, parado(kickboxing)).

entrena(mati, piso(sambo, negro)).

entrena(facu, parado(muay_thai)).
entrena(facu, parado(boxeo)).
entrena(facu, parado(kickboxing)).

% un luchador con cinturon violeta en jiu jitsu se considera tambien cinturon negro en judo
entrena(Luchador, piso(judo, negro)) :-
    entrena(Luchador, piso(jiu_jitsu, violeta)).


% sabe(Luchador, Tecnica).
% Tecnicas:
% piso(Nombre, Posicion, Segundos)
% golpe(Nombre, Zona, Potencia)
% lance(Nombre, Categoria, Puntos)

% Mora
sabe(mora, piso(triangulo, guardia, 4)).
sabe(mora, piso(armlock, montada, 7)).
sabe(mora, golpe(rodillazo, cuerpo, 6)).
sabe(mora, golpe(patada, cabeza, 9)).

% Tomi
sabe(tomi, golpe(codazo, cabeza, 9)).
sabe(tomi, golpe(gancho, cabeza, 6)).
sabe(tomi, golpe(directo, cuerpo, 7)).
sabe(tomi, piso(mataleon, espalda, 8)).

% Vale
sabe(vale, piso(estrangulacion, espalda, 3)).
sabe(vale, golpe(patada, pierna, 7)).
sabe(vale, golpe(cruzado, cabeza, 9)).
sabe(vale, lance(o_soto_gari, proyeccion, 9)).
sabe(vale, lance(ippon_seoi_nage, tackle, 6)).

% Mati
sabe(mati, piso(botita, guardia, 3)).
sabe(mati, piso(triangulo, guardia, 4)).
sabe(mati, piso(mataleon, espalda, 5)).
sabe(mati, piso(llave_de_brazo, espalda, 2)).
sabe(mati, piso(llave_de_brazo, montada, 4)).
sabe(mati, piso(llave_de_rodilla, montada, 5)).

% Facu
sabe(facu, golpe(directo, cabeza, 9)).
sabe(facu, golpe(gancho, cabeza, 8)).
sabe(facu, golpe(patada, cabeza, 10)).

% nos dice si una tecnica es de piso o parado
tipoTecnica(piso(_, _, _), piso).
tipoTecnica(golpe(_, _, _), parado).
tipoTecnica(lance(_, _, _), parado).

/*
No se agregaron hechos a los predicados entrena/2 ni sabe/2 para el luchador fede ni tampoco se escribieron hechos para especificar que
tecnicas no saben los demas luchadores. Esto se debe al principio de universo cerrado que asume que todo lo que no esta explicitamente 
definido en la base de conocimientos se considera falso. Por lo tanto, no es necesario escribir algo como "entrena(fede, ninguna)", al 
consultar entrena(fede, Disciplina), prolog nos devolvera false porque no tiene herramientas para probar que sea verdadero.
Se agrego el hecho luchador(fede) unicamente para que se reconozca su existencia como individuo dentro del universo del problema
*/

% PUNTO 2

% dado un luchador y un tipo de disciplina devuelve true si el luchador entrena alguna disciplina de ese tipo
entrenaTipo(Luchador, piso) :-
    entrena(Luchador, piso(_, _)).

entrenaTipo(Luchador, parado) :-
    entrena(Luchador, parado(_)).

% verifica si el luchador entrena alguna disciplina del mismo tipo que la tecnica que sabe
coincideTipoConDisciplina(Luchador, Tecnica) :-
    tipoTecnica(Tecnica, Tipo),
    entrenaTipo(Luchador, Tipo).

% determina si todas las tecnicas que sabe un luchador coinciden con el tipo de disciplina que entrena
esFielASuDisciplina(Luchador) :-
    luchador(Luchador),
    sabe(Luchador, _),
    forall(
        sabe(Luchador, Tecnica),
        coincideTipoConDisciplina(Luchador, Tecnica)
    ).


% PUNTO 3
esPicante(Luchador) :-
    luchador(Luchador),
    entrenaTipo(Luchador, parado),
    not(entrenaTipo(Luchador, piso)),
    forall(sabe(Luchador, Tecnica), tecnicaPicante(Tecnica)).

% Auxiliar para verificar que la técnica sea un golpe a la cabeza
tecnicaPicante(golpe(_, cabeza, _)).



% PUNTO 4
% predicado auxiliar para identificar luchadores que no sepan golpear
noSabeGolpear(Luchador) :-
    not(sabe(Luchador, golpe(_,_,_))).

noEntrenaParado(Luchador) :-
    not(entrenaTipo(Luchador, parado)).

esNavajaSuiza(Luchador):-
    luchador(Luchador),
    entrena(Luchador, piso(_, negro)),
    sabe(Luchador, piso(Tecnica, Posicion, _)),
    sabe(Luchador, piso(Tecnica, OtraPosicion, _)),
    Posicion \= OtraPosicion,
    noSabeGolpear(Luchador),
    noEntrenaParado(Luchador).


% PUNTO 5
esContundente(piso(_, _, Segundos)) :-
    Segundos =< 5.

esContundente(golpe(_, cabeza, Potencia)) :-
    Potencia >= 8.

esContundente(lance(_, _, Puntos)) :-
    Puntos >= 8.


% PUNTO 6

tieneUnPuntoFlojo(Luchador) :-
    sabe(Luchador, Tecnica),
    tipoTecnica(Tecnica, piso),
    not(esContundente(Tecnica)).



% PUNTO 7
esCertero(Luchador) :-
    luchador(Luchador),
    sabe(Luchador, _),
    forall(
        (sabe(Luchador, Tecnica), esContundente(Tecnica)),
        tipoTecnica(Tecnica, parado)
    ).


% PUNTO 8
esTemible(Luchador):-
    luchador(Luchador),
    sabe(Luchador, _),   
    forall(sabe(Luchador, Tecnica), esContundente(Tecnica)).


% PUNTO 9
comboPosible(Luchador, CapacidadMaxima, Combo) :-
    luchador(Luchador), 
    findall(Tecnica, sabe(Luchador, Tecnica), TecnicasDelLuchador),
    armarCombo(TecnicasDelLuchador, Combo),
    length(Combo, CantidadDeTecnicas),
    CantidadDeTecnicas =< CapacidadMaxima.

% Caso Base: Si ya no me quedan técnicas disponibles, el único combo posible es el vacío
armarCombo([], []).

% Caso Recursivo 1: Incluyo la técnica actual en mi combo
armarCombo([Tecnica | OtrasTecnicasDisponibles], [Tecnica | RestoDelCombo]) :-
    armarCombo(OtrasTecnicasDisponibles, RestoDelCombo).

% Caso Recursivo 2: Descarto la técnica actual (no la incluyo en el combo)
armarCombo([_ | OtrasTecnicasDisponibles], RestoDelCombo) :-
    armarCombo(OtrasTecnicasDisponibles, RestoDelCombo).


% ========= TESTS =========

% tests punto 1 
:- begin_tests(punto_1).

test(vale_entrena_judo) :-
    entrena(vale, piso(judo, marron)).

test(mora_es_equivalente_a_cinturon_negro_en_judo) :-
    entrena(mora, piso(judo, negro)).

:- end_tests(punto_1).


% tests punto 2
:- begin_tests(punto_2).

    %test individuales afirmativos
    test("luchador que es fiel a su disciplina", nondet) :-
        esFielASuDisciplina(vale).

    %test individuales negativos
    test("luchador que no es fiel a su disciplina", fail) :-
        esFielASuDisciplina(tomi).

    % test de inversibilidad exhaustivo
    test("luchadores fieles a su disciplina", set(Luchador = [vale, facu, mati, mora])) :-
        esFielASuDisciplina(Luchador).

:- end_tests(punto_2).

% tests punto 3
:- begin_tests(punto_3).

    %test individuales afirmativos
    test("luchador que es picante", nondet) :-
        esPicante(facu).

    %test individuales negativos
    test("luchador que no es picante") :-
        not(esPicante(tomi)),
        not(esPicante(mora)),
        not(esPicante(valen)).

    % Test de inversibilidad exhaustivo
    test(luchadores_picantes_son_solo_facu, set(Luchador = [facu])) :-
        esPicante(Luchador).

:- end_tests(punto_3).

% tests punto 4
:- begin_tests(punto_4).

    %test individuales afirmativos
    test("luchador que es navaja suiza", nondet) :-
        esNavajaSuiza(mati).

    %test individuales negativos
    test("luchador que no es navaja suiza", fail) :-
        esNavajaSuiza(mora).

    % Test de inversibilidad exhaustivo
    test("luchadores que son navaja suiza", set(Luchador = [mati])) :-
        esNavajaSuiza(Luchador).

:- end_tests(punto_4).

% tests punto 5
:- begin_tests(punto_5).

    %test individuales afirmativos
    test("es tecnica contundente") :-
        esContundente(piso(triangulo, guardia, 4)),
        esContundente(golpe(patada, cabeza, 9)),
        esContundente(lance(o_soto_gari, proyeccion, 9)).

    %test individuales negativos
    test("no es tecncia contundente") :-
        not(esContundente(piso(armlock, montada, 7))),
        not(esContundente(golpe(rodillazo, cuerpo, 6))),
        not(esContundente(golpe(gancho, cabeza, 6))),
        not(esContundente(lance(ippon_seoi_nage, tackle, 6))).

:- end_tests(punto_5).

% tests punto 6
:- begin_tests(punto_6).

    %test individuales afirmativos
    test("luchador que tiene un punto flojo", nondet) :-
        tieneUnPuntoFlojo(mora),
        tieneUnPuntoFlojo(tomi).

    %test individuales negativos
    test("luchador que no tiene un punto flojo") :-
        not(tieneUnPuntoFlojo(vale)),
        not(tieneUnPuntoFlojo(mati)),
        not(tieneUnPuntoFlojo(facu)).

    %test de inversibilidad exhaustivo
    test("luchadores que tienen un punto flojo", set(Luchador = [mora, tomi])) :-
        tieneUnPuntoFlojo(Luchador).

:- end_tests(punto_6).

% test punto 7
:- begin_tests(punto_7).

    %test individuales afirmativos
    test("es luchador certero", nondet) :-
        esCertero(tomi),
        esCertero(facu).

    % Tests individuales negativos
    test("no es luchador certero") :-
        not(esCertero(mora)),
        not(esCertero(vale)),
        not(esCertero(mati)).

    % Test de inversibilidad exhaustivo
    test(luchadores_certeros_son_tomi_y_facu, set(Luchador == [tomi, facu])) :-
        esCertero(Luchador).

:- end_tests(punto_7).


% test punto 8
:- begin_tests(punto_8).

    %test individuales afirmativos
    test("luchador que es temible", nondet) :-
        esTemible(mati), 
        esTemible(facu).

    %test individuales negativos
    test("luchador que no es temible") :-
        not(esTemible(mora)),
        not(esTemible(tomi)),
        not(esTemible(vale)).

    %test de inversibilidad exhaustivo
    test("luchadores que son temibles", set(Luchador=[mati, facu])) :-
        esTemible(Luchador).


:- end_tests(punto_8).

% test punto 9
:- begin_tests(punto_9).


    % Mati con una cantidad máxima de cero, el único combo posible es el combo vacío.
    test("Mati con maximo 0 solo tiene el combo vacio", set(Combo == [[]])) :-
        comboPosible(mati, 0, Combo).

    % Facu sabe tres técnicas, por lo que tiene 4 combos posibles de hasta una técnica.
    test("Facu tiene 4 combos posibles de hasta 1 tecnica") :-
        findall(Combo, comboPosible(facu, 1, Combo), Combos),
        length(Combos, 4).

    % Facu tiene 7 combos posibles de hasta dos técnicas.
    test("Facu tiene 7 combos posibles de hasta 2 tecnicas") :-
        findall(Combo, comboPosible(facu, 2, Combo), Combos),
        length(Combos, 7).

    % Facu tiene 8 combos posibles de hasta tres técnicas.
    test("Facu tiene 8 combos posibles de hasta 3 tecnicas") :-
        findall(Combo, comboPosible(facu, 3, Combo), Combos),
        length(Combos, 8).

    % Mati, que sabe seis técnicas, tiene 22 combos posibles de hasta dos técnicas.
    test("Mati tiene 22 combos posibles de hasta 2 tecnicas") :-
        findall(Combo, comboPosible(mati, 2, Combo), Combos),
        length(Combos, 22).

    % Test de inversibilidad para el parámetro Luchador
    % Comprobamos que para cualquier luchador, si el máximo es 0, el único combo es el vacío.
    test("Todos los luchadores pueden armar el combo vacio con maximo 0", set(Luchador == [mora, tomi, vale, mati, facu, fede])) :-
        comboPosible(Luchador, 0, []).

:- end_tests(punto_9).