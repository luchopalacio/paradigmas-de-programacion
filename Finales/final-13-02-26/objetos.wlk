// a. En ambas soluciones hay buen uso de polimorfismo: 
// FALSO, en la primer solucion estamos encadenando varios if, lo que suele ser una señal de falta de polimorfismo, que justamente ocurre, 
// ya que dependo del valor de un atributo del post al cual estoy comparando dentro de la condicion del if. Este problema esta corregido 
// en la solucion B, ya que cada tipo de post es un objeto en si mismo y existe polimorfismo en  el metodo "puedeVerlo" ya que es un 
// mensaje que entienden todos los posts.

// b. En ambas soluciones hay problemas de delegación y responsabilidades: 
// VERDADERO, en ambos casos se esta concatenando mensajes en puedeVerlo, lo que suele ser un smell de mala delegacion, 
// por ejemplo en: autor.amigos().contains(alguien) tendria que haber  un mensaje que Persona entienda que sea por ejemplo:
// autor.esAmigoDe(alguien) y delegamos la responsabilidad en autor (Persona) de responder eso. Asi como ese ejemplo 
// hay otro: grupo.miembros().contains(alguien).

// c. En ambas soluciones se pueden agregar nuevos tipos de post (como los anuncios) sin modificar código existente:
// FALSO, solo en la solucion B, ya que la logica del tipo de post esta dentro del tipo de post y no dentro de un if,
// lo que me permite, gracias al polimorfismo, agregar nuevos tipos de post.

// d. En ambas soluciones se puede cambiar el tipo de publicación de un post existente.
// FALSO, ya que para eso lo mas conveniente seria hacer uso de un patron Strategy que nos permita cambiar el tipo de post.
// En ese caso cada tipo de post seria un objeto o clase y el Post tendria como atributo variable el tipo en cuestion.
// Aunque en la A haya un tipoPublicacion como var, no hay un setter que lo permita cambiar, y el objetivo de ese atributo
// era usarlo como comparacion en ifs (mala practica). Y en la solucion B, cada tipo de post es una clase en si mismo, lo
// que me impide dinamismo de cambiar a otro tipo

class Persona {
    const property amigos = []
    const property posts = []

    method postsDelMuro() = self.postsDeAmigos().filter( { post => post.puedeVerlo(self) } )
    
    method postsDeAmigos() = amigos.flatMap( { amigo => amigo.posts() } )

    method esAmigoDe(alguien) = amigos.contains(alguien)

    method cantidadAmigos() = amigos.size()
    
}

class Grupo {
    const property miembros = []
    var property esPublico = false

    method esMiembro(alguien) = miembros.contains(alguien)
}

class Post {
    var tipo 
    const autor

    method cambiarTipo(nuevoTipo) { tipo = nuevoTipo }

    method puedeVerlo(alguien) = tipo.puedeVerPost(alguien, autor)
        
}

object publico {
    method puedeVerPost(alguien, autor) = true
}

class Grupal {
    const grupo

    method puedeVerPost(alguien, autor) = grupo.esPublico() || grupo.esMiembro(alguien)
}

class Amigos {
    method puedeVerPost(alguien, autor) = autor.esAmigoDe(alguien) 
}

class Anuncio inherits Amigos{
    const valorPagado

    override method puedeVerPost(alguien, autor) = super(alguien, autor) && self.pagoLoNecesario(autor)

    method pagoLoNecesario(autor) = valorPagado >= autor.cantidadAmigos()
}