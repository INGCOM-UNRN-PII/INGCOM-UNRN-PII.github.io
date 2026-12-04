---
title: "Introducción a UML y PlantUML"
description: "Lenguaje de modelado, diagramas como código y sintaxis común de PlantUML."
---

(uml-introduccion)=
# Introducción a UML y PlantUML

Antes de implementar un sistema conviene conversar sobre sus conceptos, sus responsabilidades y los cambios que atraviesa. Un modelo selecciona esos aspectos y omite otros: no reemplaza el programa ni representa necesariamente todos sus detalles.

UML aporta un vocabulario compartido para comunicar modelos. PlantUML permite describir diagramas con texto y generar imágenes; conocer la diferencia ayuda a no confundir la notación con la herramienta.

:::{tip} Objetivos de Aprendizaje

Al finalizar este capítulo vas a poder:

1. Distinguir UML, sus familias de diagramas y PlantUML.
2. Elegir un nivel de abstracción para una pregunta de diseño.
3. Escribir y leer ejemplos de sintaxis común de PlantUML.
4. Editar, previsualizar y exportar diagramas PlantUML en el navegador con [dibu-web](https://ingcom-unrn.github.io/dibu-web/).
:::

:::{note} Hoja de ruta del capítulo

**Prerrequisitos.** Se supone familiaridad con tipos, funciones, control de flujo y Git; conocer clases y objetos en Java ayuda a interpretar los ejemplos, pero no es necesario dominar la notación UML.

**Recorrido.** Primero se presenta UML y su clasificación, luego los niveles de abstracción y la relación con Java. Finalmente se practica la sintaxis de PlantUML y su edición con vista previa en `dibu-web`.
:::

## Qué es UML

El **Lenguaje Unificado de Modelado** (UML) es un lenguaje visual estandarizado para especificar, visualizar, construir y documentar modelos. Un diagrama es una vista parcial de un modelo: dos diagramas del mismo sistema pueden mostrar aspectos distintos sin repetir toda la información.

En los años noventa, Grady Booch, James Rumbaugh e Ivar Jacobson unificaron ideas de sus métodos de modelado orientado a objetos. El **Object Management Group** (OMG), organismo de estandarización, adoptó UML en 1997. La especificación [UML 2.5 del OMG](https://www.omg.org/spec/UML/2.5/) organiza la notación y su significado; no prescribe un proceso de desarrollo ni exige usar todos los diagramas.

### Los 14 tipos de diagramas

UML 2.5 distingue siete diagramas estructurales y siete de comportamiento. Dentro de estos últimos, cuatro son diagramas de interacción. El siguiente mapa usa la notación de mapa mental de PlantUML para organizar la clasificación: **el mapa en sí no es un diagrama UML**.

:::{plantuml}
:caption: Clasificación de los 14 tipos de diagramas UML 2.5.
:label: uml-taxonomia
:alt: Árbol con siete diagramas estructurales y siete de comportamiento, cuatro de ellos de interacción.

@startmindmap
* UML 2.5
** Estructurales
*** Clases
*** Objetos
*** Componentes
*** Despliegue
*** Paquetes
*** Estructura compuesta
*** Perfiles
** Comportamiento
*** Casos de uso
*** Actividad
*** Máquina de estados
*** Interacción
**** Secuencia
**** Comunicación
**** Visión general de interacción
**** Tiempos
@endmindmap
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=ZZA9ToMxDIb37xSeMzAgsRcVBiQqKvGzm8RURl-cNLa5D2fgCL0YShMEEpvfHz22vFHDZpklZaxLgOfdPVxeXC0hwK1a82jecCVdQgiwXVHn-PD6TlamXXItQmIzuyGtK9PB6Sz3eHT6yX6hEEuuTmo4WtTeeCwawGaYmcTK2IFaFBKB6zCuo_EHJ0xntTt9Hp0Fe6Mj0zztTowaxsinL-lGgEeKThIZh9yW7MIR_zReWLuAAwk1XDuS_2GemHItumxI0vzeNw)

El árbol cuenta siete hojas estructurales y siete de comportamiento: casos de uso, actividad y máquina de estados, más las cuatro hojas de interacción. «Interacción» agrupa esos cuatro tipos; no suma un decimoquinto diagrama. La visión general de interacción combina la coordinación de interacciones con una notación basada en actividad.

Los estructurales describen tipos, instancias, agrupaciones, componentes y su organización. Los de comportamiento describen acciones, estados o interacciones. Por ejemplo, un diagrama de clases puede mostrar `Pedido` y `Cliente`, mientras uno de secuencia muestra los mensajes de una operación concreta. Ninguna vista, por sí sola, explica el sistema completo.

## Niveles de abstracción y Java

El mismo dominio admite vistas con distintos compromisos. Estos niveles son una guía de lectura y diseño, no tres clases oficiales de diagramas UML:

| Nivel | Pregunta | Ejemplo con un pedido |
| :--- | :--- | :--- |
| Conceptual | ¿Qué conceptos y relaciones existen en el dominio? | Un cliente realiza pedidos, sin decidir clases Java. |
| Especificación | ¿Qué responsabilidades y operaciones se ofrecen? | Un pedido permite confirmar su contenido; se define qué se espera, no cómo se almacena. |
| Implementación | ¿Cómo se expresa la decisión en tecnología concreta? | Una clase Java `Pedido` declara sus campos, métodos y tipos. |

La elección depende de la audiencia y del problema. Un modelo conceptual no implica que cada concepto termine como clase; una vista de implementación puede omitir detalles irrelevantes. En Java, una clase describe propiedades y comportamiento de sus objetos, y un objeto es una instancia concreta. Una relación dibujada puede implementarse de distintas maneras, por ejemplo mediante una referencia o una colección: el dibujo por sí solo no determina toda la implementación.

Al llevar nombres de clases al código, aplicá {ref}`regla-0x2000`. Para atributos, {ref}`regla-0x2001` establece nombres y visibilidad; el símbolo `-` de UML indica visibilidad privada, pero no reemplaza la decisión de encapsular ni sus reglas.

## PlantUML y diagramas como código

PlantUML es una herramienta que transforma descripciones textuales en diagramas, incluidos varios tipos UML y otros que no pertenecen al estándar. En el enfoque **diagramas como código** el archivo de texto es la fuente editable: se revisa junto al código y se versiona en Git. Esto permite comparar cambios y regenerar imágenes en lugar de editar píxeles manualmente.

La reproducibilidad depende también de la versión de PlantUML, el entorno y los archivos incluidos o temas utilizados. Conviene registrar o controlar esas dependencias: el mismo texto no determina por sí solo el resultado si cambia la herramienta o una inclusión.

## Editar y previsualizar con `dibu-web`

Para escribir, probar y exportar diagramas PlantUML sin instalar Java ni dependencias locales, podés usar [dibu-web](https://ingcom-unrn.github.io/dibu-web/) (documentación en [INGCOM-UNRN/dibu-web](https://github.com/INGCOM-UNRN/dibu-web/blob/main/README.md)). Es un editor web **sin servidor**: ejecuta PlantUML directamente en el navegador mediante `@plantuml/core` (compilado a JavaScript con TeaVM), con Graphviz, los `!theme` y los íconos `<&…>` incluidos.

### Qué formatos admite

- **Archivos `.puml`** (o cualquier texto que empiece con `@start…`): se abre como fuente PlantUML y dibuja un diagrama por cada par `@start…` / `@end…`.
- **Documentos Markdown**: los bloques cercados ` ```plantuml ` o ` ```puml ` se renderizan junto con el texto del documento. Si un bloque no incluye `@startuml`, `dibu-web` lo envuelve automáticamente; para otros tipos de diagrama (como `@startmindmap` o `@startgantt`), escribí los delimitadores correspondientes.

Por ejemplo, pegando este fragmento en `dibu-web` obtenés la vista previa inmediata de una clase:

````{code} markdown
```plantuml
@startuml
!theme plain
class Pedido
@enduml
```
````

### Funciones útiles para trabajar en clase y en el TPI

| Función | Para qué sirve |
| :--- | :--- |
| Vista previa sincronizada | Al editar un bloque se actualiza su diagrama y se resalta en el panel derecho; hacer clic en un diagrama lleva a su bloque en el editor. |
| Marcado de errores en línea | Si hay un error de sintaxis, señala la línea correspondiente y mantiene visible el último SVG válido. |
| Exportación (SVG y PNG 2×) | Permite descargar cada diagrama como SVG (`plantuml-<sha1>.svg`) o PNG, o copiarlo para incluirlo en informes y entregas. |
| Abrir, guardar y compartir | Trabaja con archivos locales (incluso arrastrándolos a la ventana), guarda borradores en el navegador y permite compartir un enlace con el texto comprimido en el `#hash` sin pasar por ningún servidor. |
| Modo oscuro e impresión | Aplica el modo oscuro de PlantUML y ofrece vista de impresión / PDF para documentos Markdown completos. |

:::{note} Alcance y límites en el navegador
El motor PlantUML de `dibu-web` corre en el hilo principal del navegador con un límite de 20 segundos por diagrama. No incluye emojis ni las bibliotecas estándar externas de `!include <…>` (por ejemplo `<C4/C4_Context>`): para esos casos hace falta ejecutar PlantUML localmente con Java.
:::

## Sintaxis transversal de PlantUML

La sintaxis depende del tipo de diagrama: no todas las construcciones funcionan en todos. Los ejemplos siguientes usan diagramas de clases, salvo donde se indique otra cosa. Los bloques de código muestran la fuente; las figuras permiten comparar esa fuente con su resultado.

### Delimitadores y comentarios

Los delimitadores identifican el tipo: `@startuml` y `@enduml` encierran un diagrama UML; `@startmindmap` y `@endmindmap` delimitan el mapa mental de la taxonomía. Una comilla simple inicia un comentario de línea; `/'` y `'/` encierran uno de varias líneas. PlantUML ignora esos comentarios al dibujar.

```{code} plantuml
@startuml
' Este comentario ocupa una línea.
/'
Este comentario ocupa
varias líneas.
'/
class Pedido
@enduml
```

Esta fuente declara una sola clase, `Pedido`; los comentarios explican el texto pero no aparecen como elementos del diagrama.

### Dirección, títulos y leyendas

`left to right direction` solicita una disposición de izquierda a derecha; `top to bottom direction`, de arriba hacia abajo. Son orientaciones generales, no coordenadas exactas. `title`, `header` y `footer` agregan respectivamente título, encabezado y pie; `legend` inicia una leyenda que termina con `endlegend`.

```{code} plantuml
@startuml
left to right direction
title Pedidos de una biblioteca
header Vista simplificada
footer Modelo de ejemplo
class Persona
class Prestamo
Persona --> Prestamo : solicita
legend
  La flecha indica una relación dirigida.
endlegend
@enduml
```

:::{plantuml}
:caption: Dirección, título, encabezado, pie y leyenda en un diagrama de clases.
:label: uml-direccion-leyenda
:alt: Persona apunta a Prestamo, con título, encabezado, pie y leyenda.

@startuml
left to right direction
title Pedidos de una biblioteca
header Vista simplificada
footer Modelo de ejemplo
class Persona
class Prestamo
Persona --> Prestamo : solicita
legend
  La flecha indica una relación dirigida.
endlegend
@enduml
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=PY_BbQJBDEXvrsINkAJyQBSQSJxyN-O_u448YzT2VkYJNIZAJMf_pCe9f8qSWXt3cizFFTxt3YrVJlpZDCorB5-hppGs4H0IX-ziFoUmtEEUk38sSzitX90Wa6JCS0Rh8ncoPJ4mftGvHtRcMvmMmTHkb01kSQ96Yz4cjv-QPznDrVkJOVYMJeYv4cXRNmEbak1eYRMuze638Xxgq6l8EIa-pROG7t0f)

La flecha relaciona `Persona` con `Prestamo` en la dirección indicada y la etiqueta «solicita» comunica su significado en este ejemplo. La leyenda explica la convención elegida; no agrega otra clase. Para pedir una disposición vertical, reemplazá la directiva de dirección por `top to bottom direction`.

### Notas y formato Creole

Una nota agrega información explicativa sin convertirla en atributo u operación. `note left`, `note right`, `note top` y `note bottom` la ubican respecto de un elemento; `note as` crea una nota con alias que después puede vincularse con una línea. La disponibilidad de cada posición depende del tipo de diagrama.

PlantUML admite formato Creole en textos compatibles: `**texto**` para negrita, `//texto//` para cursiva y líneas que empiezan con `*` para listas. Algunos iconos de la biblioteca integrada se escriben como `<$nombre>`; dependen de la versión y del conjunto disponible. La decoración no modifica la semántica UML.

```{code} plantuml
@startuml
class Pedido
note right of Pedido
  **Confirmar** revisa el contenido.
  //Ejemplo simplificado//
  * verificar artículos
  * informar el resultado
end note
note as Aclaracion
  El pedido puede estar vacío.
end note
Aclaracion .. Pedido
@enduml
```

:::{plantuml}
:caption: Una nota junto a una clase y otra nota vinculada por su alias.
:label: uml-notas-creole
:alt: Clase Pedido con una nota de formato y otra nota conectada.

@startuml
class Pedido
note right of Pedido
  **Confirmar** revisa el contenido.
  //Ejemplo simplificado//
  * verificar artículos
  * informar el resultado
end note
note as Aclaracion
  El pedido puede estar vacío.
end note
Aclaracion .. Pedido
@enduml
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=RY9BDsIwDATvecWee2i_AELc-YKVuGDkxJWT9Fe8go-hFCGuu5rV7Kk28tazhqhUK26cJFko1hgu90eDrb8QmKaLlVU8k08TnHepBFZEK42LJJsDsCzXJ-dNDVXyprJKpGTLMnjs7EfgIG_vV-xq9SikrDZ2x5xz7dooWeCSMFy-QlRxjkpOUawE4KrYDjVsnRODxxnsFN8vm__sn8E8_86cuKSe9QM)

La nota de la derecha describe una responsabilidad con énfasis y una lista. La segunda tiene el alias `Aclaracion`, que permite conectarla con `Pedido`; la línea punteada vincula la nota, no declara una asociación entre clases.

### Temas y parámetros visuales

`!theme` selecciona un tema visual; `skinparam` ajusta propiedades de presentación. Por ejemplo, el siguiente texto usa el tema `plain` y un fondo blanco para las clases. El tema y el color cambian la apariencia, no el significado del modelo.

```{code} plantuml
@startuml
!theme plain
skinparam classBackgroundColor white
class Pedido
@enduml
```

:::{plantuml}
:caption: La misma clase con tema y color de fondo explícitos.
:label: uml-tema-skinparam
:alt: Clase Pedido dibujada con fondo blanco.

@startuml
!theme plain
skinparam classBackgroundColor white
class Pedido
@enduml
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=HcnBDcAgCADAv1PYTUy7QFcgQioRxCCm6zfpfa-sAI-tko5opJSnAI-0Oo8JDpqrwFon1P647YGXiXl-Gwelv_JNyGip0MCt8gE)

En la directiva del sitio, `:theme: plain` es una alternativa a escribir `!theme plain` en el cuerpo. Si se usan ambos, tené en cuenta su orden y evitá definir configuraciones visuales contradictorias.

### Preprocesador: reutilizar texto

El preprocesador expande instrucciones antes de dibujar. `!define` define una sustitución textual; `!include` incorpora un archivo; y `!procedure` define un procedimiento reutilizable que termina con `!endprocedure`. Un procedimiento genera texto de PlantUML: no es un método Java ni se ejecuta en el sistema modelado.

```{code} plantuml
@startuml
!define DOMINIO Pedido
!procedure $marcar($nombre)
class $nombre
!endprocedure
$marcar(DOMINIO)
@enduml
```

:::{plantuml}
:caption: Una definición y un procedimiento generan una clase.
:label: uml-preprocesador
:alt: Clase Pedido generada por un procedimiento del preprocesador.

@startuml
!define DOMINIO Pedido
!procedure $marcar($nombre)
class $nombre
!endprocedure
$marcar(DOMINIO)
@enduml
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=PcwxDoAgDEDRvaeAhEFuweDCoHgFpDUhgWIK3N9FHX_y8l0fUcasBTTSlZnUGja_-6AOwowN9C0tEU4hZWqUFGUx3OopZCGV2Lt6EzQx_hg-_O4sOGKctTw)

`DOMINIO` se sustituye por `Pedido`; la llamada a `$marcar` genera la declaración de la clase. El resultado visible es una sola clase. Para compartir definiciones entre diagramas en un entorno local con PlantUML se puede escribir `!include comun.puml`: el archivo debe existir y contener instrucciones válidas. Tené en cuenta que en `dibu-web` no están disponibles las inclusiones de archivos ni las bibliotecas `!include <…>`. Versioná siempre las inclusiones locales y evitá depender de recursos remotos cambiantes.

## Resumen

- UML es un lenguaje de modelado; sus 14 diagramas proporcionan vistas estructurales y de comportamiento.
- El nivel conceptual, el de especificación y el de implementación responden a preguntas distintas; un diagrama no es automáticamente código Java.
- PlantUML genera diagramas desde texto. Podés editar, previsualizar y exportar tus diagramas directamente en el navegador con [dibu-web](https://ingcom-unrn.github.io/dibu-web/), usando archivos `.puml` o bloques `plantuml` dentro de Markdown.
- Delimitadores, comentarios, disposición, notas, temas y preprocesador ayudan a expresar y mantener diagramas; su disponibilidad depende del tipo elegido.

## Ejercicios

```{exercise}
:label: ex-uml-vistas

Una biblioteca quiere explicar qué conceptos intervienen en un préstamo y, por separado, en qué orden se intercambian mensajes al registrarlo. Elegí un tipo de diagrama para cada pregunta y justificá la diferencia.
```

:::{solution} ex-uml-vistas
:class: dropdown

Un diagrama de clases puede mostrar conceptos como `Persona`, `Libro` y `Prestamo` y sus relaciones. Un diagrama de secuencia muestra participantes y mensajes ordenados en una operación concreta de registro. El primero describe estructura; el segundo, una interacción.
:::

```{exercise}
:label: ex-uml-fuente

Escribí la fuente PlantUML de dos clases, `Persona` y `Prestamo`, con una relación dirigida etiquetada `solicita`. Agregá una nota sobre `Prestamo`, probá el diagrama en [dibu-web](https://ingcom-unrn.github.io/dibu-web/) y verificá cómo se comporta al omitir `@startuml` / `@enduml` dentro de un bloque Markdown ` ```plantuml `.
```

:::{solution} ex-uml-fuente
:class: dropdown

En `dibu-web`, podés pegar el código como `.puml` (con `@startuml` y `@enduml`) o dentro de un bloque cercado ` ```plantuml ` en Markdown (donde los delimitadores UML se agregan automáticamente si faltan). La nota documenta una condición del ejemplo y la flecha muestra la dirección de la relación.

```{code} plantuml
@startuml
class Persona
class Prestamo
Persona --> Prestamo : solicita
note right of Prestamo : Tiene una fecha de devolución.
@enduml
```
:::

## Próximo paso

Seguí con el [índice de diagramas estructurales](estructurales/indice.md), entrada al modelado de clases, objetos y otras estructuras.
