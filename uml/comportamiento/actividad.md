---
title: "Diagrama de actividad"
description: "Flujos de control y datos UML 2.5 expresados con la sintaxis moderna de PlantUML."
---

(uml-actividad)=
# Diagrama de actividad

Un diagrama de actividad representa la ejecución de un proceso mediante acciones y flujos. Permite mostrar decisiones, repetición, caminos concurrentes y responsabilidades distribuidas entre participantes o áreas. Puede describir un proceso de negocio, un algoritmo o una operación del sistema, según el nivel de detalle elegido.

:::{tip} Objetivos de Aprendizaje

Al finalizar este capítulo, se espera que puedas:

1. leer nodos de acción, flujos de control y decisiones en UML 2.5;
2. distinguir decisión de fusión y bifurcación de unión concurrente;
3. expresar lazos, particiones, señales y eventos mediante diagramas de actividad;
4. escribir la sintaxis moderna de actividad en PlantUML y reconocer sus límites.
:::

:::{note} Hoja de ruta del capítulo

**Prerrequisitos.** Poder describir un procedimiento con pasos y condiciones, y distinguir las acciones de las entidades que participan.

**Desarrollo.** Se construyen primero los conceptos de flujo y concurrencia; después se recorren las construcciones de PlantUML con un proceso de reserva como hilo conductor.
:::

## Flujo de control y de datos

Una **actividad** agrupa acciones coordinadas para alcanzar un resultado. Un **nodo de acción** representa una unidad de trabajo, como «Consultar disponibilidad» o «Guardar reserva». Un **flujo de control** indica qué acción puede empezar después de otra; no implica que se transfieran datos. Un **flujo de objeto** transporta un valor u objeto entre acciones, por ejemplo, un `Ejemplar` producido por una consulta y consumido por una operación de reserva.

Los nodos inicial y final delimitan el proceso. UML distingue el final de actividad, que termina toda la actividad, de un final de flujo, que termina un camino sin cancelar los demás. PlantUML ofrece símbolos de inicio, fin y terminación de camino para modelar estas diferencias de forma visual.

### Decisión, fusión y lazos

Una **decisión** selecciona una salida según una condición o guarda. Una **fusión** reúne caminos alternativos que ya se eligieron; no sincroniza caminos concurrentes. Si una actividad tiene más de una salida posible, las guardas deberían ser comprensibles y, cuando corresponda, cubrir los casos posibles.

Un **lazo** representa repetición. Puede modelarse con un nodo de decisión y una vuelta, o con una construcción de repetición. La condición debe dejar claro cuándo continúa y cuándo termina; una vuelta sin salida puede ocultar un proceso que no finaliza.

### Bifurcación y unión concurrente

Una **bifurcación** (fork) divide un flujo de control en caminos que pueden avanzar concurrentemente. Una **unión** (join) sincroniza los caminos entrantes: el flujo posterior espera a que se cumpla la condición de sincronización, normalmente que lleguen todos los caminos. La concurrencia no afirma que haya varios núcleos o hilos de CPU; expresa independencia lógica entre actividades.

Una fusión alternativa no equivale a una unión. En una fusión alcanza con que llegue uno de los caminos seleccionados; en una unión concurrente se espera la sincronización de los caminos que participan en la región.

### Particiones, señales y eventos

Las **particiones** o carriles (swimlanes) organizan acciones según quién las realiza o qué componente es responsable. El carril no es una secuencia separada ni implica por sí mismo concurrencia; los flujos conectan las acciones entre particiones.

Una **señal** comunica un hecho o una solicitud de forma desacoplada. Una acción puede enviar una señal y otra puede esperar o aceptar un evento; el evento disparador también puede ser una llamada, una condición o el paso del tiempo. El diagrama de actividad hace visible el lugar de esos hechos en el flujo, pero una etiqueta debe aclarar el evento y el efecto que produce.

### Actividad y diagrama de flujo clásico

Ambos formatos pueden representar pasos y decisiones. UML agrega semántica explícita para flujos de objetos, particiones, señales y concurrencia con bifurcaciones y uniones. Un diagrama de flujo clásico puede ser suficiente para un algoritmo corto y lineal; actividad resulta más apropiado cuando se necesita comunicar responsabilidades, objetos transferidos o caminos concurrentes. La semejanza de símbolos no garantiza que dos diagramas tengan la misma semántica.

## Sintaxis moderna de PlantUML

La sintaxis moderna de actividad de PlantUML usa palabras clave en lugar de depender de la notación antigua de diagramas de flujo. La fuente de cada ejemplo aparece en un bloque `{code} plantuml`; la directiva `:::{plantuml}` renderiza el mismo lenguaje en la página.

### Inicio, fin y acciones

`start` inicia la actividad; `stop` termina la actividad completa. `end` también puede cerrar una actividad y, dentro de fragmentos como `fork`, `if` o `switch`, puede ser parte de la sintaxis de cierre de esa estructura. Las acciones se escriben como `:texto de acción;`, con dos puntos iniciales y punto y coma final.

```{code} plantuml
:caption: Inicio, acciones y terminación de una actividad
@startuml
start
:Recibir solicitud;
:Validar datos;
if (¿datos válidos?) then (sí)
  :Registrar solicitud;
  stop
else (no)
  :Informar errores;
  end
endif
@enduml
```

La condición separa el camino que registra la solicitud del que informa errores. `stop` y `end` cierran la actividad en cualquiera de esos caminos; el ejemplo es una secuencia de control, no una especificación de la interfaz.

:::{plantuml}
:caption: Flujo básico con caminos de aceptación y rechazo
:label: fig-uml-actividad-basica
:width: 65%
@startuml
start
:Recibir solicitud;
:Validar datos;
if (¿datos válidos?) then (sí)
  :Registrar solicitud;
  stop
else (no)
  :Informar errores;
  end
endif
@enduml
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=VYyxDcJADAB7T-EyWSEpSEubgv6JHbD0eSPbzz4MkBmQyGKI7-jupNNNHsmibhkawDDzIlcxdM2ySFQaYbikLJQMKYX6CLJi93k3wefxykLqpx7jzgU7P_YeEIeZb-Jh6e-E6KEP4OyMXdEWnsuqtiVDNlNj_1VcCLiQrDBxobrlLw)

### Decisiones, alternativas múltiples y lazos

`if (condición) then (etiqueta)` inicia una rama condicional. `elseif` agrega una condición; `else` define el caso alternativo y `endif` cierra la estructura. Las etiquetas entre paréntesis ayudan a identificar las salidas.

`switch (expresión)` permite seleccionar entre valores con `case (valor)`; `endswitch` cierra la selección. Para procesos repetidos, `repeat` inicia un bloque que se ejecuta al menos una vez y `repeat while (condición)` decide si vuelve. `while (condición)` evalúa antes de ejecutar el cuerpo y se cierra con `endwhile`. Las etiquetas `is (sí)` y `not (no)` describen las salidas del lazo.

```{code} plantuml
:caption: Decisiones, switch y lazos con sintaxis moderna
@startuml
start
:Leer opción;
switch (opción)
case (consulta)
  :Buscar ejemplar;
case (reserva)
  :Solicitar reserva;
case (otra)
  :Mostrar menú;
endswitch
while (¿hay solicitudes pendientes?) is (sí)
  :Procesar solicitud;
endwhile (no)
repeat
  :Leer código de ejemplar;
  :Validar código;
repeat while (¿código inválido?) is (sí) not (no)
stop
@enduml
```

El ejemplo separa selección de caminos y repetición. `switch` es útil cuando una expresión tiene varias alternativas nombradas; `while` puede no ejecutar su cuerpo, mientras que `repeat` ejecuta primero la acción y evalúa después la condición.

:::{plantuml}
:caption: Decisión múltiple y validación repetida de un ejemplar
:label: fig-uml-actividad-decision-lazos
:width: 72%
@startuml
start
:Elegir operación;
switch (operación)
case (consultar)
  :Buscar ejemplar;
case (reservar)
  :Iniciar reserva;
case (otra)
  :Mostrar opciones;
endswitch
repeat
  :Leer código;
  :Validar código;
repeat while (¿es inválido?) is (sí) not (no)
:Continuar con la operación;
stop
@enduml
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=VZAxTgNBDEX7OYXLmSvsFkRBFEjQ0lszVmI0a6_smeQ8HIAqB0BiLxZtsgjorOcn_y_vvKG1PtVwG8LwVOnABjqTYeblImPwM7d8hPjLUsjoBDGreK8NLQWAYd89owG90zRXtHGTjJzstDnPwpnRYIM_jjbD2_5VvRmu-ZlVyMdAUu4FgtFM2FbrhcggL5fCBx1X8IaVC_5hdxfOR64E8fuLHFhOy0flog8J2CH68plAtEEUTWF4VGksfT2iAhX_v6DpHHYkpU_1Cg)

Un punto a revisar al leer el dibujo es que las alternativas del `switch` representan opciones diferentes, mientras que el `repeat` vuelve a pedir el código solo cuando la validación falla.

### Concurrencia y particiones

`fork` crea caminos concurrentes. `fork again` inicia otro camino y `end fork` cierra la bifurcación con una unión que sincroniza las ramas. `end merge` reúne caminos sin esperar a todas las ramas, por lo que corresponde a una fusión y no a una unión. Usá la variante que corresponda a la condición de sincronización del proceso.

Las particiones pueden escribirse con `|Nombre del carril|` antes de las acciones, o agruparse con `partition "Nombre" { ... }`. Los carriles ayudan a distinguir responsabilidades; un cambio de carril no crea automáticamente un mensaje ni un flujo de datos.

Si el proceso debe continuar cuando llega cualquiera de las ramas, se puede cerrar una bifurcación con `end merge` en lugar de `end fork`. Esta diferencia cambia la condición de sincronización: `end fork` espera las ramas, mientras que `end merge` reúne las salidas sin imponer esa espera. Usá esta alternativa solo si el proceso tolera que las otras ramas sigan ejecutándose o terminen después.

```{code} plantuml
:caption: Fork, unión y carriles de responsabilidad
@startuml
|Socio|
start
:Solicitar reserva;
|Sistema|
:Validar socio;
fork
  :Verificar disponibilidad;
fork again
  :Consultar sanciones;
end fork
|Sistema|
:Consolidar resultado;
|Bibliotecario|
:Resolver solicitud excepcional;
stop
@enduml
```

Las verificaciones de disponibilidad y sanciones se modelan como concurrentes; la acción de consolidación ocurre después de la unión. El carril del bibliotecario cambia la responsabilidad de la acción final, pero si esa intervención solo aplica a algunas solicitudes convendría agregar una decisión.

```{code} plantuml
:caption: Cierre de caminos con fusión en lugar de sincronización
@startuml
start
fork
  :Consultar catálogo remoto;
fork again
  :Consultar réplica local;
end merge
:Usar respuesta disponible;
stop
@enduml
```

En este esquema se modela que el flujo principal puede continuar cuando llega una respuesta, no que ambas consultas deban terminar. Si la actividad debe procesar o cancelar expresamente la otra consulta, conviene representar también esa coordinación.

:::{plantuml}
:caption: Verificaciones concurrentes asignadas a carriles
:label: fig-uml-actividad-fork-carriles
:width: 80%
@startuml
|Socio|
start
:Solicitar reserva;
|Sistema|
:Validar socio;
fork
  :Verificar disponibilidad;
fork again
  :Consultar sanciones;
end fork
|Sistema|
:Combinar verificaciones;
:Confirmar reserva;
stop
@enduml
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=TY5BDoMwDATvfoXfARcknoDE3SShsprYyA6c8vgqtJW4rmZnd_JKVs-SoS0aWBvcAQyLZg5cydCSJ7tohLaw11SowbBS5kiG3jsj7GpvQBzWZLxzIMPIfqjwxp2LXwLpRSydm1X8zF3uJIFVko-QJOIteuzMWjYWMrx-5j_cFTtbef7zqgdMSeJZ8gc)

La unión obliga a esperar a ambas verificaciones antes de confirmar. Si el diseño permitiera continuar al llegar la primera respuesta o cancelar una tarea, el modelo necesitaría otra estructura y condiciones más precisas.

### Conectores, terminación de caminos, eventos y notas

Un **conector** permite vincular partes de un flujo sin dibujar una línea extensa. PlantUML admite etiquetas de conector como `(A)` en la notación de actividad tradicional; se puede declarar el punto de inicio con `(*)` y conectar el flujo a la etiqueta. Conviene usar conectores solo cuando mejoran la legibilidad y no ocultan un ciclo.

`detach` termina el camino actual sin terminar los demás caminos activos. `kill` señala la terminación abrupta de un camino y se dibuja como una marca de fin. No son equivalentes a una salida normal ni a una unión.

PlantUML no requiere una palabra clave exclusiva para cada acción UML de envío o aceptación de señal: se representa el trabajo con una acción descriptiva, por ejemplo `:Enviar señal ReservaCreada;`, y se explicita el evento recibido en la acción que lo espera. Las notas pueden adjuntarse a una acción con `note left` o `note right` y cerrarse con `end note`; `floating note left` y `floating note right` agregan una nota que no se conecta a un nodo específico.

```{code} plantuml
:caption: Conectores, señal, detach, kill y notas
@startuml
start
:Preparar evento ReservaCreada;
note right
  La señal desacopla al emisor
  del procesamiento posterior.
end note
:Enviar señal ReservaCreada;
if (¿proceso delegado?) then (sí)
  detach
else (no)
  :Esperar evento RespuestaRecibida;
  kill
endif
floating note left
  El camino delegado continúa
  fuera de esta actividad.
end note
@enduml
```

La acción de envío expresa una señal de dominio con nombre, y la espera identifica el evento que desbloquea el camino. `detach` y `kill` muestran terminaciones distintas; no deben intercambiarse solo por conveniencia visual.

Para representar una unión de caminos que convergen en una actividad con conectores, PlantUML ofrece identificadores como `(A)`. La notación tradicional usa `(*)` como inicio y cierre; se incluye acá porque aparece en diagramas existentes, aunque los ejemplos nuevos del capítulo priorizan `start` y `stop`.

```{code} plantuml
:caption: Conector tradicional de actividad
@startuml
(*)
--> :Validar solicitud;
if (¿aprobada?) then (sí)
  --> (A)
else (no)
  :Registrar rechazo;
  --> (A)
endif
(A)
--> :Cerrar trámite;
--> (*)
@enduml
```

El conector `(A)` reúne visualmente los caminos y evita líneas cruzadas. Para describir concurrencia real se requieren `fork` y `end fork`; un conector por sí solo no sincroniza procesos concurrentes.

### Estilos, colores y agrupación

Se puede colorear una acción anteponiendo un color, como `#LightBlue:Validar solicitud;`, o configurar el estilo general con `skinparam activity`. Los colores son señales de lectura y no deben ser la única forma de distinguir responsabilidades o resultados. En los diagramas publicados, cada color relevante tiene que acompañarse con texto o con una leyenda.

`group "Nombre"` agrupa una secuencia relacionada y se cierra con `end group`. `partition "Nombre" { ... }` delimita un bloque de responsabilidades; para carriles sucesivos también se puede usar `|Nombre|`. Elegí carriles si importa quién es responsable y grupos si importa reunir pasos por propósito.

```{code} plantuml
:caption: Colores de acciones, grupos y particiones
@startuml
skinparam activity {
  BackgroundColor #F4F6F8
  BorderColor #192437
  DiamondBackgroundColor #FFFFFF
}
start
group Recepción de solicitud
  #LightBlue:Validar datos;
  :Buscar ejemplar;
end group
partition "Persistencia" {
  #LightGreen:Guardar reserva;
}
stop
@enduml
```

El fondo azul distingue visualmente la validación y el verde resalta la persistencia; el estilo no sustituye los nombres de las acciones. La configuración de `skinparam` establece una apariencia común para las actividades del diagrama.

:::{plantuml}
:caption: Agrupación y estilos para una actividad de reserva
:label: fig-uml-actividad-estilos-grupos
:width: 68%
@startuml
skinparam activity {
  BackgroundColor #F4F6F8
  BorderColor #192437
  DiamondBackgroundColor #FFFFFF
}
start
group Recepción de solicitud
  #LightBlue:Validar datos;
  :Buscar ejemplar;
end group
partition "Persistencia" {
  #LightGreen:Guardar reserva;
}
stop
@enduml
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=ZY89TgNBDEZ7n8JKTgBEAXabaIk2DQWioLdmrGAyf_J4IkURp-IIXAztQIfL7-l7tnfVSK3FAPUkqZBSRHImZ7ELXgFxInc6am7JP-WQFdfzZt7ODwvJ6ln_0pvH283dPSDuhWJO_n-tD3xCXwgLK_jKjouT76-EnrHmIE6seUBcP8vx3abQeHijIJ4UPVmuIyAOU6uOFPmDYwmkI3Dy2I1QSE1McsLVC2uVapyc0Kr_8is9KHMaDo10sSpX1jON_bJcYMfJtxh-AA)

La agrupación deja visible la etapa de recepción y la partición identifica la responsabilidad de persistir. Los colores refuerzan la lectura, pero las etiquetas siguen comunicando el significado si la imagen se imprime en escala de grises.

## Resumen

- Actividad describe acciones y flujos de control o de objetos.
- Decisión elige una salida y fusión reúne alternativas; fork divide el flujo y join sincroniza caminos concurrentes.
- Los lazos expresan repetición; las particiones muestran responsabilidad, no concurrencia por sí mismas.
- Señales y eventos se explican con acciones y etiquetas que aclaren quién comunica qué y cuándo.
- La notación de PlantUML agiliza el dibujo, pero no reemplaza la semántica del modelo ni la descripción de condiciones.

## Ejercicios

```{exercise}
:label: ex-uml-actividad-1

Modelá el proceso «Procesar pedido»: recibir pedido, validar datos y decidir si está completo. Si falta información, solicitar corrección y volver a validar; si está completo, calcular el total y registrar el pedido. Usá un lazo para la corrección y diferenciá las guardas.
```

:::{solution} ex-uml-actividad-1
:class: dropdown

La solución repite la captura y validación mientras falte información. La salida «completo» conduce a calcular el total y registrar; la salida «incompleto» solicita una corrección y vuelve a la validación.

```{code} plantuml
@startuml
start
:Recibir pedido;
repeat
  :Validar datos;
  if (¿pedido completo?) then (sí)
    :Calcular total;
  else (no)
    :Solicitar corrección;
    :Recibir datos corregidos;
  endif
repeat while (¿faltan datos?) is (sí) not (no)
:Registrar pedido;
stop
@enduml
```
:::

```{exercise}
:label: ex-uml-actividad-2

En un sistema de biblioteca, consultar disponibilidad y verificar sanciones puede hacerse en paralelo. Representá el fork y la unión; después agregá una decisión para confirmar la reserva solo si ambas verificaciones resultan satisfactorias.
```

:::{solution} ex-uml-actividad-2
:class: dropdown

El fork divide el control entre las verificaciones y `end fork` espera a que ambas terminen. La decisión posterior recibe los dos resultados y elige confirmar o rechazar.

```{code} plantuml
@startuml
start
fork
  :Consultar disponibilidad;
fork again
  :Verificar sanciones;
end fork
if (¿disponible y sin sanciones?) then (sí)
  :Confirmar reserva;
else (no)
  :Informar rechazo;
endif
stop
@enduml
```
:::

## Próximo paso

Para modelar cómo una entidad cambia de condición frente a eventos a lo largo de su ciclo de vida, seguí con el [diagrama de estados](estados.md).
