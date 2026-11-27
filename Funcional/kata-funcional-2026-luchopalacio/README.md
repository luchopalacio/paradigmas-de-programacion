[![Review Assignment Due Date](https://classroom.github.com/assets/deadline-readme-button-22041afd0340ce965d47ae6ef1cefeee28c7c493a6346c4f15d667ab976d596c.svg)](https://classroom.github.com/a/a0RObRKx)
# Kata funcional


## Integrante


- Luciano Palacio ([luchopalacio](https://github.com/luchopalacio))


## Objetivos


En esta kata los objetivos son


- Verificar que tenés correctamente instalado el entorno
- Familiarizarte con el uso del lenguaje Haskell y de la herramienta Visual Studio Code
- Que entiendas el circuito básico de toda kata, bajando el enunciado desde un repositorio, completando el ejercicio y subiendo tu solución
- Utilizar pruebas automatizadas para facilitar la validación del código que escribís


## Enunciado


Implementar la función `nivelDeCool` la cual permite determinar que tan cool es una persona en base a su nombre y serie favorita. El nivel es un número que se calcula siguiendo estas reglas:


- Nivel 3 (Máximo): Si su serie favorita es "Hey Arnold!" o si el nombre es un palíndromo (se lee igual al derecho y al revés).
- Nivel 2: Si no cumple lo anterior, pero el nombre de su serie favorita tiene igual o más caracteres que su propio nombre.
- Nivel 0: Si su serie favorita es "Gravity Falls" (sabemos que pensabas que era cool, pero no lo es).
- Nivel 1: Para cualquier otro caso.

También debe desarrollar los tests unitarios tomando en cuenta las clases de equivalencia.