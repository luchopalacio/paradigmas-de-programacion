# Paradigmas de Programación — Examen Final 

Fecha: 22/02/2025

---
# Parte A - Objetos / Wollok

Se desea conocer cuáles son los jugadores buenos de un equipo. Puede haber distintos jugadores, y para saber cuándo un jugador es bueno depende de su posición.

Se sabe que ser un buen mediocampista es difícil, porque todo buen mediocampista debe antes ser buen defensor.

El siguiente código resuelve el problema y funciona correctamente:

```wollok
class Equipo {
    var jugadores

    method jugadoresBuenos() {
        var buenos = []
        jugadores.forEach({ jug =>
            if (jug.esArquero() && jug.atajaPenales()) { buenos.add(jug) }
            if (jug.esDefensor() && jug.marcaMucho()) { buenos.add(jug) }
            if (jug.esMediocampista() && jug.marcaMucho() && jug.pasaBien()) { buenos.add(jug) }
        })
        return buenos
    }
}

class Jugador {
    var porcentajeBuenosPases
    var penalesAtajados
    var cantMarcas
    var posicion

    method esArquero() = posicion == "Arquero"
    method esDefensor() = posicion == "Defensor"
    method esMediocampista() = posicion == "Mediocampista"

    method atajaPenales() = penalesAtajados > 2
    method marcaMucho() = cantMarcas > 2
    method pasaBien() = porcentajeBuenosPases > 0.75
}
```

### Consignas

**1.** Responde Verdadero o Falso justificando en todos los casos.

- a. El método `jugadoresBuenos()` no produce efecto en el estado interno del Equipo luego de ejecutarse.
- b. La solución tiene problemas de declaratividad.
- c. Para agregar un nuevo tipo de jugador (el delantero, por ejemplo) sólo debo modificar la clase Jugador.
- d. La responsabilidad de saber si un jugador es bueno está mal asignada.

**2.** Codificar una solución superadora, sin repetición de lógica, en el lenguaje Wollok que resuelva los problemas mencionados anteriormente (y otros que existan) y además **siga permitiendo que un jugador cambie de posición en cualquier momento** y **agregando al delantero**, que es bueno cuando hizo más de 10 goles.

---

## Parte B - Lógico / Prolog

Se tiene el siguiente código Prolog para un sistema de compras de supermercado.

| Base de conocimientos | Base de conocimientos |
|:---|:---|
| `ingrediente(panqueque, huevo).` | `come(jony, panqueque).` |
| `ingrediente(panqueque, harina).` | `come(jony, flan).` |
| `ingrediente(flan, huevo).` | `come(moro, tortilla).` |
| `ingrediente(flan, leche).` | `come(moro, churrasco).` |
| `ingrediente(churrasco, carne).` | `come(ivo, flan).` |

### Consignas

**1.** Se desea conocer qué personas son quisquillosas, lo que ocurre cuando **sólo comen comidas con un mismo ingrediente**.

En el ejemplo:
- Jony es quisquilloso porque sólo come cosas con huevo.
- Ivo también es quisquilloso porque sólo come cosas con leche.
- Moro no es quisquillosa.

Se tienen las siguientes soluciones con problemas. **Para cada caso justificar conceptualmente por qué tiene problemas**:

**a.**

```prolog
quisquillosa(Persona) :-
    come(Persona, _),
    forall(
        come(Persona, Comida),
        ingrediente(Comida, Ingrediente)
    ).
```

**b.**

```prolog
quisquillosa(Persona) :-
    ingrediente(_, Ingrediente),
    forall(
        come(Persona, Comida),
        ingrediente(Comida, Ingrediente)
    ).
```

**c.**

```prolog
quisquillosa(Persona) :-
    come(_, Comida),
    forall(
        come(Persona, Comida),
        ingrediente(Comida, Ingrediente)
    ).
```

**2.** Codificar una solución superadora, correcta conceptualmente, pero que en lugar de usar `forall/2` use `not/1`.

---

## Parte C - Funcional / Haskell

Dadas las siguientes definiciones:

```haskell
habilidades :: Persona -> [Habilidad]
sirve :: Problema -> Habilidad -> Bool
```

### Consignas

**1.** Usando las funciones `habilidades` y `sirve`, definir una función `podrianAyudar` que dado un problema y una lista de personas permita saber qué personas tienen alguna habilidad que sirva para el problema recibido.

**2.** Indicar qué concepto/s de los siguientes se está/n utilizando en la solución anterior y para qué:

- a. Orden Superior
- b. Composición
- c. Aplicación Parcial
- d. Pattern matching

**3.** Si `habilidades` devolviera una lista infinita de habilidades para una persona, ¿cómo se comportaría `podrianAyudar` si dicha persona estuviera en la lista recibida?