# Ejercicio 030 - Relaciones simples para equipo de streaming

## Descripción y Objetivo

Este proyecto corresponde al **Ejercicio 030** del nivel **Básico Aplicado** de Campuslands MySQL.

La temática del ejercicio es un **equipo de streaming**. El objetivo es practicar relaciones simples entre tablas utilizando MySQL, construyendo una solución organizada que pueda ejecutarse desde cero y que permita realizar consultas útiles sobre los equipos utilizados por diferentes streamers.

La solución representa un escenario sencillo en el que existen streamers y cada streamer puede disponer de uno o varios equipos para realizar sus transmisiones.

Los equipos pueden pertenecer a diferentes categorías como:

* Computador.
* Audio.
* Cámara.
* Iluminación.
* Accesorios.
* Video.

Además, cada equipo posee información sobre su precio, cantidad y estado.

El ejercicio permite practicar principalmente:

* Creación de tablas relacionadas.
* Claves primarias.
* Claves foráneas.
* Relaciones uno a muchos.
* Restricciones.
* Inserción de datos.
* `INNER JOIN`.
* `LEFT JOIN`.
* `GROUP BY`.
* `COUNT()`.
* `SUM()`.
* `AVG()`.
* Subconsultas.
* Filtros.
* Ordenamientos.
* Alias para reportes.
* Cálculos mediante operaciones aritméticas.

---

# Objetivo alcanzado

La solución cumple los requisitos mínimos establecidos en el README original.

Se utiliza exclusivamente MySQL y se implementa una relación simple entre dos tablas.

La solución contiene:

* 2 tablas.
* 5 streamers.
* 12 equipos de streaming.
* Más de 8 registros mínimos.
* 8 consultas.
* Una clave primaria en cada tabla.
* Una clave foránea para representar la relación.
* Restricciones `NOT NULL`.
* Restricciones `UNIQUE`.
* Restricciones `CHECK`.
* Filtros.
* Ordenamientos.
* Cálculos.
* Reportes utilizando alias.
* Consultas mediante relaciones entre tablas.

---

# Modelo de Datos y Estructura

El modelo está compuesto por dos tablas:

```text
streamers
    |
    | 1
    |
    | N
    v
equipos_streaming
```

La relación es de tipo **uno a muchos (1:N)**.

Un streamer puede tener varios equipos.

Cada equipo pertenece a un único streamer.

---

# Tabla `streamers`

La tabla `streamers` representa a los creadores de contenido que utilizan los equipos de streaming.

## Columnas

| Columna       | Tipo           | Descripción          |
| ------------- | -------------- | -------------------- |
| `id_streamer` | `INT`          | Identificador único  |
| `nombre`      | `VARCHAR(100)` | Nombre del streamer  |
| `canal`       | `VARCHAR(100)` | Nombre del canal     |
| `plataforma`  | `VARCHAR(50)`  | Plataforma principal |
| `estado`      | `VARCHAR(20)`  | Estado del streamer  |

## Clave primaria

La columna:

```sql
id_streamer
```

es la clave primaria.

Se utiliza `AUTO_INCREMENT` para generar identificadores automáticamente.

## Restricción UNIQUE

La columna `canal` posee una restricción `UNIQUE`.

Esto evita que dos streamers tengan exactamente el mismo nombre de canal.

## Restricción CHECK

El estado únicamente puede ser:

```text
activo
inactivo
```

Esto evita valores de estado inconsistentes.

---

# Tabla `equipos_streaming`

La tabla `equipos_streaming` representa los diferentes equipos utilizados por los streamers.

## Columnas

| Columna         | Tipo            | Descripción                     |
| --------------- | --------------- | ------------------------------- |
| `id_equipo`     | `INT`           | Identificador único             |
| `streamer_id`   | `INT`           | Streamer propietario del equipo |
| `nombre_equipo` | `VARCHAR(100)`  | Nombre del equipo               |
| `categoria`     | `VARCHAR(50)`   | Categoría del equipo            |
| `precio`        | `DECIMAL(10,2)` | Precio del equipo               |
| `cantidad`      | `INT`           | Cantidad de unidades            |
| `estado`        | `VARCHAR(20)`   | Estado del equipo               |

---

# Relación entre las tablas

La relación se establece mediante:

```text
streamers.id_streamer
```

y:

```text
equipos_streaming.streamer_id
```

En SQL se representa mediante la clave foránea:

```sql
FOREIGN KEY (streamer_id)
REFERENCES streamers(id_streamer)
```

Esto garantiza que un equipo solamente pueda estar asociado con un streamer existente.

La relación permite realizar consultas utilizando `JOIN`.

---

# Restricciones

## Precio

El precio no puede ser negativo:

```sql
CHECK (precio >= 0)
```

## Cantidad

La cantidad debe ser mayor que cero:

```sql
CHECK (cantidad > 0)
```

## Estado del equipo

Los estados permitidos son:

```text
operativo
mantenimiento
reemplazado
```

Esto permite clasificar los equipos sin utilizar valores arbitrarios.

---

# Instrucciones de Ejecución Paso a Paso

## 1. Preparar el entorno

Abrir MySQL desde el entorno utilizado para el proyecto.

La solución utiliza la base de datos:

```text
campuslands_mysql
```

El archivo DDL crea la base de datos automáticamente si no existe.

---

## 2. Ejecutar el DDL

Primero ejecutar:

```text
ddl/schema.sql
```

Este archivo:

1. Crea la base de datos si no existe.
2. Selecciona `campuslands_mysql`.
3. Elimina las tablas anteriores del ejercicio si existen.
4. Crea `streamers`.
5. Crea `equipos_streaming`.
6. Define claves primarias.
7. Define la relación mediante clave foránea.
8. Define las restricciones.

---

## 3. Ejecutar el DML

Después del DDL ejecutar:

```text
dml/inserts.sql
```

Este archivo inserta:

* 5 streamers.
* 12 equipos.

Los equipos están distribuidos entre diferentes streamers y categorías.

También existen diferentes estados para poder comprobar filtros.

---

## 4. Ejecutar el DQL

Finalmente ejecutar:

```text
dql/consultas.sql
```

Este archivo contiene 8 consultas que permiten analizar la información.

Las consultas incluyen:

* `INNER JOIN`.
* `LEFT JOIN`.
* `WHERE`.
* `ORDER BY`.
* `GROUP BY`.
* `COUNT()`.
* `SUM()`.
* `AVG()`.
* Subconsultas.
* `LIMIT`.
* Cálculos de valor total.

---

# Decisiones Técnicas y Arquitectura

## Uso de MySQL

El ejercicio solicita explícitamente MySQL, por lo que todos los scripts utilizan sintaxis compatible con MySQL.

La base de datos utilizada es:

```text
campuslands_mysql
```

---

## Separación de responsabilidades

La solución se divide en tres archivos principales:

```text
ddl/schema.sql
dml/inserts.sql
dql/consultas.sql
```

El DDL contiene la estructura.

El DML contiene los datos.

El DQL contiene las consultas.

Esta separación facilita la revisión y mantenimiento del proyecto.

---

# Diseño relacional

Se utilizaron dos tablas porque la temática requiere representar una relación entre un streamer y los equipos que utiliza.

La relación es:

```text
Un streamer → muchos equipos
```

Esto evita repetir información del streamer dentro de cada equipo.

Por ejemplo, el nombre, canal y plataforma del streamer se almacenan una sola vez en `streamers`.

La tabla `equipos_streaming` únicamente necesita guardar el identificador del streamer mediante `streamer_id`.

---

# Características de MySQL utilizadas

La solución utiliza:

* `CREATE DATABASE IF NOT EXISTS`.
* `DROP TABLE IF EXISTS`.
* `CREATE TABLE`.
* `PRIMARY KEY`.
* `AUTO_INCREMENT`.
* `FOREIGN KEY`.
* `ON UPDATE CASCADE`.
* `ON DELETE CASCADE`.
* `NOT NULL`.
* `DEFAULT`.
* `UNIQUE`.
* `CHECK`.
* `INSERT INTO`.
* `INNER JOIN`.
* `LEFT JOIN`.
* `WHERE`.
* `GROUP BY`.
* `ORDER BY`.
* `COUNT()`.
* `SUM()`.
* `AVG()`.
* Subconsultas.
* `LIMIT`.

Estas características son suficientes para cumplir los requisitos sin introducir complejidad innecesaria para un ejercicio básico aplicado.

---

# Desglose de Consultas DQL

## Consulta 1 - Streamers y sus equipos

La primera consulta relaciona las dos tablas mediante `INNER JOIN`.

Permite responder:

> ¿Qué equipos utiliza cada streamer?

También muestra la plataforma y categoría de cada equipo.

---

## Consulta 2 - Equipos operativos

La segunda consulta filtra únicamente los equipos cuyo estado sea:

```text
operativo
```

Después ordena los resultados por precio descendente.

Permite identificar los equipos operativos más costosos.

---

## Consulta 3 - Valor total de los equipos

Esta consulta calcula:

```text
precio × cantidad
```

para obtener el valor total asociado a cada registro de equipo.

El resultado utiliza el alias:

```text
valor_total
```

Esto facilita la interpretación del reporte.

---

## Consulta 4 - Inversión por streamer

La cuarta consulta agrupa los equipos por streamer.

Utiliza:

```text
COUNT()
```

para contar los equipos y:

```text
SUM()
```

para calcular la inversión total.

Permite responder:

> ¿Cuánto ha invertido cada streamer en sus equipos registrados?

---

## Consulta 5 - Equipos por categoría

La consulta agrupa los equipos por categoría.

Permite conocer:

* Cantidad de equipos registrados.
* Cantidad total de unidades.

Esto permite identificar qué categorías tienen mayor presencia.

---

## Consulta 6 - Equipos de streamers activos

La consulta utiliza `LEFT JOIN` para relacionar los streamers con sus equipos.

Después filtra únicamente los streamers activos.

El resultado muestra la cantidad de equipos de cada streamer activo.

---

## Consulta 7 - Equipos superiores al precio promedio

Esta consulta utiliza una subconsulta:

```sql
SELECT AVG(precio)
FROM equipos_streaming
```

Primero obtiene el precio promedio de todos los equipos.

Después muestra únicamente los equipos cuyo precio sea superior a ese promedio.

Esto permite identificar equipos con un valor superior al promedio general.

---

## Consulta 8 - Equipo más costoso

La última consulta ordena los equipos por precio descendente y utiliza:

```sql
LIMIT 1
```

para obtener el equipo con mayor precio registrado.

---

# Orden de ejecución

Los archivos deben ejecutarse exactamente en este orden:

```text
1. ddl/schema.sql
2. dml/inserts.sql
3. dql/consultas.sql
```

El DDL debe ejecutarse primero porque crea las tablas necesarias.

Después se ejecuta el DML para insertar los registros.

Finalmente se ejecuta el DQL para realizar las consultas.

---

# Resultado esperado

Al completar correctamente el ejercicio:

* La base de datos `campuslands_mysql` debe existir.
* Debe existir la tabla `streamers`.
* Debe existir la tabla `equipos_streaming`.
* Las tablas deben estar relacionadas mediante una clave foránea.
* Deben existir 5 streamers.
* Deben existir 12 equipos.
* Los equipos deben estar asociados a streamers existentes.
* Las restricciones deben impedir valores inválidos.
* Las consultas deben ejecutarse correctamente.
* Los reportes deben mostrar información útil sobre el equipo de streaming.

---

# Estructura de la resolución

La solución se encuentra organizada de la siguiente manera:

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

Esta estructura permite separar claramente la definición de la base de datos, los datos, las consultas y las evidencias.
