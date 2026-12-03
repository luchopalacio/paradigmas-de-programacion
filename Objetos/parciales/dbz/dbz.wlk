class Guerrero {
    const potencialBase
    var experiencia
    var energia
    const porcentajePotencialAtaque = 10
    const energiaMaxima
    var traje
    const puntoExperienciaPorAtaque = 1

    method potencialOfensivo() = potencialBase

    method cambiarTraje(nuevoTraje) { traje = nuevoTraje }

    method aumentarEnergia(cantidad) { energia += cantidad }

    method disminuirEnergia(cantidad) { energia = (energia - cantidad).max(0) }

    method aumentarExperiencia(cantidad) { experiencia += cantidad }

    method comerSemillaErmitanio() { energia = energiaMaxima }

    method cantidadPiezasDeTraje() = traje.cantidadPiezas()

    method atacar(guerrero) { guerrero.sufrirAtaque( self.potencialOfensivo() ) }

    method sufrirAtaque(potencial) {
        self.disminuirEnergia( self.calcularDanioRecibido(potencial) )
        self.aumentarExperiencia( traje.experienciaGanada(puntoExperienciaPorAtaque) )
        traje.serUtilizado()
    }

    method calcularDanioRecibido(potencial) = ( self.danioBasePorAtaque(potencial) - traje.proteccion(potencial) ).max(0)

    method danioBasePorAtaque(potencial) = potencial * porcentajePotencialAtaque / 100
}


class Saiyan inherits Guerrero {
    var transformacionActual = sinTransformacion
    var semillasQueConsumio = 0
    const porcentajeAumentoPorSemilla = 5
    const porcentajeEnergiaParaVolver = 1

    override method potencialOfensivo() = potencialBase + self.aumentoPorSemillas() 

    method aumentoPorSemillas() = potencialBase * semillasQueConsumio * porcentajeAumentoPorSemilla / 100

    method transformarse(transformacion) {
        if (self.puedeTransformarse()) 
            transformacionActual = transformacion
    }

    method volverAEstadoOriginal() { transformacionActual = sinTransformacion }

    override method atacar(guerrero) { guerrero.sufrirAtaque( transformacionActual.potenciar( self.potencialOfensivo() ) ) }

    override method calcularDanioRecibido(potencial) = ( super(potencial) - transformacionActual.resistencia(potencial) ).max(0)

    override method disminuirEnergia(cantidad) { 
        super(cantidad)
        self.volverAEstadoOriginalSiEsNecesario()
    }

    method volverAEstadoOriginalSiEsNecesario() { if( energia < energiaMaxima * porcentajeEnergiaParaVolver / 100 ) self.volverAEstadoOriginal() }

    override method comerSemillaErmitanio() { 
        super() 
        semillasQueConsumio += 1
    }

    method puedeTransformarse() = energia >= energiaMaxima * porcentajeEnergiaParaVolver / 100
}

object sinTransformacion {
    method resistencia(potencial) = 0

    method potenciar(potencia) = potencia
}

class SuperSaiyan {
    const potenciador = 1.5

    const porcentajeNivel

    method potenciar(potencia) = potencia * potenciador

    method resistencia(potencia) = potencia * porcentajeNivel / 100 
}

const superSaiyanUno = new SuperSaiyan(porcentajeNivel = 5)

const superSaiyanDos = new SuperSaiyan(porcentajeNivel = 7)

const superSaiyanTres = new SuperSaiyan(porcentajeNivel = 15)


class Torneo {
    const participantes = []
    const maximosSeleccionados = 16

    method aniadirParticipante(participante) { participantes.add(participante) }

    method participantesSeleccionados() = self.participantesOrdenados().take(maximosSeleccionados)

    method participantesOrdenados()
}

class PowerIsBest inherits Torneo {
    override method participantesOrdenados() = participantes.sortedBy({ unGuerrero, otroGuerrero => unGuerrero.potencialOfensivo() > otroGuerrero.potencialOfensivo() })
}


class Funny inherits Torneo {
    override method participantesOrdenados() = participantes.sortedBy({ unGuerrero, otroGuerrero => unGuerrero.cantidadPiezasDeTraje() > otroGuerrero.cantidadPiezasDeTraje() })
}


class Surprise inherits Torneo {
    override method participantesOrdenados() = participantes.copy().randomized() 
}


class Traje {
    method proteccion(potencial) = if( self.estaDesgastado() ) 0 else self.calcularProteccion(potencial)

    method experienciaGanada(experiencia) = experiencia

    method estaDesgastado()

    method calcularProteccion(potencial)

    method serUtilizado()

    method cantidadPiezas() 
}


class TrajeEnterizo inherits Traje {
    var nivelDesgaste = 0

    override method serUtilizado() { nivelDesgaste += 5 }   

    override method estaDesgastado() = nivelDesgaste >= 100

    override method cantidadPiezas() = 1
}


class TrajeComun inherits TrajeEnterizo {
    const porcentajeDefensa

    override method calcularProteccion(potencial) = potencial * porcentajeDefensa / 100
}


class TrajeEntrenamiento inherits TrajeEnterizo {
    override method experienciaGanada(experiencia) = experiencia * multiplicadoresTrajeEntrenamiento.multiplicador() 

    override method calcularProteccion(potencial) = 0
}


class TrajeModularizado inherits Traje {
    const piezas = []

    override method estaDesgastado() = piezas.all( { pieza => pieza.estaDesgastado() } )  

    override method calcularProteccion(potencial) = self.piezasNoDesgastadas().sum( { pieza => pieza.resistencia() } )

    method piezasNoDesgastadas() = piezas.filter( { pieza => !pieza.estaDesgastado() } )

    override method serUtilizado() { self.piezasNoDesgastadas().forEach( { pieza => pieza.serUtilizado() } ) }  // implementacion mia, el enunciado no aclara que sucede en este caso

    override method experienciaGanada(experiencia) = experiencia + experiencia * self.proporcionPiezasNoDesgastadas()

    method proporcionPiezasNoDesgastadas() = if ( piezas.isEmpty() ) 0 else self.piezasNoDesgastadas().size() / self.cantidadPiezas() 

    override method cantidadPiezas() = piezas.size()
}


class Pieza {
    var nivelDesgaste = 0
    const property resistencia

    method estaDesgastado() = nivelDesgaste >= 20

    method serUtilizado() { nivelDesgaste += 1 }    // implementacion mia, el enunciado no aclara que sucede en este caso
}


object multiplicadoresTrajeEntrenamiento {
    var property multiplicador = 2
}