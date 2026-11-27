module Library where
import PdePreludat

data Atraccion = Atraccion{
    nombreAtraccion :: String,
    alturaMin :: Number,
    duracion :: Number,
    opiniones :: [String],
    enMantenimiento :: Bool,
    reparaciones :: [Reparacion]
}

data Reparacion = Reparacion{
    duracionDias :: Number,
    trabajo :: Trabajo
}

type Parque = [Atraccion]

--1
queTanBuenaEs :: Atraccion -> Number
queTanBuenaEs atraccion
    | ((>10).duracion) atraccion = 100
    | ((<3).length.reparaciones) atraccion 
        = ((10 *) . length . nombreAtraccion) atraccion + ((2 *) . length . opiniones) atraccion
    | otherwise = ((10*).alturaMin) atraccion

--2
type Trabajo = Atraccion -> Atraccion

pasaPorReparacion :: Trabajo
pasaPorReparacion atraccion = atraccion{
    reparaciones = take (((subtract 1).length.reparaciones) atraccion) (reparaciones atraccion),
    enMantenimiento = (not . null . reparaciones) atraccion
}

ajusteDeTornilleria :: Number -> Trabajo
ajusteDeTornilleria tornillos atraccion = (pasaPorReparacion atraccion) {
        duracion = ((min 10).(+tornillos).duracion ) atraccion
    }

engrase :: Number -> Trabajo
engrase gramos atraccion = (pasaPorReparacion atraccion){
    alturaMin = ((+0.1*gramos) . alturaMin) atraccion,
    opiniones = opiniones atraccion ++ ["para valientes"]
}

mantenimientoElectrico :: Trabajo
mantenimientoElectrico atraccion = (pasaPorReparacion atraccion){
    opiniones = ((take 2).opiniones) atraccion
}

mantenimientoBasico :: Trabajo
mantenimientoBasico = engrase 10 . ajusteDeTornilleria 8

--3
meDaMiedito :: Atraccion -> Bool
meDaMiedito = any ((>4) . duracionDias) . reparaciones

acaCerramos :: Atraccion -> Bool
acaCerramos = (==7) . sum . map duracionDias . reparaciones

disneyNoEsistis :: Parque -> Bool
disneyNoEsistis atracciones = all sinReparaciones atraccionesChetas
    where 
        atraccionesChetas = filter ((>5) . length.nombreAtraccion) atracciones
        sinReparaciones = null . reparaciones

--4
trabajos :: Atraccion -> [Trabajo]
trabajos = map trabajo . reparaciones

reparacionesPeola :: Atraccion -> Bool
reparacionesPeola atraccion = mejoro atraccion (trabajos atraccion)

mejoro :: Atraccion -> [Trabajo] -> Bool
mejoro _ [] = True
mejoro atraccion (trabajo1:resto) = 
    queTanBuenaEs atraccion < queTanBuenaEs atraccionReparada && mejoro atraccionReparada resto 
        where
            atraccionReparada = trabajo1 atraccion

--5
realizarReparacionesPendientes :: Atraccion -> Atraccion
realizarReparacionesPendientes atraccion = foldl (flip ($)) atraccion atraccionesPendientes
    where 
        atraccionesPendientes = trabajos atraccion

--6
--lazy evaluation



