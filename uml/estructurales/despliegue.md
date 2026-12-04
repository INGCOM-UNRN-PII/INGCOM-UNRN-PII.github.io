---
title: Diagramas de despliegue
description: Arquitectura de ejecución y sintaxis PlantUML para diagramas de despliegue UML.
---

(uml-despliegue)=
# Diagramas de despliegue

Un programa no se ejecuta en abstracto: necesita máquinas, entornos de ejecución, archivos y conexiones. El diagrama de despliegue UML 2.5 muestra dónde se ubican los artefactos de software y cómo se comunican los nodos que los alojan.

:::{note} Hoja de ruta del capítulo
**Objetivo.** Interpretar una arquitectura física y de ejecución y expresarla con PlantUML.

**Prerrequisitos.** Conocer los conceptos de aplicación Java, archivo JAR, red y base de datos.

**Recorrido.** Primero se distinguen nodos, artefactos y vías de comunicación; luego se construye un ejemplo y se presenta un catálogo de sintaxis.
:::

## Nodos, artefactos y comunicación

Un **nodo** es un recurso computacional que ejecuta o aloja artefactos. UML distingue, entre otros, un dispositivo `<<device>>`, como una máquina física o virtual, y un entorno de ejecución `<<executionEnvironment>>`, como una JVM o un servidor de aplicaciones. Un entorno puede estar contenido en otro nodo: la JVM corre en una máquina, no al revés.

Un **artefacto** es una unidad física de información producida o utilizada por el software: un JAR, un WAR, una imagen de contenedor o un ejecutable. El despliegue relaciona el artefacto con el nodo que lo aloja. Dibujarlo dentro del nodo es una forma compacta de mostrar esa ubicación; también se puede explicitar con una dependencia `<<deploy>>` dirigida al nodo. Una imagen Docker es un artefacto; el contenedor que se ejecuta a partir de ella es un entorno de ejecución, no la imagen misma.

Una **vía de comunicación** une nodos capaces de intercambiar información. Una etiqueta como HTTPS, JDBC o TCP indica el protocolo o mecanismo previsto: HTTPS transporta solicitudes web sobre TLS, JDBC es la API Java de acceso a bases de datos y TCP es un protocolo de transporte. La etiqueta JDBC no especifica por sí sola el protocolo de red que usa el controlador. Una flecha puede indicar el sentido de una conexión iniciada, sin afirmar que los datos circulen en un solo sentido.

## Una aplicación Java en ejecución

El ejemplo separa una máquina cliente, un servidor y una base de datos. El cliente inicia solicitudes HTTPS al servidor; la aplicación en la JVM accede a la base mediante JDBC. El JAR es el archivo desplegado y las cajas anidadas explicitan dónde se ejecuta.

```{code} plantuml
@startuml
node "Cliente" as cliente <<device>>
node "Servidor" as servidor <<device>> #E8F0FE {
  node "JVM" as jvm <<executionEnvironment>> {
    artifact "ventas.jar" as jar
  }
}
node "Servidor de datos" as datos <<device>> {
  node "Motor SQL" as motor <<executionEnvironment>>
}
cliente -right-> servidor : HTTPS
servidor -right-> datos : JDBC / TCP
@enduml
```

:::{plantuml}
:caption: Despliegue de una aplicación Java y sus conexiones.
:label: fig-uml-despliegue-java
:width: 90%

@startuml
node "Cliente" as cliente <<device>>
node "Servidor" as servidor <<device>> #E8F0FE {
  node "JVM" as jvm <<executionEnvironment>> {
    artifact "ventas.jar" as jar
  }
}
node "Servidor de datos" as datos <<device>> {
  node "Motor SQL" as motor <<executionEnvironment>>
}
cliente -right-> servidor : HTTPS
servidor -right-> datos : JDBC / TCP
@enduml
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=dY_BasMwEETv-orBOaftMQQjQh2HEhpIseldWNtGxpJAWotC8b8X5DQJgdxmlrfMzCayCjzaQTivCUU1GHJMBVREN2uUpaZkOpLyDDUUktE-ZCqezQ2GRb3avexq_Apgftl_HjLdJ4uypB_qRjbe1S6Z4J0lx1JmHFCBzZfqGEUixyo-9WpO6lUQwCSmuxrQBK3Yx0xldVvmWuLg2Qc0H-8ZtNk9KiMm8b9_Gcz3iZfyOnWNt7Y9NuJyuCBz-hr77WuFZ7TVUWzI6dEOfw)

El alias después de `as` permite conectar elementos sin repetir su nombre visible. Las llaves anidan elementos; `#E8F0FE` cambia el color del servidor, no su significado UML. En una instalación con contenedores se podría anidar un entorno `<<executionEnvironment>>` llamado «Contenedor» dentro del servidor y ubicar allí la aplicación, indicando por separado la imagen utilizada.

## Sintaxis de PlantUML para despliegue

El diagrama se encierra entre `@startuml` y `@enduml`. Una declaración habitual es `node "Nombre visible" as alias <<device>> #color { ... }`: el alias, el estereotipo, el color y el contenido son opcionales. Los estereotipos se escriben entre `<<` y `>>`; describen el rol modelado, mientras que la palabra inicial selecciona una forma de PlantUML.

PlantUML permite combinar formas en un mismo dibujo. No todas son elementos específicos de despliegue UML: usalas como recursos gráficos y aclarales el significado. En la tabla, cada palabra puede preceder a un nombre entre comillas y a un alias, por ejemplo `database "Datos" as db`.

| Palabra | Uso visual habitual |
| :--- | :--- |
| `node` | Nodo que aloja recursos o artefactos. |
| `artifact` | Archivo o unidad desplegable, como JAR o WAR. |
| `cloud` | Nube o red externa cuyo interior no se detalla. |
| `database` | Base de datos o almacenamiento relacional representado con un cilindro. |
| `file`, `folder` | Archivo y carpeta para mostrar recursos. |
| `frame`, `rectangle` | Marcos rectangulares para agrupar o delimitar un ámbito. |
| `hexagon`, `card` | Formas alternativas para destacar elementos o grupos. |
| `queue`, `stack`, `storage` | Cola, pila y almacenamiento; la forma no define por sí sola su implementación. |
| `agent`, `person` | Actor o agente externo al sistema. |
| `boundary`, `control`, `entity` | Elementos de frontera, control y entidad; útiles como apoyo, no como nodos físicos automáticamente. |
| `collections`, `process` | Colección de elementos y proceso representados con sus formas respectivas. |
| `label` | Texto independiente para rotular una zona o aclarar el dibujo. |

Para vincular alias, `a -- b` dibuja una línea y `a --> b : texto` agrega flecha y etiqueta. `-left->`, `-right->`, `-up->` y `-down->` sugieren la orientación del trazado; no cambian el protocolo. Se puede usar un nombre de color como `#LightBlue` o un RGB hexadecimal después de la declaración. La dirección del trazado es una sugerencia al motor de diagramación, no una propiedad de la red.

El siguiente catálogo muestra las formas en contexto. Las conexiones representan relaciones de ejemplo, no una definición adicional de UML: la cola recibe mensajes de un proceso y el almacenamiento conserva archivos.

```{code} plantuml
@startuml
cloud "Internet" as nube
node "Servidor" as host <<device>> #LightBlue {
  artifact "app.war" as war
  file "config.yml" as cfg
  folder "Informes" as dir
  frame "Zona" as zona
  hexagon "Servicio" as servicio
  rectangle "Módulo" as modulo
  process "Trabajador" as trabajador
}
database "Datos" as db
queue "Mensajes" as cola
stack "Pila" as pila
storage "Archivos" as almacen
agent "Agente" as agente
boundary "Frontera" as frontera
card "Ficha" as ficha
collections "Lote" as lote
control "Control" as control
entity "Entidad" as entidad
person "Operador" as operador
label "Recursos auxiliares" as texto
nube --> host : HTTPS
trabajador --> cola : TCP
host --> db : JDBC
almacen -- cfg
@enduml
```

:::{plantuml}
:caption: Formas disponibles para complementar un diagrama de despliegue.
:label: fig-uml-despliegue-formas
:width: 100%

@startuml
cloud "Internet" as nube
node "Servidor" as host <<device>> #LightBlue {
  artifact "app.war" as war
  file "config.yml" as cfg
  folder "Informes" as dir
  frame "Zona" as zona
  hexagon "Servicio" as servicio
  rectangle "Módulo" as modulo
  process "Trabajador" as trabajador
}
database "Datos" as db
queue "Mensajes" as cola
stack "Pila" as pila
storage "Archivos" as almacen
agent "Agente" as agente
boundary "Frontera" as frontera
card "Ficha" as ficha
collections "Lote" as lote
control "Control" as control
entity "Entidad" as entidad
person "Operador" as operador
label "Recursos auxiliares" as texto
nube --> host : HTTPS
trabajador --> cola : TCP
host --> db : JDBC
almacen -- cfg
@enduml
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=RVJBbhsxDLzzFYR6dh5gBEYSp0FbpKjR-NQbV-LuKtWKW0rr2C36qj6hHyukVZOThhySGo14kzJpXqYANsji0HyMmTVyNkgJ49IxRHGM5on15J1ozY-SMl5fOz55y7sdvnv0w5jvwsL4CxBJs-_JZjQ0z1cvtDa9kAJi7wOjsRJ7P1xdplAp2w-FkuBYi4RedOJUKedrl9LEaL5JpJr9KZEAceQzDRKbOuulkqkFgKhsM8WhXPn57x-3hLVikgIBcVaxnBKao1JHz_T_gfk1hN_gKFNHidHcU5Ymq4MfCy9lLsdEz02tlUCQMtnvaA4-rGJnX5OiNDCaW7WjP7UxFCayHIEGjhnNbTl4ZSqETpboSC9oHlTK16wj-xaAJXVoHrwdG1EQWAmBbfYSE5pHaSODZAYrMasENPsVNNkVA8fs8wXN-5i9I1c5XjHMrKlY_WVmffVJWgCBOg5ovrJdNElCWs4-eNLmS-ZzFijrhJvNbt2fLX44Hg9P8OZ15YqFuMXj_gC1rORch1v8dH-3h2YYbjZ1aW44umUK_wA)

## Resumen

- Los nodos representan recursos de ejecución; los artefactos representan unidades físicas de información desplegadas en ellos.
- Las conexiones muestran comunicación y pueden identificar protocolos; la anidación expresa alojamiento.
- Las formas y colores de PlantUML ayudan a leer el dibujo, pero no sustituyen las relaciones UML.

## Ejercicios

```{exercise}
:label: ex-uml-despliegue-contenedor

Modelá una máquina que ejecuta un contenedor con `catalogo.jar` y se conecta a una base de datos por JDBC. Identificá el artefacto y los entornos.
```

:::{solution} ex-uml-despliegue-contenedor
:class: dropdown

La máquina es un `<<device>>`; el contenedor y la JVM son entornos de ejecución anidados. `catalogo.jar` es el artefacto dentro de la JVM. Una vía etiquetada JDBC conecta la máquina con el nodo de datos; el protocolo concreto del controlador puede aclararse aparte.
:::

```{exercise}
:label: ex-uml-despliegue-flecha

¿Por qué una flecha hacia el servidor rotulada HTTPS no implica que la respuesta viaje fuera de esa conexión?
```

:::{solution} ex-uml-despliegue-flecha
:class: dropdown

La flecha puede indicar quién inicia la comunicación. La solicitud y la respuesta intercambian datos en ambos sentidos sobre la conexión; la orientación del dibujo no representa necesariamente un canal unidireccional.
:::

## Próximo paso

Continuá con [diagramas de paquetes](paquetes.md) para pasar de la ubicación física a la organización lógica del modelo y del código.
