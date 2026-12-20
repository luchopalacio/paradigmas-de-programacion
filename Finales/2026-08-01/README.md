# Paradigmas de Programación - Examen Final
**Fecha:** 01/08/2026

## Condiciones de aprobación

* Para aprobar es necesario simultáneamente:
  * completar el 60% del examen, y
  * obtener al menos la mitad de los puntos **en cada paradigma**.
* **En todas tus respuestas sé puntual**, no pierdas el foco de lo que se pregunta. Respuestas en exceso generales son tan malas como respuestas incompletas.

---

## Parte A - Funcional

### El Reino Subterráneo de Hallownest

En un vasto y antiguo reino subterráneo habitado por insectos, pequeños guerreros se equipan con amuletos mágicos para adentrarse en cuevas peligrosas y enfrentar desafíos ancestrales.
De cada Caballero conocemos su nombre, su cantidad de alma (energía mágica), su vida (medida en máscaras) y una lista con los nombres de los amuletos que lleva equipados en su travesía.

```haskell
type Amuleto = Caballero -> Caballero

data Caballero = Caballero {
  nombre :: String,
  alma :: Number,
  vida :: Number,
  amuletosEquipados :: [String]
} deriving (Show, Eq)
```

### Consignas
1. Cada amuleto que se equipa debe, además de aplicar su efecto numérico o textual, agregar su propio nombre al final de la lista de amuletosEquipados del caballero para mantener su registro de amuletos. Implementar los siguientes amuletos como funciones transformadoras de un caballero, evitando repetir lógica:

- Brújula Caprichosa: No altera la vida o alma, pero agrega el prefijo **"Explorador "** al nombre.

- Fuerza Irrompible: Aumenta la vida del caballero en 2 máscaras.

2. Antes de descender a los abismos, los caballeros se organizan en grupos hasta estar aptos. Se considera que un caballero es fuerte si su vida es al menos 5 o su alma es mayor a 80.

```haskell

aptoParaExpedición :: [Caballero] -> Bool
aptoParaExpedición grupo = length (filter (\c -> vida c >= 5 || alma c > 80) grupo) >= 3

```

A partir de esta implementación:

- Explicar cuándo un grupo de caballeros está listo para la expedición.

- Indicar si la solución aplica los siguientes conceptos: a) Composición; b) Aplicación Parcial; c) Orden superior; d) División en subtareas. En caso afirmativo, indicar dónde.

- Reescribir la solución para que aparezcan los conceptos faltantes del punto anterior (y manteniendo los que ya tiene), aclarando dónde aparece cada uno en la nueva versión.

3. Si un caballero posee una lista infinita de amuletos equipados, responder justificando conceptualmente:

- ¿Es posible evaluar si su nombre comienza con "Explorador " tras equiparse la Brújula Caprichosa como primer amuleto?

- ¿Es posible evaluar la función aptoParaExpedición si uno de los caballeros del grupo tiene esta lista infinita de amuletos?

## Parte B - Lógico

### Diplomacia en el Imperio

En un imperio galáctico, diferentes grandes clanes compiten por la influencia territorial, el control de recursos estratégicos y el favor del Emperador a través de complejos tratados. Disponemos de hechos que describen a los clanes, sus recursos principales y las relaciones diplomáticas directas que han firmado:

**Base de conocimientos:**

```prolog
% clan(NombreClan, Miembros, RecursoPrincipal).
clan(atreides, 1500, especia).
clan(harkonnen, 3000, manoDeObra).
clan(corrino, 5000, tecnología).
clan(ordos, 1200, tecnología).
clan(vernian, 800, minerales).
```

```prolog
% tratadoDirecto(ClanA, ClanB). (No es simétrico)
tratadoDirecto(atreides, corrino).
tratadoDirecto(harkonnen, corrino).
tratadoDirecto(ordos, vernian).
tratadoDirecto(atreides, vernian).
```

### Consignas

A partir de la base de conocimientos, resolver:

1. Los tratados en el imperio son siempre bilaterales. Desarrollar el predicado `estanAliados/2` de manera tal que, si existe un hecho directo entre A y B (en cualquier orden), el sistema sea capaz de reconocer la relación de forma simétrica. Asegurar que el predicado sea completamente inversible.

2. En el senado imperial, se considera que un clan es `influyente/1` si tiene al menos 3 alianzas con clanes distintos y, además, ninguno de sus aliados comparte exactamente el mismo recurso principal que dicho clan (a este criterio lo llamamos diversidad comercial). Se propone la siguiente implementación:

```prolog
influyente(Clan) :-
  cantidadSuficienteDeAliados(Clan),
  cumpleDiversidadComercial(Clan).

cantidadSuficienteDeAliados(Clan) :-
  findall(AliadoDiverso,
    ( estanAliados(Clan, AliadoDiverso),
      tieneRecursoDistinto(Clan, AliadoDiverso)
    ),
    AliadosDiversos),
  length(AliadosDiversos, CantidadDiversos),
  CantidadDiversos >= 3.

cumpleDiversidadComercial(Clan) :-
  clan(Clan, _, RecursoClan),
  forall(
    ( clan(OtroClan, _, RecursoOtro),
      RecursoOtro \= RecursoClan
    ),
    estanAliados(Clan, OtroClan)
  ).

tieneRecursoDistinto(ClanA, ClanB) :-
  clan(ClanA, _, RecursoA),
  clan(ClanB, _, RecursoB),
  RecursoA \= RecursoB.
```

A partir de esta versión, resolver:

- Detectar al menos dos errores en la solución propuesta.
- Corregir la implementación para que respete el enunciado original.

---

## Parte C - Objetos

### Se abre el telón

Una prestigiosa compañía de teatro independiente organiza sus temporadas artísticas coordinando el esfuerzo de diversos actores bajo la dirección de obras de alta exigencia física e intelectual. En la compañía participan distintos tipos de actores, como actores de método, actores de improvisación y estrellas dramáticas, y cada uno realiza su aporte artístico de una manera particular.

Se propone la siguiente implementación inicial para saber si una compañía puede estrenar una obra:

**Fragmento de código:**

```javascript
class Actor {
  var tipo
  var energia      // 0 a 100
  var experiencia  // en años

  method aporteArtistico() {
    if (tipo == "metodo") {
      return experiencia * (energia / 10)
    }
    if (tipo == "improvisacion") {
      if (energia <= 25) {
        return 50
      }
      return 25
    }
    return 120
  }
}

class ObraTeatral {
  var dificultad
  var aporteMinimo
}

class Compania {
  var elenco = []
  var director

  method puedeEstrenar(obra) {
    var aporteTotal = 0
    var estables = 0

    elenco.forEach({ actor =>
      aporteTotal += actor.aporteArtistico()
      if (actor.energia() >= 50) {
        estables = estables + 1
      }
    })
    return aporteTotal >= obra.aporteMinimo()
      || estables >= 3
  }
}
```

### Consignas

1. A partir de esta implementación, detectar errores conceptuales en la solución propuesta y corregir la implementación para que respete el comportamiento esperado del dominio.

2. Sobre la versión corregida en el punto anterior, desarrollar el método `estrenar(obra)` en la clase `Compania`. Al realizarse el estreno:
   - Si la obra no puede ser estrenada debido a que no cumple las condiciones de viabilidad, no deben realizarse efectos colaterales.
   - Si, en cambio, se estrena con éxito:
     - Cada integrante de la compañía reduce su energía según la exigencia física de la obra (calculada como `dificultad / 5` puntos de energía). Tener en cuenta que la *Estrella Dramática* sufre el doble de este desgaste que los demás. Además, la energía nunca puede quedar por debajo de cero, ese es el mínimo.
     - Por otra parte, cada integrante incrementa su experiencia profesional en 1 año.
