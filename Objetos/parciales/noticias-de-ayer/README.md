# Noticias de ayer, ¡extra! ¡extra!

Una importante red multimedios quiere modernizar su diario digital, para lo cual luego de un relevamiento surgieron los siguientes requerimientos que deben implementar en el paradigma de objetos.

---

## Punto 1) Chocolate por la noticia (4 puntos)

Toda noticia o artículo tiene:
- Una fecha de publicación.
- La persona que lo publica.
- Su grado de importancia medido en un número que va de `1` a `10`.
- El título.
- El desarrollo de la noticia.

Existen distintos estilos de noticia o artículo:
- **Artículos comunes:** pueden tener links a otras noticias.
- **Chivos (publicidad encubierta):** promocionan un producto y se conoce la plata que se paga para que la noticia se publique.
- **Reportajes:** se hacen a alguien (ej: `"María Becerra"` o `"Los Auténticos Decadentes"`).
- **Coberturas:** incluyen una serie de noticias que están relacionadas.

### ¿Cuándo una noticia es copada?
En general, una noticia es **copada** si cumple con las siguientes condiciones base:
1. Ser una noticia importante (su grado de importancia debe ser `>= 8`).
2. Haberse publicado hace **menos de 3 días**.

Además, según su tipo, debe cumplir con:
- **Artículos comunes:** tener al menos `2` links a otras noticias.
- **Chivos:** haberse pagado más de `2M` (`2.000.000`).
- **Reportajes:** la persona o grupo entrevistado tiene una cantidad de letras **impar** (ej: `"Los Auténticos Decadentes"` tiene 25 letras, es un reportaje copado).
- **Coberturas:** todas las noticias relacionadas son copadas.

---

## Punto 2) El informe pelícano (3 puntos)

Las noticias o artículos son publicadas por **periodistas**, de quienes conocemos su fecha de ingreso y sus preferencias:
- **Quieren publicar noticias copadas.**
- **Sensacionalistas:** quieren publicar noticias que tengan la palabra `"espectacular"`, `"increíble"`, o `"grandioso"` en el título. En el caso de los reportajes, deben ser también a `"Dibu Martínez"`.
- **Vagos:** quieren publicar solo chivos o noticias cuyo desarrollo tenga menos de `100` palabras.
- **José De Zer:** disfruta de publicar noticias cuyo título comience con la letra `"T"`.

---

## Punto 3) Primera plana (3 puntos)

Queremos publicar una noticia nueva, teniendo en cuenta las siguientes reglas de negocio:
- Un periodista **no puede publicar por día más de 2 noticias que no prefiere** (por ejemplo: si un periodista quiere publicar noticias copadas, solo puede publicar hasta 2 noticias no copadas ese día).
- Una noticia **bien escrita** debe:
  - Tener un título de `2` o más palabras.
  - Tener desarrollo.

> **Requerimiento:** Incorporar esta funcionalidad tomando en cuenta las validaciones pedidas por el negocio y, en caso de no cumplir alguna regla, definir de qué manera debe responder el sistema.

---

## Punto 4) El cuarto poder (2 puntos)

Determinar cuáles son los **periodistas recientes** que publicaron una noticia en la **última semana**. 

- Se considera **periodista reciente** a aquel que ingresó hace **un año o menos** al multimedio.

> **Nota de diseño:** Se considerará explícitamente la delegación y la implementación de soluciones declarativas.