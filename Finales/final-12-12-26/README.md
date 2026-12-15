# Paradigmas de Programación - Examen Final

**Fecha:** 14/12/2026

## Condiciones de aprobación

Para aprobar es necesario simultáneamente:

- completar el 60% del examen, y
- obtener al menos la mitad de los puntos en cada paradigma.

> En todas tus respuestas sé puntual, no pierdas el foco de lo que se pregunta. Respuestas en exceso generales son tan malas como respuestas incompletas.

---

## Enunciado

En una bodega vitivinícola, contamos con un sistema que se ocupa de monitorear la maduración y el estado de sus barricas de roble.

La bodega tiene muchas barricas. De cada una de ellas se conoce su intensidad aromática (un número entero), su estado de equilibrio (booleano que indica si está equilibrada) y una nota de cata (una cadena de caracteres).

Se necesita aplicar diferentes **procesos enológicos** a las barricas, lo que les provoca diferentes consecuencias, según qué proceso sea. Se aplica de a un proceso por vez, pero a todas las barricas por igual:

- Una **oxigenación suave** las deja equilibradas y aumenta su intensidad en 10 unidades.
- El **trasiego con sulfitos** también las deja equilibradas, y disminuye su intensidad en tantas unidades como la dosis en miligramos que se utilice de dicho sulfito.
- Hay unos **lacres de colores** que son puramente identificatorios: no alteran la intensidad ni el equilibrio, pero se agrega el color del lacre al principio de la nota de cata de la barrica.

Es importante que el diseño de la solución permita agregar y quitar procesos enológicos de forma flexible.

---

## Parte A - Funcional

### 1. Procesos enológicos

Implementar los 3 procesos enológicos mencionados utilizando las siguientes funciones tal como están definidas. Aprovechar el uso de *composición* y *aplicación parcial* cuando se pueda.

```haskell
equilibrar (Barrica intensidad _ nota) =
    Barrica intensidad True nota

aumentarIntensidad incremento (Barrica intensidad equilibrada nota) =
    Barrica (intensidad + incremento) equilibrada nota

agregarNota agregado (Barrica intensidad equilibrada nota) =
    Barrica intensidad equilibrada (agregado ++ nota)
```

### 2. Aplicación a todas las barricas

Desarrollar e indicar el tipo de una función que, dado un proceso enológico, lo aplique a todas las barricas. Mostrar ejemplos de invocación para los siguientes casos:

- **a.** Aplicar a todas las barricas una oxigenación suave.
- **b.** Aplicar a todas las barricas un lacre rojo.
- **c.** Aplicar a todas las barricas un trasiego con sulfitos con dosis 5 mg.

### 3. Conceptos

Justificar si estos conceptos fueron aplicados o no en la solución:

- **a.** Aplicación Parcial
- **b.** Composición
- **c.** Orden superior
- **d.** Pattern Matching

Señalar dónde fueron utilizados y explicar qué ventajas aportan a la misma.

---

## Parte B - Objetos

### 1. Modelado de bodegas

A partir de la siguiente definición para una barrica, modelar las bodegas que poseen un conjunto de barricas y una secuencia de **procesos enológicos**. Hacer que se puedan aplicar los procesos, en orden, a todas las barricas de las bodegas.

```wollok
class Barrica {
    var intensidad = 100
    var estaEquilibrada = false
    var notaDeCata = "roble"

    method equilibrar() {
        estaEquilibrada = true
    }

    method aumentarIntensidad(incremento) {
        intensidad += incremento
    }

    method agregarNota(agregado) {
        notaDeCata = agregado + notaDeCata
    }
}
```

### 2. Instanciación

Instanciar una bodega con 3 barricas y la siguiente secuencia de procesos: oxigenación suave, lacre rojo, trasiego con sulfitos con dosis 5 mg.

¿Qué se espera que suceda al aplicar todos los procesos?

### 3. Responder

- **a. Polimorfismo:** identificar qué objetos se utilizan polimórficamente, qué mensaje permite hacerlo y qué parte de la solución los utiliza de esa manera. Explicar cómo incorporar un nuevo proceso sin modificar el código que lo aplica a todas las barricas.
- **b. Efecto colateral:** al aplicar un proceso a la bodega, ¿se produce un efecto colateral? Identificar sobre qué objetos y qué estado se modifica. Explicar qué diferencia hay con la aplicación de un proceso en la solución funcional.

---

## Parte C - Lógico

Se cuenta con una base de conocimiento que describe las barricas de la bodega. En este caso, la maduración no se representa mediante un booleano, sino mediante estados como `enPunto`, `astringente`, `avanzada` y `enEvolucion`. Contamos con los siguientes hechos:

```prolog
barrica(NotaDeCata, Intensidad, Maduracion).
maduracionPosible(Maduracion).
```

Ambos predicados **son completamente inversibles**. `barrica/3` describe todas las barricas de la bodega y `maduracionPosible/1` enumera todos los estados de maduración válidos. Puede haber estados válidos que no tengan barricas.

### 1. Definir los siguientes predicados

- **a.** `promedioIntensidad(Maduracion, Promedio)`, que relaciona un estado de maduración con el promedio de intensidad de las barricas que se encuentran en ese estado. Si no hay barricas en ese estado, el predicado debe fallar.
- **b.** `maduracionConMayorPromedio(Maduracion)`, que se cumple cuando el estado tiene barricas y su promedio de intensidad es mayor o igual que el de cualquier otro estado con barricas. Si varios estados empatan en el mayor promedio, debe cumplirse para todos ellos.

### 2. Inversibilidad

Analizar la inversibilidad de ambos predicados. Justificar las respuestas a partir de la implementación.