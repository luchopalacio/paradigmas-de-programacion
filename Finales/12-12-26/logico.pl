barrica(NotaDeCata, Intensidad, Maduracion).
maduracionPosible(Maduracion).

promedioIntensidad(Maduracion, Promedio) :-
    maduracionPosible(Maduracion),
    findall(Intensidad, barrica(_, Intensidad, Maduracion), Intensidades),
    length(Intensidades, Cantidad),
    Cantidad > 0,
    sum_list(Intensidades, Suma),
    Promedio is Suma / Cantidad.

maduracionConMayorPromedio(Maduracion) :-
    promedioIntensidad(Maduracion, Promedio),
    not((
        maduracionPosible(OtraMaduracion),
        promedioIntensidad(OtraMaduracion, OtroPromedio),
        OtroPromedio > Promedio
    )).
/*
promedioIntensidad(Maduracion, Promedio): es completamente inversible, para sus dos argumentos.

Maduracion (libre o ligada): La primera condición es maduracionPosible(Maduracion), que funciona como generador. 
Si la variable llega libre, la liga a cada estado válido, de a uno. Si llega ligada, solo verifica que sea un estado válido.
En ambos casos, cuando se ejecuta el findall, Maduracion ya tiene valor. Eso importa porque el findall filtra las barricas 
de ese estado. Si Maduracion siguiera libre, juntaría las intensidades de todas las barricas, sin importar el estado, y el 
promedio daría mal. Después, Cantidad > 0 descarta los estados sin barricas, así que con la variable libre devuelve solo 
los estados que tienen barricas, cada uno con su promedio.

Promedio (libre o ligado): Se calcula con is, y is solo exige que el lado derecho (Suma y Cantidad) esté ligado. Esas 
variables salen de Maduracion, que ya quedó ligada por el generador, así que nunca dependen de Promedio. Si Promedio 
llega libre, is lo calcula. Si llega ligado, is compara el valor ligado con el calculado, y el predicado se cumple solo 
para los estados con ese promedio. Por eso también se puede consultar "¿qué estados tienen este promedio?".
*/

/*
maduracionConMayorPromedio(Maduracion): es completamente inversible.

Maduracion libre. maduracionPosible la liga a cada estado y promedioIntensidad calcula su promedio. Es válido porque 
promedioIntensidad es inversible, tal como se justificó. Cuando llega al not, tanto Maduracion como Promedio están ligados. 
Los estados que lo cumplen son los que tienen el mayor promedio, y si hay empate, todos.
Maduracion ligada. Funciona como verificación: el predicado es verdadero solo si ese estado tiene barricas y ningún otro lo supera.
El not. La negación no liga variables (solo prueba si algo falla), así que lo que necesita ya tiene que estar ligado antes. 
Lo está: las variables de afuera (Maduracion, Promedio) llegan ligadas, y las de adentro (OtraMaduracion, OtroPromedio) las liga 
el propio cuerpo del not con su generador, antes de la comparación >. Por eso la negación se evalúa bien con Maduracion libre o ligada. 
Si el not estuviera antes de ligar Maduracion, no andaría.
*/