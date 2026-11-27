class Comensal {
    var property posicion 
    const comidas = []
    const elementosCerca = []
    var criterioPasarElemento
    var criterioDieta

    method copiaDeElementos() = elementosCerca.copy()

    method cambiarCriterioPasarElemento(nuevoCriterio) {
        criterioPasarElemento = nuevoCriterio
    }

    method intercambiarPosicionesCon(otroComensal) {
        const miPosicion = posicion
        posicion = otroComensal.posicion()
        otroComensal.posicion(miPosicion) 
    }

    method recibirElemento(elemento) {
        elementosCerca.add(elemento)
    }

    method obtenerPrimerElemento() = elementosCerca.head()

    method pasarElemento(elemento, otroComensal) {
        otroComensal.recibirElemento(elemento)
        elementosCerca.remove(elemento)
    }

    method pedirElemento(comensal, elemento){
        comensal.validarSiTiene(elemento)
        comensal.pasarSegunCriterio(elemento, self)
    }

    method validarSiTiene(elemento) {
        if (!self.tiene(elemento))
            throw new DomainException(message = "El comensal no tiene el elemento pedido")
    }

    method tiene(elemento) = elementosCerca.contains(elemento)

    method pasarSegunCriterio(elemento, otroComensal) {
        criterioPasarElemento.elegirQueHacer(elemento, otroComensal, self)
    }

    method cambiarDieta(nuevaDieta) {
        criterioDieta = nuevaDieta
    }

    method comer(comida) {
        if(self.quiereComer(comida)) 
            comidas.add(comida)
    }

    method quiereComer(comida) = 
        criterioDieta.leGusta(comida)

    method estaPipon() = comidas.any({
        comida => comida.esPesada()
    })

    method laEstaPasandoBien() = self.comioAlgo() && self.condicionParticular()

    method comioAlgo() = !comidas.isEmpty()

    method condicionParticular()

}

object osky inherits Comensal(posicion = "1@2", criterioPasarElemento = sordo, criterioDieta = new Alternado()){
    override method laEstaPasandoBien() = true
    override method condicionParticular() = true
}

object moni inherits Comensal(posicion = "1@1", criterioPasarElemento = darTodo, criterioDieta = dietetico){
    override method condicionParticular() = self.posicion() == "1@1"
}

object facu inherits Comensal(posicion = "2@2", criterioPasarElemento = darElemento, criterioDieta = new Combinado(dietas = [dietetico, vegetariano])){
    override method condicionParticular() = comidas.any({
        comida => comida.esCarne()
    })
}

object vero inherits Comensal(posicion = "2@1", criterioPasarElemento = cambiarDePosicion, criterioDieta = vegetariano) {
    override method condicionParticular() = elementosCerca.size() <= 3
}

object sordo {
    method elegirQueHacer(elemento, quienPide, quienDa) {
        quienDa.pasarElemento(quienDa.obtenerPrimerElemento(), quienPide)
    }
}

object darTodo {
    method elegirQueHacer(elemento, quienPide, quienDa) {
       quienDa.copiaDeElementos().forEach({
            elementoCopiado => quienDa.pasarElemento(elementoCopiado, quienPide)
       })
    }
}

object cambiarDePosicion {
    method elegirQueHacer(elemento, quienPide, quienDa) {
        quienDa.intercambiarPosicionesCon(quienPide)
    }
}

object darElemento {
    method elegirQueHacer(elemento, quienPide, quienDa) {
        quienDa.pasarElemento(elemento, quienPide)
    }
}


class Comida {
    const property nombre
    const property calorias
    const property esCarne

    method esPesada() = calorias > 500
}

object vegetariano {
    method leGusta(comida) = !comida.esCarne()
}

object dietetico {
    method leGusta(comida) =
        comida.calorias() < oms.caloriasRecomendadas()
}

class Alternado {
    var aceptaLaProxima = true

    method leGusta(comida) {
        const acepta = aceptaLaProxima

        aceptaLaProxima = !aceptaLaProxima

        return acepta
    }
}

class Combinado {
    const dietas

    method leGusta(comida) = dietas.all({
        dieta => dieta.leGusta(comida)
    })
}

object oms {
    var property caloriasRecomendadas = 500
}