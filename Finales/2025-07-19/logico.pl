subioA(prudencio, montaniaRusa(hulk)).
subioA(prudencio, autosChocadores).
subioA(hermenegildo, montaniaRusa(rockit)).
subioA(hermenegildo, simulador(minions)).
subioA(hermenegildo, autosChocadores).
subioA(rigoberta, simulador(ikran)).
subioA(brunilda, simulador(simpsons)).

disfruto(prudencio, montaniaRusa(hulk)).
disfruto(prudencio, autosChocadores).
disfruto(hermenegildo, simulador(minions)).
disfruto(rigoberta, simulador(ikran)).

laPasoMal(Persona) :-
    subioA(Persona, _),
    forall(subioA(Persona, Juego), not(disfruto(Persona, Juego) ) ).


/*
1. Analizar la solución teniendo en cuenta buenas prácticas dentro del paradigma y proponer una solución alternativa.

La solución original no es declarativa. Lo que se quiere expresar es una cuantificación universal ("para todo juego al que subió la persona, no lo disfrutó"), 
pero la solución arma una lista intermedia con findall, calcula su cantidad con length y la compara contra 0. Es decir, se cuenta cuando solo hace falta 
verificar que no exista ningún caso, y eso refleja un razonamiento más procedural que lógico. Además, se usa "is" para comparar contra un número, cuando 
"is" está pensado para evaluar expresiones aritméticas.
La solución alternativa usa forall junto con not: para todo juego al que subió la persona, no se cumple que lo haya disfrutado. Así se expresa directamente 
la idea del problema, sin listas ni contadores, y se aprovecha la negación por falla y la cuantificación universal que ofrece el paradigma.

2. Analizar la inversibilidad del predicado laPasoMal/1 y, en caso de que no sea inversible, modificar todo lo que sea necesario para que lo sea.

El predicado original no es inversible para su único argumento. Al consultar laPasoMal(X) con X sin ligar, el findall se ejecuta con Persona libre, 
por lo que junta los juegos que disfrutó cualquier persona. La lista resulta no vacía, entonces la comparación con 0 falla y el predicado no devuelve 
ninguna respuesta, ni siquiera Brunilda, que sí la pasó mal. Esto ocurre porque ningún predicado generador liga a Persona antes de la parte no inversible.
Para solucionarlo se agrega un generador, subioA(Persona, _), antes de la verificación. Así Persona llega ligada al forall. La solución es inversible 
porque forall y not no generan valores, solo verifican, y por eso necesitan que la variable ya venga ligada. Con el generador, la consulta existencial 
funciona para cualquier combinación de argumentos (persona ligada o no).
Aclaración: el generador implica que solo cuentan las personas que subieron a al menos un juego. Alguien que no subió a nada no "la pasó mal", simplemente no participó, 
lo cual es coherente con el dominio.

3. ¿Qué sería necesario agregar para decir que Brunilda no disfrutó para nada subirse al simulador de los Simpsons? ¿Por qué? ¿Con qué concepto está relacionado?

No es necesario agregar nada. Por el principio de universo cerrado, todo lo que no está en la base de conocimiento se considera falso. Como no existe el hecho 
disfruto(brunilda, simulador(simpsons)), Prolog asume que no lo disfrutó. Está relacionado con la negación por falla: not(disfruto(brunilda, ...)) tiene éxito 
justamente porque Prolog no puede demostrar que lo disfrutó, y es lo que permite que laPasoMal funcione para Brunilda.
*/

