# Vikingos

# Ejercicio integrador 

El Jistori Chánel esta a punto de sacar la nueva temporada de Vikings pero por una extraña razon muchos de sus productores se mimetizaron con la serie y sus personajes y decidieron vivir como dicha sociedad. Para esto nos pidieron que les demos un sistema el cual los ayude a ser mejores vikingos y lograr reconquistar Paris como el gran Ragnar Lothbrok

Para esto tenemos que empezar por modelar las expediciones, y a los vikingos que van en ellas. Los vikingos se dividen castas sociales: estan los Jarl (esclavos), luego los Karl (casta media) y por ultimo los Thrall (nobles). A su vez, los vikingos son soldados o granjeros: púeden existir soldados y granjeros de todas las castas.

¡No cualquiera puede subir a una expedicion y asi alcanzar la fama! Un vikingo en general puede ir a una expedicion siempre y cuando sea productivo. Para ello un soldado debe haberse cobrado mas de 20 vidas y tener armas. Los granjeros tambien pueden ser productivos pero dependera de la cantidad de hijos que tienen y las hectareas designadas para poderlos alimentar (minimo 2 hectareas por hijo). En cualquier caso, hay que tener siempre en cuenta la casta: a un vikingo de cualquier casta social se le permite subir a una expedicion pero en el caso de los Jarl, no pueden ir si tienen armas.

Estas expediciones a veces valen la pena y a veces no. Una expedicion vale la pena cuando toda aldea y toda capital involucradas en la expedicion valen la pena.

La invasion de una capital vale la pena si en el botin conseguido hay al menos tres monedas de oro por cada vikingo en la expedicion. El botin es tantas monedas de oro como defensores derrotados, potenciado o disminuido por un factor de riqueza de la tierra de la capital. Se sabe que cuando se invada la capital, cada vikingo se cobrara la vida de un defensor.

En el caso de invasion de aldeas (que no estan defendidas), valdra la pena cuando el botin que se pueda obtener sacie la sed de saqueos (15 monedas de oro o mas en cada aldea). Este se calcula como la cantidad total de crucifijos que hayan en las iglesias dentro de la aldea (y que luego seran robados). Existen ademas aldeas amuralladas, que son como las aldeas pero para valer la pena ademas hay que tener una cantidad minima de vikingos en la comitiva.

Como sabemos, los vikingos tienen una gran organizacion social que les permite ascender en la escala social. Los Jarl pueden convertirse en Karl y en ese momento ganan 10 armas en el caso de ser soldados, y 2 hijos y 2 hectareas en caso de ser granjeros. Los Karl se convierten en Thrall, pero los Thrall no escalan mas.

## Se pide:

### 1. Armar expediciones
   1. Subir un vikingo a una expedicion. Si no puede subir no debe hacerlo, y se debe avisar correspondientemente.
   2. Hacer test para probar lo que sucede al intentar subir si no se pudo, con la construccion de los objetos necesarios.
### 2. Expediciones que valen la pena
   1. Saber si una expedicion vale la pena o no.
   2. Hacer un test para probar esto, con la construccion de los objetos necesarios.
### 3. Realizar una expedicion
   - Esto implica invadir todos los objetivos involucrados (produciendo los efectos correspondientes) pero tambien dividiendo equitativamente el botin de oro de la expedicion entre los vikingos que la integraron.
### 4. Pregunta teorica
   - Aparecen los castillos, que son un nuevo posible objetivo a invadir ademas de las aldeas y capitales. ¿Pueden agregarse sin modificar codigo existente? Explicar como agregarlo. Justificar conceptualmente.
### 5. Ascenso social
   1. Hacer que un vikingo escale socialmente.
   2. Hacer un test en el que se pruebe que funcione correctamente que el vikingo Ragnar, que pertenece a los Karl, escale. Realizar las construcciones necesarias.