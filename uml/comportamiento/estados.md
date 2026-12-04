---
title: "Diagrama de máquina de estados"
description: "Estados, transiciones y comportamiento reactivo con UML y PlantUML."
---

(uml-estados)=
# Diagrama de máquina de estados

Una máquina de estados describe cómo cambia un objeto o sistema en respuesta a eventos. A diferencia de un diagrama de actividad, que pone el foco en el flujo de trabajo, este diagrama pone el foco en el estado vigente y en las reglas que habilitan cada cambio. Sirve para modelar desde el ciclo de vida de una solicitud hasta el control de un dispositivo.

En este capítulo se presenta la notación de máquina de estados de UML 2.5 y una forma de expresarla con PlantUML. Los ejemplos son modelos: las decisiones del diagrama deben coincidir con las reglas del dominio que se esté estudiando.

:::{tip} Objetivos de Aprendizaje

Al finalizar este capítulo, se espera que puedas:

1. Interpretar estados, eventos, guardas y acciones de transición.
2. Distinguir estados compuestos, regiones concurrentes y pseudoestados.
3. Escribir y leer diagramas de máquina de estados con PlantUML.
4. Relacionar el modelo con una implementación posible del patrón State en Java.
:::

:::{note} Hoja de ruta del capítulo

**Prerrequisitos.** Conviene conocer objetos, métodos y relaciones de UML, además de tener una noción de encapsulamiento y polimorfismo en Java.

**Desarrollo.** Primero se estudian los elementos semánticos de UML; después se recorre la sintaxis de PlantUML mediante un ciclo de solicitud y un proceso con subestados y concurrencia.
:::

## Elementos de una máquina de estados

### Estado, evento y transición

Un **estado** representa una situación durante la cual se cumple una condición relevante para el comportamiento del sistema. Por ejemplo, una solicitud puede estar `Borrador`, `Enviada` o `Aprobada`. El estado no es necesariamente un valor guardado con ese nombre: es una abstracción que permite decidir qué respuestas son válidas.

Un **evento** es algo observable que puede disparar una transición: una llamada a una operación, la recepción de una señal, el vencimiento de un tiempo o el cambio de una condición. Una **transición** conecta un estado de origen con uno de destino y establece en qué circunstancias ocurre. En UML, su forma conceptual es:

`evento [guarda] / acción`

El evento es opcional; la **guarda** es una condición booleana que debe ser verdadera para habilitar la transición; la **acción** es un efecto puntual asociado al cambio. La guarda no produce efectos secundarios: si hay una operación que modifica datos, corresponde modelarla como acción, no como condición. Si varias transiciones con el mismo evento salen del estado, sus guardas deben permitir decidir cuál se toma sin ambigüedad.

Una transición sin evento puede completarse automáticamente cuando el estado de origen termina su actividad. No se debe confundir ese avance automático con una decisión tomada por una persona usuaria.

### Acciones de transición y acciones internas

Las acciones `entry`, `do` y `exit` tienen alcances distintos:

- `entry / acción` se ejecuta al entrar en el estado.
- `do / actividad` representa un comportamiento que permanece activo mientras el estado está vigente; puede finalizar, ser interrumpido o producir eventos.
- `exit / acción` se ejecuta al abandonar el estado.

Una acción de transición ocurre durante un cambio específico, luego de que se dispara el evento y se satisface la guarda. Una acción interna responde a un evento sin abandonar el estado. Por ejemplo, `reintentar / registrarIntento()` podría ser una transición de `Esperando`; `entry / iniciarReloj()` se ejecutaría cada vez que se entra a ese estado.

### Estados compuestos y subestados

Un **estado compuesto** contiene una máquina de estados anidada. Sus **subestados** refinan una etapa que, desde el resto del modelo, puede tratarse como una sola situación. Si un proceso está en `Procesando`, el detalle interno podría ser `Validando`, `Ejecutando` o `Registrando`.

El estado compuesto puede tener una transición de entrada y otra de salida. Al entrar, la ejecución continúa en su subestado inicial; al salir, se abandona la región activa. La jerarquía permite compartir transiciones y evitar repetirlas en cada subestado cuando la regla aplica a todo el estado compuesto.

### Regiones ortogonales o concurrentes

Un estado compuesto puede tener dos o más **regiones ortogonales**. Cada región mantiene su propio subestado activo al mismo tiempo; por eso expresan aspectos concurrentes del mismo objeto, no simplemente dos alternativas. Por ejemplo, una conexión puede negociar el protocolo mientras registra métricas.

La concurrencia del modelo no implica necesariamente que la implementación use hilos. Puede expresar actividades lógicamente independientes. Un `fork` activa varias regiones; un `join` espera a que las regiones requeridas alcancen sus transiciones de sincronización antes de continuar.

## Pseudoestados y puntos de conexión

Los pseudoestados ordenan o conectan la máquina, pero no son situaciones estables del objeto.

| Pseudoestado | Significado |
| :--- | :--- |
| Inicial | Marca el punto de entrada de una región. La transición que sale de él determina el primer estado activo. |
| Final | Termina la región o la actividad asociada. No significa necesariamente que toda la aplicación terminó. |
| Historial superficial (`[H]`) | Al reingresar al estado compuesto, recupera el último subestado activo de esa región; no conserva el detalle interno de subestados anidados. |
| Historial profundo (`[H*]`) | Recupera la configuración activa más profunda que se había alcanzado en la región. |
| Elección (`<<choice>>`) | Punto de decisión dinámico: sus salidas se seleccionan según guardas evaluadas al llegar. |
| `fork` / `join` | Divide una transición en flujos concurrentes o sincroniza varios flujos, respectivamente. |
| Punto de entrada / salida | Conecta una transición externa con una ubicación específica dentro o fuera de un estado compuesto, haciendo explícito el límite de esa máquina. |

Las guardas de las salidas de una elección deben cubrir los casos posibles y no deberían competir entre sí. UML define la semántica del modelo; el dibujo de un editor puede variar sin cambiarla.

## Sintaxis de PlantUML para estados

PlantUML toma texto y genera el diagrama. El plugin del sitio dibuja las directivas `plantuml`; en cambio, los bloques `{code}` de este capítulo se muestran como sintaxis para leer y copiar. En cada ejemplo se ofrece primero el código y luego la figura producida por el mismo código.

### Estados, inicio y final

`[*]` representa el pseudoestado inicial cuando sale una flecha y el final cuando recibe una flecha. La declaración `state Nombre` hace explícita la identidad de un estado y permite agregarle detalles. Una flecha `-->` indica una transición; después de `:` se escribe su etiqueta, que suele reunir evento, guarda y acción.

```{code} plantuml
@startuml
hide empty description
[*] --> Borrador
Borrador --> Enviada : enviar [datosValidos] / registrar()
Enviada --> Aprobada : aprobar
Enviada --> Rechazada : rechazar
Aprobada --> [*]
Rechazada --> [*]
@enduml
```

La notación entre corchetes y la barra de la etiqueta son convenciones explicativas para documentar una transición UML. PlantUML no evalúa ni valida que `datosValidos` sea una expresión Java.

:::{plantuml}
:caption: Estados del ciclo de una solicitud.
:label: fig-uml-estados-ciclo
:width: 75%

hide empty description
[*] --> Borrador
Borrador --> Enviada : enviar [datosValidos] / registrar()
Enviada --> Aprobada : aprobar
Enviada --> Rechazada : rechazar
Aprobada --> [*]
Rechazada --> [*]
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=VYuxCsIwFEX3fMUbtVDcHaQK_oCDS8jw7HvYQJuUm7SgXy9pqeJ2uPecJmVGnobedF6UdBjzi0RTCz9mH4OxlaO6PtElAiwRZoNlvYbZszAdSQuBrHCO6c69l5gcHQj69CmDsdubzS7leUR8rCkviL_7pm3H7_XHyjDfphi2cuZnbUujQaah_wA)

### Descripciones internas y estados compuestos

El signo `:` después del nombre de un estado agrega una descripción o acción interna (`Procesando : entry / ...`). Para agrupar subestados se usa un bloque `state Nombre { ... }`; dentro, `[*]` inicia cada región y `--` separa regiones ortogonales. Las actividades `entry /`, `do /` y `exit /` se escriben como líneas descriptivas asociadas al estado compuesto.

```{code} plantuml
@startuml
hide empty description
[*] --> Procesando
Procesando : entry / iniciarRegistro()
Procesando : do / procesarLote()
Procesando : exit / cerrarRegistro()
state Procesando {
  [*] --> Validando
  Validando --> Ejecutando : validar [correcto]
  Validando --> Fallido : validar [incorrecto]
  Ejecutando --> Registrando : terminar
  Registrando --> [*]
  Fallido --> [*]
}
Procesando --> Suspendido : pausar
Suspendido --> Procesando : reanudar
@enduml
```

El bloque anidado agrupa los subestados del proceso, y las líneas `Procesando : ...` documentan sus acciones de entrada, ejecución y salida. Las transiciones externas `pausar` y `reanudar` ilustran cambios a través del límite de `Procesando`.

:::{plantuml}
:caption: Estado compuesto con subestados y acciones internas.
:label: fig-uml-estados-compuesto
:width: 90%

hide empty description
[*] --> Procesando
Procesando : entry / iniciarRegistro()
Procesando : do / procesarLote()
Procesando : exit / cerrarRegistro()
state Procesando {
  [*] --> Validando
  Validando --> Ejecutando : validar [correcto]
  Validando --> Fallido : validar [incorrecto]
  Ejecutando --> Registrando : terminar
  Registrando --> [*]
  Fallido --> [*]
}
Procesando --> Suspendido : pausar
Suspendido --> Procesando : reanudar
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=ZZExSwQxEIX7_IpX6sGx_RVyjVYWomCzXDEkg45kk2UyEQ_xv8vu7XIb7Yb3vrx5Q47FSK0O0b1LYPAw2hmBi1cZTXJy_e6E_f4OT5o9F0ohu-uIAziZntFBknghfeY3Kab55rbFQkaH8aLoYzb-C_CXGDp4Vm1SipHxZju-HbCWeqUoYe6E6zw79x_sqy3Zn7Ol6H1WZW_59I9_oBilhSVt8U3gxC8NlwXGOkgidWiMCex30-s1flV-tsdP4kstI6dwqTBSLaRuo7U_gAOUKdVA6o6cQh3iLw)

En PlantUML también se puede declarar un estado compuesto como `state Nombre { ... }` aunque no se agreguen acciones. Una descripción breve, por ejemplo `Estado : texto`, es útil para aclarar el propósito sin crear otro subestado.

### Historial, elección, `fork`/`join` y puntos de conexión

Las etiquetas `[H]` y `[H*]` dibujan historial superficial y profundo. Las figuras con estereotipos `<<choice>>`, `<<fork>>`, `<<join>>`, `<<entryPoint>>` y `<<exitPoint>>` identifican pseudoestados. La sintaxis de PlantUML sirve para comunicar la estructura visual; la semántica de guardas, sincronización y regiones sigue siendo responsabilidad del modelo.

```{code} plantuml
@startuml
hide empty description
state Entrada <<entryPoint>>
state Salida <<exitPoint>>
state Eleccion <<choice>>
state Bifurcacion <<fork>>
state Union <<join>>

state Activo {
  [*] --> Lectura
  Lectura --> Escritura : cambiar
  Escritura --> Lectura : guardar
  --
  [*] --> Conectado
  Conectado --> Desconectado : perderEnlace
  Desconectado --> Conectado : recuperar
}

Entrada --> Activo : iniciar
Activo --> Pausa : pausar
Pausa --> Activo[H] : continuar
Activo --> Eleccion : completar
Eleccion --> Salida : [sinPendientes]
Eleccion --> Bifurcacion : [hayPendientes]
Bifurcacion --> Verificando
Bifurcacion --> Registrando
Verificando --> Union : ok
Registrando --> Union : logListo
Union --> Activo : sincronizar
Salida --> [*]
@enduml
```

PlantUML admite las formas abreviadas `[H]` y `[H*]` sobre un estado compuesto (como `Pausa --> Activo[H]`) para indicar retorno al último subestado activo. El ejemplo agrupa dos regiones ortogonales con `--` dentro de `Activo` (lectura/escritura y estado del enlace); al salir por `Eleccion`, si quedan tareas pendientes, `Bifurcacion` y `Union` muestran la ejecución paralela y la sincronización de `Verificando` y `Registrando` antes de volver a `Activo`.

:::{plantuml}
:caption: Regiones concurrentes, historial, decisión y puntos de conexión.
:label: fig-uml-estados-pseudoelementos
:width: 100%

hide empty description
state Entrada <<entryPoint>>
state Salida <<exitPoint>>
state Eleccion <<choice>>
state Bifurcacion <<fork>>
state Union <<join>>

state Activo {
  [*] --> Lectura
  Lectura --> Escritura : cambiar
  Escritura --> Lectura : guardar
  --
  [*] --> Conectado
  Conectado --> Desconectado : perderEnlace
  Desconectado --> Conectado : recuperar
}

Entrada --> Activo : iniciar
Activo --> Pausa : pausar
Pausa --> Activo[H] : continuar
Activo --> Eleccion : completar
Eleccion --> Salida : [sinPendientes]
Eleccion --> Bifurcacion : [hayPendientes]
Bifurcacion --> Verificando
Bifurcacion --> Registrando
Verificando --> Union : ok
Registrando --> Union : logListo
Union --> Activo : sincronizar
Salida --> [*]
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=ZZFNbttADIX3PAXXAXwBwRCSpga6yMJo0WwEL9gZ2mYjcQQOVcQJevdiJEWR0NVw3vdI8Oc-O5kPXQtXiYzc9X7DyDmY9C5JITs540HdKBLu96xut2MS9bqe4Q9qZWKv4lt0aDkESYr7fbgmCbyQL3IeLNAMz8leFvRTJ_F3Eq1rmNWH4PIn4TsgNncn3O1qfOLggxHgRzSqh9L8-KswUPdLyABX6ioTK7wMZHF07Har0o9JOTjFBPgZj-Qr57AIFfZske2gLQUG3NJNIazQOAw9Gxn8BfhYaTHNs1UoKqH0OwuFHWnIpdG-vAbT9zOp-XYqcyZ10WGbuSy_8K5v2clgEYtjvlyFTRY9skZhdc6nrWt9qgqbK93W1jUt7mc2OUsgjek_9p0vkt1GtvKNbLp6hekFVrYNatPlSbInmITN5rJosKTyRgbzWIU3dye4Z41D1_4D)

Para representar una forma abreviada de historial, las líneas relevantes son:

```{code} plantuml
@startuml
[*] --> EnCurso
state EnCurso {
  [*] --> PasoA
  PasoA --> PasoB : avanzar
  PasoB --> PasoC : avanzar
}
EnCurso --> Pausa : pausar
Pausa --> [H] : reanudar
EnCurso --> [*] : completar
@enduml
```

`[H]` retoma el subestado inmediato anterior; reemplazarlo por `[H*]` solicita restaurar también el historial anidado. Su efecto importa cuando el estado compuesto contiene más de un nivel.

### Organización visual: direcciones, notas, descripción vacía y colores

PlantUML suele elegir la disposición automáticamente. Las flechas dirigidas como `-right->` y `-down->` permiten sugerir una dirección concreta en transiciones puntuales; no cambian el significado de la transición. `hide empty description` oculta el espacio de descripción cuando no hay texto. Las notas (`note right of`, `note left of`, `note top of` o `note bottom of`) agregan una explicación visual. El color puede aplicarse a un estado con `state Nombre #color` o con una declaración de estado coloreada.

```{code} plantuml
@startuml
hide empty description
[*] -down-> EnEspera
EnEspera -right-> EnCurso : iniciar
EnCurso -down-> Finalizado : terminar
state EnEspera #LightBlue
state EnCurso #LightYellow
note right of EnEspera
  El evento iniciar habilita
  el comienzo del trabajo.
end note
@enduml
```

La nota no reemplaza la guarda de una transición: documenta el modelo para quien lo lee. Elegí colores con contraste y no los uses como único modo de distinguir estados, porque el significado debe permanecer claro en una impresión monocromática.

:::{plantuml}
:caption: Dirección, descripción oculta, nota y color.
:label: fig-uml-estados-presentacion
:width: 75%

hide empty description
[*] -down-> EnEspera
EnEspera -right-> EnCurso : iniciar
EnCurso -down-> Finalizado : terminar
state EnEspera #LightBlue
state EnCurso #LightYellow
note right of EnEspera
  El evento iniciar habilita
  el comienzo del trabajo.
end note
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=RY5BasNADEX3c4oP3QXcA3RRQoO76gVK6ELxKLGCRjIzckNz-uAEpzuh9_X0ty2oxlw0jZIZXKb4Q-Y2VJlC3NJ-84Mu-8W6d_TWt4krpXVAV-U0xh3t5tocbxCTQaimdbMef4qRypXyEgquRYxqakHBTzFevhbfh878JA_LA3yzql-SeTDun-HH_1ZAr-BftvC1BUY6iEoskBWDF2G7OjIrotKBzv6a2DIWZdqy5bnoDQ)

## Del modelo UML al patrón State en Java

Una máquina de estados puede implementarse con una enumeración y una selección condicional cuando tiene pocas situaciones y reglas simples. Si cada estado cambia muchas respuestas, el patrón **State** permite encapsular el comportamiento en clases distintas: un contexto conserva el estado actual y delega en él las operaciones.

La correspondencia no es uno a uno. El diagrama describe el comportamiento permitido; el patrón organiza código para implementar parte de ese comportamiento. Por ejemplo, cada transición puede ser una operación que cambia la referencia al objeto de estado, y las guardas pueden convertirse en validaciones. No todas las máquinas requieren el patrón: si agregar clases dificulta más de lo que aclara, una representación más sencilla puede ser adecuada.

```java
interface EstadoSolicitud {
    void enviar(Solicitud solicitud);
}

final class Borrador implements EstadoSolicitud {
    @Override
    public void enviar(Solicitud solicitud) {
        if (!solicitud.datosValidos()) {
            throw new IllegalStateException("Faltan datos");
        }
        solicitud.cambiarEstado(new Enviada());
    }
}

final class Solicitud {
    private EstadoSolicitud estado = new Borrador();

    void enviar() {
        estado.enviar(this);
    }

    void cambiarEstado(EstadoSolicitud nuevoEstado) {
        estado = nuevoEstado;
    }

    boolean datosValidos() {
        return true;
    }
}
```

La interfaz declara la respuesta disponible en este ejemplo; `Borrador` implementa la transición `enviar [datosValidos]`, y `Solicitud` conserva el estado y delega. La guarda se evalúa antes del cambio. En un programa real, convendría modelar el error de validación según las reglas del dominio, no aceptar `true` como validación definitiva.

## Resumen

- Los estados describen situaciones relevantes; eventos pueden disparar transiciones.
- Una transición se interpreta como evento, guarda opcional y acción opcional; las acciones `entry`, `do` y `exit` pertenecen al estado.
- Los estados compuestos agrupan subestados; sus regiones ortogonales expresan aspectos activos en paralelo.
- Historial, elección, `fork`/`join` y puntos de entrada/salida organizan el flujo, pero no son estados estables.
- PlantUML expresa los elementos con texto; el diagrama debe conservar la semántica de UML, y el patrón State es una implementación posible, no una traducción automática.

## Ejercicios

```{exercise}
:label: ex-uml-estados-1

Modelá el ciclo de una reserva: comienza como `Pendiente`, puede pasar a `Confirmada` si se recibe el pago, o a `Vencida` cuando expira el plazo. Agregá una acción al entrar a `Confirmada` y explicá qué diferencia hay entre el evento y la guarda.
```

:::{solution} ex-uml-estados-1
:class: dropdown

Una respuesta posible:

```{code} plantuml
@startuml
hide empty description
[*] --> Pendiente
Pendiente --> Confirmada : recibirPago [pagoValido] / emitirComprobante()
Pendiente --> Vencida : vencerPlazo
state Confirmada {
  :entry / notificarReserva();
}
Confirmada --> [*]
Vencida --> [*]
@enduml
```

`recibirPago` es el evento que dispara la transición; `pagoValido` es la condición que debe ser verdadera para permitirla. `emitirComprobante()` es una acción de transición, mientras que `notificarReserva()` se ejecuta al entrar al estado confirmado.
:::

```{exercise}
:label: ex-uml-estados-2

En una sesión de edición hay una región que alterna entre `SinCambios` y `Modificada`, y otra que alterna entre `EnLinea` y `SinConexion`. Explicá por qué son regiones ortogonales y qué diferencia habría entre recuperar `[H]` y `[H*]` si cada región tuviera subestados propios.
```

:::{solution} ex-uml-estados-2
:class: dropdown

Las regiones modelan dos dimensiones concurrentes: el estado de modificación y la conectividad. El documento puede estar modificado y sin conexión al mismo tiempo, así que no son alternativas excluyentes de una única lista. `[H]` recupera el subestado inmediato de la región; `[H*]` conserva además la configuración más profunda de estados anidados.
:::

## Próximo paso

Para representar restricciones y cambios sobre un eje temporal explícito, conviene seguir con el [diagrama de tiempos](tiempos.md).
