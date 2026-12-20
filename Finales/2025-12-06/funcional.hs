data Pollo = Pollo {
    peso :: Int,
    estadoSalud :: Bool,
    descripcion :: String
}

type Criadero = [Pollo]

pollo1 :: Pollo
pollo1 = Pollo 5 True "Pollo saludable"

pollo2 :: Pollo
pollo2 = Pollo 10 True "Pollo gordo"

pollo3 :: Pollo
pollo3 = Pollo 3 False "Pollo desnutrido"

criadero :: Criadero
criadero = [pollo1, pollo2, pollo3]

sanar :: Pollo -> Pollo
sanar (Pollo peso _ descripcion) =
    Pollo peso True descripcion

aumentarPeso :: Int -> Pollo -> Pollo
aumentarPeso incremento (Pollo peso salud descripcion) =
    Pollo (peso + incremento) salud descripcion

agregarDescripcion :: [Char] -> Pollo -> Pollo
agregarDescripcion agregado (Pollo peso salud descripcion) =
    Pollo peso salud (agregado ++ descripcion)

vacuna :: Pollo -> Pollo
vacuna  = aumentarPeso 10 . sanar  

antibiotico :: Int -> Pollo -> Pollo
antibiotico dosis = aumentarPeso (-dosis) . sanar 

pastillitasDeColores :: String -> Pollo -> Pollo
pastillitasDeColores = agregarDescripcion 

{- 
i. Suministrar a todos los pollos una vacuna
> map vacuna criadero

ii. Suministrar a todos los pollos una pastilla verde.
> map (pastillitasDeColores "verde") criadero

iii. Suministrar a todos los pollos un antibiótico con dosis 5.
> map (antibiotico 5) criadero

Justificar los principales conceptos aplicados en la solución, incluyendo (pero no limitándose a) aplicación parcial y composición, 
señalando dónde fueron utilizados y explicando qué ventajas tienen.

Aplicacion parcial: Se utiliza en vacuna (aumentarPeso 10), en antibiotico (aumentarPeso (-dosis)) y en las invocaciones antibiotico 5 y 
pastillitasDeColores "verde". La aplicación parcial consiste en pasarle a una función menos argumentos de los que necesita, lo que devuelve 
una nueva función que espera los restantes. Por ejemplo, aumentarPeso necesita un número y un pollo; al darle solo el número queda una 
función que espera un pollo. Lo mismo pasa con antibiotico 5 y pastillitasDeColores "verde": cada una queda esperando únicamente al pollo.
Ventaja: permite construir funciones específicas (una vacuna, un antibiótico de dosis 5, una pastilla verde) a partir de funciones generales, 
sin escribir código repetido. Además, es lo que permite pasarle a map una función de un solo argumento, que es lo que map necesita, aun cuando 
el medicamento original necesite más parámetros.

Composicion: Se utiliza en vacuna (aumentarPeso 10 . sanar) y en antibiotico (aumentarPeso (-dosis) . sanar). El operador . combina dos funciones en una nueva, 
como una línea de montaje: el resultado de la función de la derecha pasa a ser la entrada de la de la izquierda. Por eso se ejecuta primero sanar y después 
aumentarPeso. Para que funcione, la salida de una función debe coincidir con la entrada de la siguiente: sanar devuelve un pollo, y ese pollo es justo lo que 
espera aumentarPeso una vez aplicado parcialmente. En este caso el orden no altera el resultado, porque cada función modifica un campo distinto (la salud 
y el peso), pero en general sí importa.
Ventaja: permite definir los medicamentos combinando funciones pequeñas que ya existen (sanar, aumentarPeso), sin duplicar lógica ni escribir una función nueva 
que reciba y arme el pollo a mano. Si cambia el comportamiento de sanar, vacuna y antibiótico lo heredan automáticamente.

Orden superior: Se utiliza en map, para aplicar un medicamento a todos los pollos del criadero. Una función es de orden superior si recibe funciones como 
argumento o devuelve funciones. map recibe una función y una lista, y devuelve la lista con la función aplicada a cada elemento.
Ventaja: map no sabe nada de los medicamentos, solo aplica lo que le pasen. Si mañana aparece un medicamento nuevo, alcanza con definirlo como una función 
Pollo -> Pollo y pasárselo a map, sin modificar nada de lo existente. Esto cumple con el requisito de que el diseño permita agregar y quitar 
medicamentos de forma flexible.

Notacion point-free: Se utiliza en vacuna, antibiotico y pastillitasDeColores. Consiste en definir una función sin nombrar explícitamente su último argumento. 
En vacuna y antibiotico se omite el pollo (en antibiotico la dosis sí se nombra, porque se usa en el cuerpo). En pastillitasDeColores se omiten tanto el color 
como el pollo, ya que la función es directamente agregarDescripcion.
Ventaja: el código es más corto y expresivo, y deja ver qué hace la función (una composición o una aplicación parcial) en lugar de cómo manipula sus datos. 
Además evita nombrar variables que solo "pasan de largo" sin aportar información.
-}
