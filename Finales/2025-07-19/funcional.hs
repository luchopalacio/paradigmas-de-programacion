data Cafe = Cafe {
    tipo :: String,
    tamanio :: String,
    calorias :: Int,
    precio :: Int
} deriving (Show)

type Agregado = Cafe -> Cafe

aumentarPrecio :: Int -> Cafe -> Cafe
aumentarPrecio monto cafe = cafe { 
        precio = precio cafe + monto 
    }

modificarCalorias :: (Int -> Int) -> Cafe -> Cafe
modificarCalorias modificacion cafe = cafe { 
        calorias = (modificacion . calorias) cafe 
    }

extraAzucar :: Agregado
extraAzucar = aumentarPrecio 50 . modificarCalorias (*2) 

extraCapuchino :: Agregado
extraCapuchino = aumentarPrecio 100 . modificarCalorias (+10)

filtrarAgregados :: Cafe -> [Agregado] -> [Agregado]
filtrarAgregados cafe = take 5 . filter (agregadoEsCalorico cafe) 

agregadoEsCalorico ::  Cafe -> Agregado -> Bool
agregadoEsCalorico cafe agregado = ((> 100 ) . calorias . agregado) cafe

{-
Dada una lista infinita de agregados, podríamos filtrar los 5 primeros agregados que nos den 
un café con más de 100 calorías. Implemente la solución y justifique conceptualmente su respuesta.

Sí es posible gracias a la evaluación diferida de Haskell. filter no recorre toda la lista de entrada, 
sino que produce sus elementos a demanda, y take 5 solo pide los que necesita. Cuando junta cinco agregados 
que cumplen la condición, la evaluación se corta, así que la lista infinita nunca se recorre completa. 
La limitación es que, si en la lista no hay cinco agregados que dejen al café con más de 100 calorías, 
filter seguiría buscando indefinidamente y el programa no terminaría.

-}