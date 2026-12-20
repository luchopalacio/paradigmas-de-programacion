class Equipo {
    const jugadores = []

    method aniadirJugador(jugador) { jugadores.add(jugador) }

    method jugadoresBuenos() = jugadores.filter( { jugador => jugador.esBueno() } )
}

class Jugador {
    var property porcentajeBuenosPases
    var property penalesAtajados
    var property cantMarcas
    var property goles
    var posicion

    method cambiarPosicion(nuevaPosicion) { posicion = nuevaPosicion }

    method esBueno() = posicion.juegaBien(self)
}

class Posicion {
    method juegaBien(jugador) = self.estadistica(jugador) > self.umbral()

    method estadistica(jugador)

    method umbral()
}


object arquero inherits Posicion {
    const penalesAtajadosBueno = 2

    override method estadistica(jugador) = jugador.penalesAtajados()

    override method umbral() = penalesAtajadosBueno
}

object defensor inherits Posicion {
    const marcasBueno = 2

    override method estadistica(jugador) = jugador.cantMarcas()

    override method umbral() = marcasBueno
}

object mediocampista inherits Posicion {
    const porcentajeParaSerBueno = 0.75

    override method juegaBien(jugador) = super(jugador) && defensor.juegaBien(jugador)

    override method estadistica(jugador) = jugador.porcentajeBuenosPases()

    override method umbral() = porcentajeParaSerBueno
}

object delantero inherits Posicion {
    const golesBueno = 10

    override method estadistica(jugador) = jugador.goles()

    override method umbral() = golesBueno
}

/*
a. Verdadero. El método usa una variable local (buenos) y solo lee jugadores. No modifica ningún atributo del Equipo; 
lo único que muta es una colección temporal que después devuelve.

b. Verdadero. Recorre con forEach, arma una colección mutable y la va llenando a mano con add. Eso es programar cómo hacerlo. 
Lo declarativo sería decir qué se quiere (los jugadores que cumplen cierta condición) usando filter.

c. Falso. Habría que tocar Jugador (un esDelantero() más, los goles) y también Equipo, agregando otro if en jugadoresBuenos(). 
Es un problema de extensibilidad: el cambio se desparrama en dos clases.

d. Verdadero. Es el Equipo quien conoce los criterios de qué es "bueno" para cada posición. Eso es conocimiento del 
jugador (o de su posición). El Equipo solo debería preguntarle a cada jugador si es bueno.
*/