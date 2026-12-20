class Postulante {
    const property nombre
    const lenguajes = [] 
    const property estrellasGithub
    const property horasDisponibles

    method manejaElLenguaje(lenguaje) = lenguajes.contains(lenguaje)
}

class Miembro {
  const property nombre
  var property criterioAceptacion

  method acepta(postulante) = criterioAceptacion.cumpleCriterio(postulante)
}

class Criterio {
  method cumpleCriterio(postulante)
}

class PorLenguaje inherits Criterio {
  const lenguajePreferido

  override method cumpleCriterio(postulante) = postulante.manejaElLenguaje(lenguajePreferido)
}

class PorEstrellasGithub inherits Criterio {
  const estrellasGithubAceptacion

  override method cumpleCriterio(postulante) = postulante.estrellasGithub() > estrellasGithubAceptacion 
}

class PorDisponibilidadHoraria inherits Criterio {
  const horasSemanalesAceptables

  override method cumpleCriterio(postulante) = postulante.horasDisponibles() >= horasSemanalesAceptables 
}

const natalia = new Miembro(nombre = "natalia", criterioAceptacion = new PorLenguaje(lenguajePreferido = "Smalltalk"))
const alejandro = new Miembro(nombre = "alejandro", criterioAceptacion = new PorEstrellasGithub(estrellasGithubAceptacion = 20))
const santiago = new Miembro(nombre = "santiago", criterioAceptacion = new PorDisponibilidadHoraria(horasSemanalesAceptables = 15))

class Comision {
  const miembros = []

  method aniadirMiembro(miembro) { miembros.add(miembro) }

  method acepta(postulante) = miembros.all( { miembro => miembro.acepta(postulante) } )
}

const comisionActual = new Comision(miembros = [natalia, alejandro, santiago])

class Club {
  const property postulantes = #{}

  method postulantesAceptadosPor(comision) = postulantes.filter( { postulante => comision.acepta(postulante) } )
}

/*
A. En caso de tener que contemplar nuevos miembros para la comisión, la solución es fácil de mantener, porque sólo hay que agregar otro if.
FALSO. En el código original, por cada miembro nuevo hay que modificar Club, que queda
acoplado a los nombres y preferencias de cada uno. Además es propenso a errores: si se
suma un miembro a la comisión y se olvida su if, cae en el "else false" y se rechazan
todos los postulantes, sin ningún error que avise.
En mi solución, un miembro nuevo con un tipo de criterio existente es solo una nueva
instancia de Miembro configurada con ese criterio. Si trae un tipo de criterio nuevo,
se agrega una clase que entienda cumpleCriterio(postulante). En ninguno de los dos
casos se modifica Club ni Comision.

B. Alcanza con que la comisión sea una lista de miembros, porque no tiene responsabilidades.
FALSO. La comisión tiene la responsabilidad de combinar las opiniones de sus miembros
para decidir si acepta a un postulante. Por eso la modelé como la clase Comision, que
conoce a sus miembros e implementa acepta(postulante). Club le delega la decisión sin
saber cómo se toma: si mañana se aprobara por mayoría, ese cambio se haría en Comision
sin tocar Club.

C. La solución podría ser más declarativa.
VERDADERO. El código original indica cómo construir el resultado: crea un conjunto
vacío, recorre los postulantes y agrega uno por uno los que cumplen. En mi solución
uso filter, que expresa qué postulantes quiero obtener y abstrae el recorrido y la
construcción de la colección.

D. Faltan buenas abstracciones para representar las ideas de dominio.
VERDADERO. En el original, las preferencias están dispersas en condicionales de Club
que preguntan por el nombre del miembro. En mi solución separé tres conceptos:
- Comision, que sabe cómo se combinan las opiniones de sus miembros.
- Miembro, que conoce su criterio y le delega la evaluación.
- Criterio, que sabe cómo evaluar a un postulante. Cada clase de criterio implementa
  cumpleCriterio(postulante) y se configura con su propio parámetro.
Se usa composición (patrón Strategy) en lugar de una subclase por miembro. Esto permite
reutilizar un criterio con distintos valores (20 o 50 estrellas) y que un miembro
cambie de criterio en tiempo de ejecución sin dejar de ser el mismo objeto.
*/