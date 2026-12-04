---
title: "Diagrama de casos de uso"
description: "Conceptos UML 2.5 y sintaxis PlantUML para modelar actores y objetivos del sistema."
---

(uml-casos-de-uso)=
# Diagrama de casos de uso

Un diagrama de casos de uso presenta los servicios que un sistema ofrece a su entorno. Ayuda a delimitar qué responsabilidad pertenece al sistema y qué objetivos esperan alcanzar los actores externos. No detalla el algoritmo ni el orden de cada mensaje: para eso se usan otros diagramas de comportamiento.

:::{tip} Objetivos de Aprendizaje

Al finalizar este capítulo, se espera que puedas:

1. distinguir actores, casos de uso y límite del sistema;
2. interpretar asociaciones, generalizaciones, `<<include>>` y `<<extend>>`;
3. escribir y leer diagramas de casos de uso con PlantUML;
4. elegir relaciones sin confundir reutilización obligatoria con comportamiento opcional.
:::

:::{note} Hoja de ruta del capítulo

**Prerrequisitos.** Reconocer la diferencia entre el sistema que se modela y su entorno, y poder describir un objetivo observable de un usuario.

**Desarrollo.** Primero se presentan los elementos UML 2.5 y sus relaciones; luego se muestra cómo escribirlos y renderizarlos con PlantUML. Los ejemplos usan un sistema de biblioteca.
:::

## Qué representa el diagrama

Un **caso de uso** especifica un comportamiento del sistema que produce un resultado observable y valioso para uno o más actores. Su nombre suele expresar una meta con verbo y objeto: «Reservar ejemplar» o «Consultar catálogo». El caso no es una pantalla, una clase ni un método; describe una capacidad del sistema desde la perspectiva de quienes interactúan con él.

Un **actor** representa un rol externo que interactúa con el sistema. Puede ser una persona, otra organización o un sistema de software. El actor no es una persona concreta: «Socio» describe un rol que muchas personas pueden asumir. Un actor **primario** inicia la interacción para alcanzar una meta. Uno **secundario** brinda un servicio o participa como apoyo; por ejemplo, una pasarela externa puede autorizar un pago iniciado por el sistema.

El **límite del sistema** encierra los casos de uso que forman parte de la responsabilidad analizada. Los actores quedan afuera. Delimitarlo evita atribuir al sistema tareas que corresponden a un servicio externo y permite discutir qué se incluye en el alcance del proyecto.

### Asociaciones y generalización

Una **asociación** conecta un actor con un caso de uso y expresa que existe comunicación entre ambos. Por sí sola no indica el orden de mensajes, la dirección de cada llamada ni la cardinalidad de ejecuciones. Una asociación dirigida en un dibujo de PlantUML sirve para ordenar visualmente el gráfico; no cambia el significado esencial de la relación UML.

La **generalización** conecta un elemento especializado con otro más general. Un actor especializado hereda las relaciones y capacidades del actor general; por ejemplo, `Bibliotecario` puede especializar `UsuarioBiblioteca`. También se puede generalizar un caso de uso cuando uno especializado concreta el comportamiento común de otro. La punta triangular vacía apunta al elemento general.

### Inclusión y extensión

`<<include>>` indica que el caso de uso base incorpora obligatoriamente el comportamiento del caso incluido cada vez que se ejecuta la parte que lo invoca. Es útil para extraer un comportamiento común y reutilizarlo. La flecha punteada va desde el caso base hacia el caso incluido: «Registrar préstamo» incluye «Validar socio».

`<<extend>>` indica que un caso de uso de extensión agrega comportamiento al caso base bajo una condición o en un punto de extensión definido. El caso base sigue siendo completo sin esa extensión. La flecha punteada va desde el caso que extiende hacia el caso base: «Notificar demora» puede extender «Consultar préstamo» cuando se detecta un atraso.

Un **punto de extensión** nombra una posición del comportamiento base en la que puede insertarse la extensión. PlantUML permite mostrar esa nota junto al caso base, pero el diagrama no reemplaza la descripción textual de la condición y el comportamiento agregado.

:::{warning}

No uses `<<include>>` para indicar una variante opcional ni `<<extend>>` solo porque dos casos comparten pasos. Include expresa incorporación requerida desde el caso base; extend expresa una adición condicional a un caso base que ya tiene sentido por sí mismo.
:::

## Sintaxis de PlantUML

La directiva de este repositorio admite el cuerpo PlantUML y opciones como `:caption:`, `:label:` y `:width:`. Para mostrar sintaxis sin dibujarla, se usa un bloque `{code}` tipado como `plantuml`; el plugin deja esos bloques como texto. Para renderizar, se usa `:::{plantuml}`. En los bloques de código, `@startuml` y `@enduml` delimitan la fuente que PlantUML interpreta.

### Declarar actores y casos de uso

Se puede declarar un actor con `actor Nombre`, con una etiqueta entre comillas y alias, o con la forma de muñeco `:Nombre:`. Los casos de uso se pueden escribir con `usecase "Etiqueta" as Alias` o con la forma breve `(Etiqueta)`. El alias es un identificador estable para relacionar elementos aunque cambie el texto visible.

```{code} plantuml
:caption: Declaración de actores, casos de uso y alias
@startuml
actor "Socio de la biblioteca" as Socio
:Bibliotecario: as Bibliotecario
usecase "Consultar catálogo" as UC_Consultar
(Reservar ejemplar) as UC_Reservar
@enduml
```

`as` separa la etiqueta que se muestra del nombre que se usa en las relaciones. Conviene usar alias cuando una etiqueta tiene espacios, acentos o se repite en distintas partes del modelo.

### Límite del sistema, asociaciones y relaciones

`rectangle` o `package` puede agrupar los casos de uso que están dentro del límite del sistema. El nombre del contenedor identifica el alcance analizado. Las asociaciones se escriben con `-->` o `--`; las dependencias se expresan con `..>` y su etiqueta. Para generalización, `<|--` dibuja una punta vacía orientada hacia el elemento general.

```{code} plantuml
:caption: Sintaxis de límite, asociación, generalización, include y extend
@startuml
left to right direction
actor "Socio" as Socio
actor "Socio docente" as Docente
actor "Servicio de identidad" as Identidad

rectangle "Sistema de biblioteca" {
  usecase "Consultar catálogo" as Consultar
  usecase "Reservar ejemplar" as Reservar
  usecase "Validar identidad" as Validar
  usecase "Solicitar reserva prioritaria" as Prioritaria
  usecase "Informar prioridad" as Informar

  (Solicitar reserva prioritaria) ..> (Informar) : <<include>>
  (Reservar ejemplar) ..> (Validar) : <<include>>
  (Solicitar reserva prioritaria) ..> (Reservar ejemplar) : <<extend>>
}
Socio --> Consultar
Socio --> Reservar
Socio <|-- Docente
Identidad --> Validar
@enduml
```

En PlantUML, el mismo vínculo puede expresarse con alias, como `Prioritaria ..> Reservar : <<extend>>`; la etiqueta del extremo no altera la dirección. UML define `include` desde el caso base al incluido y `extend` desde la extensión hacia el caso base. En el ejemplo, la flecha de `Reservar` a `Validar` muestra inclusión. La extensión prioritaria apunta al caso base `Reservar`; para que el punto de extensión quede explícito, se agrega una nota al caso base.

:::{plantuml}
:caption: Casos de uso de una biblioteca y dirección de las relaciones
:label: fig-uml-casos-uso-relaciones
:width: 85%
@startuml
left to right direction
actor "Socio" as Socio
actor "Socio docente" as Docente
actor "Servicio de identidad" as Identidad
rectangle "Sistema de biblioteca" {
  usecase "Consultar catálogo" as Consultar
  usecase "Reservar ejemplar" as Reservar
  usecase "Validar identidad" as Validar
  usecase "Solicitar reserva prioritaria" as Prioritaria
  usecase "Informar prioridad" as Informar
  Prioritaria ..> Informar : <<include>>
  Reservar ..> Validar : <<include>>
  Prioritaria ..> Reservar : <<extend>>
  note right of Reservar
    Punto de extensión:
    verificar prioridad del socio
  end note
}
Socio --> Consultar
Socio --> Reservar
Socio <|-- Docente
Identidad --> Validar
@enduml
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=XZLLbcMwDIbvmoLw3RkgCIwA7SW3oAF6ZyQmZSFLAUUHBdoO0xk6QhYrLNuKmhv58-NDIrdJUXTovfF0UtAIwuc3BcdCVjkGg1ajQHOIlmMDmCBb_2Rw0VJQyuHnyS4AyZUzQ8COgrJDl8Hd4pmxFYazJ2gOnJR6HOkjHz1HJYsNfBqAIZHFRNA8xZAGryhgUW8_Pp6nwYpewy-USK4oQO_UXzxKRhe1Jl_Rs0N5mHJWa_AQPVse-8tUBi7CUUaFMSft736duAunKD3KzJePmGUDdSKsVl0JwRo2Gw7WD466zkB5QKaWyR-hx2olaQTpQym4zIWoNO89nuq_AdgPQfPuMp749hvWOXAl4RPb-jHgyEPK1wFAweW65ttMN9K2XbWhu1baTdLmq23LDZUTyeSyii0FN_T-Dw)

La figura distingue tres relaciones diferentes. El actor docente hereda el rol general de socio. Reservar incluye validar identidad como parte requerida del flujo descrito. La solicitud prioritaria extiende la reserva en el punto indicado por la nota; el caso base sigue teniendo sentido aunque la extensión no aplique.

### Dirección, notas y estilos de actor

`left to right direction` sugiere una disposición horizontal, útil cuando hay actores a los costados del límite. El motor puede ajustar el diseño si el diagrama crece, por lo que la disposición no debería usarse para comunicar semántica.

Las notas ayudan a explicar una condición, un punto de extensión o una decisión de alcance. Se pueden adjuntar con `note right of Elemento`, `note left of Elemento` o `note top of Elemento`, y se cierran con `end note`. `skinparam actorStyle` permite probar estilos `awesome`, `hollow` y `stick`; son opciones visuales y no cambian la semántica UML.

```{code} plantuml
:caption: Nota y estilos visuales de los actores
@startuml
left to right direction
skinparam actorStyle hollow
actor "Socio" as S
usecase "Consultar catálogo" as C
S --> C
note right of C
  El catálogo puede consultarse
  sin iniciar sesión.
end note
@enduml
```

El valor `hollow` se muestra para que la opción tenga un ejemplo completo. Para comparar, reemplazalo por `awesome` o `stick` y observá que solo cambia el dibujo del actor. El siguiente diagrama renderizado usa `awesome`.

:::{plantuml}
:caption: Caso de uso con nota y actor de estilo awesome
:label: fig-uml-casos-uso-notas-estilos
:width: 70%
@startuml
left to right direction
skinparam actorStyle awesome
actor "Socio" as S
rectangle "Catálogo" {
  usecase "Consultar catálogo" as C
}
S --> C
note right of C
  Servicio disponible sin
  iniciar sesión.
end note
@enduml
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=RY7RacNQDEX_NcXF_8kIJeAR3gTKs-KIPkvhSW4IIcN0ho7gxYJLob-Hey7nFMk916VRk0siHV3na2LSLjXVjeJT7cadF3BN7yUfTcB3CV-EfhGG4lV9AAcK7R7b3ATDyLl9N599wJOANaRy7Nwt1pbcUf8XHBjpRQWHwwdGMk_5a_ELRgKK9C-t6pg0bm56boJQI0BNq3JHSOj2Y0cSm7Af0ElsWpf2Bg)

La nota aclara una regla que no conviene codificar con la forma o el color del caso de uso. La información relevante permanece visible aunque se cambie el tema o el estilo del actor.

El límite también se puede agrupar con `package`; se comporta como un contenedor visual equivalente para delimitar el alcance del sistema.

```{code} plantuml
:caption: Sintaxis alternativa del límite del sistema con package
@startuml
actor Socio
package "Sistema de biblioteca" {
  (Consultar catálogo) as Consultar
}
Socio --> Consultar
@enduml
```

## Resumen

- El actor es un rol externo; el caso de uso es un objetivo observable que el sistema ofrece.
- El límite separa responsabilidades del sistema y del entorno.
- La asociación indica interacción, mientras que la generalización comparte capacidades desde un elemento especializado hacia uno general.
- `<<include>>` incorpora comportamiento requerido desde el caso base; `<<extend>>` agrega una variante condicional y apunta al caso base.
- Las notas aclaran condiciones y puntos de extensión; los estilos y la dirección de PlantUML son recursos de presentación.

## Ejercicios

```{exercise}
:label: ex-uml-casos-uso-1

En un sistema de biblioteca, modelá los actores Socio, Bibliotecario y Servicio de correo. Incluí los casos «Solicitar préstamo», «Validar disponibilidad» y «Enviar confirmación». Indicá qué comportamiento es obligatorio y cuál ocurre solo cuando se aprueba el préstamo. Escribí una frase que justifique cada relación.
```

:::{solution} ex-uml-casos-uso-1
:class: dropdown

Una solución posible es que «Solicitar préstamo» incluya «Validar disponibilidad», porque el sistema debe verificar ejemplares antes de tramitar la solicitud. «Enviar confirmación» puede extender «Solicitar préstamo» en el punto «solicitud aprobada», porque no se envía en el camino rechazado. Socio se asocia con la solicitud; Bibliotecario puede asociarse con una revisión manual si ese servicio forma parte del alcance; Servicio de correo se asocia con el envío.

```{code} plantuml
@startuml
left to right direction
actor Socio
actor Bibliotecario
actor "Servicio de correo" as Correo
rectangle "Sistema de biblioteca" {
  usecase "Solicitar préstamo" as Solicitar
  usecase "Validar disponibilidad" as Validar
  usecase "Enviar confirmación" as Confirmar
  Solicitar ..> Validar : <<include>>
  Confirmar ..> Solicitar : <<extend>>
  note right of Solicitar
    Punto de extensión:
    solicitud aprobada
  end note
}
Socio --> Solicitar
Bibliotecario --> Solicitar
Correo --> Confirmar
@enduml
```
:::

```{exercise}
:label: ex-uml-casos-uso-2

Un equipo modela «Pagar multa» y «Validar sesión» con una relación `<<extend>>`, aunque la validación ocurre siempre antes del pago. Indicá qué está mal, corregí la relación y agregá una nota sobre el sentido de la flecha.
```

:::{solution} ex-uml-casos-uso-2
:class: dropdown

La validación no es opcional: el caso base «Pagar multa» requiere «Validar sesión», por lo que la relación correcta es `Pagar multa ..> Validar sesión : <<include>>`. La dependencia sale del caso base y llega al caso incluido. `<<extend>>` sería apropiado solo si un caso separado agregara comportamiento condicional al pago y la flecha saliera de ese caso de extensión hacia «Pagar multa».
:::

## Próximo paso

Para ver cómo un escenario realiza los objetivos de los casos de uso mediante mensajes ordenados, seguí con el [diagrama de secuencia](secuencia.md).
