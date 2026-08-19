# Ejercicio 028 - Filtros por estado para academia tech

## Descripción y Objetivo

Este ejercicio implementa una solución de base de datos en MySQL inspirada en una academia tecnológica.

El objetivo principal es practicar filtros por estado mediante una entidad que represente estudiantes de una academia.

La solución permite almacenar información básica de los estudiantes, incluyendo su nombre, correo, programa académico, nivel, promedio y estado.

El ejercicio demuestra el uso de:

* Creación de tablas.
* Tipos de datos apropiados.
* Claves primarias.
* Restricciones `NOT NULL`.
* Restricciones `UNIQUE`.
* Restricciones `CHECK`.
* Inserción de datos.
* Filtros mediante `WHERE`.
* Comparaciones de estados.
* Ordenamiento.
* Funciones de agregación.
* Agrupamiento.
* Ranking mediante `ORDER BY` y `LIMIT`.
* Alias claros para reportes.

La solución está diseñada para ejecutarse desde cero siguiendo el orden:

```text
DDL → DML → DQL
```

---

## Modelo de Datos y Estructura

La solución utiliza una única entidad principal:

```text
estudiantes_academia
```

El README del ejercicio no exige múltiples tablas ni relaciones entre entidades, por lo que se mantiene un modelo sencillo y apropiado para un ejercicio básico.

### Tabla `estudiantes_academia`

| Columna         | Tipo de dato   | Restricciones               | Descripción           |
| --------------- | -------------- | --------------------------- | --------------------- |
| `id_estudiante` | `INT UNSIGNED` | PRIMARY KEY, AUTO_INCREMENT | Identificador único   |
| `nombre`        | `VARCHAR(60)`  | NOT NULL                    | Nombre completo       |
| `correo`        | `VARCHAR(100)` | NOT NULL, UNIQUE            | Correo del estudiante |
| `programa`      | `VARCHAR(50)`  | NOT NULL                    | Programa académico    |
| `nivel`         | `VARCHAR(20)`  | NOT NULL                    | Nivel académico       |
| `promedio`      | `DECIMAL(4,2)` | NOT NULL, CHECK             | Promedio académico    |
| `estado`        | `VARCHAR(20)`  | NOT NULL, CHECK             | Estado del estudiante |

---

## Descripción de las columnas

### `id_estudiante`

Es el identificador único de cada estudiante.

Se utiliza:

```sql
INT UNSIGNED AUTO_INCREMENT PRIMARY KEY
```

para permitir que MySQL genere automáticamente un identificador para cada registro.

---

### `nombre`

Almacena el nombre completo del estudiante.

Se utiliza:

```sql
VARCHAR(60) NOT NULL
```

porque todos los estudiantes deben tener un nombre.

---

### `correo`

Almacena el correo electrónico del estudiante.

Tiene las restricciones:

```sql
NOT NULL
UNIQUE
```

Esto significa que el correo es obligatorio y no puede repetirse entre estudiantes.

---

### `programa`

Representa el programa académico en el que se encuentra el estudiante.

Ejemplos utilizados:

* Desarrollo de Software.
* Análisis de Datos.
* Desarrollo Web.
* Bases de Datos.
* Ciencia de Datos.

---

### `nivel`

Representa el nivel académico del estudiante.

Los datos de prueba utilizan:

* Básico.
* Intermedio.
* Avanzado.

---

### `promedio`

Representa el promedio académico del estudiante.

Se utiliza:

```sql
DECIMAL(4,2)
```

porque el ejercicio recomienda utilizar `DECIMAL` cuando se requiere precisión.

La validación:

```sql
CHECK (promedio BETWEEN 0.00 AND 5.00)
```

garantiza que el promedio permanezca dentro de la escala utilizada.

---

### `estado`

Es el campo principal del ejercicio porque permite practicar filtros por estado.

Los estados permitidos son:

```text
activo
inactivo
graduado
retirado
```

La restricción utilizada es:

```sql
CHECK (estado IN ('activo', 'inactivo', 'graduado', 'retirado'))
```

Esto evita insertar estados diferentes a los definidos para la solución.

---

## Instrucciones de Ejecución Paso a Paso

Los scripts deben ejecutarse en este orden:

```text
1. DDL
2. DML
3. DQL
```

---

## Paso 1 - Ejecutar `schema.sql`

El archivo:

```text
ddl/schema.sql
```

crea la base de datos `campuslands_mysql` y la tabla `estudiantes_academia`.

Puede ejecutarse mediante:

```sql
SOURCE ./basico/ejercicio-028/resoluciones/pablo-lopez/ddl/schema.sql;
```

También puede ejecutarse desde MySQL Workbench utilizando el editor SQL.

Después de ejecutarlo se recomienda comprobar la tabla:

```sql
SHOW TABLES;
```

Y revisar su estructura:

```sql
DESCRIBE estudiantes_academia;
```

---

## Paso 2 - Ejecutar `inserts.sql`

El archivo:

```text
dml/inserts.sql
```

inserta 10 estudiantes.

Se ejecuta mediante:

```sql
SOURCE ./basico/ejercicio-028/resoluciones/pablo-lopez/dml/inserts.sql;
```

Después se puede comprobar la cantidad de registros:

```sql
SELECT COUNT(*) AS total_registros
FROM estudiantes_academia;
```

El resultado esperado es:

```text
10
```

---

## Paso 3 - Ejecutar `consultas.sql`

Finalmente se ejecuta:

```text
dql/consultas.sql
```

mediante:

```sql
SOURCE ./basico/ejercicio-028/resoluciones/pablo-lopez/dql/consultas.sql;
```

Las consultas permiten comprobar los filtros por estado y obtener diferentes indicadores de los estudiantes.

---

## Decisiones Técnicas y Arquitectura

### Uso de `campuslands_mysql`

La solución utiliza:

```text
campuslands_mysql
```

como base de datos de trabajo.

Esto permite mantener el ejercicio dentro del entorno definido para el repositorio.

### Entidad principal

Se utiliza una única entidad:

```text
estudiantes_academia
```

El ejercicio es de nivel básico y no exige relaciones entre varias entidades, por lo que agregar otras tablas no sería necesario.

### Uso de `DECIMAL`

El promedio utiliza:

```sql
DECIMAL(4,2)
```

porque representa un valor que requiere precisión decimal.

### Restricciones

Se utilizan restricciones para mantener la calidad de los datos.

El promedio tiene:

```sql
CHECK (promedio BETWEEN 0.00 AND 5.00)
```

y el estado tiene:

```sql
CHECK (estado IN ('activo', 'inactivo', 'graduado', 'retirado'))
```

Además, el correo utiliza `UNIQUE`.

---

## Datos de Prueba

La solución contiene 10 registros, superando el mínimo de 8 establecido en el README.

Los datos fueron diseñados para permitir comprobar diferentes situaciones:

### Estudiantes activos

Permiten probar:

```sql
WHERE estado = 'activo'
```

### Estudiantes inactivos

Permiten comprobar que los filtros pueden diferenciar estudiantes que actualmente no están activos.

### Estudiantes graduados

Permiten consultar estudiantes que finalizaron su formación.

### Estudiantes retirados

Permiten probar filtros de exclusión utilizando:

```sql
estado <> 'retirado'
```

### Diferentes promedios

Los promedios permiten realizar:

* Ordenamientos.
* Comparaciones.
* Promedios generales.
* Máximos.
* Mínimos.
* Ranking.

---

## Desglose de Consultas DQL

### Consulta 1 - Estudiantes activos

Filtra los registros utilizando:

```sql
WHERE estado = 'activo'
```

La consulta responde:

> ¿Qué estudiantes se encuentran actualmente activos en la academia?

Los resultados se ordenan alfabéticamente por nombre.

---

### Consulta 2 - Estudiantes graduados

Utiliza:

```sql
WHERE estado = 'graduado'
```

para obtener únicamente estudiantes que finalizaron su formación.

La consulta responde:

> ¿Qué estudiantes se encuentran graduados?

Los resultados se ordenan por promedio descendente.

---

### Consulta 3 - Estudiantes no retirados

Utiliza:

```sql
WHERE estado <> 'retirado'
```

para excluir estudiantes retirados.

La consulta responde:

> ¿Qué estudiantes continúan formando parte del registro académico sin estar retirados?

---

### Consulta 4 - Activos con alto promedio

Combina dos condiciones:

```sql
WHERE estado = 'activo'
AND promedio >= 4.50
```

La consulta responde:

> ¿Qué estudiantes activos tienen un promedio igual o superior a 4.50?

---

### Consulta 5 - Top 5 de estudiantes

Utiliza:

```sql
ORDER BY promedio DESC
LIMIT 5
```

para obtener los cinco estudiantes con mayor promedio.

La consulta responde:

> ¿Cuáles son los cinco estudiantes con mayor promedio académico?

---

### Consulta 6 - Estudiantes por estado

Utiliza:

```sql
GROUP BY estado
```

junto con:

```sql
COUNT(*)
```

para contar cuántos estudiantes existen en cada estado.

La consulta responde:

> ¿Cuántos estudiantes existen en cada estado académico?

---

### Consulta 7 - Indicadores generales

Utiliza:

```sql
COUNT(*)
AVG(promedio)
MAX(promedio)
MIN(promedio)
```

La consulta responde:

> ¿Cuál es la cantidad total de estudiantes y cuáles son los principales indicadores de promedio?

---

### Consulta 8 - Reporte de estudiantes activos

Genera un reporte utilizando alias claros:

```sql
nombre AS estudiante
```

```sql
programa AS programa_academico
```

```sql
estado AS estado_actual
```

La consulta responde:

> ¿Cómo se puede presentar un reporte ordenado de los estudiantes activos?

---

## Cumplimiento de Requisitos

La solución cumple los requisitos establecidos en el README del ejercicio:

* Utiliza MySQL.
* Utiliza nombres de tablas y columnas consistentes.
* Define una entidad principal.
* Aplica restricciones relacionadas con el problema.
* Utiliza un campo de estado.
* Contiene 10 registros.
* Supera el mínimo de 8 registros.
* Contiene 8 consultas.
* Supera el mínimo de 5 consultas.
* Incluye filtros por estado.
* Incluye ordenamientos.
* Incluye cálculos.
* Incluye funciones de agregación.
* Incluye un ranking Top 5.
* Utiliza alias claros en reportes.
* Separa DDL, DML y DQL.
* Mantiene una solución sencilla acorde con el nivel básico.

---

## Validación Final

Para comprobar la cantidad de registros:

```sql
SELECT COUNT(*) AS total_registros
FROM estudiantes_academia;
```

Debe devolver:

```text
10
```

Para comprobar la estructura:

```sql
DESCRIBE estudiantes_academia;
```

Para comprobar las restricciones:

```sql
SHOW CREATE TABLE estudiantes_academia;
```

Finalmente, ejecutar todas las consultas mediante:

```sql
SOURCE ./basico/ejercicio-028/resoluciones/pablo-lopez/dql/consultas.sql;
```

La solución estará lista para entregar cuando los tres scripts se ejecuten sin errores y las consultas produzcan resultados útiles.
