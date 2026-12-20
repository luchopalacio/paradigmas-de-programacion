pollo(Descripcion, Peso, Salud). % completamente inversible, son todos los pollos.

saludPosible(Salud). % completamente inversible, son todos los estados de salud.

pesoPromedioSegunSalud(Salud, Promedio) :-
    saludPosible(Salud),
    findall(Peso, pollo(_, Peso, Salud), Pesos),
    Pesos \= [],
    sum_list(Pesos, SumaPesos),
    length(Pesos, LargoPesos),
    Promedio is SumaPesos / LargoPesos.

pesoPromedioDeSaludMasAlto(Salud) :-
    pesoPromedioSegunSalud(Salud, _),
    not(tieneMasPromedioQueOtra(_, Salud)).

tieneMasPromedioQueOtra(Salud1, Salud2) :-
    pesoPromedioSegunSalud(Salud1, Promedio1),
    pesoPromedioSegunSalud(Salud2, Promedio2),
    Promedio1 > Promedio2.

/*
Un predicado es inversible en un argumento si se lo puede consultar con ese argumento sin ligar y devuelve todas las soluciones correctas.
Lo bloquean las operaciones que necesitan sus variables ya ligadas: el lado derecho de is, las comparaciones (>, <), not y \=.
Se soluciona haciendo que un generador (un predicado inversible) ligue esas variables antes de llegar a esas operaciones.

pesoPromedioSegunSalud: es completamente inversible.
- Salud: la liga saludPosible, que es un generador, antes de cualquier otra cosa.
- Promedio: es el lado izquierdo de is, así que puede estar libre (is lo liga) o ligado (is compara). El lado derecho, SumaPesos / LargoPesos,
  siempre está ligado al evaluarse, porque lo ligan findall, sum_list y length.
- Pesos \= [] hace que falle para una salud sin pollos, en vez de dividir por cero.

pesoPromedioDeSaludMasAlto: es inversible.
- La primera línea liga Salud (pesoPromedioSegunSalud es inversible en Salud) y además garantiza que esa salud tiene pollos y promedio.
- Recién después entra el not, que necesita Salud ligada. Dentro del not, el "_" lo liga tieneMasPromedioQueOtra, que es inversible.

tieneMasPromedioQueOtra: es completamente inversible en Salud1 y Salud2.
- Ambas se ligan al llamar a pesoPromedioSegunSalud, que es inversible en Salud.
- La comparación > se ejecuta después, con Promedio1 y Promedio2 ya ligados.
- Con ambos argumentos libres genera todos los pares de saludes donde la primera tiene mayor promedio que la segunda.
*/
