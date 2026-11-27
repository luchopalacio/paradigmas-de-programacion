class Evento {
    const maximoSectoresSimples = 3 
    const duracionMaximaCorta = 5
    const complejidadDeEventoCorto = 1
    const complejidadDeEventoLargo = 3
    const complejidadPorEventoComplicado = 2

    method invitados()

    method cantidadDeSectores()

    method duracion()

    method esComplicada() = self.cantidadDeSectores() > maximoSectoresSimples

    method esLarga() = self.duracion() > duracionMaximaCorta

    method complejidad() = self.complejidadPorDuracion() + self.complejidadPorSectores()

    method complejidadPorDuracion() = if (self.esLarga()) complejidadDeEventoLargo else complejidadDeEventoCorto

    method complejidadPorSectores() = if (self.esComplicada()) complejidadPorEventoComplicado else 0
}


class Fiesta inherits Evento {
    const duracion 
    const sectores = []

    override method duracion() = duracion

    override method invitados() = sectores.sum({
      sector => sector.invitados()
    })  

    override method cantidadDeSectores() = sectores.size()
}


class EventoPorEtapas inherits Evento {
    const etapas = []

    override method invitados() = etapas.sum({ etapa => etapa.invitados() })

    override method cantidadDeSectores() = etapas.sum({ etapa => etapa.cantidadDeSectores() })

    override method duracion() = etapas.sum({ etapa => etapa.duracion() })
}


class SectorPorMesas {
    const mesas
    const invitadosPorMesa

    method invitados() = mesas * invitadosPorMesa  
}


class SectorPorGrupos {
    const grupos 
    const integrantesPorGrupo 
    const acompanantesPorGrupo = 0 

    method personasPorGrupo() = integrantesPorGrupo + acompanantesPorGrupo

    method invitados() = grupos * self.personasPorGrupo()
}


// Niveles de experiencia de los proveedores
class Nivel {
  method aplicarA(costoBase) = costoBase * (1 + self.porcentajeDeRecargo() / 100)

  method porcentajeDeRecargo() 
}


object aprendiz inherits Nivel{
  override method porcentajeDeRecargo() = 0
}


object experimentado inherits Nivel {
  override method porcentajeDeRecargo() = 20
}


object maestro inherits Nivel {
  override method porcentajeDeRecargo() = 30
}


// Proveedores y Caterings
class Proveedor {
  var experiencia = 0

  method experiencia() = experiencia

  method costoBase(fiesta)

  method cobra(fiesta) {
    const costoBase = self.costoBase(fiesta)
    return self.nivel().aplicarA(costoBase)
  }              

  method complejidadDelRol() 

  // obtenemos nivel segun la experiencia
  method nivel(){
    if(experiencia <= 500) return aprendiz
    if(experiencia <= 1000) return experimentado
    return maestro
  }        

  method experienciaPor(evento) = evento.complejidad() * self.complejidadDelRol()

  method sumarExperiencia(cantidad) { experiencia += cantidad }

  method ganarExperienciaPor(evento) { self.sumarExperiencia(self.experienciaPor(evento)) }
}


object barril {
  var precio = 300
  const invitadosPorBarril = 40.0

  method precio() = precio

  method cambiarPrecio(nuevoPrecio) {
    precio = nuevoPrecio
  }
  method cantidadPara(invitados) = (invitados / invitadosPorBarril).roundUp()

  method costoPara(invitados) = self.cantidadPara(invitados) * self.precio()
}


class CateringConBebida inherits Proveedor {
  override method costoBase(fiesta) = self.cobraSinBebida(fiesta) + self.costoBebidaPara(fiesta)

  override method complejidadDelRol() = 2

  method costoBebidaPara(fiesta) = barril.costoPara(fiesta.invitados())

  method cobraSinBebida(fiesta)
}


object donaRosa inherits CateringConBebida {
  const precioPorInvitado = 20

  override method cobraSinBebida(fiesta) = precioPorInvitado * fiesta.invitados()
}


object pizzasNico inherits CateringConBebida {
  const invitadosPorCombo = 10.0
  const precioPorCombo = 350

  method cantidadDeCombosPara(fiesta) = (fiesta.invitados() / invitadosPorCombo).roundUp()

  override method cobraSinBebida(fiesta) = self.cantidadDeCombosPara(fiesta) * precioPorCombo
}


object elBodegon inherits Proveedor {
  const precioMinimo = 900
  const invitadosIncluidos = 25
  const precioInvitadoExtra = 35

  method invitadosExtras(fiesta) = (fiesta.invitados() - invitadosIncluidos).max(0)

  override method costoBase(fiesta) = precioMinimo + self.invitadosExtras(fiesta) * precioInvitadoExtra

  override method complejidadDelRol() = 2
}


// Proveedores por sector
class ProveedorPorSector inherits Proveedor {
  override method costoBase(fiesta) = fiesta.cantidadDeSectores() * self.costoPorSector(fiesta)

  method costoPorSector(fiesta)

  method conRecargo(monto, porcentaje) = monto + monto * porcentaje / 100 
}

class Salon inherits ProveedorPorSector {
  const precioPorSector

  override method costoPorSector(fiesta) = precioPorSector * fiesta.duracion()

  override method complejidadDelRol() = 5
}

class Organizador inherits ProveedorPorSector {
  const precioPorSector
  const recargoPorFiestaComplicada = 20

  override method costoPorSector(fiesta) =
    if (fiesta.esComplicada()) self.conRecargo(precioPorSector, recargoPorFiestaComplicada) else precioPorSector

  override method complejidadDelRol() = 3
}

class EquipoDeMozos inherits ProveedorPorSector {
  const mozosPorSector
  const valorHoraPorMozo = 50

  override method costoPorSector(fiesta) = mozosPorSector * fiesta.duracion() * valorHoraPorMozo

  override method complejidadDelRol() = 1
}

class Seguridad inherits ProveedorPorSector {
  const recargoPorFiestaLarga
  const precioPorSector = 100

  override method costoPorSector(fiesta) =
    if (fiesta.esLarga()) self.conRecargo(precioPorSector, recargoPorFiestaLarga) else precioPorSector

  override method complejidadDelRol() = 2
}


// Clientes
class Servicio {
  const property proveedor
  const property costo
}


class Cliente {
  var property ahorros
  const property fiesta
  const property porcentajeDePresupuesto = 0.20
  const servicios = []
  var property criterioDeDerroche = criterioClasico     // Por defecto, el cliente tiene un criterio de derroche clasico

  method ahorrar(monto) {
    ahorros += monto
  }

  method presupuestoMaximo() = ahorros * porcentajeDePresupuesto

  method alcanzaElPresupuestoPara(costo) = costo <= self.presupuestoMaximo()

  method puedeContratar(proveedor) = self.alcanzaElPresupuestoPara(proveedor.cobra(fiesta))

  method contratar(proveedor) {
    const costo = proveedor.cobra(fiesta)
    self.validarPresupuestoPara(costo)
    ahorros -= costo
    servicios.add(new Servicio(proveedor = proveedor, costo = costo))
    proveedor.ganarExperienciaPor(fiesta)
  }

  method validarPresupuestoPara(costo) {
    if (!self.alcanzaElPresupuestoPara(costo)) {
      throw new DomainException(message = "El servicio cuesta " + costo + " y el presupuesto máximo es " + self.presupuestoMaximo())
    }
  }

  method gastado() = servicios.sum({ servicio => servicio.costo() })

  method cantidadDeServicios() = servicios.size()

  method esDerrochon() = servicios.any({ servicio => criterioDeDerroche.esDerroche(servicio.costo(), fiesta) })

  method proveedoresContratados() = servicios.map({ servicio => servicio.proveedor() }).asSet()
}


object criterioClasico {
  const gastoMinimoDeDerroche = 3000

  method esDerroche(costo, evento) = costo > gastoMinimoDeDerroche
}


object criterioFiestero {
  method esDerroche(costo, evento) = !evento.esLarga() && criterioClasico.esDerroche(costo, evento)
}

// Agencia

class Agencia {
  const proveedores = #{}

  method incorporar(proveedor) {
    proveedores.add(proveedor)
  }

  method desvincular(proveedor) {
    proveedores.remove(proveedor)
  }

  method proveedoresQuePuedePagar(cliente) =
    proveedores.filter({ proveedor => cliente.puedeContratar(proveedor) })
}