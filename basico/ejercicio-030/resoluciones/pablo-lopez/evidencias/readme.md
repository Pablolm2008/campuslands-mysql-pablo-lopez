# Evidencias - Ejercicio 030

## Objetivo

Esta carpeta contiene las evidencias relacionadas con la ejecución del Ejercicio 030 - Relaciones simples para equipo de streaming.

Las evidencias deben demostrar que:

* El DDL se ejecutó correctamente.
* Las tablas fueron creadas.
* La relación entre las tablas funciona.
* Los registros fueron insertados.
* Las consultas DQL producen resultados.
* Los filtros, cálculos y reportes funcionan correctamente.

---

# 1. Evidencia de creación de la base de datos

Después de ejecutar:

```text
ddl/schema.sql
```

se recomienda ejecutar:

```sql
USE campuslands_mysql;

SHOW TABLES;
```

La evidencia debe mostrar las dos tablas:

```text
streamers
equipos_streaming
```

---

# 2. Evidencia de estructura de las tablas

Para comprobar la tabla `streamers`:

```sql
DESCRIBE streamers;
```

Para comprobar la tabla `equipos_streaming`:

```sql
DESCRIBE equipos_streaming;
```

Las capturas deben permitir comprobar las columnas y sus tipos de datos.

---

# 3. Evidencia de la relación

La relación puede comprobarse mediante:

```sql
SHOW CREATE TABLE equipos_streaming;
```

La salida debe mostrar la clave foránea:

```text
streamer_id
```

relacionada con:

```text
streamers.id_streamer
```

Esta evidencia demuestra que existe una relación entre las tablas.

---

# 4. Evidencia de inserción de datos

Después de ejecutar:

```text
dml/inserts.sql
```

se puede ejecutar:

```sql
SELECT * FROM streamers;
```

y:

```sql
SELECT * FROM equipos_streaming;
```

La solución contiene:

* 5 streamers.
* 12 equipos.

Las capturas deben demostrar que los registros fueron insertados correctamente.

---

# 5. Evidencia del JOIN

Ejecutar la primera consulta de:

```text
dql/consultas.sql
```

Esta consulta relaciona los streamers con sus equipos.

La evidencia debe demostrar que los datos de ambas tablas pueden consultarse conjuntamente.

---

# 6. Evidencia del cálculo de inversión

Ejecutar la consulta que calcula:

```text
precio × cantidad
```

y la consulta que utiliza:

```text
SUM()
```

para calcular la inversión total por streamer.

Estas evidencias demuestran que los datos pueden utilizarse para realizar cálculos relacionados con los equipos.

---

# 7. Evidencia de agrupación por categoría

Ejecutar la consulta que utiliza:

```text
GROUP BY categoria
```

La evidencia debe mostrar la cantidad de equipos y unidades por categoría.

---

# 8. Evidencia del precio promedio

Ejecutar la consulta que utiliza:

```text
AVG(precio)
```

y la subconsulta que identifica equipos cuyo precio está por encima del promedio.

Esta evidencia demuestra el uso de agregaciones y subconsultas.

---

# 9. Evidencia del equipo más costoso

Ejecutar la consulta que utiliza:

```text
ORDER BY precio DESC
LIMIT 1
```

La evidencia debe mostrar el equipo con el precio más alto.

---

# 10. Validación final

Para verificar la cantidad de streamers:

```sql
SELECT COUNT(*) AS total_streamers
FROM streamers;
```

Resultado esperado:

```text
5
```

Para verificar la cantidad de equipos:

```sql
SELECT COUNT(*) AS total_equipos
FROM equipos_streaming;
```

Resultado esperado:

```text
12
```

También se recomienda comprobar que no existan equipos sin un streamer válido:

```sql
SELECT
    e.id_equipo,
    e.nombre_equipo
FROM equipos_streaming AS e
LEFT JOIN streamers AS s
    ON e.streamer_id = s.id_streamer
WHERE s.id_streamer IS NULL;
```

El resultado esperado es cero registros.

---

# Recomendaciones para las capturas

Las evidencias deben ser claras y legibles.

Se recomienda:

* Capturar únicamente los resultados relevantes.
* Evitar capturas innecesarias.
* No incluir información personal.
* Verificar que los resultados correspondan al Ejercicio 030.
* Mantener las capturas organizadas.
* Comprobar que no existan errores de SQL.

---

# Orden recomendado de evidencias

Las evidencias pueden organizarse siguiendo este orden:

1. Creación de las tablas.
2. Estructura de las tablas.
3. Relación mediante clave foránea.
4. Inserción de registros.
5. Consulta con `INNER JOIN`.
6. Cálculos de valores.
7. Agrupación por categoría.
8. Precio promedio.
9. Equipo más costoso.
10. Validación final.

De esta manera se demuestra de forma ordenada la creación, poblamiento, relación y consulta de la base de datos.
