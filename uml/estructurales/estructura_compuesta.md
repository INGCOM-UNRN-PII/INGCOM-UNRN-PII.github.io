---
title: Diagramas de estructura compuesta
description: Partes, puertos y conectores UML con ejemplos de PlantUML.
---

(uml-estructura-compuesta)=
# Diagramas de estructura compuesta

Una clase puede describir atributos y operaciones sin mostrar cómo colaboran los objetos que forman su interior. El diagrama de estructura compuesta UML 2.5 ofrece esa vista interna de un **clasificador estructurado**, como una clase o un componente, en una situación de ejecución.

:::{note} Hoja de ruta del capítulo
**Objetivo.** Interpretar partes, puertos y conectores y representar una estructura compuesta con PlantUML.

**Prerrequisitos.** Conocer clases, objetos, interfaces y relaciones de composición.

**Recorrido.** Se estudian los elementos UML, se modela una colaboración interna y se comparan las formas disponibles en PlantUML.
:::

## Anatomía interna de un clasificador

Una **parte** es un rol interno tipado, normalmente dibujado como un rectángulo con `nombre: Tipo` y, cuando corresponde, multiplicidad. En ejecución, una o varias instancias pueden ocupar ese rol. La parte no es necesariamente una clase nueva: `motor: Motor` identifica un rol llamado `motor` de tipo `Motor`.

Un **puerto** es un punto de interacción del clasificador con su entorno o sus partes. Puede identificar servicios provistos, requeridos o ambos, según sus interfaces. No es necesariamente un puerto TCP: es un concepto de modelado, aunque pueda representar un punto de comunicación de una implementación.

Un **conector** vincula roles o puertos para expresar cómo interactúan:

- Uno de **ensamblaje** conecta partes o sus puertos para que colaboren entre sí; suele unir una necesidad de una parte con un servicio provisto por otra.
- Uno de **delegación** conecta un puerto del contenedor con una parte o con el puerto de una parte; muestra a qué elemento interno se delega la interacción externa.

Una **colaboración** UML describe roles y sus relaciones para realizar un comportamiento conjunto. El mismo clasificador puede participar en colaboraciones diferentes. Una colaboración suele dibujarse como una elipse punteada con nombre; no es lo mismo que una sola instancia de una parte ni que un conector.

### Comparación con otras vistas

El diagrama de clases presenta tipos, atributos, operaciones y relaciones generales; el de estructura compuesta se concentra en los roles internos y sus conexiones en un contexto. El diagrama de componentes destaca componentes, interfaces y dependencias de unidades modulares; también puede mostrar una descomposición interna. La diferencia es el foco de lectura, no una prohibición absoluta de compartir elementos gráficos.

## Una estructura con puertos

El sistema de pedidos recibe solicitudes por un puerto externo y delega su atención al controlador. El controlador se conecta al repositorio, que provee acceso a datos. Las etiquetas indican el tipo de conector que se pretende representar; las líneas por sí solas no comprueban la compatibilidad de interfaces.

```{code} plantuml
@startuml
rectangle "Sistema de pedidos" as sistema {
  portin entrada
  component "controlador: Controlador" as controlador {
    portin recibir
    portout consultar
  }
  component "repositorio: Repositorio" as repo {
    portin acceso
  }
  entrada -- recibir : delegación
  consultar -- acceso : ensamblaje
}
actor Cliente
Cliente --> entrada : solicitud
@enduml
```

:::{plantuml}
:caption: Delegación desde un puerto externo y ensamblaje entre partes.
:label: fig-uml-estructura-puertos
:width: 90%

@startuml
rectangle "Sistema de pedidos" as sistema {
  portin entrada
  component "controlador: Controlador" as controlador {
    portin recibir
    portout consultar
  }
  component "repositorio: Repositorio" as repo {
    portin acceso
  }
  entrada -- recibir : delegación
  consultar -- acceso : ensamblaje
}
actor Cliente
Cliente --> entrada : solicitud
@enduml
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=VY7BbcMwDEXvmuLDdy-gQxEgG6QTMBIRMJBEg6JORabqCF0ssOs6zYngJ_keT93JfNQSjJNTuxXG9CnduRIyY-EsWfsE6uh7_BWARc2lgZsbZQpA0rpo4-aYkjY3LZTVIs6vZoP8G26gA2Wc5Cp2RDp8Xe6jOK3p411ivGgXVxONuLyaTbIO3-mUEnfdMfvXmOc_KyIyF75Rkp_vtpl287r0e4wIbp3qtdCdwyNQcjWci3BzDnvFPH8c_IiuRZL4yOHELY9ang)

La caja exterior representa el clasificador y las cajas interiores sus roles. `entrada` está en el borde del sistema; `recibir`, `consultar` y `acceso` están en los bordes de las partes. La flecha del cliente indica el sentido de la solicitud en este ejemplo. La interacción podría tener una respuesta en sentido inverso.

## Sintaxis de PlantUML

PlantUML permite aproximar esta vista con elementos anidados: `rectangle` delimita un ámbito y `component` representa una parte. También se puede anidar `class` en diagramas de clases para mostrar una agrupación estructural, pero la sintaxis disponible depende del tipo de diagrama; no toda combinación de elementos produce notación UML de estructura compuesta exacta. Conviene identificar explícitamente el significado de cada caja.

En un diagrama de componentes, `port nombre` crea un puerto sin dirección visual; `portin nombre` y `portout nombre` dibujan variantes de entrada y salida. Las llaves asignan cada puerto a su contenedor. Una línea `a -- b` conecta puertos o elementos; `a --> b : texto` agrega orientación y etiqueta. La orientación gráfica de `portin` o `portout` es una ayuda visual y no sustituye la definición de interfaces del modelo.

### Interfaces provistas y requeridas

Una interfaz **provista** describe servicios que una parte ofrece; una **requerida** describe servicios que necesita de otra. UML puede representarlas mediante una bolita para la provisión y una cavidad para el requerimiento. En PlantUML se puede declarar una interfaz con `interface` o `()` y conectar un componente que la provee con `-`, mientras que una dependencia punteada `..>` identifica el uso requerido. Este último dibujo es una aproximación legible, no una representación de cavidad.

```{code} plantuml
@startuml
component "controlador: Controlador" as controlador {
  port salida
}
component "repositorio: Repositorio" as repo {
  port entrada
}
interface "ConsultaPedidos" as consulta
controlador ..> consulta : requiere
repo - consulta : provee
salida -- entrada : ensamblaje
@enduml
```

:::{plantuml}
:caption: Una interfaz requerida por el controlador y provista por el repositorio.
:label: fig-uml-estructura-interfaces
:width: 90%

@startuml
component "controlador: Controlador" as controlador {
  port salida
}
component "repositorio: Repositorio" as repo {
  port entrada
}
interface "ConsultaPedidos" as consulta
controlador ..> consulta : requiere
repo - consulta : provee
salida -- entrada : ensamblaje
@enduml
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=TY5LDsIwDET3OYXVfXuALFClXgBxA9MYKSixg-OyQdwdEVSa5czTfOZqqLbl5FbJRZjYYFiFTSVhEPWwHGIArNBBeDmAImpQMcWA7t23KBWp0USjeLgcorV84REnNsWWj2ykN1wJhkW4bsnwTCEGqft481z_YppOfwAelB5bJCXXNsYeFZUnkfu9hXHch8EDccV8TXgnNxOHLacP)

La interfaz `ConsultaPedidos` nombra el contrato compartido. La dependencia del controlador apunta al contrato que necesita; la unión con el repositorio indica la provisión. El conector entre puertos muestra la colaboración concreta entre roles. Para expresar una colaboración UML como tal, se puede añadir una forma `usecase "Procesar pedido" as colaboracion` y aclarar que su elipse representa una colaboración: su apariencia es una aproximación, no la elipse punteada normativa.

## Resumen

- Las partes son roles internos tipados; los puertos son puntos de interacción del clasificador o de sus partes.
- La delegación conecta la frontera con el interior; el ensamblaje conecta roles colaboradores.
- PlantUML ofrece cajas, puertos e interfaces para aproximar la vista, pero no verifica la semántica ni la compatibilidad de los contratos.

## Ejercicios

```{exercise}
:label: ex-uml-estructura-conectores

Un puerto externo recibe una solicitud y la entrega a una parte `validador`; esta consulta a una parte `catalogo`. Identificá los dos tipos de conector.
```

:::{solution} ex-uml-estructura-conectores
:class: dropdown

El enlace entre el puerto externo y `validador` es de delegación. El enlace entre `validador` y `catalogo` es de ensamblaje: conecta dos roles internos que colaboran.
:::

```{exercise}
:label: ex-uml-estructura-vistas

¿Qué aporta mostrar `catalogo: Catalogo` como parte respecto de listar la clase `Catalogo` en un diagrama de clases?
```

:::{solution} ex-uml-estructura-vistas
:class: dropdown

La parte muestra el rol `catalogo` dentro de un clasificador específico y permite conectar ese rol con otros. La clase, por sí sola, describe el tipo sin mostrar necesariamente esa organización interna.
:::

## Próximo paso

Continuá con [perfiles UML](perfiles.md) para estudiar cómo adaptar el vocabulario de modelado a un dominio o tecnología.
