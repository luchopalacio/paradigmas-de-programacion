type Sintoma = String

type Enfermedad = [Sintoma]

type Medicamento = Enfermedad -> Enfermedad

cura :: Sintoma -> Medicamento
cura sintoma = filter (/= sintoma)

amoxicilina :: Medicamento
amoxicilina = cura "infección"

bicarbonato :: Medicamento
bicarbonato = cura "picazón"

sugestion :: Medicamento
sugestion _ = []

malMovimiento :: Enfermedad
malMovimiento = ["dolor agudo", "hinchazón"]

varicela :: Enfermedad
varicela = repeat "picazón"

mejorMedicamentoPara :: Enfermedad -> [Medicamento] -> Medicamento
mejorMedicamentoPara sintomas = head . filter (idealPara sintomas)

idealPara :: Enfermedad -> Medicamento -> Bool
idealPara sintomas medicamento = medicamento sintomas == []

{-
filter recibe el criterio de selección como parámetro (idealPara sintomas), por lo que se encarga de recorrer la lista y 
quedarse con los medicamentos que lo cumplen. Sin él, habría que programar ese recorrido a mano con recursión y mezclarlo 
con la condición.
Además, la composición (.) también es de orden superior: recibe head y el filter parcialmente aplicado y devuelve una nueva 
función. Esto permite definir "filtrar y quedarse con el primero" combinando funciones existentes, sin nombrar la lista 
de medicamentos ni el resultado intermedio.
-}

type Miligramos = Int

ibuprofeno :: Miligramos -> Medicamento
ibuprofeno miligramos  
    | miligramos > 500 = cura "dolor agudo" . cura "hinchazón" 
    | otherwise = cura "dolor moderado" 


medicamentos :: [Medicamento]
medicamentos = [amoxicilina, ibuprofeno 400]

{-
Se aprovecha la aplicación parcial: ibuprofeno espera los miligramos y la enfermedad, y al pasarle solo 400 se obtiene 
una función de tipo Medicamento. Como en Haskell las funciones son valores, se puede guardar en una lista junto con 
amoxicilina, que tiene exactamente el mismo tipo.
-}

{-
a- 
mejorMedicamentoPara malMovimiento (repeat bicarbonato)
La evaluación no termina. bicarbonato solo elimina "picazón", síntoma que no está en malMovimiento, así que devuelve 
["dolor agudo", "hinchazón"]. Como eso es distinto de [], idealPara da False y filter lo descarta. Al ser infinita la 
lista y todos sus elementos iguales, filter sigue buscando para siempre y head nunca recibe un primer elemento.

b-
-- mejorMedicamentoPara varicela [sugestion, bicarbonato, amoxicilina]

Devuelve sugestion. Termina por la combinación de dos cosas:
sugestion devuelve [] sin evaluar su argumento, por lo que no importa que varicela sea infinita.
sugestion está primera y, por evaluación perezosa, head solo necesita el primer elemento que produzca filter, 
así que los otros dos medicamentos nunca se evalúan.
Si bicarbonato estuviera primero, la consulta no terminaría: bicarbonato varicela filtraría infinitas "picazón" 
sin producir nunca un elemento ni llegar al final de la lista, así que jamás se podría determinar si el resultado es [].

-}