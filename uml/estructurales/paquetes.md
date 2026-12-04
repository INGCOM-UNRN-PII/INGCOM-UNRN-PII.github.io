---
title: Diagramas de paquetes
description: Organización lógica y dependencias con paquetes UML y PlantUML.
---

(uml-paquetes)=
# Diagramas de paquetes

Cuando un modelo crece, agrupar sus elementos permite entender sus responsabilidades y sus dependencias sin leer cada clase. El diagrama de paquetes UML 2.5 muestra esa organización lógica, no las máquinas donde se ejecuta la aplicación.

:::{note} Hoja de ruta del capítulo
**Objetivo.** Leer y dibujar paquetes, sus contenidos y sus dependencias con PlantUML.

**Prerrequisitos.** Conocer clases, dependencias y declaraciones `package` e `import` de Java.

**Recorrido.** Se examinan cohesión y relaciones UML, luego un diseño en capas y las opciones de sintaxis.
:::

## Organización y dependencias

Un **paquete UML** agrupa elementos del modelo y define un espacio de nombres. Un paquete Java organiza tipos y nombres en código fuente; puede corresponder a un paquete UML, aunque no hay una correspondencia automática obligatoria. Por ejemplo, `ar.unrn.ventas.dominio` identifica un paquete Java; los puntos separan componentes del nombre, pero los subpaquetes Java no heredan automáticamente visibilidad de su paquete padre.

La **cohesión** de un paquete expresa cuánto se relacionan sus responsabilidades: conviene agrupar elementos que colaboran por una misma razón de cambio. La dependencia `A ..> B` se lee «A necesita a B». Una estructura acíclica evita que una cadena de dependencias vuelva al paquete inicial y facilita comprender y modificar las capas; no es una restricción general de UML.

UML distingue relaciones entre paquetes:

- `<<import>>`: incorpora miembros públicos del paquete destino al espacio de nombres del origen, sujetos a las reglas de resolución y visibilidad del modelo.
- `<<access>>`: permite al origen acceder a miembros públicos del destino sin incorporarlos como miembros públicos importados del origen.
- `<<merge>>`: combina el contenido del paquete destino con el del origen según las reglas de fusión UML; no significa simplemente que un paquete use al otro.

Estas relaciones no son sinónimos de una declaración `import` de Java. En particular, el `import` Java facilita referirse a tipos por su nombre simple; no fusiona paquetes ni cambia su visibilidad.

## Ejemplo: capas de una aplicación

En el dibujo, presentación utiliza dominio; persistencia también depende de dominio para implementar contratos definidos allí. Ninguna flecha vuelve desde dominio, de modo que el grafo no tiene ciclos. La dirección refleja dependencias del código, no necesariamente el sentido de cada llamada en ejecución.

```{code} plantuml
@startuml
package "Presentación" as presentacion {
  class Controlador
}
package "Dominio" as dominio {
  interface Repositorio
  class Pedido
}
package "Persistencia" as persistencia {
  class RepositorioSQL
}
presentacion ..> dominio : usa
persistencia ..> dominio : implementa contratos
RepositorioSQL ..|> Repositorio
@enduml
```

:::{plantuml}
:caption: Dependencias entre capas y realización de un contrato de dominio.
:label: fig-uml-paquetes-capas
:width: 90%

@startuml
package "Presentación" as presentacion {
  class Controlador
}
package "Dominio" as dominio {
  interface Repositorio
  class Pedido
}
package "Persistencia" as persistencia {
  class RepositorioSQL
}
presentacion ..> dominio : usa
persistencia ..> dominio : implementa contratos
RepositorioSQL ..|> Repositorio
@enduml
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=VY_BDcIwDEXvmcJigAzAoaoERw4FJrASgyySuIrTEzAVI7AYaiuV5GZ96z3932vBXKYYzIjugXeC3ZBJKRV0_P2kHaDCuCWS4GkAXEBVOEgqWQJ6yeb9548SObEspF_vBeJUKN_QEVxoFOUimWWTDeTZS-0ZKCtroeQY1xpVUNWobNfzaTbUda3tthZ7mBRNo2nfHMdAcWbBzeOwiJrWD9a-umZBT8lPMfwA)

Las llaves ubican las clases dentro de cada paquete. La flecha punteada con triángulo hueco representa que `RepositorioSQL` realiza la interfaz `Repositorio`; las otras flechas resumen dependencias entre paquetes. La ubicación física de las instancias corresponde a despliegue, no a este gráfico.

## Sintaxis de PlantUML

### Declaraciones, estilos y separadores

`package "Nombre" as alias { ... }` crea un paquete con contenido. `namespace Nombre { ... }` también agrupa elementos en un espacio de nombres; PlantUML trata paquetes y espacios de nombres de manera equivalente en los diagramas de clases recientes. Para referencias ambiguas, usá alias o nombres calificados.

La forma se puede elegir globalmente con `skinparam packageStyle rectangle` o por paquete mediante `<<Folder>>`, `<<Frame>>`, `<<Node>>`, `<<Database>>`, `<<Cloud>>` o `<<Rect>>`. Estos estereotipos son instrucciones gráficas de PlantUML en este contexto: no convierten un paquete UML en un nodo o una base de datos. El ejemplo usa `folder` como estilo general y variantes individuales para comparar los contornos.

```{code} plantuml
@startuml
skinparam packageStyle folder
package "Carpeta" as carpeta <<Folder>>
package "Marco" as marco <<Frame>>
package "Nodo" as nodo <<Node>>
package "Datos" as datos <<Database>>
package "Nube" as nube <<Cloud>>
package "Rectángulo" as rectangulo <<Rect>>
carpeta ..> marco : <<import>>
marco ..> nodo : <<access>>
nodo ..> datos : <<merge>>
@enduml
```

:::{plantuml}
:caption: Estilos gráficos de paquetes y relaciones etiquetadas.
:label: fig-uml-paquetes-estilos
:width: 100%

@startuml
skinparam packageStyle folder
package "Carpeta" as carpeta <<Folder>>
package "Marco" as marco <<Frame>>
package "Nodo" as nodo <<Node>>
package "Datos" as datos <<Database>>
package "Nube" as nube <<Cloud>>
package "Rectángulo" as rectangulo <<Rect>>
carpeta ..> marco : <<import>>
marco ..> nodo : <<access>>
nodo ..> datos : <<merge>>
@enduml
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=VY_BDcIwDEXvncJiAAZAVlQJxA0OMIGbmAqRNJWTHBiHWVgMOSmi3H78npzvPmWSXILv0uM-zSQUYCb7oJGv-ekZbtE7lm6ZwWZPMnOmDVAC2zIgHqtlzM87kdhYraBJHaHAa-UcXTOm6FQ4R_fHD5RjqoLTBIgHyjRQ-t9SBm5bysCAuPexuLVwYZvfr2ksvv0mbDPVJyAqNKb7XrLdmqXvDhDvYY6iuI0U1qrKyFpOyZiuThS1ksoCy6gde55cCf4D)

Las etiquetas junto a las flechas indican la relación que se pretende modelar; PlantUML no comprueba que se cumplan las reglas semánticas de importación, acceso o fusión.

`set separator ::` establece `::` como separador para nombres calificados; `set separator .` usa el punto, familiar en Java. Debe definirse antes de los nombres que se quiere interpretar con ese separador. Por ejemplo, el siguiente bloque crea la jerarquía `ventas` / `dominio` y conecta una clase interna con otra; `set separator ::` podría usarse en otro diagrama con `ventas::dominio::Pedido`.

```{code} plantuml
@startuml
set separator .
class ventas.dominio.Pedido
class ventas.persistencia.PedidoSQL
ventas.persistencia.PedidoSQL ..> ventas.dominio.Pedido : usa
@enduml
```

:::{plantuml}
:caption: Dependencia entre elementos internos mediante nombres calificados.
:label: fig-uml-paquetes-separador
:width: 85%

@startuml
set separator .
class ventas.dominio.Pedido
class ventas.persistencia.PedidoSQL
ventas.persistencia.PedidoSQL ..> ventas.dominio.Pedido : usa
@enduml
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=fcy7DYAwDEXRPlN4Ag9AgRiAAsQEFnFhKT_lOcxPQ4OEqM_VXeDSfeQUoE7QJl28duJwJgHo0uICjjVbscqbRov1bU07DK7lNHmCY1_DrxLz_P2miQYkLFriyOkG)

El separador organiza los nombres en el dibujo; no crea paquetes Java ni modifica código fuente. Una dependencia entre dos clases puede justificar una dependencia entre sus paquetes, pero el diagrama agregado no especifica por sí mismo qué clases participan.

## Resumen

- Los paquetes agrupan elementos y forman espacios de nombres; su organización es lógica.
- Cohesión y dependencias acíclicas son criterios de diseño, no una validación automática de UML.
- `<<import>>`, `<<access>>` y `<<merge>>` expresan relaciones diferentes; los estilos gráficos no cambian su semántica.

## Ejercicios

```{exercise}
:label: ex-uml-paquetes-ciclo

Presentación depende de dominio, dominio de persistencia y persistencia de presentación. Identificá el problema y proponé un cambio.
```

:::{solution} ex-uml-paquetes-ciclo
:class: dropdown

Las tres dependencias forman un ciclo. Una opción es definir en dominio una interfaz de repositorio e implementarla en persistencia: presentación y persistencia dependen de dominio, que deja de depender de persistencia.
:::

```{exercise}
:label: ex-uml-paquetes-import

¿Qué diferencia hay entre `<<merge>>` y un `import` Java?
```

:::{solution} ex-uml-paquetes-import
:class: dropdown

`<<merge>>` indica una fusión de contenido de paquetes en un modelo UML. Un `import` Java permite usar nombres simples para tipos accesibles; no fusiona paquetes.
:::

## Próximo paso

Continuá con [estructura compuesta](estructura_compuesta.md) para observar cómo colaboran las partes internas de un clasificador durante la ejecución.
