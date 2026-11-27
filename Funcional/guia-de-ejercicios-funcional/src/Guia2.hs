module Guia2 where
import PdePreludat

--1
{-Definir una función siguiente, que al invocarla con un número cualquiera me devuelve el resultado de sumar a ese 
número el 1. 
Main> siguiente 3
4
-} 
siguiente :: Number -> Number 
siguiente = (+1) 


--2
{--Definir la función mitad que al invocarla con un número cualquiera me devuelve la mitad de dicho número, ej: 
Main> mitad 5
2.5
--}
mitad :: Number -> Number
mitad = (/2) 

--3
{-Definir una función inversa, que invocando a la función con un número cualquiera me devuelva su inversa. 
Main> inversa 4
0.25
Main> inversa 0.5
2.0
-}
inversa :: Number -> Number
inversa = (1/)

--4
{-Definir una función triple, que invocando a la función con un número cualquiera me devuelva el triple del mismo.
Main> triple 5 
15
-}
triple :: Number -> Number
triple = (3*)

--5
{-Definir una función esNumeroPositivo, que invocando a la función con un número cualquiera me devuelva true si 
el número es positivo y false en caso contrario. 
Main> esNumeroPositivo (-5)
False
Main> esNumeroPositivo 0.99
True 
-}
esNumeroPositivo :: Number -> Bool
esNumeroPositivo = (0 <=)

--6
{-Resolver la función del ejercicio 2 de la guía anterior esMultiploDe/2, utilizando aplicación parcial y composición.
-}
esMultiploDe :: Number -> Number -> Bool
esMultiploDe divisor = (== 0) . (`mod` divisor)

--7
{-Resolver la función del ejercicio 5 de la guía anterior esBisiesto/1, utilizando aplicación parcial y composición.
-}
esBisiesto :: Number -> Bool
esBisiesto anio = esMultiploDe 400 anio || esMultiploDe 4 anio && (not . esMultiploDe 100) anio 

--8
{-Resolver la función inversaRaizCuadrada/1, que dado un número n, devuelve la inversa de su raíz cuadrada. 
Main> inversaRaizCuadrada 4 
0.5 
Nota: Resolverlo utilizando la función inversa Ej. 2.3, sqrt y composición.
-}
inversaRaizCuadrada :: Number -> Number
inversaRaizCuadrada = inversa . sqrt

--9
{-Definir una función incrementaMCuadradoN, que invocándola con 2 números m y n, incrementa un valor m al cuadrado de
n por Ej: 
Main> incrementMCuadradoN 3 2 
11 
Incrementa 2 al cuadrado de 3, da como resultado 11. Nota: Resolverlo utilizando aplicación parcial y composición. 
-}
--incrementaMCuadradoN m n = n + m^2
incrementaMCuadradoN :: Number -> Number -> Number
incrementaMCuadradoN m n = ((+ n) . (^2)) m

--10
{-Definir una función esResultadoPar/2, que invocándola con número n y otro m, devuelve true si el resultado de elevar
n a m es par. 
Main> esResultadoPar 2 5 
True 
Main> esResultadoPar 3 2
False 
Nota Obvia: Resolverlo utilizando aplicación parcial y composición.
-}
esResultadoPar :: Number -> Number -> Bool 
esResultadoPar n = (esPar . (n^))

esPar :: Number -> Bool
esPar = (== 0) . (`mod` 2) 

