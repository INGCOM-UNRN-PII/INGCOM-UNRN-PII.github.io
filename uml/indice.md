---
title: "UML y PlantUML"
subtitle: "Guía de modelado y diagramas como código"
---

(uml-indice)=
# UML y PlantUML

Esta sección propone una guía exhaustiva de UML 2.5 y de los diagramas que PlantUML permite producir. Su propósito es elegir una representación según la pregunta de diseño y luego expresarla como texto reproducible, con edición y vista previa directa en [dibu-web](https://ingcom-unrn.github.io/dibu-web/). UML es un lenguaje de modelado; PlantUML es una herramienta que dibuja a partir de una descripción textual y también admite diagramas que no son UML.

## Navegación por familias

| Familia | Punto de entrada | Pregunta principal |
| :--- | :--- | :--- |
| Fundamentos | [Introducción a UML y PlantUML](01_introduccion_uml_plantuml.md) | ¿Qué modelar y cómo escribir un diagrama? |
| UML estructural | [Índice de diagramas estructurales](estructurales/indice.md) | ¿Qué elementos existen y cómo se relacionan? |
| UML de comportamiento | [Índice de diagramas de comportamiento](comportamiento/indice.md) | ¿Qué sucede, en qué orden y ante qué eventos? |
| PlantUML no UML | [Índice de diagramas no UML](no_uml/indice.md) | ¿Qué otras representaciones convienen para datos, planes o arquitectura? |

## Decisión rápida

La tabla sugiere un punto de partida, no una correspondencia única: un sistema puede necesitar varias vistas complementarias.

| Problema de modelado | Diagrama | Qué muestra |
| :--- | :--- | :--- |
| Conceptos, responsabilidades y relaciones | Clases | Tipos y vínculos entre ellos |
| Un ejemplo concreto en un instante | Objetos | Instancias y enlaces particulares |
| Servicios y dependencias de módulos | Componentes | Partes desplegables y sus interfaces |
| Software y nodos de ejecución | Despliegue | Artefactos y ubicación en nodos |
| Organización de un modelo | Paquetes | Agrupaciones y dependencias |
| Interior de un clasificador | Estructura compuesta | Partes, puertos y conexiones |
| Extender la notación para un dominio | Perfiles | Estereotipos y extensiones de UML |
| Interacciones de usuarios con el sistema | Casos de uso | Actores y objetivos |
| Mensajes ordenados en el tiempo | Secuencia | Participantes y sucesión de mensajes |
| Flujo de trabajo y decisiones | Actividad | Acciones y caminos posibles |
| Reacción a eventos durante un ciclo de vida | Estados | Estados y transiciones |
| Cambios sujetos a restricciones temporales | Tiempos | Valores o estados sobre una escala temporal |
| Enlaces y mensajes entre participantes | Comunicación | Conexiones y orden de mensajes |
| Organizar varias interacciones | Visión general de interacción | Flujo que coordina interacciones |
| Datos, planificación, redes o interfaces | Diagramas no UML | Una notación adecuada al dominio, sin confundirla con UML |

## Orden sugerido de lectura

1. Leé la [introducción](01_introduccion_uml_plantuml.md): distingue el lenguaje, la herramienta y cómo editar y previsualizar diagramas con `dibu-web`.
2. Continuá por [estructurales](estructurales/indice.md), especialmente clases y objetos, para fijar vocabulario.
3. Seguí con [comportamiento](comportamiento/indice.md): casos de uso, secuencia, actividad y estados permiten contrastar vistas.
4. Consultá [diagramas no UML](no_uml/indice.md) cuando el problema no requiera notación UML.

## Capítulos nucleares

La [introducción](01_introduccion_uml_plantuml.md) y los capítulos de [clases](estructurales/clases.md), [objetos](estructurales/objetos.md), [casos de uso](comportamiento/casos_de_uso.md), [secuencia](comportamiento/secuencia.md), [actividad](comportamiento/actividad.md) y [estados](comportamiento/estados.md) forman el recorrido central previsto. En conjunto permiten pasar de conceptos y ejemplos concretos a responsabilidades, mensajes, flujos y cambios de estado.

## Repaso y ampliación

Volvé a la tabla de decisión para contrastar vistas del mismo sistema. Para profundizar, los capítulos de componentes, despliegue, paquetes, estructura compuesta y perfiles amplían la vista estructural; tiempos y comunicación e interacción amplían la de comportamiento. Las páginas no UML proponen representaciones para problemas que no se resuelven necesariamente con la notación estándar.

## Índice exhaustivo

El inventario reúne esta portada y las 20 páginas del recorrido completo.

### Fundamentos

- [Introducción a UML y PlantUML](01_introduccion_uml_plantuml.md)

### Diagramas UML estructurales

- [Índice estructural](estructurales/indice.md)
- [Clases](estructurales/clases.md)
- [Objetos](estructurales/objetos.md)
- [Componentes](estructurales/componentes.md)
- [Despliegue](estructurales/despliegue.md)
- [Paquetes](estructurales/paquetes.md)
- [Estructura compuesta](estructurales/estructura_compuesta.md)
- [Perfiles](estructurales/perfiles.md)

### Diagramas UML de comportamiento

- [Índice de comportamiento](comportamiento/indice.md)
- [Casos de uso](comportamiento/casos_de_uso.md)
- [Secuencia](comportamiento/secuencia.md)
- [Actividad](comportamiento/actividad.md)
- [Estados](comportamiento/estados.md)
- [Tiempos](comportamiento/tiempos.md)
- [Comunicación y visión general de interacción](comportamiento/comunicacion_e_interaccion.md)

### Diagramas no UML en PlantUML

- [Índice de diagramas no UML](no_uml/indice.md)
- [Datos y modelos](no_uml/datos_y_modelos.md)
- [Planificación y jerarquías](no_uml/planificacion_y_jerarquias.md)
- [Arquitectura, redes e interfaces](no_uml/arquitectura_redes_ui.md)

## Próximo paso

Empezá por la [introducción a UML y PlantUML](01_introduccion_uml_plantuml.md).
