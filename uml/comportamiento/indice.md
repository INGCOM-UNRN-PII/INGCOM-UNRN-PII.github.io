---
title: "Diagramas de comportamiento UML"
description: "Índice de la familia de diagramas de comportamiento UML 2.5."
---

(uml-comportamiento-indice)=
# Diagramas de comportamiento UML

Los diagramas de comportamiento describen qué sucede en un sistema: qué servicios ofrece, cómo colaboran sus participantes, cómo cambian sus estados y cómo se coordinan sus actividades. Esta familia reúne seis capítulos para estudiar los siete tipos de diagramas de comportamiento de UML 2.5; el capítulo final agrupa comunicación e interacción general.

## Propósito de la familia

La pregunta central es cómo representar el comportamiento que se quiere analizar. No todos los diagramas cuentan la misma historia: algunos muestran objetivos de usuarios, otros el intercambio de mensajes, los pasos de un proceso o la evolución temporal de una entidad. Elegir el tipo apropiado evita mezclar perspectivas que se entienden mejor por separado.

## Orden sugerido de lectura

1. [Casos de uso](casos_de_uso.md): delimitar el sistema y los objetivos de sus actores.
2. [Secuencia](secuencia.md): ordenar los mensajes que realizan un escenario.
3. [Actividad](actividad.md): expresar el flujo de control y datos de un proceso.
4. [Estados](estados.md): describir estados, eventos y transiciones de un objeto.
5. [Tiempos](tiempos.md): analizar restricciones y cambios sobre una escala temporal.
6. [Comunicación e interacción general](comunicacion_e_interaccion.md): representar enlaces de colaboración y coordinar varias interacciones.

La secuencia propuesta va desde el propósito visible del sistema hasta detalles de interacción y tiempo. Se puede consultar un capítulo de manera independiente si ya está definido el problema que se quiere modelar.

## Capítulos nucleares

| Capítulo | Diagrama o diagramas UML 2.5 | Qué permite observar |
| :--- | :--- | :--- |
| [Casos de uso](casos_de_uso.md) | Casos de uso | Servicios del sistema y actores que los inician o apoyan |
| [Secuencia](secuencia.md) | Secuencia | Participantes y mensajes ordenados en el tiempo |
| [Actividad](actividad.md) | Actividad | Acciones, decisiones, concurrencia y flujos |
| [Estados](estados.md) | Máquina de estados | Estados posibles de una entidad y eventos que la hacen cambiar |
| [Tiempos](tiempos.md) | Tiempo | Cambios de estado y restricciones de tiempo |
| [Comunicación e interacción general](comunicacion_e_interaccion.md) | Comunicación e interacción general | Enlaces entre participantes y coordinación de interacciones |

## Comparación y decisión rápida

| Si necesitás responder esta pregunta... | Elegí primero... | Motivo |
| :--- | :--- | :--- |
| ¿Quién usa el sistema y qué objetivos cumple? | [Casos de uso](casos_de_uso.md) | Delimita el sistema y presenta sus servicios desde la perspectiva de actores externos |
| ¿Qué mensajes se intercambian y en qué orden? | [Secuencia](secuencia.md) | La línea vertical representa el paso del tiempo y hace visible el orden de los mensajes |
| ¿Qué pasos sigue un proceso y qué caminos puede tomar? | [Actividad](actividad.md) | Expone decisiones, repetición, flujos de datos y trabajo concurrente |
| ¿Qué estados tiene una instancia y qué evento cambia su estado? | [Estados](estados.md) | Centra el análisis en el ciclo de vida de una entidad |
| ¿Cuánto tarda una transición o cuándo debe ocurrir? | [Tiempos](tiempos.md) | Relaciona cambios con intervalos y restricciones temporales |
| ¿Cómo se conectan los objetos que colaboran? | [Comunicación e interacción general](comunicacion_e_interaccion.md), sección de comunicación | Prioriza enlaces estructurales entre participantes y numera los mensajes |
| ¿Cómo se agrupan o coordinan varias interacciones? | [Comunicación e interacción general](comunicacion_e_interaccion.md), sección de interacción general | Ofrece una vista de alto nivel de las interacciones que componen un proceso |

### Criterio de selección en tres pasos

1. **Definí la pregunta**: objetivos, orden de mensajes, flujo, ciclo de vida, tiempo o colaboración.
2. **Elegí la unidad principal**: actor y servicio, mensaje, acción, estado, intervalo u objeto participante.
3. **Comprobá el nivel de detalle**: si el diagrama obliga a explicar a la vez el objetivo del sistema y cada llamada interna, separá las perspectivas y vinculalas con una referencia o un escenario.

Un mismo requisito puede necesitar más de un diagrama. Por ejemplo, casos de uso delimita el objetivo «reservar un ejemplar» y secuencia desarrolla un escenario posible para ese objetivo. No son versiones rivales: responden preguntas diferentes.

## Índice exhaustivo

- [Casos de uso](casos_de_uso.md)
- [Secuencia](secuencia.md)
- [Actividad](actividad.md)
- [Estados](estados.md)
- [Tiempos](tiempos.md)
- [Comunicación e interacción general](comunicacion_e_interaccion.md)

## Cierre integrador

Para analizar un sistema de biblioteca, primero identificá qué actores necesitan consultar, reservar o devolver ejemplares. Elegí casos de uso para expresar esos objetivos; después seleccioná uno y desarrollá su escenario con secuencia. Si lo que querés explicar es el flujo del proceso, modelalo con actividad. Cuando el comportamiento dependa del ciclo de vida de un ejemplar o una reserva, usá estados; si hay plazos o sincronización temporal, consultá tiempos. Para representar quién colabora con quién sin priorizar una línea temporal detallada, compará comunicación e interacción general.

La elección se justifica por la pregunta de análisis, no por la cantidad de símbolos disponibles en la herramienta. Cada diagrama debe tener un propósito explícito y una lectura que permita verificarlo.

## Próximo paso

Empezá por [casos de uso](casos_de_uso.md), que permite establecer el límite del sistema y sus objetivos antes de describir interacciones internas.
