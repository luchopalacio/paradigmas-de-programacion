class Pizza {
    const ingredientes = []
    const multiplicadorLetras = 100

    method letrasIngredientes() = ingredientes.sum( { ingrediente => ingrediente.length() } )

    method costo() = self.letrasIngredientes() * multiplicadorLetras

    method porciones() = 8

    method conIngrediente(ingrediente) = new Pizza( ingredientes = ingredientes + [ingrediente] )

    method tiene(ingrediente) = ingredientes.contains(ingrediente)
}


class PizzaChica inherits Pizza {
    const porcentajeRespectoEstandar = 75

    override method costo() = super() * porcentajeRespectoEstandar / 100

    override method porciones() = super() / 2

    override method conIngrediente(ingrediente) = new PizzaChica( ingredientes = ingredientes + [ingrediente] )
}


class PizzaCompuesta {
    const pizzas = []

    method pizzaMasCostosa() = pizzas.max( { pizza => pizza.costo() } )

    method porciones() = pizzas.min( { pizza => pizza.porciones() } ).porciones()

    method costo() = self.pizzaMasCostosa().costo()

    override method initialize() {
        self.validarPizzasConPorciones()
    }

    method validarPizzasConPorciones() {
        if ( pizzas.size() > self.porciones() )
            throw new DomainException(message = "Una pizza compuesta no puede tener mas pizzas que porciones")
    }

    method conIngrediente(ingrediente) = new PizzaCompuesta( pizzas = pizzas.map( { pizza => pizza.conIngrediente(ingrediente) } ) )

    method tiene(ingrediente) = pizzas.any( { pizza => pizza.tiene(ingrediente) } )
}


class Pizzeria {
    const factorChetez  
    const costoBase
    var estilo
    const entregas = []

    method cambiarEstilo(nuevoEstilo) { estilo = nuevoEstilo }

    method clientes() = entregas.map( { entrega => entrega.cliente() } ).asSet() 

    method precioFinal(pizza) = (pizza.costo() + costoBase) * factorChetez  

    method precioPedido(pedido) = pedido.sum( { pizza => self.precioFinal(pizza) } )

    method tomarPedido(pedido, cliente) {
        const pedidoAEntregar = estilo.estilizarPedido(pedido)  
        const entrega = new Entrega(
            pedidoOriginal = pedido,
            precioPedido = self.precioPedido(pedido),
            ejecucion = pedidoAEntregar,
            precioEjecucion = self.precioPedido(pedidoAEntregar),
            cliente = cliente
        )
        cliente.recibir(entrega)
        entregas.add(entrega)
    }   

    method clienteQueMasPidio() = self.clientes().max( { cliente => self.cuantasPizzasPidio(cliente) } )

    method entregasA(cliente) = entregas.filter( { entrega => entrega.fueHechaPor(cliente) } )

    method cuantasPizzasPidio(cliente) = self.entregasA(cliente).flatMap( { entrega => entrega.ejecucion() } ).size()
}


class Entrega {
    const pedidoOriginal
    const precioPedido
    const property ejecucion
    const precioEjecucion
    const property cliente

    method fueHechaPor(unCliente) = cliente == unCliente

    method coincideConPedidoOriginal() = pedidoOriginal == ejecucion

    method precioEntregaEsMenorQueCosto() = precioEjecucion < precioPedido

    method algunaPizzaTiene(ingrediente) = ejecucion.any( { pizza => pizza.tiene(ingrediente) } ) 
}

class IngredienteExtra {
    const ingredienteExtra

    method estilizarPedido(pedido) = pedido.map( { pizza => pizza.conIngrediente(ingredienteExtra) } )
}


object resumen {
    method estilizarPedido(pedido) = [ new PizzaCompuesta(pizzas = pedido) ]
}


class LaPreferida {
    const pizzaPredilecta

    method estilizarPedido(pedido) = pedido.map( { pizza => new PizzaCompuesta( pizzas = [pizzaPredilecta, pizza] ) } ) 
}

object laCombineta {
    method estilizarPedido(pedido) {
        if (pedido.size() < 2) return []

        const combinacion = new PizzaCompuesta(pizzas = [pedido.get(0), pedido.get(1)])
        return [combinacion] + self.estilizarPedido(pedido.drop(1))
    }
}

object normal {
    method estilizarPedido(pedido) = pedido
}


class Cliente {
    var humor = 1

    method subirHumor() { humor = (humor + 1).min(10) }

    method bajarHumor() { humor = (humor - 1).max(1)}

    method realizarPedido(pedido, pizzeria) { pizzeria.tomarPedido(pedido, self) }

    method recibir(entrega) {
        if( self.estaConforme(entrega) ) self.subirHumor()
        else self.bajarHumor()
    }

    method estaConforme(entrega)
}


class ClienteExigente inherits Cliente {
    override method estaConforme(entrega) = entrega.coincideConPedidoOriginal()
}


class ClienteHumilde inherits Cliente {
    override method estaConforme(entrega) = !entrega.precioEntregaEsMenorQueCosto()
}


class ClienteManioso inherits Cliente {
    const ingredienteQueOdia

    override method estaConforme(entrega) = !entrega.algunaPizzaTiene(ingredienteQueOdia)
}



const ketruchy = new Pizzeria(costoBase = 15, factorChetez = 1, estilo = new IngredienteExtra(ingredienteExtra = "palmito"))
const walterWhite = new Pizzeria(costoBase = 20, factorChetez = 8, estilo = new IngredienteExtra(ingredienteExtra = "harina"))
const chimPum = new Pizzeria(costoBase = 25, factorChetez = 5, estilo = resumen)