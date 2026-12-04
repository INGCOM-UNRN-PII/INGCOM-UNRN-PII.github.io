---
title: "Diagramas de comunicación y de interacción general"
description: "Estructura de enlaces y flujo de control en interacciones UML."
---

(uml-comunicacion-interaccion)=
# Diagramas de comunicación e interacción general

UML 2.5 incluye diagramas de interacción que muestran colaboraciones desde perspectivas distintas. El diagrama de comunicación resalta qué objetos están conectados y cómo se numeran sus mensajes; el diagrama general de interacción organiza un flujo de control que remite a interacciones detalladas.

PlantUML no ofrece una notación dedicada de alto nivel para todos los elementos de estos dos diagramas. En este capítulo se usa una representación explícita: enlaces etiquetados con mensajes numerados para comunicación y actividades con referencias nombradas para interacción general. Conviene distinguir las construcciones UML del modo gráfico elegido para expresarlas.

:::{tip} Objetivos de Aprendizaje

Al finalizar este capítulo, se espera que puedas:

1. Explicar el énfasis estructural de un diagrama de comunicación.
2. Leer numeración jerárquica de mensajes y distinguirla del orden visual.
3. Elegir entre una comunicación y una secuencia según la pregunta de diseño.
4. Interpretar un diagrama general de interacción como flujo de control con referencias.
5. Modelar ambas ideas con construcciones disponibles en PlantUML.
:::

:::{note} Hoja de ruta del capítulo

**Prerrequisitos.** Conviene conocer objetos, enlaces, mensajes, diagramas de secuencia y diagramas de actividad.

**Desarrollo.** Primero se comparan los dos tipos de interacción y se explicita su alcance en PlantUML; luego se estudian ejemplos completos de comunicación y de flujo general con referencias.
:::

## Diagrama de comunicación

### Objetos, enlaces y mensajes numerados

El diagrama de comunicación —llamado diagrama de colaboración en versiones anteriores de UML— muestra una interacción mediante **objetos**, los **enlaces** que los conectan y los **mensajes** que viajan por esos enlaces. Su pregunta principal es estructural: ¿qué participantes deben estar conectados para que esta colaboración ocurra?

Los mensajes se ordenan con números. `1`, `2`, `3` señalan mensajes del flujo principal; `1.1` y `1.2` indican mensajes anidados o emitidos durante el procesamiento de `1`. La numeración comunica el orden lógico incluso si el dibujo ubica los objetos de otra manera. En mensajes recursivos o repetidos pueden usarse etiquetas como `1.3*`; las condiciones o iteraciones pueden agregarse como parte de la etiqueta.

### Cuándo conviene frente a una secuencia

El diagrama de secuencia hace visible el orden temporal en un eje vertical y facilita seguir llamadas y retornos. La comunicación prioriza la topología de enlaces y ayuda a revisar qué objetos colaboran y por qué canal. Si la pregunta central es “¿en qué orden suceden las llamadas?”, suele convenir una secuencia; si es “¿qué objetos tienen que conocerse o estar conectados?”, la comunicación puede ser más clara.

Ambos representan interacciones, no una implementación completa. Un enlace expresa que los objetos pueden comunicarse; no demuestra que esa relación esté implementada correctamente ni que su ciclo de vida sea adecuado.

## Modelar comunicación en PlantUML

PlantUML no cuenta con un comando específico `communication diagram` que convierta automáticamente una interacción en la notación UML de comunicación. Se pueden usar `object` para declarar participantes y asociaciones entre ellos para dibujar enlaces; las etiquetas de las asociaciones documentan mensajes numerados y dirección. La flecha se dibuja desde el emisor hacia el receptor. En los rótulos, la numeración jerárquica representa el orden; no depende de la posición gráfica.

### Enlaces y mensajes en el flujo principal

En el siguiente ejemplo, el `Cliente` envía una solicitud al `Controlador`, que consulta al `Inventario` y al `Pago`. La línea `Cliente --> Controlador` es un enlace con una etiqueta; su dirección muestra el mensaje del emisor al destino. Los objetos que participan en la colaboración se mantienen como nodos distintos, aunque su distribución visual sea automática.

```{code} plantuml
@startuml
object "cliente: Cliente" as Cliente
object "controlador: PedidoControlador" as Controlador
object "inventario: Inventario" as Inventario
object "pago: ServicioPago" as Pago

Cliente --> Controlador : 1: confirmarPedido()
Controlador --> Inventario : 1.1: reservar(items)
Controlador --> Pago : 1.2: autorizar(total)
Controlador --> Cliente : 2: informarResultado()
@enduml
```

Los mensajes `1.1` y `1.2` son submensajes de la solicitud `1`; el mensaje `2` ocurre después de la colaboración con los servicios. Las líneas representan enlaces reutilizados por la interacción y las etiquetas registran el orden lógico para quien lee el modelo.

:::{plantuml}
:caption: Colaboración de objetos al confirmar un pedido.
:label: fig-uml-comunicacion-pedido
:width: 90%

object "cliente: Cliente" as Cliente
object "controlador: PedidoControlador" as Controlador
object "inventario: Inventario" as Inventario
object "pago: ServicioPago" as Pago

Cliente --> Controlador : 1: confirmarPedido()
Controlador --> Inventario : 1.1: reservar(items)
Controlador --> Pago : 1.2: autorizar(total)
Controlador --> Cliente : 2: informarResultado()
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=ZY6xCsJQDEX3fkVwqoOCjhlEcHIT_YLYRom8vkhe2sGvl9dqn-B2E87lnn1yMu-7UOn1wY3DognC0RnhMIUFUPrmAml000CtGsKJW2n1UF5TpdxzTeLA0clEEY5zHvFyzvST7opwYRukET3RfSJzqKqPEaxWu98pQNggNBpvYh3ZpFYvq18kV8pcbqw3CMaJbSCrxblL_408O7JbBOpdTV5ktatT-Ie_dghbBIk3zTJnTn1wGn32HNu-C28)

### Condiciones, iteración y respuesta

Las etiquetas pueden incorporar condiciones entre corchetes y marcas de iteración, por ejemplo `[stockDisponible]` o `* para cada item`. Para distinguir un retorno de una llamada se puede usar una flecha discontinua `..>` y numerarlo según la convención local del diagrama. Como PlantUML dibuja enlaces asociativos, las flechas y los rótulos son una codificación visual de la comunicación; hay que mantenerlos coherentes y explicar cualquier convención adicional.

```{code} plantuml
@startuml
object "cliente: Cliente" as Cliente
object "servicio: Catalogo" as Catalogo
object "item: Producto" as Producto
object "vista: Pantalla" as Vista

Cliente --> Catalogo : 1: buscar(criterio)
Catalogo --> Producto : 1.1*: consultar() [para cada producto]
Producto ..> Catalogo : 1.1.1: datos
Catalogo --> Vista : 2: mostrar(resultados)
Vista --> Cliente : 3: presentar()
@enduml
```

`1.1*` muestra una consulta repetida por cada producto; la condición en el rótulo delimita el conjunto. El retorno `1.1.1` se distingue por una línea discontinua, que acá se usa como convención de legibilidad y no como semántica universal de retorno para todo modelo.

:::{plantuml}
:caption: Mensajes condicionales, repetición y respuesta.
:label: fig-uml-comunicacion-busqueda
:width: 90%

object "cliente: Cliente" as Cliente
object "servicio: Catalogo" as Catalogo
object "item: Producto" as Producto
object "vista: Pantalla" as Vista

Cliente --> Catalogo : 1: buscar(criterio)
Catalogo --> Producto : 1.1*: consultar() [para cada producto]
Producto ..> Catalogo : 1.1.1: datos
Catalogo --> Vista : 2: mostrar(resultados)
Vista --> Cliente : 3: presentar()
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=VY_BasMwDIbvfgrRUzKoIe1Nh1HoC_S0y9hBtc3wcKwgy33-EScx9CZZn_z9uhUl0Tonw8-_4BROLsWQNSDct-IEVI66QyXIK7rICHdSSvzLG7Y3nYsaZoSHsK9ON-ZoOvOKRQnhQVkpJWrQ1_pmzK6F8_mz_w0IE8KzFkcyOIkaJPJo-nhlD8fK2ukDwXEuNSnJMML3QkLgyBMsO_dj-oa17yo72QnBk3J5d7SIgHBBmLmokAwSmsRzGc02bsH3IxCuCIuEEnILYm4h-zqnfw)

## Diagrama general de interacción

### Flujo de control con referencias

El **diagrama general de interacción** (Interaction Overview Diagram) combina la organización de flujo de un diagrama de actividad con referencias a interacciones. El flujo puede incluir inicio y fin, decisiones, fusiones, bifurcaciones y sincronización. Sus nodos de interacción señalan dónde se desarrolla una interacción detallada —por ejemplo, una secuencia o una comunicación— que se modela en otra parte.

Así se puede mostrar primero el panorama de un caso complejo y abrir cada referencia cuando hace falta estudiar los mensajes. El diagrama general no reemplaza a las interacciones referenciadas: delimita la coordinación de alto nivel y permite navegar entre decisiones y colaboraciones.

### Representación en PlantUML y alcance

PlantUML permite construir diagramas de actividad con `start`, acciones, `if`/`else`, `fork`/`fork again` y `stop`. Para expresar una referencia se puede escribir una acción cuyo texto diga `ref: ...` o `Interacción: ...`, con el nombre del diagrama destino. Esa acción es una **convención documental** que hace visible la referencia, no un nodo UML InteractionUse especializado generado automáticamente por PlantUML.

Esta distinción es importante: el ejemplo usa sintaxis PlantUML válida para crear el flujo y representa las referencias como acciones etiquetadas. Al pasar a una herramienta que implemente explícitamente los nodos UML de interacción, se puede sustituir esa convención por nodos de referencia formales sin cambiar el flujo conceptual.

### Flujo principal con decisión y referencias

El proceso de compra inicia, valida el carrito, y según el resultado sigue por una referencia a la interacción de pago o por una referencia a la interacción de corrección. Ambas rutas llegan al cierre. Los nombres de los diagramas referenciados se escriben en las acciones para que el lector pueda localizarlos en el modelo.

```{code} plantuml
@startuml
start
:Validar carrito;
if (¿Carrito válido?) then (sí)
  :ref: interacción "Pago y confirmación";
else (no)
  :ref: interacción "Corregir carrito";
endif
:Registrar resultado;
stop
@enduml
```

El rombo expresa una decisión de flujo; cada acción con `ref:` identifica la interacción que detalla esa rama. En PlantUML son acciones textuales, por lo que quien mantiene el modelo debe conservar los nombres alineados con los diagramas detallados.

:::{plantuml}
:caption: Vista general del proceso de compra con interacciones referenciadas.
:label: fig-uml-interaccion-general-compra
:width: 75%

start
:Validar carrito;
if (¿Carrito válido?) then (sí)
  :ref: interacción "Pago y confirmación";
else (no)
  :ref: interacción "Corregir carrito";
endif
:Registrar resultado;
stop
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=dY4xCsJAEEX7OcWQKrnCpjCQC4iF_bA7Gwc2uzI7ETyOB7DyAIK5mBjBzu6_Bw_-UI3UljnBNsAdKUkgRU-qYqUHidi-nuMX8bLekoSy69BOnLGt670DRKccHUo2VvJe1kfGZk9TwSv6kqPoTJtteuBUGdtc_mVjUeVJfg8-SQ4SwR14kmpKisp1SUah9FCtnGHgHJY5vQE)

### Referencias en ramas concurrentes

El mismo enfoque puede usarse cuando un proceso coordina interacciones independientes. `fork` y `fork again` abren ramas paralelas; `end fork` las sincroniza. En este ejemplo, luego de preparar un pedido se notifican dos interacciones diferentes. El uso de referencias textuales hace explícito qué detalle debe buscarse sin confundir el panorama con el contenido de cada secuencia.

```{code} plantuml
@startuml
start
:Pedido confirmado;
fork
  :ref: interacción "Notificar al cliente";
fork again
  :ref: interacción "Actualizar inventario";
end fork
:Completar registro del pedido;
stop
@enduml
```

Las dos ramas se ejecutan como flujos concurrentes en el modelo de actividad y el flujo continúa tras la sincronización. Esto no obliga a que la aplicación use dos hilos: describe la independencia lógica de las interacciones.

:::{plantuml}
:caption: Interacciones referenciadas en ramas concurrentes.
:label: fig-uml-interaccion-general-fork
:width: 75%

start
:Pedido confirmado;
fork
  :ref: interacción "Notificar al cliente";
fork again
  :ref: interacción "Actualizar inventario";
end fork
:Completar registro del pedido;
stop
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=dY6xDcJADAB7T2FljE8TRI9Ywfr3RxZ-O3IcCtZiBBZDCjXdNae7ZU-KPIbCCVDu3KQ5VrcuMaj5DN3jAYgluBcUSw6qVT5vw-nmKV0qBZJiVWFLnn4G0kpif7xLzYNUXhQo9mRLCvFpBraGZ65cfWzKSYHBq-wZjo0Vt3Nvhj19g4WtHUO_)

## Resumen

- La comunicación prioriza los enlaces entre objetos y etiqueta los mensajes con numeración jerárquica.
- La secuencia prioriza el orden temporal; la comunicación facilita ver la estructura de la colaboración.
- PlantUML permite representar participantes y enlaces con `object` y asociaciones dirigidas, agregando numeración y dirección en las etiquetas.
- La interacción general combina flujo de actividad y referencias a interacciones detalladas.
- Las referencias de los ejemplos son acciones etiquetadas como convención de PlantUML, no nodos UML especializados.

## Ejercicios

```{exercise}
:label: ex-uml-comunicacion-interaccion-1

Modelá una colaboración para iniciar sesión: `Usuario` envía credenciales a `Autenticador`; este consulta a `RepositorioUsuarios` y, si son válidas, avisa a `Sesion`. Usá numeración jerárquica, un mensaje condicional y explicá por qué puede servir más que una secuencia.
```

:::{solution} ex-uml-comunicacion-interaccion-1
:class: dropdown

Una respuesta posible:

```{code} plantuml
@startuml
object "usuario: Usuario" as Usuario
object "auth: Autenticador" as Auth
object "repo: RepositorioUsuarios" as Repo
object "sesion: Sesion" as Sesion
Usuario --> Auth : 1: iniciar(credenciales)
Auth --> Repo : 1.1: buscar(usuario)
Repo ..> Auth : 1.1.1: cuenta
Auth --> Sesion : 1.2: abrir() [credencialesValidas]
Auth --> Usuario : 2: informarResultado()
@enduml
```

La numeración muestra que la búsqueda y la apertura ocurren como parte del procesamiento del mensaje inicial. La comunicación resulta útil si interesa destacar que el autenticador está enlazado tanto con el repositorio como con la sesión; si el foco fuera el orden temporal preciso, una secuencia sería más directa.
:::

```{exercise}
:label: ex-uml-comunicacion-interaccion-2

Proponé un diagrama general de interacción para un envío: preparar paquete, elegir entrega urgente o estándar, y finalizar. Indicá qué referencias necesitarían diagramas de detalle y por qué el flujo general no alcanza para explicar todos los mensajes.
```

:::{solution} ex-uml-comunicacion-interaccion-2
:class: dropdown

Una solución posible en PlantUML:

```{code} plantuml
@startuml
start
:Preparar paquete;
if (¿Entrega urgente?) then (sí)
  :ref: interacción "Coordinar entrega urgente";
else (no)
  :ref: interacción "Coordinar entrega estándar";
endif
:Registrar despacho;
stop
@enduml
```

Las acciones `ref:` nombran las dos interacciones que detallan participantes y mensajes. El flujo general ordena la decisión y el cierre, pero no describe las llamadas, respuestas ni enlaces internos de cada modalidad.
:::

## Próximo paso

Para continuar el recorrido, conviene pasar al [índice de diagramas que no son UML](../no_uml/indice.md).
