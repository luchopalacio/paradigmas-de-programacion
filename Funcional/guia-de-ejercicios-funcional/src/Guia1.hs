module Guia1 where
import PdePreludat

-- 1
esMultiploDeTres :: Number -> Bool
esMultiploDeTres numero = mod numero 3 == 0


-- 2
esMultiploDe :: Number -> Number -> Bool
esMultiploDe divisor dividendo = (== 0) (mod dividendo divisor)


--3
cuboDe :: Number -> Number
cuboDe = (^3)


--4
areaDeRectangulo :: Number -> Number -> Number
areaDeRectangulo = (*)


--5
esBisiesto :: Number -> Bool
esBisiesto anio = esMultiploDe 400 anio || esMultiploDe 4 anio && (not . esMultiploDe 100) anio 


--6 
celsiusToFahr :: Number -> Number
celsiusToFahr = (+32) . (*(9/5)) 


--7
fahrToCelsius :: Number -> Number
fahrToCelsius = (* (5/9)) . (+ (-32))


--8 
haceFrio :: Number -> Bool
haceFrio = (< 8) . fahrToCelsius 


--9
mcm :: Number -> Number -> Number
mcm numeroUno numeroDos = (numeroUno * numeroDos) / (gcd numeroUno numeroDos)


--10
--a 
-- dispersion :: Number -> Number -> Number -> Number
-- dispersion medUno medDos medTres = (max medUno (max medDos medTres)) - (min medUno (min medDos medTres))

dispersion :: Number -> Number -> Number -> Number
dispersion medUno medDos medTres = maximo - minimo
    where 
        maximo = max medUno (max medDos medTres)
        minimo = min medUno (min medDos medTres)

--b
diasParejos :: Number -> Number -> Number -> Bool
diasParejos medUno medDos = (<30) . dispersion medUno medDos

diasLocos :: Number -> Number -> Number -> Bool
diasLocos medUno medDos = (> 100) . dispersion medUno medDos

diasNormales :: Number -> Number -> Number -> Bool
diasNormales medUno medDos medTres = noEsLoco && noEsParejo
    where
        noEsLoco = not (diasLocos medUno medDos medTres)
        noEsParejo = not (diasParejos medUno medDos medTres)


--11
--a
pesoPino :: Number -> Number
pesoPino altura 
    | (<=30) altura  = (*3) altura 
    | otherwise      = (+ 900) . (* 2) $ (altura - 300)
--b
esPesoUtil :: Number -> Bool
esPesoUtil peso = (>= 400) peso && (<=1000) peso
--c
sirvePino :: Number -> Bool
sirvePino = esPesoUtil . pesoPino 


--12
esCuadradoPerfecto :: Number -> Bool
esCuadradoPerfecto numero = aux numero 0 1

aux :: Number -> Number -> Number -> Bool
aux buscado actual impar
    | actual == buscado = True
    | actual > buscado  = False
    | otherwise         = aux buscado (actual + impar) (impar + 2)
