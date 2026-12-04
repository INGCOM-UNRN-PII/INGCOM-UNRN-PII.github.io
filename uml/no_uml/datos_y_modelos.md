---
title: "Datos y modelos con PlantUML"
description: JSON, YAML, HCL, entidad-relación (Crow's Foot y Chen), EBNF y expresiones regulares dibujados con PlantUML.
---

(uml-no-uml-datos)=
# Datos y modelos con PlantUML

PlantUML nació para dibujar diagramas UML, pero su motor texto-a-diagrama también sabe dibujar **datos** y **modelos de datos**. En este capítulo se trabaja con siete notaciones que sirven para describir información: estructuras serializadas (JSON, YAML, HCL), modelos entidad-relación (notación Crow's Foot y notación Chen) y lenguajes formales (gramáticas EBNF y expresiones regulares).

La idea de fondo es la misma que en el resto de la familia: el diagrama se escribe como texto, se versiona con Git junto al código y se regenera cuando cambia. Eso evita imágenes desactualizadas pegadas en un documento.

:::{tip} Objetivos de Aprendizaje

Al finalizar este capítulo, se espera que el estudiante pueda:

1. Visualizar estructuras JSON, YAML y HCL como árboles y resaltar los datos relevantes con `#highlight`.
2. Modelar una base de datos con entidades, claves y cardinalidades en notación Crow's Foot.
3. Representar el mismo tipo de modelo en notación Chen, distinguiendo atributos clave, derivados y multivaluados.
4. Escribir gramáticas EBNF y expresiones regulares como diagramas de sintaxis.
5. Elegir la notación adecuada según lo que haya que comunicar.
:::

:::{note} Hoja de ruta del capítulo

**Prerrequisitos.** Conocer la sintaxis básica de PlantUML (ver {ref}`uml-no-uml-indice`), nociones de bases de datos relacionales (tabla, clave primaria, clave foránea) y de lenguajes formales (gramática, expresión regular).

**Desarrollo.** Para cada notación se explica primero el concepto, luego se muestra la sintaxis en un bloque de código y finalmente el diagrama renderizado con una lectura guiada.
:::

## Cómo se escribe un diagrama no-UML

Todo diagrama de PlantUML va entre una directiva de apertura y una de cierre. Para UML clásico se usa `@startuml` y `@enduml`. Para el resto de las notaciones, cada tipo tiene su propio par: `@startjson` y `@endjson`, `@startyaml` y `@endyaml`, y así sucesivamente.

Esto tiene una consecuencia práctica tanto en PlantUML local como al previsualizar bloques ` ```plantuml ` en [dibu-web](https://ingcom-unrn.github.io/dibu-web/): si se omite la línea de apertura se asume `@startuml` y `@enduml`. Por eso, **los diagramas no-UML deben incluir siempre su propio bloque de apertura y cierre**. Las notaciones Crow's Foot y ArchiMate son la excepción, porque viven dentro de `@startuml`.

En cada sección de este capítulo se muestran el código fuente PlantUML y, a continuación, el diagrama resultante para que puedas copiarlo, editarlo y probar variaciones en `dibu-web`.

## Visualización de JSON

### Concepto

JSON es el formato de intercambio de datos más usado en servicios web. Un documento JSON es difícil de leer cuando está anidado en muchos niveles. PlantUML lo dibuja como una **tabla jerárquica**: cada objeto es una caja, cada clave una fila y cada valor anidado una caja conectada.

Es útil para documentar la respuesta de una API, un archivo de configuración o el formato de un mensaje, sin tener que explicar la estructura solo con texto.

### Sintaxis

```{code} plantuml
@startjson
#highlight "contacto" / "email"
{
  "nombre": "Ana Pérez",
  "legajo": 12345,
  "activo": true,
  "materias": ["Programación II", "Álgebra"],
  "contacto": {
    "email": "ana@unrn.edu.ar",
    "telefono": null
  }
}
@endjson
```

Los elementos de la sintaxis son:

- `@startjson` y `@endjson` delimitan el diagrama.
- `#highlight "clave"` marca en color una fila. Para llegar a un valor anidado se encadenan claves con ` / `, como en `"contacto" / "email"`. Los elementos de un arreglo se indican con su posición, por ejemplo `"materias" / "0"`.
- El cuerpo es JSON válido: objetos con `{}`, arreglos con `[]`, cadenas entre comillas, números, booleanos y `null`.

### Resultado

:::{plantuml}
:caption: Un documento JSON con el correo del contacto resaltado.
:label: fig-uml-no-uml-json
:width: 70%

@startjson
#highlight "contacto" / "email"
{
  "nombre": "Ana Pérez",
  "legajo": 12345,
  "activo": true,
  "materias": ["Programación II", "Álgebra"],
  "contacto": {
    "email": "ana@unrn.edu.ar",
    "telefono": null
  }
}
@endjson
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=PY8xTgNBDEX7OcWX00ZBBGimWsp06VEKZ2NmJ5r1SF4vBVEKjkPNEfZiaFaC9n1__educja_TlXDZshpKDkNDuqrOvdeCQ8gGTkXCrcAkNbxbEIR9KqM4_Jt8knblhRJfK0U8bh_en5ZEfeePxpym2UlI7tY5oki3uhoNRmP3OflR3E40Ba0fJUkZ2M6rff_HhFtHn8yEcTK3aymO7nMO7ZVAiCXIu9VW0PnUgJwD_fQiV7ak78)

La {numref}`fig-uml-no-uml-json` muestra la raíz con sus cinco claves. Los valores simples (`nombre`, `legajo`, `activo`) quedan en la misma fila; los valores compuestos (`materias`, `contacto`) se despliegan en cajas hijas. La fila del correo aparece resaltada, que es lo que se pidió con `#highlight`. Este recurso sirve para llamar la atención sobre el dato que se está discutiendo.

## Visualización de YAML

### Concepto

YAML es otro formato de serialización, muy usado en configuración (CI/CD, Docker Compose, Kubernetes). Se basa en la **indentación** en lugar de llaves. PlantUML lo dibuja con el mismo estilo de árbol que JSON, lo que permite comparar ambos formatos y entender la estructura sin contar espacios.

### Sintaxis

```{code} plantuml
@startyaml
#highlight "servicios" / "web" / "puertos" / 0
proyecto: apunte
version: 1.2
servicios:
  web:
    imagen: nginx
    puertos:
      - "80:80"
      - "443:443"
  base:
    imagen: postgres
@endyaml
```

Los elementos son:

- `@startyaml` y `@endyaml` delimitan el diagrama.
- Las claves se escriben como `clave: valor`; la indentación indica anidamiento.
- Los elementos de una lista empiezan con `- `.
- `#highlight` funciona igual que en JSON; los índices de lista se escriben como número (`0`).

### Resultado

:::{plantuml}
:caption: Una configuración YAML tipo Docker Compose con el primer puerto resaltado.
:label: fig-uml-no-uml-yaml
:width: 70%

@startyaml
#highlight "servicios" / "web" / "puertos" / 0
proyecto: apunte
version: 1.2
servicios:
  web:
    imagen: nginx
    puertos:
      - "80:80"
      - "443:443"
  base:
    imagen: postgres
@endyaml
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=VY_NCoMwEITveYolPbdNaw6Sk68S7RIXNAnZ9e_ti1paehrmG_hgGhZfZPPjoC49hX6g0AtoxjJTR4k13EEv2B6ZJyxyMqNySRt2khz4PEVBNWNhStHB4_ZUX4FTAAu2ewDQ6ANGBzFQXA_yUZ4zwBV0bVxt9K9bWzlrq520nvFflBNLKMiqwfjaX7wB)

En la {numref}`fig-uml-no-uml-yaml` el nodo `servicios` se abre en dos hijos (`web` y `base`), y `puertos` se muestra como una lista. Resaltar el primer puerto indica, por ejemplo, cuál es el que se expone hacia el exterior.

## Visualización de HCL (Terraform)

### Concepto

HCL (*HashiCorp Configuration Language*) es el lenguaje de Terraform para describir infraestructura como código. Un archivo HCL tiene **bloques** con tipo y etiquetas (`resource "tipo" "nombre" { ... }`) y **atributos** (`clave = valor`). PlantUML lo dibuja de forma similar a JSON, lo que ayuda a revisar la infraestructura declarada.

### Sintaxis

```{code} plantuml
@starthcl
resource "aws_instance" "web" {
  ami           = "ami-0abcdef123"
  instance_type = "t3.micro"
  tags = {
    Name = "servidor-web"
    Rol  = "frontend"
  }
}
@endhcl
```

Los elementos son:

- `@starthcl` y `@endhcl` delimitan el diagrama.
- `resource "tipo" "nombre" { ... }` declara un bloque con dos etiquetas.
- Los atributos usan `=`; los mapas se escriben con llaves.

### Resultado

:::{plantuml}
:caption: Un recurso de Terraform en HCL.
:label: fig-uml-no-uml-hcl
:width: 70%

@starthcl
resource "aws_instance" "web" {
  ami           = "ami-0abcdef123"
  instance_type = "t3.micro"
  tags = {
    Name = "servidor-web"
    Rol  = "frontend"
  }
}
@endhcl
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=RY3NCsIwEITveYpl7xW150KfwIMvULbJ1gbyI5utRaTvLgmIc5z5ZmYsSqKrDUa45E0sA9JeJp-KUrKMgDvPCB8DQNHDXwMgRd-dabaOl8u1RwPwq036fnJFtD9FbyXXUOlRYGhTADeKDSgsL--ydPWmJfcc2voiOSknV93DHGbk5FYbvg)

La {numref}`fig-uml-no-uml-hcl` presenta el bloque como un árbol: el recurso contiene sus atributos y el mapa `tags` aparece como una caja anidada. Para documentar una infraestructura completa, conviene dibujar solo los bloques que se explican y no el archivo entero.

## Entidad-Relación en notación Crow's Foot

### Concepto

Un **diagrama entidad-relación** describe qué entidades guarda una base de datos, qué atributos tienen y cómo se vinculan. La notación de **Ingeniería de la Información**, conocida como *Crow's Foot* ("pata de gallo"), dibuja cada entidad como una tabla y expresa la **cardinalidad** con símbolos en los extremos de cada línea:

| Símbolo | Significado |
| :--- | :--- |
| `\|\|` | exactamente uno |
| `\|o` / `o\|` | cero o uno |
| `}o` / `o{` | cero o muchos |
| `}\|` / `\|{` | uno o muchos |

Este tipo de diagrama es el más cercano a la implementación: cada entidad termina siendo una tabla y cada relación, una clave foránea.

### Sintaxis

```{code} plantuml
@startuml
hide circle
skinparam linetype ortho

entity "Estudiante" as est {
  *legajo : number <<PK>>
  --
  *nombre : text
  *apellido : text
  email : text
}

entity "Materia" as mat {
  *codigo : text <<PK>>
  --
  *nombre : text
  creditos : number
}

entity "Inscripcion" as ins {
  *id : number <<PK>>
  --
  *legajo : number <<FK>>
  *codigo : text <<FK>>
  nota : number
}

est ||--o{ ins : realiza
mat ||--o{ ins : recibe
@enduml
```

Los elementos son:

- `entity "Nombre" as alias { ... }` declara la entidad. El alias evita repetir nombres largos.
- Una línea `--` dentro de la entidad separa la **clave primaria** (arriba) de los demás atributos.
- Un asterisco `*` al inicio de un atributo lo marca como **obligatorio** (no nulo). Sin asterisco, es opcional.
- `<<PK>>` y `<<FK>>` son estereotipos que indican clave primaria y foránea.
- `hide circle` oculta el círculo del estilo de clase; `skinparam linetype ortho` usa líneas rectas.
- La relación se escribe con los símbolos de la tabla: `||--o{` se lee "uno a cero o muchos". El texto tras `:` es la etiqueta del vínculo.

### Resultado

:::{plantuml}
:caption: Modelo de inscripciones a materias en notación Crow's Foot.
:label: fig-uml-no-uml-crowsfoot
:width: 80%

@startuml
hide circle
skinparam linetype ortho

entity "Estudiante" as est {
  *legajo : number <<PK>>
  --
  *nombre : text
  *apellido : text
  email : text
}

entity "Materia" as mat {
  *codigo : text <<PK>>
  --
  *nombre : text
  creditos : number
}

entity "Inscripcion" as ins {
  *id : number <<PK>>
  --
  *legajo : number <<FK>>
  *codigo : text <<FK>>
  nota : number
}

est ||--o{ ins : realiza
mat ||--o{ ins : recibe
@enduml
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=hY_RagJBDEXf5yuCj4X9gUXElwqlFPoL2ZmgqTPJksmCVvvvZVetVil9zL3cnHuX1dF8KDlsOBFEtpgp1C1Lj4YFMgv5vidQ842GQOLse5g9Vx8SozjNACtQdTgEgKdMa_xQaEGG0pHBfP7-ulgEgKYZbdHSGUELTjsfBewpZ056lagg58v5dSW-oZMxTriCZ1zUxOtL-D9YNErsWn_a3b5_kRqN-8gqE4KlnhCc_lzzOHZ1sh96nXVRx9_06nA8No0eJmALRpj5E8O48M6I3FFYkqSh5G8)

En la {numref}`fig-uml-no-uml-crowsfoot` hay que leer cada línea desde ambos lados. Un estudiante realiza cero o muchas inscripciones; cada inscripción pertenece a exactamente un estudiante. Lo mismo vale para la materia. La entidad `Inscripcion` resuelve así una relación muchos-a-muchos entre estudiantes y materias, que es el patrón clásico de la **tabla intermedia**.

## Entidad-Relación en notación Chen

### Concepto

La notación de Peter Chen es la forma **conceptual** del modelo entidad-relación. A diferencia de Crow's Foot, la relación es un elemento propio (un rombo) con nombre y atributos, y los atributos se dibujan como óvalos conectados a la entidad. Se usa en la etapa de análisis, antes de decidir cómo se traducirá a tablas.

Conceptos que distingue la notación:

- **Atributo clave**: identifica de forma única a la entidad (se subraya).
- **Atributo derivado**: se calcula a partir de otros (óvalo punteado), por ejemplo la edad a partir de la fecha de nacimiento.
- **Atributo multivaluado**: puede tener varios valores (doble óvalo), por ejemplo varios teléfonos.
- **Cardinalidad**: se escribe junto a la línea que une entidad y relación, con `1`, `N` o `M`.

### Sintaxis

```{code} plantuml
@startchen
entity Estudiante {
  legajo <<key>>
  nombre
  fechaNac
  edad <<derived>>
  telefono <<multi>>
}

entity Materia {
  codigo <<key>>
  nombre
}

relationship Cursa {
  nota
}

Estudiante -N- Cursa
Cursa -M- Materia
@endchen
```

Los elementos son:

- `@startchen` y `@endchen` delimitan el diagrama.
- `entity Nombre { ... }` declara una entidad con sus atributos, uno por línea.
- `<<key>>`, `<<derived>>` y `<<multi>>` marcan atributos clave, derivados y multivaluados.
- `relationship Nombre { ... }` declara una relación, que puede tener atributos propios.
- `Entidad -N- Relacion` conecta ambos elementos con la cardinalidad indicada entre guiones: `-1-`, `-N-` o `-M-`.

### Resultado

:::{plantuml}
:caption: Modelo conceptual de estudiantes y materias en notación Chen.
:label: fig-uml-no-uml-chen
:width: 85%

@startchen
entity Estudiante {
  legajo <<key>>
  nombre
  fechaNac
  edad <<derived>>
  telefono <<multi>>
}

entity Materia {
  codigo <<key>>
  nombre
}

relationship Cursa {
  nota
}

Estudiante -N- Cursa
Cursa -M- Materia
@endchen
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=bY9BCoMwEEX3c4q5gDcIoVC61DtMk1GnjZOSjAUp3r2oCF10_d_n_X-pRsXCyAqsJrbgrdochdQYP4CYeKBHRueevHgPiJqne2FA7DmM1FEARI4U0bnIRd4cd8w4cZ91a05zMvEeVjgdLRkXoV0QcpThj2AFKJzIJGsd5YXXudSjodloi3-WNl1zAHBgTducEriwxu3gFw)

La {numref}`fig-uml-no-uml-chen` expresa lo mismo que el diagrama anterior, pero en un nivel más abstracto: no aparece ninguna tabla intermedia, porque `Cursa` es una relación muchos-a-muchos con un atributo propio (`nota`). Recién al pasar al modelo relacional esa relación se convertirá en una tabla.

:::{note} Crow's Foot frente a Chen
Chen conviene para **conversar con quien pide el sistema** y capturar el dominio. Crow's Foot conviene para **diseñar el esquema físico**, porque ya habla de claves foráneas y tablas.
:::

## Gramáticas EBNF

### Concepto

Una **gramática** define qué cadenas pertenecen a un lenguaje. EBNF (*Extended Backus-Naur Form*) es la notación estándar para escribirla: cada **regla** define un símbolo no terminal en términos de terminales (texto literal) y otros no terminales. PlantUML dibuja el resultado como **diagramas de sintaxis** (también llamados *railroad diagrams*): un camino que se recorre de izquierda a derecha, con bifurcaciones para las alternativas y lazos de retorno para las repeticiones.

Son útiles para especificar un formato, el lenguaje de una calculadora o un mini lenguaje del proyecto.

### Sintaxis

```{code} plantuml
@startebnf
expresion = termino, { ("+" | "-"), termino };
termino   = factor, { ("*" | "/"), factor };
factor    = numero | "(", expresion, ")";
numero    = digito, { digito };
digito    = "0" | "1" | "2" | "3" | "4" | "5" | "6" | "7" | "8" | "9";
@endebnf
```

Los operadores de EBNF son:

| Operador | Significado |
| :--- | :--- |
| `=` | define una regla |
| `,` | concatenación (secuencia) |
| `\|` | alternativa |
| `{ ... }` | repetición, cero o más veces |
| `[ ... ]` | opcional, cero o una vez |
| `( ... )` | agrupación |
| `"texto"` | terminal literal |
| `;` | fin de la regla |

### Resultado

:::{plantuml}
:caption: Gramática de expresiones aritméticas en EBNF.
:label: fig-uml-no-uml-ebnf
:width: 80%

@startebnf
expresion = termino, { ("+" | "-"), termino };
termino   = factor, { ("*" | "/"), factor };
factor    = numero | "(", expresion, ")";
numero    = digito, { digito };
digito    = "0" | "1" | "2" | "3" | "4" | "5" | "6" | "7" | "8" | "9";
@endebnf
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=PY_LCsIwEEX3-YphVq1GfNYHodBfqXYqWTSRNIKg_rvkpnVzuMwc5tGMsQ1Rrq5X8noEGa13VFOUMFjnNb2p4CXTh3jFpZ7r9DVqjkQ19e0t-pDtBex1snM5yVOC7J6DBJ-kgjX9t2riko2aujA7e7cRR-SUJk0Jfd5g1xbcgXvwAFbgETyBZ_DCRjXiuvT1Dw)

La {numref}`fig-uml-no-uml-ebnf` dibuja una pista por regla. En `expresion`, tras el primer `termino` hay un lazo de retorno que permite repetir "operador + término" las veces que haga falta. La precedencia de operadores sale de la estructura: la multiplicación está definida en un nivel más profundo (`termino`) que la suma, por lo que se agrupa primero. La regla `factor` es recursiva (vuelve a `expresion` entre paréntesis), y eso se ve como una referencia a otra pista.

## Expresiones regulares

### Concepto

Una **expresión regular** describe un patrón de texto de forma compacta. Su notación es densa y cuesta leerla; PlantUML la convierte en un diagrama de recorrido en el que cada elemento del patrón es una caja y las repeticiones son lazos. Sirve para explicar y validar un patrón antes de ponerlo en el código.

### Sintaxis

```{code} plantuml
@startregex
^[a-z]+\.[a-z]+@(unrn|gmail)\.(edu\.ar|com)$
@endregex
```

El cuerpo del bloque es la expresión regular, en una sola línea. Sus piezas son:

- `^` y `$` anclan al inicio y al fin del texto.
- `[a-z]+` es una o más letras minúsculas.
- `\.` es un punto literal.
- `(unrn|gmail)` es una alternativa dentro de un grupo.
- `edu\.ar|com` ofrece dos finales posibles.

### Resultado

:::{plantuml}
:caption: Expresión regular para un correo electrónico simple.
:label: fig-uml-no-uml-regex
:width: 90%

@startregex
^[a-z]+\.[a-z]+@(unrn|gmail)\.(edu\.ar|com)$
@endregex
:::

[Abrir y editar en dibu-web](https://ingcom-unrn.github.io/dibu-web/#z=cyguSSwqKUpNT63giotO1K2K1Y7Rg9AOGqV5RXk16bmJmTmaMXoaqSmlMXqJRTXJ-bmaKlwOqXkpYG0A)

La {numref}`fig-uml-no-uml-regex` se lee de izquierda a derecha: primero letras, un punto, otras letras, la arroba, un dominio elegido entre dos, un punto y una terminación elegida entre dos. Cada bifurcación del diagrama corresponde a un `|` del patrón y cada lazo a un `+`.

## Resumen

- PlantUML dibuja datos y modelos con el mismo flujo de trabajo que UML: texto fuente, versionado y regeneración.
- Los diagramas no-UML necesitan su propio par `@start*` / `@end*` dentro de la directiva `{plantuml}`; Crow's Foot es la excepción porque va dentro de `@startuml`.
- JSON, YAML y HCL se visualizan como árboles; `#highlight` marca los datos que se quieren destacar.
- Crow's Foot expresa cardinalidades con símbolos en los extremos de la línea y refleja el esquema físico; Chen representa el nivel conceptual con relaciones como elementos propios.
- EBNF y las expresiones regulares se dibujan como diagramas de sintaxis, donde las alternativas son bifurcaciones y las repeticiones son lazos.
- Error a evitar: poner una arroba suelta en prosa. En el texto, toda palabra que empiece con ella debe ir en código inline para que MyST no la tome como una cita.

## Ejercicios

```{exercise}
:label: ex-uml-no-uml-datos-json

Dibujá en `@startjson` el documento de un libro con título, autor (objeto con nombre y país), año y una lista de tres géneros. Resaltá el nombre del autor.
```

:::{solution} ex-uml-no-uml-datos-json
:class: dropdown

```{code} plantuml
@startjson
#highlight "autor" / "nombre"
{
  "titulo": "Ficciones",
  "autor": { "nombre": "Jorge Luis Borges", "pais": "Argentina" },
  "anio": 1944,
  "generos": ["cuento", "fantasía", "ensayo"]
}
@endjson
```

El `#highlight` encadena la clave del objeto con la del campo. Los géneros van como arreglo.
:::

```{exercise}
:label: ex-uml-no-uml-datos-crowsfoot

Modelá en Crow's Foot una biblioteca: un `Socio` puede tener cero o muchos `Prestamo`, y cada `Prestamo` es de exactamente un `Libro`. Indicá claves primarias, foráneas y atributos obligatorios.
```

:::{solution} ex-uml-no-uml-datos-crowsfoot
:class: dropdown

```{code} plantuml
@startuml
hide circle
entity Socio {
  *id : number <<PK>>
  --
  *nombre : text
}
entity Libro {
  *isbn : text <<PK>>
  --
  *titulo : text
}
entity Prestamo {
  *id : number <<PK>>
  --
  *socio_id : number <<FK>>
  *isbn : text <<FK>>
  fecha : date
}
Socio ||--o{ Prestamo
Libro ||--o{ Prestamo
@enduml
```

Cada préstamo referencia a un solo socio y a un solo libro; del lado de las entidades fuertes, la cardinalidad es "cero o muchos".
:::

```{exercise}
:label: ex-uml-no-uml-datos-ebnf

Escribí en EBNF una gramática para un número entero con signo opcional (`+` o `-`) seguido de uno o más dígitos. Explicá qué operador usás para cada parte.
```

:::{solution} ex-uml-no-uml-datos-ebnf
:class: dropdown

```{code} plantuml
@startebnf
entero = [ "+" | "-" ], digito, { digito };
digito = "0" | "1" | "2" | "3" | "4" | "5" | "6" | "7" | "8" | "9";
@endebnf
```

Los corchetes `[ ]` expresan el signo opcional; la llave `{ }` permite repetir dígitos cero o más veces, y el primer `digito` obligatorio garantiza que haya al menos uno.
:::

## Próximo paso

Para seguir, conviene pasar a [planificación y jerarquías](planificacion_y_jerarquias.md), donde PlantUML se usa para organizar tiempo, tareas e ideas con diagramas de Gantt, mapas mentales, WBS, tableros y cronologías.
