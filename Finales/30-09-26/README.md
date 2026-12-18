# Paradigmas de Programación — Examen Final

**Fecha:** 30/09/2026

## Condiciones de aprobación

Para aprobar es necesario simultáneamente:

- Completar el 60% del examen.
- Obtener al menos la mitad de los puntos en cada paradigma.

En todas tus respuestas sé puntual, no pierdas el foco de lo que se pregunta. Respuestas en exceso generales son tan malas como respuestas incompletas.

---

# Parte A — Orientación a Objetos (Wollok)

Queremos hacer un pequeño programa para modelar superhéroes y villanos de la empresa "Maravilla". Nos piden implementar los ataques de los personajes a otros personajes teniendo en cuenta que los personajes pueden ser héroes o villanos, y debe ser posible que un héroe se convierta en villano y viceversa.

Un héroe sólo puede atacar a sus enemigos, mientras que un villano puede atacar a cualquier personaje. Luego de dañar al personaje atacado, el otro personaje lo considerará su enemigo.

Un héroe ataca con tanto poder como la suma de los poderes de sus habilidades multiplicada por la cantidad de aliados del héroe.

Un villano en cambio usa su arma para atacar, la cual produce un determinado daño que se calcula como su daño base dividido por su área de efecto.

Tenemos el siguiente planteo para la solución:

```wollok
class Personaje {
    const enemigos = #{}

    method recibirDaño(cantidad) {
        /* Asumir que funciona */
    }

    method agregarEnemigo(personaje) {
        enemigos.add(personaje)
    }
}

class Villano inherits Personaje {
    var property arma

    method atacar(personaje) {
        personaje.recibirDaño(self.daño())
        personaje.agregarEnemigo(self)
    }

    method daño() = arma.dañoBase() /
        arma.areaDeEfecto()
}

class Arma {
    var property dañoBase
    var property areaDeEfecto
}
```

```wollok
class Heroe inherits Personaje {
    const habilidades = #{}
    const aliados = #{}

    method atacar(personaje) {
        if (not enemigos.contains(personaje)) {
            return "El personaje atacado
                    no es un enemigo"
        }

        personaje.recibirDaño(self.daño())
        personaje.agregarEnemigo(self)
    }

    method daño() = aliados.size() * self.poder()

    method poder() =
        habilidades.sum({h => h.poder()})
}

class Habilidad {
    var property poder
}
```

### 1. En base al código, responder Verdadero o Falso y justificar:

a. El ataque de un héroe falla cuando el personaje no es enemigo.

b. Los villanos y héroes no repiten lógica.

c. La solución presenta problemas de delegación de responsabilidades.

d. Los héroes son polimórficos con las habilidades, ya que ambos entienden el mensaje `poder()`.

e. Los objetos que modelan héroes pueden convertirse en villanos.

### 2. Proponer una solución alternativa realizando las mejoras que consideres apropiadas en base a las observaciones del punto anterior.

---

# Parte B — Lógico (Prolog)

Tenemos un predicado `toma/2` que relaciona a una persona con aquella bebida que le gusta tomar.

La bebida puede ser cerveza, que tiene una variedad, un amargor y un porcentaje de alcohol (0 si es cerveza sin alcohol), o vino, que tiene un tipo y una cantidad de años de añejamiento. El vino siempre tiene alcohol. Y también existen gaseosas varias.

### Base de conocimientos

```prolog
toma(juan, coca).
toma(juan, vino(malbec, 3)).
toma(diana, cerveza(golden, 18, 0)).
toma(gisela, cerveza(ipa, 52, 7)).
toma(gisela, vino(malbec, 3)).
toma(edu, cerveza(stout, 28, 6)).
```

### Predicado propuesto

```prolog
tieneProblemas(Persona):-
    findall((C, (toma(Persona, cerveza(C,_,A)), A>0)), Cs),
    findall(V, toma(Persona, vino(V,_)), Vs),
    findall(T, toma(Persona, T), Ts),
    length(Cs, CCs),
    length(Vs, CVs),
    length(Ts, CTs),
    CTs is CCs + CVs.
```

### 1. Explicar cuál es el objetivo del predicado `tieneProblemas/1` (no explicar la forma en que lo resuelve, sólo para qué sirve) y cuál será la respuesta a la consulta:

```prolog
?- tieneProblemas(juan).
```

### 2. Responder Verdadero o Falso y justificar:

a. El predicado `tieneProblemas/1` es inversible.

b. La implementación de `tieneProblemas/1` no es declarativa.

c. La solución planteada resuelve el problema usando polimorfismo.

### 3. Implementar una solución de `tieneProblemas/1` con las mejoras que consideres apropiadas.

---

# Parte C — Funcional (Haskell)

Se cuenta con la siguiente información:

### Para cada medicamento:

```haskell
amoxicilina = cura "infección"
bicarbonato = cura "picazón"
sugestion _ = []
```

```haskell
cura sintoma = filter (/= sintoma)
```

### Para cada enfermedad / conjunto de síntomas:

```haskell
malMovimiento = ["dolor agudo", "hinchazón"]
varicela = repeat "picazón"
```

### Funciones propuestas:

```haskell
mejorMedicamentoPara sintomas = head . filter (idealPara sintomas)

idealPara sintomas medicamento = medicamento sintomas == []
```

### Se pide:

1. Definir el tipo `Medicamento` en base al modelo dado, y explicitar el tipo de la función `mejorMedicamentoPara`.

2. Explicar qué beneficio aporta el uso de orden superior en la definición de `mejorMedicamentoPara`.

3. Definir y explicitar el tipo del ibuprofeno, para que pueda usarse como medicamento, que cure tanto el "dolor agudo" como la "hinchazón" si es de más de 500 miligramos, y de lo contrario cure el "dolor moderado".

   Armar una lista de medicamentos que incluya amoxicilina e ibuprofeno de 400 miligramos. En caso de que se esté aprovechando algún concepto importante para llevarlo a cabo, mencionarlo.

4. ¿Cuáles son los resultados de evaluar las siguientes consultas? Justificar conceptualmente. En caso de errores o comportamientos inesperados, indicar cuáles son y dónde ocurren.

   a.

   ```haskell
   mejorMedicamentoPara malMovimiento (repeat bicarbonato)
   ```

   b.

   ```haskell
   mejorMedicamentoPara varicela [sugestion, bicarbonato, amoxicilina]
   ```