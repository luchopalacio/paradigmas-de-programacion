class Barrica {
    var intensidad = 100
    var estaEquilibrada = false
    var notaDeCata = "roble"

    method equilibrar() {
        estaEquilibrada = true
    }

    method aumentarIntensidad(incremento) {
        intensidad += incremento
    }

    method agregarNota(agregado) {
        notaDeCata = agregado + notaDeCata
    }
}

class ProcesoQueEquilibraEIntensifica {
    method aplicarProceso(barrica) { 
        barrica.equilibrar()
        barrica.aumentarIntensidad( self.incremento() ) 
    }    

    method incremento()
}

object oxigenacionSuave inherits ProcesoQueEquilibraEIntensifica {
    override method incremento() = 10
}

class TrasiegoConSulfitos inherits ProcesoQueEquilibraEIntensifica {
    const dosis

    override method incremento() = -dosis
}

class LacresColores {
    const color

    method aplicarProceso(barrica) { barrica.agregarNota(color) }
} 

class Bodega {
    const barricas = #{}
    const procesos = []

    method aplicarProcesos() { procesos.forEach( { proceso => self.aplicarProcesoABarricas(proceso) } ) }

    method aplicarProcesoABarricas(proceso) { barricas.forEach( { barrica => proceso.aplicarProceso(barrica) } ) }
}

const barricasBodegon = [new Barrica(), new Barrica(), new Barrica()]

const elBodegon = new Bodega(barricas = barricasBodegon, procesos = [ oxigenacionSuave, new LacresColores(color = "rojo"), new TrasiegoConSulfitos(dosis = 5)] )

// Al aplicar todos los procesos, los objetos modifican su estado de forma acumulada, por lo que cada barrica quedaria:
// var intensidad = 105
// var estaEquilibrada = true
// var notaDeCata = "rojoroble" (nota: queda sin separacion por como fue definido en el enunciado)

// Existe polimorfismo en los procesos, ya que todos deben entender el mensaje "aplicarProceso". Lo utiliza la bodega al aplicar los procesos a todas las barricas. 
// Tambien, en base a mi solucion, existe polimorfismo en los procesos de oxigenacionSuave y TrasiegoConSulfitos ya que ambos deben entender el incremento. 
// Para incorporar un nuevo proceso, basta con que entienda el mensaje aplicarProceso(barrica), asi no se rompe el polimorfismo.

// Si, ya que la lista de barricas contiene las referencias a los dichos objetos, entonces al aplicarle un proceso, el objeto como tal modifica su estado de forma 
// permanente, en este caso, los tres atributos de Barrica. En funcional no se modifica el estado, si no mas bien que se retorna una "copia" de la barrica 
// modificada, pero la barrica original queda igual