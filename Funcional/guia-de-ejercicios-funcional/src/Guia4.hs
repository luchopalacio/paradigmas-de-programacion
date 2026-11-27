module Guia4 where
import PdePreludat
import GHC.Num (Num)
import GHC.Base (DoubleBox)

--1
-- sin fold
sum' :: [Number] -> Number
sum' [] = 0
sum' (x:xs) = x + sum' (xs)

-- con fold
sum'' :: [Number] -> Number
sum'' = foldl (+) 0 


--2
frecuenciasCardiacas :: [Number]
frecuenciasCardiacas = [80, 100, 120, 128, 130, 123, 125]

--a
promedioFrecuenciaCardiaca :: [Number] -> Number
promedioFrecuenciaCardiaca frecuencias =  (sum frecuencias) / (length frecuencias)

--b
numeroPosicion :: Number -> Number
numeroPosicion = floor . (/10)

frecuenciaCardiacaMinuto ::  Number -> Number
frecuenciaCardiacaMinuto = (frecuenciasCardiacas !!) . numeroPosicion

--c
frecuenciaHastaMomento :: Number -> [Number]
frecuenciaHastaMomento minuto = take cantidadMuestras frecuenciasCardiacas 
    where cantidadMuestras = (numeroPosicion minuto) + 1

-- usando composicion y eta reduction (me gusta mas la otra forma)
frecuenciaHastaMomento' :: Number -> [Number]
frecuenciaHastaMomento' = (`take` frecuenciasCardiacas) . (+1) . numeroPosicion


--3
esCapicua :: Eq a => [[a]] -> Bool
esCapicua sublistas = listaAplanada == reverse listaAplanada
    where listaAplanada = concat sublistas

-- usando lambda y eta reduction
esCapicua' :: Eq a => [[a]] -> Bool
esCapicua' = (\lista -> lista == reverse lista) . concat

-- tercer version
esCapicua'' :: Eq a => [[a]] -> Bool
esCapicua'' = esPalindromo . concat
    where esPalindromo xs = xs == reverse xs


--4
--a
type HorariosYLlamadas = (String, [Number])
type InformacionLlamadas = (HorariosYLlamadas, HorariosYLlamadas)

infoLlamadas :: InformacionLlamadas
infoLlamadas = (("horarioReducido", [20,10,25,15]), ("horarioNormal", [10,5,8,2,9,10]))

horarioReducido :: InformacionLlamadas -> HorariosYLlamadas
horarioReducido = fst

horarioNormal :: InformacionLlamadas -> HorariosYLlamadas
horarioNormal = snd

cantidadMinutos :: HorariosYLlamadas -> Number
cantidadMinutos = sum . snd 

cantidadLlamadas :: HorariosYLlamadas -> Number
cantidadLlamadas = length . snd

nombreHorario :: HorariosYLlamadas -> String
nombreHorario = fst

compararSegun :: (HorariosYLlamadas -> Number) -> String
compararSegun criterio 
    | (criterio . horarioReducido) infoLlamadas >= (criterio . horarioNormal) infoLlamadas = (nombreHorario . horarioReducido) infoLlamadas
    | otherwise = (nombreHorario . horarioNormal) infoLlamadas

cuandoHabloMasMinutos :: String
cuandoHabloMasMinutos = compararSegun cantidadMinutos

--b
cuandoHizoMasLlamadas :: String
cuandoHizoMasLlamadas = compararSegun cantidadLlamadas





