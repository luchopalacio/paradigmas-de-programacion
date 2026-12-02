class Chica {
    const edad                 // la dejo como const porque el enunciado no habla de cumplir años 
    var nivelFelicidad 
    var emocionDominante
    const property recuerdosDelDia = []
    const property pensamientosCentrales = #{}
    const procesosMentales = []
    const memoriaALargoPlazo = []
    var pensamientoActual = null

    method vivir(descripcion) { recuerdosDelDia.add( new Recuerdo( descripcion = descripcion, fecha = new Date(), emocion = emocionDominante ) ) }

    method cambiarEmocion(nuevaEmocion) { emocionDominante = nuevaEmocion }

    method aumentarFelicidad(cantidad) { nivelFelicidad = ( cantidad + nivelFelicidad ).min(1000) }

    method disminuirFelicidad(cantidad) { 
        self.validarFelicidad(cantidad)
        nivelFelicidad -= cantidad 
    }

    method felicidadSuperaA(cantidad) = nivelFelicidad > cantidad

    method sumarProcesoMental(proceso) { procesosMentales.add(proceso) }

    method recuerdosRecientes() = recuerdosDelDia.reverse().take(5)

    method edadEnDias() = edad * 365        // no contempla años bisiestos

    method fechaLimiteParaRememorar() = new Date().minusDays( self.edadEnDias().div(2) ) 

    method esPensamientoCentral(recuerdo) = pensamientosCentrales.contains(recuerdo)

    method niega(recuerdo) = emocionDominante.loNiega(recuerdo)

    method recuerdosNoCentralesNoNegados() = recuerdosDelDia.filter( { recuerdo => !self.esPensamientoCentral(recuerdo) && !self.niega(recuerdo) } )

    method aniadirPensamientoCentral(recuerdo) { pensamientosCentrales.add(recuerdo) }

    method aniadirAMemoriaALargoPlazo(recuerdo) { memoriaALargoPlazo.add(recuerdo) }

    method pensamientosCentralesDificilesDeExplicar() = pensamientosCentrales.filter( { pensamiento => pensamiento.esDificilDeExplicar() } )

    method recuerdosConPalabraClave(palabra) = recuerdosDelDia.filter( { recuerdo => recuerdo.tienePalabra(palabra) } )

    method liberarRecuerdosDelDia() { recuerdosDelDia.clear() }

    method pensamientoCentralEnMemoriaALargoPlazo() = pensamientosCentrales.any( { pensamiento => memoriaALargoPlazo.contains(pensamiento) } )

    method mismaEmocionEnRecuerdosDelDia() = !recuerdosDelDia.isEmpty() && recuerdosDelDia.all( { recuerdo => recuerdo.tieneMismaEmocionQue( recuerdosDelDia.first() ) } )

    method pensamientoMasAntiguo() = pensamientosCentrales.min({ pensamiento => pensamiento.fecha() })

    method quitarPensamientoMasAntiguo() { pensamientosCentrales.remove( self.pensamientoMasAntiguo() ) }

    method perderPensamientosMasAntiguos(cantidad) {
        const aPerder = cantidad.min( pensamientosCentrales.size() )
        aPerder.times({ _ => self.quitarPensamientoMasAntiguo() })
    }

    method producirDesequilibrioHormonal() {
        self.disminuirPorcentajeFelicidad(0.15)
        self.perderPensamientosMasAntiguos(3)
    }

    method disminuirPorcentajeFelicidad(porcentaje) { self.disminuirFelicidad( nivelFelicidad * porcentaje ) }

    method asentar(recuerdo) { recuerdo.asentar(self) }

    method asentarRecuerdos(recuerdos) { recuerdos.forEach({ recuerdo => self.asentar(recuerdo) }) }

    method rememorar() {
        const recuerdosDisponibles = self.recuerdosARememorar()
        if( !recuerdosDisponibles.isEmpty() )                       // la consigna no habla de excepciones si no existen recuerdos a rememorar
            pensamientoActual = recuerdosDisponibles.anyOne()    
    }

    method recuerdosARememorar() = memoriaALargoPlazo.filter( { recuerdo => recuerdo.puedeRememorarse(self) } )
 
    method cuantasVecesSeRepiteEnLargoPlazo(recuerdo) = memoriaALargoPlazo.occurrencesOf(recuerdo)

    method tieneDejaVu() = self.cuantasVecesSeRepiteEnLargoPlazo(pensamientoActual) > 1

    method dormir() {
        self.moverProcesoAlFinal( liberacionRecuerdos )
        procesosMentales.forEach({ proceso => proceso.ocurrir(self) })
    }
    
    method moverProcesoAlFinal(proceso) {
        if( procesosMentales.contains(proceso) ) {
            procesosMentales.remove(proceso)
            procesosMentales.add(proceso)
        }
    }

    method validarFelicidad(cantidad) {
        if( nivelFelicidad - cantidad < 1 )
            throw new DomainException(message = "La felicidad no puede bajar esa cantidad")
    }
}


const riley = new Chica(edad = 11, nivelFelicidad = 1000, emocionDominante = alegria)


class Recuerdo {
    const descripcion
    const property fecha
    const property emocion

    method asentar(persona) { emocion.procesarRecuerdo(self, persona) }

    method esDificilDeExplicar() = descripcion.words().size() > 10

    method esAlegre() = emocion.esEmocionAlegre()

    method tienePalabra(palabra) = descripcion.words().contains(palabra)    // es case sensitive pero no quiero extenderme mucho con este paso

    method tieneMismaEmocionQue(recuerdo) = emocion == recuerdo.emocion()

    method puedeRememorarse(persona) = fecha < persona.fechaLimiteParaRememorar()

}   


// Emociones
class Emocion {
    method procesarRecuerdo(recuerdo, persona) { }

    method loNiega(recuerdo) = false

    method esEmocionAlegre() = false
}


class EmocionCompuesta {
    const emociones = []

    method loNiega(recuerdo) = emociones.all( { emocion => emocion.loNiega(recuerdo) } )

    method esEmocionAlegre() = emociones.any( { emocion => emocion.esEmocionAlegre() } )

    method procesarRecuerdo(recuerdo, persona) { emociones.forEach( { emocion => emocion.procesarRecuerdo(recuerdo, persona) } ) }
}


object alegria inherits Emocion {

    override method procesarRecuerdo(recuerdo, persona) {
        if ( persona.felicidadSuperaA(500) )
            persona.aniadirPensamientoCentral(recuerdo)
    }

    override method loNiega(recuerdo) = !recuerdo.esAlegre()

    override method esEmocionAlegre() = true
}


object tristeza inherits Emocion {

    override method procesarRecuerdo(recuerdo, persona) {
        persona.disminuirPorcentajeFelicidad(0.1)
        persona.aniadirPensamientoCentral(recuerdo)
    }

    override method loNiega(recuerdo) = recuerdo.esAlegre()
}


object temor inherits Emocion { }


object disgusto inherits Emocion { }


object furia inherits Emocion { }


// Procesos
class ProcesoDeAsentamiento {
    method ocurrir(persona) { persona.asentarRecuerdos( self.recuerdosAAsentar(persona) ) }

    method recuerdosAAsentar(persona)
}


object asentamiento inherits ProcesoDeAsentamiento {
    override method recuerdosAAsentar(persona) = persona.recuerdosDelDia()
}


class AsentamientoSelectivo inherits ProcesoDeAsentamiento {
    const palabraClave

    override method recuerdosAAsentar(persona) = persona.recuerdosConPalabraClave(palabraClave)
}


object profundizacion {
    method ocurrir(persona) {
        const recuerdosAfectados = persona.recuerdosNoCentralesNoNegados()
        recuerdosAfectados.forEach({
            recuerdo => persona.aniadirAMemoriaALargoPlazo(recuerdo)
        })
    }
}


object controlHormonal {
    method ocurrir(persona) {
        if( persona.pensamientoCentralEnMemoriaALargoPlazo() || persona.mismaEmocionEnRecuerdosDelDia() )
            persona.producirDesequilibrioHormonal()
    }
}
 

object restauracionCognitiva {
    method ocurrir(persona) { persona.aumentarFelicidad(100) }
}


object liberacionRecuerdos {
    method ocurrir(persona) { persona.liberarRecuerdosDelDia() }
}