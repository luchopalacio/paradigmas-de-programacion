% 1

% departamento
departamento(ventas).
departamento(logistica).

% trabaja(Empleado, Departamento).
trabaja(kyle, ventas).
trabaja(trisha, ventas).
trabaja(joshua, ventas).
trabaja(ian, logistica).
trabaja(sherri, logistica).

% cargo(Persona, TipoDeCargo).
cargo(kyle, asalariado(6)).
cargo(gus, asalariado(8)).
cargo(sherri, asalariado(7)).
cargo(ian, jefe([kyle, rob, ginger])).
cargo(trisha, jefe([ian, gus])).
cargo(joshua, independiente(arquitecto)).

% gana(Persona, Sueldo).
gana(kyle, 50).
gana(sherri, 60).
gana(gus, 60).
gana(ian, 40).
gana(trisha, 90).
gana(joshua, 55).

% 2

% promedioAsalariado (Horas, SueldoPromedio)
promedioAsalariado(6, 45).
promedioAsalariado(7, 60).
promedioAsalariado(8, 80).

ganaBien(Empleado) :-
    cargo(Empleado, Cargo),
    gana(Empleado, Sueldo),
    cumpleCondicion(Cargo, Sueldo).

% asalariados
cumpleCondicion(asalariado(Horas), Sueldo) :-
    promedioAsalariado(Horas, SueldoPromedio),
    Sueldo > SueldoPromedio.

% jefes
cumpleCondicion(jefe(EmpleadosACargo), Sueldo) :-
    length(EmpleadosACargo, CantidadEmpleados),
    Sueldo > 20 * CantidadEmpleados.

% independientes 
cumpleCondicion(independiente(arquitecto), _).

cumpleCondicion(independiente(_), Sueldo) :-
    Sueldo > 70.

esPaganini(Departamento) :-
    departamento(Departamento),
    forall(trabaja(Empleado, Departamento), ganaBien(Empleado)).

% 3

leGusta(kyle, ventas).
leGusta(kyle, logistica).
leGusta(trisha, ventas).
leGusta(joshua, ventas).
leGusta(sherri, contabilidad).
leGusta(sherri, facturacion).
leGusta(sherri, cobranzas).

estaEnProblemas(Departamento) :-
    departamento(Departamento),
    not((trabaja(Persona, Departamento), leGusta(Persona, Departamento))).
%   forall(trabaja(Persona, Departamento), not(leGusta(Persona, Departamento))).    

% 4

% predicado recursivo para generar subconjuntos
subconjuntos([], []).

subconjuntos([Empleado | RestoEmpleados], [Empleado | Grupo]) :-
    subconjuntos(RestoEmpleados, Grupo).

subconjuntos([_ | RestoEmpleados], Grupo) :-
    subconjuntos(RestoEmpleados, Grupo).

% predicado auxiliar para sumar sueldos
sumarSueldos([], 0).

sumarSueldos([Empleado| RestoEmpleados], SueldoTotal) :-
    gana(Empleado, Sueldo),
    sumarSueldos(RestoEmpleados, DemasSueldos),
    SueldoTotal is Sueldo + DemasSueldos.

% predicado principal
reorganizar(Presupuesto, Grupo, Vuelto) :-
    findall(Empleado, gana(Empleado, _), Empleados),
    subconjuntos(Empleados, Grupo),
    length(Grupo, Cantidad),
    Cantidad >= 2,
    sumarSueldos(Grupo, Costo),
    Costo =< Presupuesto,
    Vuelto is Presupuesto - Costo.
 