module Library where
import PdePreludat


-- RESOLUCION MIA EN EL PARCIAL
--1a
data Meeseeks = Meeseeks{
    nombre :: String,
    color :: String,
    horasExistencia :: Number,
    tareaActual :: String,
    historial :: [Intento]
}

data Intento = Intento{
    descripcion :: String,
    cantHoras :: Number
}

type Caja = [Meeseeks]

meeseeksGordo :: Meeseeks
meeseeksGordo = Meeseeks{
    nombre = "Mr. Meeseeks Gordo",
    color = "violeta",
    horasExistencia = 12,
    tareaActual = "lavar el piso",
    historial = [Intento "cocinar" 1, Intento "lavar ropa" 2]
}

--1b
-- Aca en la primer guarda me olvide de verificar si esta vacio y ademas me olvide los parentesis para la composicion :(
{-
colorQueMerece :: Meeseeks -> String
colorQueMerece meeseeks
    | (<2) . horasExistencia meeseeks &&  length . historial meeseeks = "celeste"
    | (<=6) . horasExistencia meeseeks = "azul"
    | (<20) . horasExistencia meeseeks && even . existencia meeseeks = "violeta"
    | otherwise = "negro"
-}

--1c
estaSufriendo :: Meeseeks -> Bool
estaSufriendo meeseeks = color meeseeks == colorQueMerece' meeseeks || 
    any (== "explicar matematica") ((map descripcion . historial) meeseeks)

--2a
-- no lo pude resolver

--2b
-- aca creo que funciona pero no se si es la mejor solucion, pero usa composicion y la logica parece ser correcta
horasDesperdiciadas :: Caja -> Number
horasDesperdiciadas  = sum . map cantHoras . concat . map historial . filter estaSufriendo

--3
felicitar :: Meeseeks -> Meeseeks 
felicitar = agregarPrefijo "Feliz " . modificarExistencia (+(-1)) -- era mas legible usar "subtract 1" pero me olvide en el parcial

asustar :: Meeseeks -> Meeseeks
asustar = agregarPrefijo " (asustado)" . modificarExistencia (+2)

reasignar :: Meeseeks -> String -> Meeseeks
reasignar meeseeks tarea = (agregarSufijo "reasignado" meeseeks){
    tareaActual = tarea
}

aterrar :: Meeseeks -> Meeseeks
aterrar = asustar . asustar . asustar

modificarExistencia :: (Number -> Number) -> Meeseeks -> Meeseeks
modificarExistencia funcion meeseeks  = meeseeks{
    horasExistencia = (max 0 . funcion . horasExistencia) meeseeks
}

-- Sobre estas funciones sabia que tenia que hacerlas mas genericas pero no me salio en el momento
agregarSufijo :: String -> Meeseeks -> Meeseeks
agregarSufijo  cadena meeseeks= meeseeks{
    nombre = nombre meeseeks ++ cadena
}

agregarPrefijo :: String -> Meeseeks -> Meeseeks
agregarPrefijo cadena meeseeks  = meeseeks{
    nombre = cadena ++ nombre meeseeks
}

--b
-- (aterrar . reasignar "buscar el control remoto" . asustar . felicitar) meeseeksGordo

--4
-- en el parcial defini lo de abajo, lo cual no era correcto

-- type Criterio = Ord a => (Meeseeks -> a)

cajaOrdenada :: Ord a => Caja -> (Meeseeks -> a) -> Bool
cajaOrdenada [] _= True
cajaOrdenada (m1:m2:resto) criterio = 
    criterio m1 <= criterio m2 && cajaOrdenada (m2:resto) criterio

--b
-- en este punto hable sobre lazy evaluation, cosa que creo que hice bien


--  -----RESOLUCION CORREGIDA------

--1b
colorQueMerece' :: Meeseeks -> String
colorQueMerece' meeseeks
    | ((< 2). horasExistencia $ meeseeks) && (null . historial $ meeseeks) = "celeste"
    | (<=6) . horasExistencia $ meeseeks = "azul"
    | ((< 20) . horasExistencia $ meeseeks) && (even . horasExistencia $ meeseeks) = "violeta"
    | otherwise = "negro"

--1c
estaSufriendo' :: Meeseeks -> Bool
estaSufriendo' meeseeks = color meeseeks /= colorQueMerece' meeseeks || 
    any (== "explicar matematica") ((map descripcion . historial) meeseeks)

--2a
cajaAgotadora :: Number -> Caja -> Bool
cajaAgotadora cantidadHoras = any (all ((> cantidadHoras) . cantHoras) . historial)

--3
modificarNombre :: (String -> String) -> Meeseeks -> Meeseeks
modificarNombre funcion meeseeks = meeseeks {
    nombre = funcion (nombre meeseeks)
}

modificarHoras :: (Number -> Number) -> Meeseeks -> Meeseeks
modificarHoras funcion meeseeks = meeseeks {
    horasExistencia = max 0 (funcion (horasExistencia meeseeks))
}

felicitar' :: Meeseeks -> Meeseeks
felicitar' = modificarNombre ("Feliz " ++). modificarHoras (subtract 1)

asustar' :: Meeseeks -> Meeseeks
asustar' = modificarNombre (++ " (asustado)") . modificarHoras (+ 2)

reasignar' :: String -> Meeseeks -> Meeseeks
reasignar' nuevaTarea meeseeks = (modificarNombre (++ " (reasignado)") meeseeks){ 
    tareaActual = nuevaTarea 
}

aterrar' :: Meeseeks -> Meeseeks
aterrar' = asustar . asustar . asustar

--4
type Criterio a = Meeseeks -> a

cajaOrdenada' :: Ord a => Criterio a -> Caja -> Bool
cajaOrdenada' _ [] = True
cajaOrdenada' _ [_] = True
cajaOrdenada' criterio (m1:m2:resto) = criterio m1 <= criterio m2 && cajaOrdenada' criterio (m2:resto)

