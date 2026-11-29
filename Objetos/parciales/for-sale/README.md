# For Sale

Una inmobiliaria necesita empezar a organizar mejor a sus empleados. Con este fin, nos contacto su gerente de ventas para hacer un sistema que los ayude a lograr su objetivo.

El sistema debera llevar un registro de las operaciones que realizo la inmobiliaria, que pueden ser alquileres o ventas de un determinado inmueble. Sobre cada operacion, el empleado que la concreto cobra una comision.
* Por los alquileres, se conoce la cantidad de meses por la que se pacta el contrato de alquiler, y la comision que le corresponde al agente es igual a la cantidad de meses por el valor del inmueble, dividido 50.000.
* Para una venta en cambio se tiene un porcentaje sobre el valor del inmueble, siempre igual para todos los agentes de la inmobiliaria. El año pasado este valor era 1% aunque este año es de 1,5% y el año que viene... ¿quien sabe?

De todos los inmuebles se conoce el tamaño en metros cuadrados, la cantidad de ambientes y la operacion para la que se la publica (venta o alquiler)
Por otra parte, el valor de cada inmueble depende de diversos factores:
* si es una Casa tiene un valor particular para esa casa
* los PH tienen un valor de 14.000 por metro cuadrado, con un minimo de 500.000
* los Departamentos se tasan a 350.000 por ambiente.

Ademas, todas las propiedades ven su precio afectado por un plus que depende de la zona donde estan ubicadas. Estos valores cambian seguido y es necesario poder actualizar las zonas facilmente.

Un cliente puede solicitar a un empleado realizar una reserva sobre una propiedad o concretar la operacion publicada. Si una propiedad esta reservada no se puede concretar una operacion por parte de un cliente que no sea el mismo que la reservó.

## Se pide:

### 1. Saber cual fue la comision de una operacion concretada

### 2. Saber cual fue el mejor empleado segun los siguientes criterios:
1. el total de las comisiones que le corresponden por las operaciones cerradas.
2. segun la cantidad de operaciones cerradas.
3. segun la cantidad de reservas

### 3. Se pide tambien saber si un empleado va a tener problemas con otro. 
Esto se da cuando ambos han cerrado operaciones en la misma zona y alguno de los dos concreto alguna vez una operacion que habia reservado el otro

### 4. Implementar la reserva, compra y alquiler de una propiedad segun lo explicado anteriormente

### 5. Aparece un nuevo tipo de propiedad: los locales.
En casi todos los aspectos los locales se comportan como casas, pero su precio calcula diferente de acuerdo al tipo de local. Los **galpones** salen la mitad de lo que vale la propiedad, mientras que los locales **a la calle** salen un monto fijo mas caros que es iugal para todos. Hay que tener en cuenta que los locales **NO PUEDEN VENDERSE**, asi que solo debne ser posible alquilarlos. Asimismo, un local puede ser facilmente remodelado para convertirse en cualquiera de los dos tipos, por lo que es necesario poder cambiarlo. 