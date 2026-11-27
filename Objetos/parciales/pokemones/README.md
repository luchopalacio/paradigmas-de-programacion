# Pokemones

## Tema 2

Todo entrenador recuerda su primera elección en el laboratorio del Profesor Oak: Bulbasaur, Charmander o Squirtle. (Y algunos, que se quedaron dormidos, salieron con un Pikachu.) Nos pidieron modelar el mundo Pokémon utilizando los conceptos del paradigma de objetos.

## Punto 1: ¡Está evolucionando!

De cada Pokémon conocemos su apodo y su nivel (de 1 a 50). Hay Pokémon de distintas especies: en la región de Kanto se conocen 151, pero en este parcial vamos a trabajar solo con las de la tabla.

| Especie | Evoluciona a | Nivel de evolución |
| :--- | :--- | :--- |
| Bulbasaur | Ivysaur | 16 |
| Ivysaur | Venusaur | 32 |
| Venusaur | — | — |
| Charmander | Charmeleon | 16 |
| Charmeleon | Charizard | 36 |
| Charizard | — | — |
| Squirtle | Wartortle | 16 |
| Wartortle | Blastoise | 36 |
| Blastoise | — | — |

Cuando un Pokémon sube de nivel y alcanza el nivel de evolución de su especie, evoluciona. Las especies sin evolución simplemente suben de nivel. Al evolucionar, el Pokémon sigue siendo el mismo: conserva su apodo y su nivel, pero pasa a ser de la nueva especie.

**¡Elegí tu starter!** De la tabla, elegí una sola familia (por ejemplo: Charmander, Charmeleon y Charizard) y modelá solamente esas tres especies. Después creá a tu Pokémon inicial, de nivel 5, con el apodo que quieras: te va a acompañar en el resto del parcial.

**Se pide:**
* Modelar las especies de la familia elegida y crear tu starter con su apodo.
* Que un Pokémon pueda subir de nivel, teniendo en cuenta las reglas del negocio. En caso de no cumplir alguna, defina de qué manera debe responder.

## Punto 2: ¡Pokébola, ve!

Los entrenadores salen a capturar Pokémon salvajes, es decir, los que no tienen entrenador. Cada entrenador lleva una mochila con pokébolas y tiene un equipo de hasta 6 Pokémon. Vos también sos entrenador: tu equipo empieza con tu starter y tu mochila, con algunas pokébolas.

Toda pokébola captura a un Pokémon si es salvaje, y además:
* **Pokéball:** cada una tiene su propia potencia, y el nivel del Pokémon no puede superarla.
* **Superball:** también tiene su propia potencia, pero el nivel del Pokémon puede llegar hasta su potencia más 10.
* **Ultraball:** ya no puede evolucionar más.
* **Masterball:** no pide nada más.

Se pide saber si una pokébola captura a un Pokémon, y que un entrenador pueda lanzar una pokébola de su mochila a un Pokémon. La pokébola se pierde, capture o no al Pokémon; si lo captura, el Pokémon pasa al equipo del entrenador. No se puede lanzar una pokébola que no esté en la mochila, ni hacerlo con el equipo completo. En caso de no cumplir alguna regla, defina de qué manera debe responder.

## Punto 3: ¡Te reto!

Un entrenador puede desafiar a otro en un combate: cada uno pone a su Pokémon de mayor nivel y gana el de mayor nivel (si empatan, gana el de quien fue desafiado). El Pokémon ganador sube de nivel (salvo que ya esté en el nivel máximo), y queda registrado que su entrenador venció al otro. Para combatir, los dos entrenadores tienen que tener al menos un Pokémon: hay que validarlo antes de empezar el combate.

En su viaje, un entrenador quiere superar distintos desafíos:
* **Entrenadores del camino:** se superan venciéndolos en un combate.
* **Gimnasios:** dentro hay desafíos de cualquier tipo: entrenadores e incluso otros gimnasios. Un gimnasio se supera superando todos sus desafíos.

**Se pide:**
* Que un entrenador pueda desafiar a otro.
* Saber si un entrenador superó un desafío.
* Mostrar por consola cómo entrenarías a tu starter para superar el gimnasio de Ciudad Celeste: adentro hay una nadadora con un Goldeen de nivel 15 y la líder Misty con un Starmie de nivel 18 (para este parcial, ninguno de los dos evoluciona). Mostrá también cómo se consulta si superaste ese gimnasio.
* Modelar el Gimnasio de la Meseta Añil, donde hay que superar el gimnasio de Ciudad Celeste y al entrenador de élite **Gary**, cuyo equipo es un Blastoise de nivel 40 (si no es de tu familia, alcanza con modelarse como una especie sin evolución).

## Punto 4: ¿Sos un Maestro Pokémon?

Cada entrenador tiene su propio criterio para considerarse un Maestro Pokémon, y puede cambiarlo a lo largo de su viaje:
* **Campeón:** superó el Gimnasio de la Meseta Añil.
* **Veterano:** su Pokémon de mayor nivel es de nivel 40 o más.
* **Completo:** tiene el equipo completo.

Se pide saber si un entrenador es un Maestro Pokémon, y mostrar cómo tu entrenador cambia de criterio.

## Punto Bonus: ¡Pika pika!

Agregar a Pikachu, que evoluciona a Raichu (sin evolución). Pikachu no evoluciona por nivel: lo hace solamente si se le da una Piedra Trueno y ya tiene nivel 20 o más.

Se pide que un Pokémon pueda recibir una Piedra Trueno. Si el Pokémon no evoluciona con la piedra, o todavía no tiene el nivel necesario, la operación debe fallar: no puede terminar como si nada hubiera pasado.
```[cite: 1, 2]