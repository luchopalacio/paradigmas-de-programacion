class Satelite {
    const enemigos = #{}
    var property tipoSatelite

    method recibirDanio(cantidad) {
        /* Asumir que funciona */
    }

    method agregarEnemigo(satelite) {
        enemigos.add(satelite)
    }

    method esEnemigo(satelite) = enemigos.contains(satelite)

    method interferir(satelite) {
        tipoSatelite.validarSatelite(satelite, self)
        satelite.recibirDanio( tipoSatelite.danioQueCausa() )
        satelite.agregarEnemigo(self)
    }
}

class Comunicaciones {
    var property emisor

    method danioQueCausa()  = emisor.disrupcion()

    method validarSatelite(interferido, atacante) { }
}

class EmisorDeRuido {
    const potenciaBase
    const anchoDeBanda

    method disrupcion() = potenciaBase / anchoDeBanda
}

class Defensa {
    const antenas = #{}
    const panelesSolares = #{}

    method danioQueCausa() = self.potenciaDeAntenas() * panelesSolares.size()

    method potenciaDeAntenas() = antenas.sum( { antena => antena.potencia() } )

    method validarSatelite(interferido, atacante) { 
        if( !atacante.esEnemigo(interferido) )
            throw new DomainException(message = "El satelite a interferir debe ser un enemigo")
    }
}

class Antena {
    const property potencia
}

/*
1. Verdadero o Falso y justificar
a. La interferencia de un Satélite de Defensa no maneja correctamente el caso de interferir a un satélite que no es un blanco.
Verdadero. Cuando el satélite interferido no es un blanco, el método informa el problema devolviendo un String. Nadie está obligado 
a chequear ese valor, así que el error pasa desapercibido. Además, el método devuelve algo distinto según el caso (un String o nada). 
Lo correcto es que una operación inválida falle de forma explícita, lanzando una excepción, y que el daño y el registro del enemigo no se hagan.

b. Hay lógica común entre los Satélites de Comunicaciones y los Satélites de Defensa que podría generalizarse.
Verdadero. Los dos tipos de satélite siguen el mismo flujo al interferir: reciben el daño y agregan al atacante como enemigo. Esa lógica, 
junto con la colección de enemigos, puede vivir en la superclase Satelite. Lo único que varía entre roles es la validación del blanco y 
el cálculo del daño, y eso es lo que debería quedar en cada subclase.

c. No hay problemas de delegación en la solución.
Hay un problema de delegación en fuerzaDeEmisor. El satélite le pide al emisor su potencia base y su ancho de banda, y hace él mismo 
la cuenta. Pero esa información pertenece al emisor, así que el emisor debería ser el responsable de calcular su propia disrupción, 
y el satélite solo pedírsela.

d. Para que un Satélite de Defensa se convierta en Satélite de Comunicaciones alcanza con instanciar SateliteComunicaciones, 
inicializándolo con el EmisorDeRuido que corresponda y los enemigos que tenía la instancia original de la clase SateliteDefensa.
Instanciar una nueva clase crea un objeto distinto del original. Los satélites que tenían al original como enemigo siguen apuntando 
al objeto viejo, así que se pierde la identidad, y copiar los enemigos no lo soluciona. Además, el objeto nuevo no tiene las antenas 
ni los paneles solares del anterior, por lo que no podría volver a ser de Defensa sin perderlos. Como un objeto no puede cambiar de 
clase, el cambio de rol se resuelve con composición (Strategy o State): el satélite sigue siendo el mismo objeto y solo cambia el 
rol al que delega.

*/