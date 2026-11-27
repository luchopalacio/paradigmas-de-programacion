# Funcional 4: Listas 
## Listas
Existen funciones predefinidas en el Prelude que nos permiten manejar listas por ej: head / tail / !! (infija, devuelve el elemento en la posición i, base 0). Ejemplos 
```
head [2,4,6,8] = 2 
tail [2,4,6,8] = [4,6,8] 
[2,4,6,8] !! 1 = 4 	-- base 0!! 
null [] = True 	--Indica si una lista está vacía. 
null [2,4,5] = False 
concat [[1..4],[11..13],[21,34]] = [1,2,3,4,11,12,13,21,34] -- ”aplana” una lista de listas. 
```
Si se quiere calcular el promedio, dada una lista números y se está usando prelude puro, se puede hacer algo así: 
```
> sum [3,5,6] / fromInteger(toInteger(length[3,5,6])) 
4.66666666666667 
```
Tener en cuenta que en la notación [a..b] ni a ni b tienen por qué ser constantes, pueden ser cualquier expresión, p.ej 
```
[1..head [6,3,8]] 		[min (3+4) (3*4)..max (3+4) (3*4)] 
```
---
### Ejercicios

1. Definir una función que sume una lista de números. 
Nota: Investigar sum 


2. Durante un entrenamiento físico de una hora, cada 10 minutos de entrenamiento se tomóo la frecuencia cardíaca de uno de los participantes obteniéndose un total de 7 muestras que son las siguientes:
frecuenciaCardiaca = [80, 100, 120, 128, 130, 123, 125] 
Comienza con un frecuencia de 80 min 0. 
A los 10 min la frecuencia alcanza los 100 
A los 20 min la frecuencia es de 120, 
A los 30 min la frecuencia es de 128
A los 40 min la frecuencia es de 130, …etc.. 
A los 60 min la frecuencia es de 125 frecuenciaCardiaca es un función constante. 
a. Definir la función promedioFrecuenciaCardiaca, que devuelve el promedio de la frecuencia cardíaca. 
```
Main> promedioFrecuenciaCardiaca 
115.285714285714
```
b. Definir la función frecuenciaCardiacaMinuto/1, que recibe m que es el minuto en el cual quiero conocer la frecuencia cardíaca, m puede ser a los 10, 20, 30 ,40,..hasta 60. 
```
Main> frecuenciaCardiacaMomento 30 
128
``` 
Ayuda: Vale definir una función auxiliar para conocer el número de muestra. 
c. Definir la función frecuenciasHastaMomento/1, devuelve el total de frecuencias que se obtuvieron hasta el minuto m. 
```
Main> frecuenciasHastaMomento 30 
[80, 100, 120, 128]
``` 
Ayuda: Utilizar la función take y la función auxiliar definida en el punto anterior. 


3. Definir la función esCapicua/1, si data una lista de listas, me devuelve si la concatenación de las sublistas es una lista capicua..Ej: 
```
Main> esCapicua ["ne", "uqu", "en"] 
True
``` 
Porque “neuquen” es capicua.
Ayuda: Utilizar concat/1, reverse/1. 


4. Se tiene información detallada de la duración en minutos de las llamadas que se llevaron a cabo en un período determinado, discriminadas en horario normal y horario reducido. 
```
duracionLlamadas = 
(("horarioReducido",[20,10,25,15]),(“horarioNormal”,[10,5,8,2,9,10]))
```
a. Definir la función cuandoHabloMasMinutos, devuelve en que horario se habló más cantidad de minutos, en el de tarifa normal o en el reducido. 
```
Main> cuandoHabloMasMinutos 
“horarioReducido” 
```
b. Definir la función cuandoHizoMasLlamadas, devuelve en que franja horaria realizó más cantidad de llamadas, en el de tarifa normal o en el reducido. 
```
Main> cuandoHizoMasLlamadas 
“horarioNormal” 
```
Nota: Utilizar composición en ambos casos 
