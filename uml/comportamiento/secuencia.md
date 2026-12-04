---
title: "Diagrama de secuencia"
description: "Interacciones, mensajes y fragmentos combinados UML 2.5 expresados en PlantUML."
---

(uml-secuencia)=
# Diagrama de secuencia

Un diagrama de secuencia muestra cómo participantes colaboran para realizar una interacción y en qué orden intercambian mensajes. En UML 2.5 forma parte de los diagramas de interacción. Su eje horizontal organiza participantes; el eje vertical representa el avance del tiempo, de arriba hacia abajo. El dibujo no fija una escala temporal salvo que se indiquen restricciones de duración.

:::{tip} Objetivos de Aprendizaje

Al finalizar este capítulo, se espera que puedas:

1. identificar participantes, líneas de vida, mensajes y activaciones;
2. distinguir mensajes síncronos, asíncronos, de retorno y extremos perdidos o encontrados;
3. interpretar creación, destrucción y fragmentos combinados;
4. escribir diagramas de secuencia con las construcciones principales de PlantUML.
:::

:::{note} Hoja de ruta del capítulo

**Prerrequisitos.** Conocer los objetivos de un sistema y distinguir las responsabilidades de sus objetos o servicios.

**Desarrollo.** Se presentan primero los elementos de la interacción y después los fragmentos UML. La sintaxis se ilustra con escenarios de reservas y objetos Java; PlantUML automatiza la disposición, pero las decisiones de modelado siguen siendo responsabilidad de quien diseña el diagrama.
:::

## Elementos de una interacción

Un **participante** es una instancia, rol o elemento que toma parte en la interacción. Se dibuja como una cabecera y una **línea de vida** vertical. La línea indica que el participante existe durante el intervalo representado; no afirma por sí sola que esté ejecutando código todo el tiempo.

Un **mensaje** representa comunicación entre participantes. Puede corresponder a una llamada de operación, una señal u otra comunicación definida por el modelo:

- Un mensaje **síncrono** transfiere el control al receptor; el emisor puede esperar el resultado. Una flecha continua y una punta cerrada son una convención visual habitual.
- Un mensaje **asíncrono** no hace que el emisor espere la finalización del receptor. Puede representar una señal o el envío a una cola.
- Un mensaje **de retorno** muestra la respuesta o el control que vuelve al emisor. Suele dibujarse con línea discontinua; se omite si no aporta información.
- Un mensaje **encontrado** llega desde un origen que no forma parte del diagrama; uno **perdido** sale hacia un destino no mostrado. Se usan cuando ese extremo externo es relevante para el análisis.
- Un **auto-mensaje** sale de una línea de vida y vuelve a ella para mostrar una llamada interna o recursiva.

Una **barra de activación** representa el intervalo en que una participación ejecuta una acción o tiene el control. Puede haber activaciones anidadas cuando una llamada genera otra. La barra no es una medida de carga de CPU ni una duración física.

La creación de un objeto se representa cuando una línea de vida comienza en el mensaje de creación. La destrucción termina la línea de vida con una marca de fin. UML no obliga a dibujar todos los constructores ni toda destrucción: se muestran cuando explican la interacción.

## Fragmentos combinados de UML 2.5

Un **fragmento combinado** delimita una parte de la interacción y aplica un operador a sus operandos:

| Operador | Lectura |
| :--- | :--- |
| `alt` | Alternativas excluyentes, cada una con su guarda; equivale a elegir un camino |
| `opt` | Fragmento opcional que ocurre si se cumple su guarda |
| `loop` | Repetición mientras se cumpla una condición o durante un intervalo indicado |
| `par` | Operandos que pueden ejecutarse en paralelo |
| `break` | Camino que interrumpe la interacción envolvente cuando se cumple su condición |
| `critical` | Región crítica cuya ejecución debe tratarse como indivisible respecto de la concurrencia definida |
| `ref` | Referencia a otra interacción definida por separado |

Estos operadores no son equivalentes a una secuencia lineal de mensajes. Las guardas de `alt` y `opt` explican en qué condición se elige el camino; `par` expresa que no se especifica un orden total entre operandos. Una referencia `ref` permite abstraer un escenario sin copiar sus detalles.

## Sintaxis de PlantUML

PlantUML toma la fuente delimitada por `@startuml` y `@enduml` y la convierte en un diagrama. El orden de las declaraciones de participantes suele determinar el orden horizontal; las líneas de mensajes determinan el orden vertical. En los bloques `{code} plantuml` de esta página se ve la fuente, y en los bloques `:::{plantuml}` se renderiza.

### Participantes y mensajes

Se declaran roles con `actor` y componentes con `participant`. PlantUML también ofrece cabeceras estereotipadas para `boundary`, `control`, `entity`, `database`, `collections` y `queue`. Una etiqueta entre comillas define el texto visible y `as` asigna un alias breve. En Java, los estereotipos son una ayuda visual; no prueban que el programa use un patrón arquitectónico específico.

Las flechas más habituales son `->` para una llamada o mensaje, `-->` para un retorno discontinuo y `->>` para un mensaje asíncrono. PlantUML dispone además de `->x` y `->o` para extremos con cruz o círculo; `->?` y `?->` indican un destino o un origen no identificado. El sentido de la flecha señala quién envía y quién recibe.

```{code} plantuml
:caption: Declaración de participantes y formas de mensajes
@startuml
actor "Socio" as Socio
boundary "Pantalla de reservas" as UI
control "ControladorReserva" as Control
entity "Reserva" as Reserva
database "CatalogoDB" as DB
collections "Reservas" as Reservas
queue "Cola de avisos" as Cola
participant "Servicio externo" as Externo

Socio -> UI : solicitar(isbn)
UI -> Control : reservar(socioId, isbn)
Control -> DB : buscarDisponible(isbn)
DB --> Control : resultado
Control ->> Cola : publicar(ReservaCreada)
Control ->x Externo : notificar() / canal caído
Control ->o UI : señal auxiliar
Control ->? : destino desconocido
?-> UI : origen desconocido
Control -> Control : normalizarISBN(isbn)
@enduml
```

En un modelo de análisis se prefieren nombres de mensajes que expresen intención, como `buscarDisponible`, en lugar de copiar todos los detalles de una firma de Java. La forma discontinua de retorno ayuda a leer la respuesta, mientras que los extremos especiales hacen explícito que una parte de la comunicación queda fuera del escenario.

:::{plantuml}
:caption: Mensajes entre capas de una aplicación de reservas
:label: fig-uml-secuencia-mensajes
:width: 85%
@startuml
actor "Socio" as Socio
boundary "Pantalla de reservas" as UI
control "ControladorReserva" as Control
database "CatalogoDB" as DB
queue "Cola de avisos" as Cola

Socio -> UI : solicitarReserva(isbn)
UI -> Control : reservar(socioId, isbn)
activate Control
Control -> DB : buscarDisponible(isbn)
activate DB
DB --> Control : ejemplar disponible
deactivate DB
Control ->> Cola : publicar(ReservaSolicitada)
Control --> UI : número de reserva
deactivate Control
UI --> Socio : mostrar confirmación
@enduml
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=XZE9bsMwDIV3nYLw5AD1BTwYgePFW9HAB6AltVAhiw4pGei5unXNxQr_JW43Qvoe3nvkWSJyTINXqCMxZFfSjjJAgWVSPaVgkL8ge8UQ0XsEY4GtWJ5QFrBrlaYQmTxkl3VAQ_y2MguyPSuDEXsUC9kFI3r6oKZegKZWt2TT_EGrBU5OSDa1R6WWPFBU0LVQgpB32kXcbXInfTiprp2JzQ7KPSjnMqtb8wIrhzq6CaN9JNslRQVNDSX0STRy42Sk4Hpv83-6plZNDcUfM_tph9Ejg3nIlLFHydOlWlpBCWPqvdPI-VbkuhUzeHrie-tw_xks0-EER4O9y7yEoloPCCUMJJGRQVN4dzygdvfvoM42mDT4Xw)

La figura separa la interfaz, el controlador, la base de datos y la cola. La respuesta vuelve desde la base de datos antes de que el controlador confirme la operación; la publicación asíncrona no obliga al controlador a esperar que la cola procese la notificación.

### Activaciones, creación, destrucción y organización

`activate Participante` y `deactivate Participante` abren y cierran una barra de activación. Como abreviaturas, `++` en el mensaje activa el receptor y `--` desactiva al emisor en el retorno. Usá una sola convención por escenario para que el anidamiento se pueda seguir.

`create participant Alias` crea la línea de vida desde ese punto. También se puede escribir `create` seguido por el tipo de participante antes de enviarle el mensaje de creación. `destroy Alias` termina la línea de vida y muestra que el objeto deja de existir en la interacción.

`autonumber` numera mensajes; `== título ==` inserta un divisor; `...` señala una demora o una pausa relevante. `box "nombre"` agrupa visualmente participantes y se cierra con `end box`. Estas opciones ordenan la lectura, pero no agregan comportamiento al modelo.

```{code} plantuml
:caption: Activaciones, creación, destrucción y divisores
@startuml
autonumber
actor Cliente
participant "Servicio de sesión" as Sesion
Cliente -> Sesion ++ : iniciar()
Sesion --> Cliente -- : token
== Renovación del token ==
Cliente -> Sesion : renovar(token)
create participant "Registro de auditoría" as Auditoria
Sesion -> Auditoria ++ : registrarInicio()
Auditoria --> Sesion -- : confirmado
... espera de actividad ...
Sesion -> Auditoria : cerrarRegistro()
destroy Auditoria
Sesion --> Cliente : token actualizado
@enduml
```

El ejemplo hace visible el intervalo de trabajo del servicio y el momento en que aparece el registro de auditoría. El divisor separa dos etapas de la interacción; la demora indica que existe un intervalo significativo, no su duración exacta.

:::{plantuml}
:caption: Creación de un registro y renovación de sesión
:label: fig-uml-secuencia-ciclo-vida
:width: 75%
@startuml
autonumber
actor Cliente
participant "Servicio de sesión" as Sesion
box "Persistencia y auditoría" #LightBlue
database "Base de sesiones" as DB
participant "Registro de auditoría" as Auditoria
end box
Cliente -> Sesion ++ : renovar(token)
Sesion -> DB : validar(token)
DB --> Sesion : sesión válida
create participant Auditoria
Sesion -> Auditoria : registrarRenovación()
Auditoria --> Sesion : confirmado
Sesion -> DB : guardar(nuevoToken)
DB --> Sesion : guardado
destroy Auditoria
Sesion --> Cliente -- : nuevoToken
@enduml
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=bZBBbsJADEX3cwor3YBQLpAFoilLFhX0Ak7GpVaTMfJ4IjhOD9BVj8DFqoSUQMVmpBl73n_2KhqqpbZxmExCaitSh7WJwkvDFIzcAdW45gMGg2xH2nHNAp4gUuTzT8gAI-wosgRXyRGyV9LI0SjUjHACTJ5N9PyNGTxteP9hZZPIeTSsMBJkZX-OPAkUB-C6vA_e0p6j6RB8S8QIz5cro6PgoZKjG9UhX45isFhAAUpBOtSZySeFuRtL-RLWJRTQYcN-qq5LyKf_xd-00J2_-j5XK6ER3EpOIhP6-jbkDzOgbgeRuufN5m5quQusJbyztujlv-k-ofamIVEnb491Lz1enKd-bacHcvkSrovKoYAJ51YUfGqbXw)

La caja agrupa elementos relacionados con persistencia y auditoría. La línea de vida de auditoría empieza con su creación y termina explícitamente; la de la base de sesiones ya existe antes del escenario.

### Fragmentos combinados y notas

En PlantUML, `alt` abre alternativas y `else` separa caminos; `opt` delimita un camino opcional. `loop` encierra una repetición. `par` y `else` separan operandos concurrentes, y `end` cierra el fragmento. `break` encierra un camino que interrumpe el resto de la interacción. `critical` delimita una región crítica; `group` agrupa mensajes para facilitar la lectura. `ref over Participantes : nombre` representa una referencia a otra interacción y se cierra con `end ref`.

Las notas se agregan con `note left`, `note right` o `note over` seguido de los participantes; para una nota de varias líneas se cierra con `end note`. `hnote` y `rnote` ofrecen variantes de forma hexagonal y rectangular redondeada. Las formas de nota son visuales, no operadores UML.

```{code} plantuml
:caption: Sintaxis de fragmentos combinados, referencias y notas
@startuml
participant "ControladorReserva" as C
participant "Catalogo" as Catalogo
participant "Notificador" as Notificador

group Validar y reservar
  C -> Catalogo : consultar(isbn)
  alt ejemplar disponible
    C -> Catalogo : reservar(isbn)
  else sin ejemplares
    C --> C : construir respuesta de rechazo
  end
  opt reserva confirmada
    C -> Notificador : enviarConfirmación()
  end
  loop por cada ejemplar solicitado
    C -> Catalogo : verificar(ejemplar)
  end
  par registrar
    C -> Catalogo : guardarReserva()
  else notificar
    C -> Notificador : publicarEvento()
  end
  critical actualizar contador
    C -> Catalogo : incrementarReservas()
  end
  break solicitud inválida
    C --> C : terminar interacción
  end
end
ref over C, Catalogo : Registrar auditoría
end ref
note right of C
  Cada camino debe tener
  una condición entendible.
end note
hnote over Catalogo : Persistencia
rnote over Notificador : Entrega eventual
@enduml
```

El código reúne operadores para mostrar su forma, pero en un modelo real conviene que cada fragmento responda una pregunta concreta. Por ejemplo, `par` es apropiado si el registro y la notificación pueden ocurrir en cualquier orden; no corresponde usarlo solo para hacer el dibujo más compacto.

:::{plantuml}
:caption: Alternativas, repetición y concurrencia en el flujo de reserva
:label: fig-uml-secuencia-fragmentos
:width: 90%
@startuml
actor Socio
participant "ControladorReserva" as C
database Catalogo
queue "Cola de notificaciones" as Q

Socio -> C : reservar(listaISBN)
activate C
loop por cada ISBN
  C -> Catalogo : comprobarDisponibilidad(ISBN)
  Catalogo --> C : disponibilidad
end
alt todas las obras disponibles
  C -> Catalogo : confirmarReserva()
  par guardar comprobante
    C -> Catalogo : persistir()
  else programar aviso
    C ->> Q : publicar(ReservaConfirmada)
  end
else falta algún ejemplar
  C --> Socio : informar indisponibilidad
end
deactivate C
@enduml
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=bZExTgMxEEV7n-KLKhS5QIooYmlokCAn-LueRIO8HjP25nC0XAztJgQQqT3vv--ZXW30No0pcGjm2NugFgq96aCFueGus9zcEqP5q1TxE-_Aii5ENvasgo6NyY4W3ieZZCYSEQXZmh504KCWpS7USwiLAustOmzg50RfJa2NT_uH5_u5iZ7YBF1IZgXFHAMjMT8HoFvgixMbDDYWt57-qLVY1l6TRsbVOQ0_o-uLNP6ZC5JjYGpoFlmRWGG9s17HktSb1nxQH_m9lNWsKnQcJ3qkX2vlJgH4H1DEq9amvpCSqqC4HZ0jHTxptSu2xcsMTH3Sgb66GLtLg8glIMewhByYGsF0_PzIkDcZS6KfP7Deng-MDTQfbG4PzTfWEeXXEXaS4zSmLw)

La repetición comprueba cada elemento de la lista; `alt` separa los resultados posibles y `par` expresa dos tareas que no tienen un orden total especificado. El diagrama no afirma que la persistencia y el envío sean atómicos; esa garantía requeriría otra decisión de diseño.

## Ejemplos con Java y objetos

Una secuencia UML puede aclarar las responsabilidades entre objetos sin convertirse en una transcripción de código. En el siguiente ejemplo, el controlador coordina objetos `Reserva`, `Catalogo` y `RepositorioReserva`. Cada mensaje representa una colaboración con nombre de intención.

```{code} plantuml
:caption: Interacción entre objetos Java para registrar una reserva
@startuml
actor "Socio" as Socio
boundary "ReservaView" as Vista
control "ReservaController" as Controlador
entity "Catalogo" as Catalogo
entity "Reserva" as Reserva
database "ReservaRepository" as Repositorio

Socio -> Vista : solicitarReserva(isbn)
Vista -> Controlador : reservar(socioId, isbn)
activate Controlador
Controlador -> Catalogo : buscarEjemplar(isbn)
Catalogo --> Controlador : Ejemplar
create Reserva
Controlador -> Reserva : Reserva(socioId, Ejemplar)
Reserva --> Controlador : reserva validada
Controlador -> Repositorio : guardar(Reserva)
Repositorio --> Controlador : idReserva
Controlador --> Vista : confirmación(idReserva)
deactivate Controlador
Vista --> Socio : mostrar(idReserva)
@enduml
```

El mensaje de creación separa el inicio del objeto de las colaboraciones posteriores. Si la instancia de `Reserva` ya existiera antes del escenario, la línea de vida comenzaría junto con las demás y no haría falta `create`.

:::{plantuml}
:caption: Objetos Java que colaboran para confirmar una reserva
:label: fig-uml-secuencia-java
:width: 85%
@startuml
actor "Socio" as Socio
boundary "ReservaView" as Vista
control "ReservaController" as Controlador
entity "Catalogo" as Catalogo
entity "Reserva" as Reserva
database "ReservaRepository" as Repositorio

Socio -> Vista : solicitarReserva(isbn)
Vista -> Controlador : reservar(socioId, isbn)
activate Controlador
Controlador -> Catalogo : buscarEjemplar(isbn)
Catalogo --> Controlador : Ejemplar
create Reserva
Controlador -> Reserva : construir(socioId, ejemplar)
Reserva --> Controlador : reserva
Controlador -> Repositorio : guardar(reserva)
Repositorio --> Controlador : id
Controlador --> Vista : confirmación(id)
deactivate Controlador
Vista --> Socio : mostrarConfirmación(id)
@enduml
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=dZIxbsMwDEV3nYLw5AD1BTwEAYIOXVMgOy2pAQtZDCg6Rc7VI_RihS3Zdep2E_2_3icpH5Ki6NAHg1ZZoHplS1wBJphOpuMhOpQ7VCefvNzwTP5j0s-UFI3lqMJhkY-5Dl4mUynRsRgflfQO1REVA19yylwsauFMYjkbh4odJr-oJ3_lRMpyL75SEhsz9Q3NPjcILSQOZElRyuWaUhd3JsvNft0jtCDZJHUaOS_uCbIdrdIN1T-MtL46ksow0EI3JIvy_O77a0ApkYvebGJnp7Hix5R59F8J5TO0YDkmlYFWjfrC2JnZts2R_7jLBqGFy4DiUOpiHnk_8pZJ7hG32r3l-EbSo6Wvz1iT2xnn_9xkeY1mn_87aKHnpIJy3BAOPrqhD98)

El ejemplo mantiene el nivel de abstracción en las responsabilidades. No muestra atributos, estructuras internas ni sentencias Java; esos detalles corresponden a otros modelos o al código de implementación.

## Resumen

- La secuencia muestra participantes, líneas de vida y orden de mensajes, no una escala temporal automática.
- Los mensajes pueden ser síncronos, asíncronos, de retorno, internos o conectados con extremos no mostrados.
- Activaciones, creación y destrucción hacen explícito el control y la existencia de participantes.
- `alt`, `opt`, `loop`, `par`, `break`, `critical` y `ref` representan estructuras distintas; elegí cada una según la semántica del escenario.
- PlantUML aporta sintaxis de presentación y organización; no decide las responsabilidades correctas del modelo.

## Ejercicios

```{exercise}
:label: ex-uml-secuencia-1

Modelá con secuencia una operación Java `transferir(origen, destino, monto)`. Debe validar el monto, consultar saldo, debitar la cuenta de origen y acreditar la cuenta de destino. Separá el camino exitoso del rechazo por saldo insuficiente e indicá qué mensajes son síncronos.
```

:::{solution} ex-uml-secuencia-1
:class: dropdown

Una solución posible hace que `TransferenciaService` coordine las dos cuentas. La consulta y las operaciones sobre las cuentas son llamadas síncronas; la respuesta se muestra como retorno discontinuo. La alternativa representa la condición de saldo, no dos acciones simultáneas.

```{code} plantuml
@startuml
actor Cliente
participant "TransferenciaService" as Servicio
entity "Cuenta origen" as Origen
entity "Cuenta destino" as Destino
Cliente -> Servicio : transferir(origen, destino, monto)
activate Servicio
Servicio -> Origen : saldoDisponible()
Origen --> Servicio : saldo
alt monto válido y saldo suficiente
  Servicio -> Origen : debitar(monto)
  Servicio -> Destino : acreditar(monto)
  Servicio --> Cliente : transferencia confirmada
else monto inválido o saldo insuficiente
  Servicio --> Cliente : rechazo(motivo)
end
deactivate Servicio
@enduml
```
:::

```{exercise}
:label: ex-uml-secuencia-2

Una notificación se publica en una cola mientras se guarda la reserva. Representá ambas tareas con `par`, usá un mensaje asíncrono para la cola y agregá una nota que aclare qué aspecto no garantiza el diagrama.
```

:::{solution} ex-uml-secuencia-2
:class: dropdown

La flecha `->>` comunica el envío asíncrono. `par` indica que no se especifica un orden total entre los operandos. El diagrama no garantiza atomicidad ni entrega exactamente una vez; esas propiedades tienen que definirse en el diseño del sistema.

```{code} plantuml
@startuml
participant "ReservaService" as Servicio
database "ReservaRepository" as Repo
queue "ColaEventos" as Cola
Servicio -> Servicio : confirmarReserva()
par persistir
  Servicio -> Repo : guardar(reserva)
else publicar evento
  Servicio ->> Cola : publicar(ReservaConfirmada)
end
note over Servicio, Cola
  El fragmento no define atomicidad
  ni política de reintentos.
end note
@enduml
```
:::

## Próximo paso

Para representar un proceso como acciones, decisiones, concurrencia y flujos, seguí con el [diagrama de actividad](actividad.md).
