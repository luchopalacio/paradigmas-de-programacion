musico(luis, guitarra).
musico(luis, bajo).

musico(ana, voz). % La voz se considera un instrumento
musico(ana, teclado).

musico(juan, bateria).

musico(maria, voz).
musico(maria, guitarra).

instrumentosRequeridosParaBandaDe(rock, [guitarra, bateria, bajo, voz]).
instrumentosRequeridosParaBandaDe(jazz, [teclado, saxo, contrabajo, bateria]).


bandaPosible(Musicos, Genero):-
    instrumentosRequeridosParaBandaDe(Genero, InstrumentosRequeridos),
    findall(Instrumento, instrumentoDeAlgunMusico(Musicos, Instrumento), InstrumentosDisponibles),
    cubreTodos(InstrumentosRequeridos, InstrumentosDisponibles).

instrumentoDeAlgunMusico(Musicos, Instrumento):-
    member(Musico, Musicos),
    musico(Musico, Instrumento).

cubreTodos(InstrumentosRequeridos, InstrumentosDisponibles):-
    forall(member(Instrumento, InstrumentosRequeridos), member(Instrumento, InstrumentosDisponibles)).


bandaPosibleAlt(G, B):-
    instrumentosRequeridosParaBandaDe(B, I),
    forall(instrumentoDeAlgunMusico(G, II), member(II, I)).

/*
Aun sumando el predicado auxiliar que reutiliza, evidentemente la nueva solución es más breve que la anterior...
Responder:
¿Es correcta?
No. El problema está en cómo se está utilizando forall(Condicion, Accion)
Se interpreta como:
Para todas las soluciones posibles de Condicion, se debe cumplir Accion.
Es decir, evalúa todas las soluciones que genera el primer argumento y verifica que todas satisfagan el segundo.
En el caso de la segunda opcion: 
Para todo instrumento que puedan tocar los músicos, ese instrumento debe estar entre los instrumentos requeridos. Lo cual esta al reves
Estamos comprobando que los instrumentos disponibles sean un subconjunto de los requeridos, cuando necesitamos que los requeridos sean un 
subconjunto de los disponibles.


¿Es más expresiva?
No, ya que la solucion usa nombres de variables con poco valor semantico para el lector, lo que puede dificultar su lectura como su seguimiento.

¿Es más declarativa?
La original es más operacional: construye una lista intermedia con findall y recién después la consulta. Describe un procedimiento 
(juntar, después chequear) en vez de la propiedad. El findall es un indicio típico de eso.

La alternativa tiene la forma más declarativa: una sola condición que dice la propiedad directamente, sin estructuras intermedias. 
Una vez corregida, "para todo instrumento requerido, existe un músico del grupo que lo toca" es casi la definición en castellano, y eso es más expresivo.


*/