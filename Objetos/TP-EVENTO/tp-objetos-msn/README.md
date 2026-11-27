# Trabajo Práctico: La Fiesta de Isabella

# PARTE 1:

## Reparto de Puntos Individuales

### Punto 1: La bebida y los caterings que la compran
* **Integrante:** Salas Lopez, Franco Emanuel
* **Explicación y Justificación:**
  > Se modeló al objeto `barril` con su precio como estado, para poder ser modificado a traves del mensaje `cambiarPrecio(nuevoPrecio)`. La cantidad de barriles se recalcula con `cantidadPara(inviados)` aplicando el metodo `.roundUp()` ya que se compran enteros (no se fraccionan). El costo de la bebida se obtiene con `costoPara(invitados)` que multiplica la cantidad de barriles teniendo en cuenta el precio actual. 
  > Luego se modelaron los objetos doñaRosa` y `pizzasNico` que entienden los mismos mensajes, `cobraSinBebida(invitados)` y `cobra(invitados)`, pero la implementacion interna (metodos) de cada uno es distinta.

---

### Punto 2: El Bodegón y los sectores
* **Integrante:** Bazan, Matias Gabriel
* **Explicación y Justificación:**
  > En mi punto me encargué de modelar a `elBodegon` y a los dos sectores de la fiesta: `sectorFamilia` y `sectorFacu`. Para `elBodegon`, el cálculo de lo que cobra depende de si los invitados superan el mínimo de 25. Usando el mensaje `max(0)` sobre la diferencia de invitados, me evito usar un `if`, haciendo que el código sea más declarativo y se encargue solo del excedente matemático. Por el lado de los sectores, implementé `sectorFamilia` (que calcula sus invitados de forma estática con 6 mesas de 4) y `sectorFacu` (que tiene sus variables de grupos y acompañantes). Aunque tienen una lógica interna distinta, ambos saben responder al mismo mensaje invitados()

---

### Punto 3: Isabella
* **Integrante:** Palacio, Luciano Daniel
* **Explicación y Justificación:**
  > Se modeló al objeto `isabella` con sus ahorros como estado permitiendo modificarlos mediante el mensaje `ahorrar(cantidad)`. Luego se calcula el presupuesto máximo que sale del 60% de sus ahorros. La cantidad de invitados de la fiesta se obtiene consultando a los objetos `sectorFamilia` y `sectorFacu` mediante el mensaje `invitados()`, y sumando las cantidades que devuelve cada uno. Finalmente, se implementó el mensaje `puedeContratar(catering)`, que permite determinar si el costo total del catering recibido se encuentra dentro del presupuesto máximo disponible de isabella

---

## Punto Grupal

### Polimorfismo en los caterings

En nuestro modelo aplicamos polimorfismo entre los caterings `doñaRosa`, `pizzasNico` y `elBodegon`. Los tres responden al mensaje `cobra(invitados)` enviado por `isabella`. Aunque cada catering calcula su costo final mediante una lógica interna diferente, todos comparten la misma interfaz. Esto permite que `isabella` se abstraiga de cómo cada catering calcula su precio y únicamente se preocupe por enviar el mensaje correspondiente. Esta forma de modelar aporta **abstracción y desacoplamiento**. Por ejemplo, si en el futuro se agrega un cuarto catering, no sería necesario modificar el código de `isabella`: simplemente tendría que entender el mensaje `cobra(invitados)` para poder ser evaluado de la misma manera que los demás.

### Polimorfismo en los sectores

El polimorfismo también se evidencia entre `sectorFamilia` y `sectorFacu`. Ambos entienden el mensaje `invitados()`, lo que permite que `isabella` consulte la cantidad de invitados de cada sector utilizando una misma interfaz. De esta manera, `isabella` no necesita conocer cómo está organizada internamente cada sección de la fiesta. Simplemente solicita la cantidad de invitados y suma los resultados obtenidos.

### Ventajas del polimorfismo

El uso de polimorfismo permite que los objetos interactúen mediante una interfaz común, sin necesidad de conocer los detalles de implementación de cada objeto. Esto favorece la **abstracción y el desacoplamiento**, ya que cada objeto se ocupa de su propia responsabilidad. Además, permite que el modelo sea más **flexible y extensible**. Por ejemplo, se pueden incorporar nuevos caterings o sectores sin tener que modificar el código que ya utiliza los mensajes `cobra(invitados)` o `invitados()`.

### Cambio en el precio de la bebida

Por último, si aumenta el precio de la bebida, el costo de `doñaRosa` y `pizzasNico` se actualiza automáticamente sin necesidad de modificar el código de estos caterings. Esto es posible porque ambos delegan el cálculo del costo de la bebida en el objeto `barril`. Por lo tanto, al cambiar el estado de `barril`, los caterings utilizan el nuevo precio cada vez que vuelven a calcular su costo.

Correcciones:
    -En el punto 1 y 2 se repite logica en ciertas partes

    -En el punto 1 y 2 hay poca expresividad y declaratividad, intentar mejorar eso en las siguientes entregas, en esta se perdona pero en las siguientes no, los atributos son buenos y ayudan a que el codigo sea mas entendible y extensible


# PARTE 2:

## Reparto de Puntos Individuales

### Punto 1: Las fiestas
* **Integrante:** Bazan, Matias Gabriel

### Punto 2: Los proveedores por sector
* **Integrante:** Salas Lopez, Franco Emanuel

### Punto 3: Los clientes y la contratación
* **Integrante:** Palacio, Luciano Daniel

## Punto Grupal

### Herencia y Código Compartido

* **CateringConBebida :*De ella heredan los objetos bien conocidos doñaRosa y pizzasNico (que son los caterings que ofrecen bebida en barriles).
¿Qué comparten? Comparten el método principal cobra(fiesta) (que suma el servicio y la bebida) y el cálculo de la bebida (costoBebidaPara(fiesta)), evitando repetir código. Cada catering solo redefine el método abstracto cobraSinBebida(fiesta) para aplicar su propio modelo de cobro por el servicio (por invitado o por combos).* 

* **Organizador (objetos heredan de Organizador):**  Comparte la estructura de calculo de cobro con la clase Seguridad, pero particularizado con los valores acordes a la entidad.

* **EquipoDeMozos (objetos heredan de EquipoDeMozos):** Los objetos que heredan de la clase comparten codigo desde clase padre.

* **Seguridad (objetos heredan de Seguridad):** Comparte la estructura de calculo de cobro con la clase Organizador, pero particularizado con los valores acordes a la entidad.

* **ClienteFiestero (hereda de Cliente):** Comparte toda la lógica financiera y de contratación con un cliente estándar, pero sobrescribe (override) el método esDerrochon() para añadir una condición adicional vinculada a que la fiesta no sea larga.

### ¿Fue necesario ajustar los casos de los caterings de la Entrega 1?
Sí, fue necesario ajustar los casos de los caterings: En la Entrega 1 recibían un número (la cantidad de invitados). En la Entrega 2, como cobran por una fiesta, ahora reciben un objeto Fiesta y deben enviarle el mensaje invitados(). Para poder probar esto de forma unitaria en los tests (aislando a los caterings de la clase Fiesta real), usamos objetos anónimos de resguardo (stubs) que simulan ser fiestas
Un ejemplo de esto puede ser en:

  describe "Test para los caterings" {
    const fiestaDe20Invitados = object { method invitados() = 20 }
    ...
  }

  Los test de cobraSinBebida y barril no se tocaron porque esas firmas no cambiaron

### ¿Y los casos de Isabella?

En la Entrega 1, Isabella estaba modelada como un objeto único global (`object isabella`) con un estado rígido. Para la Entrega 2, se la transformó en una instancia de la clase `Cliente`, aplicando **composición** para vincularla dinámicamente con su fiesta y sus respectivos sectores:

```wollok
const sectorFamilia = new SectorPorMesas(mesas = 6, invitadosPorMesa = 4)
const sectorFacu = new SectorPorGrupos(grupos = 3, integrantesPorGrupo = 4, acompanantesPorGrupo = 2)
const fiestaIsabella = new Fiestas(duracion = 4, sectores = [sectorFamilia, sectorFacu])

const isabella = new Cliente(ahorros = 2750, fiesta = fiestaIsabella, porcentajeDePresupuesto = 0.6)
```

### ¿Cómo ayudan los tests de regresión en este punto?

Los tests de regresión cumplieron un rol fundamental como red de seguridad. Al refactorizar el código de la Entrega 1 (pasando de funciones y objetos estáticos a un modelo basado en clases, polimorfismo y delegación), los tests de regresión garantizaron que el comportamiento histórico del sistema no se rompa.
Nos permitieron comprobar de forma automática que los cálculos del barril, los costos de los caterings, los límites de presupuesto y los estados iniciales de Isabella sigan dando exactamente los mismos resultados esperados.

# PARTE 3:

## Reparto de Puntos Individuales

### Punto 1: Los niveles de experiencia
* **Integrante:** Salas Lopez, Franco Emanuel

### Punto 2: La experiencia y el criterio de derroche
* **Integrante:** Palacio, Luciano Daniel

### Punto 3: Los eventos por etapas
* **Integrante:** Bazan, Matias Gabriel 

## Punto Grupal

### ¿Qué repetición desaparece entre los proveedores al incorporar el nivel?, y ¿cómo quedó distribuido el cálculo de lo que cobra un proveedor entre la superclase y las subclases?

Al incorporar los niveles de experiencia (`Aprendiz`, `Experimentado` y `Maestro`), la repetición que desaparece entre los proveedores es la evaluación de los rangos de experiencia y la aplicación de los recargos porcentuales (+0%, +20% o +30%) sobre el precio del servicio. De no haberse centralizado en la superclase `Proveedor`, esta misma regla de cálculo de niveles se habría duplicado en cada una de las clases de rubro o proveedores concretos.

El cálculo de lo que cobra un proveedor quedó distribuido bajo el patrón **Template Method**:

* **Superclase (Proveedor)**: Implementa el método plantilla `cobra(fiesta)`, obteniendo el valor base a través de la delegación en `self.costoBase(fiesta)` y aplicando el porcentaje correspondiente al nivel actual mediante `self.nivel().aplicarA(costoBase)`. Asimismo, encapsula la variable de estado `experiencia` y la progresión incondicional de los niveles.
* **Clase intermedia (ProveedorPorSector)**: Implementa `costoBase(fiesta)` para el grupo de proveedores que cobran por sector, multiplicando la cantidad de sectores de la fiesta por `self.costoPorSector(fiesta)`.
* **Subclases concretas (Salon, Organizador, EquipoDeMozos, Seguridad, Catering)**: Se dedican exclusivamente a definir su regla de costo específica en `costoPorSector(fiesta)` o `costoBase(fiesta)` (como recargos por fiesta complicada o larga) y su `complejidadDelRol()`, totalmente desacopladas de la lógica de niveles

### ¿Por qué el criterio de derroche ya no puede resolverse como en la entrega 2?, y ¿qué se ganó con el cambio?

En la Entrega 2, la condición de derroche estaba asociada de forma estática a clases o tipos fijos de clientes. En la Entrega 3, la consigna exige que cualquier cliente pueda modificar su criterio de derroche dinámicamente en tiempo de ejecución (por ejemplo, Milena adoptando el criterio fiestero o Damián volviendo al clásico). Dado que en el paradigma orientado a objetos la relación de herencia es estática y un objeto no puede cambiar de clase durante su ciclo de vida, la subclasificación impedía representar un comportamiento que muta dinámicamente.

Con esta refactorización se adoptó el patrón **Strategy**, reemplazando la herencia por composición mediante una referencia variable (`criterioDeDerroche`) en la clase `Cliente`. Con este cambio se ganó:

* **Comportamiento dinámico en tiempo de ejecución**: El cliente puede alternar en caliente entre distintas estrategias polimórficas sin perder su identidad ni alterar el resto de su estado.
* **Alta cohesión**: Se desacopló el algoritmo de derroche de la clase `Cliente`, delegando la decisión en objetos de estrategia independientes y polimórficos (`criterioClasico` y `criterioFiestero`).
* **Reuso de código**: El `criterioFiestero` delega directamente en el `criterioClasico` la verificación del tope de $3.000 para no duplicar ni hardcodear la condición monetaria

### ¿Qué tuvieron que modificar en los proveedores para que puedan cobrar por un evento por etapas?

**Absolutamente nada.** 

Gracias al **polimorfismo**, los proveedores pueden operar de manera transparente sin importar el tipo de evento que reciban[cite: 11]. Tanto `Fiesta` como `EventoPorEtapas` comparten exactamente la misma **interfaz** (al heredar de la superclase `Evento`), ya que ambos saben responder a los mensajes `invitados()`, `duracion()`, `cantidadDeSectores()`, `esComplicada()` y `esLarga()`.
Cuando un proveedor necesita calcular su costo, simplemente le envía estos mensajes al evento que recibe por parámetro. Por el mecanismo de *method lookup*, el sistema se encarga de buscar y ejecutar la implementación correspondiente según si el objeto receptor es una fiesta simple o un evento compuesto por etapas. 
Esto nos permite mantener un **bajo acoplamiento**: el proveedor delega la responsabilidad de los cálculos al evento y se abstrae completamente de cómo está estructurado internamente, facilitando que en el futuro se puedan agregar nuevos tipos de eventos sin modificar el código de los proveedores.


## Diagrama de clases

![Diagrama de clases](UML-evento.drawio.svg)