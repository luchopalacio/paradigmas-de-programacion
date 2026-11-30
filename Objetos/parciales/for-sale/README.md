# FOR-SALE

Una inmobiliaria necesita empezar a organizar mejor a sus empleados. Con este fin nos contactó su gerente de ventas para hacer un sistema que los ayude a lograr su objetivo.

## Descripción del Dominio

El sistema deberá llevar un registro de las operaciones que realizó la inmobiliaria, que pueden ser **alquileres** o **ventas** de un determinado inmueble. Sobre cada operación, el empleado que la concretó cobra una comisión:

- **Alquileres:** Se conoce la cantidad de meses por la que se pacta el contrato de alquiler, y la comisión que le corresponde al agente es igual a:
  $$\text{Comisión} = \frac{\text{cantidad de meses} \times \text{valor del inmueble}}{50.000}$$
- **Ventas:** Se tiene un porcentaje sobre el valor del inmueble, siempre igual para todos los agentes de la inmobiliaria. El año pasado este valor era `1%`, aunque este año es de `1,5%` y el año que viene... ¿quién sabe?

### Inmuebles

De todos los inmuebles se conoce el tamaño en metros cuadrados, la cantidad de ambientes y la operación para la que se la publica (venta o alquiler). Por otra parte, el valor de cada inmueble depende de diversos factores:

- **Casa:** Tiene un valor particular para esa casa.
- **PH:** Tienen un valor de `14.000` por metro cuadrado, con un mínimo de `500.000`.
- **Departamento:** Se tasan a `350.000` por ambiente.

Además, todas las propiedades ven su precio afectado por un **plus que depende de la zona** donde están ubicadas. Estos valores cambian seguido y es necesario poder actualizar las zonas fácilmente.

### Reservas y Operaciones

Un cliente puede solicitar a un empleado realizar una **reserva** sobre una propiedad o **concretar la operación publicada**. Si una propiedad está reservada, no se puede concretar una operación por parte de un cliente que no sea el mismo que la reservó.

---

## Requerimientos

1. **Comisión de operación:** Saber cuál fue la comisión de una operación concretada (venta o alquiler).
2. **Mejor empleado:** Saber cuál fue el mejor empleado según los siguientes criterios:
   - El total de las comisiones que le corresponden por las operaciones cerradas.
   - La cantidad de operaciones cerradas.
   - La cantidad de reservas.
   > *Nota:* Es importante no repetir código y dejar la puerta abierta a la aparición de nuevos criterios.
3. **Conflictos entre empleados:** Saber si un empleado va a tener problemas con otro. Esto se da cuando ambos han cerrado operaciones en la misma zona y alguno de los dos concretó alguna vez una operación que había reservado el otro.
4. **Gestión de operaciones:** Implementar la reserva, compra y alquiler de una propiedad según lo explicado anteriormente.
5. **Nuevo tipo de propiedad (Locales):** En casi todos los aspectos los locales se comportan como casas, pero su precio se calcula diferente de acuerdo al tipo de local:
   - **Galpones:** Salen la mitad de lo que vale la propiedad.
   - **A la calle:** Salen un monto fijo más caros que es igual para todos.
   - Los locales **no pueden venderse**, así que sólo debe ser posible alquilarlos.
   - Un local puede ser fácilmente remodelado para convertirse en cualquiera de los dos tipos, por lo que es necesario poder cambiarlo.