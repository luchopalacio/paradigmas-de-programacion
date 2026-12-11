object reglasEmpresa {
    const property multiplicadorAntiguedad = 100
    const property minimaCantidadEmpleadosSucursal = 3 
    const property promedioDiasLaborables = 22
}

class Empleado {
    var cargo
    var horasTrabajadasPorDia
    const antiguedadEmpresa
    var sucursalActual 
    const personalidad
    
    method motivacion() = personalidad.motivacion(self)

    method colegas() = sucursalActual.colegasDe(self) 

    method cantidadColegas() = self.colegas().size() 

    method cantidadColegasQueCobranMas() = self.colegas().count( { colega => colega.cobraMasQue(self) } )

    method cobraMasQue(empleado) = self.sueldoMensual() > empleado.sueldoMensual()
    
    method recategorizar(nuevoCargo) { cargo = nuevoCargo }

    method cambiarCargaHoraria(horas) { 
        self.validarHoras(horas)
        horasTrabajadasPorDia = horas
    }

    method sueldoBase() = cargo.sueldoPorHora(self) * horasTrabajadasPorDia * cargo.promedioDiasLaborables()

    method sueldoMensual() = self.sueldoBase() + antiguedadEmpresa * reglasEmpresa.multiplicadorAntiguedad()   

    method iniciarTransferenciaA(nuevaSucursal) {
        nuevaSucursal.validarViabilidad()
        sucursalActual.validarCantidadEmpleados()
        self.cambiarSucursal(nuevaSucursal)
    }

    method cambiarSucursal(sucursal) {
        sucursalActual.desvincularEmpleado(self)
        sucursal.aniadirEmpleado(self)
        sucursalActual = sucursal
    }

    method validarHoras(horas) {
        if ( !horas.between(4, 8) ) 
            throw new DomainException(message = "La carga horaria no se encuentra en el rango adecuado")
    }

}


class Cargo {
    method promedioDiasLaborables() = reglasEmpresa.promedioDiasLaborables()

    method sueldoPorHora(empleado)
}


object recepcionista inherits Cargo {
    override method sueldoPorHora(empleado) = 15    
}


class Pasante inherits Cargo {
    var diasDeEstudio

    method pedirDias(cantidad) { diasDeEstudio += cantidad }

    override method sueldoPorHora(empleado) = 10    

    override method promedioDiasLaborables() = super() - diasDeEstudio
}


class Gerente inherits Cargo {
    const plusDeGerente
    const multiplicadorColegas = 8

    override method sueldoPorHora(empleado) = multiplicadorColegas * empleado.cantidadColegas() + plusDeGerente    
}


class VicepresidenteJunior inherits Gerente {
    const porcentajeAdicion = 3

    override method sueldoPorHora(empleado) = super(empleado) + super(empleado) * porcentajeAdicion / 100
}


class Sucursal {
    const personal = []
    const presupuestoMensual

    method colegasDe(empleado) = personal.copyWithout(empleado)

    method aniadirEmpleado(empleado) { personal.add(empleado) }

    method desvincularEmpleado(empleado) { personal.remove(empleado) }

    method esViable() = presupuestoMensual >= personal.sum( { empleado => empleado.sueldoMensual() } )

    method validarViabilidad() {
        if (!self.esViable())
            throw new DomainException(message = "No se puede transferir: la sucursal de destino no es viable")
    }

    method validarCantidadEmpleados(  ) {
        if ( personal.size() - 1 < reglasEmpresa.minimaCantidadEmpleadosSucursal() )   
            throw new DomainException(
                message = "No se puede transferir: la sucursal de origen quedaría con menos de " + reglasEmpresa.minimaCantidadEmpleadosSucursal() + " empleados"
            )  
    }
}


class Personalidad {
    method motivacion(persona) = self.motivacionDePersonalidad(persona).max(0).min(100)

    method motivacionDePersonalidad(persona)
}


object competitiva inherits Personalidad {
    const multiplicadorColegas = 10
    const valorInicial = 100

    override method motivacionDePersonalidad(persona) = valorInicial - multiplicadorColegas * persona.cantidadColegasQueCobranMas()  
}


object sociable inherits Personalidad {
    const multiplicadorColegas = 15

    override method motivacionDePersonalidad(persona) = multiplicadorColegas * persona.cantidadColegas()  
}


class Indiferente inherits Personalidad {
    const motivacion

    override method motivacionDePersonalidad(persona) = motivacion
}


class Compleja inherits Personalidad {
    const personalidades = []

    override method motivacionDePersonalidad(persona) = self.motivacionTotalPersonalidades(persona) / personalidades.size()

    method motivacionTotalPersonalidades(persona) = personalidades.sum( { personalidad => personalidad.motivacion(persona) } )
}