---
title: "Singleton"
description: Patrón de diseño Singleton con ejemplos y diagramas UML.
---

(patron-singleton)=
# Singleton

:::{note} Hoja de ruta del capítulo

**Objetivo.** Comprender las ideas centrales de **Singleton** y usarlas como base para el resto del recorrido.

**Prerrequisitos.** Conviene haber leído [el material inmediatamente anterior](indice.md) para llegar con el hilo de la parte fresco.

**Desarrollo.** El desarrollo del capítulo aparece en las secciones que siguen. Conviene recorrerlas en orden y volver al resumen antes de pasar al siguiente tema.
:::

## Definición

El patrón **Singleton** (Instancia Única) es un patrón de diseño creacional que garantiza que una clase tenga una única instancia y proporciona un punto de acceso global a ella. 

Restringe la creación de objetos de una clase a una sola instancia, lo cual es útil cuando se necesita un objeto único para coordinar acciones en todo el sistema, como un gestor de configuración o un pool de conexiones.

## Origen e Historia

Formalizado por el GoF en 1994, el Singleton es quizás el patrón más conocido (y a veces el más abusado). Su origen se remonta a la necesidad de gestionar recursos compartidos de hardware o software que, por su naturaleza, no pueden o no deben tener múltiples controladores (como una cola de impresión o un sistema de logs).

## Motivacion

La necesidad del Singleton surge cuando:
- Se requiere exactamente una instancia de una clase para evitar inconsistencias.
- Esa instancia debe ser accesible de forma sencilla desde cualquier parte del código.
- Se desea evitar la creación costosa de múltiples objetos idénticos.

```java
// Motivación: Acceso centralizado y único
public class Logger {
    // Si cada clase crea su propio Logger, 
    // ¿quién coordina la escritura en el archivo único?
}
```

## Contexto

Se aplica en situaciones donde:
- El control de un recurso compartido debe ser centralizado.
- El acceso global es preferible a pasar la instancia por todos los constructores (aunque esto último suele ser mejor para la testabilidad).
- La inicialización perezosa (*lazy initialization*) es deseable para ahorrar recursos si la instancia nunca se solicita.

### Cuando aplica

- **Gestores de Configuración:** Un único objeto que carga y provee los parámetros de la aplicación.
- **Pools de Conexiones:** Para administrar un número limitado de conexiones a una base de datos.
- **Sistemas de Logs:** Para asegurar que todos los mensajes de error se escriban en el mismo destino de forma ordenada.
- **Cachés de Aplicación:** Un almacén de datos temporal compartido por todos los módulos.

### Cuando no aplica

- **Cuando el estado global es innecesario:** No uses Singleton solo para evitar pasar parámetros.
- **Cuando se requieren múltiples instancias en el futuro:** Si existe la mínima posibilidad de necesitar dos instancias (ej. dos bases de datos distintas), Singleton será un obstáculo.
- **En pruebas unitarias estrictas:** Los Singletons introducen un estado global que hace que las pruebas no sean aisladas ni deterministas.

## Consecuencias de su uso

### Positivas

- **Garantiza una única instancia:** Elimina el riesgo de duplicidad de recursos.
- **Acceso controlado:** El Singleton puede gestionar quién y cómo accede a sus métodos.
- **Inicialización perezosa:** El objeto solo se crea cuando realmente se necesita.

### Negativas

- **Dificultad para probar (Testability):** Al ser global, no se puede "resetear" fácilmente entre pruebas unitarias sin hacks.
- **Acoplamiento oculto:** Las clases que usan el Singleton dependen de él de forma implícita, lo que dificulta ver el grafo de dependencias.
- **Problemas de concurrencia:** Requiere una implementación cuidadosa en entornos multi-hilo para evitar que dos hilos creen la instancia simultáneamente.
- **Viola el SRP:** La clase se encarga de su lógica de negocio Y de gestionar su propio ciclo de vida.

## Alternativas

- **Inyección de Dependencias (DI):** Es la alternativa moderna más recomendada. Un contenedor gestiona el ciclo de vida del objeto y lo "inyecta" donde se necesita, permitiendo que sea único sin ser un Singleton global.
- **Clases Estáticas (Utility Classes):** Si no hay estado y solo son métodos de utilidad.

## Estructura

### Diagramas

El constructor privado restringe la creación de instancias y la operación estática ofrece un punto de acceso común. Véase la [](#fig-singleton-clases).

:::{plantuml}
:caption: Estructura del patrón Singleton.
:label: fig-singleton-clases
:width: 80%

skinparam classAttributeIconSize 0
hide empty members

class Singleton {
    {static} -instancia: Singleton
    -Singleton()
    {static} +getInstancia() : Singleton
    +operacion()
}

:::

La primera llamada crea el objeto y las siguientes recuperan la instancia existente. Véase la [](#fig-singleton-secuencia).

:::{plantuml}
:caption: Secuencia del patrón Singleton.
:label: fig-singleton-secuencia
:width: 90%

participant "Cliente" as C
participant "Singleton (Clase)" as S
participant "Instancia" as I

C -> S: getInstancia()
activate S
alt instancia == null
    note over S: Primera vez
    create I
    S -> I: new Singleton()
    activate I
    I --> S: objeto creado
    deactivate I
else instancia != null
    note over S: Llamadas subsecuentes
end
S --> C: retorna instancia
deactivate S
C -> I: operacion()
:::

En tiempo de ejecución, la consecuencia clave de Singleton es que cualquier variable local que invoque `getInstancia()` recibe la misma referencia hacia un único objeto en el heap ({numref}`fig-singleton-memoria-runtime`).

:::{dibu}
:caption: Dos referencias distintas apuntando a la única instancia Singleton en el heap.
:label: fig-singleton-memoria-runtime
:width: 82%

type: object_heap
variant: java_oop
frames:
  - function: main
    vars:
      - {name: db1, type: DatabaseConnector, ref: DB}
      - {name: db2, type: DatabaseConnector, ref: DB}
objects:
  - id: DB
    type: DatabaseConnector
    fields:
      - {name: url, type: String, value: "jdbc:pg://db"}
:::

Como `db1` y `db2` comparten la misma dirección de memoria (`db1 == db2`), toda mutación realizada a través de una variable es inmediatamente visible desde la otra. Esa propiedad explica tanto su utilidad como el riesgo de acoplamiento oculto en pruebas unitarias.

## Ejemplos

```java
/**
 * Implementación segura para hilos (Thread-safe) en Java.
 */
public class DatabaseConnector {
    private static volatile DatabaseConnector instancia;
    
    private DatabaseConnector() {
        // Conexión costosa aquí
    }
    
    public static DatabaseConnector getInstancia() {
        if (instancia == null) {
            synchronized (DatabaseConnector.class) {
                if (instancia == null) {
                    instancia = new DatabaseConnector();
                }
            }
        }
        return instancia;
    }
}
```

## Ejercicios

```{exercise}
:label: ex-parte4-singleton-mini

En una app de escritorio, varias pantallas necesitan escribir eventos en el mismo archivo de auditoría. El equipo propone un `AuditLogger.getInstancia()`. Indicá si el problema justifica **Singleton** o si conviene otra alternativa. Señalá al menos un riesgo de diseño.
```

## Resumen

El Singleton es una herramienta potente pero peligrosa. Su simplicidad lo hace atractivo, pero su naturaleza global puede corromper la arquitectura de un sistema si se usa para ocultar dependencias. Debe reservarse para recursos que son intrínsecamente únicos en el dominio del problema.

## Próximo paso

Para seguir, conviene pasar a [el material siguiente](factory.md), donde el recorrido continúa sobre esta base.
