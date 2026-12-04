---
title: "Diagrama de tiempos"
description: "Lectura temporal de estados, duraciones y mensajes con UML y PlantUML."
---

(uml-tiempos)=
# Diagrama de tiempos

Un diagrama de tiempos (Timing Diagram) muestra cómo evolucionan uno o más valores o estados respecto de un eje temporal explícito. Es útil cuando el momento y la duración de una condición importan tanto como el orden de los mensajes: por ejemplo, en controladores, protocolos, dispositivos digitales y sistemas de tiempo real.

En UML 2.5, el diagrama permite expresar restricciones temporales y cambios de estado sobre líneas de vida. PlantUML ofrece varias formas de escribirlo; las líneas de texto son una notación de modelado, no una medición automática del comportamiento de un sistema.

:::{tip} Objetivos de Aprendizaje

Al finalizar este capítulo, se espera que puedas:

1. Interpretar estados y valores sobre un eje temporal.
2. Distinguir una marca de tiempo, una duración y una restricción temporal.
3. Leer y escribir diagramas de tiempos de PlantUML.
4. Reconocer usos de estos diagramas en sistemas en tiempo real y protocolos.
:::

:::{note} Hoja de ruta del capítulo

**Prerrequisitos.** Conviene conocer estados y transiciones UML, mensajes entre objetos y unidades de tiempo.

**Desarrollo.** Se comienza por la lectura conceptual del eje temporal y las restricciones; luego se recorren las variantes de líneas de vida, marcas, cambios de valor, mensajes, intervalos destacados, escala y notas de PlantUML.
:::

## Qué comunica un diagrama de tiempos

### Eje temporal y líneas de vida

El eje temporal hace explícita la relación entre una señal y el tiempo. Cada línea de vida sigue a un participante —un objeto, componente, dispositivo o variable— y cambia de estado o valor en instantes determinados. En una lectura habitual, el tiempo avanza de izquierda a derecha; por eso una secuencia vertical de mensajes no es el foco principal.

Una línea puede representar estados simbólicos, como `Libre` y `Ocupado`, o valores, como el nivel de una señal eléctrica. Varias líneas alineadas permiten comparar sincronización, latencia y solapamiento. La línea de tiempo puede ser absoluta (medida desde un origen común) o relativa (duraciones desde un punto anterior).

### Marcas, restricciones y duración

Una **marca de tiempo** fija un instante para un cambio o evento. Un intervalo expresa cuánto tiempo separa dos instantes. Una **restricción temporal** establece un límite permitido o esperado, por ejemplo, que una respuesta llegue en no más de 150 ms. El diagrama puede así mostrar no solo “qué ocurre después”, sino también “cuánto puede tardar”.

Las restricciones son importantes en sistemas de tiempo real, donde la corrección depende tanto del resultado como del plazo. También ayudan a analizar timeouts: si una respuesta no aparece dentro del intervalo establecido, se activa una alternativa como reintentar o declarar la conexión fallida.

### Protocolos, señales digitales y relojes

En un protocolo de comunicación se pueden comparar el instante de solicitud, el de respuesta y el límite de espera. En una señal digital, la línea puede tomar niveles discretos como `0` y `1`; una sucesión de cambios permite observar pulsos y sincronización. Una línea de reloj puede usarse como referencia periódica para interpretar cuándo se muestrean los datos.

El diagrama es una abstracción. La forma de onda dibujada no demuestra por sí misma que el hardware o el software cumpla las restricciones; para verificarlo hacen falta requisitos precisos, medidas o análisis adicional.

## Sintaxis de PlantUML para diagramas de tiempos

La directiva `timing` crea una línea temporal para una variable. PlantUML admite representaciones `robust`, `concise`, `binary`, `clock` y `analog`, que determinan cómo se dibujan sus valores. A continuación cada fuente se muestra como código y como diagrama renderizado; las etiquetas de figura son únicas para poder referenciarlas.

### Participantes y representaciones

Las líneas temporales se declaran con `robust "nombre" as alias`, `concise "nombre" as alias`, `binary "nombre" as alias`, `clock "nombre" as alias with period N` o `analog "nombre" as alias`. El alias es el identificador que se usa en los cambios de valor. `robust` deja más espacio a los estados; `concise` los compacta; `binary` representa niveles binarios; `clock` genera pulsos periódicos según `with period`; `analog` acepta valores numéricos continuos.

```{code} plantuml
@startuml
robust "Controlador" as C
concise "Canal de datos" as D
binary "Señal de listo" as R
clock "Reloj" as CLK with period 50
analog "Temperatura" as T
@0
C is Inactivo
D is Libre
R is 0
T is 20
@50
C is Activo
D is Ocupado
R is 1
T is 25
@enduml
```

Este bloque presenta los cinco tipos de participante con un cambio de estado en el instante 50. Por sí solo no fija una escala de unidades: esa información se aclara en el modelo, las etiquetas y las restricciones que se agregan.

:::{plantuml}
:caption: Tipos de líneas de vida de un diagrama de tiempos.
:label: fig-uml-tiempos-participantes
:width: 75%

robust "Controlador" as C
concise "Canal de datos" as D
binary "Señal de listo" as R
clock "Reloj" as CLK with period 50
analog "Temperatura" as T
@0
C is Inactivo
D is Libre
R is 0
T is 20
@50
C is Activo
D is Ocupado
R is 1
T is 25
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=TYxNasMwEIX3c4pBJ3AL3rs4m9BAwPEFxtLQqJU1ZjRK6bF6hl6s-GeR1XuP7-N1xUitzglUploMXS_ZVBIFUYdUsAcv2cfC6HrKlDAwBjIpGz3BFDPpD7ob__3uNMVistEBfBL_hW7gJJ_73eUdv6PdcWGNErBtYH2VD3QjzwsrWVXa1BG6BnqMBc-ZvMWHwGldlzgpw7DWBsY1Xhvo2sN9ezKvvi4UZHdfDreFjnOoc_oH)

### Marcas absolutas, relativas y cambios de estado

`@0`, `@100` y `@+50` anotan instantes: los valores absolutos se miden desde el origen temporal y `@+50` desplaza 50 unidades desde la última marca. La unidad depende de la convención adoptada y debe indicarse; si se trata de milisegundos, es útil escribirlo en la nota o en las restricciones. `is` asigna un valor o estado a una línea en un instante.

```{code} plantuml
@startuml
robust "Solicitud" as S
@0
S is Inactiva
@100
S is Recibida
@+50
S is Procesando
@250
S is Completa
@enduml
```

El ejemplo muestra una transición en el instante 100, otra 50 unidades después y un estado final en 250. Como PlantUML no conoce el dominio de las unidades, la interpretación de 100 y 50 debe documentarse junto con el diagrama.

:::{plantuml}
:caption: Estados de una solicitud en instantes absolutos y relativos.
:label: fig-uml-tiempos-instantes
:width: 70%

robust "Solicitud" as S
@0
S is Inactiva
@100
S is Recibida
@+50
S is Procesando
@250
S is Completa
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=NcgxDoMwDADA3a-wWLsAErulTt0QeYFJMlhK4ip2eD8L3Hhkzt1HLdD1HOY4BS0SxUeakA0D0AwBxfDXOLpcDLTMTx05yimJgT7bU3vXmI1bUqD1za_Wf8nOQLmlUcsN)

### Duraciones, intervalos y mensajes entre líneas

Una restricción de duración relaciona dos instantes con `<->`. La expresión `@100 <-> @250 : {max 150ms}` describe el máximo permitido para el intervalo. Un mensaje entre líneas puede anotarse con `A@100 -> B@150 : solicitud`, haciendo visible que se envía en el tiempo 100 y llega al otro participante en el tiempo 150. La diferencia sugiere latencia de transporte; no debe confundirse con la duración total de una operación.

```{code} plantuml
@startuml
robust "Cliente" as A
robust "Servidor" as B
@0
A is Esperando
B is Disponible
A@100 -> B@150 : solicitud
@100 <-> @250 : {max 150ms}
@150
B is Procesando
@250
B is Respondido
A is Recibida
@enduml
```

La petición parte en 100 y alcanza al servidor en 150. El servidor responde en 250, por lo que la restricción entre 100 y 250 establece un máximo de 150 ms. El ejemplo usa marcas en milisegundos por la unidad explicitada en la restricción; en un sistema real habría que definir también el origen de medición.

:::{plantuml}
:caption: Mensaje, latencia y límite de respuesta.
:label: fig-uml-tiempos-protocolo
:width: 85%

robust "Cliente" as A
robust "Servidor" as B
@0
A is Esperando
B is Disponible
A@100 -> B@150 : solicitud
@100 <-> @250 : {max 150ms}
@150
B is Procesando
@250
B is Respondido
A is Recibida
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=PY3BCsIwEETv-xVL74VU6EWkpFXvUr8gbfawkDQlm4gg_rskBY_z5jGjJZmYsncQw5IlYXN1TFuiBo3g-KdPii-2IVY8gVYwIgveZadoNhtgKvHGsoeNF0cw6k4pbAecdNcrPKMExyunbKE2l3ZAfarNx5s3dr3y8oUiH1uPGFaSul28A85UDizbcPzPtPLC1oCmzWbvfg)

### Intervalos destacados, escala y notas

`highlight` resalta un rango temporal y puede incluir una descripción del intervalo. `scale` ajusta la escala de la representación, por ejemplo `scale 100 as 100 pixels`; conviene usarla para facilitar la lectura, no para ocultar restricciones. Las notas (`note`, `hnote` o `note top`) agregan contexto al gráfico. La sintaxis exacta de una nota depende de su orientación y de la línea a la que se asocia.

```{code} plantuml
@startuml
robust "Sensor" as S
binary "Alarma" as A
scale 100 as 100 pixels
@0
S is Estable
A is 0
@100
S is UmbralSuperado
A is 1
note top of S : El eje se mide en ms
@100 <-> @250 : {respuesta esperada}
highlight 100 to 250 #LightYellow : ventana de respuesta
@250
S is Estable
A is 0
@enduml
```

El resaltado (`highlight 100 to 250`, sin el prefijo `@`) señala la ventana durante la cual se espera respuesta; no reemplaza la restricción temporal. La nota fija la unidad temporal para que la lectura no dependa de una suposición del lector. La escala cambia la disposición gráfica, no el valor temporal del modelo.

:::{plantuml}
:caption: Señal digital y ventana temporal resaltada.
:label: fig-uml-tiempos-highlight
:width: 90%

robust "Sensor" as S
binary "Alarma" as A
scale 100 as 100 pixels
@0
S is Estable
A is 0
@100
S is UmbralSuperado
A is 1
note top of S : El eje se mide en ms
@100 <-> @250 : {respuesta esperada}
highlight 100 to 250 #LightYellow : ventana de respuesta
@250
S is Estable
A is 0
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=bY47S8VAEIX7-RWHWAsbwSaIJMXtbrdYWE7MeLMyuxt2Nj4Q_7tsFCurw3nwcUarXOoelUqed6vovCTLpQMbPM0hcflANymXyEc4kT2xCnrnmm2yhXdRo9GRRzCcrPKsQlMzjsbe_RYPcS6sft-k8JJ_-p5SroKaN-RneAw4KeRFYIIYFoEkRDsguLu-x3hz6zDgs4htu1hliB08_qI1XFYNl7Uer2pG216dW_IoqvkNA14lVU6MRfCHoAb9_7ukZY_6DQ)

### Reloj y señal analógica

Un participante `clock` declarado con `with period N` genera automáticamente una señal periódica de referencia, mientras que `analog` muestra valores numéricos a lo largo del tiempo. La elección de forma depende de qué pregunta se quiere contestar: pulsos de sincronización, cambios discretos o evolución de una magnitud.

```{code} plantuml
@startuml
clock "Reloj de muestreo" as CLK with period 50
analog "Temperatura" as T
@0
T is 20
@50
T is 22
@100
T is 24
@150
T is 23
@200
T is 21
@enduml
```

El reloj alterna niveles automáticamente cada 50 unidades y la temperatura cambia en cada marca. La escala representa el tiempo elegido por quien modela; una gráfica de este tipo no indica por sí misma la precisión o frecuencia real del sensor.

:::{plantuml}
:caption: Referencia de reloj y evolución analógica.
:label: fig-uml-tiempos-reloj-analogico
:width: 75%

clock "Reloj de muestreo" as CLK with period 50
analog "Temperatura" as T
@0
T is 20
@50
T is 22
@100
T is 24
@150
T is 23
@200
T is 21
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=PYrNCsIwEAbv-xQfeYIk2vuCRz1JX2BpFo0mTckPfX1BaG8zzHDrUvvIiZZUli_MU1P5ICjy0NarFgNpuD3u2GN_Y9MaS8BkSVZJ5QUza960Sh9V_utMbGlGbPCWeDrYEzt7yJXYneVC7M_iiHUNI6cf)

## Resumen

- Un diagrama de tiempos alinea los cambios de estado o valor con un eje temporal explícito.
- Las marcas señalan instantes; los intervalos y restricciones expresan duraciones o límites.
- Es útil para protocolos, timeouts, señales digitales, relojes y sistemas en tiempo real.
- PlantUML incluye líneas `robust`, `concise`, `binary`, `clock` y `analog`; las unidades y el origen del tiempo deben quedar claros.
- `highlight`, `scale` y las notas mejoran la lectura, pero no sustituyen la semántica temporal del requisito.

## Ejercicios

```{exercise}
:label: ex-uml-tiempos-1

Modelá un sensor que detecta un umbral en 40 ms, activa una alarma 10 ms más tarde y debe recibir confirmación antes de los 90 ms. Indicá la unidad y explicá qué intervalo limita la restricción.
```

:::{solution} ex-uml-tiempos-1
:class: dropdown

Una posibilidad, con el tiempo en milisegundos:

```{code} plantuml
@startuml
robust "Sensor" as S
binary "Alarma" as A
robust "Controlador" as C
@0
S is Estable
A is 0
C is Disponible
@40
S is UmbralSuperado
@50
A is 1
C is RecibioAlarma
@40 <-> @90 : {max 50ms para confirmar}
@90
C is Confirmado
note top of S : Marcas expresadas en ms
@enduml
```

La detección sucede en 40 ms y la activación de la alarma en 50 ms. El límite de 50 ms cubre el intervalo entre la detección y la confirmación en 90 ms; la nota declara la unidad.
:::

```{exercise}
:label: ex-uml-tiempos-2

En una línea de protocolo, una solicitud sale en `@200` y llega en `@230`. La respuesta debe llegar al cliente antes de `@400`. Explicá la diferencia entre la latencia de ida y el límite de respuesta, y proponé qué evento podría disparar un timeout.
```

:::{solution} ex-uml-tiempos-2
:class: dropdown

La latencia de ida es 30 unidades, entre el envío y la recepción de la solicitud. El límite de respuesta mide desde el origen temporal que determine el requisito —por ejemplo, el envío en 200— hasta la recepción de la respuesta en 400; no es la misma duración. Si no llega una respuesta antes del vencimiento, el evento `timeout` puede activar una transición a `SinRespuesta` o iniciar un reintento.
:::

## Próximo paso

Para analizar la organización de objetos y el flujo de interacciones, conviene seguir con [comunicación e interacción](comunicacion_e_interaccion.md).
