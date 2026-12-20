# Final de Paradigmas
Fecha: 21/02/2026

## PARTE A - Lógico

Dada la siguiente base de conocimiento en Prolog que representa el control de calidad de piezas en una fábrica:

```prolog
% testeo(Pieza, Prueba)
testeo(valvula_a1, ensayo(presion)).
testeo(valvula_a1, calor).
testeo(piston_b2, ensayo(torsion)).
testeo(piston_b2, fatiga(ciclica)).
testeo(biela_c3, impacto(charpy)).
testeo(perno_d4, impacto(caida_libre)).

foo(Pieza) :-
    forall(testeo(Pieza, Prueba), paso(Pieza, Prueba)).
```

```prolog
% paso(Pieza, Prueba)
paso(valvula_a1, ensayo(presion)).
paso(valvula_a1, calor).
paso(piston_b2, fatiga(ciclica)).
paso(biela_c3, impacto(charpy)).
```

Se pide resolver:

1. ¿Qué pasaría al realizar la consulta `foo(bujia_e5)`? Justificar conceptualmente.
2. Analizar la inversibilidad del predicado `foo/1`. En caso de que no sea inversible, realizar las modificaciones necesarias en el código. Si lo es, indicar ejemplos de consultas y resultado esperado.
3. ¿Qué describe el predicado `foo/1` en este contexto? Asignar un nombre expresivo que reemplace a `foo`.
4. ¿Cómo haría la consulta para conocer a las piezas que fueron sometidas a pruebas de impacto, ya sea mediante el método `charpy`, `caida_libre` o cualquier otro que se agregue?

## PARTE B - Funcional

En un sistema de gestión de botánica, representamos a las plantas y las acciones que se pueden realizar sobre ellas mediante el siguiente código en Haskell:

```haskell
data Planta =
    Planta {especie :: String, hidratacion :: Number, salud :: Number} deriving(Show)

type Mejora = Planta -> Planta

aplicarFertilizante dosis (Planta especie hidratacion salud)
    | salud >= dosis = Planta ("Exótica " ++ especie) hidratacion (salud - (dosis / 5))
    | otherwise      = Planta ("Marchita " ++ especie) hidratacion salud

exponerAlSol planta = alterarHidratacion (/ 2) planta

tratamientoBotanico nutriente = (alterarHidratacion (+ 20)) . nutriente

alterarHidratacion f planta{ hidratacion = h } = planta{ hidratacion = f h }
```

1. Explicar qué es un nutriente en base a su uso en la función `tratamientoBotanico`. Dar un ejemplo de un nutriente y mostrar cuál sería el resultado de que una planta reciba ese tratamiento.
2. Indicar los tipos para las funciones `aplicarFertilizante` y `exponerAlSol`. ¿Podemos hacer que una planta se exponga al sol y luego se le aplique fertilizante? Justificar conceptualmente y, en caso de que sea posible, mostrar el código de cómo se lograría.
3. Dada una lista infinita de mejoras (actividades botánicas):

   a. ¿Podremos conocer el estado final de la planta luego de realizar todas las mejoras de la lista sucesivamente?

   b. ¿Sería posible conocer cómo quedaría la planta luego de realizar cada mejora individualmente, de forma aislada de las otras?

   Justificar cada respuesta basándose en los conceptos de evaluación de Haskell.

4. Determinar el tipo de la siguiente función:

   ```haskell
   f a g = (\y -> (hidratacion y, (a . especie) y)) . g
   ```

## PARTE C - Objetos

Se desea desarrollar un sistema para gestionar la adopción de mascotas en un refugio. El objetivo es emparejar a los animales disponibles con las preferencias de las familias adoptantes.

Se cuenta con información de las Mascotas: se sabe el nombre, la especie, la edad, el nivel de energía (1 al 10), el tamaño (pequeño, mediano, grande) y el nombre del rescatista que lo encontró.

También hay familias adoptantes que actúan como "evaluadores". Cada familia decide si una mascota es apta según sus preferencias. Algunas familias son:

- **Los Simpson:** Prefieren mascotas cuya especie sea "Perro".
- **Los García:** Prefieren mascotas de tamaño "Pequeño".
- **Los Pérez:** Prefieren mascotas jóvenes, que son aquellas que tienen hasta 2 años de edad.

Se cuenta con la clase Mascota, que ya tiene definidos los atributos necesarios. También hay una clase Rescatista con su nombre y un booleano que indica si tiene una certificación oficial. Estas clases pueden extenderse si se considera necesario. Asumir métodos de acceso (getters) disponibles.

### 1. Implementación de aptosParaFamilias

Necesitamos implementar un método `aptosParaFamilias` que resuelva el requerimiento principal: determinar qué mascotas de un refugio cumplen con las preferencias de **todas** las familias que integran un consejo de adopción.

a. Representar a las familias con sus preferencias de modo que puedan formar parte del consejo.

b. Implementar `aptosParaFamilias` justificando la decisión sobre qué objeto es el receptor del mensaje y qué parámetros recibe.

### 2. Incorporación de nuevas preferencias

Necesitamos agregar a los López, una familia que no tiene una sino múltiples preferencias (al día de hoy prefieren mascotas de tamaño "Mediano" y también aquellas con nivel de energía menor a 5, pero deben poder incorporar más criterios a futuro con facilidad).

a. ¿Sería posible incorporarlos sin cambiar lo anteriormente desarrollado? Justificar. Si la solución no lo permite, explicar el motivo.

b. Desarrollar lo necesario para incorporar a los López de modo que no se repita lógica con las otras familias.

### 3. Consejo Exigente

Se quiere poder representar un "Consejo Exigente". Además de preferir mascotas que cumplan con los gustos de todas las familias que lo componen, las mascotas elegidas deben haber sido rescatadas por un Rescatista que tenga certificación oficial.

a. Realizar los cambios necesarios para resolver este problema.

b. Explicar qué conceptos del paradigma se aplicaron para resolver el examen y qué beneficios aportan a la solución.