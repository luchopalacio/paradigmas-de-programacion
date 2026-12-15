module Funcional where
import PdePreludat

--1
data Barrica = Barrica Number Bool String

equilibrar :: Barrica -> Barrica
equilibrar (Barrica intensidad _ nota) =
    Barrica intensidad True nota

aumentarIntensidad :: Number -> Barrica -> Barrica
aumentarIntensidad incremento (Barrica intensidad equilibrada nota) =
    Barrica (intensidad + incremento) equilibrada nota

agregarNota :: String -> Barrica -> Barrica
agregarNota agregado (Barrica intensidad equilibrada nota) =
    Barrica intensidad equilibrada (agregado ++ nota)

equilibrarEIntensificar :: Number -> Barrica -> Barrica
equilibrarEIntensificar incremento = aumentarIntensidad incremento . equilibrar 

oxigenacionSuave :: Barrica -> Barrica
oxigenacionSuave = equilibrarEIntensificar 10

trasiegoSulfitos :: Number -> Barrica -> Barrica
trasiegoSulfitos dosis = equilibrarEIntensificar (-dosis)

lacresColores :: String -> Barrica -> Barrica
lacresColores = agregarNota 

--2
type Bodega = [Barrica]
type Proceso = Barrica -> Barrica

aplicarProcesoABarricas :: Proceso -> Bodega -> Bodega
aplicarProcesoABarricas = map 

-- barrica1 :: Barrica
-- barrica1 = Barrica 100 False "cata"

-- barrica2 :: Barrica
-- barrica2 = Barrica 90 False ""

-- barrica3 :: Barrica
-- barrica3 = Barrica 75 False "amargo"

-- aplicarProcesoABarricas oxigenacionSuave [barrica1, barrica2, barrica3]

-- aplicarProcesoABarricas (trasiegoSulfitos 5) [barrica1, barrica2, barrica3]

-- aplicarProcesoABarricas (lacresColores "rojo") [barrica1, barrica2, barrica3]

-- a. Aplicación Parcial: Fue utilizada en oxigenacionSuave, trasiegoSulfitos y lacresColores, ya que estamos pasando menos argumentos a equilibrarEIntensificar 
-- y agregarNota de los que espera creando una nueva funcion que espera el otro argumento. Tambien fue usada en equilibrarEIntensificar ya que a 
-- aumentarIntensidad le estamos pasando incremento pero espera tambien una barrica. Tambien fue usada en la invocacion de aplicarProcesoABarricas para 
-- trasiegoSulfitos y lacresColores. Esto tiene como ventaja crear procesos específicos a partir de funciones generales, y que queden del tipo 
-- Barrica -> Barrica para pasárselos a map

-- b. Composición: equilibrarEIntensificar utiliza composicion porque encadena aumentarIntensidad con equilibrar mediante el operador ".". Esto nos da como ventaja
-- escribir código más limpio, modular y declarativo al encadenar funciones pequeñas sin necesidad de nombrar variables intermedias

-- c. Orden superior: en aplicarProcesoABarricas se utiliza map que es una funcion de orden superior, ya que uno de sus argumentos es otra funcion. La ventaja es que 
-- si mañana aparece un nuevo proceso, no hace falta tocar a esta funcion, ya que simplemente le basta con recibir el nuevo proceso.

-- d. Pattern Matching: Fue utilizado en las funciones auxiliares que nos da el enunciado, ocurre cada vez que se desarma el constructor de datos Barrica directamente 
-- en los parámetros de la función para acceder a sus campos internos
