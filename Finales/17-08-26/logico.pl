% seComunica(Persona, whatsapp(mensaje?, numeroDestino))
% seComunica(Persona, llamada(minutos?, numeroDestino))

seComunica(ana, whatsApp(suerte, 156094035)).
seComunica(ana, llamada(12, 156094035)).
seComunica(pedro, llamada(10, 3543544221)).
seComunica(pedro, whatsApp(teQuiero, 0303456)).

% xx: Consulta por el numero con quien se comunico una persona
numeroConElQueSeComunico(Persona, Numero):- 
    seComunica(Persona, whatsApp(_, Numero)).
numeroConElQueSeComunico(Persona, Numero):- 
    seComunica(Persona, llamada(_, Numero)).

sonElMismoNumero(Numero, Numero).

% Para todo numero con la que la persona se comunico, siempre fue al mismo numero
seComunicoSiempreConElMismoNumero(Persona):- 
    numeroConElQueSeComunico(Persona, Numero), 
    forall( numeroConElQueSeComunico(Persona, OtroNumero), sonElMismoNumero(Numero, OtroNumero) ).

% 3 
% Si, se podria implementar con un not ya que el forall es equivalente al not de cierta manera ya que 
% en logica, el "Para todo x, se cumple y" es lo mismo que el "No existe x, que no cumpla y"
seComunicoSiempreConElMismoNumeroNot(Persona):- 
    numeroConElQueSeComunico(Persona, Numero), 
    not( (numeroConElQueSeComunico(Persona, OtroNumero), not( sonElMismoNumero(Numero, OtroNumero) ) ) ).

% 4
% ?- not(seComunica(juan, _)). La consulta utiliza negación por falla (not/1) para verificar que no 
% exista ningún hecho que unifique con seComunica(juan, _). El segundo argumento es una variable 
% anónima (_), ya que no interesa conocer el contenido de la comunicación, sino solamente comprobar 
% si existe alguna. Como Juan no aparece en ningún hecho de la base de conocimiento, la consulta 
% devuelve true, aplicando el supuesto de universo cerrado.