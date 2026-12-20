type Defecto = String
type Producto = [Defecto] -> [Defecto]

-- Productos para el auto
filtroAire :: Producto
filtroAire = corrige "ralentí inestable"

lubricante :: Producto
lubricante = corrige "fricción excesiva"

antioxidanteEspecial :: Producto
antioxidanteEspecial _ = []

corrige :: Defecto -> [Defecto] -> [Defecto]
corrige defecto = filter (/= defecto)

-- Para cada conjunto de defectos / fallas:
fallaComunMotor :: [Defecto]
fallaComunMotor = ["ralentí inestable", "humo negro"]

desgasteExtremo :: [Defecto]
desgasteExtremo = repeat "fricción excesiva"

mejorProductoPara :: [Defecto] -> [Producto] -> Producto
mejorProductoPara defectos = head' . filter (idealPara defectos)

idealPara :: [Defecto] -> Producto -> Bool
idealPara defectos producto = producto defectos == []

freno :: Bool -> Producto
freno ceramico  
    | ceramico = corrige "chillido al frenar" . corrige "recorrido largo del pedal" 
    | otherwise = corrige "desgaste moderado del disco"

head' :: [a] -> a
head' [] = error "Lista vacía"
head' (x:xs) = x

{-
Explicar qué beneficio aporta el uso de Orden Superior en la definición de mejorProductoPara.
mejorProductoPara recibe como parámetro una lista de productos, que son funciones, y se los pasa a filter junto con otra 
función (idealPara defectos, aplicada parcialmente). Eso tiene dos beneficios:
- Abstracción y reutilización: la función no sabe qué hace cada producto ni cuántos hay. Solo se ocupa de elegir el primero 
que deja la lista de defectos vacía, y esa lógica sirve para cualquier conjunto de productos.
- Extensibilidad: si aparece un producto nuevo, alcanza con definirlo y pasarlo en la lista. mejorProductoPara no se modifica, 
porque el comportamiento específico de cada producto viene de afuera, como función.

¿Qué sucederá al evaluar las siguientes consultas? Justificar conceptualmente. En caso de errores o comportamientos inesperados, indicar cuáles son y dónde ocurren.

Consulta 1:
> mejorProductoPara fallaComunMotor (repeat filtroAire)
filtroAire aplicado a fallaComunMotor devuelve ["humo negro"], porque corrige el "ralentí inestable" pero no el "humo negro". 
Como el resultado no es [], filtroAire no es ideal.
La lista de productos es infinita y todos sus elementos son filtroAire, así que ninguno cumple la condición. filter va a seguir buscando 
indefinidamente un elemento que cumpla, y head se queda esperando el primer resultado que nunca llega. La consulta no termina (se cuelga, 
no da un error). Ni siquiera la lazy evaluation lo salva, porque para devolver el primer elemento necesita encontrarlo.

Consulta 2:
> mejorProductoPara desgasteExtremo [antioxidanteEspecial, lubricante, filtroAire]
desgasteExtremo es una lista infinita. Gracias a la lazy evaluation, eso no es un problema siempre que no haga falta recorrerla entera.
idealPara evalúa primero antioxidanteEspecial desgasteExtremo == [].
antioxidanteEspecial ignora su argumento y devuelve [] directamente, así que la lista infinita nunca se evalúa.
[] == [] es True, por lo que el primer producto ya cumple.
head solo necesita ese primer elemento, así que filter no sigue evaluando el resto de la lista. lubricante y filtroAire nunca se prueban.
La consulta termina y devuelve antioxidanteEspecial. Es importante que lubricante no llegue a evaluarse: aplicado a una lista infinita de 
"fricción excesiva" nunca llegaría a producir un resultado, y la comparación con [] se colgaría. Si el orden de la lista fuera otro, 
el resultado sería muy distinto.

-}


