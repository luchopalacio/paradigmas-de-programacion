# Parte A - Funcional / Haskell

Un clan samurái está reclutando guerreros. Hay distintos criterios según los maestros del clan.

- Hay un maestro para quien un guerrero es candidato si es habilidoso con al menos 7 de habilidad.
- Hay otro maestro para quien un guerrero es candidato si es honorable, es decir, que no tiene deshonra entre sus características.

Se tiene el siguiente código:

```haskell
data Guerrero = UnGuerrero {
    nombre :: String,
    habilidad :: Habilidad,
    caracteristicas :: [String]
}

habilidoso :: Habilidad -> Guerrero -> Guerrero
habilidoso minimo guerrero = habilidad guerrero >= minimo

honorable :: Guerrero -> Bool
honorable guerrero = not elem "deshonra" (caracteristicas guerrero)
```

Y se cuenta con la siguiente definición, según la variante de lenguaje que se use:

```haskell
type Habilidad = Int     -- Haskell normal
type Habilidad = Number  -- Haskell con PdePreludat
```

### Consignas

1. Arreglar los errores que encuentre en el código anterior. (Errores que hacen que el código no funcione, hay al menos uno).

2. Completar la codificación de una función que obtenga los nombres de los candidatos a reclutar, dado un maestro y una lista de guerreros.

```haskell
type Maestro = 

reclutas :: Maestro -> [Guerrero] -> [String]
reclutas maestro guerreros =                                    guerreros
```

3. Mostrar dos ejemplos de consulta de la función anterior, uno para cada maestro (asumir que ya hay una lista de guerreros de ejemplo).

4. Reescribir de una manera alternativa la función `honorable` utilizando adecuadamente la función `.` (composición). (Y arreglando los errores si los hubiera detectado en el ítem 1).

---

# Parte B - Lógico / Prolog

Un grupo de músicos quiere formar una banda, pero deben asegurarse de que haya al menos un integrante que toque cada instrumento necesario para la banda.

Han decidido modelar esto bajo el paradigma lógico para tener mejor visibilidad de las combinaciones posibles y elegir más fácilmente.

Se tiene esta base de conocimientos a modo de ejemplo:

```prolog
musico(luis, guitarra).
musico(luis, bajo).

musico(ana, voz). % La voz se considera un instrumento
musico(ana, teclado).

musico(juan, bateria).

musico(maria, voz).
musico(maria, guitarra).

instrumentosRequeridosParaBandaDe(rock, [guitarra, bateria, bajo, voz]).
instrumentosRequeridosParaBandaDe(jazz, [teclado, saxo, contrabajo, bateria]).
```

El predicado `bandaPosible/2` pretende verificar que, dado un conjunto de músicos y un género musical, se puede conformar una banda de ese género, ya que los músicos cubren todos los instrumentos requeridos.

Se considera que un músico puede tocar más de un instrumento, por lo que la banda podría tener menos integrantes que instrumentos requeridos.

### Primera solución

```prolog
bandaPosible(Musicos, Genero):-
    instrumentosRequeridosParaBandaDe(Genero, InstrumentosRequeridos),
    findall(Instrumento,
            instrumentoDeAlgunMusico(Musicos, Instrumento),
            InstrumentosDisponibles),
    cubreTodos(InstrumentosRequeridos, InstrumentosDisponibles).

instrumentoDeAlgunMusico(Musicos, Instrumento):-
    member(Musico, Musicos),
    musico(Musico, Instrumento).

cubreTodos(InstrumentosRequeridos, InstrumentosDisponibles):-
    forall(member(Instrumento, InstrumentosRequeridos),
           member(Instrumento, InstrumentosDisponibles)).
```

Esta solución resuelve el problema planteado correctamente, pero alguien propone una nueva solución.

### Segunda solución

```prolog
bandaPosible(G, B):-
    instrumentosRequeridosParaBandaDe(B, I),
    forall(instrumentoDeAlgunMusico(G, II), member(II, I)).
```

Aun sumando el predicado auxiliar que reutiliza, evidentemente la nueva solución es más breve que la anterior...

### Consignas

1. ¿Es correcta?
2. ¿Es más expresiva?
3. ¿Es más declarativa?
4. Mostrar ejemplos de consulta y respuesta que muestren qué tan inversibles son ambas soluciones.

---

# Parte C - Objetos / Wollok

Estamos modelando parte del sistema de una ferretería, donde se quiere conocer el precio de los productos adquiridos en una compra.

Sabemos que el precio de cada producto se calcula como el precio base del mismo, al cual se le hace un recargo de un porcentaje según el país de origen.

Por ejemplo:
- Para Uruguay actualmente sería del 10%.
- Para Brasil actualmente sería del 7%.

Además:

- El precio base de una herramienta es 10 veces su peso en gramos.
- Para los materiales de construcción, el precio base se indica de manera explícita para cada uno.
- Al momento, no hay productos que no sean herramientas o materiales de construcción.

Se tiene el siguiente código:

```wollok
class Compra {
    const productos = []

    method totalAPagar() =
}

class Producto {
    var origen

    method precio() =
}

class Herramienta inherits Producto {
    method precioBase() = peso * 10
}

class MaterialDeConstruccion inherits Producto {
    var property precioBase
}
```

### Consignas

1. Completar la solución, modelando los orígenes e implementando el método `totalAPagar()`, `precio()` y los demás métodos y definiciones que sean necesarios para poder calcular el total a pagar de una compra de productos de la ferretería.

2. Indicar si es Verdadero (V) o Falso (F) y justificar brevemente:

   - Hay polimorfismo en `precio()`, a pesar de que haya una sola implementación de dicho método que es la misma para todos los productos.

   - Si se agregaran nuevas cosas que se puedan comprar en la ferretería para las cuales las clases ya definidas no fueran adecuadas, la clase de la que se instanciarían estos nuevos objetos debe también heredar de `Producto`.

3. Se agregan algunas herramientas que son de uso profesional, en las que su precio base es también su peso por 10, pero para el precio final, luego de aplicarle el recargo del país de origen, se le suman siempre $10.000 de la licencia profesional.

   Modificar la solución para contemplar este nuevo requerimiento.