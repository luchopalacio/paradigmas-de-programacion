% quién hizo qué post
post(amalia, fotoPlaya).
post(bernardo, fotoGatito).
post(bernardo, fotoDuckFace).
post(cintia, fotoHaciendoAsado).

% quién le dio "me gusta" a qué post
meGusta(cintia, fotoGatito).
meGusta(bernardo, fotoHaciendoAsado).
meGusta(amalia, fotoDuckFace).

/*

tieneFans(Usuario):-
    forall(post(Usuario,Post),meGusta(Fan,Post)).

Hay tres problemas en el predicado original:

Fan no compartido. Fan aparece solo dentro del forall, así que la condición dice "cada post tiene algún fan", no "un mismo fan le dio me gusta a todos los posts".

Verdad vacua. forall es verdadero si no hay nada para recorrer. Si el usuario no tiene posts (o no existe), se cumple trivialmente.

No inversible. forall no liga variables. Si el usuario llega sin ligar, no hay quién genere candidatos.
*/


/*
Consulta	                ¿Qué debería responder idealmente?	 ¿Qué responde con el código dado?	 Justificar conceptualmente ambas

?- tieneFans(bernardo).	    false                                true                               Ideal: false. Bernardo tiene dos posts. A fotoGatito le puso me gusta cintia 
                                                                                                    y a fotoDuckFace amalia. No hay una misma persona que los haya "likeado" 
                                                                                                    a los dos, así que no tiene fans.
                                                                                                    Código: true. El forall verifica, para cada post de bernardo, que exista 
                                                                                                    alguien que le dio me gusta. Como Fan no está ligado fuera del forall, 
                                                                                                    puede ser una persona distinta para cada post. Para fotoGatito encuentra 
                                                                                                    a cintia, para fotoDuckFace encuentra a amalia, y la condición se cumple. 
                                                                                                    El predicado expresa "todos sus posts tienen algún like" en vez de 
                                                                                                    "hay un fan de todos sus posts".

?- tieneFans(pepe).		    false                                true                               Ideal: false. Pepe no existe en la base, y no puede tener fans.
                                                                                                    Código: true. forall(post(pepe, Post), ...) busca posts de pepe 
                                                                                                    y no encuentra ninguno. Un forall sin elementos que verificar 
                                                                                                    es verdadero por vacuidad. Falta un generador que exija que el 
                                                                                                    usuario exista y tenga posts.

?- tieneFans(cintia).	    true                                 true                               Ideal: true. Cintia tiene un solo post, fotoHaciendoAsado, y bernardo 
                                                                                                    le puso me gusta. Bernardo es un fan.
                                                                                                    Código: true. Para su único post hay alguien que le dio me gusta. Da 
                                                                                                    bien, pero por casualidad: como tiene un solo post, no se nota que 
                                                                                                    Fan no está compartido entre posts.

?- tieneFans(Alguien).	    cintia                               false                              Ideal: Alguien = cintia. Es la única con un fan que likeó todos sus 
                                                                                                    posts. Amalia no tiene likes en fotoPlaya y bernardo no tiene un fan 
                                                                                                    común.
                                                                                                    Código: false. Con Alguien sin ligar, el forall prueba el primer post 
                                                                                                    que encuentra (el de amalia, fotoPlaya), que no tiene ningún me gusta, 
                                                                                                    y ahí falla. No itera sobre posibles usuarios para buscar uno que 
                                                                                                    cumpla, porque forall no es generativo. El predicado no es inversible 
                                                                                                    sin un generador previo.
*/

tieneFans(Usuario):-
    post(Usuario, _),
    meGusta(Fan, _),
    forall(post(Usuario,Post),meGusta(Fan,Post)).

necesitaAmigos(Usuario) :-
    post(Usuario, _),
    not( (post(Usuario, Post), meGusta(_, Post)) ).