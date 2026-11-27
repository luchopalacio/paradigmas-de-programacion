% Recorridos en GBA:
recorrido(17, gba(sur), mitre).
recorrido(24, gba(sur), belgrano).
recorrido(247, gba(sur), onsari).
recorrido(60, gba(norte), maipu).
recorrido(152, gba(norte), olivos).

% Recorridos en CABA:
recorrido(17, caba, santaFe).
recorrido(152, caba, santaFe).
recorrido(10, caba, santaFe).
recorrido(160, caba, medrano).
recorrido(24, caba, corrientes).

% 1
linea(Linea) :-
    recorrido(Linea, _, _).


puedenCombinarse(Linea1, Linea2) :-
    recorrido(Linea1, Zona, Calle),
    recorrido(Linea2, Zona, Calle),
    Linea1 \= Linea2.

% 2
pasaPorCaba(Linea) :-
    recorrido(Linea, caba, _).

pasaPorGba(Linea) :-
    recorrido(Linea, gba(_), _).

jurisdiccion(Linea, nacional) :-
    pasaPorCaba(Linea),
    pasaPorGba(Linea).

jurisdiccion(Linea, provincial(buenosAires)) :-
    pasaPorGba(Linea),
    not(pasaPorCaba(Linea)).

jurisdiccion(Linea, provincial(caba)) :-
    pasaPorCaba(Linea),
    not(pasaPorGba(Linea)).

% 3
cantidadDeLineasEnCalle(Zona, Calle, Cantidad) :-
    findall(Linea, recorrido(Linea, Zona, Calle), Lineas),
    length(Lineas, Cantidad).

calleMasTransitada(Zona, Calle) :-
    recorrido(_, Zona, Calle), 
    cantidadDeLineasEnCalle(Zona, Calle, Cantidad), 
    not((
        recorrido(_, Zona, OtraCalle),
        cantidadDeLineasEnCalle(Zona, OtraCalle, OtraCantidad),
        OtraCantidad > Cantidad
    )).

% 4

transbordo(Zona, Calle) :-
    recorrido(_, Zona, Calle),
    forall( recorrido(Linea, Zona, Calle) , jurisdiccion(Linea, nacional) ),
    cantidadDeLineasEnCalle(Zona, Calle, Cantidad),
    Cantidad > 3.
    
% 5

pasaPorDistintasZonas(Linea):-
    recorrido(Linea, gba(Zona), _),
    recorrido(Linea, gba(OtraZona), _),
    Zona \= OtraZona.

plus(Linea, 50):-
    pasaPorDistintasZonas(Linea).
plus(Linea, 0):-
    not(pasaPorDistintasZonas(Linea)).

valorNormal(Linea, 500):-
    jurisdiccion(Linea, nacional).
valorNormal(Linea, 350):-
    jurisdiccion(Linea, provincial(caba)).
valorNormal(Linea, Valor):-
    jurisdiccion(Linea, provincial(buenosAires)),
    findall(Calle, recorrido(Linea, Calle, _), Calles),
    length(Calles, CantidadCalles),
    plus(Linea, Plus),
    Valor is (25*CantidadCalles) + Plus.

beneficiario(pepito, personalCasaParticular(gba(oeste))).
beneficiario(juanita, estudiantil).
beneficiario(marta, jubilado).
beneficiario(marta, personalCasaParticular(caba)).
beneficiario(marta, personalCasaParticular(gba(sur))).

beneficio(estudiantil, _, 50).
beneficio(personalCasaParticular(Zona), Linea, 0):-
    recorrido(Linea, Zona, _).
beneficio(jubilado, Linea, ValorConBeneficio):-
    valorNormal(Linea, ValorNormal),
    ValorConBeneficio is ValorNormal // 2.

posiblesBeneficios(Persona, Linea, ValorConBeneficio):-
    beneficiario(Persona, Beneficio),
    beneficio(Beneficio, Linea, ValorConBeneficio).

costo(Persona, Linea, CostoFinal):-
    beneficiario(Persona, _),
    recorrido(Linea, _, _),
    posiblesBeneficios(Persona, Linea, CostoFinal),
    forall((posiblesBeneficios(Persona, Linea, OtroValorBeneficiado), OtroValorBeneficiado \= CostoFinal), CostoFinal < OtroValorBeneficiado).

costo(Persona, Linea, ValorNormal):-
   persona(Persona),
   valorNormal(Linea, ValorNormal),
   not(beneficiario(Persona, _)).
   
persona(pepito).
persona(juanita).
persona(tito).
persona(marta).

% Punto 5 c)

% Si quisiéramos agregar otro beneficio, sea cual sea, seria fácil de implementar gracias al polimorfismo, debido a que 
% sólo deberíamos agregarlo junto con sus condiciones en el predicado beneficio/1, lo cual no nos genera mucha dificultad, 
% por lo tanto, el agregado de estos no nos cambiaria la solución.

