% jockey(Nombre, Estatura en Cms, Peso en Kgs).
jockey(valdivieso, 155, 52).
jockey(leguisamo, 161, 49).
jockey(lezcano, 149, 50).
jockey(baratucci, 153, 55).  
jockey(falero, 157, 52).

% representa(Jockey, Caballeria).
representa(valdivieso, el_tute).
representa(falero, el_tute).
representa(lezcano, las_hormigas).
representa(baratucci, el_charabon).
representa(leguisamo, el_charabon).

% caballo(Nombre).
caballo(botafogo).
caballo(old_man).
caballo(energica).
caballo(mat_boy).
caballo(yatasto).

% preferencia(Caballo, Jockey).

preferencia(botafogo, Jockey) :-
    jockey(Jockey, _, Peso),
    Peso < 52.
preferencia(botafogo, baratucci).

preferencia(old_man, Jockey) :-
    jockey(Jockey, _, _),
    atom_length(Jockey, Letras),
    Letras > 7.

preferencia(energica, Jockey) :-
    jockey(Jockey, _, _),
    not(preferencia(botafogo, Jockey)).

preferencia(mat_boy, Jockey) :-
    jockey(Jockey, Altura, _),
    Altura > 170.

% gano

gano(botafogo, gran_premio_nacional).
gano(botafogo, gran_premio_republica).
gano(old_man, gran_premio_republica).
gano(old_man, palermo_de_oro).
gano(mat_boy, gran_premio_criadores).

% 2
prefierenMasDeUno(Caballo) :-
    distinct(
        Caballo,
        (preferencia(Caballo, UnJockey),
        preferencia(Caballo, OtroJockey),
        UnJockey \= OtroJockey)
    ).    


% 3
caballeria(Caballeria):-
  distinct(Caballeria, representa(_, Caballeria)).


aborrece(Caballo, Caballeria) :-
    caballo(Caballo),
    caballeria(Caballeria),
    not((
        representa(Jockey, Caballeria),
        preferencia(Caballo, Jockey)
    )).


% 4
premiosImportantes(gran_premio_nacional).
premiosImportantes(gran_premio_republica).

ganoPremioImportante(Caballo) :-
    gano(Caballo, Premio),
    premiosImportantes(Premio).

piolines(Jockey) :-
    jockey(Jockey, _, _),
    forall(ganoPremioImportante(Caballo), preferencia(Caballo, Jockey)).


% 5
ganoApuesta(ganador(Caballo), Resultado) :-
    salioPrimero(Caballo, Resultado).

ganoApuesta(segundo(Caballo), Resultado) :-
    salioPrimero(Caballo, Resultado).

ganoApuesta(segundo(Caballo), Resultado) :-
    salioSegundo(Caballo, Resultado).

ganoApuesta(exacta(Caballo1, Caballo2), Resultado) :-
    salioPrimero(Caballo1, Resultado),
    salioSegundo(Caballo2, Resultado).

ganoApuesta(imperfecta(Caballo1, Caballo2),Resultado) :-
    salioPrimero(Caballo1, Resultado), 
    salioSegundo(Caballo2, Resultado).

ganoApuesta(imperfecta(Caballo1, Caballo2),Resultado):-
    salioPrimero(Caballo2, Resultado), 
    salioSegundo(Caballo1, Resultado).

salioPrimero(Caballo, [Caballo|_]).
salioSegundo(Caballo, [_, Caballo |_]).


% 6
crin(botafogo, tordo).
crin(mat_boy, palomino).
crin(yatasto, pinto).
crin(old_man, alazan).
crin(energica, ratonero).

color(tordo, negro).
color(alazan, marron).
color(ratonero, gris).
color(ratonero, negro).
color(palomino, marron).
color(palomino, blanco).
color(pinto, blanco).
color(pinto, marron).

tieneColor(Caballo, Color) :-
    crin(Caballo, Crin),
    color(Crin, Color).

puedeComprar(Color, [PrimerCaballo | RestoCaballos]) :-
    findall(Caballo, tieneColor(Caballo, Color), Candidatos),
    crearGrupos(Candidatos, [PrimerCaballo | RestoCaballos]).

crearGrupos([], []).

crearGrupos([Candidato | Resto], [Candidato | Grupo]) :-
    crearGrupos(Resto, Grupo).

crearGrupos([_| Resto], Grupo) :-
    crearGrupos(Resto, Grupo).

    




