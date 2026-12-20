# EXAMEN FINAL
Fecha: 19/07/2025

## PARTE A - Lógico

Dada la siguiente base de conocimiento que modela las visitas de gente a atracciones de un parque de diversiones, y si disfrutaron de las mismas:

```prolog
subioA(prudencio, montaniaRusa(hulk)).
subioA(prudencio, autosChocadores).
subioA(hermenegildo, montaniaRusa(rockit)).
subioA(hermenegildo, simulador(minions)).
subioA(hermenegildo, autosChocadores).
subioA(rigoberta, simulador(ikran)).
subioA(brunilda, simulador(simpsons)).

disfruto(prudencio, montaniaRusa(hulk)).
disfruto(prudencio, autosChocadores).
disfruto(hermenegildo, simulador(minions)).
disfruto(rigoberta, simulador(ikran)).

laPasoMal(Persona) :-
    findall(
        Juego,
        (subioA(Persona, Juego), disfruto(Persona, Juego)),
        Juegos
    ),
    length(Juegos, CantidadJuegos),
    CantidadJuegos is 0.
```

Se pide:

**1.** Analizar la solución teniendo en cuenta buenas prácticas dentro del paradigma y proponer una solución alternativa.

**2.** Analizar la inversibilidad del predicado `laPasoMal/1` y, en caso de que no sea inversible, modificar todo lo que sea necesario para que lo sea.

**3.** ¿Qué sería necesario agregar para decir que Brunilda no disfrutó para nada subirse al simulador de los Simpsons? ¿Por qué? ¿Con qué concepto está relacionado?

---

## PARTE B - Funcional

Dado el siguiente fragmento de código en Haskell:

```haskell
data Cafe = Cafe {
    tipo :: String,
    tamanio :: String,
    calorias :: Number,
    precio :: Number
} deriving (Show)

type Agregado = Cafe -> Cafe

aumentarPrecio monto cafe =
    cafe { precio = precio cafe + monto }

modificarCalorias modificacion cafe =
    cafe { calorias = (modificacion . calorias) cafe }

extraAzucar :: Agregado
extraAzucar = implementame

extraCapuchino :: Agregado
extraCapuchino = implementame
```

Se pide:

**1.** Indicar los tipos de las funciones `aumentarPrecio` y `modificarCalorias`.

**2.** Implementar los agregados `extraAzucar` y `extraCapuchino` usando composición y aplicación parcial de funciones, de forma tal que:

- **a. Extra azúcar:** aumente al doble las calorías del café y su precio sea 50 más caro.
- **b. Extra capuchino:** le sume 10 calorías al café y su precio sea 100 más caro.

**3.** Dada una lista infinita de agregados, podríamos filtrar los 5 primeros agregados que nos den un café con más de 100 calorías. Implemente la solución y justifique conceptualmente su respuesta.

---

## PARTE C - Objetos

Se cuenta con información de los restaurantes: se conocen los platos de su menú, y para cada uno de los platos se sabe el origen, chef que lo cocina, la cantidad de calorías y si contiene gluten.

También hay críticos de restaurantes que conforman un jurado. Cada crítico evalúa los restaurantes teniendo en cuenta su preferencia. Todos los críticos quieren que el restaurante sea premiado, pero además tenemos exigencias extra:

- Algunos prefieren los restaurantes con variedad, entendiendo esta como más de 50 platos en su menú.
- Otros prefieren los restaurantes "light", que son aquellos que tienen sólo platos de menos de 300 calorías.
- Después tenemos a gente que combina cualquiera de las preferencias, y espera que todas se cumplan.

Queremos que sea fácil incorporar nuevas preferencias.

### Código inicial

```wollok
class Critico {
    var property preferencia = "variedad"

    method leGusta(restaurant) {
        if (preferencia == "variedad") {
            return restaurant.platos().size() > 50 && restaurant.esPremiado()
        }

        if (preferencia == "light") {
            return restaurant.platos().filter { plato => plato.calorias() >= 300 }.size() == 0 && restaurant.esPremiado()
        }

        return restaurant.platos().filter { plato => plato.calorias() >= 300 }.size() == 0 && restaurant.platos().size() > 50 && restaurant.esPremiado()
    }
}

class Restaurant {
    var property platos = []
    var property esPremiado = false
}

class Plato {
    var property origen
    var property chef
    var property calorias
    var property tieneGluten
}
```

_El enunciado esta cortado, asi que simplemente voy a mejorar el codigo propuesto_
