# Final de Paradigmas de Programación

## Parte A - Lógico

Dada la siguiente base de conocimiento:

```prolog
% quién hizo qué post
post(amalia, fotoPlaya).
post(bernardo, fotoGatito).
post(bernardo, fotoDuckFace).
post(cintia, fotoHaciendoAsado).

% quién le dio "me gusta" a qué post
meGusta(cintia, fotoGatito).
meGusta(bernardo, fotoHaciendoAsado).
meGusta(amalia, fotoDuckFace).
```

Se desea conocer si un usuario tiene fans. Esto sucede cuando **una misma persona (el fan) le puso "Me gusta" a todos los posts del usuario**. En el ejemplo, la única que tiene fans es cintia. Se desarrolló el siguiente predicado:

```prolog
tieneFans(Usuario):-
    forall(post(Usuario,Post),meGusta(Fan,Post)).
```

### 1. Completar el siguiente cuadro (no acá, sino en la hoja que se entrega)

| Consulta | ¿Qué debería responder idealmente? | ¿Qué responde con el código dado? | Justificar conceptualmente ambas |
|---|---|---|---|
| `?- tieneFans(bernardo).` | | | |
| `?- tieneFans(pepe).` | | | |
| `?- tieneFans(cintia).` | | | |
| `?- tieneFans(Alguien).` | | | |

### 2. Corrección

Corregir el predicado `tieneFans/1` de acuerdo a el/los problema/s encontrado/s en el punto anterior.

### 3. Nuevo predicado

Realizar un predicado **inversible** que permita saber si un usuario `necesitaAmigos/1`, que es cuando nadie le puso "me gusta" a ninguno de sus posts.

---

## Parte B - Funcional

Tenemos el siguiente programa en Haskell sobre el mismo dominio:

```haskell
data Persona = Persona {nombre :: String, posts :: [Post]}
data Post = Post {contenido :: String, likes :: [String]}

esFan fan = lalala fan . posts
leGusta fan = elem (nombre fan) . likes

lalala persona [] = True
lalala persona (post : posts) = leGusta persona post && lalala persona posts
```

1. Explicitar el tipo de las funciones `esFan` y `leGusta`.
2. Indicar qué conceptos pueden verse en la implementación de las funciones dadas, en dónde aparece y con qué objetivo se está usando. Hacer esto para al menos 3 conceptos distintos.[^1]
3. Sobre la función `lalala`:
   - **a.** Proponer un mejor nombre para la función.
   - **b.** Proponer una solución más declarativa. En caso de aplicar algún concepto distinto de los mencionados en el punto anterior, indicar cuál es y por qué ayuda a que sea más declarativa la solución.
4. ¿Sería posible implementar una función para que una persona le dé "me gusta" a un post? Justificar conceptualmente, y en caso de que sí sea posible, implementarla y declarar su tipo.

[^1]: Conceptos que resaltan en esta solución. No incluir genéricos como "función", dado que aparece siempre.

---

## Parte C - Objetos

Para saber qué posts le aparecen en el "muro" a una persona, se decide cuáles mostrarles de entre todos los posts publicados de todos sus amigos. Sabemos que una persona puede ver un post:

- si el post es público, o bien
- si está compartido para un grupo, y la persona forma parte del grupo o el grupo es público, o bien
- si está compartido para los amigos, y la persona es amiga de quien hizo el post.

Además, debe ser posible cambiar el tipo de publicación del post y debe ser posible agregar nuevos tipos de post (como los anuncios) sin modificar código existente. Se tiene el siguiente código común:

### Código común

```wollok
class Persona {
    var property amigos = []
    var property posts = []

    method postsDelMuro(){
        return self.postsDeAmigos().filter(post => post.puedeVerlo(self))
    }

    method postsDeAmigos(){
        return amigos.flatMap(amigo => amigo.posts())
    }
}

class Grupo {
    var property miembros = []
    var property esPublico = false
}
```

Y se tienen estas dos soluciones diferentes:

### Solución A

```wollok
class Post {
    var autor
    var tipoDePublicacion
    var grupo

    method puedeVerlo(alguien) {
        if (tipoDePublicacion == "publico"){
            return true
        } else if (tipoDePublicacion == "grupo"){
            return grupo.miembros().contains(alguien) || grupo.esPublico()
        } else {
            return autor.amigos().contains(alguien)
        }
    }
}
```

### Solución B

```wollok
class PostPublico {
    method puedeVerlo(alguien) {
        return true
    }
}

class PostGrupal {
    var grupo

    method puedeVerlo(alguien) {
        return grupo.miembros().contains(alguien) || grupo.esPublico()
    }
}

class PostAmigos {
    var autor

    method puedeVerlo(alguien) {
        return autor.amigos().contains(alguien)
    }
}
```

### 1. Responder VERDADERO o FALSO y justificar en cada caso (siempre hablar de ambas soluciones)

- **a.** En ambas soluciones hay buen uso de polimorfismo.
- **b.** En ambas soluciones hay problemas de delegación y responsabilidades.
- **c.** En ambas soluciones se pueden agregar nuevos tipos de post (como los anuncios) sin modificar código existente.
- **d.** En ambas soluciones se puede cambiar el tipo de publicación de un post existente.

### 2. Solución superadora

Realizar una solución superadora que resuelva los problemas encontrados. Puede modificarse todo lo que se considere necesario. Incluir el diagrama estático de la solución.

Para los anuncios (que deben agregarse a la solución mejorada), considerar que son como los posts a amigos, sólo que si el valor pagado por el anuncio es menos de $1 por amigo del autor, entonces el anuncio no puede verlo nadie.