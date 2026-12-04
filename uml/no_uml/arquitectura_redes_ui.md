---
title: "Arquitectura, redes e interfaces con PlantUML"
description: "Bocetos de interfaz con Salt, redes con NWDiag, ArchiMate, C4, grafos DOT, Ditaa y árboles de archivos en PlantUML."
---

(uml-no-uml-arquitectura)=
# Arquitectura, redes e interfaces con PlantUML

Cuando documentás un sistema real, hay vistas que exceden los diagramas UML clásicos: un boceto rápido de una pantalla, la topología de red con sus direcciones IP, una vista de arquitectura de alto nivel (como C4 o ArchiMate), un grafo arbitrario o el árbol de directorios del repositorio. PlantUML integra notaciones específicas para todos esos casos.

En este capítulo se recorren siete herramientas no UML disponibles en PlantUML 1.2025.2: **Salt** (`@startsalt`), **NWDiag** (`@startnwdiag`), **ArchiMate**, **C4**, **Graphviz DOT** (`@startdot`), **Ditaa** (`@startditaa`) y **árboles de archivos** (`@startfiles`).

:::{tip} Objetivos de Aprendizaje

Al finalizar este capítulo, vas a poder:

1. Dibujar bocetos de interfaces gráficas (wireframes) en texto plano con `@startsalt`.
2. Documentar subredes, servidores y direcciones IP mediante `@startnwdiag`.
3. Representar vistas de arquitectura empresarial y de software usando ArchiMate y el modelo C4 incluido en la biblioteca estándar de PlantUML.
4. Generar grafos genéricos con `@startdot`, diagramas ASCII estilizados con `@startditaa` y estructuras de carpetas con `@startfiles`.
5. Distinguir cuándo conviene cada notación frente a los diagramas estructurales de UML.
:::

:::{note} Hoja de ruta del capítulo

**Prerrequisitos.** Conocer las convenciones generales de {ref}`uml-no-uml-indice` y tener nociones básicas de arquitectura en capas y redes (subred, servidor, base de datos).

**Desarrollo.** Cada notación se presenta con su propósito, su sintaxis en código fuente y el diagrama generado con una lectura guiada.
:::

## Bocetos de interfaz con Salt

### Concepto

**Salt** es un sublenguaje de PlantUML para dibujar wireframes de interfaces de usuario: formularios, botones, casillas de verificación, menús y grillas. No pretende definir el diseño visual final ni reemplazar CSS, sino acordar qué controles existen en una pantalla antes de programarla.

### Sintaxis

```{code} plantuml
@startsalt
{^"Inicio de sesión"
  Usuario:    | "ana@unrn.edu.ar"
  Contraseña: | "********"
  [X] Recordar sesión | .
  [Cancelar]  | [  Ingresar  ]
}
@endsalt
```

Los elementos principales de la sintaxis son:

- `@startsalt` y `@endsalt` delimitan el wireframe.
- Las llaves `{ ... }` definen una tabla de disposición; `{^"Título"` le agrega un marco con título.
- La barra vertical `|` separa columnas dentro de la misma fila; el punto `.` deja una celda vacía.
- `"texto"` dibuja un campo de texto editable, `[X]` una casilla marcada y `[Texto]` un botón.

### Resultado

:::{plantuml}
:caption: Wireframe de un formulario de acceso generado con Salt.
:label: fig-uml-no-uml-salt
:width: 55%

@startsalt
{^"Inicio de sesión"
  Usuario:    | "ana@unrn.edu.ar"
  Contraseña: | "********"
  [X] Recordar sesión | .
  [Cancelar]  | [  Ingresar  ]
}
@endsalt
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=NY4xCsMwEAR7vWJRmUIPcGVw5TYQCBgFDukIAnOCO7mK8yiTJ_hjQZBsO8OwozXSZrQ293r4WUoqFZlhbOX8iHfAzTbSUgcA2OFJaNxEJXDeAmk3pipNyfg8aOjK5bfOlnvElVPVTPqvYkfoaCJJvJLGHl6AWZ7KRgpE93YjS-7Hvg)

En la {numref}`fig-uml-no-uml-salt`, las dos columnas alinean automáticamente las etiquetas a la izquierda y los campos a la derecha, mientras los botones quedan en la fila inferior. Con cinco líneas de texto se comunica la estructura completa del formulario.

## Diagramas de red con NWDiag

### Concepto

**NWDiag** modela topologías de red: segmentos o subredes, direcciones IP y nodos conectados (servidores web, aplicaciones, bases de datos). A diferencia de un diagrama de despliegue UML, NWDiag prioriza el plano de red y agrupa los equipos horizontalmente sobre cada bus de red.

### Sintaxis

```{code} plantuml
@startnwdiag
nwdiag {
  network dmz {
    address = "192.168.10.0/24"
    web01 [address = "192.168.10.10"];
    web02 [address = "192.168.10.11"];
  }
  network interna {
    address = "10.0.0.0/24"
    web01 [address = "10.0.0.10"];
    web02 [address = "10.0.0.11"];
    db01  [address = "10.0.0.50"];
  }
}
@endnwdiag
```

Los elementos de la sintaxis son:

- `@startnwdiag` y `@endnwdiag` delimitan el diagrama, y el bloque `nwdiag { ... }` contiene la definición.
- Cada bloque `network nombre { ... }` declara una subred y su rango `address`.
- Repetir el mismo identificador de equipo (`web01`, `web02`) en dos redes indica que el equipo tiene interfaz en ambas, conectando la zona `dmz` con la red `interna`.

### Resultado

:::{plantuml}
:caption: Topología de red con zona DMZ, dos servidores web y una base de datos en la red interna.
:label: fig-uml-no-uml-nwdiag
:width: 80%

@startnwdiag
nwdiag {
  network dmz {
    address = "192.168.10.0/24"
    web01 [address = "192.168.10.10"];
    web02 [address = "192.168.10.11"];
  }
  network interna {
    address = "10.0.0.0/24"
    web01 [address = "10.0.0.10"];
    web02 [address = "10.0.0.11"];
    db01  [address = "10.0.0.50"];
  }
}
@endnwdiag
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=cyguSSwqyStPyUxM54JQCtVcCgp5qSXl-UXZCim5VWC-gkJiSkpRanGxgq2CkqGlkZ6hmYWeoYGegb6RiRJYvjw1ycBQIRq7MkMDpVhruDIjnMoMIcpqkVyQmVeSWpSXiMUVBnpgiM8FECV4bYcqMYQpSQEZgk2JqQHMcbVcDql5KZDQAgA)

La {numref}`fig-uml-no-uml-nwdiag` muestra dos buses horizontales. Los servidores `web01` y `web02` aparecen vinculados a ambos segmentos con sus respectivas direcciones IP, mientras que `db01` solo pertenece a la red `interna`, dejando claro que no está expuesta en la DMZ.

## Arquitectura empresarial con ArchiMate

### Concepto

**ArchiMate** es un lenguaje estándar (mantenido por The Open Group) para describir arquitectura empresarial en capas: negocio (*Business*), aplicación (*Application*) y tecnología (*Technology*). En PlantUML se escribe dentro de `@startuml` usando la palabra clave `archimate` y colores/estereotipos por capa.

### Sintaxis

```{code} plantuml
@startuml
archimate #Business "Gestionar préstamos" as proc <<business-process>>
archimate #Application "Servicio Biblioteca" as app <<application-component>>
archimate #Technology "Servidor PostgreSQL" as db <<technology-node>>

proc --> app : usa
app --> db : persiste en
@enduml
```

Los elementos de la sintaxis son:

- Vive dentro de `@startuml` y `@enduml`.
- `archimate #Capa "Etiqueta" as alias <<tipo>>` dibuja el elemento con el color convencional de la capa (`#Business` amarillo, `#Application` celeste, `#Technology` verde) y el ícono del estereotipo ArchiMate.
- Las flechas conectan elementos entre capas para mostrar cómo el negocio se apoya en aplicaciones y estas en infraestructura.

### Resultado

:::{plantuml}
:caption: Relación entre proceso de negocio, componente de aplicación y nodo tecnológico en ArchiMate.
:label: fig-uml-no-uml-archimate
:width: 55%

@startuml
archimate #Business "Gestionar préstamos" as proc <<business-process>>
archimate #Application "Servicio Biblioteca" as app <<application-component>>
archimate #Technology "Servidor PostgreSQL" as db <<technology-node>>

proc --> app : usa
app --> db : persiste en
@enduml
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=Vc5BagMxDAXQvU8hpmtfIBiTZtNNFy3pBTS2SAy2ZSRNIUfKOXKxMENok52--Dxpr4ZiS6sOJZ1LQyN4OyxaOqnC9EFqhTsKDLld1bCxToAKQzhBCPOj6ddMqjE-O-9j1JJwFWA6kvyWVBgOZa6FjRJuEo4BIeB_1Sdugzt1e9V-KJ07Vz5dHlhmgS9WOwkdvz83LM8Qgv0VfedMMTq3vet93K7tYFF067Ru8gw7GCRa1Aiouz31vLR6Bw)

En la {numref}`fig-uml-no-uml-archimate`, los tres colores separan visualmente las capas de negocio, aplicación y tecnología. Esta vista sirve para explicar cómo se vincula un proceso organizacional con el software y el servidor que lo sostienen.

## Modelo C4 (Contexto de sistema)

### Concepto

El **modelo C4** (Context, Containers, Components, Code), propuesto por Simon Brown, organiza la documentación de arquitectura de software en cuatro niveles de zoom. El primer nivel —**Contexto**— muestra a los usuarios y los sistemas externos que interactúan con el sistema en estudio, sin entrar todavía en detalles internos.

PlantUML incluye la biblioteca estándar de C4 de forma local mediante `!include <C4/C4_Context>`, por lo que no depende de descargas externas al compilar.

### Sintaxis

```{code} plantuml
@startuml
!include <C4/C4_Context>

Person(est, "Estudiante", "Consulta el catálogo y reserva ejemplares.")
System(bib, "Sistema de Biblioteca", "Gestiona catálogo, préstamos y devoluciones.")
System_Ext(correo, "Servicio de Correo", "Envía avisos de vencimiento.")

Rel(est, bib, "Consulta y reserva", "HTTPS")
Rel(bib, correo, "Envía notificaciones", "SMTP")
@enduml
```

Los elementos de la sintaxis son:

- `!include <C4/C4_Context>` carga las macros del nivel de contexto desde la biblioteca estándar de PlantUML (los corchetes angulares `<...>` indican librería incluida en el propio `.jar`).
- `Person(id, "Nombre", "Descripción")` representa un usuario o rol humano.
- `System(...)` representa el sistema bajo diseño y `System_Ext(...)` un sistema externo.
- `Rel(origen, destino, "Acción", "Tecnología")` dibuja una relación etiquetada.

### Resultado

:::{plantuml}
:caption: Diagrama de contexto C4 para un sistema de biblioteca con un actor y un servicio externo.
:label: fig-uml-no-uml-c4
:width: 75%

@startuml
!include <C4/C4_Context>

Person(est, "Estudiante", "Consulta el catálogo y reserva ejemplares.")
System(bib, "Sistema de Biblioteca", "Gestiona catálogo, préstamos y devoluciones.")
System_Ext(correo, "Servicio de Correo", "Envía avisos de vencimiento.")

Rel(est, bib, "Consulta y reserva", "HTTPS")
Rel(bib, correo, "Envía notificaciones", "SMTP")
@enduml
:::

*Este diagrama usa `!include <...>` (biblioteca estándar C4), disponible en PlantUML local.*

La {numref}`fig-uml-no-uml-c4` diferencia con colores el actor (`Estudiante`), el sistema propio (`Sistema de Biblioteca`) y el sistema externo (`Servicio de Correo`), indicando además los protocolos (`HTTPS`, `SMTP`). Es un punto de entrada claro antes de bajar a contenedores o diagramas de clases.

## Grafos con Graphviz DOT

### Concepto

Cuando necesitás dibujar un grafo genérico (autómatas, grafos dirigidos o no dirigidos, árboles de dependencias arbitrarios) sin la semántica ni las restricciones de UML, podés escribir directamente en lenguaje **DOT** de Graphviz dentro de `@startdot`.

### Sintaxis

```{code} plantuml
@startdot
digraph Dependencias {
  rankdir=LR;
  node [shape=box, style=rounded];
  app -> servicio;
  servicio -> repositorio;
  servicio -> validador;
  repositorio -> base_datos;
}
@enddot
```

Los elementos de la sintaxis son:

- `@startdot` y `@enddot` pasan el contenido directo al motor `dot` de Graphviz.
- `digraph Nombre { ... }` define un grafo dirigido (`graph` define uno no dirigido con `--`).
- `rankdir=LR;` orienta el grafo de izquierda a derecha; `node [...]` fija atributos visuales por defecto para los nodos.

### Resultado

:::{plantuml}
:caption: Grafo dirigido de dependencias entre módulos escrito en DOT.
:label: fig-uml-no-uml-dot
:width: 75%

@startdot
digraph Dependencias {
  rankdir=LR;
  node [shape=box, style=rounded];
  app -> servicio;
  servicio -> repositorio;
  servicio -> validador;
  repositorio -> base_datos;
}
@enddot
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=ZYpBCsJADADv-4o8QF9QKj149ORVRNIm2GBJliQWRfy77EEQvA0zM0SiJ1kWkqtjnWHPlZVYJ8GAVwFw1BuJ94djVwDUiOEUM1buR3tsIPK5cO92V2I6twVrhe0Ogn2VSaypLzfvXC0kzf_TiosQknkLP19rIwZfCNOiK-8ysBJZfgA)

La {numref}`fig-uml-no-uml-dot` muestra un grafo limpio dispuesto de izquierda a derecha. Usar DOT directamente da control preciso sobre formas, orientaciones y pesos de aristas cuando el problema es puramente de teoría de grafos o dependencias.

## Diagramas ASCII con Ditaa

### Concepto

**Ditaa** (*DIagrams Through Ascii Art*) convierte dibujos hechos con caracteres ASCII (`+`, `-`, `|`, `>`, `v`) en gráficos vectoriales limpios. Es útil para esquemas de bloques rápidos (por ejemplo, tuberías de datos o cajas conectadas) cuando querés que el propio texto fuente ya sea visualmente legible en la terminal.

### Sintaxis

```{code} plantuml
@startditaa
+----------+     +------------+     +---------+
| Archivo  | --> | Compilador | --> | Bytecode|
|  .java   |     |   javac    |     |  .class |
+----------+     +------------+     +---------+
@endditaa
```

Los elementos de la sintaxis son:

- `@startditaa` y `@endditaa` delimitan el dibujo ASCII.
- Las cajas se arman con `+`, `-` y `|`.
- Las flechas se dibujan con `-->`, `<--`, `v` o `^`.

### Resultado

:::{plantuml}
:caption: Flujo de compilación de Java dibujado a partir de arte ASCII con Ditaa.
:label: fig-uml-no-uml-ditaa
:width: 75%

@startditaa
+----------+     +------------+     +---------+
| Archivo  | --> | Compilador | --> | Bytecode|
|  .java   |     |   javac    |     |  .class |
+----------+     +------------+     +---------+
@endditaa
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=lc9NCoAgEAXgvad4e9EjRD8nGVTIqAwVIZjDhxEStOot3uJjFvP6lClm6zORkKpFouYFX5KCMUQz-xIAhlIdGFPYDr-SDbHReGZngnUsGNALFUK9x9MVDN6kzUopgX__07vd3ksu)

Un detalle importante: en la {numref}`fig-uml-no-uml-ditaa` las tres cajas y las flechas se generaron a partir de caracteres simples, sin necesidad de declarar nodos ni enlaces por nombre.

## Árboles de archivos

### Concepto

Para documentar la organización de carpetas de un proyecto Java o Gradle, PlantUML ofrece `@startfiles`, que transforma una lista de rutas en un árbol visual de directorios y archivos.

### Sintaxis

```{code} plantuml
@startfiles
/proyecto/build.gradle
/proyecto/src/main/java/ar/unrn/Main.java
/proyecto/src/main/java/ar/unrn/Libro.java
/proyecto/src/test/java/ar/unrn/LibroTest.java
@endfiles
```

Los elementos de la sintaxis son:

- `@startfiles` y `@endfiles` delimitan la lista de rutas.
- Cada línea indica una ruta separada por `/`; PlantUML agrupa automáticamente los prefijos comunes en carpetas.

### Resultado

:::{plantuml}
:caption: Estructura de carpetas típica de un proyecto Java con Gradle generada con `@startfiles`.
:label: fig-uml-no-uml-files
:width: 60%

@startfiles
/proyecto/build.gradle
/proyecto/src/main/java/ar/unrn/Main.java
/proyecto/src/main/java/ar/unrn/Libro.java
/proyecto/src/test/java/ar/unrn/LibroTest.java
@endfiles
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=hc4xCoAwDEDR3cOYK_QAunmBtI0SqakkUfD2oi4OguvnDT-Yo_rIhayBVetBySvEjUtuJ8Vc6JVNEyzIAjPuCKiwiQr0yNJe5Vd2HLV-USfzDzqQ-cMDSb4nTw)

La {numref}`fig-uml-no-uml-files` agrupa `src/main` y `src/test` bajo la raíz `proyecto` sin repetir carpetas manualmente. Si se agrega una clase nueva, basta con sumar una línea de ruta.

## Resumen

- PlantUML ofrece notaciones no UML especializadas para interfaces (`@startsalt`), redes (`@startnwdiag`), arquitectura empresarial (ArchiMate), arquitectura de software (C4), grafos (`@startdot`), esquemas ASCII (`@startditaa`) y árboles de archivos (`@startfiles`).
- ArchiMate y C4 se escriben dentro de `@startuml`; los demás exigen su propio par `@start*` / `@end*`.
- El modelo C4 puede usarse sin conexión externa incluyendo `<C4/C4_Context>` desde la biblioteca estándar incluida en PlantUML.
- Error a evitar: usar Salt para diseñar estilos visuales finales, o forzar un diagrama de clases UML cuando solo necesitás mostrar un árbol de carpetas o una topología de subredes.

## Ejercicios

```{exercise}
:label: ex-uml-no-uml-arq-salt

Diseñá con `@startsalt` un formulario simple para registrar un libro con los campos `Título`, `Autor`, una casilla `Disponible` marcada y dos botones (`Limpiar` y `Guardar`).
```

:::{solution} ex-uml-no-uml-arq-salt
:class: dropdown

```{code} plantuml
@startsalt
{^"Nuevo libro"
  Título: | "El Aleph"
  Autor:  | "Jorge Luis Borges"
  [X] Disponible | .
  [Limpiar] | [Guardar]
}
@endsalt
```

El marco `{^"Nuevo libro"` agrupa las filas, `|` alinea etiquetas y controles en dos columnas y `.` deja vacía la segunda celda de la casilla.
:::

```{exercise}
:label: ex-uml-no-uml-arq-c4

Escribí un diagrama de contexto C4 (`!include <C4/C4_Context>`) para un sistema de inscripciones universitarias donde un `Estudiante` se inscribe a materias en el `Sistema de Inscripciones` y este consulta al sistema externo `SIU Guaraní` mediante `REST/JSON`.
```

:::{solution} ex-uml-no-uml-arq-c4
:class: dropdown

```{code} plantuml
@startuml
!include <C4/C4_Context>

Person(est, "Estudiante", "Se inscribe a materias y consulta horarios.")
System(ins, "Sistema de Inscripciones", "Gestiona comisiones y cupos.")
System_Ext(siu, "SIU Guaraní", "Registro académico institucional.")

Rel(est, ins, "Inscribe y consulta", "HTTPS")
Rel(ins, siu, "Sincroniza actas", "REST/JSON")
@enduml
```

La vista de contexto separa el actor humano (`Person`), el sistema propio (`System`) y el sistema externo (`System_Ext`).
:::

## Próximo paso

Con este capítulo cerrás la familia de diagramas no UML. Podés volver al [índice general de UML y PlantUML](../indice.md) para elegir otra familia o repasar la tabla de decisión rápida según el problema que tengas que modelar.
