class CausaJudicial {
    const juecesAsignados = []
    var montoBase

    method aumentarMontoBase(monto) {
        montoBase += monto
    }

    method montoTotal() = montoBase + self.ajusteDeCausa()
    
    method asignarJuez(juez) = juecesAsignados.add(juez)

    method desvincularJuez(juez) = juecesAsignados.remove(juez)

    method tieneJuez(juez) = juecesAsignados.contains(juez)

    method montoMayorA(monto) = self.montoTotal() > monto

    method ajusteDeCausa()
}


class CausaSoborno inherits CausaJudicial {
    const arrepentidos

    method hayArrepentidos() = arrepentidos > 0

    override method ajusteDeCausa() = if (self.hayArrepentidos()) 1 else 2

}


class CausaObraPublica inherits CausaJudicial (montoBase = 3) {

    const cantidadDeJuecesCritica = 2

    override method ajusteDeCausa() = if (self.tieneMuchosJueces()) 0 else 2

    method tieneMuchosJueces() = juecesAsignados.size() > cantidadDeJuecesCritica
}


class CausaCompleja inherits CausaJudicial {
    const subcausas = []

    override method ajusteDeCausa() = 
        subcausas.sum({
            causa => causa.ajusteDeCausa()
        })
}


class FuncionarioPublico {
    const causasAdjudicadas = []
    const promesas = []
    var patrimonioActual
    var cargo
    const valorTramboliko = 5

    method patrimonio() = patrimonioActual

    method aumentarPatrimonio(monto) {
        patrimonioActual += monto
    }

    method cambiarCargo(nuevoCargo) {
        cargo = nuevoCargo
    }

    method causasAdjudicadas() = causasAdjudicadas

    method validarPatrimonio() = if ( patrimonioActual <= 0 ) 
        throw new DomainException(message = "No tiene un mango, no se puede comer una causa") 


    method comerseUnaCausa(causa) {
        self.validarPatrimonio()
        cargo.validarCausa(self, causa)
        causasAdjudicadas.add(causa)
    }

    method causasQueTeDejanPegado() {
        causasAdjudicadas.filter({
            causa => causa.montoMayorA(valorTramboliko)
        })
    }

    method salirEnMedios() {
        causasAdjudicadas.forEach({
            causa => causa.aumentarMontoBase(0.1)
        })
    }

    method hacerPromesa(propuesta) {
        if (!cargo.gustaPropuesta(propuesta)) propuesta.adelantarPropuesta()
        promesas.add(propuesta)
    }

}


class PoderEjecutivo {
    const juecesAmigos = []
    const palabrasClave = []

    method validarCausa(funcionario, causa) {
        if(!juecesAmigos.any({ juez => 
            causa.tieneJuez(juez)
            })
        ) 
        throw new DomainException (message = "No tiene ningun juez amigo en la causa")
    }

    method gustaPropuesta(propuesta) =
        palabrasClave.any({
            palabra => propuesta.contienePalabra(palabra)
        })

}


object ministro {

    method validarCausa(funcionario, causa) {
        if(funcionario.patrimonio() <= (causa.montoTotal() * 0.5))
            throw new DomainException (message = "Su patrimonio no supera al 50% del monto de la causa")
    }

    method gustaPropuesta(propuesta) = propuesta.esCorta()

}


class Propuesta {
    const descripcion
    const fechaPresentacion
    var fechaCumplimiento

    method descripcion() = descripcion
    
    method fechaPresentacion() = fechaPresentacion

    method fechaCumplimiento() = fechaCumplimiento

    method adelantarPropuesta() {
        fechaCumplimiento = fechaCumplimiento.plusYears(4)
    }

    method descripcionDescompuesta() = descripcion.split(" ")
        
    method contienePalabra(palabra) {
        self.descripcionDescompuesta().contains(palabra)
    }

    method esCorta() = fechaCumplimiento < fechaPresentacion.plusYears(1)

}