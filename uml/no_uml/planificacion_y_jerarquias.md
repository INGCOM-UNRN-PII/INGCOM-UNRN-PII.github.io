---
title: "Planificación y jerarquías con PlantUML"
description: "Diagramas de Gantt, mapas mentales, WBS, tableros de tareas y cronologías en PlantUML."
---

(uml-no-uml-planificacion)=
# Planificación y jerarquías con PlantUML

Además de modelar software y datos, muchas veces necesitás organizar trabajo, desglosar entregas o ordenar temas en un esquema visual. PlantUML ofrece cinco notaciones no UML orientadas a la planificación y las estructuras jerárquicas: **Gantt** (`@startgantt`), **mapas mentales** (`@startmindmap`), **estructuras de desglose de trabajo o WBS** (`@startwbs`), **tableros** (`@startboard`) y **cronologías** (`@startchronology`).

Todas comparten el enfoque de diagramas como código: podés mantener el cronograma o el mapa del proyecto dentro del mismo repositorio que el código fuente y actualizarlo en cada entrega sin depender de editores gráficos externos.

:::{tip} Objetivos de Aprendizaje

Al finalizar este capítulo, vas a poder:

1. Planificar tareas, dependencias e hitos en un diagrama de Gantt con `@startgantt`.
2. Organizar conceptos y ramas temáticas mediante mapas mentales con `@startmindmap`.
3. Descomponer entregables de un proyecto en un diagrama WBS con `@startwbs`.
4. Representar columnas de estado de trabajo con `@startboard` y secuencias de hitos fechados con `@startchronology`.
5. Elegir entre una vista jerárquica y una vista temporal según lo que necesites comunicar.
:::

:::{note} Hoja de ruta del capítulo

**Prerrequisitos.** Conocer las convenciones generales de {ref}`uml-no-uml-indice` sobre delimitadores explícitos `@start*` / `@end*`.

**Desarrollo.** Cada notación se presenta en tres pasos: concepto, sintaxis en código y figura renderizada con una lectura guiada de sus elementos.
:::

## Diagramas de Gantt

### Concepto

Un **diagrama de Gantt** muestra tareas a lo largo de una escala de tiempo. Cada barra indica cuánto dura una tarea y cuándo empieza; las flechas expresan dependencias entre tareas y los rombos marcan **hitos** (eventos de duración cero, como una fecha de entrega).

Conviene usarlo para planificar iteraciones de un trabajo práctico o coordinar tareas que no pueden empezar hasta que otras terminen.

### Sintaxis

```{code} plantuml
@startgantt
Project starts 2026-04-06
saturday are closed
sunday are closed

[Análisis del dominio] lasts 4 days
[Diseño de clases] lasts 3 days
[Diseño de clases] starts at [Análisis del dominio]'s end
[Implementación y tests] lasts 6 days
[Implementación y tests] starts at [Diseño de clases]'s end
[Entrega parcial] happens at [Implementación y tests]'s end
@endgantt
```

Los elementos principales de la sintaxis son:

- `@startgantt` y `@endgantt` delimitan el diagrama.
- `Project starts YYYY-MM-DD` fija la fecha de inicio de la escala temporal.
- `saturday are closed` y `sunday are closed` marcan días no laborables, de modo que las duraciones se calculan sobre días hábiles.
- `[Nombre] lasts N days` define una tarea con su duración.
- `[Tarea B] starts at [Tarea A]'s end` crea una dependencia de finalización a inicio.
- `[Hito] happens at [Tarea]'s end` declara un hito sin duración.

### Resultado

:::{plantuml}
:caption: Planificación de un trabajo práctico con tareas encadenadas, días no laborables y un hito de entrega.
:label: fig-uml-no-uml-gantt
:width: 90%

@startgantt
Project starts 2026-04-06
saturday are closed
sunday are closed

[Análisis del dominio] lasts 4 days
[Diseño de clases] lasts 3 days
[Diseño de clases] starts at [Análisis del dominio]'s end
[Implementación y tests] lasts 6 days
[Implementación y tests] starts at [Diseño de clases]'s end
[Entrega parcial] happens at [Implementación y tests]'s end
@endgantt
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=dZAxDoJAEEX7PcV0ViRECTUmWtjZE4oJO8E1yyzZGQqO4xGMR-BiRgRjNLQ_78_7mUIUozbIquYcw5VqhSkS2KbbPEmzJM2NoPbR4gAYCWofhKyRnn8SU-55vHknTsCSBxtaxy5U4FFUIAOLg5jy4ITGewD7KqKQLMBuHZgnocKKYyNAbE15ajtPLbFi7cYHwwBKoh9FPitWsS_R_4xFcmSN1CB0GGuHvoILdh3xu7Z2ei4XxHZ69xM)

En la {numref}`fig-uml-no-uml-gantt`, las columnas grises corresponden a sábados y domingos cerrados: la tarea `Diseño de clases` arranca el viernes y se reanuda el lunes siguiente. Las flechas muestran qué tarea bloquea a la siguiente y el rombo final destaca el hito de entrega.

## Mapas mentales

### Concepto

Un **mapa mental** organiza ideas alrededor de un concepto central. A diferencia de un diagrama de clases, no representa relaciones formales de herencia ni multiplicidades: sirve para explorar un dominio, resumir una unidad o clasificar temas antes de bajar a código.

### Sintaxis

```{code} plantuml
@startmindmap
* Programación II
** Fundamentos en Java
*** Tipos y métodos
*** Arreglos y excepciones
** Orientación a objetos
*** Encapsulamiento
*** Herencia y polimorfismo
left side
** Calidad y diseño
*** Pruebas con JUnit
*** Principios SOLID
*** Patrones de diseño
@endmindmap
```

Los elementos de la sintaxis son:

- `@startmindmap` y `@endmindmap` delimitan el mapa.
- La cantidad de asteriscos (`*`, `**`, `***`) indica la profundidad del nodo en la jerarquía.
- La directiva `left side` mueve las ramas declaradas a continuación hacia el lado izquierdo de la raíz, equilibrando el ancho del dibujo.

### Resultado

:::{plantuml}
:caption: Mapa mental de ejes temáticos de la materia balanceado a ambos lados de la raíz.
:label: fig-uml-no-uml-mindmap
:width: 85%

@startmindmap
* Programación II
** Fundamentos en Java
*** Tipos y métodos
*** Arreglos y excepciones
** Orientación a objetos
*** Encapsulamiento
*** Herencia y polimorfismo
left side
** Calidad y diseño
*** Pruebas con JUnit
*** Principios SOLID
*** Patrones de diseño
@endmindmap
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=PZBBasNADEX3PoXWc4qENqUOhQTaHECZUYLKjDRI4xAfqcvSI_hixY7J9n39x0cbb2itsKSCtQtwNL0aFow8_Qn0fRcCvA2SsJA0dSCBPd6wCyHAF1d1GKFMP02T-gK3ZnTNC6d7pBpZheYIDsYkbTUj6Pmb2lraScTqQ8Yyn-jC3slIIiOMUDVzUbuwF-0yXRo4J5qdL5g5YYIREjtNv4_q0QY6o0NUgf1JuK2UJXJldfg8fPSvD4jN5oGQ6KnYkKT1I_8)

La {numref}`fig-uml-no-uml-mindmap` coloca `Programación II` en el centro y distribuye dos ramas hacia la derecha y una hacia la izquierda gracias a `left side`. El nivel visual coincide directamente con la cantidad de asteriscos en el texto.

## Estructura de desglose de trabajo (WBS)

### Concepto

Un diagrama **WBS** (*Work Breakdown Structure*) descompone un proyecto o entregable en partes más chicas de arriba hacia abajo. Mientras el mapa mental es más libre y asociativo, el WBS se usa para enumerar paquetes de trabajo concretos y verificar que no falte ninguna pieza del alcance.

### Sintaxis

```{code} plantuml
@startwbs
* Sistema de Biblioteca
** Modelo de dominio
*** Libro y Ejemplar
*** Socio y Préstamo
** Persistencia
*** Repositorio en memoria
*** Carga desde archivo
** Verificación
*** Pruebas unitarias
*** Casos de borde
@endwbs
```

Los elementos de la sintaxis son:

- `@startwbs` y `@endwbs` delimitan el diagrama.
- Al igual que en los mapas mentales, la jerarquía se escribe con asteriscos (`*`, `**`, `***`).
- PlantUML dispone automáticamente los nodos en formato organigrama vertical (raíz arriba, subcomponentes abajo).

### Resultado

:::{plantuml}
:caption: Desglose jerárquico de entregables para un sistema de biblioteca en formato WBS.
:label: fig-uml-no-uml-wbs
:width: 85%

@startwbs
* Sistema de Biblioteca
** Modelo de dominio
*** Libro y Ejemplar
*** Socio y Préstamo
** Persistencia
*** Repositorio en memoria
*** Carga desde archivo
** Verificación
*** Pruebas unitarias
*** Casos de borde
@endwbs
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=LY5BDsIwDATvfYXPeUUF4gZSRSXuTmLAqIkrO6XiSZx5Qj-GEvU6O7va3gpqWb11Dka2QgkhEhzYTyyFAnbOwUUiTVJ5lMSZpXPOwZm9Cnzg9KI0T6gNjhK4wkG3rxVMVYWB1Op2DozNutIsxkWUBShDoiS6R0fUR71gkQA1PPndJm6kfOeAgbdfbuKgC3k0WDIXVEbb6yZWn3rRSF1POa7e_g)

En la {numref}`fig-uml-no-uml-wbs`, el proyecto completo se parte en tres bloques principales (`Modelo de dominio`, `Persistencia` y `Verificación`), y cada bloque se descompone en tareas concretas. Esta vista no dice *cuándo* se hace cada tarea (eso corresponde al Gantt), sino *qué* compone el alcance.

## Tableros de trabajo

### Concepto

Un **tablero** (*board*, similar a un tablero Kanban simple) agrupa tarjetas en columnas de estado. Sirve para mostrar una foto rápida de qué está pendiente, qué está en curso y qué ya terminó, sin necesitar una escala de calendario.

### Sintaxis

```{code} plantuml
@startboard
Pendiente
+ Exportar reporte CSV
+ Documentar README
En progreso
+ Implementar préstamo
++ Validar stock disponible
++ Escribir tests de JUnit
Hecho
+ Configurar Gradle
+ Modelar clases base
@endboard
```

Los elementos de la sintaxis son:

- `@startboard` y `@endboard` delimitan el tablero.
- Las líneas sin prefijo (`Pendiente`, `En progreso`, `Hecho`) crean las columnas.
- Las líneas con `+` agregan tarjetas dentro de la columna actual; `++` añade subtareas o elementos anidados dentro de esa tarjeta.

### Resultado

:::{plantuml}
:caption: Tablero de estado de tareas con columnas y subtareas anidadas.
:label: fig-uml-no-uml-board
:width: 80%

@startboard
Pendiente
+ Exportar reporte CSV
+ Documentar README
En progreso
+ Implementar préstamo
++ Validar stock disponible
++ Escribir tests de JUnit
Hecho
+ Configurar Gradle
+ Modelar clases base
@endboard
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=LY9LCgIxEET3OUXvcwlFgx8YEEX3PUk7BjPp0N0DXslzeDGJuCt49QpqpYZiI6Mkd6KaMlUj5yG8GouhgFAPBJvLzXnYclxmqh2cw3o7BBcqNOFJSNl5OMyt0L_Q5PNWw5md93DDkhMKqHF8QsrauOaxUGdBo-QxCxipKSSC47Vmc3uKjz664XrP0yIosBNMXYKBExUUiAWVFEZUciuq6ffkCw)

La {numref}`fig-uml-no-uml-board` separa el trabajo en tres columnas. Dentro de `En progreso`, la tarjeta `Implementar préstamo` muestra sus dos subtareas sangradas, lo que permite ver el avance concreto sin perder la vista general.

## Cronologías

### Concepto

Una **cronología** (`@startchronology`) ubica eventos puntuales sobre una línea de tiempo continua. A diferencia de un Gantt, el foco no está en las duraciones ni en las dependencias entre tareas, sino en la secuencia temporal de hitos o eventos históricos.

### Sintaxis

```{code} plantuml
@startchronology
[Inicio de cursada] happens on 2026-03-16 09:00:00
[Primer parcial] happens on 2026-04-27 14:00:00
[Entrega TPI] happens on 2026-06-08 18:00:00
[Coloquio final] happens on 2026-06-22 10:00:00
@endchronology
```

Los elementos de la sintaxis son:

- `@startchronology` y `@endchronology` delimitan el diagrama.
- Cada evento usa la forma `[Etiqueta] happens on YYYY-MM-DD HH:MM:SS`. En PlantUML 1.2025.2 es obligatorio incluir tanto la fecha como la hora (`HH:MM:SS`); omitir la hora produce un error de sintaxis.

### Resultado

:::{plantuml}
:caption: Línea de tiempo con los hitos principales del cuatrimestre.
:label: fig-uml-no-uml-chronology
:width: 90%

@startchronology
[Inicio de cursada] happens on 2026-03-16 09:00:00
[Primer parcial] happens on 2026-04-27 14:00:00
[Entrega TPI] happens on 2026-06-08 18:00:00
[Coloquio final] happens on 2026-06-22 10:00:00
@endchronology
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=bc-xDoIwEIDhnae4F2hyraQiE4lxYGNwIw6XUqEJ3tUDBt_eReLC_uVP_mZZSdcwqbDMMn6KvuUUksAQIWy60EAPmCjnyAsIg0PnDZ6M9YCXGrFGLPpO0ysqZNKQaD7wpXFnsOXub7xqHAnuXXuAvcEKbLXjq8zy3pLAM_Fh3BvnwOLPN5GH_84X)

La {numref}`fig-uml-no-uml-chronology` ordena los cuatro hitos sobre un eje temporal horizontal proporcional a las fechas declaradas. Permite visualizar de un vistazo cuánto margen separa un evento del siguiente.

## Cómo elegir entre estas notaciones

| Notación | Eje principal | Mejor uso |
| :--- | :--- | :--- |
| Gantt (`@startgantt`) | Tiempo + duración + dependencias | Planificar fechas y orden de ejecución de tareas |
| Mapa mental (`@startmindmap`) | Jerarquía radial | Explorar conceptos, resumir temas o clasificar ideas |
| WBS (`@startwbs`) | Jerarquía vertical | Descomponer entregables y alcance de un proyecto |
| Tablero (`@startboard`) | Columnas de estado | Mostrar qué está pendiente, en curso o finalizado |
| Cronología (`@startchronology`) | Tiempo puntual | Ubicar hitos fechados sin barras de duración |

La distinción práctica es directa: si necesitás fechas y dependencias, elegí Gantt; si solo necesitás hitos fechados, elegí cronología; si necesitás descomponer alcance, elegí WBS; si buscás explorar ideas, mapa mental; y si querés mostrar estado actual de tareas, tablero.

## Resumen

- Los cinco diagramas de este capítulo son extensiones no UML de PlantUML y requieren sus propios delimitadores `@start*` y `@end*`.
- `@startgantt` modela tareas con duración, días no laborables, dependencias e hitos.
- `@startmindmap` y `@startwbs` comparten la sintaxis con asteriscos, pero producen disposiciones distintas: radial para explorar conceptos y vertical para desglosar entregables.
- `@startboard` organiza tarjetas por columnas de estado y soporta subtareas con `++`.
- `@startchronology` grafica hitos sobre una línea de tiempo y exige marca temporal completa (`YYYY-MM-DD HH:MM:SS`).
- Error a evitar: usar un mapa mental para describir dependencias temporales o un Gantt cuando todavía no existen fechas ni duraciones estimadas.

## Ejercicios

```{exercise}
:label: ex-uml-no-uml-plan-gantt

Creá un diagrama `@startgantt` para un proyecto que empieza el `2026-05-04` con tres tareas encadenadas: `Especificación` (2 días), `Desarrollo` (5 días) y `Pruebas` (3 días), cerrando con el hito `Release 1.0`. Marcá sábados y domingos como cerrados.
```

:::{solution} ex-uml-no-uml-plan-gantt
:class: dropdown

```{code} plantuml
@startgantt
Project starts 2026-05-04
saturday are closed
sunday are closed

[Especificación] lasts 2 days
[Desarrollo] lasts 5 days
[Desarrollo] starts at [Especificación]'s end
[Pruebas] lasts 3 days
[Pruebas] starts at [Desarrollo]'s end
[Release 1.0] happens at [Pruebas]'s end
@endgantt
```

Cada tarea enlaza su inicio con el fin de la anterior usando `starts at [...] 's end`, y el hito final usa `happens at`.
:::

```{exercise}
:label: ex-uml-no-uml-plan-wbs

Descomponé un sistema de gestión de turnos médicos en un diagrama `@startwbs` con al menos tres ramas principales (`Pacientes`, `Agenda`, `Reportes`) y dos subcomponentes en cada rama.
```

:::{solution} ex-uml-no-uml-plan-wbs
:class: dropdown

```{code} plantuml
@startwbs
* Gestión de Turnos
** Pacientes
*** Alta y modificación
*** Historia clínica básica
** Agenda
*** Disponibilidad por profesional
*** Reserva y cancelación
** Reportes
*** Turnos del día
*** Ausentismo mensual
@endwbs
```

La jerarquía usa uno, dos y tres asteriscos para separar el proyecto, los módulos y los entregables concretos.
:::

## Próximo paso

Para completar la familia no UML, pasá a [arquitectura, redes e interfaces](arquitectura_redes_ui.md), donde se cubren bocetos de interfaz, topologías de red, arquitectura de sistemas y grafos genéricos.
