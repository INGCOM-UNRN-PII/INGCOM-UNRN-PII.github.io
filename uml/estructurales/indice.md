---
title: Diagramas estructurales
description: Recorrido y criterios para elegir diagramas estructurales de UML.
---

(uml-estructurales-indice)=
# Diagramas estructurales

Los diagramas estructurales describen las piezas de un sistema y sus relaciones, desde los tipos y objetos hasta la organización del software y su instalación. No describen por sí solos el orden temporal de una interacción.

## Cuándo usar cada diagrama

La tabla compara la pregunta principal de cada vista. La elección depende del detalle que se necesita comunicar, no del tamaño del proyecto.

| Diagrama | Pregunta que responde | Cuándo conviene |
| :--- | :--- | :--- |
| [Clases](clases.md) | ¿Qué tipos y relaciones tiene el modelo? | Diseñar responsabilidades, contratos y asociaciones. |
| [Objetos](objetos.md) | ¿Qué instancias y enlaces existen en un momento? | Revisar un ejemplo concreto o depurar referencias. |
| [Componentes](componentes.md) | ¿Qué módulos ofrecen y requieren servicios? | Explicar límites y dependencias de subsistemas. |
| [Despliegue](despliegue.md) | ¿Dónde se ejecutan los artefactos? | Comunicar nodos, entornos y conexiones de ejecución. |
| [Paquetes](paquetes.md) | ¿Cómo se agrupan y dependen los elementos? | Ordenar namespaces y dependencias entre grupos. |
| [Estructura compuesta](estructura_compuesta.md) | ¿Qué partes y conectores forman un clasificador? | Examinar la colaboración interna de una pieza. |
| [Perfiles](perfiles.md) | ¿Cómo se adapta UML a un dominio? | Definir estereotipos y restricciones reutilizables. |

## Decisión rápida

Si necesitás definir tipos, empezá por clases; si la duda es qué referencias concretas hay durante una ejecución, elegí objetos. Para fronteras de servicios elegí componentes; para máquinas y procesos, despliegue. Usá paquetes para agrupaciones, estructura compuesta para el interior de un clasificador y perfiles para extender el vocabulario de UML.

## Cierre integrador

Una biblioteca puede describirse con clases `Libro` y `Prestamo`, una instantánea de ejemplares y préstamos, componentes de catálogo y circulación, y un despliegue en servidores. Cada vista responde una pregunta distinta; sus nombres y dependencias deben ser coherentes entre sí.

## Próximo paso

Empezá por [diagramas de clases](clases.md) para construir el vocabulario del dominio.
