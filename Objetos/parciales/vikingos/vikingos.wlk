class Vikingo {
    var oro = 0
    var castaSocial 
    var vidasQueSeCobro = 0

    method cobrarVida() { vidasQueSeCobro += 1 }       

    method sumarOro(cantidad) { oro += cantidad } 

    method ascenderSocialmente() {
        castaSocial.beneficiosDeAscender(self)
        castaSocial = castaSocial.siguienteAscenso()
    }

    method puedeSubirAExpedicion() = castaSocial.puedeIrAExpedicion(self) && self.esProductivo() 

    method esProductivo()

    method tieneArmas()

    method beneficioDeAscenderAKarl()   
}


class Soldado inherits Vikingo {
    var cantidadDeArmas

    override method tieneArmas() = cantidadDeArmas > 0

    method seCobroMasVidasQue(cantidad) = vidasQueSeCobro > cantidad

    method asignarArmas(cantidad) { cantidadDeArmas += cantidad }

    override method esProductivo() = self.seCobroMasVidasQue(20) && self.tieneArmas()

    override method beneficioDeAscenderAKarl() { self.asignarArmas(10) }
}


class Granjero inherits Vikingo {
    var cantidadHijos     
    var hectareas       

    override method tieneArmas() = false

    method tenerHijos(cantidad) { cantidadHijos += cantidad }

    method ganarHectareas(cantidad) { hectareas += cantidad }

    override method esProductivo() = self.cumpleCantidadHectareasPorHijo(2)

    method cumpleCantidadHectareasPorHijo(cantidad) = hectareas >= cantidad * cantidadHijos

    override method beneficioDeAscenderAKarl() {
        self.tenerHijos(2)
        self.ganarHectareas(2)
    }
}

class CastaSocial {
    method puedeIrAExpedicion(vikingo) = true

    method beneficiosDeAscender(vikingo) { }

    method siguienteAscenso()
}

object jarl inherits CastaSocial {
    override method siguienteAscenso() = karl

    override method puedeIrAExpedicion(vikingo) = !vikingo.tieneArmas()

    override method beneficiosDeAscender(vikingo) { vikingo.beneficioDeAscenderAKarl() }
}


object karl inherits CastaSocial {
    override method siguienteAscenso() = thrall
}


object thrall inherits CastaSocial {
    override method siguienteAscenso() = self   
}


class Expedicion {
    const invasiones = []
    const vikingos = []

    method cantidadVikingos() = vikingos.size()

    method realizarExpedicion() {
        self.validarQueHayaVikingos()
        invasiones.forEach({
            invasion => invasion.serInvadidoPor(self)
        })
    }

    method valeLaPena() = 
        invasiones.all({
            invasion => invasion.valeLaPenaPara( self.cantidadVikingos() )
        })

    method aniadirVikingo(vikingo) {
        self.validarVikingo(vikingo)
        vikingos.add(vikingo)
    }

    method aumentarVidasCobradas(cantidad) {
        vikingos.take(cantidad).forEach({
            vikingo => vikingo.cobrarVida()
        })
    }

    method repartirBotin(botin) {
        const botinPorVikingo = botin / self.cantidadVikingos()
        vikingos.forEach({
            vikingo => vikingo.sumarOro(botinPorVikingo)
        })
    }

    method validarVikingo(vikingo) {
        if(!vikingo.puedeSubirAExpedicion())
            throw new DomainException(message = "El vikingo no se puede añadir a la expedicion porque no cumple los requisitos")
    }

    method validarQueHayaVikingos() {
        if(vikingos.isEmpty()) 
            throw new DomainException(message = "No se puede iniciar una expedicion sin vikingos")
    }
}


class LugarInvasion {
    
    method serInvadidoPor(expedicion) { 
        const invasores = expedicion.cantidadVikingos()
        expedicion.repartirBotin( self.botinConseguido(invasores) )
        self.destruirse(invasores) 
    }

    method destruirse(invasores)

    method valeLaPenaPara(invasores)

    method botinConseguido(invasores)
}


class Capital inherits LugarInvasion {
    const factorRiqueza
    const cantidadMinimaOroPorVikingo = 3
    var defensores

    override method valeLaPenaPara(invasores) = 
        self.botinConseguido(invasores) >= cantidadMinimaOroPorVikingo * invasores

    override method botinConseguido(invasores) = factorRiqueza * self.defensoresDerrotados(invasores)

    method defensoresDerrotados(invasores) = defensores.min(invasores)

    override method serInvadidoPor(expedicion) {
        expedicion.aumentarVidasCobradas( self.defensoresDerrotados( expedicion.cantidadVikingos() ) )
        super(expedicion)
    }

    override method destruirse(invasores) { defensores -= self.defensoresDerrotados(invasores) }
}


class Aldea inherits LugarInvasion {
    const iglesias = []
    const cantidadMinimaOro = 15

    override method valeLaPenaPara(invasores) = self.botinConseguido(invasores) >= cantidadMinimaOro  

    method cantidadCrucifijos() = 
        iglesias.sum({
            iglesia => iglesia.cantidadCrucifijos()
        })

    override method botinConseguido(invasores) = self.cantidadCrucifijos() 

    override method destruirse(invasores) {
        iglesias.forEach({
            iglesia => iglesia.saquear()
        })
    }
}


class AldeaAmurallada inherits Aldea {
    const cantidadMinimaVikingos

    override method valeLaPenaPara(invasores) = 
        super(invasores) && self.tieneCantidadMinimaVikingos(invasores)

    method tieneCantidadMinimaVikingos(invasores) = invasores >= cantidadMinimaVikingos
}


class Iglesia {
    var property cantidadCrucifijos

    method saquear() { cantidadCrucifijos = 0 }
}