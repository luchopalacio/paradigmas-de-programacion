% clan(NombreClan, Miembros, RecursoPrincipal).
clan(atreides, 1500, especia).
clan(harkonnen, 3000, manoDeObra).
clan(corrino, 5000, tecnologia).
clan(ordos, 1200, tecnologia).
clan(vernian, 800, minerales).

% tratadoDirecto(ClanA, ClanB). (No es simétrico)
tratadoDirecto(atreides, corrino).
tratadoDirecto(harkonnen, corrino).
tratadoDirecto(ordos, vernian).
tratadoDirecto(atreides, vernian).

% Errores predicados originales:
% 1. Se filtra por recurso al contar los aliados en el findall de cantidadSuficienteDeAliados: Cuenta solo los aliados que tienen 
% un recurso distinto, cuando deberia contar todos.
% Esta mal porque en el enunciado pone dos condiciones independientes (tener al menos 3 aliados y que ninguno comparta su recurso), 
% y este predicado mezcla la segunda dentro de la primera. Un clan con 3 aliados, uno de ellos con su mismo recurso, figura con 2. 
% Osea el predicado asume una responsabilidad que le corresponde a cumpleDiversidadComercial.
% Solucion: Contar todos los aliados y dejar la verificacion del recurso en cumpleDiversidadComercial.

% 2. El forall tiene invertidos el antecedente y el consecuente en cumpleDiversidadComercial.
% El original dice: para todo clan que tiene un recurso distinto, se cumple que es aliado
% El enunciado pide: para todo clan que es aliado, se cumple que tiene un recurso distinto
% El cuantificador universal se expresa como una implicación, y P → Q no equivale a Q → P. El original 
% exige estar aliado con todos los clanes de recurso distinto, que nadie pidió, y no impide tener un aliado con el mismo recurso, 
% que es justamente lo prohibido.
% Solución: Usar la relación de alianza como antecedente (genera los aliados) y el recurso distinto como consecuente (se verifica sobre cada uno).

% 3. influyente/1 no es inversible (primera clausula)
% En influyente(X), X llega libre al findall, que entonces junta los aliados de cualquier clan y no los de uno en particular.
% findall no liga hacia afuera las variables de su consulta. La condicion se cumple con el total global, X sigue libre 
% y recien se liga despues, por lo que pueden obtenerse como influyentes clanes que no tienen 3 aliados.
% Solucion: Agregar un generador que ligue a Clan antes de invocar al predicado que usa findall.

% 4. No se garantiza que los aliados sean distintos en el conteo sobre el resultado del findall.
% Cuenta soluciones de la consulta en lugar de clanes.
% Por que esta mal: findall junta una respuesta por cada forma de probar la consulta. Como estanAliados es simetrico, un 
% tratado cargado en ambos sentidos hace que el mismo aliado aparezca dos veces.
% Solucion: Eliminar los repetidos antes de calcular la longitud.

estanAliados(ClanA, ClanB) :-
    tratadoDirecto(ClanA, ClanB).
estanAliados(ClanA, ClanB) :-
    tratadoDirecto(ClanB, ClanA).

influyente(Clan) :-
    clan(Clan, _, _),
    cantidadSuficienteDeAliados(Clan),
    cumpleDiversidadComercial(Clan).

cantidadSuficienteDeAliados(Clan) :-
    aliados(Clan, Aliados),
    length(Aliados, CantidadAliados),
    CantidadAliados >= 3.

aliados(Clan, Aliados) :-
    findall(Aliado, estanAliados(Clan, Aliado), AliadosRepetidos),
    list_to_set(AliadosRepetidos, Aliados).
    
cumpleDiversidadComercial(Clan) :-
    forall( estanAliados(Clan, Aliado), tieneRecursoDistinto(Clan, Aliado) ).

tieneRecursoDistinto(ClanA, ClanB) :-
    clan(ClanA, _, RecursoA),
    clan(ClanB, _, RecursoB),
    RecursoA \= RecursoB.