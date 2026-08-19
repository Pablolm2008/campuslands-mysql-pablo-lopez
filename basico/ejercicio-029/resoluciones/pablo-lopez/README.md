# Ejercicio 029 - Fechas básicas para marketplace de accesorios

## Descripción y Objetivo

Este proyecto corresponde al **Ejercicio 029** del nivel **Básico** de Campuslands MySQL.

La temática utilizada es un **marketplace de accesorios**. El objetivo principal del ejercicio es practicar el manejo básico de fechas en MySQL mediante una estructura de datos sencilla, coherente y fácil de verificar.

La solución representa un catálogo de accesorios publicados dentro de un marketplace. Para cada accesorio se almacena información básica como su nombre, categoría, precio, fecha de publicación, fecha de actualización y estado.

El ejercicio permite practicar:

* Creación de tablas en MySQL.
* Uso del tipo de dato `DATE`.
* Inserción de registros.
* Filtros utilizando fechas.
* Ordenamiento por fechas.
* Cálculo de diferencias entre fechas.
* Extracción de información de fechas mediante funciones de MySQL.
* Agrupación de registros.
* Conteo y promedios.
* Uso de alias claros para reportes.
* Organización de SQL mediante DDL, DML y DQL.

La solución fue diseñada para poder ejecutarse desde cero siguiendo el orden:

1. DDL.
2. DML.
3. DQL.

---

## Objetivo alcanzado

La solución cumple los requisitos mínimos establecidos para el ejercicio:

* Utiliza exclusivamente MySQL.
* Utiliza nombres claros y consistentes.
* Utiliza una tabla relacionada directamente con la temática del marketplace.
* Utiliza fechas mediante el tipo `DATE`.
* Incluye restricciones de validación.
* Contiene más de 8 registros.
* Contiene más de 5 consultas.
* Permite realizar filtros por fechas.
* Permite ordenar información por fechas.
* Permite realizar cálculos relacionados con fechas.
* Incluye consultas de agrupación y agregación.
* Los datos permiten comprobar diferentes casos y estados.

---

# Modelo de Datos y Estructura

La solución utiliza una única tabla denominada `accesorios`.

La tabla representa los productos o accesorios disponibles dentro del marketplace.

## Tabla `accesorios`

La tabla contiene los siguientes campos:

| Campo                 | Tipo            | Descripción                             |
| --------------------- | --------------- | --------------------------------------- |
| `id_accesorio`        | `INT`           | Identificador único del accesorio       |
| `nombre`              | `VARCHAR(100)`  | Nombre comercial del accesorio          |
| `categoria`           | `VARCHAR(50)`   | Categoría a la que pertenece            |
| `precio`              | `DECIMAL(10,2)` | Precio del accesorio                    |
| `fecha_publicacion`   | `DATE`          | Fecha en que el accesorio fue publicado |
| `fecha_actualizacion` | `DATE`          | Fecha de última actualización           |
| `estado`              | `VARCHAR(20)`   | Estado actual del accesorio             |

## Clave primaria

La columna `id_accesorio` funciona como clave primaria.

Se utiliza:

```sql
PRIMARY KEY
```

Esto garantiza que cada accesorio pueda identificarse de manera única.

Además, el campo utiliza:

```sql
AUTO_INCREMENT
```

para que MySQL genere automáticamente los identificadores.

---

## Restricciones

La tabla utiliza diferentes restricciones para mantener la integridad de los datos.

### Restricción de precio

El precio no puede ser negativo:

```sql
CHECK (precio >= 0)
```

Esto evita almacenar valores de precio inválidos.

### Restricción de estado

El estado solamente puede tener uno de los valores definidos:

```sql
CHECK (estado IN ('activo', 'agotado', 'inactivo'))
```

Esto mantiene consistentes los estados de los accesorios.

### Restricción relacionada con fechas

La fecha de actualización no puede ser anterior a la fecha de publicación:

```sql
CHECK (
    fecha_actualizacion IS NULL
    OR fecha_actualizacion >= fecha_publicacion
)
```

Esta validación mantiene una secuencia temporal lógica.

---

# Tipos de datos utilizados

## `INT`

Se utiliza para el identificador del accesorio.

```sql
id_accesorio INT AUTO_INCREMENT
```

## `VARCHAR`

Se utiliza para información textual como:

* Nombre.
* Categoría.
* Estado.

## `DECIMAL(10,2)`

Se utiliza para almacenar precios.

Este tipo permite mantener precisión decimal para valores monetarios.

## `DATE`

Es el tipo principal relacionado con el objetivo del ejercicio.

Se utiliza para:

```text
fecha_publicacion
fecha_actualizacion
```

El tipo `DATE` permite almacenar fechas sin necesidad de almacenar una hora.

---

# Instrucciones de Ejecución Paso a Paso

## 1. Preparar el entorno

Abrir MySQL mediante el entorno utilizado para el proyecto.

La solución utiliza la base de datos:

```sql
campuslands_mysql
```

El archivo `schema.sql` crea la base de datos si todavía no existe.

---

## 2. Ejecutar el DDL

Primero debe ejecutarse:

```text
ddl/schema.sql
```

Este archivo:

1. Crea la base de datos `campuslands_mysql` si no existe.
2. Selecciona la base de datos.
3. Elimina la tabla `accesorios` si existe.
4. Crea nuevamente la tabla.
5. Define la clave primaria.
6. Define los tipos de datos.
7. Define las restricciones.

El orden es importante porque los demás scripts dependen de la tabla creada.

---

## 3. Ejecutar el DML

Después del DDL debe ejecutarse:

```text
dml/inserts.sql
```

Este archivo inserta 10 accesorios.

Los registros contienen diferentes:

* Categorías.
* Precios.
* Fechas de publicación.
* Fechas de actualización.
* Estados.

Esto permite realizar pruebas de filtros y consultas relacionadas con fechas.

---

## 4. Ejecutar el DQL

Finalmente se ejecuta:

```text
dql/consultas.sql
```

Este archivo contiene las consultas necesarias para verificar el comportamiento de la base de datos.

Las consultas permiten comprobar:

* Ordenamiento por fecha.
* Filtros por rangos de fechas.
* Fechas posteriores a una fecha determinada.
* Diferencia de días.
* Fechas de actualización.
* Agrupación por mes.
* Último accesorio publicado.
* Agrupación por categoría.
* Conteo de registros.
* Precio promedio.

---

# Decisiones Técnicas y Arquitectura

## Uso de MySQL

El ejercicio requiere explícitamente utilizar MySQL, por lo que toda la solución fue desarrollada utilizando sintaxis compatible con MySQL.

La base de datos utilizada es:

```text
campuslands_mysql
```

---

## Diseño de la tabla

Se utiliza una única entidad porque los requisitos del ejercicio no requieren múltiples entidades ni relaciones complejas.

La entidad principal es:

```text
accesorios
```

Esta decisión evita agregar complejidad innecesaria y mantiene el ejercicio enfocado en el manejo de fechas.

---

## Uso de `DATE`

El tipo `DATE` es apropiado porque el ejercicio está orientado al manejo de fechas básicas.

Se almacenan:

```text
fecha_publicacion
fecha_actualizacion
```

Esto permite realizar operaciones como:

```sql
BETWEEN
```

para rangos de fechas,

```sql
DATEDIFF()
```

para diferencias entre fechas,

```sql
YEAR()
```

para obtener el año,

```sql
MONTH()
```

para obtener el número de mes,

y:

```sql
MONTHNAME()
```

para obtener el nombre del mes.

---

## Restricciones

Se implementaron restricciones para mantener la calidad de los datos.

La restricción del precio evita valores negativos.

La restricción del estado evita valores diferentes de los estados permitidos.

La restricción de fechas garantiza que una actualización no ocurra antes de la publicación.

Estas validaciones ayudan a conservar la integridad de la información.

---

# Características de MySQL utilizadas

La solución utiliza características básicas de MySQL como:

* `CREATE DATABASE IF NOT EXISTS`.
* `CREATE TABLE`.
* `DROP TABLE IF EXISTS`.
* `PRIMARY KEY`.
* `AUTO_INCREMENT`.
* `NOT NULL`.
* `DEFAULT`.
* `CHECK`.
* `INSERT INTO`.
* `SELECT`.
* `WHERE`.
* `BETWEEN`.
* `ORDER BY`.
* `GROUP BY`.
* `COUNT()`.
* `AVG()`.
* `DATEDIFF()`.
* `YEAR()`.
* `MONTH()`.
* `MONTHNAME()`.
* `LIMIT`.
* Alias mediante `AS`.

Estas características son suficientes para cumplir el objetivo sin agregar complejidad innecesaria.

---

# Desglose de Consultas DQL

## Consulta 1 - Ordenamiento por fecha

La primera consulta muestra los accesorios ordenados desde el más recientemente publicado hasta el más antiguo.

Utiliza:

```sql
ORDER BY fecha_publicacion DESC
```

Esta consulta permite analizar la antigüedad de las publicaciones.

---

## Consulta 2 - Publicaciones del segundo trimestre

La segunda consulta utiliza:

```sql
BETWEEN '2026-04-01' AND '2026-06-30'
```

para identificar los accesorios publicados durante el segundo trimestre de 2026.

Esto permite practicar filtros utilizando rangos de fechas.

---

## Consulta 3 - Publicaciones posteriores a junio

La tercera consulta busca productos publicados después del 30 de junio de 2026.

Utiliza:

```sql
WHERE fecha_publicacion > '2026-06-30'
```

Esto permite practicar comparaciones directas entre fechas.

---

## Consulta 4 - Días desde la publicación

La cuarta consulta utiliza:

```sql
DATEDIFF()
```

para calcular cuántos días han transcurrido desde la publicación de cada accesorio activo hasta el 18 de agosto de 2026.

La fecha de referencia es fija para que los resultados sean reproducibles durante la revisión.

---

## Consulta 5 - Tiempo hasta la actualización

Esta consulta compara:

```text
fecha_publicacion
```

con:

```text
fecha_actualizacion
```

y calcula mediante `DATEDIFF()` cuántos días pasaron entre ambas fechas.

Esto permite comprobar que los registros contienen fechas coherentes.

---

## Consulta 6 - Accesorios publicados por mes

La sexta consulta utiliza:

```sql
MONTH()
```

y:

```sql
MONTHNAME()
```

para agrupar los accesorios según el mes de publicación.

También utiliza:

```sql
COUNT(*)
```

para determinar cuántos accesorios fueron publicados en cada mes.

---

## Consulta 7 - Último accesorio publicado

La séptima consulta ordena los accesorios de manera descendente por fecha y utiliza:

```sql
LIMIT 1
```

para obtener únicamente el accesorio publicado más recientemente.

---

## Consulta 8 - Reporte por categoría

La última consulta agrupa los accesorios activos por categoría.

Utiliza:

```sql
COUNT(*)
```

para conocer la cantidad de accesorios por categoría y:

```sql
AVG(precio)
```

para calcular el precio promedio.

El resultado se ordena por precio promedio descendente.

---

# Orden de ejecución

Los archivos deben ejecutarse en este orden:

```text
1. ddl/schema.sql
2. dml/inserts.sql
3. dql/consultas.sql
```

No se recomienda ejecutar el DML antes del DDL porque la tabla debe existir previamente.

---

# Resultado esperado

Al finalizar la ejecución:

* La base de datos `campuslands_mysql` debe existir.
* La tabla `accesorios` debe existir.
* Deben existir 10 registros.
* Los registros deben contener fechas válidas.
* Las consultas deben ejecutarse sin errores.
* Los resultados deben permitir comprobar filtros, ordenamientos, cálculos y agrupaciones relacionadas con las fechas.

---

# Estructura de archivos

La resolución está organizada separando las responsabilidades:

```text
pablo-lopez/
├── ddl/
│   └── schema.sql
├── dml/
│   └── inserts.sql
├── dql/
│   └── consultas.sql
├── evidencias/
│   └── README.md
└── README.md
```

Esta organización facilita la revisión y permite identificar rápidamente qué archivo corresponde a la estructura, los datos, las consultas y las evidencias.
