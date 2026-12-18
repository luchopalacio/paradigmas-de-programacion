data Juego = Juego {
    titulo :: String,
    desarrollador :: String,
    genero :: String,
    tiempoEstimado :: Int,
    puntaje :: Int
}

type Streamer = Juego -> Bool

esAdictivo :: Juego -> Bool
esAdictivo juego = ((>= 85) . puntaje) juego && ((/= "estrategia") . genero) juego

esCasual :: Juego -> Bool
esCasual juego = ((<= 80) . puntaje) juego && ((<= 4) . tiempoEstimado) juego

miStreamer :: Streamer
miStreamer = esAdictivo 

otroStreamer :: Streamer
otroStreamer juego = esCasual juego && ((== "Nintendo") . desarrollador) juego

juegosCandidatos :: Streamer -> [Juego] -> [String]
juegosCandidatos streamer = map titulo . filter streamer 

{-
*orden superior: Se utiliza en juegosCandidatos, ya que usamos como argumento a streamer, que es una funcion que va de un juego a booleano, lo que nos permite el dia 
de mañana agregar mas streamers y juegosCandidatos seguira funcionando (siempre que un streamer sea Juego -> Bool), si aparece otro streamer, defino su función y 
no modifico juegosCandidatos
Ademas, se usa filter y map, ambas funciones que esperan otra funcion como uno de sus argumentos
En este caso, filter filtra los juegos candidatos en base al criterio del streamer y map convierte la lista en su titulo

*composición: hay composicion en esAdictivo, esCasual y en juegosCandidatos, esto se puede ver en: 
- ((>= 85) . puntaje), ((<= 80) . puntaje), ((<= 4) . tiempoEstimado): (>= 'numero') y (<= 'numero') esperan un numero y se compone con puntaje y tiempoEstimado 
que esperan un juego y devuelven un numero, por eso son compatibles
- ((/= "estrategia") . genero), ((== "Nintendo") . desarrollador): Se compone (/= "estrategia") y ((== "Nintendo") que esperan un String con genero y 
desarrollador respectivamente que esperan un juego y devuelven un String, por eso son compatibles
- map titulo . (filter streamer) : Se compone map titulo (que espera una lista) con filter streamer, que espera una lista y devuelve otra filtrada, la 
lista filtrada es el argumento compatible con map titulo.

*aplicación parcial: hay aplicacion parcial cuando a una funcion que espera varios argumentos se le pasa uno (o varios) y crea una nueva funcion que espera los
restantes. En esta solucion esta presente en: 
- (>= 85), (<= 80), (<= 4), (/= "estrategia"), (== "Nintendo"): Los operadores de comparacion espera dos valores del mismo tipo, en este caso se le pasa uno 
solo y se crea una nueva funcion que espera el otro valor correspondiente
- map titulo: map espera una funcion y una lista, en este caso se le pasa la funcion titulo, y la nueva funcion creada espera una lista a la cual convierte en el 
lo que la funcion indique (titulo en este caso) 
- filter streamer: filter espera un criterio y una lista, en este caso se le pasa el criterio streamer, y la nueva funcion espera una lista a la cual filtra segun 
el criterio en cuestion
-}
