object inmobiliaria {
    const empleados = #{}

    method incorporarEmpleado(empleado) { empleados.add(empleado) }

    method mejorEmpleado(criterio) = 
        empleados.max({
            empleado => criterio.criterioDeMejorEmpleado(empleado)
        })
}


class Cliente {
    method solicitarReserva(inmueble, empleado) {
        empleado.recibirReserva(inmueble, self)
    }

    method solicitarOperacion(inmueble, empleado) {
        empleado.realizarOperacion(inmueble, self)
    }
}
 

class OperacionConcretada {
    const property inmueble
    const operacion

    method comisionCorrespondiente() = operacion.comision(inmueble)

    method zonaDeInmueble() = inmueble.zona()
}


class Empleado {
    const reservasHechas = #{}     
    const operacionesCerradas = #{}  

    method reservasTotales() = reservasHechas.size()

    method operacionesTotales() = operacionesCerradas.size() 

    method comisionTotal() =
        operacionesCerradas.sum({
            operacion => operacion.comisionCorrespondiente()
        })

    method recibirReserva(inmueble, cliente) {
        inmueble.reservar(cliente)
        reservasHechas.add(inmueble)
    }

    method realizarOperacion(inmueble, cliente) {
        inmueble.concretar(cliente)
        operacionesCerradas.add( new OperacionConcretada(inmueble = inmueble, operacion = inmueble.operacionPublicacion() ) )
    }

    method puedeTenerProblemasCon(empleado) = 
        self.concretoOperacionEnMismaZonaQue(empleado) && 
        ( self.concretoReservaDe(empleado) || empleado.concretoReservaDe(self) )

    method concretoOperacionEnMismaZonaQue(empleado) =
        operacionesCerradas.any({
            operacion => empleado.operoEn( operacion.zonaDeInmueble() )
        })
    
    method operoEn(zona) = 
        operacionesCerradas.any({
            operacion => operacion.zonaDeInmueble() == zona
        })

    method concretoReservaDe(empleado) =
        operacionesCerradas.any({
            operacion => empleado.tieneEnSusReservas(operacion.inmueble())
        })

    method tieneEnSusReservas(inmueble) = reservasHechas.contains(inmueble)

}


class Inmueble {
    const property metrosCuadrados
    const property cantidadAmbientes
    const property operacionPublicacion
    const property zona
    var estado = disponible

    method reservar(cliente) {
        estado.verificarReserva(cliente)
        estado = new Reservado(clienteQueReservo = cliente)
    }

    method concretar(cliente) {
        estado.verificarOperacion(cliente)
        estado = concretado
    }

    method valor() = zona.plusPorZona() + self.valorTipoInmueble()

    method puedeSerVendido() = true

    method valorTipoInmueble()

    override method initialize() { operacionPublicacion.validarPublicacion(self) }
}


class Casa inherits Inmueble {
    const valorPropiedad

    override method valorTipoInmueble() = valorPropiedad 
}


class PH inherits Inmueble {
    const valorMinimo = 500000
    const valorDelMetroCuadrado = 14000

    override method valorTipoInmueble() = valorMinimo.max( valorDelMetroCuadrado * metrosCuadrados )
}


class Departamento inherits Inmueble {
    const valorPorAmbiente = 350000

    override method valorTipoInmueble() = valorPorAmbiente * cantidadAmbientes
}


class Local inherits Casa {
    var tipo

    method remodelar(remodelacion) { tipo = remodelacion }

    override method valorTipoInmueble() = tipo.valorLocal( super() )

    override method puedeSerVendido() = false
}


object galpon {
    method valorLocal(valor) = valor / 2
}


object aLaCalle {
    const montoFijo = 100000

    method valorLocal(valor) = valor + montoFijo
}


class Zona {
    var property plusPorZona
}


class Alquiler {
    const mesesContrato
    const divisorComision = 50000

    method comision(inmueble) = ( mesesContrato * inmueble.valor() ) / divisorComision

    method validarPublicacion(inmueble) {}
}


object venta {
    var porcentajeComision = 1.5

    method nuevoPorcentajeComision(porcentaje) { porcentajeComision = porcentaje }

    method comision(inmueble) = inmueble.valor() * ( porcentajeComision / 100 )

    method validarPublicacion(inmueble) {
        if(!inmueble.puedeSerVendido())
            throw new DomainException(message = "El inmueble no puede ser vendido")
    }
}


object disponible {
    method verificarReserva(cliente) { }

    method verificarOperacion(cliente) {}
} 


class Reservado {
    const clienteQueReservo

    method verificarReserva(cliente) {
        throw new DomainException(message = "La propiedad ya se encuentra reservada")
    }

    method verificarOperacion(cliente) {
        if(cliente != clienteQueReservo)
            throw new DomainException(message = "La propiedad se encuentra reservada por otro cliente")
    }
}   


object concretado {
    method verificarReserva(cliente) {
        throw new DomainException(message = "La propiedad ya no se encuentra disponible")
    }

    method verificarOperacion(cliente) {
        throw new DomainException(message = "La propiedad ya no se encuentra disponible")
    }
}


object mejorEmpleadoPorComisiones {
    method criterioDeMejorEmpleado(empleado) = empleado.comisionTotal()
}


object mejorEmpleadoPorOperaciones {
    method criterioDeMejorEmpleado(empleado) = empleado.operacionesTotales()
}


object mejorEmpleadoPorReservas {
    method criterioDeMejorEmpleado(empleado) = empleado.reservasTotales()
}