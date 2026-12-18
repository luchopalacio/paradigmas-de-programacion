# Final de Paradigmas
Fecha: 13/12/2025

## Parte A - Objetos

Queremos modelar un pequeño programa para simular Satélites que interactúan en órbita. Nos piden implementar la disrupción de señal de los satélites a otros satélites, teniendo en cuenta que los satélites pueden ser de Defensa o de Comunicaciones, y debe ser posible que un satélite cambie de rol (de Defensa a Comunicaciones y viceversa).

Un Satélite de Defensa solo puede atacar (interferir) a sus blancos preasignados (enemigos), mientras que un Satélite de Comunicaciones puede interferir a cualquier satélite. Luego de dañar al satélite atacado, el otro satélite lo considerará su enemigo.

Un Satélite de Defensa interfiere con tanta Fuerza de Interferencia como la suma de la potencia de sus Antenas multiplicada por la cantidad de Paneles Solares que posee. Un Satélite de Comunicaciones, en cambio, usa un Emisor de Ruido para interferir, el cual produce una determinada disrupción que se calcula como su potencia base dividida por su ancho de banda.

Tenemos el siguiente planteo para la solución:

```wollok
class Satelite {
  const enemigos = #{}

  method recibirDaño(cantidad) {
    /* Asumir que funciona */
  }

  method agregarEnemigo(satelite) {
    enemigos.add(satelite)
  }
}

class SateliteComunicaciones inherits Satelite {
  var property emisor

  method interferir(satelite) {
    satelite.recibirDaño(self.fuerzaDeEmisor())
    satelite.agregarEnemigo(self)
  }

  method fuerzaDeEmisor() =
    emisor.potenciaBase() / emisor.anchoDeBanda()
}

class EmisorDeRuido {
  var property potenciaBase
  var property anchoDeBanda
}

class SateliteDefensa inherits Satelite {
  const antenas = #{}
  const panelesSolares = #{}

  method interferir(satelite) {
    if (not enemigos.contains(satelite)) {
      return "El satélite interferido no es un blanco"
    }

    satelite.recibirDaño(
      self.fuerzaDeInterferencia()
    )
    satelite.agregarEnemigo(self)
  }

  method fuerzaDeInterferencia() =
    panelesSolares.size() *
    antenas.sum { a => a.potencia() }
}

class Antena {
  var property potencia
}
```

### 1. Verdadero o Falso y justificar

a. La interferencia de un Satélite de Defensa no maneja correctamente el caso de interferir a un satélite que no es un blanco.

b. Hay lógica común entre los Satélites de Comunicaciones y los Satélites de Defensa que podría generalizarse.

c. No hay problemas de delegación en la solución.

d. Para que un Satélite de Defensa se convierta en Satélite de Comunicaciones alcanza con instanciar `SateliteComunicaciones`, inicializándolo con el `EmisorDeRuido` que corresponda y los enemigos que tenía la instancia original de la clase `SateliteDefensa`.

### 2. Propuesta de solución

Proponer una solución alternativa realizando las mejoras que consideres apropiadas en base a las observaciones del punto anterior.

---

## Parte B - Lógico

Tenemos un predicado `realiza/2` que relaciona a un científico con aquel descubrimiento que le gusta realizar. El descubrimiento puede ser de Física, que tiene una rama y un año (0 si es una teoría sin confirmar), o de Biología, que tiene un organismo y un campo de estudio. Los descubrimientos de Biología siempre tienen impacto. Y también existen otras Observaciones Varias.

```prolog
realiza(carl, observacion(jupiter)).
realiza(carl, fisica(cuantica, 1950)).
realiza(marie, fisica(nuclear, 0)).
realiza(albert, biologia(celula, genetica)).
realiza(albert, fisica(cuantica, 1950)).
realiza(neil, biologia(bacteria, microbiologia)).
```

```prolog
faltaDeFondo(Cientifico):-
    findall(D,
        (realiza(Cientifico, fisica(_, A)), A > 0),
        Ds),
    findall(B,
        realiza(Cientifico, biologia(B, _)),
        Bs),
    findall(T,
        realiza(Cientifico, T),
        Ts),
    length(Ds, CDs),
    length(Bs, CBs),
    length(Ts, CTs),
    CTs is CDs + CBs.
```

### 1. Análisis del predicado

Explicar cuál es el objetivo del predicado `faltaDeFondo/1` (no explicar la forma en que lo resuelve, sólo para qué sirve) y cuál será la respuesta a la consulta:

```prolog
?- faltaDeFondo(marie).
```

### 2. Verdadero o Falso y justificar

a. El predicado `faltaDeFondo/1` no es inversible.

b. La solución planteada para `faltaDeFondo/1` es declarativa.

c. La solución planteada podría mejorarse usando polimorfismo.

### 3. Implementación

Implementar una solución de `faltaDeFondo/1` con las mejoras que consideres apropiadas.

---

## Parte C - Funcional

Se cuenta con la siguiente información:

```haskell
-- Productos para el auto
filtroAire = corrige "ralentí inestable"
lubricante = corrige "fricción excesiva"
antioxidanteEspecial _ = []

corrige defecto = filter (/= defecto)

-- Para cada conjunto de defectos / fallas:
fallaComunMotor = ["ralentí inestable", "humo negro"]
desgasteExtremo = repeat "fricción excesiva"

mejorProductoPara defectos =
    head . filter (idealPara defectos)

idealPara defectos producto =
    producto defectos == []
```

### a. Tipos

Definir el tipo `Producto` en base al modelo dado, y explicitar el tipo (signatura) de la función `mejorProductoPara`.

### b. Orden Superior

Explicar qué beneficio aporta el uso de Orden Superior en la definición de `mejorProductoPara`.

### c. Implementación del freno

Definir e implementar el freno que, si el freno es cerámico, corrige tanto el "chillido al frenar" como el "recorrido largo del pedal". De lo contrario, solo cura el "desgaste moderado del disco".

### d. Análisis de evaluación

¿Qué sucederá al evaluar las siguientes consultas? Justificar conceptualmente. En caso de errores o comportamientos inesperados, indicar cuáles son y dónde ocurren.

**Consulta 1:**

```haskell
mejorProductoPara fallaComunMotor (repeat filtroAire)
```

**Consulta 2:**

```haskell
mejorProductoPara desgasteExtremo [antioxidanteEspecial, lubricante, filtroAire]
```