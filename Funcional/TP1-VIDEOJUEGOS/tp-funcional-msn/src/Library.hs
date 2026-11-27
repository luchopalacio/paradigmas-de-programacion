
module Library where
import PdePreludat

-- ***Modelamos el Dominio*** --
--Modelamos alias para mejorar la expresividad
type Titulo = String
type AnioLanzamiento = Number
type Expansiones = [String]
type PrecioBase = Number

data Videojuego = Videojuego{
    titulo :: Titulo,
    anioLanzamiento :: AnioLanzamiento,
    expansiones :: Expansiones,
    precioBase :: PrecioBase
}deriving (Show, Eq)


--Punto 1
zelda :: Videojuego
zelda = Videojuego{
    titulo = "The Legend of Zelda",
    anioLanzamiento = 1986,
    expansiones = ["Breath", "Tears", "Echoes", "Awakening"],
    precioBase = 3000
}
pacman :: Videojuego
pacman = Videojuego{
    titulo = "Pac-Man",
    anioLanzamiento = 1980,
    expansiones = ["Championship"],
    precioBase = 200
}
hollowKnight :: Videojuego
hollowKnight = Videojuego{
    titulo = "Hollow Knight",
    anioLanzamiento = 2017,
    expansiones = [],
    precioBase = 500
}
cyberpunk :: Videojuego
cyberpunk = Videojuego{
    titulo = "Cyberpunk 2077",
    anioLanzamiento = 2020,
    expansiones = ["Phantom Liberty"],
    precioBase = 4000
}
hades :: Videojuego
hades = Videojuego{
    titulo = "Hades",
    anioLanzamiento = 2020,
    expansiones = [],
    precioBase = 1000
}
witcher3 :: Videojuego
witcher3 = Videojuego{
    titulo = "The Witcher 3",
    anioLanzamiento = 2015,
    expansiones = ["Hearts of Stone"],
    precioBase = 2000
}
skyrim :: Videojuego
skyrim = Videojuego{
    titulo = "Skyrim",
    anioLanzamiento = 2011,
    expansiones = ["Dragonborn", "Dawnguard"],
    precioBase = 1000
}
ageOfEmpires :: Videojuego
ageOfEmpires = Videojuego{
    titulo = "Age of Empires II",
    anioLanzamiento = 1999,
    expansiones = [],
    precioBase = 500
}
alanWake :: Videojuego
alanWake = Videojuego{
    titulo = "Alan Wake",
    anioLanzamiento = 2010,
    expansiones = ["The Writer", "The Director Edition"],
    precioBase = 800
}
deathStranding :: Videojuego
deathStranding = Videojuego{
    titulo = "Death Stranding",
    anioLanzamiento = 2019,
    expansiones = ["director cut", "Directors"],
    precioBase = 3000
}
control :: Videojuego
control = Videojuego{
    titulo = "Control",
    anioLanzamiento = 2019,
    expansiones = ["Foundation", "AWE"],
    precioBase = 2000
}
rimworld :: Videojuego
rimworld = Videojuego{
    titulo = "Rimworld",
    anioLanzamiento = 2018,
    expansiones = ["Ideology", "Biotech", "Royalty"],
    precioBase = 1500
}
stellaris :: Videojuego
stellaris = Videojuego{
    titulo = "Stellaris",
    anioLanzamiento = 2016,
    expansiones = ["Utopia", "Megacorp", "Federations"],
    precioBase = 2000
}

esValorDeCulto :: Videojuego -> Bool
esValorDeCulto  =  (< 1990) . anioLanzamiento 

esClasicoQueSeReinvento :: Videojuego -> Bool
esClasicoQueSeReinvento videojuego = esValorDeCulto videojuego && ((> 3) . (length . expansiones)) videojuego 

noEsSostenidoPorLaComunidad :: Videojuego -> Bool
noEsSostenidoPorLaComunidad = null . expansiones 

impactoGenerado :: Videojuego -> Number
impactoGenerado videojuego
    | esClasicoQueSeReinvento videojuego = ((precioBase videojuego *) . (length . expansiones)) videojuego
    | esValorDeCulto videojuego = precioBase videojuego + 200 * (1990 - anioLanzamiento videojuego)
    | noEsSostenidoPorLaComunidad videojuego = precioBase videojuego / 2
    | otherwise = precioBase videojuego + ((50 *) . (length . expansiones)) videojuego


--  Punto 2.a) matias
algunaExpansionDeCulto :: Videojuego -> Bool
algunaExpansionDeCulto = any (elem "Director" . words) . expansiones


--  Punto 2.b) fran 
esJuegoDeNicho :: Number -> Videojuego -> Bool
esJuegoDeNicho maximo = (<= maximo) . length . filter ((> 10) . length) . expansiones


-- Punto 2.c) lucho
tieneTituloDenso :: Number -> Videojuego -> Bool
tieneTituloDenso cantidadLetras = all ((> cantidadLetras) . length) . words . titulo  


-- Punto 3.a) todos los integrantes

type Evento = Videojuego -> Videojuego

lanzarUnaExpansion :: String -> Evento
lanzarUnaExpansion nuevaExpansion videojuego = videojuego {
    expansiones = expansiones videojuego ++ [nuevaExpansion],
    precioBase = precioBase videojuego + ((+ 100) . (*30) . length) (expansiones videojuego)
}


-- punto 3.b) matias
parchear :: Number -> Evento
parchear longitudMinima videojuego = videojuego {
    expansiones = expansionesLogranSobrevivir longitudMinima videojuego,
    precioBase = precioBase videojuego + ((*100) . length) (expansionesLogranSobrevivir longitudMinima videojuego)
}
expansionesLogranSobrevivir :: Number -> Videojuego -> Expansiones 
expansionesLogranSobrevivir  longitudMinima  = filter (( >= longitudMinima). length) . expansiones 


-- Punto 3.c) fran 
remasterizar :: Evento
remasterizar videojuego = videojuego {
    precioBase = precioBase videojuego + ((* 100) . length) (titulo videojuego),
    titulo = titulo videojuego ++ " Remastered"
}


-- punto 3.d) lucho
relanzar :: Evento
relanzar videojuego = videojuego {
    titulo = titulo videojuego ++ " Legacy",
    precioBase = 2*(precioBase videojuego),
    expansiones = (expansiones videojuego) ++ ["Director's Cut"]
}


-- punto 4) 

-- > (relanzar .  remasterizar .  parchear 8 . lanzarUnaExpansion "phantom liberty") cyberpunk

-- PARTE 2

type NumeroTemporada = Number
type CriterioComparador = (Videojuego -> Number)

data Temporada = Temporada {
    numero :: NumeroTemporada,
    eventos :: [Evento]
}

temporada2021 :: Temporada
temporada2021 = Temporada{
    numero = 2021,
    eventos = [lanzarUnaExpansion "Parche", parchear 6]
}
temporada2022 :: Temporada
temporada2022 = Temporada{
    numero = 2022,
    eventos = [parchear 8, remasterizar, relanzar]
}
temporada2023 :: Temporada
temporada2023 = Temporada{
    numero = 2023,
    eventos = [lanzarUnaExpansion "DLC1", parchear 5, remasterizar, relanzar]
}
temporadaVacia :: Temporada
temporadaVacia = Temporada{
    numero = 0,
    eventos = []
}

-- Funcion de filtrado generico (Evalua la condicion siempre contra el juegoBase original)
pasarTemporadaSegun :: (Evento -> Videojuego -> Bool) -> Temporada -> Videojuego -> Videojuego
pasarTemporadaSegun condicionDeFiltro temporada juegoBase = 
    foldl (\juegoEnProceso eventoAplicar -> eventoAplicar juegoEnProceso) juegoBase eventosQueCumplen
    where
        eventosQueCumplen = filter (\evento -> condicionDeFiltro evento juegoBase) (eventos temporada)


-- 1.1 a) Reflejar el paso de una temporada
pasarTemporada :: Temporada -> Videojuego -> Videojuego
pasarTemporada = pasarTemporadaSegun (\_ _ -> True)
--pasarTemporada temporada juegoBase = pasarTemporadaSegun (\_ _ -> True) temporada juegoBase


-- 1.1 b) Saber si un evento mejora el videojuego según un criterio
mejoro :: CriterioComparador -> Evento -> Videojuego -> Bool
mejoro criterio evento videojuego = criterio (evento videojuego) > criterio videojuego

disminuye :: CriterioComparador -> Evento -> Videojuego -> Bool
disminuye criterio evento videojuego = criterio (evento videojuego) < criterio videojuego


-- 1.2  mati
soloMejoranPrecio :: Temporada -> Videojuego -> Videojuego
soloMejoranPrecio = pasarTemporadaSegun (mejoro precioBase)


-- 1.3  lucho
soloAchicanCatalogo :: Temporada -> Videojuego -> Videojuego
soloAchicanCatalogo = pasarTemporadaSegun (disminuye (length . expansiones))


-- 1.4  fran
soloMejoranImpacto :: Temporada -> Videojuego -> Videojuego
soloMejoranImpacto = pasarTemporadaSegun (mejoro impactoGenerado)


-- 2.1  mati
preciosAscendentes :: [Evento] -> Videojuego -> Bool
preciosAscendentes eventos videojuego = verificarAscenso eventos videojuego (precioBase videojuego)

verificarAscenso :: [Evento] -> Videojuego -> Number -> Bool
verificarAscenso [] _ _ = True
verificarAscenso (eventoActual:eventosRestantes) juegoActual precioPrevio =
    precioNuevo > precioPrevio && verificarAscenso eventosRestantes juegoModificado precioNuevo
  where
    juegoModificado = eventoActual juegoActual
    precioNuevo = precioBase juegoModificado


--  2.2  lucho
juegosOrdenadosPor :: Ord a => (Videojuego -> a) -> [Videojuego] -> Bool
juegosOrdenadosPor _ [_] = True
juegosOrdenadosPor criterio (juego1:juego2:resto) =
    criterio juego1 <= criterio juego2 && juegosOrdenadosPor criterio (juego2:resto)


--  2.3  fran
impactoEnAumento :: [Temporada] -> Videojuego -> Bool
impactoEnAumento [] _ = False
impactoEnAumento temporadas videojuego = verificarImpactoEnAumento temporadas videojuego (impactoGenerado videojuego)

verificarImpactoEnAumento :: [Temporada] -> Videojuego -> Number -> Bool
verificarImpactoEnAumento [] _ _ = True
verificarImpactoEnAumento (temporadaActual:temporadasRestantes) juegoActual impactoPrevio =
    impactoNuevo > impactoPrevio && verificarImpactoEnAumento temporadasRestantes juegoModificado impactoNuevo
    where 
        juegoModificado = pasarTemporada temporadaActual juegoActual
        impactoNuevo = impactoGenerado juegoModificado
    

--  3.2  lucho

{-
Juegos ordenados: Definir una lista infinita "juegosInfinitos" que comience con zelda y hollow, y luego cicle 
infinitamente entre witcher3 y cyberpunk. ¿Puede haber un resultado posible para juegosOrdenadosPor aplicado a 
juegosInfinitos? Justificarlo relacionándolo con conceptos vistos en la materia.
-}

juegosInfinitos :: [Videojuego]
juegosInfinitos = zelda : hollowKnight : cycle [witcher3, cyberpunk]

{-
> juegosOrdenadosPor precioBase juegosInfinitos

Si, puede obtenerse un resultado posible, que es False. Esto se debe a que Haskell utiliza lazy evaluation, 
por lo que solo evalua los elementos necesarios para obtener una respuesta. En la lista juegosInfinitos, al 
aplicar el criterio precioBase, la primera comparacion ya resulta falsa (zelda tiene precio 3000 y hollowKnight 
tiene precio 500). Como la funcion utiliza &&, se produce cortocircuito y devuelve False sin necesidad de recorrer 
el resto de la lista infinita. Si, en cambio, utilizaria un criterio en donde todas las comparaciones fueran 
verdaderas, la funcion no podria terminar porque deberia recorrer infinitos elementos y nunca alcanzaria el caso base.
-}


--  3.3 fran
{-
El programa no terminaría de ejecutar nunca, siempre y cuando, el impacto siempre suba. 
Si en algun momento este no lo hace, la funcion devuelve un False y termina. 
Así que sí podría haber un posible resultado.
-}