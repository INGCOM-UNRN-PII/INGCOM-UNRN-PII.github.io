---
title: Diagramas de objetos
description: Instantáneas de instancias y referencias con UML y PlantUML.
---

(uml-objetos)=
# Diagramas de objetos

Un diagrama de objetos muestra una **instantánea** de instancias y enlaces en un momento de ejecución. Complementa el diagrama de clases: este describe qué estructuras son posibles; la instantánea muestra una configuración concreta entre muchas posibles.

:::{note} Hoja de ruta del capítulo
**Objetivo.** Leer y representar objetos, valores y enlaces, y usar una instantánea para razonar sobre referencias Java.

**Prerrequisitos.** Clases, objetos, referencias y asociaciones de {ref}`uml-clases`.

**Recorrido.** Se distinguen instancias y enlaces, y luego se construyen ejemplos con `object` y `map`.
:::

## Instancias, valores y enlaces

Una clase define un tipo; un objeto es una instancia con identidad propia. En UML, `ana: Persona` identifica una instancia llamada `ana` de la clase `Persona`; el nombre subrayado es la notación habitual. Un objeto anónimo puede escribirse `: Persona`. Dos objetos de la misma clase pueden tener valores iguales y seguir siendo instancias distintas.

Los compartimentos contienen **slots**: cada slot vincula una propiedad del clasificador con un valor de esa instancia. `nombre = "Ana"` describe el valor de `nombre` en ese momento; no declara un atributo para todas las personas. Un enlace es una conexión concreta entre instancias, mientras que una asociación describe una relación posible entre sus tipos. La multiplicidad de la asociación permite evaluar si la instantánea es válida, siempre que se incluyan todos los enlaces pertinentes.

En Java, una variable de referencia puede apuntar a un objeto o contener `null`. El diagrama es una abstracción: no muestra necesariamente direcciones físicas, todas las variables locales ni el estado de toda la máquina virtual.

## Objetos y referencias en PlantUML

`object` declara una instancia; `as` le asigna un alias sin espacios para usarlo en las relaciones. Entre llaves se escriben los slots. Una línea `--` conecta objetos y `-->` agrega una punta para destacar la dirección de navegación. La etiqueta después de `:` puede nombrar el rol de la referencia.

El ejemplo representa dos nodos de una lista enlazada. `primero` referencia a `segundo`, cuyo `siguiente` es `null`. La flecha no es un lazo de ejecución: representa una referencia en la instantánea.

```{code} plantuml
object "primero: Nodo" as primero {
  valor = 10
}
object "segundo: Nodo" as segundo {
  valor = 20
  siguiente = null
}
primero --> segundo : siguiente
```

:::{plantuml}
:caption: Dos nodos y la referencia siguiente.
:label: fig-uml-objetos-lista
:width: 75%

object "primero: Nodo" as primero {
  valor = 10
}
object "segundo: Nodo" as segundo {
  valor = 20
  siguiente = null
}
primero --> segundo : siguiente
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=Vcw7DoMwEIThfk8xokciKZGIOAF3cOIVcrT2ItubJuLuNDyS9td8M5bqcrUopM83vyqaJYfIWXtM6rWBK9gLvgR8nGjGgFtH60kKz5b8L9nLH7l3BJQwW-BUGQOSidBKx33bPk7XX0MaOXmLsgE)

En Java, si `Nodo` tiene campos `valor` y `siguiente`, la línea puede representar el valor de `primero.siguiente`; no copia el segundo nodo. Para depurar una lista, compará cada enlace con el recorrido esperado y revisá si termina en `null` o forma un ciclo accidental. En árboles, examiná hijos y padres; en grafos, buscá referencias compartidas y ciclos, que pueden ser válidos según el modelo.

El siguiente ejemplo muestra dos referencias hacia el mismo objeto. Cambiar el nombre de `ana` se observaría desde ambas inscripciones, porque el destino tiene una sola identidad; los valores de los slots no crean copias.

```{code} plantuml
object "ana: Persona" as ana {
  nombre = "Ana"
}
object "i1: Inscripcion" as i1 {
  curso = "Java"
}
object "i2: Inscripcion" as i2 {
  curso = "UML"
}
i1 --> ana : estudiante
i2 --> ana : estudiante
```

:::{plantuml}
:caption: Dos inscripciones comparten una instancia de Persona.
:label: fig-uml-objetos-referencia-compartida
:width: 80%

object "ana: Persona" as ana {
  nombre = "Ana"
}
object "i1: Inscripcion" as i1 {
  curso = "Java"
}
object "i2: Inscripcion" as i2 {
  curso = "UML"
}
i1 --> ana : estudiante
i2 --> ana : estudiante
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=bc6xCsIwEIDhPU9xZO-QjAGljoqCiw9wTW84aS6SS1zEd5dmEApdf_jgH7ViqS0tJk9PihUsCga4U9EsaAEVUBA-BkBymgrBAexJ0JrvX7ALcBaNhV-Rs3TErpvYiuaVXPC9NX7H-K153K4rYQfDcOwbAUhrmxmlkmG_30eSuaXlBw)

## Mapas y enlaces a campos

PlantUML permite `map` para representar entradas `clave => valor` y usar `::` para conectar una entrada concreta. Es una notación de la herramienta para visualizar estructuras; no sustituye la definición formal de un objeto UML ni exige que el programa use exactamente `java.util.Map`.

En el ejemplo, la entrada `ana` apunta a la persona representada por el alias `persona`; `legajo` muestra un valor directamente. El identificador de la entrada, no el texto del valor, aparece después de `::`.

```{code} plantuml
map agenda {
  ana => Persona
  legajo => 42
}
object "ana: Persona" as persona {
  nombre = "Ana"
}
agenda::ana --> persona
```

:::{plantuml}
:caption: Una entrada de mapa enlazada con su objeto.
:label: fig-uml-objetos-mapa
:width: 75%

map agenda {
  ana => Persona
  legajo => 42
}
object "ana: Persona" as persona {
  nombre = "Ana"
}
agenda::ana --> persona
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=NY1BCoQwEATv84omdy-yp4Di_sAvtDoIkkwkiafFv4sr3pqiqB5KZa5HDBK5g6vaQvwEoBFdj1FzSUYBgq7c0s0-rZySpk3nCkejfy0HFuzP_kcsxSkrOriv0ckpz4H3d71p-leWQW05YrgA)

La representación mezcla una referencia a un objeto con un valor ilustrativo. Un mapa Java real debe declarar tipos de clave y valor compatibles con las entradas elegidas; el dibujo no comprueba esa declaración.

## Cuándo usarlo y errores comunes

Usá una instantánea para revisar un caso de prueba, un estado inesperado durante la depuración o un ejemplo concreto de una asociación compleja. Identificá el momento observado y aclará si la vista omite objetos o enlaces: una ausencia en el dibujo no prueba que una referencia sea `null`.

No confundas `Persona` con `ana: Persona`, ni una asociación entre clases con un enlace entre objetos. Tampoco supongas que dos cajas con el mismo contenido son el mismo objeto: la identidad se representa mediante la instancia y sus enlaces, no mediante la igualdad de sus valores.

## Resumen

Una instantánea registra instancias, slots y enlaces concretos. `object` representa objetos; `map` ayuda a mostrar entradas y referencias desde un campo. La vista permite razonar sobre estado y aliasing, pero no describe todos los estados posibles.

## Ejercicios

```{exercise}
:label: ex-uml-objetos-arbol

Dibujá una raíz con valor 8, un hijo izquierdo con valor 3 y ningún hijo derecho. Indicá qué representa cada enlace.
```

:::{solution} ex-uml-objetos-arbol
:class: dropdown

Una solución declara `object "raiz: Nodo" as raiz` y `object "hijo: Nodo" as hijo`, con slots `valor = 8` y `valor = 3`. La relación `raiz --> hijo : izquierdo` representa la referencia al hijo; un slot `derecho = null` en `raiz` documenta la ausencia del otro hijo.
:::

```{exercise}
:label: ex-uml-objetos-identidad

Dos variables apuntan a un mismo objeto cuyo nombre es «Ana». ¿Cuántas cajas de objeto necesitás y por qué?
```

:::{solution} ex-uml-objetos-identidad
:class: dropdown

Una sola caja representa la instancia. Las dos referencias pueden dibujarse hacia ella desde los objetos o estructuras que las contienen; tener dos referencias no crea dos instancias.
:::

## Próximo paso

En [diagramas de componentes](componentes.md) vas a cambiar de escala: de objetos individuales a módulos que ofrecen y requieren servicios.
