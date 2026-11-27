linea(a,[plazaMayo,peru,lima,congreso,miserere,rioJaneiro,primeraJunta,nazca]).
linea(b,[alem,pellegrini,callao,pueyrredonB,gardel,medrano,malabia,lacroze,losIncas,urquiza]).
linea(c,[retiro,diagNorte,avMayo,independenciaC,plazaC]).
linea(d,[catedral,nueveJulio,medicina,pueyrredonD,plazaItalia,carranza,congresoTucuman]).
linea(e,[bolivar,independenciaE,pichincha,jujuy,boedo,varela,virreyes]).
linea(h,[lasHeras,santaFe,corrientes,once,venezuela,humberto1ro,inclan,caseros]).

combinacion([lima, avMayo]).
combinacion([once, miserere]).
combinacion([pellegrini, diagNorte, nueveJulio]).
combinacion([independenciaC, independenciaE]).
combinacion([jujuy, humberto1ro]).
combinacion([santaFe, pueyrredonD]).
combinacion([corrientes, pueyrredonB]).

estaEn(Estacion, Linea) :-
    linea(Linea, Estaciones),
    nth1(_, Estaciones, Estacion).

distancia(Estacion1, Estacion2, Distancia) :-
    linea(_, Estaciones),
    nth1(Posicion1, Estaciones, Estacion1),
    nth1(Posicion2, Estaciones, Estacion2),
    Distancia is abs(Posicion2 - Posicion1).

mismaAltura(Estacion1, Estacion2) :-
    linea(Linea1, Estaciones1),
    linea(Linea2, Estaciones2),
    Linea1 \= Linea2,
    nth1(Posicion1, Estaciones1, Estacion1),
    nth1(Posicion2, Estaciones2, Estacion2),
    Posicion1 = Posicion2.