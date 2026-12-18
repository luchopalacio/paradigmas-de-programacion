// a. El ataque de un héroe falla cuando el personaje no es enemigo.
// Falso, si bien el if analiza la condicion, la cual es que si no es un enemigo hace
// return de un mensaje lo que frena la ejecucion del metodo y no se ejecutaria el ataque, no falla
// ya que no se envia una excepcion.

// b. Los villanos y héroes no repiten lógica.
// Falso, ambos repiten la logica del ataque, si bien el heroe es el unico que tiene que validar a quien
// se ataca, ambos hacen la misma accion ( personaje.recibirDaño(self.daño() -> personaje.agregarEnemigo(self) )

// c. La solución presenta problemas de delegación de responsabilidades.
// Verdadero, en el villano el daño podria delegarse completamente en el arma, porque este depende de ella, lo cual podria considerarse
// un problema de delegacion. Por otro lado, los demas metodos delegan bien las responsabilidades y el envio de mensajes. 

// d. Los héroes son polimórficos con las habilidades, ya que ambos entienden el mensaje poder()
// Falso, Si bien existe polimorfismo en el mensaje daño(), este esta presente entre el villano y el heroe, 
// pero el mensaje poder() solo esta presente en el villano, por lo que el heroe no lo entenderia.

// e. Los objetos que modelan héroes pueden convertirse en villanos.
// Falso, tanto los heroes como villanos son clases y no pueden convertirse en otra clase, para que se puedan convertir en el otro
// habria que usar un patron State/Strategy donde la virtud de villano/heroe sea un objeto que forme un atributo en Personaje y no 
// clases que hereden de Personaje


class Personaje {
    const enemigos = #{}
    var alineamiento

    method cambiarAlineamiento(nuevoAlineamiento) { alineamiento = nuevoAlineamiento }

    method recibirDanio(cantidad) {
        /* Asumir que funciona */
    }

    method agregarEnemigo(personaje) {
        enemigos.add(personaje)
    }

    method atacar(personaje) {
        alineamiento.validarVictima(personaje, self)
        personaje.recibirDanio( self.danio() )
        personaje.agregarEnemigo(self)
    }

    method danio() = alineamiento.danioQueCausa()

    method esEnemigo(personaje) = enemigos.contains(personaje)

}


class Villano {
    var property arma

    method danioQueCausa() = arma.danioDeArma()

    method validarVictima(victima, atacante) { }
}


class Arma {
    const danioBase
    const areaDeEfecto

    method danioDeArma() = danioBase / areaDeEfecto
}


class Heroe {
    const habilidades = #{}
    const aliados = #{}

    method danioQueCausa() = aliados.size() * self.poder()

    method poder() = habilidades.sum({h => h.poder()})

    method validarVictima(victima, atacante) { 
        if( !atacante.esEnemigo(victima) )
            throw new DomainException(message = "No se puede atacar a un personaje que no sea un enemigo")
    }
}


class Habilidad {
    var property poder
}



