/*
a- FALSO: en Wollok podemos tener una coleccion de objetos de distintas clases y enviarles mensajes siempre que entiendan esos mensajes. 
Es decir, podemos aprovechar el polimorfismo sin necesidad de que compartan una superclase.
La clase Vehiculo seria conveniente para establecer un contrato comun, por ejemplo, declarando tarifa() como metodo abstracto, pero no es necesaria.
Lo importante: que dos objetos compartan comportamiento no implica necesariamente que deban compartir una superclase.

b- Verdadero, map devuelve una copia de una coleccion modificada en base a un criterio, en este caso seria mas optimo un forEach

c- Falso, El problema es que estamos utilizando la herencia para representar dos caracteristicas diferentes:
- El tipo de vehiculo: Auto o Camion.
- El medio de pago: Pass, Sube o Efectivo.
Esto genera seis subclases y provoca duplicacion de logica.
Por ejemplo, AutoConPass y CamionConPass tendrian que implementar el mismo comportamiento para descontar un peaje disponible.
Lo mismo sucederia con Sube y Efectivo.
La solución mas adecuada seria utilizar composicion y polimorfismo, separando el medio de pago del vehiculo.

d- Verdadero, El problema es que estamos representando el medio de pago mediante herencia.
Un objeto de la clase AutoConSube no puede convertirse dinamicamente en un objeto de la clase AutoConPass.
Los objetos no pueden cambiar su clase durante la ejecucion.
Una alternativa sería utilizar el patron State o Strategy, donde el vehiculo tenga un atributo que represente su medio de pago.

e- Verdadero, ya que en cobrarleA(vehiculo) primero se aumenta el saldo a la autopista y luego se ejecuta el metodo pagarPeaje, lo que 
modifica el estado antes de frenar la ejecucion. Una posible solucion seria validar primero que el vehiculo pueda pagar y luego efectuar 
ambas modificaciones, contemplando tambien que sucede si alguna de ellas falla.
*/

class Autopista {
    const vehiculos = []
    var saldo
    const morosos = #{}

    method cobrarPeaje() {
        vehiculos.forEach({ vehiculo =>
            try {
                self.cobrarleA(vehiculo)
            } catch error : DomainException {
                morosos.add(vehiculo)
            }
        })
    }
 
    method cobrarleA(vehiculo) {
        vehiculo.pagarPeaje()
        self.aumentarSaldo( vehiculo.tarifa() )
    }

    method aumentarSaldo(cantidad) { saldo += cantidad }
}

class Vehiculo {
    var property medioDePago

    method tarifa() 

    method pagarPeaje() { 
        self.validarQuePuedePagar()
        medioDePago.afectar( self.tarifa() ) 
    }

    method puedePagar() = medioDePago.puedePagar( self.tarifa() )

    method validarQuePuedePagar() {
        if( !self.puedePagar() )
            throw new DomainException()
    }
}

class Auto inherits Vehiculo {
    const tarifa = 10

    override method tarifa() = tarifa
}

class Camion inherits Vehiculo {
    const cantEjes
    const tarifaPorEje = 20
  
    override method tarifa() = tarifaPorEje * cantEjes
}

class Sube {
    var saldo

    method puedePagar(tarifa) = saldo >= self.tarifaSube(tarifa)

    method afectar(tarifa) { saldo -= self.tarifaSube(tarifa) }

    method tarifaSube(tarifa) = tarifa * 1.1
}
 
class Efectivo {
    var efectivoDisponible

    method puedePagar(tarifa) = efectivoDisponible >= tarifa

    method afectar(tarifa) { efectivoDisponible -= tarifa }
} 

class Pass {
    var peajesDisponibles

    method puedePagar(tarifa) = peajesDisponibles > 0

    method afectar(tarifa) { peajesDisponibles -= 1 }
}

/*
En la solución inicial habria que agregar Moto y además MotoConPass, MotoConSube y MotoConEfectivo, volviendo a repetir la logica de 
cada medio de pago. En la propia alcanza con agregar Moto heredando de Vehiculo e implementar su tarifa().
En ninguna hay que modificar Autopista, gracias al polimorfismo: le envia los mismos mensajes a cualquier vehiculo sin importarle su tipo. 
En la propia ademas se reutilizan los medios de pago existentes, gracias a la composicion (con Strategy), y la logica comun de los vehiculos, 
gracias a la herencia.
La diferencia de fondo es que la solucion inicial mezcla en una misma jerarquia dos dimensiones que varian de forma independiente (tipo de 
vehículo y medio de pago), por lo que las clases crecen de forma multiplicativa. La propia las separa, y crecen de forma aditiva. Por ejemplo, 
si ademas de motos apareciera un cuarto medio de pago, en la inicial habria que agregar 7 clases (Moto y 6 combinaciones nuevas), mientras que 
en la propia solo 2 (Moto y el medio de pago).
*/
