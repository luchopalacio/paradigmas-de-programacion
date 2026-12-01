class AgenteIsis {

    method completarMision(mision) {
        self.validarMision(mision)
        mision.repartirDanio(self)
        self.registrarMision(mision)
    }

    method validarMision(mision) {      
        if( !mision.reuneHabilidadesNecesarias(self) )
            throw new DomainException(message = "No se reunen las habilidades necesarias para completar la mision")
    }   

    method puedeUsar(habilidad)

    method recibirDanio(danio)

    method registrarMision(mision)
}


class Empleado inherits AgenteIsis {
    var salud
    const habilidades = #{}
    var puesto  
    const misionesCompletadas = []

    method saludCritica() = puesto.saludCritica()

    method estaIncapacitado() = salud < self.saludCritica()

    method cambiarDePuestoA(nuevoPuesto) { puesto = nuevoPuesto }

    override method recibirDanio(danio) { salud -= danio } 

    method aprenderNuevaHabilidad(habilidad) { habilidades.add(habilidad) }

    override method puedeUsar(habilidad) = !self.estaIncapacitado() && self.seConsideraQuePoseeHabilidad(habilidad)

    method seConsideraQuePoseeHabilidad(habilidad) = self.poseeHabilidad(habilidad)

    method poseeHabilidad(habilidad) = habilidades.contains(habilidad)

    method sobrevivio() = salud > 0

    override method registrarMision(mision) {
        if( self.sobrevivio() ) {
            puesto.darRecompensa(self, mision)
            misionesCompletadas.add(mision)
        }
    }
}


class Jefe inherits Empleado {
    const subordinados = #{}

    override method seConsideraQuePoseeHabilidad(habilidad) = super(habilidad) || self.algunSubordinadoPuedeUsar(habilidad)

    method algunSubordinadoPuedeUsar(habilidad) = subordinados.any( { subordinado => subordinado.puedeUsar(habilidad)} )
}


class Equipo inherits AgenteIsis {    
    const empleados = #{}

    override method puedeUsar(habilidad) = empleados.any( { empleado => empleado.puedeUsar(habilidad) } )

    override method recibirDanio(danio) { empleados.forEach( { empleado => empleado.recibirDanio( danio / 3 )} ) }

    override method registrarMision(mision) { empleados.forEach( { empleado => empleado.registrarMision(mision) } ) }
}


class Mision {
    const habilidadesRequeridas = []
    const peligrosidad

    method reuneHabilidadesNecesarias(agente) = habilidadesRequeridas.all( { habilidad => agente.puedeUsar(habilidad) } )

    method repartirDanio(agente) { agente.recibirDanio(peligrosidad) }

    method otorgarNuevasHabilidades(agente) { habilidadesRequeridas.forEach( { habilidad => agente.aprenderNuevaHabilidad(habilidad) } ) }
}


class Oficinista {
    var estrellas = 0

    method saludCritica() = 40 - 5 * estrellas

    method darRecompensa(agente, mision) {
        self.ganarEstrella()
        self.verificarAscenso(agente)
    }

    method ganarEstrella() { estrellas += 1 }

    method verificarAscenso(agente) {
        if ( estrellas >= 3 ) 
            agente.cambiarDePuestoA(espia)
    }
}


object espia {
    method saludCritica() = 15

    method darRecompensa(agente, mision) { mision.otorgarNuevasHabilidades(agente) }
}

