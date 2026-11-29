# PDEPFONI

Una reconocida empresa de servicio de telefonia celular ns esta pidiendo realizar el sistema que maneja las lineas y packs de sus clientes. 

Una linea tiene un numero de telefono y puede tener varios packs activos, que sirven para que la linea pueda realizar consumos, Por ahora pdepfoni permiote hacer dos tipos de consumo:
* consumo de internet (cada consumo es por una cantidad de MB)
* Consumo de llamadas (cada consumo es por una cantidad de segundos)

Para poder realizar esos consumos, se pueden agregar packs a la linea. Algunos packs que hoy existen son: 
* Cierta cantidad de credito disponible.
* Una cant de MB libres para navegar por internet.
* Llamadas gratis.
* Internet ilimitado los findes (*)
  
Agregar packs a futuro debe ser sencillo (como internet gratis los martes, segundos de llamada libres, etc, aunque no hace falta agregarlos ahora)

Ademas algunos packs pueden tener vigencia (fecha de vencimiento) Puede entonces existir un pack de llamadas gratis o uno con 1000 MB que si estan vencidos no podran utilizarse mas.

(*) Ver al final del enunciado el uso de la clase Date

## Se pide:

### 1. Conocer el costo de un consumo realizado
Se sabe que la empresa de telefonia dispone de precios por MB y por segundo de llamda. Ademas se sabe que siempre se cobra un precio fijo por los 30 segundos de llamada y luego se cobra por segundo pasado de los 30.
Por ejemplo, si el precio por segundo es $0.05 con un precio fijo de $1; y el precio por MB es $0.10, entonces:
- un consumo de llamada de 40 segundos vale ($1 + 10 * $0.05 = $1.50)
- y un consumo de internet de 5MB vale (5 * $0.10 = $0.50)
**Recomendacion** = leer el punto siguiente para ayudarse con el modelado.

### 2. Sacar informacion de los consumos realizados por una linea
1. Conocer el costo promedio de todos los consumos realizados dentro del rango de fechas inicial y final.
2. Conocer el costo total que gasto la plinea entre todos los consumos de los ultimos 30 dias.

### 3. Saber si un pack puede satisfacer un consumo
Por ejemplo, un pack de 100MB libres satisface un consumo de internet de 5 MB, pero una llamada de 60 segundos no puede ser satisfecha por ese pack. Por otro lado, un pack de $100 de credito satisface ambos consumos (con los precios del ejemplo del punto 1)

### 4. Poder agregar algun pack de los mencionados a una linea

### 5. Saber si una linea puede hacer cierto consumo
Por ejemplo la linea 1566666666 tiene los siguientes packs: 10MB libres, $50 de credito, 200MB libres vencidos el 13/10/2019; 5 MB libres y uno de 15MB libres vigentes hasta el 12/12/2019.

### 6. Realizar un consumo de linea
Esto deberia ademas de registrar el consumo en la linea (punto 2), producir el gasto del pack que lo puede satisfacer: Por ahora los packs de MB libres y credito se van gastando, el resto no. Cuando se hace un consumo, se consume el ultimo pack agregado que puede satisfacerlo (Si, si primero agregaste un pack con llamadas gratis y despues otro con credito, primero se te descuenta el credito. Por cualquier queja nuestro buzon de quejas)
Si no se puede realizar el consumo porque no me alcanzan los packs, debe lanzarse un error.

### 7. Mas sobre packs:
1. Realizar una limpieza de packs, que elimine los packs vencidos o completamente acabados.
2. Agregar los packs "MB libres++" que son como los packs de MB libres pero que cuando se gastan los MB libres igual te siguen sirviendo... Pero solo para consumos de 0.1 MB o menos.

### 8. Agregar las lineas **black** y **platinum**
Las lineas black cuando ningun pack deja realizar el consumo, permiten realizar de todas formas el consumo, simplemente suman a un registro de deuda el costo de consumo. 
Las lineas platinum permiten realizar cualquier consumo y no suma ninguna deuda. Las lineas deberian poder cambiar entre comun, black y platinum sin perder registro de los packs ni las estadisticas de consumo.

### 9. En base a los ejemplos, hacer 3 tests:
1. que verifique que se haya producido efecto correctamente
2. que verifique que no se pueda hacer algo
3. que verifique que se devuelva bien algo
   
### 10. Describir y justificar que es lo minimo necesario que hay que hacer para agregar:
1. un nuevo pack
2. un nuevo consumo

### (*) Uso de Date
Las fechas entienden mensajes que permiten restar dias y saber si una fecha esta entre otras dos
```wollok
>> var ayer = hoy.minusDays(1)
>> var maniana = hoy.plusDays(1)
>> hoy.between(ayer, maniana)
>> true

```