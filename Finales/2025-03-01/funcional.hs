data Guerrero = UnGuerrero {
    nombre :: String,
    habilidad :: Habilidad,
    caracteristicas :: [String]
}

type Habilidad = Int 
type Maestro = Guerrero -> Bool

habilidoso :: Habilidad -> Guerrero -> Bool
habilidoso minimo guerrero = habilidad guerrero >= minimo

honorable :: Guerrero -> Bool
honorable = not . elem "deshonra" . caracteristicas 

unMaestro :: Maestro
unMaestro = habilidoso 7

otroMaestro :: Maestro
otroMaestro = honorable

reclutas :: Maestro -> [Guerrero] -> [String]
reclutas maestro = map nombre . filter maestro

-- > reclutas unMaestro muchosGuerreros 
-- > reclutas otroMaestro muchosGuerreros