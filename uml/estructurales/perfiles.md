---
title: Diagramas de perfiles
description: Extensión ligera de UML mediante perfiles y estereotipos en PlantUML.
---

(uml-perfiles)=
# Diagramas de perfiles

Un modelo UML puede necesitar vocabulario propio de una tecnología o de un dominio, sin reemplazar el lenguaje completo. Los perfiles de UML 2.5 permiten adaptar elementos existentes mediante una extensión ligera y explícita.

:::{note} Hoja de ruta del capítulo
**Objetivo.** Distinguir perfiles, estereotipos, metaclases, propiedades y restricciones, y representarlos con PlantUML.

**Prerrequisitos.** Conocer clases, paquetes, atributos y relaciones UML.

**Recorrido.** Se explica la extensión del metamodelo, se crea un perfil de ejemplo y se aplican sus estereotipos a un modelo.
:::

## Extensibilidad ligera

El **metamodelo UML** define los tipos de elementos con los que se construyen modelos, como `Class` y `Property`. Una **metaclase** es uno de esos tipos; por ejemplo, `Class` describe qué es una clase UML, mientras que `Pedido` puede ser una clase de un modelo de aplicación.

Un **perfil** es un paquete especializado que agrupa extensiones para un propósito. Se identifica con `<<profile>>`. Un **estereotipo**, identificado con `<<stereotype>>`, extiende una o más metaclases y permite clasificar elementos del modelo con significado adicional. La extensión no cambia la definición original de la metaclase ni introduce libremente cualquier concepto nuevo en UML.

La relación de **extensión** vincula el estereotipo con la metaclase extendida. En notación UML se usa una línea con punta triangular rellena hacia la metaclase. Al aplicar el estereotipo a un elemento compatible, se agrega una instancia de esa extensión al elemento base. No corresponde aplicar un estereotipo que extiende `Class` a una asociación, salvo que también extienda su metaclase.

Los atributos de un estereotipo definen propiedades adicionales. Sus valores en una aplicación concreta se conocen como **valores etiquetados**: por ejemplo, `tabla = "pedidos"`. Una **restricción**, escrita entre llaves o en una nota, expresa una condición que debe cumplir el modelo, como que el nombre de tabla no esté vacío. Ni el dibujo ni PlantUML hacen cumplir automáticamente esa condición.

### Aplicaciones habituales

Un perfil para Java/JPA puede marcar una clase persistente y documentar su tabla, de manera relacionada con anotaciones como `@Entity` y `@Table`. Un perfil REST puede identificar recursos y rutas; uno de dominio puede distinguir agregados o entidades. Estos ejemplos son convenciones de modelado: no generan anotaciones Java, rutas HTTP ni código por sí solos.

## Definición y aplicación de un perfil

El perfil de ejemplo extiende la metaclase `Class` con `Persistente`, que tiene una propiedad `tabla`. El modelo aplica el perfil y marca `Pedido` como persistente. El valor y la restricción se muestran en notas para que la información quede legible.

```{code} plantuml
@startuml
package "Persistencia" as perfil <<profile>> {
  class "Class" as metaclase <<metaclass>>
  class "Persistente" as estereotipo <<stereotype>> {
    tabla : String
  }
  estereotipo --|> metaclase : extensión
  note right of estereotipo
    {tabla no está vacía}
  end note
}
package "Modelo de ventas" as modelo {
  class Pedido <<Persistente>>
  note right of Pedido
    tabla = "pedidos"
  end note
}
modelo ..> perfil : <<apply>>
@enduml
```

:::{plantuml}
:caption: Perfil de persistencia aplicado a un modelo de ventas.
:label: fig-uml-perfiles-persistencia
:width: 90%

@startuml
package "Persistencia" as perfil <<profile>> {
  class "Class" as metaclase <<metaclass>>
  class "Persistente" as estereotipo <<stereotype>> {
    tabla : String
  }
  estereotipo --|> metaclase : extensión
  note right of estereotipo
    {tabla no está vacía}
  end note
}
package "Modelo de ventas" as modelo {
  class Pedido <<Persistente>>
  note right of Pedido
    tabla = "pedidos"
  end note
}
modelo ..> perfil : <<apply>>
@enduml
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=VVFBbsMgELzzipHvyQMsiiL1XClSX7A1GxcVA4JN1CjNY_qAnvqEfKwycWr7BAw7M8ywK0JZjoNXiboP6hnNnnNxRTh0jhpQQeJ8cB5apxwPzrMxuCig81QKmudxqXMDC40gQ-vHvhgzj_4rC1cCF-HMUVyK0Ho6nNPDABB684QWr5Jd6BVwVVixNpsvs_BtwZ_Cobjbb1BAiMLIrn8XxMOSV8Uvd_UQx5vbN07U3X6oOgRbueo6t_ISLfsIyzhxEJoS38G5jT1bZ8cwi6i1gfVT7mOLiE9oUsVKs_afHLZb8_iGFlpTSv5sjNpxsMfB_wE)

La flecha `<<apply>>` va del paquete que utiliza el perfil hacia el perfil. La flecha de `Persistente` hacia `Class` usa un triángulo hueco de generalización como **aproximación gráfica**: la extensión UML normativa lleva triángulo relleno. La etiqueta «extensión» evita confundir la intención con una generalización real; para una notación normativa exacta se necesita una herramienta o representación que ofrezca esa punta.

## Sintaxis de PlantUML

Para representar un perfil, `package "Nombre" as alias <<profile>> { ... }` agrupa sus definiciones. `class "Class" as c <<metaclass>>` identifica la metaclase UML y `class "Nombre" as s <<stereotype>> { ... }` define el estereotipo. Sus atributos se escriben en el cuerpo como `nombre : Tipo`; son propiedades del estereotipo, no atributos agregados automáticamente a cada clase Java.

`s --|> c : extensión` dibuja la aproximación de extensión ya explicada; el alias de la metaclase queda en el extremo de la punta. `modelo ..> perfil : <<apply>>` dibuja la aplicación del perfil. Para aplicar el estereotipo a una clase, `class Pedido <<Persistente>>` muestra su nombre entre ángulos. `note right of Pedido` ... `end note` permite mostrar valores concretos; una nota junto al estereotipo puede contener restricciones entre llaves.

El segundo ejemplo adapta el vocabulario a REST. El atributo `ruta` pertenece al estereotipo; la nota de `RecursoPedidos` registra su valor. La restricción es una regla del perfil, no una ruta creada por el diagrama.

```{code} plantuml
@startuml
package "Perfil REST" as rest <<profile>> {
  class "Class" as claseUML <<metaclass>>
  class "Recurso" as recurso <<stereotype>> {
    ruta : String
  }
  recurso --|> claseUML : extensión
  note right of recurso
    {ruta comienza con /}
  end note
}
package "API" as api {
  class RecursoPedidos <<Recurso>>
  note right of RecursoPedidos
    ruta = "/pedidos"
  end note
}
api ..> rest : <<apply>>
@enduml
```

:::{plantuml}
:caption: Estereotipo de recurso REST y valor de su ruta.
:label: fig-uml-perfiles-rest
:width: 90%

@startuml
package "Perfil REST" as rest <<profile>> {
  class "Class" as claseUML <<metaclass>>
  class "Recurso" as recurso <<stereotype>> {
    ruta : String
  }
  recurso --|> claseUML : extensión
  note right of recurso
    {ruta comienza con /}
  end note
}
package "API" as api {
  class RecursoPedidos <<Recurso>>
  note right of RecursoPedidos
    ruta = "/pedidos"
  end note
}
api ..> rest : <<apply>>
@enduml
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=VVBLasMwEN3rFA_vk-yNKlJKF4UUTNIeQNhjV1SWhDSGfJpT9Qi9WLHi1PVKw5v3madtYh156K0Iuv7UHaGoKLbGYv98eCugEyIlhpQh-tZYUgoXAdRWp4TiaXwyawTo_XUHKXtinfdKzcw91UNMfnLMM6RMTJE8n8LdF4gDa5Q4cDSuE8BV4E-wWn2pOakEHZlcMj_fTgDOMyGa7oPh27skW16yZ-17Q-48Dg6b0ZZck1XiOrd_rF7yjTqYf0Wn6ytqTOMTpJyA3HAZvKTOlR5QbMINLJbZY9R6rW4fXUJKHYI9KSW25Jqht78)

El perfil describe la extensión; el paquete API la aplica; `RecursoPedidos` recibe el estereotipo. Mantener separados esos niveles evita confundir la definición de una propiedad con su valor concreto.

## Resumen

- Un perfil agrupa estereotipos que extienden metaclases UML sin modificar el metamodelo original.
- Los atributos del estereotipo definen propiedades; sus valores etiquetados y restricciones describen aplicaciones concretas.
- PlantUML permite documentar el perfil y su aplicación, pero la flecha hueca del ejemplo aproxima la extensión y no valida sus reglas.

## Ejercicios

```{exercise}
:label: ex-uml-perfiles-niveles

En el ejemplo REST, identificá la metaclase, el estereotipo, la clase del modelo y un valor etiquetado.
```

:::{solution} ex-uml-perfiles-niveles
:class: dropdown

La metaclase es `Class`; el estereotipo es `Recurso`; la clase del modelo es `RecursoPedidos`; el valor etiquetado es `ruta = "/pedidos"`.
:::

```{exercise}
:label: ex-uml-perfiles-aplicacion

Un perfil define `Persistente` únicamente para `Class`. ¿Alcanza con escribir `<<Persistente>>` sobre una asociación para aplicarlo correctamente?
```

:::{solution} ex-uml-perfiles-aplicacion
:class: dropdown

No. El estereotipo debe extender una metaclase compatible con el elemento al que se aplica. Una asociación no es una instancia de la metaclase `Class`; habría que definir una extensión adecuada para ella.
:::

## Próximo paso

Continuá con el [índice de diagramas de comportamiento](../comportamiento/indice.md) para modelar interacciones y cambios a lo largo del tiempo.
