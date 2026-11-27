class EntidadMagica {

    method energiaMagica()

    method resistenciaMagica()

    method ganarEnergiaMagica(cantidad) 

    method poderTotal()

    method esVencido(atacante)

    method intercambiarEnergiaPorDesafio(atacante)

    method lider()

    method desafiar(rival) {
        rival.recibirDesafio(self)
    }

    method recibirDesafio(atacante) {
        if (self.esVencido(atacante)) self.intercambiarEnergiaPorDesafio(atacante)
    }   
}

class Mago inherits EntidadMagica {
    var energiaMagica
    const resistenciaMagica
    const nombre
    const poderInnato
    const objetosMagicos = []
    var categoria

    method cambiarCategoria(nuevaCategoria) {
        categoria = nuevaCategoria
    }
    
    method cantidadDeLetrasNombre() = nombre.length()

    method nombrePar() = self.cantidadDeLetrasNombre().even()

    method poderTotalDeObjetos() = objetosMagicos.sum({
        objeto => objeto.poderQueAportaA(self)
    })

    override method energiaMagica() = energiaMagica

    override method resistenciaMagica() = resistenciaMagica

    override method ganarEnergiaMagica(cantidad) {
        energiaMagica += cantidad
    }

    method perderEnergiaMagica(cantidad)  {
        energiaMagica -= cantidad
    }

    override method poderTotal() = self.poderTotalDeObjetos() * poderInnato

    override method esVencido(atacante) = categoria.esVencidoPor(atacante.poderTotal(), resistenciaMagica)
    
    override method intercambiarEnergiaPorDesafio(atacante) {
        const energiaACeder = categoria.porcionDeEnergiaQueCede() * energiaMagica
        self.perderEnergiaMagica(energiaACeder)
        atacante.ganarEnergiaMagica(energiaACeder)
    }

    override method lider() = self

}


class Gremio inherits EntidadMagica {
    const miembros = #{}

    method initialize() {
        self.validarMiembros()
    }

    method validarMiembros() {
        if(!self.tieneSuficientesMiembros())
            throw new DomainException(message = "El gremio debe tener como minimo dos miembros")
    }

    method tieneSuficientesMiembros() = miembros.size() >= 2

    override method poderTotal() = miembros.sum({
        miembro => miembro.poderTotal()
    })

    override method energiaMagica() = miembros.sum({
        miembro => miembro.energiaMagica()
    })

    override method resistenciaMagica() = miembros.sum({
        miembro => miembro.resistenciaMagica()
    })

    override method lider() =
        miembros.max({
            miembro => miembro.poderTotal()
        }).lider()

    override method ganarEnergiaMagica(cantidad) {
        self.lider().ganarEnergiaMagica(cantidad)
    }

    override method intercambiarEnergiaPorDesafio(atacante) {   // suposicion mia, el enunciado no dice sobre como intercambia energia un gremio en un desafio
        miembros.forEach({ miembro =>
            miembro.intercambiarEnergiaPorDesafio(atacante)
        })
    }

    override method esVencido(atacante) =
        atacante.poderTotal() > self.resistenciaMagica() + self.resistenciaDelLider()
    
    method resistenciaDelLider() = self.lider().resistenciaMagica()

}


object aprendiz {
    method esVencidoPor(poderAtacante, resistenciaDesafiado) = resistenciaDesafiado < poderAtacante

    method porcionDeEnergiaQueCede() = 0.5
        
}

object veterano {
    method esVencidoPor(poderAtacante, resistenciaDesafiado) = resistenciaDesafiado * 1.5 <= poderAtacante 

    method porcionDeEnergiaQueCede() = 0.25
        
}

object inmortal {
    method esVencidoPor(poderAtacante, resistenciaDesafiado) = false

    method porcionDeEnergiaQueCede() = 0
}

class Varita  {
    const poderBase

    method poderQueAportaA(mago) = 
        if(mago.nombrePar()) poderBase * 1.5 
        else poderBase
}

class Tunica {
    const poderBase

    method poderQueAportaA(mago) = self.bonoPorResistencia(mago) + poderBase

    method bonoPorResistencia(mago) = mago.resistenciaMagica() * 2
}

class TunicaEpica inherits Tunica{
    const extraTunicaEpica = 10

    override method poderQueAportaA(mago) = super(mago) + extraTunicaEpica 
}

object amuleto {
    method poderQueAportaA(mago) = 200
}

object ojota {
    method poderQueAportaA(mago) = mago.cantidadDeLetrasNombre() * 10
}


