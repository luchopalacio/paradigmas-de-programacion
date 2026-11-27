class Articulo {
    const property fechaPublicacion
    const autor
    const importancia
    const titulo
    const desarrollo
    const buenaImportancia = 8
    const muchasPalabras = 100

    method autor() = autor

    method esCopada() = self.esImportante() && self.esReciente() && self.criterioParticular()

    method esImportante() = importancia >= buenaImportancia

    method esReciente() = (new Date() - fechaPublicacion) < 3

    method tituloContienePalabra(palabra) = titulo.contains(palabra)

    method criterioParticular()

    method cumpleCondicionSensacionalista() = true

    method esChivo() = false

    method desarrolloCorto() = 
        desarrollo.words() < muchasPalabras

    method estaBienEscrito() = self.tituloLargo() && self.tieneDesarrollo()

    method tituloLargo() = titulo.words().size() >= 2

    method tieneDesarrollo() = !desarrollo.isEmpty()

    method tituloEmpiezaCon(letra) = titulo.startsWith(letra)

    method esDeLaUltimaSemana() = (new Date() - fechaPublicacion) <= 7

}   

class ArticuloComun inherits Articulo {
    const links = []

    override method criterioParticular() = links.size() >= 2
    
}


class Chivo inherits Articulo {
    const plataDePublicidad 
    const muchaPlata = 2000000

    override method criterioParticular() = plataDePublicidad > muchaPlata

    override method esChivo() = true

}


class Reportaje inherits Articulo {
    const entrevistado

    override method criterioParticular() = self.cantidadDeLetras().odd()

    method cantidadDeLetras() = entrevistado.length()

    override method cumpleCondicionSensacionalista() = entrevistado == "Dibu Martínez"

}


class Cobertura inherits Articulo {
    const articulos = []

    override method criterioParticular() = articulos.all({
        noticia => noticia.esCopada()
    })
}


class Periodista {
    const articulosPublicados = []
    const fechaIngreso
    const maximoNoPreferidasPorDia = 2
    var property  preferencia

    method quierePublicar(articulo) = preferencia.leGusta(articulo)

    method publicar(articulo) {
        self.validarArticulo(articulo)
        self.validarPublicacionesNoPreferidasPorDia(articulo)
        articulosPublicados.add(articulo)
    }

    method validarArticulo(articulo) {
        if (!articulo.estaBienEscrito()) 
            throw new DomainException(message = "El articulo debe estar bien escrito para ser publicado")
    }

    method validarPublicacionesNoPreferidasPorDia(articulo){
        if(!self.quierePublicar(articulo) && self.alcanzoMaximoDeNoPreferidas(articulo))
            throw new DomainException(message = "Ya publico en el dia el maximo de articulos que no prefiere")    
    }

    method alcanzoMaximoDeNoPreferidas(articulo) =
        self.noPreferidasPublicadasElMismoDiaQue(articulo) >= maximoNoPreferidasPorDia

    method noPreferidasPublicadasElMismoDiaQue(articulo) =
        articulosPublicados.count({
            publicado => publicado.fechaPublicacion() == articulo.fechaPublicacion() 
            && !self.quierePublicar(publicado)
        }) 

    method esPeriodistaReciente() {
        const fechaHoy = new Date()
        return fechaHoy <= fechaIngreso.plusYears(1)
    } 

    method publicoEnLaUltimaSemana() = articulosPublicados.any({
        articulo => articulo.esDeLaUltimaSemana()
    })

}

object pretencioso {
    method leGusta(articulo) = articulo.esCopada()
}

object sensacionalista {
    const palabrasClave = ["espectacular", "increíble", "grandioso"]

    method leGusta(articulo) =
        palabrasClave.any({
            palabra => articulo.tituloContienePalabra(palabra)
        }) 
        && articulo.cumpleCondicionSensacionalista()

}

object vago {
    method leGusta(articulo) = 
        articulo.esChivo() || articulo.desarrolloCorto()
}

object joseDeZer {
    method leGusta(articulo) = articulo.tituloEmpiezaCon("T")
}

object multimedio {
    const periodistas = []

    method contratar(periodista) {
        periodistas.add(periodista)
    }

    method periodistasEntusiastas() = 
        periodistas.filter({
            periodista => periodista.esPeriodistaReciente() 
            && periodista.publicoEnLaUltimaSemana()
        })

}