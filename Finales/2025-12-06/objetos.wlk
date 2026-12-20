class Pollo {
    var peso = 100
    var estaSano = false
    var descripcion = "coco"

    method sanar() {
        estaSano = true
    }

    method aumentarPeso(incremento) {
        peso += incremento
    }

    method agregarDescripcion(agregado) {
        descripcion = agregado + descripcion
    }

}

class Criadero {
    const pollos = []

    method aniadirPollo(pollo) { pollos.add(pollo) }

    method aplicar(medicamento) { pollos.forEach( { pollo => medicamento.efectoEn(pollo) } ) }
}

class Medicamento {
    method efectoEn(pollo)
}

class MedicamentoSanarYPeso inherits Medicamento {
    method pesoAModificar() 

    override method efectoEn(pollo) { 
        pollo.sanar()
        pollo.aumentarPeso( self.pesoAModificar() )
    }
} 

object vacuna inherits MedicamentoSanarYPeso {  
    const pesoDeVacuna = 10

    override method pesoAModificar() = pesoDeVacuna
}

class Antibiotico inherits MedicamentoSanarYPeso {
    const dosis

    override method pesoAModificar() = -dosis
}

class Pastillita inherits Medicamento {
    const color

    override method efectoEn(pollo) { pollo.agregarDescripcion(color) }
}

const pollo1 = new Pollo()
const pollo2 = new Pollo(peso = 120, descripcion = "Un poco gordo")
const pollo3 = new Pollo(peso = 70, descripcion = "Desnutrido")

const antibioticoDosisCinco = new Antibiotico(dosis = 5)
const pastillitaVerde = new Pastillita(color = "Verde")

const elCriadero = new Criadero(pollos = [pollo1, pollo2, pollo3])

/*
i.
> elCriadero.aplicar(vacuna) 
Se modifica la lista de pollos: 
pollo1: peso = 110, estaSano = true, descripcion = "coco"
pollo2: peso = 130, estaSano = true, descripcion = "Un poco gordo"
pollo3: peso = 80, estaSano = true, descripcion = "Desnutrido"

ii. 
> elCriadero.aplicar(pastillitaVerde)
Se modifica la lista de pollos: 
pollo1: peso = 110, estaSano = true, descripcion = "Verdecoco"
pollo2: peso = 130, estaSano = true, descripcion = "VerdeUn poco gordo"
pollo3: peso = 80, estaSano = true, descripcion = "VerdeDesnutrido"

iii. 
> elCriadero.aplicar(antibioticoDosisCinco)
Se modifica la lista de pollos: 
pollo1: peso = 105, estaSano = true, descripcion = "Verdecoco"
pollo2: peso = 125, estaSano = true, descripcion = "VerdeUn poco gordo"
pollo3: peso = 75, estaSano = true, descripcion = "VerdeDesnutrido"
*/
