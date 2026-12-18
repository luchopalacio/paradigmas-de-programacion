data Planta = Planta {
    especie :: String, 
    hidratacion :: Int, 
    salud :: Int
    } deriving(Show)

type Mejora = Planta -> Planta

aplicarFertilizante :: Int -> Mejora
aplicarFertilizante dosis (Planta especie hidratacion salud)
    | salud >= dosis = Planta ("Exótica " ++ especie) hidratacion (salud - (dosis / 5))
    | otherwise      = Planta ("Marchita " ++ especie) hidratacion salud

exponerAlSol :: Mejora
exponerAlSol planta = alterarHidratacion (/ 2) planta

tratamientoBotanico :: Mejora -> Mejora
tratamientoBotanico nutriente = (alterarHidratacion (+ 20)) . nutriente

alterarHidratacion :: (Int -> Int) -> Planta -> Planta
alterarHidratacion f planta = planta{ 
    hidratacion = (f . hidratacion) planta 
}
-- 4
f :: (String -> b) -> (a -> Planta) -> a -> (Int, b)
f a g = (\y -> (hidratacion y, (a . especie) y)) . g

{-
1. Un nutriente es una funcion de tipo Planta -> Planta es decir, una Mejora. Recibe la planta a la que se le aplica el tratamiento 
y debe devolver una planta, ya que su imagen tiene que coincidir con el dominio de alterarHidratacion (+ 20), con la que esta compuesta.
Un ejemplo de nutriente es alterarHidratacion (* 2), ya que al aplicar parcialmente alterarHidratacion con una función Int -> Int, queda una funcion Planta -> Planta.
Si se le aplica tratamientoBotanico (alterarHidratacion (* 2)) a Planta "Potus" 40 100:
Primero actua el nutriente, que duplica la hidratacion: Planta "Potus" 80 100
Luego actua alterarHidratacion (+ 20): Planta "Potus" 100 100
El resultado es una planta de especie "Potus", con hidratación 100 y salud 100.

2. Si, es posible. aplicarFertilizante por si sola recibe dos parametros, pero al aplicarla parcialmente con una dosis se obtiene 
una Mejora (Planta -> Planta). Entonces se puede componer con exponerAlSol, ya que la imagen de exponerAlSol (Planta) coincide 
con el dominio de aplicarFertilizante 10 (Planta).

(aplicarFertilizante 10 . exponerAlSol) planta 

a) No se puede. Para aplicarlas sucesivamente usaria foldl, con la planta original como valor inicial, ya que cada mejora recibe 
la planta que devolvio la anterior. foldl solo devuelve el resultado al llegar al caso base (la lista vacia) y, como la lista es 
infinita, nunca lo alcanza. La lazy evaluation no ayuda en este caso, porque el estado final depende de todas las mejoras.

b) Si se puede, usando map para aplicarle cada mejora a la planta original, ya que cada resultado depende solo de esa planta y 
de su mejora correspondiente. Gracias a la lazy evaluation, Haskell evalua unicamente los elementos que se necesitan: para 
conocer los primeros 3 resultados (con take 3) aplica solo las primeras 3 mejoras. Si se pidiera la lista completa no terminaria, 
pero se puede obtener cualquier resultado individual en tiempo finito.
-}

