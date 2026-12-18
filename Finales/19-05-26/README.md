## Parte A

Un streamer quiere automatizar las recomendaciones de juegos que hace en su canal según el perfil de sus seguidores utilizando distintos filtros. Su objetivo es automatizar la selección basándose en diferentes criterios. Se sabe que:

- Un juego es "adictivo" si tiene un puntaje de reseñas de 85 o más y no pertenece al género "estrategia".
- Un juego es "casual" si el puntaje de reseñas es de 80 o menos y el tiempo estimado de juego no es mayor a 4 horas.
- Para **nuestro streamer**, un juego es candidato para la sección "Maratón de Fin de Semana" si es adictivo.
- Para **otro streamer**, que hace contenido infantil, un juego es candidato si es casual y su desarrollador es "Nintendo".

Sabiendo que habrá más streamers, cada uno con su criterio de selección, y considerando que no vamos a querer cambiar la lógica del programa cada vez que se incorpore un nuevo streamer, y también tomando como base a la representación de un juego mediante el siguiente tipo de dato:

**Haskell**

```haskell
data Juego = Juego {
  titulo :: String,
  desarrollador :: String,
  genero :: String,
  tiempoEstimado :: Number,
  puntaje :: Number
}
```

Responder:

1. ¿Cómo se implementaría una función que obtenga los títulos de los juegos candidatos para un streamer dado a partir de una lista de juegos?
2. En base a la solución, indicar el tipo de un streamer e implementar a los dos streamers mencionados.
3. Indicar cómo y dónde se aplicaron los conceptos de orden superior, composición y aplicación parcial. Explicitar si no se usa alguno de ellos.

## Parte B

Un director de hospital necesita centralizar las compras de insumos médicos críticos con un único laboratorio farmacéutico que tenga stock total de los medicamentos pedidos por los sectores médicos. Eligieron modelarlo bajo el paradigma lógico para poder planificar la compra de materiales.

Base de conocimientos a modo de ejemplo:

**Prolog**

```prolog
laboratorio(labAlfa, [medicamento(ibuprofeno), medicamento(amoxicilina), gasas]).
laboratorio(labBeta, [medicamento(ibuprofeno), medicamento(paracetamol), gasas]).

pideInsumo(pediatria, medicamento(ibuprofeno)).
pideInsumo(quirofano, gasas).
pideInsumo(guardia, medicamento(amoxicilina)).
```

En base a lo anterior, crean distintas versiones del predicado `laboratorioIdeal/2`, que relaciona a los sectores con un posible laboratorio, cuando ese laboratorio tiene todos los insumos que los sectores desean.

**Versión 1:**

```prolog
laboratorioIdeal(Sectores, Laboratorio):-
  findall(Insumo,
    insumoDeseado(Sectores, Insumo),
    Insumos),
  cubreTodos(Insumos, Laboratorio).

insumoDeseado(Sectores, Insumo):-
  member(Sector, Sectores),
  pideInsumo(Sector, Insumo).

cubreTodos(Insumos, Laboratorio):-
  forall(member(Insumo, Insumos),
    (laboratorio(Laboratorio, InsumosDisponibles),
      member(Insumo, InsumosDisponibles))).
```

**Versión 2:**

```prolog
laboratorioIdeal(Secs, L):-
  laboratorio(L, ID),
  forall(
    (member(S, Secs), pideInsumo(S, I)),
    member(I, ID)).
```

Se pide:

1. Comparar las soluciones en términos de expresividad y declaratividad.
2. Analizar la inversibilidad del predicado `laboratorioIdeal/2` de cada solución.
3. Seleccionar una opción base en forma explícita e indicar los cambios requeridos si, en lugar de "cubrir todos los insumos", el requerimiento para un laboratorio fuese "cubrir insumos de todos los sectores médicos (al menos uno de cada uno)".

## Parte C

Contamos con los siguientes requerimientos para un sistema de un club de tecnología, que procesa solicitudes de ingreso automáticas validando contra el reglamento impuesto por los miembros de la comisión directiva. De los postulantes: se sabe el nombre, los lenguajes que maneja, las estrellas de su repositorio de GitHub y las horas semanales disponibles.

La comisión se conforma por miembros, donde cada uno evalúa a los postulantes teniendo en cuenta sus preferencias. Algunos de los miembros son los siguientes:

- Alejandro. Prefiere postulantes cuyo repositorio de GitHub tenga más de 20 estrellas.
- Natalia. Prefiere postulantes que manejen el lenguaje "Smalltalk".
- Santiago. Prefiere ingresantes activos, que dediquen al menos 15 horas semanales al club.

Se cuenta con la siguiente implementación:

**Fragmento de código**

```wollok
class Postulante {
  const property nombre
  const property lenguajes = []
  const property estrellasGithub
  const property horasDisponibles
}

class Miembro {
  const property nombre
}
```

**Fragmento de código**

```wollok
class Club {
  const property postulantes = #{}

  method admitidos(comision) {
    const property aceptados = #{}

    postulantes.forEach { postulante =>
      if(self.cumplePreferencias(comision, postulante)) {
        aceptados.add(postulante)
      }
    }
    return aceptados
  }

  method cumplePreferencias(comision, postulante) {
    return comisión.all { miembro =>
      if(miembro.nombre() == "alejandro") {
        postulante.estrellasGithub() > 20
      } else if(miembro.nombre() == "natalia") {
        postulante.lenguajes().includes("Smalltalk")
      } else if(miembro.nombre() == "santiago") {
        postulante.horasDisponibles() >= 15
      } else false
    }
  }
}
```

Quien desarrolló esta solución argumentó:

- **A.** En caso de tener que contemplar nuevos miembros para la comisión, la solución es fácil de mantener, porque sólo hay que agregar otro if.
- **B.** Alcanza con que la comisión sea una lista de miembros, porque no tiene responsabilidades.
- **C.** La solución podría ser más declarativa.
- **D.** Faltan buenas abstracciones para representar las ideas de dominio.

Se pide:

1. ¿Estás de acuerdo con las afirmaciones anteriores? Justificar en todos los casos.
2. Plantear una solución mejorada en base a los problemas identificados e incluir además el diagrama estático de la nueva solución.