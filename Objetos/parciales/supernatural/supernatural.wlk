class Cazador {
    const property monstruosCazados = []
    var property destreza
    const objetos = []

    method subirDestreza(cantidad) { destreza += cantidad }

    method bajarDestreza(cantidad) { destreza =  (destreza - cantidad).max(0) }

    method aniadirObjeto(objeto) { objetos.add(objeto) }

    method cantidadCazas() = monstruosCazados.size()

    method cazar(monstruo) {
        if( monstruo.puedeSerCazado(self) ) monstruosCazados.add(monstruo)
        else monstruo.daniar(self)
    }

    method tieneMasDestrezaQue(cantidad) = destreza > cantidad

    method posee(objeto) = objetos.contains(objeto)

    method investigar(caso) { caso.efectoDeInvestigacion(self) }

    method perderUltimoObjeto() { objetos.remove( objetos.last() ) }

    method cazoAlgunMonstruo() = !monstruosCazados.isEmpty()

    method cantidadObjetos() = objetos.size()

    method perderObjetos() { objetos.clear() }

    method liberarUltimoMonstruo() { monstruosCazados.remove( monstruosCazados.last() ) }

    method cazoA(monstruo) = monstruosCazados.contains(monstruo)

    method cantidadMonstruosDeUnSoloObjeto() = monstruosCazados.count( { monstruo => monstruo.requiereUnSoloObjeto() } )

    method cazoAlMenos(cantidad) = self.cantidadCazas() >= cantidad

    method monstruoMasJodido() = monstruosCazados.max( { monstruo => monstruo.cantidadObjetosParaCazarlo() } )

    method dificultadDelMasJodido() = self.monstruoMasJodido().cantidadObjetosParaCazarlo()    
}   


class Monstruo {
    const objetosParaCazarlo = []

    method objetoAlAzar() = objetosParaCazarlo.anyOne()

    method puedeSerCazado(cazador) = objetosParaCazarlo.all( { objeto => cazador.posee(objeto) } ) 

    method cantidadObjetosParaCazarlo() = objetosParaCazarlo.size()

    method requiereUnSoloObjeto() = self.cantidadObjetosParaCazarlo() == 1
        
    method daniar(cazador) { }
}


class Kraken inherits Monstruo {    
    override method puedeSerCazado(cazador) = super(cazador) && cazador.tieneMasDestrezaQue(1000)
}


class Banshee inherits Monstruo {
    override method daniar(cazador) { cazador.perderObjetos() }
}


class Curupi inherits Monstruo {
    override method daniar(cazador) { cazador.bajarDestreza( cazador.destreza() / 2 ) }
}


class LuzMala inherits Monstruo {
    override method daniar(cazador) { cazador.bajarDestreza( cazador.cantidadObjetos() ) }
}


class Djinn inherits Monstruo {
    override method daniar(cazador) { 
        if( cazador.cazoAlgunMonstruo() ) {    
            cazador.subirDestreza(1)            
            cazador.liberarUltimoMonstruo()
        }
    }
}


class Caso {
    method efectoDeInvestigacion(cazador)
}


class Crimen inherits Caso {
    const monstruo

    override method efectoDeInvestigacion(cazador) { cazador.aniadirObjeto( monstruo.objetoAlAzar() ) }
}


class Trampa inherits Caso {
    override method efectoDeInvestigacion(cazador) { cazador.perderUltimoObjeto() }
}


class Avistaje inherits Caso {
    const puntosPorInformacion

    override method efectoDeInvestigacion(cazador) { cazador.subirDestreza( puntosPorInformacion ) }
}


class Concurso {
    const cazadores = []

    method podio(criterio) = criterio.ordenar(cazadores).take(3)

    method inscribir(cazador) {
        self.validarCazador(cazador)
        cazadores.add(cazador)
    }

    method validarCazador(cazador) {
        if( !self.cumpleCondicionParticular(cazador) )
            throw new DomainException(message = "El cazador no cumple los requisitos para ser inscripto en el concurso")
    }

    method cumpleCondicionParticular(cazador)
}


class Criterio {
    method ordenar(cazadores) = cazadores.sortedBy( { unCazador, otroCazador => self.valor(unCazador) > self.valor(otroCazador) } )

    method valor(cazador)
}


object cazadorConMasCazas inherits Criterio {
    override method valor(cazador) = cazador.cantidadCazas()
}


object cazoAlMasJodido inherits Criterio {
    override method valor(cazador) = cazador.dificultadDelMasJodido()
}


object cazadorMasHolgazan inherits Criterio {
    override method valor(cazador) = cazador.cantidadMonstruosDeUnSoloObjeto()
}


object elRamboGuarani inherits Concurso {
    override method cumpleCondicionParticular(cazador) = cazador.cazoAlMenos(10)
}