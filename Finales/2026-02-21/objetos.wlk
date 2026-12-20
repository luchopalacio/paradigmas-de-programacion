class Mascota {
    const property nombre
    const especieMascota
    const edad
    const property nivelEnergia         //no habla de que puede variar asi que lo dejo como const
    const tamanioMascota       //pequeño, mediano, grande , dejarlos como strings o como objects)
    const rescatista
  
    method esJoven() = edad <= 2

    method esDeLaEspecie(especie) = especieMascota.nombreEspecie() == especie

    method esDeTamanio(tamanio) = tamanioMascota == tamanio // comparacion entre objetos es mala practica? en especie comparabamos con strings

    method esAptaParaTodas(familias) = familias.all( { familia => familia.esApta(self) } )

    method rescatistaEstaCertificado() = rescatista.tieneCertificacion()
}


class Especie {
    const property nombreEspecie
}


object pequenio { }

object mediano { }

object grande { }


class Rescatista {
    const property nombre 
    const property tieneCertificacion
}


class Familia {
    var criterioAdopcion = cualquierMascota

    method cambiarCriterio(nuevoCriterio) { criterioAdopcion = nuevoCriterio }

    method esApta(mascota) = criterioAdopcion.esAptaSegunCriterio(mascota) 
}


class CriterioAdopcion {
    method esAptaSegunCriterio(mascota)
}


object cualquierMascota inherits CriterioAdopcion {
    override method esAptaSegunCriterio(mascota) = true
}


class PorEspecie inherits CriterioAdopcion {
    const especiePreferencia 

    override method esAptaSegunCriterio(mascota) = mascota.esDeLaEspecie(especiePreferencia)
}


class PorTamanio inherits CriterioAdopcion {
    const tamanioPreferencia

    override method esAptaSegunCriterio(mascota) = mascota.esDeTamanio(tamanioPreferencia)
}


object porJuventud inherits CriterioAdopcion {
    override method esAptaSegunCriterio(mascota) = mascota.esJoven()
}


class PorBajaEnergia inherits CriterioAdopcion {
    const energiaMaxima

    override method esAptaSegunCriterio(mascota) = mascota.nivelEnergia() < energiaMaxima
}


class CriterioCompuesto {
    const criterios = []

    method aniadorCriterio(nuevoCriterio) { criterios.add(nuevoCriterio) }

    method esAptaSegunCriterio(mascota) = criterios.all( { criterio => criterio.esAptaSegunCriterio(mascota) } )
}


class ConsejoAdopcion {
    const property familias = []

    method esApta(mascota) = mascota.esAptaParaTodas(familias)

    method aptosParaFamilias(refugio) = refugio.mascotas().filter({ mascota => self.esApta(mascota) })
}


class ConsejoDificil inherits ConsejoAdopcion {
    override method esApta(mascota) = super(mascota) && mascota.rescatistaEstaCertificado()
}


class Refugio {
    const property mascotas = []

    method aniadirMascota(nuevaMascota) { mascotas.add(nuevaMascota) }
}


const perro = new Especie(nombreEspecie = "perro")

const prefierePerros = new PorEspecie(especiePreferencia = "perro")
const prefiereMascotasPequenias = new PorTamanio(tamanioPreferencia = pequenio)
const prefiereMascotasMedianas = new PorTamanio(tamanioPreferencia = mediano)
const prefiereMascotasGrandes = new PorTamanio(tamanioPreferencia = grande)
const mascotasConMenosDeCincoEnergia = new PorBajaEnergia(energiaMaxima = 5)
const criteriosLopez = new CriterioCompuesto(criterios = [prefiereMascotasMedianas, mascotasConMenosDeCincoEnergia])

const simpsons = new Familia(criterioAdopcion = prefierePerros)
const garcia = new Familia(criterioAdopcion = prefiereMascotasPequenias)
const perez = new Familia(criterioAdopcion = porJuventud)
const lopez = new Familia(criterioAdopcion = criteriosLopez)

const consejoAmarillo = new ConsejoAdopcion(familias = [simpsons, garcia, perez])

// consejoAmarillo.add(lopez)

/*
respuestas conceptuales:

2a. Necesitamos agregar a los López, una familia que no tiene una sino múltiples preferencias (al día de hoy prefieren mascotas de tamaño "Mediano" 
y también aquellas con nivel de energía menor a 5, pero deben poder incorporar más criterios a futuro con facilidad).
¿Sería posible incorporarlos sin cambiar lo anteriormente desarrollado? Justificar. Si la solución no lo permite, explicar el motivo.
Si, esto se soluciona con una superclase CriterioCompuesto que contenga una coleccion de criterios, y debe ser polimorfica con los criterio
de modo tal que entienda el mensaje esAptaSegunCriterio, el cual se lo aplica a todos los criterios de su coleccion

3b. Se quiere poder representar un "Consejo Exigente". Además de preferir mascotas que cumplan con los gustos de todas las familias que lo componen, 
las mascotas elegidas deben haber sido rescatadas por un Rescatista que tenga certificación oficial.
Explicar qué conceptos del paradigma se aplicaron para resolver el examen y qué beneficios aportan a la solución.
Para resolver lo de consejo exigente, se utilizo herencia, donde el consejo exigente heredaba del consejo de adopcion, y añadia una nueva condicion 
a esApta, es decir, hacia override y le agregar una condicion mas a su super().
Respecto al examen en general, en mi solucion, para los criterios de las familias, use el patron Strategy, donde la logica del criterio de adopcion se encapsulaba
en un objeto que esta como atributo en la familia. Tome la decision de usar Strategy para que cada familia pueda cambiar de criterio dinamicamente y 
ademas, para que sea sencillo agregar nuevos criterios a futuro, simplemente basta con crear un nuevo objeto que entienda el mensaje esAptaSegunCriterio,
es decir que sea polimorfico con los demas criterios.



*/