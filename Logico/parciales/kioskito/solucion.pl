% 1
% turno(Persona, Dia, HoraLlegada, HoraSalida).
turno(dodain, lunes, 9, 15).
turno(dodain, miercoles, 9, 15).
turno(dodain, viernes, 9, 15).

turno(lucas, martes, 10, 20).

turno(juanC, sabado, 18, 22).
turno(juanC, domingo, 18, 22).

turno(juanFdS, jueves, 10, 20).
turno(juanFdS, viernes, 12, 20).

turno(leoC, lunes, 14, 18).
turno(leoC, miercoles, 14, 18).

turno(martu, miercoles, 23, 24).

turno(vale, Dia, HoraLlegada, HoraSalida) :-
    turno(dodain, Dia, HoraLlegada, HoraSalida).

turno(vale, Dia, HoraLlegada, HoraSalida) :-
    turno(juanC, Dia, HoraLlegada, HoraSalida).

% 2

persona(Persona) :-
    distinct(Persona, turno(Persona, _, _, _)).

atiende(Dia, Hora, Persona) :-
    turno(Persona, Dia, HoraLlegada, HoraSalida),
    HoraLlegada =< Hora,
    HoraSalida >= Hora. 
%   between(HoraLlegada, HoraSalida, Hora)      puede usarse para reemplazar las comparaciones

% 3
foreverAlone(Dia, Hora, Persona) :-
    atiende(Dia, Hora, Persona),
    not((atiende(Dia, Hora, OtraPersona), OtraPersona \= Persona)).

% 4
podrianAtendernos(Dia, Combinacion) :-
    distinct(Dia, turno(_, Dia, _, _)),
    findall(Persona, distinct(Persona, turno(Persona, Dia, _, _)), PersonasDelDia),
    combinacionLoca(PersonasDelDia, Combinacion).

combinacionLoca([], []).

combinacionLoca([Cabeza|Cola], [Cabeza|Combinacion]) :-
    combinacionLoca(Cola, Combinacion).

combinacionLoca([_|Cola], Combinacion) :-
    combinacionLoca(Cola, Combinacion).

% 5

ventasDelDia(dodain, dia(lunes, 10, agosto), [golosinas(1200), cigarrillos([jockey]), golosinas(50)]).
ventasDelDia(dodain, dia(miercoles, 12, agosto), [bebidas(alcoholica, 8), bebidas(no_alcoholica, 1), golosinas(10)]).

ventasDelDia(martu, dia(miercoles, 12, agosto), [golosinas(1000), cigarrillos([chesterfield, colorado, parisienne])]).

ventasDelDia(lucas, dia(martes, 11, agosto), [golosinas(600)]).
ventasDelDia(lucas, dia(martes, 18, agosto), [bebidas(no_alcoholica, 2), cigarrillos([derby])]).
    
ventaImportante(golosinas(Precio)) :-
    Precio > 100.

ventaImportante(cigarrillos(Marcas)) :-
    length(Marcas, Cantidad),
    Cantidad > 2.
    
ventaImportante(bebidas(alcoholica, _)).

ventaImportante(bebidas(_, Cantidad)) :-
    Cantidad > 5.

diaSuertudo([Venta|_]) :-
    ventaImportante(Venta).

esSuertuda(Persona) :-
    distinct(Persona, ventasDelDia(Persona, _, _)),
    forall(ventasDelDia(Persona, _, Ventas), diaSuertudo(Ventas)).