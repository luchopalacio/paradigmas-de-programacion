/*
Primer error: puedeEstrenar le envía energia() a cada actor y aporteMinimo() a la obra.
En Wollok los atributos son privados y un objeto solo puede interactuar con otro mediante mensajes. 
Como esos metodos no están definidos, los receptores no entienden los mensajes y el programa falla.
Para solucionar esto hay que exponer unicamente la lectura que se necesita. Agregar setters indiscriminadamente romperia el encapsulamiento, 
al permitir que cualquiera altere el estado interno sin control.

Segundo error: El atributo tipo de Actor.
Un string no tiene el comportamiento propio de cada tipo, asi que no se le puede delegar el calculo del aporte. Se desaprovecha el polimorfismo, 
es decir, la posibilidad de que un objeto trate indistintamente a otros que entienden el mismo mensaje, dejando que cada uno responda a su manera.
Para solucionar esto hay que modelar cada tipo como un objeto que entienda el mismo mensaje y que el actor delegue en el (Strategy). 
Se prefiere composicion a herencia si el tipo puede cambiar, ya que un objeto no puede cambiar de clase en tiempo de ejecucion.

Tercer error: Condicionales por tipo en aporteArtistico
Se decide con un if algo que deberia resolverse por despacho dinamico de mensajes. Actor queda acoplado a todos los tipos existentes y agregar uno 
obliga a modificarlo (viola el principio abierto/cerrado). Ademas, un tipo nuevo o mal escrito cae en el return 120 y se comporta 
silenciosamente como estrella dramatica.
Solucion: Cada tipo implementa su propio calculo. 

Cuarto error: Falta de delegacion y baja cohesion en puedeEstrenar
El mismo metodo suma aportes, cuenta actores estables y evalua la condicion de estreno. Tiene varias responsabilidades y varios motivos para cambiar, 
y esos calculos no pueden reutilizarse ni probarse por separado.
Solucion: Extraer cada subtarea a un metodo con nombre propio y que puedeEstrenar solo las combine.

Quinto error: Responsabilidad mal asignada en actor.energia() >= 50 dentro de Compania.
Ser estable se determina con informacion del actor, pero lo decide la compañia. Esto aumenta el acoplamiento, porque la compañia depende de como se define la estabilidad. 
El actor es quien deberia responder si es estable.

Sexto error: Baja declaratividad y expresividad en el forEach con aporteTotal y estables.
Se describe como recorrer e ir acumulando en variables mutables, cuando lo que importa es que se quiere obtener una suma y una cantidad. Se introduce estado innecesario 
y la intencion queda oculta.
Habria q usar las operaciones de colecciones que ya expresan esa intencion (sum y count)

*/

// Aclaracion: entiendo que el tipo de artista puede variar, no es aclarado por la consigna asi que lo asumo asi, por lo que uso Strategy
// En caso de que un actor siempre sea de un mismo tipo se usaria herencia

class Actor {
    var tipo
    var energia      // 0 a 100
    var experiencia  // en años

    method energia() = energia

    method experiencia() = experiencia

    method cambiarTipo(nuevoTipo) { tipo = nuevoTipo }

    method aporteArtistico() = tipo.aporteSegunTipo(self)

    method esEstable() = energia >= 50

    method bajarEnergia(cantidad) { energia = (energia - cantidad).max(0) }

    method ganarExperiencia() { experiencia += 1 }

    method actuarEn(obra) {
        self.bajarEnergia( tipo.energiaQueBaja(obra) )
        self.ganarExperiencia()
    }
}


class TipoActor {
    method aporteSegunTipo(actor)

    method energiaQueBaja(obra) = obra.dificultad() / 5
}

object metodo inherits TipoActor {
    override method aporteSegunTipo(actor) = actor.experiencia() * actor.energia() / 10
}


object improvisacion inherits TipoActor {
    override method aporteSegunTipo(actor) = if (actor.energia() <= 25 ) 50 else 25
}


object estrellaDramatica inherits TipoActor {    
    override method aporteSegunTipo(actor) = 120

    override method energiaQueBaja(obra) = super(obra) * 2
}


class ObraTeatral {
    const property dificultad    
    const property aporteMinimo
}


class Compania {
    const elenco = []
    const property director      

    method aporteTotal () = elenco.sum( { actor => actor.aporteArtistico() } )

    method estables() = elenco.count( { actor => actor.esEstable() } )

    method puedeEstrenar(obra) = self.aporteTotal() >= obra.aporteMinimo() || self.estables() >= 3

    method estrenar(obra) {
        self.validarObra(obra)
        self.elencoParticipaEn(obra)
    }
    
    method elencoParticipaEn(obra) { elenco.forEach( { actor => actor.actuarEn(obra) } ) }

    method validarObra(obra) {
        if ( !self.puedeEstrenar(obra) )
            throw new DomainException(message = "La obra no puede estrenarse")
    }   
}