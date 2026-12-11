class Obra {
    const autor
    const anioCreacion
    var estado

    method tieneAutorFamoso() = autor.esFamoso()

    method puedeExponerse() = estado.seExpone( self.valor() )

    method fueRealizadaPor(unAutor) = autor == unAutor

    method nombreDeAutor() = autor.nombre()

    method perteneceAPeriodo(anioInicio, anioFin) = anioCreacion.between(anioInicio, anioFin)   

    method restaurar(presupuesto) { estado = estado.estadoRestauracion(presupuesto) }

    method multiplicadorAutorFamoso() = if ( self.tieneAutorFamoso() ) 10 else 1

    method valor() = estado.valorAfectado( self.valorOriginal() )

    method valorOriginal() = self.multiplicadorAutorFamoso() * self.valorDeTipo()

    method valorDeTipo()
}


class Autor {
    const property nombre
    const property esFamoso
}


class Pintura inherits Obra {
    const atractivo

    method epoca() = catalogoDeEpocas.epocaPara(anioCreacion)

    method multiplicadorDeEpoca() = self.epoca().multiplicador()

    override method valorDeTipo() = atractivo * self.multiplicadorDeEpoca() 
}


class Fresco inherits Pintura {
    const multiplicadorExtra = 1.1
    const property multiplicadorPresupuesto = 0.8

    override method valorDeTipo() = super() * multiplicadorExtra

    override method restaurar(presupuesto) { super( presupuesto * multiplicadorPresupuesto ) }
}


class Epoca {
    const anioInicio 
    const anioFin
    const property multiplicador 

    method correspondeA(anio) = anio.between(anioInicio, anioFin)
}

const edadMedia = new Epoca( anioInicio = 476 , anioFin = 1349 , multiplicador = 3)
const renacimientoEuropeo = new Epoca( anioInicio = 1350 , anioFin = 1527 , multiplicador = 7)


object epocaSinClasificar {
    const property multiplicador = 1
}


object catalogoDeEpocas {
	const epocas = [edadMedia, renacimientoEuropeo]

	method epocaPara(anio) = epocas.findOrElse({ epoca => epoca.correspondeA(anio) }, { epocaSinClasificar })
}


class Escultura inherits Obra {
    const largo
    const alto
    const ancho
    const valorMaterial

    method volumenAproximado() = largo * alto * ancho

    override method valorDeTipo() = valorMaterial * self.volumenAproximado()
}


class Intervencion inherits Obra {
    const objetoIntervenido
    const valorBase = 10000

    override method valorDeTipo() = valorBase + objetoIntervenido.valor()   
}


class ObjetoComun {
    const property valor
}


class Deteriorada {
    const puntosDeterioro
    const precioPorPuntoDeterioro = 1000

    method valorQuePierdePorDeterioro() = puntosDeterioro.div(10) 

    method valorAfectado(valorOriginal) = ( valorOriginal - self.valorQuePierdePorDeterioro() ).max( valorOriginal / 2 )

    method costoRestauracion() = puntosDeterioro * precioPorPuntoDeterioro

    method estadoRestauracion(presupuesto) = if ( presupuesto >= self.costoRestauracion() ) sana else arruinada

    method seExpone(valor) = puntosDeterioro < 30 && valor < 100000
}


object arruinada {
    method valorAfectado(valorOriginal) = 0

    method estadoRestauracion(presupuesto) { throw new DomainException(message = "Una obra arruinada no puede ser restaurada") }

    method seExpone(valor) = false
}


object sana {
    method valorAfectado(valorOriginal) = valorOriginal

    method estadoRestauracion(presupuesto) = self 

    method seExpone(valor) = true
}


class Galeria {
    const obras = []

    method obrasQueExpone() = obras.filter( { obra => obra.puedeExponerse() } )

    method autoresSegunPeriodo(inicio, fin) = self.obrasDePeriodo(inicio, fin).map( { obra => obra.nombreDeAutor() } ).asSet()

    method obrasDePeriodo(inicio, fin) = obras.filter( { obra => obra.perteneceAPeriodo(inicio, fin)} )

    method valorObrasDe(autor) = self.obrasDe(autor).sum( { obra => obra.valor() } )

    method obrasDe(autor) = obras.filter( { obra => obra.fueRealizadaPor(autor) } )

    method obraExpuestaMasCara() = self.obrasQueExpone().max( { obra => obra.valor() } )
}