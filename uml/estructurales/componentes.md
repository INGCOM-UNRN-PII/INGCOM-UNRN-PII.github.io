---
title: Diagramas de componentes
description: Modularidad, interfaces y conectores con UML y PlantUML.
---

(uml-componentes)=
# Diagramas de componentes

Un diagrama de componentes describe unidades modulares y las dependencias entre sus contratos. En UML 2.5, un componente encapsula su contenido y expone puntos de interacción; la vista ayuda a comunicar cómo se ensamblan partes de un sistema sin detallar cada clase.

:::{note} Hoja de ruta del capítulo
**Objetivo.** Distinguir componentes, interfaces, puertos y artefactos, y representarlos en PlantUML.

**Prerrequisitos.** Clases e interfaces Java y relaciones de {ref}`uml-clases`.

**Recorrido.** Se presentan contratos y dependencias, se escriben conectores y puertos, y se agrupan componentes en una vista de subsistemas.
:::

## Componentes e interfaces

Un componente es una unidad modular con límites y responsabilidades definidas. Puede implementarse mediante varias clases y empaquetarse en uno o más artefactos; no equivale necesariamente a una única clase Java, a un JAR ni a un proceso.

Una **interfaz provista** es un contrato que el componente ofrece; se representa con un círculo, llamado *lollipop*. Una **interfaz requerida** es un contrato que necesita de otro; se representa con un semicírculo o *socket*. Un conector de ensamblaje une una necesidad con una provisión compatible. En Java, una interfaz puede declarar operaciones y una clase implementarlas; una dependencia puede recibirse por constructor. El diagrama no indica por sí solo cómo se resuelve esa dependencia.

Un **puerto** es un punto de interacción en el límite del componente. Permite distinguir, por ejemplo, una entrada de solicitudes de una salida hacia persistencia. Un **artefacto** es una pieza física de información producida o utilizada por el desarrollo o despliegue, como un archivo JAR; no es sinónimo del componente lógico que implementa. La {ref}`regla-0x200D` ayuda a pensar responsabilidades cohesivas al definir límites, aunque se refiere específicamente a clases.

## Declaraciones y conectores en PlantUML

`[Catalogo]` declara un componente mediante corchetes; `component` permite declarar un nombre visible y un alias. `() "ConsultaCatalogo" as consulta` o `interface ConsultaCatalogo` declara una interfaz. Una línea continua `-` conecta elementos; `..>` muestra una dependencia y apunta al elemento del que se depende. Las formas `--(` y `)--` dibujan conectores con semicírculo; su orientación debe leerse junto al componente y al contrato. La figura debe aclarar qué extremo requiere y cuál provee el servicio.

En este ejemplo, `Catalogo` provee `ConsultaCatalogo` y `Ventas` depende de ese contrato. La flecha no afirma que `Ventas` conozca las clases internas del catálogo.

```{code} plantuml
[Catalogo] as catalogo
component "Ventas" as ventas
() "ConsultaCatalogo" as consulta
catalogo - consulta : provee
ventas ..> consulta : requiere
```

:::{plantuml}
:caption: Un contrato provisto y una dependencia hacia él.
:label: fig-uml-componentes-contrato
:width: 80%

[Catalogo] as catalogo
component "Ventas" as ventas
() "ConsultaCatalogo" as consulta
catalogo - consulta : provee
ventas ..> consulta : requiere
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=TYwxDoMwDEV3n8LKRIdyAAaExB26oA5WaiGkxIbE4fyoAapu__-n_4ZslKzEANNIRkFnfSNl9FcBr3FVYTF0Lxaj7L54rxGaB7pRJZdgdN8r99cItwefvw07XJPuzHBasG37f5h4KwsnhoHlU2I4AA)

La dependencia punteada comunica el uso del contrato; no es en sí misma el símbolo socket de una interfaz requerida. Para mostrar explícitamente ese símbolo, el siguiente dibujo usa `--(` desde el proveedor hacia el consumidor: el círculo y el semicírculo indican el ensamblaje. También puede escribirse en sentido inverso con `)--`; el significado depende de los extremos, no del orden textual.

```{code} plantuml
component "Catalogo" as catalogo
component "Ventas" as ventas
catalogo --( ventas : ConsultaCatalogo
```

:::{plantuml}
:caption: Ensamblaje entre proveedor y consumidor de un contrato.
:label: fig-uml-componentes-ensamblaje
:width: 75%

component "Catalogo" as catalogo
component "Ventas" as ventas
catalogo --( ventas : ConsultaCatalogo
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=cyguSSwqKc3N4UrOzy3Iz0vNK1FQck4sSczJT89XUkgsVkiGcpAVhKXmlSQWg6XLwEwumCoFXV0NqJiClYJzfl5xaU5JIsxALofUvJTS3BwA)

La etiqueta identifica el contrato compartido. El ensamblaje expresa compatibilidad prevista, no verifica automáticamente las firmas ni la configuración de ejecución.

## Puertos, agrupadores y presentación

Dentro de un componente, `port`, `portin` y `portout` declaran puertos; las variantes de entrada y salida muestran una orientación visual útil para el ejemplo. Esa orientación no reemplaza la definición de interfaces provistas y requeridas ni una comprobación de flujo por la herramienta.

`package`, `node`, `folder`, `frame`, `cloud` y `database` agrupan o representan elementos con formas diferentes. Elegí la forma según su significado en la vista: `package` agrupa por organización lógica, `node` puede representar un recurso de ejecución y `database` un almacenamiento. Una nube o carpeta no implica automáticamente una tecnología concreta. El diagrama de despliegue profundiza la asignación de artefactos a nodos.

El siguiente código agrupa el componente de circulación y una base de datos. Los puertos identifican puntos de entrada y salida; las flechas muestran dependencias de esta vista, no llamadas en orden temporal.

```{code} plantuml
skinparam componentStyle uml2
package "Biblioteca" {
  component "Circulacion" as circulacion {
    portin entrada
    portout salida
  }
}
component "Aplicacion web" as web
database "Prestamos" as db
web --> entrada : solicitudes
salida ..> db : persistencia
```

:::{plantuml}
:caption: Puertos de circulación y dependencias con su entorno.
:label: fig-uml-componentes-puertos
:width: 85%

skinparam componentStyle uml2
package "Biblioteca" {
  component "Circulacion" as circulacion {
    portin entrada
    portout salida
  }
}
component "Aplicacion web" as web
database "Prestamos" as db
web --> entrada : solicitudes
salida ..> db : persistencia
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=TY1NaoMxDET3PsXgfbLoMouQthco9ASyLIqI_7BkPkLJ3QtfaNPlzDzeXMxp-qol2FXboEkV3OvoTZp_-q0IVi0vYRBf6UsQ3zQV7S5MEd8BTxjxXSevQqy9RZCBn3lHgdGna4M0n5Tpr-rLYVR0r-7hHv5JX0dRfjg2Sbt3kxQyOSUyQfyYYk61277lFDZJOBzOvy84wXpRVl9ZLDx-cDyekRNOGDJNzaWxUrhIy6uWHw)

`skinparam componentStyle uml2` usa la presentación UML 2 de componentes; `skinparam componentStyle rectangle` usa rectángulos. Es una elección visual: no cambia responsabilidades ni contratos. También podés declarar `port acceso` cuando no querés indicar entrada o salida, y usar `interface` con nombre y alias en vez de `()`.

Para representar una distribución Java, un `artifact "catalogo.jar" as jar` puede vincularse con el componente que implementa mediante `jar ..> catalogo : <<manifest>>`. Esa relación indica que el artefacto materializa el componente; no especifica dónde se ejecuta. Para eso hace falta una vista de despliegue.

## Cuándo usarlo y errores comunes

Usá esta vista para discutir fronteras entre módulos, reemplazo de implementaciones, contratos de integración y dependencias entre equipos. Mostrá solo interfaces y componentes relevantes para la decisión.

No confundas una dependencia con una secuencia de llamadas: el orden temporal requiere otra vista. Un círculo provisto no significa que el consumidor ya esté conectado; un socket sin proveedor tampoco demuestra que el sistema pueda ejecutarse. No confundas el componente lógico con el JAR ni el nodo donde se instala.

## Resumen

Los componentes encapsulan responsabilidades y se conectan mediante contratos provistos o requeridos. Los puertos distinguen puntos de interacción; los artefactos son piezas físicas. PlantUML permite mostrar estas relaciones, pero no verifica la compatibilidad de las implementaciones.

## Ejercicios

```{exercise}
:label: ex-uml-componentes-contrato

Un módulo de ventas necesita consultar un catálogo. Identificá el proveedor, el consumidor y el contrato, y explicá por qué conviene dibujar la dependencia hacia la interfaz.
```

:::{solution} ex-uml-componentes-contrato
:class: dropdown

`Catalogo` provee `ConsultaCatalogo` y `Ventas` lo requiere. Dibujar `Ventas ..> ConsultaCatalogo` comunica que ventas depende del contrato, sin afirmar que dependa de una clase interna específica.
:::

```{exercise}
:label: ex-uml-componentes-artefacto

Una aplicación distribuye `catalogo.jar` e instala ese archivo en un servidor. Distinguí componente, artefacto y nodo.
```

:::{solution} ex-uml-componentes-artefacto
:class: dropdown

El componente es el módulo lógico de catálogo, `catalogo.jar` es el artefacto físico y el servidor es el nodo donde se despliega. Un diagrama de componentes destaca el contrato; uno de despliegue muestra la ubicación.
:::

## Próximo paso

Seguí con [diagramas de despliegue](despliegue.md) (capítulo pendiente) para situar artefactos en nodos y entornos de ejecución.
