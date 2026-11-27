# TEG!
En vista de que gran parte de las personas (chicos y grandes) abandonan los juegos clásicos por modernos juegos de PC, la juguetería de Lanús Quindimil SRL, decide llevar su negocio al terreno digital para poder competir con las nuevas formas de esparcimiento. Así es como se comunican con nosotros solicitándonos que realicemos el desarrollo de ciertas consultas para un tablero de TEG, que se realizan cada cierto tiempo. Cada vez que se realizan las consultas, vamos a contar con ciertos hechos como los que ejemplificamos a continuación.

```prolog
% distintos paises
paisContinente(argentina, americaDelSur).
paisContinente(bolivia, americaDelSur).
paisContinente(brasil, americaDelSur).
paisContinente(chile, americaDelSur).
paisContinente(ecuador, americaDelSur).
paisContinente(alemania, europa).
paisContinente(españa, europa).
paisContinente(francia, europa).
paisContinente(inglaterra, europa).
paisContinente(aral, asia).
paisContinente(china, asia).
paisContinente(gobi, asia).
paisContinente(india, asia).
paisContinente(iran, asia).

% países importantes
paisImportante(argentina).
paisImportante(kamchatka).
paisImportante(alemania).

% países limítrofes
limitrofes([argentina,brasil]).
limitrofes([bolivia,brasil]).
limitrofes([bolivia,argentina]).
limitrofes([argentina,chile]).
limitrofes([españa,francia]).
limitrofes([alemania,francia]).
limitrofes([nepal,india]).
limitrofes([china,india]).
limitrofes([nepal,china]).
limitrofes([afganistan,china]).
limitrofes([iran,afganistan]).

% distribución en el tablero 
ocupa(argentina, azul, 4).
ocupa(bolivia, rojo, 1).
ocupa(brasil, verde, 4).
ocupa(chile, negro, 3).
ocupa(ecuador, rojo, 2).
ocupa(alemania, azul, 3).
ocupa(españa, azul, 1).
ocupa(francia, azul, 1).
ocupa(inglaterra, azul, 2). 
ocupa(aral, negro, 2).
ocupa(china, verde, 1).
ocupa(gobi, verde, 2).
ocupa(india, rojo, 3).
ocupa(iran, verde, 1).

% continentes
continente(americaDelSur).
continente(europa).
continente(asia).

% objetivos
objetivo(rojo, ocuparContinente(asia)).
objetivo(azul, ocuparPaises([argentina, bolivia, francia, inglaterra, china])).
objetivo(verde, destruirJugador(rojo)).
objetivo(negro, ocuparContinente(europa)).
```

### Se solicita construir un programa que permita la resolución de las siguientes consultas:
**Todos los predicados deben ser inversibles.**
1) estaEnContinente/2: Relaciona un jugador y un continente si el jugador ocupa al menos un país en el continente.
2) cantidadPaises/2: Relaciona a un jugador con la cantidad de países que ocupa.
3) ocupaContinente/2: Relaciona un jugador y un continente si el jugador ocupa totalmente al continente.
4) leFaltaMucho/2: Relaciona a un jugador y un continente si al jugador le falta ocupar más de 2 países de dicho continente.
5) sonLimitrofes/2: Relaciona 2 países si son limítrofes.
6) esGroso/1: Un jugador es groso si cumple alguna de estas condiciones:
  - ocupa todos los países importantes,
  - ocupa más de 10 países
  - o tiene más de 50 ejercitos.
7) estaEnElHorno/1: un país está en el horno si todos sus países limítrofes están ocupados por el mismo jugador que no es el mismo que ocupa ese país.
8) esCaotico/1: un continente es caótico si hay más de tres jugadores en él.
9) capoCannoniere/1: es el jugador que tiene ocupado más países.
10) ganadooor/1: un jugador es ganador si logro su objetivo 
