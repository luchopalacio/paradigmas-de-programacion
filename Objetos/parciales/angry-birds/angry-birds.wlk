class Pajaro {
    var ira = 1

    method enojarse() {
        ira *= 2
    }

    method fuerza() = ira * 2

    method esFuerte() = self.fuerza() > 50

    method disminuirIra(cantidad) {
        ira = (ira - cantidad).max(0)
    }

    method puedeDerribar(obstaculo) = self.fuerza() > obstaculo.calcularResistencia()

}

class PajaroRencoroso inherits Pajaro {
    var vecesQueSeEnojo = 0

    override method enojarse() {
        super()
        vecesQueSeEnojo += 1
    }

    override method fuerza() =
        ira * vecesQueSeEnojo * self.multiplicadorDeRencor()

    method multiplicadorDeRencor() 
}

object red inherits PajaroRencoroso {
    override method multiplicadorDeRencor() = 10
}

object bomb inherits Pajaro {
    var topeDeFuerza = 9000

    method cambiarTopeDeFuerza(cantidad) {
        topeDeFuerza = cantidad
    }

    override method fuerza() = super().min(topeDeFuerza)
}

object chuck inherits Pajaro {
    var velocidad = 1
    const fuerzaBase = 150
    const umbralVelocidad = 80
    const puntoPorVelocidad = 5

    override method enojarse() {
        super()
        velocidad *= 2
    }

    override method fuerza() =
        fuerzaBase + self.bonusPorVelocidad()

    method bonusPorVelocidad() =
        if (velocidad <= umbralVelocidad) 0
        else puntoPorVelocidad * (velocidad - umbralVelocidad)

    override method disminuirIra(cantidad) {}

}

object terence inherits PajaroRencoroso {
    var multiplicador = 1

    method cambiarMultiplicador(cantidad) {
        multiplicador = cantidad
    }

    override method multiplicadorDeRencor() = multiplicador
}

object matilda inherits Pajaro {
    const huevos = []

    override method enojarse() {
        super()
        huevos.add(new Huevo(peso = 2))
    }

    override method fuerza() = super() + self.fuerzaDeTodosLosHuevos()

    method fuerzaDeTodosLosHuevos() =
        huevos.sum({
            huevo => huevo.peso()
        })

}

class Huevo {
    const peso

    method peso() = peso
}

object islaPajaro {
    const pajaros = [red, bomb, chuck, terence, matilda]

    method sumarPajaro(pajaro) {
        pajaros.add(pajaro)
    }

    method pajarosFuertes() =
        pajaros.filter({
            pajaro => pajaro.esFuerte()
        })

    method fuerza() =
        self.pajarosFuertes().sum({
            pajaro => pajaro.fuerza()
        })

    method enojarATodos() {
        pajaros.forEach({
            pajaro => pajaro.enojarse()
        })
    }

    method tranquilizarATodos(cantidad) {
        pajaros.forEach({
            pajaro => pajaro.disminuirIra(cantidad)
        })
    }

    method aplicarEvento(evento) {
        evento.aplicar(self)
    }

    method atacarIsla(isla) {
        pajaros.forEach({
            pajaro => isla.recibeImpacto(pajaro)
        })
    }

}

class Evento {
    method aplicar(isla)
}

class Invasion inherits Evento {
    const cantidadCerditos

    override method aplicar(isla) {
        const vecesAEnojarse = cantidadCerditos.div(100)

        vecesAEnojarse.times({
            isla.enojarATodos()
        })
    }
}

object manejoDeIra inherits Evento {
    const cantidadDeIraAReducir = 5

    override method aplicar(isla) {
        isla.tranquilizarATodos(cantidadDeIraAReducir)
    }
}

class FiestaSorpresa inherits Evento {
    const homenajeados = #{}

    method añadirHomenajeado(homenajeado) {
        homenajeados.add(homenajeado)
    }

    override method aplicar(isla) {
        self.validarHomenajeados()

        homenajeados.forEach({
            homenajeado => homenajeado.enojarse()
        })
    }

    method validarHomenajeados() {
        if (homenajeados.isEmpty())
            throw new DomainException(message = "No hay homenajeados")
    }
}

class SerieDeEventos inherits Evento {
    const eventos = []

    method agregarEvento(evento) {
        eventos.add(evento)
    }

    override method aplicar(isla) {
        eventos.forEach({
            evento => evento.aplicar(isla)   
        })
    }
}

object islaCerdito {
    const obstaculos = []

    method añadirObstaculo(obstaculo) {
        obstaculos.add(obstaculo)
    }

    method quedaronObstaculos() = !obstaculos.isEmpty()

    method derribar(obstaculo) {
        obstaculos.remove(obstaculo)
    }

    method primerObstaculo() = obstaculos.head()

    method recibeImpacto(pajaro) {
        if(self.quedaronObstaculos() && pajaro.puedeDerribar(self.primerObstaculo()))
            self.derribar(self.primerObstaculo())
    }

    method recuperaronLosHuevos() = !self.quedaronObstaculos()

}

class Obstaculo {
    method calcularResistencia()
}

class Pared inherits Obstaculo {
    const anchoPared

    override method calcularResistencia() = self.multiplicadorPared() * anchoPared

    method multiplicadorPared()
}

class ParedDeVidrio inherits Pared {
    override method multiplicadorPared() = 10
}

class ParedDeMadera inherits Pared {
    override method multiplicadorPared() = 25
}

class ParedDePiedra inherits Pared {
    override method multiplicadorPared() = 50
}

class CerditoObrero inherits Obstaculo {
    override method calcularResistencia() = 50
}

class CerditoArmado inherits Obstaculo {
    const protecciones = []
    const valorPorResistencia = 10

    override method calcularResistencia() =
        protecciones.sum({
            proteccion => valorPorResistencia * proteccion.resistencia()
        })
}

class Proteccion {
    const resistencia

    method resistencia() = resistencia
}


