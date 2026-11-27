class Fiesta {
    const property lugar
    const property fecha
    const invitados = []

    method esUnBodrio() =
        invitados.all({ invitado =>
            !invitado.estaConformeConLaFiesta(self)
        })

    method mejorDisfraz() = self.invitadoConMejorDisfraz().disfraz()

    method invitadoConMejorDisfraz() =
        invitados.max({ invitado =>
            invitado.puntosDeSuDisfrazEn(self)
        })

    method estaEnLaFiesta(invitado) = invitados.contains(invitado)

    method ambosEstanInvitados(unInvitado, otroInvitado) = 
        self.estaEnLaFiesta(unInvitado) && self.estaEnLaFiesta(otroInvitado)

    method puedenIntercambiarDisfraces(unInvitado, otroInvitado) =
        self.ambosEstanInvitados(unInvitado, otroInvitado) &&
        self.algunoEstaDisconforme(unInvitado, otroInvitado) &&
        self.ambosEstarianConformesConElDisfrazDelOtro(unInvitado, otroInvitado)

    method algunoEstaDisconforme(unInvitado, otroInvitado) =
        !unInvitado.estaConformeConLaFiesta(self) ||
        !otroInvitado.estaConformeConLaFiesta(self)

    method ambosEstarianConformesConElDisfrazDelOtro(unInvitado, otroInvitado) =
        unInvitado.estaConformeCon(otroInvitado.disfraz(), self) &&
        otroInvitado.estaConformeCon(unInvitado.disfraz(), self)

    method aniadirInvitado(invitado) {
        self.validarLista(invitado)
        self.validarInvitado(invitado)
        invitados.add(invitado)
    }

    method validarInvitado(invitado) {
        if(!self.condicionInvitacion(invitado))
            throw new DomainException(message = "La persona no cumple las condiciones para ser invitada")
    }

    method validarLista(invitado) { 
        if(self.estaEnLaFiesta(invitado))
            throw new DomainException(message = "La persona ya esta invitada a la fiesta")
    } 

    method condicionInvitacion(invitado) = invitado.tieneDisfraz() 

}

object fiestaInolvidable inherits Fiesta(lugar = "Casa de luciano", fecha = new Date(day = 21, month = 3, year = 2027)){
    override method condicionInvitacion(invitado) = 
        super(invitado) &&
        self.condicionParaFiestaInolvidable(invitado)

    method condicionParaFiestaInolvidable(invitado) = 
        invitado.esSexy() && invitado.estaConformeConLaFiesta(self)
}

class Invitado {
    const edad
    const personalidad
    const puntosMinimosParaEstarConforme = 10
    var disfrazActual = null

    method esSexy() = personalidad.esSexy(self)

    method disfraz() = disfrazActual

    method tieneDisfraz() =
        disfrazActual != null

    method cambiarDisfraz(nuevoDisfraz) {
        disfrazActual = nuevoDisfraz
    }

    method tieneMenosDe(numero) = edad < numero

    method tieneMasDe(numero) = edad > numero

    method puntosDeSuDisfrazEn(fiesta) =
        disfrazActual.puntos(self, fiesta)

    method estaConformeConLaFiesta(fiesta) =
        self.tieneDisfraz() &&
            self.estaConformeCon(disfrazActual, fiesta)

    method estaConformeCon(disfraz, fiesta) {
        const puntaje = disfraz.puntos(self, fiesta)

        return puntaje > puntosMinimosParaEstarConforme &&
            self.condicionParticular(disfraz, puntaje, fiesta)
    }

    method condicionParticular(disfraz, puntaje, fiesta)
}

class Caprichoso inherits Invitado {
   override method condicionParticular(disfraz, puntaje, fiesta) =
      disfraz.cantidadLetrasNombre().even()
}

class Pretencioso inherits Invitado {
   override method condicionParticular(disfraz, puntaje, fiesta) =
      fiesta.fecha() < disfraz.fechaConfeccion().plusDays(30)
}

class Numerologo inherits Invitado {
   const numeroIntuicion

   override method condicionParticular(disfraz, puntaje, fiesta) =
      puntaje == numeroIntuicion
}

object alegre {
    method esSexy(persona) = false
}

object taciturna {
    method esSexy(persona) = persona.tieneMenosDe(30)
}

class Cambiante {
    const personalidades

    method esSexy(persona) = personalidades.any({
        personalidad => personalidad.esSexy(persona)
    })
}

class Disfraz {
    const nombre
    const property fechaConfeccion
    const caracteristicas = []

    method cantidadLetrasNombre() = nombre.length()

    method puntos(portador, fiesta) =
        caracteristicas.sum({ caracteristica =>
            caracteristica.puntos(portador, fiesta)
        })
}
class Gracioso {
    const nivelDeGracia
    const multiplicadorParaMayores = 3

    method puntos(portador, fiesta) =
        if (portador.tieneMasDe(50))
            nivelDeGracia * multiplicadorParaMayores
        else
            nivelDeGracia
}
class Sexy {
    const puntosPorSexy = 15
    const puntosConsuelo = 2

    method puntos(portador, fiesta) =
        if (portador.esSexy())
            puntosPorSexy
        else
            puntosConsuelo
    }
class Tovara {
    const fechaDeCompra
    const puntosPorDisfrazAnticipado = 5
    const puntosPorDisfrazApurado = 3
    const diasAnticipacion = 2

    method puntos(portador, fiesta) =
        if (self.tuvoAnticipacionSuficiente(fiesta))
            puntosPorDisfrazAnticipado
        else
            puntosPorDisfrazApurado

    method tuvoAnticipacionSuficiente(fiesta) =
        fiesta.fecha() - fechaDeCompra >= diasAnticipacion
}
class Careta {
    const personajeQueSimula

    method puntos(portador, fiesta) =
        personajeQueSimula.puntosQueOtorga()
}

class Personaje {
    const property puntosQueOtorga
}

const mickeyMouse = new Personaje(puntosQueOtorga = 8)

const osoCarolina = new Personaje(puntosQueOtorga = 6)