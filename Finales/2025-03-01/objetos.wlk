class Compra {
    const productos = []

    method totalAPagar() = productos.sum( { producto => producto.precio() } )
}

class Producto {
    const origen

    method precio() = self.precioBase() + self.recargoPorOrigen()

    method recargoPorOrigen() = origen.recargo( self.precioBase() )

    method precioBase()
}

class Herramienta inherits Producto {
    const peso
    const precioPorGramo = 10

    override method precioBase() = peso * precioPorGramo
}

class HerramientaProfesional inherits Herramienta {
    const licenciaProfesional = 10000

    override method precioBase() = super() + licenciaProfesional
}

class MaterialDeConstruccion inherits Producto {
    const precioBase

    override method precioBase() = precioBase
}

class Pais {
    const porcentajeRecargo

    method recargo(precio) = precio * porcentajeRecargo / 100
}

const uruguay = new Pais(porcentajeRecargo = 10)
const brasil = new Pais(porcentajeRecargo = 7)

