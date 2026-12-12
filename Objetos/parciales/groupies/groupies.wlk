class Artista {
    var groupies = 0
    const groupiesParaEstarPegado = 20000

    method ganarGroupies(cantidad) { groupies += cantidad}
    
    method estaPegado() = groupies > groupiesParaEstarPegado

    method darRecital(recital) { recital.serDadoPor(self) }

    method calidad()
}


class Musico inherits Artista {
    const property estilos = []
    var instrumento
    const calidadPorEstilo = 5

    method cambiarInstrumento(nuevoInstrumento) { instrumento = nuevoInstrumento }

    override method calidad() = instrumento.calidadDeMusico(self) + estilos.size() * calidadPorEstilo

    method tieneElEstilo(estilo) = estilos.contains(estilo)

    method esVocalista() = instrumento.esVoz()

    method tieneEstilosEnComunCon(otrosEstilos) = estilos.any( { estilo => otrosEstilos.contains(estilo) } ) 
}


class Banda inherits Artista {               
    const integrantes = []
    const cantidadMaximaIntegrantes = 4
    const plusPorIntegrante = 2
    const plusPorEstilo = 5
   
    override method calidad() = self.cantidadEstilos() * plusPorEstilo + self.integranteConMejorCalidad().calidad() + self.cantidadIntegrantes() * plusPorIntegrante

    override method ganarGroupies(cantidad) {
        super(cantidad)
        self.integranteConMejorCalidad().ganarGroupies( cantidad.div(2) )
    }

    method cantidadEstilos() = self.estilosDeBanda().size()

    method estilosDeBanda() = self.estilosCandidatos().filter( { estilo => self.todosTienenElEstilo(estilo) } )

    method estilosCandidatos() = integrantes.first().estilos()

    method todosTienenElEstilo(estilo) =
        integrantes.all({ integrante => integrante.tieneElEstilo(estilo) })

    method integranteConMejorCalidad() = integrantes.max( { integrante => integrante.calidad() } )

    method cantidadIntegrantes() = integrantes.size()

    method aniadirIntegrante(nuevoIntegrante) {
        self.validarNuevoIntegrante(nuevoIntegrante)
        integrantes.add(nuevoIntegrante)
    }

    method hayVocalista() = integrantes.any( { integrante => integrante.esVocalista() } )

    method validarNuevoIntegrante(integrante) {
        if ( !integrantes.isEmpty() ) {
            self.validarVocalistas(integrante)
            self.validarEstilosNuevoIntegrante(integrante)
            self.validarCantidadIntegrantes()
        }
    }

    method validarCantidadIntegrantes() {
        if ( self.cantidadIntegrantes() >= cantidadMaximaIntegrantes )
            throw new DomainException(message = "La banda ya tiene la maxima cantidad de integrantes")
    }

    method validarEstilosNuevoIntegrante(integrante) {
        if ( !integrante.tieneEstilosEnComunCon( self.estilosDeBanda() ) ) 
            throw new DomainException(message = "No comparte estilos con la banda")
    }

    method validarVocalistas(nuevoIntegrante) {
        if ( self.hayVocalista() && nuevoIntegrante.esVocalista() ) 
            throw new DomainException(message = "Ya hay un vocalista en la banda")
    }
}


class Instrumento {
    method calidadDeMusico(musico) 

    method esVoz() = false
}


class Guitarra inherits Instrumento {
    override method calidadDeMusico(musico) = self.calidadBase() + self.adicionalTipoGuitarra()

    method calidadBase()

    method adicionalTipoGuitarra()
}


class GuitarraCriolla inherits Guitarra {
    const cuerdasSanas

    override method calidadBase() = 10

    override method adicionalTipoGuitarra() = cuerdasSanas
}


class GuitarraElectrica inherits Guitarra {
    const amplificador 

    override method calidadBase() = 15
    
    override method adicionalTipoGuitarra() = amplificador.potencia()
}


class Amplificador {
    const property potencia
}


class InstrumentoPorEstilo inherits Instrumento {
    method calidadExtra()

    method calidadBase()

    method calidadDelEstilo() = self.calidadBase() + self.calidadExtra()

    override method calidadDeMusico(musico) = if ( musico.tieneElEstilo( self.estiloPotenciado() ) ) self.calidadDelEstilo() else self.calidadBase()

    method estiloPotenciado()
}


class Bajo inherits InstrumentoPorEstilo {
    const color

    override method calidadBase() = 5

    override method calidadExtra() = if (color == "rojo") 7 else 2

    override method estiloPotenciado() = "metal" 
}


object bateria inherits InstrumentoPorEstilo {
    override method calidadExtra() = 10

    override method calidadBase() = 10

    override method estiloPotenciado() = "rock"
}


object voz inherits Instrumento {
    var calidad = 16

    method cambiarCalidad(nuevaCalidad) { calidad = nuevaCalidad }    

    override method calidadDeMusico(musico) = calidad

    override method esVoz() = true
}


class Recital {
    const duracion
    const property invitado          // no tiene uso en el enunciado (property para q se vaya el warning)
    const cantidadGente
    const duracionMinima = 1
    const porcentajePorBajaDuracion = 3

    method serDadoPor(unArtista) {
        const nuevosGroupies = ( cantidadGente * self.porcentajeQueCorresponde(unArtista) / 100 ).min(cantidadGente)
        unArtista.ganarGroupies(nuevosGroupies)
    }

    method porcentajeQueCorresponde(artista) = ( artista.calidad() - self.penalizacionSiRecitalCorto() ).max(0)

    method penalizacionSiRecitalCorto() = if ( duracion < duracionMinima ) porcentajePorBajaDuracion else 0        
}


const marshall = new Amplificador(potencia = 7)
const guitarraRiorio = new GuitarraElectrica(amplificador = marshall)
const bajoTruquillo = new Bajo(color = "rojo")

const taylor = new Musico( instrumento = voz, estilos = ["pop", "rock", "country"] )
const maikel = new Musico( instrumento = voz, estilos = ["pop", "soul"] )
const riorio = new Musico( instrumento = guitarraRiorio, estilos = ["metal", "heavy metal"] )
const hellMusic = new Musico( instrumento = voz, estilos = ["metal", "death metal"] )
const truquillo = new Musico( instrumento = bajoTruquillo, estilos = ["rock", "metal"] )
const emiliaViernes = new Musico( instrumento = voz, estilos = ["pop", "cumbia uruguaya"] )
const rengoStar = new Musico( instrumento = bateria, estilos = ["pop", "rock"] )