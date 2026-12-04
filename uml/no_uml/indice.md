---
title: "Diagramas no UML en PlantUML"
description: "Índice de la familia de diagramas no UML soportados por PlantUML: datos, planificación, jerarquías, arquitectura, redes e interfaces."
---

(uml-no-uml-indice)=
# Diagramas no UML en PlantUML

PlantUML nació para dibujar UML, pero su motor texto-a-diagrama también soporta notaciones que **no pertenecen al estándar UML 2.5**. Son útiles cuando el problema que querés comunicar trata sobre estructuras de datos, esquemas relacionales, planificación temporal, descomposiciones jerárquicas, topologías de red o bocetos de interfaz.

Elegir una de estas notaciones evita forzar un diagrama de clases o de actividad para tareas en las que existe un lenguaje visual más directo. Al igual que con UML, la fuente queda en texto plano, se versiona con Git y podés editarla y previsualizarla en el navegador con [dibu-web](https://ingcom-unrn.github.io/dibu-web/).

## Convención común: delimitadores explícitos

Tanto en PlantUML local como en `dibu-web` (cuando usás bloques ` ```plantuml ` en Markdown), si no se indica un encabezado se asume `@startuml` / `@enduml`. Como la mayoría de los diagramas no UML utilizan su propio par de apertura y cierre (por ejemplo `@startjson` / `@endjson` o `@startgantt` / `@endgantt`), **escribí siempre los delimitadores explícitos**. Las excepciones que viven dentro de `@startuml` son Crow's Foot, ArchiMate y C4 (tené en cuenta que C4 usa `!include <C4/...>`, disponible en PlantUML local pero no en `dibu-web`).

## Navegación temática

| Capítulo | Qué notaciones cubre | Pregunta que responde |
| :--- | :--- | :--- |
| [Datos y modelos](datos_y_modelos.md) | JSON, YAML, HCL, Crow's Foot, Chen, EBNF y expresiones regulares | ¿Cómo se estructuran los datos, el esquema relacional o la sintaxis de un lenguaje? |
| [Planificación y jerarquías](planificacion_y_jerarquias.md) | Gantt, mapas mentales, WBS, tableros y cronologías | ¿Cómo se organizan las tareas, los hitos, los temas o el trabajo en el tiempo? |
| [Arquitectura, redes e interfaces](arquitectura_redes_ui.md) | Salt, NWDiag, ArchiMate, C4, DOT, Ditaa y árboles de archivos | ¿Cómo se ve una pantalla, una topología de red, una arquitectura de alto nivel o un grafo genérico? |

## Comparación y decisión rápida

La tabla resume qué notación conviene elegir según el problema concreto que necesitás documentar:

| Si necesitás mostrar... | Elegí... | Capítulo |
| :--- | :--- | :--- |
| Un payload de API o archivo de configuración anidado | `@startjson`, `@startyaml` o `@starthcl` | [Datos y modelos](datos_y_modelos.md) |
| Tablas, claves primarias/foráneas y cardinalidades | Entidad-relación (Crow's Foot o Chen) | [Datos y modelos](datos_y_modelos.md) |
| Reglas de una gramática o una expresión regular | `@startebnf` o `@startregex` | [Datos y modelos](datos_y_modelos.md) |
| Tareas con duración, dependencias y fechas | `@startgantt` | [Planificación y jerarquías](planificacion_y_jerarquias.md) |
| Mapa de conceptos o desglose de entregables | `@startmindmap` o `@startwbs` | [Planificación y jerarquías](planificacion_y_jerarquias.md) |
| Columnas de estado de trabajo o hitos fechados | `@startboard` o `@startchronology` | [Planificación y jerarquías](planificacion_y_jerarquias.md) |
| Boceto rápido de una pantalla o formulario | `@startsalt` | [Arquitectura, redes e interfaces](arquitectura_redes_ui.md) |
| Subredes, servidores y direcciones IP | `@startnwdiag` | [Arquitectura, redes e interfaces](arquitectura_redes_ui.md) |
| Contexto y contenedores de arquitectura o capas empresariales | C4 o ArchiMate | [Arquitectura, redes e interfaces](arquitectura_redes_ui.md) |
| Un grafo arbitrario, un esquema ASCII o un árbol de directorios | `@startdot`, `@startditaa` o `@startfiles` | [Arquitectura, redes e interfaces](arquitectura_redes_ui.md) |

## Criterio de uso frente a UML

No conviene mezclar propósitos:

- Si querés modelar clases Java, herencia, interfaces o mensajes entre objetos, usá los diagramas de {ref}`uml-estructurales-indice` o {ref}`uml-comportamiento-indice`.
- Si querés documentar un esquema SQL, un cronograma de entregas, un wireframe de interfaz o una topología de red, usá la notación específica de esta familia.

## Cierre integrador

Un mismo trabajo práctico integrador puede documentarse combinando vistas UML y no UML sin redundancia: el esquema de la base de datos en Crow's Foot, la respuesta de un endpoint en JSON, la división de entregas en WBS y Gantt, el árbol de archivos del proyecto con `@startfiles` y un boceto de la pantalla principal con Salt. Cada vista responde una pregunta acotada con la herramienta visual más directa.

## Próximo paso

Empezá por [datos y modelos](datos_y_modelos.md) para ver cómo representar documentos estructurados, modelos entidad-relación y gramáticas formales.
