# Criadero de pollos

En un criadero de pollos, tenemos un sistema que se ocupa de monitorear el alimento y la salud de sus animales.

El criadero tiene muchos pollos. De cada uno de ellos se conoce su peso (un número entero), su estado de salud (booleano que indica si está sano) y una descripción (una cadena de caracteres).

Se necesita suministrar diferentes medicamentos a los pollos, lo que les provoca diferentes consecuencias, según qué medicamento sea. Se le suministra de a un medicamento por vez, pero a todos los pollos por igual.

- **Vacuna:** los deja con buena salud y aumenta su peso en 10 unidades.
- **Antibiótico:** también los deja con buena salud y disminuye su peso en tantas unidades como la dosis que se utilice de dicho antibiótico.
- **Pastillitas de colores:** son placebo, no alteran el peso ni la salud, pero se agrega el color de la pastilla al principio de la descripción del pollo.

Es importante que el diseño de la solución permita agregar y quitar medicamentos de forma flexible.

## Funcional

### 1. Implementación en Haskell

**a.** Completar la solución en funcional (con Haskell) utilizando las siguientes funciones tal como están definidas. Usar al menos una vez composición y aplicación parcial.

```haskell
sanar (Pollo peso_ descripcion) =
    Pollo peso True descripcion

aumentarPeso incremento (Pollo peso salud descripcion) =
    Pollo (peso + incremento) salud descripcion

agregarDescripcion agregado (Pollo peso salud descripcion) =
    Pollo peso salud (agregado ++ descripcion)
```

**b.** Mostrar ejemplos de invocación y respuesta de los casos típicos:

i. Suministrar a todos los pollos una vacuna.

ii. Suministrar a todos los pollos una pastilla verde.

iii. Suministrar a todos los pollos un antibiótico con dosis 5.

### 2. Justificación

Justificar los principales conceptos aplicados en la solución, incluyendo (pero no limitándose a) aplicación parcial y composición, señalando dónde fueron utilizados y explicando qué ventajas tienen.

## Objetos

### 3. Implementación en Wollok

**a.** Hacer la solución en objetos (con Wollok) utilizando la siguiente clase tal como está definida:

```wollok
class Pollo {
    var peso = 100
    var estaSano = false
    var descripcion = "coco"

    method sanar() {
        estaSano = true
    }

    method aumentarPeso(incremento) {
        peso += incremento
    }

    method agregarDescripcion(agregado) {
        descripcion = agregado + descripcion
    }
}
```

**b.** Mostrar ejemplos de invocación y respuesta de los casos típicos:

i. Suministrar a todos los pollos una vacuna.

ii. Suministrar a todos los pollos una pastilla verde.

iii. Suministrar a todos los pollos un antibiótico con dosis 5.

## Lógico

### 5. Implementación en Prolog

Se cuenta con una base de conocimiento con la siguiente forma, donde la información de la salud del pollo no es booleana, sino que puede asumir diferentes valores, por ejemplo: saludable, débil, maso, indefinido.

```prolog
pollo(Descripcion, Peso, Salud). % completamente inversible, son todos los pollos.

saludPosible(Salud). % completamente inversible, son todos los estados de salud.
```

Construir una solución en lógico (con Prolog) que permita detectar las siguientes vinculaciones entre el peso y la salud.

**a.** Deducir el promedio de pesos en el que se encuentran todos los pollos de cada una de las saludes determinadas.

**b.** Si es cierto que el promedio de pesos de los pollos de un estado de salud dado es mayor o igual que los promedios de cualquiera de los demás estados de salud de los que haya pollos en el criadero. Es decir, si es cierto que determinada salud es la que cuenta con el mayor peso promedio.

**c.** Analizar la inversibilidad de los predicados realizados.