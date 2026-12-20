laboratorio(labAlfa, [medicamento(ibuprofeno), medicamento(amoxicilina), gasas]).
laboratorio(labBeta, [medicamento(ibuprofeno), medicamento(paracetamol), gasas]).

pideInsumo(pediatria, medicamento(ibuprofeno)).
pideInsumo(quirofano, gasas).
pideInsumo(guardia, medicamento(amoxicilina)).

% Primera version
laboratorioIdeal(Sectores, Laboratorio):-
  findall(Insumo,
    insumoDeseado(Sectores, Insumo),
    Insumos),
  cubreTodos(Insumos, Laboratorio).

insumoDeseado(Sectores, Insumo):-
  member(Sector, Sectores),
  pideInsumo(Sector, Insumo).

cubreTodos(Insumos, Laboratorio):-
  forall(member(Insumo, Insumos),
    (laboratorio(Laboratorio, InsumosDisponibles),
      member(Insumo, InsumosDisponibles))).

% Segunda version
laboratorioIdeal(Sectores, Laboratorio):-
  laboratorio(Laboratorio, ID),
  forall(
    (member(Sector, Sectores), pideInsumo(Sector, Insumo)),
    member(Insumo, ID)).

% * Expresividad: la versión 1 es más expresiva. Usa nombres con significado (Sectores, Laboratorio, Insumo) y extrae subproblemas 
% en predicados auxiliares (insumoDeseado, cubreTodos) que comunican la intención. 
% La 2 usa nombres poco descriptivos (Secs, L, ID, S, I) y resuelve todo en un solo predicado.

% * Declaratividad: la versión 2 es más declarativa. Expresa directamente la condición a cumplir: todo insumo pedido por alguno 
% de los sectores está entre los del laboratorio. La 1 introduce un paso más algorítmico: primero recolecta los insumos
% en una lista intermedia con findall y después verifica sobre esa lista.

% 2. Inversibilidad

% Versión 1:
% * No es inversible respecto de Sectores: llega sin ligar a member/2 dentro del findall.
% member genera infinitas listas posibles, por lo que el findall no termina.
% * No es inversible respecto de Laboratorio: llega sin ligar al forall. La consulta se
% vuelve "¿para cada insumo existe algún laboratorio que lo tenga?", que puede cumplirse
% con un laboratorio distinto para cada insumo. Por ejemplo, con [amoxicilina,
% paracetamol] da verdadero (labAlfa tiene uno y labBeta el otro) aunque ninguno tenga
% ambos. Además, forall no liga variables, así que Laboratorio queda sin valor.

% Versión 2:
% * Es inversible respecto de Laboratorio: laboratorio(L, ID) está antes del forall y
% actúa como generador. El forall se evalúa para un laboratorio concreto por vez.
% * No es inversible respecto de Sectores: llega sin ligar a member/2 dentro del forall.
% member genera infinitas listas, por lo que la consulta puede no terminar, y aun si
% terminara, forall no liga variables: nunca devolvería los sectores.

laboratorioIdeal(Sectores, Laboratorio) :-
    laboratorio(Laboratorio, Insumos),
    forall( (member(Sector, Sectores)), (pideInsumo(Sector, Insumo), member(Insumo, Insumos)) ).
   



