class Cocinero {
    const preparaciones = []
    var nivel = principiante
    
    method experienciaRecetas(comidas) = comidas.sum( { comida => comida.experienciaQueOtorga() } )

    method experiencia() = self.experienciaRecetas(preparaciones)

    method puedePreparar(receta) = nivel.puedePreparar(receta, self)

    method preparacionesSimilaresA(receta) = preparaciones.filter( { comida => comida.esSimilarA(receta) } )

    method tienePreparacionesSimilares(receta) = !self.preparacionesSimilaresA(receta).isEmpty()

    method superaNivelAprendizaje() = nivel.subeNivel(self)

    method cantidadPreparacionesSimilaresA(receta) = self.preparacionesSimilaresA(receta).size()

    method preparoMasComidasDificilesQue(cantidad) = preparaciones.count( { comida => comida.esDificil() } ) > cantidad

    method perfecciono(receta) = self.experienciaRecetas( self.preparacionesSimilaresA(receta) ) >= receta.experienciaQueAporta() * 3

    method recetasQuePuedePrepararDe(recetario) = recetario.filter( { receta => self.puedePreparar(receta)} )

    method recetaQueMasAportaDe(recetario) = recetario.max( { receta => receta.experienciaQueAporta() } ) 

    method tieneRecetasQuePuedaPrepararDe(recetario) = !self.recetasQuePuedePrepararDe(recetario).isEmpty()

    method entrenar(recetario) { 
        if( self.tieneRecetasQuePuedaPrepararDe(recetario) )
            self.prepararComida( self.recetaQueMasAportaDe( self.recetasQuePuedePrepararDe(recetario) ) )
    }

    method prepararComida(receta) {
        self.validarReceta(receta)
        const calidadComida = nivel.preparacion(receta, self)
        preparaciones.add( new Comida( recetaUtilizada = receta, calidad = calidadComida ) ) 
        self.subirNivelSiCorresponde()
    }

    method subirNivelSiCorresponde() {
        if( self.superaNivelAprendizaje() )
            nivel = nivel.siguienteNivel()
    }

    method validarReceta(receta) {
        if( !self.puedePreparar(receta) )
            throw new DomainException(message = "El cocinero no puede preparar esa receta")
    }
}


class Nivel {
    method puedePreparar(receta, cocinero) = !receta.esDificil()

    method subeNivel(cocinero)

    method preparacion(receta, cocinero)
}


object principiante inherits Nivel { 
    override method subeNivel(cocinero) = cocinero.experiencia() > 100    

    method siguienteNivel() = experimentado

    override method preparacion(receta, cocinero) = if( receta.tieneMenosIngredientesQue(4) ) normal else pobre 
}


class NivelAlto inherits Nivel {
    override method preparacion(receta, cocinero) = 
        if ( cocinero.perfecciono(receta) ) new Superior( plusExperiencia = cocinero.cantidadPreparacionesSimilaresA(receta) / 10 ) 
        else normal
}

object experimentado inherits NivelAlto {
    override method subeNivel(cocinero) = cocinero.preparoMasComidasDificilesQue(5)

    override method puedePreparar(receta, cocinero) = super(receta, cocinero) || cocinero.tienePreparacionesSimilares(receta)  

    method siguienteNivel() = chef
}


object chef inherits NivelAlto {
    override method subeNivel(cocinero) = false

    override method puedePreparar(receta, cocinero) = true
}


class Receta { 
    const property dificultad
    const property ingredientes = []

    method tieneMenosIngredientesQue(cantidad) = ingredientes.size() < cantidad

    method esDificil() = dificultad > 5 || ingredientes.size() > 10

    method esSimilarA(receta) = self.tieneLosMismosIngredientes(receta) || self.tieneDificultadParecida(receta)

    method tieneLosMismosIngredientes(receta) = ingredientes.asSet() == receta.ingredientes().asSet()

    method tieneDificultadParecida(receta) = ( dificultad - receta.dificultad() ).abs() <= 1

    method experienciaQueAporta() = ingredientes.size() * dificultad

}


class RecetaGourmet inherits Receta {
    override  method experienciaQueAporta() = super() * 2

    override method esDificil() = true
}


class Comida {
    const calidad = normal
    const recetaUtilizada

    method experienciaQueOtorga() = calidad.experienciaDeComida(recetaUtilizada)

    method esSimilarA(receta) = recetaUtilizada.esSimilarA(receta)

    method esDificil() = recetaUtilizada.esDificil()
}


class Calidad { 
    method experienciaDeComida(receta) = receta.experienciaQueAporta()
}


object normal inherits Calidad { }


object pobre inherits Calidad {
    var experienciaMaxima = 15

    method cambiarExperienciaMaxima(nuevaExperiencia) { experienciaMaxima = nuevaExperiencia }

    override method experienciaDeComida(receta) = super(receta).min(experienciaMaxima)
}


class Superior inherits Calidad {
    const plusExperiencia

    override method experienciaDeComida(receta) = super(receta) + plusExperiencia
}


class Academia {
    const estudiantes = []
    const recetario = []

    method entrenarEstudiantes() { estudiantes.forEach( { estudiante => estudiante.entrenar(recetario) } ) }
}