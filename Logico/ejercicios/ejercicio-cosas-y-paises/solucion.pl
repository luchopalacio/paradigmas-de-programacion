tarea(basico,buscar(libro,jartum)).
tarea(basico,buscar(arbol,patras)).
tarea(basico,buscar(roca,telaviv)).
tarea(intermedio,buscar(arbol,sofia)).
tarea(intermedio,buscar(arbol,bucarest)).
tarea(avanzado,buscar(perro,bari)).
tarea(avanzado,buscar(flor,belgrado)).

nivelActual(pepe,basico).
nivelActual(lucy,intermedio).
nivelActual(juancho,avanzado).

idioma(alejandria,arabe).
idioma(jartum,arabe).
idioma(patras,griego).
idioma(telaviv,hebreo).
idioma(sofia,bulgaro).
idioma(bari,italiano).
idioma(bucarest,rumano).
idioma(belgrado,serbio).

habla(pepe,bulgaro).
habla(pepe,griego).
habla(pepe,italiano).
habla(juancho,arabe).
habla(juancho,griego).
habla(juancho,hebreo).
habla(lucy,griego).

capital(pepe,1200).
capital(lucy,3000).
capital(juancho,500).

% 1
destinoPosible(Participante, Ciudad) :-
    nivelActual(Participante, Nivel),
    tarea(Nivel, buscar(_, Ciudad)).

idiomaUtil(Nivel, Idioma) :-
    tarea(Nivel, buscar(_, Ciudad)),
    idioma(Ciudad, Idioma).

% 2

hablaIdiomaDeCiudad(Participante, Ciudad) :-
    habla(Participante, Idioma),
    idioma(Ciudad, Idioma).

excelenteCompaniero(Participante, OtroParticipante) :-
    nivelActual(Participante, _),
    nivelActual(OtroParticipante, _),
    Participante \= OtroParticipante,
    forall(destinoPosible(Participante, Ciudad), hablaIdiomaDeCiudad(OtroParticipante, Ciudad)).

% 3

vivo(perro).
vivo(arbol).
vivo(flor).

interesante(Nivel) :-
    tarea(Nivel, _),
    forall(tarea(Nivel, buscar(Cosa,_)), vivo(Cosa)).

interesante(Nivel) :-
    idiomaUtil(Nivel, italiano).

interesante(Nivel) :-
    tarea(Nivel, _),
    findall(Participante, nivelActual(Participante, Nivel), Participantes),
    sumaCapital(Participantes, CapitalTotal),
    CapitalTotal > 10000.

sumaCapital([], 0).

sumaCapital([Participante|Resto], CapitalTotal) :-
    capital(Participante, Capital),
    sumaCapital(Resto, CapitalParcial),
    CapitalTotal is Capital + CapitalParcial.

% 4 
complicado(Participante) :-
    not((
        destinoPosible(Participante, Ciudad), 
        hablaIdiomaDeCiudad(Participante, Ciudad)
        )).
%   forall(destinoPosible(Participante, Ciudad), not(hablaIdiomaDeCiudad(Participante, Ciudad))).

complicado(Participante) :-
    nivelActual(Participante, Nivel), 
    Nivel \= basico,                  
    capital(Participante, Capital),
    Capital < 1500.

complicado(Participante) :-
    nivelActual(Participante, basico),
    capital(Participante, Capital),
    Capital < 500.

% 5
homogeneo(Nivel) :-
    tarea(Nivel, _),
    findall(Cosa, tarea(Nivel, buscar(Cosa,_)), Cosas),
    todosSonIguales(Cosas).

todosSonIguales([UnaCosa]).

todosSonIguales([Cosa, OtraCosa | Resto]) :-
    Cosa = OtraCosa,
    todosSonIguales([OtraCosa|Resto]).
