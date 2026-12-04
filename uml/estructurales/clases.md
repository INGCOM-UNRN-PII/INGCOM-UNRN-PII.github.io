---
title: Diagramas de clases
description: Modelo estructural de tipos y relaciones con UML y PlantUML.
---

(uml-clases)=
# Diagramas de clases

Un diagrama de clases presenta tipos, responsabilidades y relaciones posibles sin describir una ejecución particular. En UML 2.5 sirve para conversar sobre un dominio o diseñar software; una caja no obliga a escribir una clase Java idéntica.

:::{note} Hoja de ruta del capítulo
**Objetivo.** Interpretar y construir diagramas de clases, y expresar sus decisiones en PlantUML.

**Prerrequisitos.** Clases, interfaces, visibilidad, herencia y colecciones de Java.

**Recorrido.** Primero se leen clasificadores y relaciones; después se practica la sintaxis con modelos de biblioteca y matrícula.
:::

## Clasificadores y miembros

Una clase se representa como un rectángulo con nombre y, opcionalmente, compartimentos de atributos y operaciones. Un atributo expresa una propiedad; una operación expresa un servicio con parámetros y retorno. En `- titulo: String`, el signo indica visibilidad, `titulo` es el nombre y `String` el tipo. En `+ prestar(): void`, la operación es pública y no devuelve un valor.

| Signo | Visibilidad UML | Correspondencia habitual en Java |
| :--- | :--- | :--- |
| `+` | Pública | `public` |
| `-` | Privada | `private` |
| `#` | Protegida | `protected` |
| `~` | De paquete | Sin modificador explícito |

La correspondencia es aproximada: por ejemplo, el acceso `protected` de Java también contempla el paquete. La {ref}`regla-0x2001` exige atributos privados; la {ref}`regla-0x200C` advierte que un acceso público no debe romper el encapsulamiento.

Una clase **abstracta** no se instancia directamente; una operación abstracta declara un contrato que debe resolverse en una implementación concreta, salvo que esta también sea abstracta. UML suele mostrar los nombres abstractos en cursiva. Una **interfaz** define un contrato, mientras una **enumeración** define un conjunto de constantes nombradas. Un clasificador genérico o plantilla, como `Lista<T>`, parametriza un tipo: `T` se reemplaza por un tipo concreto al utilizarlo.

En PlantUML, `class`, `abstract class`, `interface`, `enum`, `struct` y `annotation` declaran clasificadores; `struct` es una categoría visual de la herramienta, no una construcción Java independiente, y `annotation` puede representar un tipo de anotación Java. Los miembros entre llaves se separan por líneas. `{static}` marca un miembro de clase y `{abstract}` uno abstracto; en UML el miembro estático se subraya. Los separadores `--`, `==`, `..` y `__` dividen compartimentos visuales y pueden llevar un título; no cambian la semántica Java.

El siguiente código muestra un contrato de búsqueda, una clase abstracta, una enumeración y una plantilla. `cantidad` pertenece a la clase; `buscar` depende del subtipo concreto. Los símbolos de los miembros no son operadores Java.

```{code} plantuml
interface Buscador {
  + buscar(titulo: String): Libro
}
abstract class Catalogo {
  - libros: Lista<Libro>
  {static} - cantidad: int
  --
  {abstract} + buscar(titulo: String): Libro
  + agregar(libro: Libro): void
}
enum Estado {
  DISPONIBLE
  PRESTADO
}
class Lista<T> {
  + agregar(elemento: T): void
}
struct Ficha {
  + codigo: String
}
annotation Auditada
Catalogo ..|> Buscador
```

:::{plantuml}
:caption: Clasificadores y miembros de un catálogo.
:label: fig-uml-clases-clasificadores
:width: 85%

interface Buscador {
  + buscar(titulo: String): Libro
}
abstract class Catalogo {
  - libros: Lista<Libro>
  {static} - cantidad: int
  --
  {abstract} + buscar(titulo: String): Libro
  + agregar(libro: Libro): void
}
enum Estado {
  DISPONIBLE
  PRESTADO
}
class Lista<T> {
  + agregar(elemento: T): void
}
struct Ficha {
  + codigo: String
}
annotation Auditada
Catalogo ..|> Buscador
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=hZDBasMwEETv-xV7TCjOB5hikjQuBEITav_AWlKdBVkCadVL6n8vsh332KPYmdGb2UehIGmwwE5M-CJl8JiiIu0DPgDxBbv8DBthSdaX2Ehg129LvHAXPIxAXZRASlBZihHfSMj63k_uAm1WxayOQq-TpwLERxQSViMWqMgJa9IlspPsKfL9mTr-S5AZqQ-mp7CZflsO2xK_PWsYwbg0YB2F9Ex1Oje368f5eKkB8fZZN-3hdIUR5gIzaVst9Z_RxprBOPEltn_JUUJSgu-s7rToldfcr5R5H-d8LusdHpJmIU2wjrTb_VTr4LA3TqfB_gI)

La línea punteada con triángulo apunta a `Buscador`: `Catalogo` realiza esa interfaz. El modelo omite deliberadamente detalles de implementación; por ejemplo, la enumeración no declara aquí qué clase guarda el estado.

## Relaciones y multiplicidades

Una relación indica qué vínculo o dependencia existe entre elementos. La punta y el extremo de la línea importan: no se interpretan desde la dirección en que se escribió el texto.

| Relación | Significado y lectura | En Java |
| :--- | :--- | :--- |
| Asociación | Vínculo estructural entre instancias; una línea sin flecha no especifica navegación. | Puede representarse con referencias o colecciones. |
| Navegación | Una punta señala el extremo al que se puede navegar; no implica por sí sola propiedad. | Una referencia permite acceder al objeto vinculado. |
| Agregación | Rombo vacío en el todo: relación todo-parte compartida, cuya semántica precisa depende del modelo. | La parte puede tener vida independiente; no se deduce automáticamente del tipo de campo. |
| Composición | Rombo lleno en el todo: una parte pertenece como máximo a un compuesto a la vez y su ciclo de vida está ligado a él. | El diseño controla la creación y el ciclo de vida de las partes; una referencia sola no lo demuestra. |
| Generalización | Triángulo vacío hacia el tipo general: el subtipo especializa al supertipo. | `extends` para clases. |
| Realización | Línea punteada y triángulo vacío hacia el contrato realizado. | `implements` para una interfaz. |
| Dependencia | Flecha punteada hacia el elemento utilizado; un cambio allí puede afectar al cliente. | Por ejemplo, un tipo usado como parámetro o variable local. |

La multiplicidad se escribe cerca del extremo al que limita: `1` significa exactamente uno, `0..1` cero o uno, `*` o `0..*` cualquier cantidad y `1..*` al menos uno. En `Biblioteca "1" -- "0..*" Libro`, cada biblioteca se vincula con cero o más libros y cada libro con una biblioteca. La multiplicidad es una restricción del modelo, no una validación automática de Java.

En el ejemplo, la biblioteca contiene secciones que no se comparten; las personas pueden estar vinculadas con préstamos. La flecha desde `Prestamo` permite navegar hacia su libro. El código y la figura representan la misma decisión:

```{code} plantuml
class Biblioteca
class Seccion
class Persona
class Prestamo
class Libro
class Notificador
Biblioteca "1" *-- "1..*" Seccion : contiene
Biblioteca "1" o-- "0..*" Libro : agrupa
Persona "1" -- "0..*" Prestamo : realiza
Prestamo "0..*" --> "1" Libro : ejemplar
Prestamo ..> Notificador : usa
```

:::{plantuml}
:caption: Relaciones y multiplicidades en una biblioteca.
:label: fig-uml-clases-relaciones
:width: 85%

class Biblioteca
class Seccion
class Persona
class Prestamo
class Libro
class Notificador
Biblioteca "1" *-- "1..*" Seccion : contiene
Biblioteca "1" o-- "0..*" Libro : agrupa
Persona "1" -- "0..*" Prestamo : realiza
Prestamo "0..*" --> "1" Libro : ejemplar
Prestamo ..> Notificador : usa
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=XY-9CsMwDIR3P4XwGLBpVg8hdC4l0CdQHLW4-Cf4Z-nTlxq7Kd10p0_HaU4ZYy7OMm0xJTib1ZqQSWMzbqS1Cb6phWIKvu-WSCmjC01ezBr7fA3Z3I3GLUR2ZAIfOQxCAB-lHHgPBwU6-GzI0z8cPvCpwjUeFOAjlh1Zq1KpA-qVQEEktOaF7Gs1RIipHvU8epLbLcYDlHL6fQAUlIRsJr8VZ98)

El rombo queda del lado de `Biblioteca`. La agregación de libros expresa una decisión del ejemplo, no una consecuencia inevitable de llamar «biblioteca» al todo. La dependencia con `Notificador` no afirma que exista un atributo permanente.

En PlantUML `--` dibuja asociación, `-->` navegación, `o--` agregación, `*--` composición y `..>` dependencia. `Base <|-- Derivada` y `Contrato <|.. Implementacion` orientan los triángulos hacia la base y el contrato, respectivamente. Las comillas junto a cada extremo permiten escribir multiplicidades o roles; después de `:` va el nombre de la relación. Podés combinar rol y multiplicidad en la etiqueta de extremo, por ejemplo `"0..* libros"`.

## Organización y sintaxis adicional

Los paquetes agrupan nombres; las notas aportan aclaraciones y no son restricciones ejecutables. Una clase de asociación agrega propiedades al vínculo mismo: una inscripción tiene fecha para una pareja estudiante-curso, no para el estudiante o el curso aisladamente. La línea punteada desde la asociación a `Inscripcion` representa esa clase.

```{code} plantuml
package "ar.unrn.academica" {
  class Estudiante
  class Curso
  class Inscripcion {
    - fecha: LocalDate
  }
  Estudiante "0..* estudiantes" -- "0..* cursos" Curso : cursa
  (Estudiante, Curso) .. Inscripcion
}
note right of Inscripcion
  La fecha corresponde al vínculo.
end note
```

:::{plantuml}
:caption: Una inscripción como clase de asociación.
:label: fig-uml-clases-asociacion
:width: 80%

package "ar.unrn.academica" {
  class Estudiante
  class Curso
  class Inscripcion {
    - fecha: LocalDate
  }
  Estudiante "0..* estudiantes" -- "0..* cursos" Curso : cursa
  (Estudiante, Curso) .. Inscripcion
}
note right of Inscripcion
  La fecha corresponde al vínculo.
end note
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=VY6xTgMxEER7f8XIFUGcRZ0qElAg5SdW601i4VufvDZNlE_KV_BjKHfoSMqZ0ZuZnTWqrY_ZTcRfdBR4qqFr1UBMUcbE5HF2AGcyw4e1HhNpk9V669XKqj7VuKaJU9EZAwYchE-0xb4w5Xea0YvDXRf8awjPkNUwj2H4c_nWb37ZwXbW5ICnf_5lCTcI4f6AuzgtTVDT8dRQDg8ZsKflGbjUKjYVjQLK-P65KvdcghONuDW4nWjsY_4F)

En Java, una clase `Inscripcion` con referencias a `Estudiante` y `Curso` puede materializar el vínculo. El diagrama no indica por sí mismo cómo se almacena ni si se permiten inscripciones duplicadas.

Para controlar el detalle, `hide members` oculta atributos y operaciones; `show members` vuelve a mostrarlos. También se puede elegir `hide attributes`, `hide methods` o una clase específica, por ejemplo `hide Curso methods`. Son opciones de presentación, no eliminan miembros del modelo. Los separadores con título, como `== Consultas ==`, `.. Comandos ..` y `__ Estado __`, permiten agrupar miembros; elegí grupos que ayuden a leer el contrato.

## Errores comunes

No confundas una asociación con una composición: una colección no prueba propiedad exclusiva ni ciclo de vida. No leas la multiplicidad desde el extremo equivocado, ni uses herencia solo para reutilizar código: un subtipo debe poder cumplir el contrato del supertipo. Tampoco conviertas cada campo o método privado en un elemento obligatorio del diagrama; elegí el nivel de detalle según la pregunta.

## Resumen

Los clasificadores describen tipos; sus miembros comunican datos y servicios. Las relaciones distinguen vínculos, propiedad, especialización y uso; la multiplicidad restringe cada extremo. PlantUML representa estas decisiones, pero no comprueba que el programa las cumpla.

## Ejercicios

```{exercise}
:label: ex-uml-clases-prestamos

Modelá una persona con cero o más préstamos; cada préstamo corresponde a una sola persona y a un único libro. Indicá multiplicidades y una posible navegación desde préstamo hacia libro.
```

:::{solution} ex-uml-clases-prestamos
:class: dropdown

Una solución es `Persona "1" -- "0..*" Prestamo` y `Prestamo "0..*" --> "1" Libro`. Las etiquetas de cada extremo indican cuántas instancias de ese extremo corresponden a una instancia del otro; la flecha expresa navegación hacia el libro.
:::

```{exercise}
:label: ex-uml-clases-contrato

Una clase `AvisadorCorreo` implementa `Avisador`. ¿Qué relación y qué dirección corresponden? ¿Por qué no alcanza con una asociación?
```

:::{solution} ex-uml-clases-contrato
:class: dropdown

Usá `Avisador <|.. AvisadorCorreo`: el triángulo apunta al contrato. La realización expresa cumplimiento de interfaz; una asociación solo describe un vínculo entre instancias.
:::

## Próximo paso

En [diagramas de objetos](objetos.md) vas a pasar de tipos y relaciones posibles a una instantánea de instancias y enlaces concretos.
