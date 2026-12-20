% testeo(Pieza, Prueba)
testeo(valvula_a1, ensayo(presion)).
testeo(valvula_a1, calor).
testeo(piston_b2, ensayo(torsion)).
testeo(piston_b2, fatiga(ciclica)).
testeo(biela_c3, impacto(charpy)).
testeo(perno_d4, impacto(caida_libre)).

% paso(Pieza, Prueba)
paso(valvula_a1, ensayo(presion)).
paso(valvula_a1, calor).
paso(piston_b2, fatiga(ciclica)).
paso(biela_c3, impacto(charpy)).


foo(Pieza) :-
    forall(testeo(Pieza, Prueba), paso(Pieza, Prueba)).

/* 
1. ¿Qué pasaría al realizar la consulta foo(bujia_e5)? Justificar conceptualmente.
La consulta da true, aunque bujia_e5 no existe en la base de conocimientos. Como no hay ningún hecho que unifique con 
testeo(bujia_e5, Prueba), el antecedente del forall no tiene soluciones y no puede existir un contraejemplo (una 
prueba a la que se la haya sometido y que no haya pasado). Por lo tanto, el forall se cumple por verdad vacua: una 
implicación con antecedente falso es verdadera. El resultado es indeseado porque el predicado no verifica previamente 
que la pieza exista.

2. Analizar la inversibilidad del predicado foo/1. En caso de que no sea inversible, realizar las modificaciones necesarias en el código. 
Si lo es, indicar ejemplos de consultas y resultado esperado.
El predicado no es inversible. Si Pieza está ligada, por ejemplo a valvula_a1, el forall pregunta si esa pieza pasó todas las 
pruebas a las que fue sometida. En cambio, si Pieza llega libre, queda cuantificada universalmente dentro del forall junto 
con Prueba, y lo que se pregunta es si todas las piezas pasaron todas sus pruebas.
Con esta base, foo(Pieza) da false, porque existe al menos un contraejemplo (piston_b2 no pasó ensayo(torsion)). Además, aunque 
diera true, no ligaría Pieza, ya que el forall no unifica variables hacia afuera.
Para hacerlo inversible se agrega testeo(Pieza, _) como generador antes del forall, de modo que Pieza llegue ligada. Así, la consulta 
foo(Pieza) da valvula_a1 y biela_c3, y foo(bujia_e5) pasa a dar false.

3. ¿Qué describe el predicado foo/1 en este contexto? Asignar un nombre expresivo que reemplace a foo.
El objetivo del predicado foo, es dada una pieza, saber si para todo testeo que tuvo, lo pasó. un buen nombre seria "pasoTodosLosTesteos/1"

4. ¿Cómo haría la consulta para conocer a las piezas que fueron sometidas a pruebas de impacto, ya sea mediante el método charpy, caida_libre 
o cualquier otro que se agregue?
testeo(Pieza, impacto(_)).


*/
pasoTodosLosTesteos(Pieza) :-
    testeo(Pieza, _),
    forall(testeo(Pieza, Prueba), paso(Pieza, Prueba)).


