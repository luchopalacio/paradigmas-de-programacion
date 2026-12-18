toma(juan, coca).
toma(juan, vino(malbec, 3)).
toma(diana, cerveza(golden, 18, 0)).
toma(gisela, cerveza(ipa, 52, 7)).
toma(gisela, vino(malbec, 3)).
toma(edu, cerveza(stout, 28, 6)).

tieneProblemas(Persona):-
    findall(C, ( toma(Persona, cerveza(C,_,A)) , A>0 ) , Cs),   % Lista de variedades de cerveza con alcohol que toma la persona
    findall(V, toma(Persona, vino(V,_)), Vs),                   % Lista de tipos de vino que toma la persona
    findall(T, toma(Persona, T), Ts),                           % Lista de todas las bebidas
    length(Cs, CCs),                                            % CCs = largo de la lista de variedades de cerveza
    length(Vs, CVs),                                            % CVs = largo de la lista de tipos de vino
    length(Ts, CTs),                                            % CTs = largo de la lista de todas las bebidas
    CTs is CCs + CVs.                                           % Compara el largo de todas las bebidas es igual a la suma del largo de los tipos de vino y de las cervezas con alcohol

% lo que hace el predicado es decirnos si todas las bebidas que toma la persona son alcoholicas

% para juan daria false porque toma coca que no tiene alcohol
/*
a. El predicado tieneProblemas/1 es inversible.
Falso. No se puede consultar con Persona como incógnita, porque no hay un generador que la ligue antes de los findall. 
Al llegar libre, cada findall junta las bebidas de todas las personas juntas: hay 2 cervezas con alcohol, 2 vinos y 6 bebidas 
en total. Termina evaluando si 6 es 2 + 2 y da false, cuando debería responder gisela y edu.

b. La implementación de tieneProblemas/1 no es declarativa.
Verdadero. Se enfoca en el cómo en lugar del qué: arma listas, calcula sus largos y compara una suma para 
deducir indirectamente que todas las bebidas son alcohólicas. Una solución declarativa expresaría esa condición 
directamente: que para toda bebida que toma la persona, esa bebida tiene alcohol.

c. La solución planteada resuelve el problema usando polimorfismo.
Falso. Para saber qué bebidas tienen alcohol, trata cada tipo por separado, con un findall para cervezas y otro 
para vinos, dentro del mismo tieneProblemas. Habría polimorfismo si le preguntara a cualquier bebida si tiene alcohol 
a través de un único predicado, con una cláusula según la forma del individuo. Se nota al extender: si agregás otra 
bebida alcohólica, como el fernet, tenés que modificar tieneProblemas.

*/

tieneProblemas(Persona) :-
    toma(Persona, _),
    forall( toma(Persona, Bebida), tieneAlcohol(Bebida) ).

tieneAlcohol(vino(_, _)).

tieneAlcohol(cerveza(_, _, Graduacion)) :-
    Graduacion > 0.

