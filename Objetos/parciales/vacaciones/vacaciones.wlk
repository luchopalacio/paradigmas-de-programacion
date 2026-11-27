class Lugar {
    const nombre

    method cantidadLetrasNombre() = nombre.length()

    method letrasDeNombrePar() = self.cantidadLetrasNombre().even()

    method esLugarDivertido() = self.letrasDeNombrePar() && self.condicionParticular()

    method condicionParticular()

    method esLugarTranquilo()

    method esLugarRaro() = self.cantidadLetrasNombre() > 10
}

class Ciudad inherits Lugar {
    const habitantes
    const atracciones = []
    const promedioDecibeles

    override method condicionParticular() = self.masHabitantesQue(100000) && self.masAtraccionesQue(3)

    method masHabitantesQue(cantidad) = habitantes > cantidad

    method masAtraccionesQue(cantidad) = atracciones.size() > cantidad

    override method esLugarTranquilo() = promedioDecibeles < 20
    
}

class Pueblo inherits Lugar {
    const property extension
    const anioFundacion
    const provincia

    override method condicionParticular() = self.seFundoAntesDe(1800) || self.perteneceA(litoral)

    method seFundoAntesDe(anio) = anioFundacion < anio

    method perteneceA(region) = region.tieneA(provincia)

    override method esLugarTranquilo() = provincia == "La Pampa"

}

object litoral {
    const lugares = ["Entre Ríos","Corrientes","Misiones"]

    method tieneA(provincia) = lugares.contains(provincia)
}

class Balneario inherits Lugar {
    const metrosPlaya
    const marEsPeligroso
    const tienePeatonal

    override method condicionParticular() = self.laPlayaTieneMasQue(300) && marEsPeligroso

    method laPlayaTieneMasQue(metros) = metrosPlaya > metros

    override method esLugarTranquilo() = !tienePeatonal
}


class Persona {
    const presupuesto
    var preferencia

    method cambiarPreferencia(nuevaPreferencia) {
        preferencia = nuevaPreferencia
    }

    method seIriaDeVacacionesA(lugar) = preferencia.leGusta(lugar)

    method leAlcanzaElPresupuesto(monto) = presupuesto >= monto

}

object tranquilidad {
    method leGusta(lugar) = lugar.esLugarTranquilo()
}

object diversion {
    method leGusta(lugar) = lugar.esLugarDivertido()
}

object lugaresRaros {
    method leGusta(lugar) = lugar.esLugarRaro()
}

class Combinado {
    const criterios = []

    method leGusta(lugar) = criterios.any({
        criterio => criterio.leGusta(lugar)
    })
}

class Tour {
    const fechaSalida
    const cantidadPersonasRequerida
    const lugaresARecorrer = []
    const montoPorPersona
    const personasInvolucradas = #{}

    method incorporar(persona) {
        self.validarPresupuesto(persona)
        self.validarLugares(persona)
        self.validarCantidadPersonas()
        personasInvolucradas.add(persona)
    }

    method desvincular(persona) {
        personasInvolucradas.remove(persona)
    }

    method validarCantidadPersonas() {
        if (self.estaLleno())
            throw new ExcepcionTourLleno(message = "Se alcanzo la cantidad de personas requeridas")
    }

    method validarLugares(persona) {
        if(!self.sonLugaresAdecuadosPara(persona))
            throw new ExcepcionLugares(message = "Al menos un lugar no es adecuado para la persona")
    }

    method validarPresupuesto(persona) {
        if(!persona.leAlcanzaElPresupuesto(montoPorPersona))
            throw new ExcepcionPresupuesto(message = "El presupuesto no le alcanza para el tour")
    }

    method sonLugaresAdecuadosPara(persona) = 
        lugaresARecorrer.all({
            lugar => persona.seIriaDeVacacionesA(lugar)
        })

    method pendienteDeConfirmacion() = !self.estaLleno()

    method esDeEsteAnio() = fechaSalida.year() == new Date().year() 

    method montoTotal() = montoPorPersona * personasInvolucradas.size()

    method estaLleno() = personasInvolucradas.size() >= cantidadPersonasRequerida
}

class Reporte {
    const tours = []

    method toursPendientesDeConfirmacion() = 
        tours.filter({
            tour => tour.pendienteDeConfirmacion()
        })

    method toursQueSalenEsteAnio() =
        tours.filter({
            tour => tour.esDeEsteAnio() && tour.estaLleno()
        })

    method montoTotalToursDeEsteAnio() =
        self.toursQueSalenEsteAnio().sum({
            tour => tour.montoTotal()
        })

}

class ExcepcionPresupuesto inherits DomainException {}
class ExcepcionLugares inherits DomainException {}
class ExcepcionTourLleno inherits DomainException {}
