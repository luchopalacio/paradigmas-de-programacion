module Guia3 where
import PdePreludat

--1
fst3 :: (a,b,c) -> a
fst3 (x,_,_) = x

snd3 :: (a,b,c) -> b
snd3 (_,x,_) = x

trd3 :: (a,b,c) -> c
trd3 (_,_,x) = x

--2
aplicar :: (a -> b, a -> c) -> a -> (b, c)
aplicar (x,y) z = (x z, y z)


--3
cuentaBizarra :: (Number,Number) -> Number
cuentaBizarra (x,y) 
    | x > y         = x + y
    | y - x > 10    = y - x
    | otherwise     = x * y

--4
type Nota = Number
type Notas = (Nota,Nota)

--a
esNotaBochazo :: Number -> Bool
esNotaBochazo = (< 6)

--b
aprobo :: Notas -> Bool
aprobo (nota1,nota2) = (not . esNotaBochazo) nota1 && (not . esNotaBochazo) nota2

--c
promociono :: Notas -> Bool
promociono (nota1,nota2) = nota1 + nota2 >= 15 && sacoMasDeSiete (nota1,nota2)

sacoMasDeSiete :: Notas -> Bool
sacoMasDeSiete (nota1,nota2) = nota1 >= 7 && nota2 >= 7

--d
-- ( not . esNotaBochazo . fst ) (5,8)

--5
type ParcialesYRecuperatorios = ((Nota,Nota),(Nota,Nota))

--a
notasFinales :: ParcialesYRecuperatorios -> Notas
notasFinales ((parc1,parc2),(recup1,recup2)) = (max parc1 recup1, max parc2 recup2)

--b   
-- (not . aprobo . notasFinales) ((2,7),(6,-1))   

--c
-- (not . (== (-1)) . fst . snd) ((2,7),(6,-1)) 

--d
recuperoDeGusto :: ParcialesYRecuperatorios -> Bool
recuperoDeGusto alumno = 
   (promociono . fst) alumno && (rindioAlgunRecuperatorio . snd) alumno
    
rindioAlgunRecuperatorio :: Notas -> Bool
rindioAlgunRecuperatorio recuperatorios = (recupero . fst) recuperatorios || (recupero . snd) recuperatorios

recupero :: Nota -> Bool
recupero = not . (== (-1))


--6
type Nombre = String
type Edad = Number
type Persona = (Nombre, Edad)

edad :: Persona -> Edad
edad = snd

esMayorDeEdad :: Persona -> Bool
esMayorDeEdad = (>21) . edad

--7
calcular :: (Number,Number) -> (Number,Number)
calcular numeros = ((duplicarSiEsPar . fst) numeros , (sumarSiEsImpar . snd) numeros)

duplicarSiEsPar :: Number -> Number
duplicarSiEsPar numero 
    | even numero = numero * 2
    | otherwise   = numero

sumarSiEsImpar :: Number -> Number
sumarSiEsImpar numero 
    | odd numero = (+1) numero
    | otherwise  = numero