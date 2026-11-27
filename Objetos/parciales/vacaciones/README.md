# ¡Vacaciones!

¡Ah! ¡Qué lindo es estar de vacaciones! Bueno, mientras viajamos mentalmente, nos pidieron modelar e implementar los siguientes requerimientos utilizando los conceptos del paradigma de objetos.

---

## Punto 1: Lugares (3 puntos)

Existen diferentes tipos de lugares:
- **Ciudades:** tienen una cierta cantidad de habitantes, atracciones turísticas (ej: `"Obelisco"`, `"Cabildo"`, `"Rosedal"`, `"Caminito"`) y sabemos la cantidad de decibeles promedio que tiene.
- **Pueblos:** nos interesa la extensión en $\text{km}^2$, cuándo se fundó y en qué provincia se ubica.
- **Balnearios:** son una categoría especial, conocemos los metros de playa promedio que tienen, si el mar es peligroso y si tiene peatonal.

### ¿Cuándo un lugar es divertido?
Para **todos** los lugares, esto se da si su nombre tiene una cantidad **par** de letras. Además, según el tipo de lugar, debe cumplir con:
- **Ciudades:** tener más de `3` atracciones turísticas y más de `100.000` habitantes.
- **Pueblos:** haberse fundado antes de `1800` o ser del Litoral (`"Entre Ríos"`, `"Corrientes"` o `"Misiones"`).
- **Balnearios:** tener más de `300` metros de playa y que el mar sea peligroso.

---

## Punto 2: Personas (4 puntos)

Las personas tienen preferencias para irse de vacaciones:
- **Tranquilidad:** el lugar al que se van debe ser tranquilo:
  - *Ciudad:* tener menos de `20` decibeles.
  - *Pueblo:* estar en la provincia de `"La Pampa"`.
  - *Balneario:* no tener peatonal.
- **Diversión:** el lugar al que se van debe ser divertido.
- **Lugares raros:** aquellos cuyo nombre tiene más de `10` letras (por ejemplo `"Saldungaray"`).
- **Combinación de criterios:** combinan varios criterios (con que alguno de los criterios acepte, entonces decide ir a ese lugar).

> **Requerimientos:**
> - Nos interesa que una persona pueda cambiar su preferencia en forma simple, así como agregar nuevas preferencias a futuro.
> - Queremos saber si una persona se iría de vacaciones a un lugar en base a su preferencia.

---

## Punto 3: Tour (4 puntos)

Queremos establecer el siguiente flujo para un tour:
1. Inicialmente definimos una fecha de salida, la cantidad de personas requerida, una lista de lugares a recorrer y el monto a pagar por persona.
2. Luego agregamos a una persona, para lo cual deben cumplirse ambas condiciones:
   - El monto a pagar debe ser adecuado para la persona (cada persona define un presupuesto máximo para irse de vacaciones).
   - Todos los lugares deben ser adecuados para la persona, según lo definido en el punto anterior.
   - *En caso contrario, la persona no puede incorporarse al tour.*
3. Cuando llegamos a la cantidad de personas requerida, el tour se confirma y no se permite incorporar más gente, a menos de que alguna persona se quiera bajar (ud. debe implementar la forma de lograr esto).

---

## Punto 4: Reportes (3 puntos)

Queremos saber:
- **Tours pendientes de confirmación:** son los que tienen menos cantidad de personas anotadas de las que el tour requiere.
- **Total de los tours que salen este año:** considerando el `monto por persona * la cantidad de personas`.

> **Nota de diseño:** Se considerará explícitamente la delegación y la implementación de soluciones declarativas.