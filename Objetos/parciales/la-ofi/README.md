# La Ofi

Una compañía que vende papel está abriendo una nueva sucursal en Almagro y nos contrataron para implementar un sistema que ayude a gestionar a quienes trabajan en las diferentes sucursales.

## Requerimientos

### 1. Sueldo mensual de un empleado
Queremos conocer el sueldo mensual de un empleado, que se calcula como:

$$\text{Sueldo mensual} = \text{Sueldo base según cargo} + 100 \times \text{años de antigüedad en la empresa}$$

Los sueldos base de los cargos dependen de la cantidad de horas trabajadas por día, que podría variar entre **4 y 8 hs**, y se calculan como:

$$\text{Sueldo base} = \text{Sueldo por hora del cargo} \times \text{cantidad de horas} \times \text{días laborables promedio por mes}$$

Por defecto, los días laborables promedio por mes son **22**. Los sueldos por hora según cargo son:

* **Recepcionista:** `15`.
* **Pasante:** `10`. En esta empresa tomaron la ~~ilegal~~ polémica decisión de no pagar a los pasantes los días de estudio que se tomen, por lo que sus días laborables son la cantidad usual menos los días de estudio que se hayan pedido.
* **Gerente:** un sueldo base por hora de `8 * cantidad de colegas` que tiene (es decir, gente que trabaja en su sucursal sin incluirse), más un plus que se indicará en cada caso.
* **Vicepresidente junior:** es un cargo de gerente pero para personas acomodadas de más jerarquía. Al sueldo base por hora indicado para los gerentes se le adiciona un **3%**.

> **Nota:** Debe ser posible recategorizar a una persona, lo cual implica cambiar su cargo actual por otro.

### 2. Viabilidad de una sucursal
Cada sucursal tiene un presupuesto mensual asignado. Queremos saber si es **viable**, lo cual se cumple cuando ese presupuesto alcanzaría para pagar los sueldos mensuales de todo el personal que trabaja allí.

### 3. Transferencia entre sucursales
Queremos que se pueda transferir una persona, lo que significa moverla de la sucursal en la que se encuentra a otra sucursal. Al hacer esto, el empleado ahora trabaja en la otra sucursal en vez de para aquella en la que estaba.

Esto solo debería ser posible si:
* La sucursal a la que sería transferida es **viable** (antes de hacer el traspaso).
* A la sucursal que dejaría atrás le quedarían **al menos 3 personas**.

### 4. Motivación de las personas
Otro dato que se busca medir es la **motivación** de las diferentes personas que trabajan en una sucursal. La motivación se mide como un valor entre **0 y 100** y depende de la personalidad de cada persona. Lo que motiva a cada persona **no cambia** a lo largo del tiempo.

Debemos contemplar las siguientes personalidades:

* **Competitiva:** su motivación es `100 - 10 * cantidad de colegas en esa sucursal que cobran más`.
* **Sociable:** le gusta trabajar con muchas otras personas y su nivel de motivación es `15 * cada colega que trabaja en la sucursal`.
* **Indiferente:** su nivel de motivación no depende de nada de lo que pasa en la oficina, por lo que es un valor fijo que varía de persona a persona.
* **Compleja:** es una combinación de personalidades y su motivación se calcula como un promedio de las motivaciones de las personalidades que la componen.

> **Ejemplos de personalidad compleja:**
> * Si una persona es **competitiva y sociable**, su motivación se calcula como `0.5 * motivación competitiva + 0.5 * motivación sociable`.
> * Si fuese **indiferente** (con, por ejemplo, `10` de motivación fija), **sociable** y **competitiva**, sería un tercio de cada una (`1/3 * motivación indiferente + 1/3 * motivación sociable + 1/3 * motivación competitiva`).