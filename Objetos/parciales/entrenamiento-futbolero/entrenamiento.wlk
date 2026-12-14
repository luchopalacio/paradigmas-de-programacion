class Equipo {
    const dt
    const jugadores = []
    const cantidadTitulares = 11

    method aniadirJugador(jugador) { 
        self.validarJugador(jugador) 
        jugadores.add(jugador) 
    }

    method titulares() = 
        jugadores.sortedBy( { jugador, otroJugador => jugador.tieneMasHabilidadQue(otroJugador) } ).take(cantidadTitulares) 

    method entrenar() { dt.entrenarEquipo(self) }

    method comenzarEntrenamiento(tiempo, metros) { jugadores.forEach( { jugador => jugador.entrenar(tiempo, metros) } ) }

    method esApto() = jugadores.size() >= cantidadTitulares && self.titularesNoEstanLesionados()

    method titularesNoEstanLesionados() = self.titulares().all( { titular => !titular.estaLesionado() } )

    method potencial() = self.habilidadTotalEquipo() / self.divisorPotencial()

    method habilidadTotalEquipo() = jugadores.sum( { jugador => jugador.habilidadTotal() } )

    method divisorPotencial() = 1 + jugadores.count( { jugador => jugador.estaLesionado() } )   

    method validarJugador(jugador) {
        if ( !dt.aprueba(jugador) )
            throw new DomainException(message = "El jugador no se agrega al equipo porque el dt no lo aprueba")
    }
}


class Jugador { 
    const nombre 
    const edad
    var habilidadBase
    const energia
    var velocidad 
    var estilo 
    var estaLesionado = false
    const tiempoTolerancia = 120

    method velocidad() = velocidad

    method habilidadBase() = habilidadBase

    method energia() = energia

    method nombre() = nombre

    method estaLesionado() = estaLesionado

    method cambiarEstilo(nuevoEstilo) { estilo = nuevoEstilo }

    method aumentarVelocidad(kmPorHora) { velocidad += kmPorHora } 

    method esMayorDe(anios) = edad > anios 

    method aumentarHabilidadBase(cantidad) { habilidadBase += cantidad }

    method habilidadEsIgualOMayorA(cantidad) = self.habilidadTotal() >= cantidad

    method habilidadEspecial() = estilo.habilidad(self)   

    method energiaSuperaHabilidadEspecial() = energia > self.habilidadEspecial()

    method tieneMasEnergiaQue(cantidad) = energia > cantidad

    method habilidadSinLesion() = habilidadBase + self.habilidadEspecial()

    method habilidadTotal() = 
        if ( !self.estaLesionado() ) self.habilidadSinLesion() 
        else self.habilidadSinLesion() / 2

    method entrenar(tiempo, metros) {
        self.efectoGeneralEntrenamiento()
        self.efectoSegunEstilo(tiempo, metros)
        if ( self.seLesiona(tiempo) ) 
            estaLesionado = true
    }

    method efectoGeneralEntrenamiento() { self.aumentarHabilidadBase( self.habilidadAGanarEntrenamiento() ) } 

    method habilidadAGanarEntrenamiento() = (30 - edad).max(0)

    method efectoSegunEstilo(tiempo, metros) { estilo.efectoEntrenamiento(self, tiempo, metros) }

    method seLesiona(tiempo) = self.habilidadEspecial() < 100 || !self.toleraEntrenamiento(tiempo)    

    method toleraEntrenamiento(tiempo) = tiempo <= self.tolerancia()

    method tolerancia() = estilo.toleranciaDeEstilo(tiempoTolerancia)

    method tieneMasHabilidadQue(jugador) = self.habilidadTotal() > jugador.habilidadTotal()
}


class Estilo {
    method toleranciaDeEstilo(tolerancia) = tolerancia

    method habilidad(jugador)

    method efectoEntrenamiento(jugador, tiempo, metros)
}


object correcaminos inherits Estilo {
    const multiplicadorVelocidad = 3
    const metrosParaPunto = 6000
    const minutosPerdidaTolerancia = 30

    override method toleranciaDeEstilo(tolerancia) = tolerancia - minutosPerdidaTolerancia

    override method habilidad(jugador) = jugador.velocidad() * multiplicadorVelocidad

    override method efectoEntrenamiento(jugador, tiempo, metros) { jugador.aumentarVelocidad( self.velocidadAGanar(tiempo, metros) ) }

    method velocidadAGanar(tiempo, metros) = 
        if (tiempo < 30) metros.div(metrosParaPunto) 
        else 0
}


class Pared inherits Estilo {
    var nivelDurezaJugador
    const multiplicadorDureza = 2

    override method toleranciaDeEstilo(tolerancia) = tolerancia + nivelDurezaJugador * multiplicadorDureza

    override method habilidad(jugador) = [ nivelDurezaJugador, jugador.velocidad(), jugador.energia(), jugador.habilidadBase() ].sum() / 4  

    override method efectoEntrenamiento(jugador, tiempo, metros) {
        if ( tiempo > 60 ) self.modificarDureza()
    }

    method aumentarDureza(cantidad) { nivelDurezaJugador += cantidad }

    method modificarDureza() {  
        if (nivelDurezaJugador < 150) self.aumentarDureza(50) 
        else self.aumentarDureza(25)
    }
}


class Mago inherits Estilo {
    var acrobaciasHechas = 0    
    const multiplicadorAcrobacias = 20
    const tiempoPorAcrobacia = 10

    method hacerAcrobacias(cantidad) { acrobaciasHechas += cantidad}

    override method habilidad(jugador) = acrobaciasHechas * multiplicadorAcrobacias  

    method perderAcrobaciasAcumuladas(cantidad) { acrobaciasHechas -= cantidad }   

    override method efectoEntrenamiento(jugador, tiempo, metros) {
        self.hacerAcrobacias( tiempo.div(tiempoPorAcrobacia) )
        if ( tiempo > 60 )
            self.perderAcrobaciasAcumuladas( acrobaciasHechas.div(2) )
    }
}


class DirectorTecnico {
    var tiempoEntrenamiento
    var metrosEntrenamiento 
  
    method entrenarEquipo(equipo) { equipo.comenzarEntrenamiento(tiempoEntrenamiento, metrosEntrenamiento) }

    method ajustarTiempoEntrenamiento(tiempo) { tiempoEntrenamiento = tiempo }

    method ajustarMetrosEntrenamiento(metros) { metrosEntrenamiento = metros }

    method aprueba(jugador)
}


class DirectorPermisivo inherits DirectorTecnico { 
    override method aprueba(jugador) = true
}


class DirectorEstricto inherits DirectorTecnico {
    const minimoHabilidad

    override method aprueba(jugador) = jugador.esMayorDe(23) && jugador.habilidadEsIgualOMayorA(minimoHabilidad)
}


class DirectorEnergico inherits DirectorTecnico {
    const energiaASuperar = 100

    override method aprueba(jugador) = jugador.tieneMasEnergiaQue(energiaASuperar) && jugador.energiaSuperaHabilidadEspecial()
}


class Torneo {
    const equipos = []

    method equipoEnMejoresCondiciones() = self.equiposAptos().max( { equipo => equipo.potencial() } )

    method equiposAptos() = equipos.filter( { equipo => equipo.esApto() } )
}