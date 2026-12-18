f :: (Int -> Bool) -> [ ( a, [Int] ) ] -> Bool
f h = ( > 15 ) . sum . filter h . snd . head

sumatoriaMayorA15 cond ((_, numeros):_) = sumarLosQueCumplan cond numeros 0 > 15

sumarLosQueCumplan _ [] sumatoria = sumatoria
sumarLosQueCumplan cond (numero:resto) sumatoria
    | cond numero = sumarLosQueCumplan cond resto (sumatoria + numero)
    | otherwise = sumarLosQueCumplan cond resto sumatoria

{-
a. La función f es de orden superior.
VERDADERO, ya que uno de sus argumentos (h) es una funcion. Una funcion de orden superior debe tener como argumento a otra funcion

b. Se utiliza aplicación parcial en la definición de f.
VERDADERO, se usa aplicacion parcial en ( > 15) ya que el operador ">" es una funcion que espera dos valores y se le esta pasando uno solo
y se convierte en una nueva funcion que espera un solo valor. Y tambien en "filter h" ya que filter espera una funcion booleana del tipo de la lista
y una lista, y en este caso se le esta pasando la funcion booleana, por lo que se convierte en una nueva funcion que espera una lista.

c. La función f no termina de evaluarse si se usan listas infinitas en los argumentos (justificar para ambas listas).
Tenemos tres casos: A: [ (a, ListaInfinita ) ], B: Infinita-> [ (a, ListaNoInfinita) ] y C: B: Infinita-> [ (a, ListaInfinita) ]

Para A: VERDADERO, no termina. filter por sí solo no es el problema, ya que por lazy evaluation puede ir devolviendo elementos a 
medida que se los piden. El problema es sum, que necesita todos los elementos para poder dar un resultado, por lo que le pide a 
filter la lista completa y esta nunca termina.

Para B: FALSO, si termina. Por lazy evaluation, head sólo evalúa el primer elemento de la lista externa y no necesita recorrer el resto. 
Como la lista interna de ese elemento es finita, filter y sum terminan.

Para C: VERDADERO, no termina. Que la lista externa sea infinita no es un problema por lo explicado en B, pero la lista interna tambien 
lo es, asi que sum se queda esperando infinitamente como en A.

d. La definición de f es más expresiva que la función sumatoriaMayorA15.
FALSO, se estan usando letras sin valor semantico para el lector, lo que hace dificil distinguir QUE es lo que hace la funcion.

e. La definición de f es más declarativa que la función sumatoriaMayorA15.
VERDADERO. f delega el recorrido, la selección de elementos y la acumulación en funciones ya existentes (filter y sum), describiendo 
QUe se quiere obtener: la suma de los números que cumplen h, y si esta supera 15. En cambio, en sumatoriaMayorA15 se define el COMO: 
se recorre la lista con recursion explicita, se decide en cada paso si incluir el elemento y se maneja a mano un acumulador. 
Que esa logica este en una funcion auxiliar no la hace mas declarativa, solo la mueve de lugar.
-}

