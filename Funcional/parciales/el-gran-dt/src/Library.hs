module Library where
import PdePreludat

data Partido = Partido{
    golesMetidos :: Number,
    minutosJugados :: Number
}deriving (Show, Eq)

data Jugador = Jugador{
    nombre :: String,
    habilidad :: Number,
    velocidad :: Number,
    posicion :: String,
    partidos :: [Partido]
}deriving (Show, Eq)

type Equipo = [Jugador]

jugaronTodosLosPartidos :: Number -> Equipo -> [String] 
jugaronTodosLosPartidos minutos = 
    map nombre . filter (all ((>= minutos) . minutosJugados) . partidos)

cuantosMarcaronGoles :: Equipo -> Number
cuantosMarcaronGoles = length . filter (all ((> 0) . golesMetidos) . partidos)

sonVolantes :: Number -> Equipo -> Bool
sonVolantes numero = all ((=="volante")) . map posicion . filter ((>= numero) . habilidad)

type Tecnico = Jugador -> Jugador

bielsa :: Tecnico
bielsa jugador = jugador{
    velocidad = velocidad jugador * 1.5,
    habilidad = max 0 (habilidad jugador - 10) -- el max 0 es para que no me de negativo
}

gago :: Tecnico
gago jugador = jugador{
    posicion = (cambiarPosicion . posicion) jugador   
}

cambiarPosicion :: String -> String
cambiarPosicion "volante" = "defensor"
cambiarPosicion "delantero" = "volante"
cambiarPosicion pos = pos
    
menotti :: Number -> Tecnico
menotti puntos jugador = jugador{
    nombre = "Mr " ++ nombre jugador,
    habilidad = ((min 100) . (+puntos) . habilidad) jugador
}

bertolotti :: Tecnico
bertolotti = menotti 10 

vanGaal :: Tecnico 
vanGaal = id 

-- (vanGaal . menotti 10 . bielsa) messi

--a
esBueno :: Jugador -> Bool
esBueno jugador = ((> velocidad jugador) . habilidad) jugador  || ((== "volante") . posicion) jugador 

cantidadJugadoresBuenos :: Equipo -> Number
cantidadJugadoresBuenos = length . filter esBueno 

mejoroEquipo :: Tecnico -> Equipo -> Bool
mejoroEquipo tecnico equipo = (cantidadJugadoresBuenos . map tecnico) equipo > cantidadJugadoresBuenos equipo

--b
tieneBuenaEnseñanza :: Jugador -> [Tecnico] -> Bool
tieneBuenaEnseñanza jugador tecnicos = esBueno jugadorEntrenado
    where 
        jugadorEntrenado = foldl (flip ($)) jugador tecnicos 


--4
esImparable :: Jugador -> Bool
esImparable = laVieneRompiendo . partidos

laVieneRompiendo :: [Partido] -> Bool
laVieneRompiendo [] = True
laVieneRompiendo [_] = True
laVieneRompiendo (partido1:partido2:resto) = golesMetidos partido1 <= golesMetidos partido2 && laVieneRompiendo (partido2:resto)
