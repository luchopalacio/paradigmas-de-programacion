# Entrenamiento Futbolero

**Recuperatorio Objetos - Paradigmas de Programación**

Nos piden modelar un sistema que represente a los equipos de fútbol que se están preparando físicamente para un importante torneo. 

## Dominio del Problema

### Equipos y Jugadores
* De cada equipo se sabe que solamente pueden tener **11 jugadores titulares** y el resto se consideran **suplentes**, y además se conoce al **DT** del equipo.
* De los jugadores se sabe:
  * Nombre
  * Edad
  * Cantidad de puntos de habilidad base
  * Nivel de energía
  * Velocidad
* También nos interesa conocer sus **puntos de habilidad especial**, que dependen del estilo de jugador (el cual puede cambiar a lo largo de su carrera). Inicialmente queremos contemplar los siguientes estilos:
  * **Correcaminos:** los puntos de habilidad especial se calculan como el triple de la velocidad del jugador.
  * **Pared:** los puntos de habilidad especial son el promedio entre la velocidad, el nivel de dureza (que se espera poder configurar para cada jugador con este estilo), los puntos de habilidad base y el nivel de energía.
  * **Mago:** los puntos de habilidad especial se calculan como la cantidad de acrobacias con la pelota que haya acumulado * 20.
* Sabemos que los **jugadores titulares** son los 11 mejores jugadores del equipo respecto a su **habilidad total** (que es la suma entre la cantidad de puntos de habilidad base y la cantidad de puntos de habilidad especial del jugador, a menos que esté lesionado, en cuyo caso es la mitad de todo lo anterior). Esto quiere decir que si el equipo incorpora un nuevo jugador que es más habilidoso que alguno de los titulares, el nuevo jugador automáticamente debería considerarse titular.

### Directores Técnicos (DT)
Los DT son los que se encargan de determinar si un jugador puede entrar al equipo o no, aunque no todos tienen el mismo criterio para elegir a sus jugadores. Identificamos los siguientes tipos de DTs:
* **Permisivos:** aceptan a cualquier jugador.
* **Estrictos:** aceptan solamente a aquellos jugadores que sean mayores a 23 años y tengan una cantidad mínima de puntos de habilidad total, donde dicho mínimo puede variar entre un DT y otro.
* **Enérgicos:** aceptan a los jugadores cuyo nivel de energía sea mayor a 100 y a su vez su energía supere el nivel de habilidad especial.

### Entrenamiento
Necesitamos modelar el entrenamiento de un equipo, que implica que sus jugadores (tanto titulares como suplentes) ejerciten durante una cantidad de tiempo y en una cantidad de metros, lo cual les produce algunos efectos:

* **Efecto general:** En cada entrenamiento el jugador aumenta sus puntos de habilidad base en un valor que equivale a `30 - su edad` (considerar que si tiene más de 30 años no debería ganar ni perder puntos de habilidad al entrenar).
* **Efectos según el estilo:**
  * **Mago:** realizan una acrobacia cada 10 minutos de entrenamiento pero, si entrenan por más de una hora, pierden la mitad de sus acrobacias acumuladas.
  * **Correcaminos:** aumentan su velocidad en 1 km/h luego de correr 6 km, siempre y cuando el entrenamiento haya durado menos de 30 minutos.
  * **Pared:** los entrenamientos de más de una hora les incrementan su dureza en 50 puntos si su dureza actual es menor a 150; caso contrario, se le suman 25 puntos.
* **Lesiones:** Además tenemos que considerar que en un entrenamiento un jugador puede lesionarse; esto sucede si los puntos de habilidad especial son menores a 100 o si entrena por más tiempo de lo que puede tolerar. 
  * Lo normal es que esta tolerancia sea de **2 horas**.
  * En el caso de los **Correcaminos**, son **30 minutos menos**.
  * En el caso de los de estilo **Pared**, la tolerancia es más alta ya que pueden resistir tantos minutos adicionales como el doble de su dureza.

---

## Requerimientos

1. Saber cuál es la **habilidad total** de un jugador.
2. Hacer que un **jugador entre en un equipo**, lo cual sólo debería permitirse si cumple con las exigencias del DT.
3. Hacer que el **equipo entrene**. La cantidad de minutos y metros para el entrenamiento la determina el DT del equipo y es información que se quiere poder ajustar a lo largo del tiempo de ser necesario.
4. Saber si un **equipo es apto**, que se cumple si tiene al menos 11 jugadores y ninguno de los titulares está lesionado.
5. Dado un **torneo** en el cual participan muchos equipos, se quiere saber **cuál está en mejores condiciones**: debería ser aquel equipo con mayor potencial de aquellos que sean aptos. El potencial debería ser equivalente a la suma de las habilidades totales de todos los jugadores del equipo dividida por `1 + la cantidad de jugadores lesionados que tenga`.