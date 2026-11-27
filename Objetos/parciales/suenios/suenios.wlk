class Persona {
    const carrerasQueQuiereHacer = []
    const carrerasHechas = []
    const lugaresVisitados = []
    const plataQueQuiereGanar
    var cantidadHijos 
    const suenios = []
    var nivelFelicidad
    var personalidad

    method cambiarDePersonalidad(nuevaPersonalidad) {
        personalidad = nuevaPersonalidad
    }

    method tieneHijos() = cantidadHijos > 0

    method agregarHijos(cantidad) {
        cantidadHijos += cantidad
    }

    method haySueniosPendientes() = !self.sueniosPendientes().isEmpty()

    method validarSueniosPendientes() {
        if(!self.haySueniosPendientes())
            throw new DomainException(message = "La lista de sueños pendientes esta vacia")
    }

    method cumplir(suenio) {
        self.validarSueniosPendientes()
        if(!self.sueniosPendientes().contains(suenio))
            throw new DomainException(message = "El sueño no esta pendiente a cumplirse")
        suenio.cumplir(self)    
    }

    method cumplirSuenioElegido() {
        const suenioElegido = personalidad.elegirSuenio(self.sueniosPendientes())
        self.cumplir(suenioElegido)
    }

    method sueniosPendientes() = 
        suenios.filter({
            suenio => suenio.estaPendiente()
        })

    method quiereEstudiar(carrera) =
        carrerasQueQuiereHacer.contains(carrera)

    method completarCarrera(carrera) {
        carrerasQueQuiereHacer.remove(carrera)
        carrerasHechas.add(carrera)
    }

    method completoCarrera(carrera) = carrerasHechas.contains(carrera)
    
    method leGustaElSueldo(sueldo) = sueldo >= plataQueQuiereGanar

    method sumarFelicidad(felicidoniosRecibidos) {
        nivelFelicidad += felicidoniosRecibidos
    }

    method viajarA(lugar) {
        lugaresVisitados.add(lugar)
    }

    method esFeliz() = nivelFelicidad > self.felicidadPendiente()

    method felicidadPendiente() = self.sueniosPendientes().sum({
        suenioPendiente => suenioPendiente.felicidonios()
    })

    method esAmbiciosa() = self.sueniosAmbiciosos().size() > 3

    method sueniosAmbiciosos() = suenios.filter({
        suenio => suenio.esAmbicioso()
    })
        

}   

object realista {
    method elegirSuenio(suenios) =
        suenios.max({
            suenio => suenio.felicidonios()
        })
}

object alocada {
    method elegirSuenio(suenios) = suenios.anyOne()
    
}

object obsesivo {
    method elegirSuenio(suenios) = suenios.head()
        
    
}

class Suenio {
    var cumplido = false

    method estaPendiente() = !cumplido

    method marcarComoCumplido() {
        cumplido = true
    }

    method cumplir(persona) {
        self.validar(persona)
        self.realizar(persona)
        self.marcarComoCumplido()
        persona.sumarFelicidad(self.felicidonios())
    }

    method esAmbicioso() = self.felicidonios() > 100

    method validar(persona)

    method realizar(persona)

    method felicidonios()

}

class SuenioSimple inherits Suenio {
    const felicidonios 
    
    override method felicidonios() = felicidonios
}

class TenerUnHijo inherits SuenioSimple {

    override method validar(persona) {    
    }

    override method realizar(persona) {
        persona.agregarHijos(1)
    }
}

class Recibirse inherits SuenioSimple {
    const carrera

    override method validar(persona) {
        if(persona.completoCarrera(carrera))
            throw new DomainException(message ="La persona ya completo esa carrera")
        if(!persona.quiereEstudiar(carrera))
            throw new DomainException(message = "A la persona no le gusta la carrera")    
    }

    override method realizar(persona) {
        persona.completarCarrera(carrera)
    }
}

class AdoptarUnHijo inherits SuenioSimple {
    const hijosAAdoptar

    override method validar(persona) {
        if(persona.tieneHijos())
            throw new DomainException(message = "La persona ya tiene hijos")
    }

    override method realizar(persona) {
        persona.agregarHijos(hijosAAdoptar)
    }

}

class Viajar inherits SuenioSimple {
    const lugarAViajar

    override method validar(persona) {
        
    }

    override method realizar(persona) {
        persona.viajarA(lugarAViajar)
    }
}

class ConseguirUnLaburo inherits Suenio {
    const sueldoAGanar

    override method validar(persona) {
        if(!persona.leGustaElSueldo(sueldoAGanar))
            throw new DomainException(message = "La plata que se gana es menos de lo que quiere ganar")
    }

    override method realizar(persona) {
        
    }

}

class SuenioMultiple inherits Suenio {
    const suenios = []

    override method felicidonios() = 
        suenios.sum({
            suenio => suenio.felicidonios()
        })

    override method validar(persona) {
        suenios.forEach({
            suenio => suenio.validar(persona)
        })
    }

    override method realizar(persona) {
        suenios.forEach({
            suenio => suenio.realizar(persona)
        })
    }

}