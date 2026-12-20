{-

habilidades :: Persona -> [Habilidad]
sirve :: Problema -> Habilidad -> Bool

1. 
podrianAyudar :: Problema -> [Persona] -> [Persona]
podrianAyudar problema = filter (any (sirve problema) . habilidades)

Con una funcion auxiliar:

ayuda :: Problema -> Persona -> Bool
ayuda problema = any (sirve problema) . habilidades

podrianAyudar :: Problema -> [Persona] -> [Persona]
podrianAyudar problema = filter (ayuda problema)


2. 
a. Orden superior: filter y any reciben funciones por parámetro. Se usan para quedarse con las personas que cumplen una condición y para preguntar 
si alguna habilidad cumple otra.
b. Composición: any (sirve problema) . habilidades encadena "obtener las habilidades de la persona" con "alguna de ellas sirve". Arma un predicado 
sobre personas sin nombrar el parámetro.
c. Aplicación parcial: sirve problema deja la función esperando la habilidad, y ayuda problema queda esperando la persona. Ambas se pasan como predicados.
d. Pattern matching: no se usa. No hay desarmado de listas ni de tipos de datos.

3.
Haskell evalúa de forma perezosa y any corta apenas encuentra un elemento que cumple. Para esa persona hay dos casos:

Si alguna habilidad sirve para el problema, any devuelve True en tiempo finito aunque la lista sea infinita. podrianAyudar termina y la incluye.
Si ninguna sirve, any recorre la lista infinita indefinidamente, y podrianAyudar no termina al evaluar a esa persona.

-}