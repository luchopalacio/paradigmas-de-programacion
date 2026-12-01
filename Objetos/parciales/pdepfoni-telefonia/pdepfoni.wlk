class Linea {
    const numero
    const packs = []
    const consumos = []
    var tipoLinea = comun
    var deuda = 0

    method numero() = numero

    method cambiarTipoLinea(nuevoTipo) { tipoLinea = nuevoTipo }

    method agregarPack(pack) { packs.add(pack) }

    method puedeRealizar(consumo) = tipoLinea.puedeRealizar(consumo, self)
 
    method costoTotalConsumos(consumosConsulta) = consumosConsulta.sum({ consumo => consumo.costo()} )

    method existePackApto(consumo) = packs.any( { pack => pack.satisface(consumo) } )

    method aumentarDeuda(consumo) { deuda += consumo.costo() }

    method promedioConsumos(consumosAPromediar) = 
        if ( consumosAPromediar.isEmpty() ) 0
        else self.costoTotalConsumos(consumosAPromediar) / consumosAPromediar.size()

    method filtrarConsumosPorPeriodo(fechaIni, fechaFin) = consumos.filter( { consumo => consumo.fueHechoEntre(fechaIni, fechaFin) } )

    method costoPromedioConsumosPorFecha(fechaIni, fechaFin) = self.promedioConsumos(self.filtrarConsumosPorPeriodo(fechaIni, fechaFin)) 

    method costoUltimosTreintaDias() = self.costoTotalConsumos( self.filtrarConsumosPorPeriodo( new Date().minusDays(30), new Date() ) )

    method hallarUltimoPackApto(consumo) = packs.reverse().find( { pack => pack.satisface(consumo) } )  

    method consumirUltimoPackMasApto(consumo) {
        const packMasApto = self.hallarUltimoPackApto(consumo)
        packMasApto.consumir(consumo)
    }

    method realizarConsumo(consumo) {
        self.validarConsumo(consumo)
        if ( self.existePackApto(consumo) ) self.consumirUltimoPackMasApto(consumo)
        else tipoLinea.decidirConsumicion(consumo, self)
        consumos.add(consumo)
    }

    method limpiarPacks() { packs.removeAllSuchThat({ pack => pack.esInutil() }) }

    method validarConsumo(consumo) {
        if ( !self.puedeRealizar(consumo) ) 
            throw new DomainException(message = "No es posible realizar el consumo")
    }

}

object comun { 
    method puedeRealizar(consumo, linea) = linea.existePackApto(consumo)
    
    method decidirConsumicion(consumo, linea) { } 
}

object black { 
    method puedeRealizar(consumo, linea) = true

    method decidirConsumicion(consumo, linea) { linea.aumentarDeuda(consumo) }

}

object platinum { 
    method puedeRealizar(consumo, linea) = true

    method decidirConsumicion(consumo, linea) { }
}

class Consumo {
    const fechaUso

    method fueHechoEntre(fechaIni, fechaFin) = fechaUso.between(fechaIni, fechaFin)

    method realizadoEnFinDeSemana() = fechaUso.isWeekendDay()

    method mbsConsumidosNoSuperan(cantidad) = false

    method costo()

    method permitePackInternet()

    method permitePackLlamadas()

}


class ConsumoInternet inherits Consumo {
    const property mbsUtilizados

    override method costo() = mbsUtilizados * pdepfoni.precioPorMB() 

    override method permitePackInternet() = true

    override method permitePackLlamadas() = false

    override method mbsConsumidosNoSuperan(cantidad) = cantidad >= mbsUtilizados
}


class ConsumoLlamada inherits Consumo {
    const segundosUtilizados
 
    override method costo() = pdepfoni.precioFijoLlamadas() + self.segundosExcedentes() * pdepfoni.precioPorSegundo()

    method segundosExcedentes() = ( segundosUtilizados - pdepfoni.segundosConCostoFijo() ).max(0)

    override method permitePackInternet() = false

    override method permitePackLlamadas() = true
}


class Pack {
    const vigencia

    method cubre(consumo)

    method satisface(consumo) = vigencia.estaDisponible() && self.cubre(consumo)

    method consumir(consumo) { }

    method esInutil() = self.estaVencido() || self.estaAcabado()

    method estaVencido() = !vigencia.estaDisponible()

    method estaAcabado() = false
}


class PackConsumible inherits Pack {
    var cantidadDisponible

    override method consumir(consumo) { cantidadDisponible -= self.monto(consumo) }

    override method cubre(consumo) = cantidadDisponible >= self.monto(consumo)

    override method estaAcabado() = cantidadDisponible <= 0

    method monto(consumo)
}


class Credito inherits PackConsumible {
    override method monto(consumo) = consumo.costo()
}


class MbsLibres inherits PackConsumible {

    override method cubre(consumo) = consumo.permitePackInternet() && super(consumo)

    override method monto(consumo) = consumo.mbsUtilizados()
}


class MbsLibresPlus inherits MbsLibres {

    override method cubre(consumo) =
        super(consumo) || (
            self.meQuedeSinMbs() &&
            consumo.mbsConsumidosNoSuperan(pdepfoni.mbsMaximosPlus())
        )

    override method consumir(consumo) { if (cantidadDisponible > 0) super(consumo) }

    method meQuedeSinMbs() = cantidadDisponible <= 0

    override method estaAcabado() = false
}


class LlamadasGratis inherits Pack {   
    override method cubre(consumo) = consumo.permitePackLlamadas()
}


class InternetIlimitadoFindes inherits Pack {    
    override method cubre(consumo) = consumo.permitePackInternet() && consumo.realizadoEnFinDeSemana()
}


object sinVencimiento {
    method estaDisponible() = true
}


class ConVencimiento {
    const fechaVencimiento

    method estaDisponible() = fechaVencimiento >= new Date()
}


object pdepfoni {
    const property precioFijoLlamadas = 1
    const property precioPorMB = 0.1
    const property precioPorSegundo = 0.05
    const property segundosConCostoFijo = 30
    const property mbsMaximosPlus = 0.1
}