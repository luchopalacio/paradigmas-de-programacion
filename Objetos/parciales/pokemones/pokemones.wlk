object reglasPokemon {
    const property nivelMinimo = 1
    const property nivelMaximo = 50
}


object reglasEntrenador {
    const property cantidadMaximaEnEquipo = 6
}


class Pokemon {
    const apodo
    var nivelActual = 1
    var especie
    var entrenador = null

    method initialize() {   
        self.validarNivelCreacion()
    }

    method nivel() = nivelActual

    method esSalvaje() = !self.tieneEntrenador()

    method tieneEntrenador() = entrenador != null

    method puedeEvolucionar() = especie.tieneEvolucion()

    method puedeSubirNivel() = nivelActual < reglasPokemon.nivelMaximo()
    
    method nivelMenorOIgualA(cantidad) = nivelActual <= cantidad

    method nivelMayorOIgualA(cantidad) = nivelActual >= cantidad

    method capturado(capturador) { entrenador = capturador }

    method subirNivel() {
        self.validarQuePuedeSubirNivel()
        nivelActual += 1
        self.evolucionarSiCorresponde()
    }

    method recibirPiedraTrueno() {
        self.validarEvolucionPorPiedraTrueno()
        especie = especie.siguienteEvolucion()
    }

    method evolucionarSiCorresponde() {
        if (especie.debeEvolucionarPorNivel(nivelActual))
            especie = especie.siguienteEvolucion()
    }

    // validaciones 
    method validarQuePuedeSubirNivel() {
        if(!self.puedeSubirNivel()) 
            throw new DomainException(message = apodo + " ya alcanzo su maximo nivel")
    }

    method validarEvolucionPorPiedraTrueno() {
        if(!especie.debeEvolucionarPorPiedraTrueno(nivelActual))
            throw new DomainException(message = "El pokemon recibio la piedra trueno pero no pudo evolucionar")
    }

    method validarNivelCreacion() {
        if(nivelActual > reglasPokemon.nivelMaximo()) 
            throw new DomainException(message = "El nivel del pokemon esta por encima del maximo (" + reglasPokemon.nivelMaximo() + ")")
        if(nivelActual < reglasPokemon.nivelMinimo())
            throw new DomainException(message = "El nivel del pokemon esta por debajo del minimo (" + reglasPokemon.nivelMinimo() + ")")
    }
}

class Especie {
    method debeEvolucionarPorNivel(nivel) = false

    method debeEvolucionarPorPiedraTrueno(nivel) = false

    method tieneEvolucion() 
}


class EspecieSinEvolucion inherits Especie {
    override method tieneEvolucion() = false
}


class EspecieConEvolucion inherits Especie {
    const siguienteEvolucion
    const nivelRequerido

    override method tieneEvolucion() = true

    method siguienteEvolucion() = siguienteEvolucion

    method cumpleNivelRequerido(nivel) = nivel >= nivelRequerido
}

class EspecieEvolucionaPorNivel inherits EspecieConEvolucion {
    override method debeEvolucionarPorNivel(nivel) = self.cumpleNivelRequerido(nivel)
}

class EspecieEvolucionaConPiedraTrueno inherits EspecieConEvolucion {
    override method debeEvolucionarPorPiedraTrueno(nivel) = self.cumpleNivelRequerido(nivel)
}


class Pokebola {
    method puedeAtrapar(pokemon) = pokemon.esSalvaje() && self.cumpleCondicionDeCaptura(pokemon)

    method cumpleCondicionDeCaptura(pokemon)
}


class PokebolaPotenciada inherits Pokebola {
    const potencia

    override method cumpleCondicionDeCaptura(pokemon) = pokemon.nivelMenorOIgualA(self.potenciaEfectiva())

    method potenciaEfectiva() = potencia
}


class Pokeball inherits PokebolaPotenciada { }


class Superball inherits PokebolaPotenciada {
    method bonusPotencia() = 10

    override method potenciaEfectiva() = potencia + self.bonusPotencia()
}


class Ultraball inherits Pokebola {
    override method cumpleCondicionDeCaptura(pokemon) = !pokemon.puedeEvolucionar()
}


class Masterball inherits Pokebola {
    override method cumpleCondicionDeCaptura(pokemon) = true
}


class Entrenador {
    const nombre
    const equipo = []
    const pokebolas = []
    const rivalesVencidos = #{}
    var criterioMaestria = campeon          // deje este como defecto asi no hay problema en la instanciacion

    method initialize() {
        self.validarLimitesEquipo()
        self.validarPokemonesSinEntrenador()
        self.asignarEntrenadorAEquipo()
    }

    method vencioA(rival) = rivalesVencidos.contains(rival)

    method pokemonDeMayorNivel() = equipo.max({ pokemon => pokemon.nivel() })

    method tieneEquipoLleno() = equipo.size() >= reglasEntrenador.cantidadMaximaEnEquipo()

    method tieneEquipoVacio() = equipo.isEmpty()

    method fueSuperadoPor(retador) = retador.vencioA(self)

    method supero(desafio) = desafio.fueSuperadoPor(self)

    method mejorPokemonConIgualOMasNivelQue(nivel) = self.pokemonDeMayorNivel().nivelMayorOIgualA(nivel)

    method esMaestroPokemon() = criterioMaestria.esMaestroPokemon(self)

    method cambiarCriterio(nuevoCriterio) { criterioMaestria = nuevoCriterio }

    method lanzarPokebola(pokemon, pokebola) {
        self.validarTenerPokebola(pokebola)
        self.validarNoTenerEquipoLleno()
        self.ejecutarLanzamiento(pokemon, pokebola)
    }

    method ejecutarLanzamiento(pokemon, pokebola) {
        self.intentarCaptura(pokemon, pokebola)
        pokebolas.remove(pokebola)
    }

    method intentarCaptura(pokemon, pokebola) {
        if(pokebola.puedeAtrapar(pokemon)) 
            self.capturaExitosa(pokemon)
    }

    method capturaExitosa(pokemon) {
        pokemon.capturado(self)
        equipo.add(pokemon)
    }

    method desafiar(rival) {
        self.validarEquipoNoVacio()
        rival.validarEquipoNoVacio()
        self.ejecutarDesafio(rival)
    }

    method ejecutarDesafio(rival) {
        const miPokemon = self.pokemonDeMayorNivel()
        const pokemonRival = rival.pokemonDeMayorNivel()

        if(miPokemon.nivel() > pokemonRival.nivel())
            self.ganarleDesafioA(rival, miPokemon)
        else
            rival.ganarleDesafioA(self, pokemonRival)
    }

    method ganarleDesafioA(rival, pokemon) {
        rivalesVencidos.add(rival)
        if(pokemon.puedeSubirNivel()) pokemon.subirNivel()
    }

    // validaciones
    method validarEquipoNoVacio() {
        if(self.tieneEquipoVacio())
            throw new DomainException(message = "El equipo de " + nombre + " esta vacio")
    }

    method validarTenerPokebola(pokebola) {
        if(!pokebolas.contains(pokebola))
            throw new DomainException(message = "Esa pokebola no esta disponible")
    }

    method validarNoTenerEquipoLleno() {
        if(self.tieneEquipoLleno())
            throw new DomainException(message = nombre + " ya tiene el equipo lleno")
    }

    method validarLimitesEquipo() {
        if(equipo.size() > reglasEntrenador.cantidadMaximaEnEquipo())
            throw new DomainException(message = "El equipo excede el limite de pokemones permitidos (" + reglasEntrenador.cantidadMaximaEnEquipo() + ")")
    }

    method validarPokemonesSinEntrenador() {
        if(self.algunPokemonTieneEntrenador())
            throw new DomainException(message = "Alguno de los pokemones ya tiene un entrenador")
    }

    method algunPokemonTieneEntrenador() =
        equipo.any({
            pokemon => pokemon.tieneEntrenador()
        })

    method asignarEntrenadorAEquipo() {
        equipo.forEach({
            pokemon => pokemon.capturado(self)
        })
    }
}


object campeon {
    method esMaestroPokemon(entrenador) = entrenador.supero(gimnasioMesetaAnil)
}


object veterano {
    method esMaestroPokemon(entrenador) = !entrenador.tieneEquipoVacio() && entrenador.mejorPokemonConIgualOMasNivelQue(40)
}


object completo {
    method esMaestroPokemon(entrenador) = entrenador.tieneEquipoLleno()
}


class Gimnasio {
    const desafios = []

    method fueSuperadoPor(retador) =
        desafios.all({
            desafio => desafio.fueSuperadoPor(retador)
        })
}

// Especies
const charizard = new EspecieSinEvolucion()
const charmeleon = new EspecieEvolucionaPorNivel(nivelRequerido = 36, siguienteEvolucion = charizard)
const charmander = new EspecieEvolucionaPorNivel(nivelRequerido = 16, siguienteEvolucion = charmeleon)
const goldeen = new EspecieSinEvolucion()
const starmie = new EspecieSinEvolucion()
const blastoise = new EspecieSinEvolucion()
const raichu = new EspecieSinEvolucion()
const pikachu = new EspecieEvolucionaConPiedraTrueno(nivelRequerido = 20, siguienteEvolucion = raichu)
const messi = new Pokemon(apodo = "pulga", nivelActual = 5, especie = charmander)

// Pokebolas
const pokeballComun = new Pokeball(potencia = 15)
const superballComun = new Superball(potencia = 15)
const ultraballComun = new Ultraball()
const masterballComun = new Masterball()

// Pokemones
const goldie = new Pokemon(apodo = "goldie", nivelActual = 15, especie = goldeen)
const star = new Pokemon(apodo = "star", nivelActual = 18, especie = starmie)
const blasty = new Pokemon(apodo = "blasty", nivelActual = 40, especie = blastoise)
const pika = new Pokemon(apodo = "pikapika", especie = pikachu)

// Entrenadores 
const ash = new Entrenador(
    nombre = "ash",
    equipo = [messi],
    pokebolas = [pokeballComun, superballComun, ultraballComun, masterballComun]
)
const nadadora = new Entrenador(nombre = "fiore", equipo = [goldie])
const liderMisty = new Entrenador(nombre = "misty", equipo = [star])
const gary = new Entrenador(nombre = "gary", equipo = [blasty])

// Gimnasios
const gimnasioCiudadCeleste = new Gimnasio(desafios = [nadadora, liderMisty])
const gimnasioMesetaAnil = new Gimnasio(desafios = [gimnasioCiudadCeleste, gary])

// Para entrenarlo, le voy a subir el nivel al pokemon lo suficiente para que supere los pokemons de los otros
// 20.times( { messi.subirNivel() } )           -> le sube el nivel a messi 20 veces, queda en nivel 25
// ash.supero(gimnasioCiudadCeleste)            -> false      
// ash.desafiar(nadadora)                       -> gana messi, sube a nivel 26
// ash.desafiar(liderMisty)                     -> gana messi, sube a nivel 27
// ash.supero(gimnasioCiudadCeleste)            -> true

// ash.desafiar(gary)                           -> blasty nivel 40 > messi nivel 27 -> gana blasty -> nivel blasty 41
// ash.supero(gary)                             -> false                    
// ash.supero(gimnasioMesetaAnil)               -> false
// 20.times( { messi.subirNivel() } )           -> le sube el nivel a messi 20 veces, queda en nivel 47
// ash.desafiar(gary)                           -> blasty nivel 41 < messi nivel 47 -> gana messi -> nivel messi 48
// ash.supero(gary)                             -> true
// ash.supero(gimnasioMesetaAnil)               -> true