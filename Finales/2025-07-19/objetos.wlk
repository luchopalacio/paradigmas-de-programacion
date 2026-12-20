class Critico {
    var preferenciaPersonal

    method cambiarPreferencia(nuevaPreferencia) { preferenciaPersonal = nuevaPreferencia }

    method leGusta(restaurant) = restaurant.estaPremiado() && preferenciaPersonal.leGusta(restaurant)
}

object variedad {
    const cantidadPlatosVariado = 50

    method leGusta(restaurant) = restaurant.cantidadPlatos() > cantidadPlatosVariado
}

object light{
    method leGusta(restaurant) = restaurant.esRestauranteLight()
}

class PreferenciaMultiple {
    const preferencias = []

    method aniadirPreferencia(preferencia) { preferencias.add(preferencia) }

    method leGusta(restaurant) = preferencias.all( { preferencia => preferencia.leGusta(restaurant) } )
}

class Restaurant {
    const platos = []
    var esPremiado = false

    method premiar() { esPremiado = true }

    method estaPremiado() = esPremiado

    method cantidadPlatos() = platos.size() 

    method esRestauranteLight() = platos.all( { plato => plato.esLight() } )
}

class Plato {
    const property origen
    const property chef
    const calorias
    const property tieneGluten

    method esLight() = calorias < 300
}

/*
El enunciado esta cortado, asi que simplemente voy a mejorar el codigo propuesto
*/

