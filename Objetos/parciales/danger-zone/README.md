# Práctica Objetos - Elige tu propia aventura: Danger Zone

En un edificio de Manhattan, disfrazado como una tintorería, existe una agencia de espionaje llamada **ISIS** (*Servicio Internacional de Inteligencia Secreta*), que cuenta con los mejores agentes de Estados Unidos. Si bien el servicio de lavandería es bien retribuido, los principales ingresos de la agencia están ligados a la resolución efectiva de misiones.

Todos los empleados poseen **habilidades**, las cuales usan para resolver misiones, y una cantidad de **salud variable**. Sabemos que los empleados quedan incapacitados cuando su salud se encuentra por debajo de su salud crítica.

## Tipos de empleados

Los distintos empleados que necesitamos representar son o bien **espías** u **oficinistas**, los cuales reaccionan de maneras diversas:

* **Espías:** Son los referentes más importantes dentro de la agencia y son capaces de aprender nuevas habilidades al completar misiones.
  * Su salud crítica es `15`.
* **Oficinistas:** De alguna forma u otra siempre terminan involucrándose en las misiones. Sabemos que si un oficinista sobrevive a una misión gana una estrella.
  * Su salud crítica es `40 - 5 * cantidad de estrellas`.

### Equipos y Jefes
* Para resolver una misión, los empleados pueden conformar **equipos**, para colaborar y mejorar sus chances de éxito.
* Además, algunos empleados son **jefes** de otros empleados, y pueden ser asistidos por ellos cuando la misión lo amerite. Los jefes también pueden ser tanto espías como oficinistas.

---

## Requerimientos

Se pide implementar la lógica necesaria para:

1. **Incapacitación:** Saber si un empleado está incapacitado.
2. **Uso de habilidades:** Saber si un empleado puede usar una habilidad. Esto se cumple si no está incapacitado y efectivamente posee la habilidad indicada. En el caso de los jefes, también se considera que la posee si alguno de sus subordinados la puede usar.
3. **Cumplir misiones:** Hacer que un empleado o un equipo cumpla una misión, siguiendo estas reglas:
   * **Validación:** Esto solo puede llevarse a cabo si quien la cumple reúne todas las habilidades requeridas de la misma (es decir, si puede usarlas todas). Para los equipos alcanza con que al menos uno de sus integrantes pueda usar cada una de ellas.
   * **Daño:** Luego, el empleado o el equipo que cumplió la misión recibe daño en base a la peligrosidad de la misión. Para los equipos, esto implica que todos los integrantes reciban un tercio del daño total (`peligrosidad / 3`).
   * **Supervivencia y experiencia:** Por último, los empleados que sobreviven al finalizar la misión (por tener `salud > 0`) registran que la completaron, teniendo en cuenta que:
     * **Oficinistas:** Consiguen una estrella. Cuando un oficinista junta tres estrellas adquiere la suficiente experiencia como para empezar a trabajar de espía.
     * **Espías:** Aprenden las habilidades de la misión que no poseían.