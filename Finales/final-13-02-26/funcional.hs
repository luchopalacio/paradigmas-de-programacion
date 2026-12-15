module Funcional where
import PdePreludat

data Persona = Persona {
    nombre :: String, 
    posts :: [Post]
}

data Post = Post {
    contenido :: String, 
    likes :: [String]
}

esFan :: Persona -> Persona -> Bool
esFan fan = lalala fan . posts

leGusta :: Persona -> Post -> Bool
leGusta fan = elem (nombre fan) . likes

lalala persona [] = True
lalala persona (post : posts) = leGusta persona post && lalala persona posts

-- Aparece composicion de funciones en "lalala fan . posts" y "elem (nombre fan) . likes"
-- Aparece pattern matching en (post : posts) y [] para listas, donde en la primera separamos cabeza y cola y en la segunda una lista vacia.
-- Aparece aplicacion parcial: 
-- elem (nombre fan) en leGusta. elem espera un elemento y una lista. Al darle solo el nombre, queda una función [String] -> Bool que pregunta 
-- "¿mi nombre esta en esta lista?". Se usa para armar una funcion especializada en un fan concreto, y despues componerla con likes.
-- lalala fan en esFan. lalala espera una persona y una lista de posts. Al darle solo la persona, queda una función de [Post] a Bool. 
-- Se usa para encajarla con posts mediante composición, porque la composición necesita funciones de un solo argumento.
-- leGusta persona en all (leGusta persona). all espera una condición de un solo argumento. Al fijar la persona en leGusta, queda una 
-- función Post -> Bool, que es lo que all necesita.

leGustanTodosLosPosts :: Persona -> [Post] -> Bool
leGustoTodosLosPosts persona = all (leGusta persona) 

-- Se aplico una funcion de orden superior "all" que recibe una funcion que devuelve un booleano (en este caso "leGusta" aplicada parcialmente con "persona")
-- y una lista. Lo que hace esto es preguntar si todos los posts de la lista le gustan a la persona, y tambien ganamos expresividad porque eliminamos la recursion
-- que puede ser engorrosa de leer y ademas el nombre de la funcion es bastante expresivo de por si

-- se puede pero no modificaria al post original, si no mas bien devolveria un post nuevo (una copia) con la lista modificada, ya que en Haskell los valores 
-- son inmutables y las funciones no tienen efectos, asi que una funcion solo puede devolver un valor nuevo

darMeGusta :: Persona -> Post -> Post
darMeGusta persona post = post {
    likes = nombre persona : likes post  
}
