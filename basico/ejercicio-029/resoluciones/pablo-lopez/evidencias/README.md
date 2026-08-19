# Evidencias - Ejercicio 029

## Objetivo de las evidencias

Esta carpeta está destinada a almacenar las evidencias que permitan demostrar que la solución del Ejercicio 029 fue ejecutada correctamente.

Las evidencias deben demostrar:

1. Creación de la estructura mediante DDL.
2. Inserción correcta de los registros.
3. Ejecución de las consultas DQL.
4. Resultados importantes relacionados con las fechas.
5. Funcionamiento general de la solución.

---

# 1. Evidencia del DDL

Después de ejecutar:

```text
ddl/schema.sql
```

se debe guardar una captura donde se pueda comprobar que:

* La base de datos `campuslands_mysql` fue seleccionada.
* La tabla `accesorios` fue creada correctamente.
* No se produjeron errores durante la ejecución.

También puede ejecutarse:

```sql
USE campuslands_mysql;

SHOW TABLES;
```

La evidencia debe permitir comprobar que aparece:

```text
accesorios
```

También se puede comprobar la estructura mediante:

```sql
DESCRIBE accesorios;
```

La captura debe mostrar las columnas principales de la tabla.

---

# 2. Evidencia de los registros

Después de ejecutar:

```text
dml/inserts.sql
```

se recomienda ejecutar:

```sql
USE campuslands_mysql;

SELECT * FROM accesorios;
```

La evidencia debe mostrar los registros insertados.

El ejercicio requiere como mínimo 8 registros.

Esta solución contiene 10 registros.

La captura debe permitir comprobar que los datos fueron insertados correctamente.

---

# 3. Evidencia de consultas

Después de ejecutar:

```text
dql/consultas.sql
```

se deben guardar evidencias de los resultados más importantes.

No es necesario realizar capturas innecesarias de cada pantalla.

Se recomienda guardar resultados que demuestren las principales funcionalidades del ejercicio.

---

# 4. Evidencia de filtros por fecha

Guardar una captura de la consulta que muestra los accesorios publicados entre:

```text
2026-04-01
```

y:

```text
2026-06-30
```

Esto demuestra el uso de filtros mediante rangos de fechas.

---

# 5. Evidencia del cálculo de días

Guardar una captura de la consulta que utiliza:

```sql
DATEDIFF()
```

La evidencia debe mostrar el cálculo de los días transcurridos desde la publicación.

Esto demuestra el manejo de diferencias entre fechas.

---

# 6. Evidencia de agrupación por mes

Guardar una captura de la consulta que utiliza:

```sql
MONTH()
```

y:

```sql
MONTHNAME()
```

La evidencia debe demostrar la cantidad de accesorios publicados por mes.

---

# 7. Evidencia del accesorio más reciente

Guardar una captura de la consulta que obtiene el accesorio publicado más recientemente.

La consulta utiliza:

```sql
ORDER BY fecha_publicacion DESC
LIMIT 1;
```

---

# 8. Evidencia del reporte por categoría

Guardar una captura del reporte que muestra:

* Categoría.
* Cantidad de accesorios.
* Precio promedio.

La consulta utiliza:

```sql
COUNT(*)
```

y:

```sql
AVG(precio)
```

---

# Recomendaciones para capturar evidencias

Las capturas deben:

* Mostrar claramente el resultado.
* Evitar información personal innecesaria.
* Corresponder al ejercicio actual.
* Ser legibles.
* Mostrar suficiente información para verificar el resultado.
* No incluir capturas innecesarias.

Las evidencias pueden tomarse desde la herramienta utilizada para ejecutar MySQL, por ejemplo MySQL Workbench, terminal de MySQL o el entorno proporcionado para el proyecto.

---

# Validación final

Antes de finalizar el ejercicio se recomienda comprobar:

```sql
SELECT COUNT(*) AS total_registros
FROM accesorios;
```

El resultado esperado debe ser:

```text
10
```

También se puede comprobar la existencia de los registros con:

```sql
SELECT
    id_accesorio,
    nombre,
    fecha_publicacion,
    fecha_actualizacion,
    estado
FROM accesorios
ORDER BY fecha_publicacion;
```

Finalmente, ejecutar todas las consultas de:

```text
dql/consultas.sql
```

y comprobar que no produzcan errores.

---

# Orden de evidencias

Las evidencias deben seguir preferiblemente este orden:

1. Creación de la tabla.
2. Inserción de los registros.
3. Consulta general de los datos.
4. Filtros por fechas.
5. Cálculos con fechas.
6. Agrupación por mes.
7. Último accesorio publicado.
8. Reporte agrupado por categoría.

De esta manera se puede demostrar de forma ordenada el funcionamiento completo de la solución.
