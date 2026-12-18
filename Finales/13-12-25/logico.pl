realiza(carl, observacion(jupiter)).
realiza(carl, fisica(cuantica, 1950)).
realiza(marie, fisica(nuclear, 0)).
realiza(albert, biologia(celula, genetica)).
realiza(albert, fisica(cuantica, 1950)).
realiza(neil, biologia(bacteria, microbiologia)).

faltaDeFondoEnunciado(Cientifico):-
    findall(D, (realiza(Cientifico, fisica(_, A)), A > 0), Ds), % lista de los descubrimientos de fisica? (confirmados)
    findall(B, realiza(Cientifico, biologia(B, _)), Bs),    % lista de organismos descubiertos 
    findall(T, realiza(Cientifico, T), Ts),     % lista de descubrimientos
    length(Ds, CDs),        % largo de lista de los descubrimientos de fisica confirmados
    length(Bs, CBs),        % largo de lista de organismos descubiertos  
    length(Ts, CTs),        % largo de lista de todos los descubrimientos
    CTs is CDs + CBs.       % consulta sobre si la cantidad de descubrimientos totales es igual a la suma de los descubrimientos de fisica y biologia


% consulta sobre si la cantidad de descubrimientos totales es igual a la suma de los descubrimientos de fisica y biologia: 
% "Para todo descubrimiento de un cientifico, es de fisica o biologia"

% ?- faltaDeFondo(marie). 
% false -> Primero busca los descubrimientos de fisica confirmados, tiene cero, luego los de biologia, tiene 0, y luegos los descubrimientos totales
% tiene 1, que es el de fisica no confirmado, y queda 1 is 0 + 0 y eso da false

/*
a. El predicado faltaDeFondo/1 no es inversible.
VERDADERO, no existe un predicado generador que ligue a cientifico con el findall, por lo que cientifico llega libre y no funciona segun lo esperado
con el científico libre, los findall juntan los descubrimientos de todos los científicos mezclados, así que no enumera nada ni da un error, 
sino una respuesta que no tiene sentido.

b. La solución planteada para faltaDeFondo/1 es declarativa.
FALSO, la solucion al utilizar varios findall y listas intermedias se concentra mas en el como que en el que, lo que indica una clara falta
de declaratividad
Lo que lo hace poco declarativo es que, para expresar "todos tienen cierta propiedad", se pone a contar listas y comparar cantidades,
cuando el lenguaje tiene forall para decir eso directamente.

c. La solución planteada podría mejorarse usando polimorfismo.
Verdadero. En Prolog el polimorfismo se logra con un predicado que tiene una cláusula por cada forma de argumento, de manera que cada tipo de 
descubrimiento define por separado si tiene impacto. Con eso, si aparece un tipo de descubrimiento nuevo, solo agregás una cláusula y no tocás 
lo existente. Tu intento de solución ya va en esa dirección.
*/

faltaDeFondoRespuesta(Cientifico):-
    realiza(Cientifico, _),
    forall( realiza(Cientifico, Descubrimiento), tieneImpacto(Descubrimiento) ).

tieneImpacto(fisica(_, Anio)) :- 
    Anio > 0.

tieneImpacto(biologia(_, _)).

