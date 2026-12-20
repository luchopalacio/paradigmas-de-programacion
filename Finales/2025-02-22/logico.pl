% ingrediente(Comida, Ingrediente).
ingrediente(panqueque, huevo).	
ingrediente(panqueque, harina).	
ingrediente(flan, huevo).	
ingrediente(flan, leche).
ingrediente(churrasco, carne).

% come(Persona, Comida).
come(moro, churrasco).
come(ivo, flan).
come(moro, tortilla).
come(jony, flan).
come(jony, panqueque).

/*
La persona queda bien ligada, porque come(Persona, _) la genera antes del forall. El problema es el ingrediente: 
aparece solo dentro del forall, así que nadie lo liga. Lo que realmente pregunta el forall es "¿toda comida que come 
esta persona tiene algún ingrediente?". No exige que sea el mismo ingrediente para todas, que es justo la definición 
de quisquilloso.
*/
quisquillosaA(Persona) :-
    come(Persona, _),
    forall(come(Persona, Comida), ingrediente(Comida, Ingrediente) ).

/*
Esta es la más cercana a la idea correcta: ingrediente(_, Ingrediente) liga el ingrediente antes del forall, y el 
forall pregunta "todas las comidas de la persona tienen ese ingrediente". Los problemas son dos:
La persona no está ligada. Ningún generador la liga antes del forall, y adentro del forall no se liga hacia afuera. 
Con la persona ligada (quisquillosaB(jony)) anda, pero con la persona libre el forall recorre las comidas de todas las 
personas juntas y pide que todas tengan el mismo ingrediente, cosa que no se cumple. Resultado: no es inversible para 
Persona, justo el tipo de problema que veníamos viendo.
Soluciones repetidas. Huevo aparece en dos comidas del conocimiento, entonces Jony se verifica dos veces con huevo y 
te lo devuelve duplicado. Además, si consultás con una persona que no come nada, el forall es verdadero por vacuidad 
y la declara quisquillosa.
*/
quisquillosaB(Persona) :-
    ingrediente(_, Ingrediente),
    forall( come(Persona, Comida), ingrediente(Comida, Ingrediente) ).


/*
Acá están los roles cruzados. El generador come(_, Comida) liga la comida, pero lo que el forall necesitaba recorrer eran 
las comidas de la persona. Como Comida ya llega ligada, el universo del forall pasa a ser "las personas que comen esa comida", 
o sea que recorre personas en vez de comidas. Y como la persona está solo adentro del forall, nunca se liga hacia afuera. A 
la vez, el ingrediente tampoco está ligado, así que la condición vuelve a ser "esa comida tiene algún ingrediente".
Resultado: la solución no dice nada sobre la persona que consultás. Para cualquier valor que pases, o para la variable libre, 
responde verdadero siempre que exista alguna comida con ingredientes, y sin ligar a nadie.
*/
quisquillosaC(Persona) :-
    come(_, Comida),
    forall( come(Persona, Comida), ingrediente(Comida, Ingrediente)).

% solucion
quisquillosa(Persona) :-
    come(Persona, _),
    ingrediente(_, Ingrediente),
    forall(come(Persona, Comida), ingrediente(Comida, Ingrediente)).

% solucion not
quisquillosaNot(Persona) :-
    come(Persona, _),
    ingrediente(_, Ingrediente),
    not((
        come(Persona, Comida),
        not(ingrediente(Comida, Ingrediente))
        )).



