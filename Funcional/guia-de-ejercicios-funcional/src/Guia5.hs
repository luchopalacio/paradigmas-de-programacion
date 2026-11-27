module Guia5 where
import PdePreludat

--1
existsAny :: (a -> Bool) -> (a,a,a) -> Bool
existsAny f (x,y,z) = f x || f y || f z

--2
mejor :: (Number -> Number) -> (Number -> Number) -> Number -> Number
mejor f g n = max (f n) (g n)

--3
aplicarPar :: (a -> b) -> (a,a) -> (b,b)
aplicarPar f (x,y) = (f x, f y)

--4 
parDeFns :: (Number -> a) -> (Number -> b) -> Number -> (a,b)
parDeFns f g n = (f n, g n)

--5
esMultiploDeAlguno :: Number -> [Number] -> Bool
esMultiploDeAlguno multiplo = any ((== 0) . mod multiplo) 

--6
promedios :: [[Number]] -> [Number]
promedios = map promedio

promedio :: [Number] -> Number
promedio lista = sum lista / length lista

--7
promediosSinAplazos :: [[Number]] -> [Number]
promediosSinAplazos = map promedioFiltrado

promedioFiltrado :: [Number] -> Number
promedioFiltrado = promedio . filter (>=4)

--8
mejoresNotas :: [[Number]] -> [Number]
mejoresNotas = map maximum 

--9
aprobo :: [Number] -> Bool
aprobo = (>= 6) . minimum 

--10
aprobaron :: [[Number]] -> [[Number]]
aprobaron = filter aprobo 

--11
divisores :: Number -> [Number]
divisores n = filter ((==0) . mod n) [1..n]

--12
-- use recursividad porque la funcion es literalmente la definicion de any (?)
exists :: (a -> Bool) -> [a] -> Bool
exists f [] = False
exists f (x:xs) = f x || exists f xs

-- aca la hice con any para que se vea que es exactamente lo mismo
exists' :: (a -> Bool) -> [a] -> Bool
exists' = any

--13
--No entendi a que se referia con (...algo...) asi que no lo puse
hayAlgunNegativo :: [Number] -> Bool
hayAlgunNegativo = exists (<0) 


--14
-- con recursividad
aplicarFunciones :: [(a -> Number)] -> a -> [Number]
aplicarFunciones [] _ = []
aplicarFunciones (x:xs) valor = x valor : aplicarFunciones xs valor

-- con map (con lambda)
aplicarFunciones' :: [(a->b)] -> a -> [b]
aplicarFunciones' funciones valor = map (\f -> f valor) funciones

-- con map (sin lambda)
aplicarFunciones'' :: [(a->b)] -> a -> [b]
aplicarFunciones'' funciones valor = map ($ valor) funciones


--15
sumaF :: [(Number -> Number)] -> Number -> Number
sumaF f = sum . aplicarFunciones f


--16
subirHabilidad :: Number -> [Number] -> [Number]
subirHabilidad n = map (subirJugador n) 

subirJugador :: Number -> Number -> Number
subirJugador n jugador = min 12 (jugador + n)


--17
--con composicion
flimitada :: (Number -> Number) -> Number -> Number
flimitada f = min 12 . max 0 . f 

-- con operador $
flimitada' :: (Number -> Number) -> Number -> Number
flimitada' f n = min 12 $ max 0 $ f n

--a
cambiarHabilidad :: (Number -> Number) -> [Number] -> [Number]
cambiarHabilidad f = map (flimitada f) 

--b
--cambiarHabilidad (max 4) [2,4,5,3,8]


--18
-- takeWhile :: (a -> Bool) -> [a] -> [a]
-- recibe una funcion y una lista, y devuelve una lista con los primeros n elementos que cumplen la condicion de la funcion pasada
-- > takeWhile even [2,4,6,8,9,12,41,21]  <-- corta en 9 porque dejo de ser par
-- > [2,4,6,8] 

--19
primerosPares :: [Number] -> [Number]
primerosPares = takeWhile even 

primerosDivisores ::  Number -> [Number] -> [Number]
primerosDivisores n = takeWhile ((== 0) . (mod n)) 

primerosNoDivisores :: Number -> [Number] -> [Number]
primerosNoDivisores n = takeWhile (not . (== 0) . (mod n))

--20
-- lo hice con recursividad porque no sabia como hacerlo con orden superior (creo q se usaba la funcion "zip" o "zipWith" que no vimos en la cursada)
huboMesMejorDe :: [Number] -> [Number] -> Number -> Bool
huboMesMejorDe [] [] _ = False
huboMesMejorDe (i:is) (e:es) n = i - e > n || huboMesMejorDe is es n

--21
--a
crecimientoAnual :: Number -> Number
crecimientoAnual edad
    | edad >= 1 && edad <= 10 = 24 - (edad * 2)
    | edad >= 11 && edad <= 15 = 4
    | edad >= 16 && edad <= 17 = 2
    | edad >= 18 && edad <= 19 = 1
    | otherwise = 0

--b
rango :: Number -> Number -> [Number]
rango x y = [x..y]

crecimientoEntreEdades :: Number -> Number -> Number
crecimientoEntreEdades edad1 = sum . map crecimientoAnual . rango edad1 

--c
alturasEnUnAnio :: Number -> [Number] -> [Number]
alturasEnUnAnio edad  = map  ((+) (crecimientoAnual edad)) 

-- version con eta reduction
alturasEnUnAnio' :: Number -> [Number] -> [Number]
alturasEnUnAnio' = map . (+) . crecimientoAnual  

--d
alturaEnEdades :: Number -> Number -> [Number] -> [Number]
alturaEnEdades altura edadActual = map ((+ altura) . crecimientoEntreEdades edadActual)

--22
lluviasEnero :: [Number]
lluviasEnero = [0,2,5,1,34,2,0,21,0,0,0,5,9,18,4,0]

-- (este no lo pude hacer solo)
rachasLluvia :: [Number] -> [[Number]]
rachasLluvia [] = []
rachasLluvia xs = racha : rachasLluvia resto
    where
        xs1   = dropWhile (== 0) xs
        racha = takeWhile (> 0) xs1
        resto = dropWhile (> 0) xs1

-- version 2
rachasLluvia' :: [Number] -> [[Number]]
rachasLluvia' [] = []
rachasLluvia' xs = takeWhile (>0) (dropWhile (==0) xs) : rachasLluvia' (dropWhile (>0) (dropWhile (==0) xs))

--b
mayorRachaLluvias :: [Number] -> Number
mayorRachaLluvias = maximum . (map length) . rachasLluvia

--23
-- la solucion con foldr es la misma
sumatoria :: [Number] -> Number
sumatoria = foldl (+) 0 

--24
productoria :: [Number] -> Number
productoria = foldr (*) 1 

--25
dispersion :: [Number] -> Number
dispersion [] = 0
dispersion (x:xs) = foldr max x xs - foldr min x xs
