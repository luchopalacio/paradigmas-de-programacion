type Amuleto = Caballero -> Caballero

data Caballero = Caballero {
  nombre :: String,
  alma :: Int,
  vida :: Int,
  amuletosEquipados :: [String]
} deriving (Show, Eq)

equiparAmuleto :: String -> Amuleto
equiparAmuleto nombreAmuleto caballero = caballero {
    amuletosEquipados = amuletosEquipados caballero ++ [nombreAmuleto]
}

brujulaCaprichosa :: Amuleto
brujulaCaprichosa = equiparAmuleto "Brújula Caprichosa" . cambiarNombre ("Explorador " ++)

fuerzaIrrompible :: Amuleto
fuerzaIrrompible = equiparAmuleto "Fuerza Irrompible" . aumentarVida 2

cambiarNombre :: (String -> String) -> Amuleto
cambiarNombre transformacion caballero = caballero {
    nombre = transformacion (nombre caballero)
}

aumentarVida :: Int -> Amuleto
aumentarVida cantidad caballero = caballero {
    vida = vida caballero + cantidad
}

-- Segun la funcion, un grupo de caballeros puede ir a una expedicion cuando hay mas de tres caballeros fuertes
-- Un caballero es fuertes cuando su vida es mayor o igual a 5 y su alma a 80

-- a) Composicion: NO. Componer es combinar dos funciones para obtener una nueva, en la que la salida de una es la entrada de la otra. 
-- En la original, length se aplica directamente sobre la lista que resulta de evaluar filter con todos sus argumentos. 
-- Hay aplicaciones anidadas, pero no se construye una función compuesta

-- b) Aplicación Parcial: NO. Consiste en aplicar una función con menos argumentos de los que espera, obteniendo otra función que 
-- espera los restantes. En la original, filter recibe sus dos argumentos y las comparaciones dentro de la lambda reciben sus dos operandos.

-- c) Orden superior: SI. Una función es de orden superior si recibe funciones por parámetro o devuelve una función. 
--  filter recibe como argumento la lambda que determina qué caballeros conservar.

-- d) División en subtareas: NO. Consiste en descomponer un problema en subproblemas resueltos por funciones con una responsabilidad 
-- propia. En la original, el criterio de fortaleza está embebido en una lambda anónima, por lo que no queda nombrado ni puede 
-- reutilizarse o probarse por separado.

aptoParaExpedicion :: [Caballero] -> Bool
aptoParaExpedicion = (>=3) . length . filter caballeroFuerte  

caballeroFuerte :: Caballero -> Bool
caballeroFuerte caballero = vidaSuperaOIguala 5 caballero || almaMayorA 80 caballero

vidaSuperaOIguala :: Int -> Caballero -> Bool
vidaSuperaOIguala cantidad = (>= cantidad) . vida

almaMayorA :: Int -> Caballero -> Bool
almaMayorA cantidad = (> cantidad) . alma

{-
Nueva version:

a) Composición:
En aptoParaExpedición, entre (>=3), length y filter caballeroFuerte
En vidaSuperaOIguala, entre (>= cantidad) y vida
En almaMayorA, entre (> cantidad) y alma

b) Aplicación parcial:
filter caballeroFuerte: se le pasa el criterio y queda esperando la lista
(>=3), (>= cantidad) y (> cantidad): secciones que fijan un operando y quedan esperando el otro

c) Orden superior:
filter recibe a caballeroFuerte por parámetro
(.) recibe dos funciones y devuelve otra

d) División en subtareas:
El criterio de fortaleza se extrae a caballeroFuerte, que a su vez delega cada condición en vidaSuperaOIguala y almaMayorA

3- Si un caballero posee una lista infinita de amuletos equipados, responder justificando conceptualmente:

a. ¿Es posible evaluar si su nombre comienza con "Explorador " tras equiparse la Brújula Caprichosa como primer amuleto?
Sí. Para determinarlo solo se necesita evaluar el campo nombre, cuyo valor no depende de amuletosEquipados. 
Como Haskell trabaja con lazy evaluation, una expresión se evalúa únicamente cuando su valor es necesario para 
obtener el resultado. Por lo tanto, la lista infinita de amuletos nunca se evalúa y la consulta termina.

b. ¿Es posible evaluar la función aptoParaExpedición si uno de los caballeros del grupo tiene esta lista infinita de amuletos?
Sí. Para determinar si un caballero es fuerte solo se consultan su vida y su alma, y para decidir si el grupo es apto solo se 
cuentan los caballeros fuertes. En ningún momento se necesita el valor de amuletosEquipados y, gracias a la lazy evaluation, 
esa lista no se evalúa. Con evaluación ansiosa, en cambio, se intentaría construirla por completo antes de usar al caballero y 
el cómputo no terminaría, aunque la función nunca consulte los amuletos.
-}

