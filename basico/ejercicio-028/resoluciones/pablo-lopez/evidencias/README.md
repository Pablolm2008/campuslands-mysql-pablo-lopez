# Evidencias - Ejercicio 028

## Objetivo

Esta carpeta contiene las evidencias de ejecución y validación correspondientes al Ejercicio 028.

Las evidencias deben demostrar que la estructura de la base de datos fue creada correctamente, que los registros fueron insertados y que las consultas producen resultados útiles.

La ejecución debe realizarse en el siguiente orden:

```text
DDL → DML → DQL
```

---

## 1. Evidencia de ejecución del DDL

Ejecutar:

```sql
SOURCE ./basico/ejercicio-028/resoluciones/pablo-lopez/ddl/schema.sql;
```

Después comprobar las tablas:

```sql
SHOW TABLES;
```

Debe aparecer:

```text
estudiantes_academia
```

También ejecutar:

```sql
DESCRIBE estudiantes_academia;
```

La evidencia debe permitir comprobar:

* Existencia de la tabla.
* Nombre de las columnas.
* Tipos de datos.
* Clave primaria.
* Campos obligatorios.

---

## 2. Evidencia de las restricciones

Ejecutar:

```sql
SHOW CREATE TABLE estudiantes_academia;
```

La evidencia debe permitir comprobar las restricciones utilizadas en la tabla.

Entre ellas:

```sql
CHECK (promedio BETWEEN 0.00 AND 5.00)
```

y:

```sql
CHECK (estado IN ('activo', 'inactivo', 'graduado', 'retirado'))
```

También debe poder observarse que el correo utiliza una restricción `UNIQUE`.

---

## 3. Evidencia de inserción de datos

Ejecutar:

```sql
SOURCE ./basico/ejercicio-028/resoluciones/pablo-lopez/dml/inserts.sql;
```

Después comprobar la cantidad de registros:

```sql
SELECT COUNT(*) AS total_registros
FROM estudiantes_academia;
```

El resultado esperado es:

```text
10
```

También se recomienda ejecutar:

```sql
SELECT *
FROM estudiantes_academia;
```

para comprobar visualmente los datos insertados.

La evidencia debe demostrar que existen más de los 8 registros mínimos solicitados.

---

## 4. Evidencia de filtros por estado

Debido a que el objetivo principal del ejercicio es practicar filtros por estado, se recomienda guardar evidencias de las siguientes consultas.

### Estudiantes activos

```sql
SELECT
    nombre,
    programa,
    nivel,
    promedio,
    estado
FROM estudiantes_academia
WHERE estado = 'activo';
```

La evidencia debe mostrar únicamente estudiantes con estado `activo`.

### Estudiantes graduados

```sql
SELECT
    nombre,
    programa,
    nivel,
    promedio,
    estado
FROM estudiantes_academia
WHERE estado = 'graduado';
```

La evidencia debe mostrar únicamente estudiantes graduados.

### Estudiantes no retirados

```sql
SELECT
    nombre,
    programa,
    nivel,
    promedio,
    estado
FROM estudiantes_academia
WHERE estado <> 'retirado';
```

La evidencia debe demostrar que los estudiantes retirados fueron excluidos.

---

## 5. Evidencia del ranking Top 5

Ejecutar:

```sql
SELECT
    nombre,
    programa,
    nivel,
    promedio,
    estado
FROM estudiantes_academia
ORDER BY promedio DESC
LIMIT 5;
```

La evidencia debe mostrar como máximo cinco estudiantes y debe estar ordenada desde el promedio más alto hasta el más bajo.

---

## 6. Evidencia de agrupamiento por estado

Ejecutar:

```sql
SELECT
    estado,
    COUNT(*) AS total_estudiantes
FROM estudiantes_academia
GROUP BY estado
ORDER BY total_estudiantes DESC;
```

Esta evidencia permite comprobar cuántos estudiantes existen en cada estado.

---

## 7. Evidencia de indicadores

Ejecutar:

```sql
SELECT
    COUNT(*) AS total_estudiantes,
    AVG(promedio) AS promedio_general,
    MAX(promedio) AS promedio_maximo,
    MIN(promedio) AS promedio_minimo
FROM estudiantes_academia;
```

La evidencia debe mostrar los indicadores generales calculados correctamente.

---

## 8. Evidencia del reporte final

Ejecutar:

```sql
SELECT
    nombre AS estudiante,
    programa AS programa_academico,
    nivel AS nivel_academico,
    promedio AS promedio_estudiante,
    estado AS estado_actual
FROM estudiantes_academia
WHERE estado = 'activo'
ORDER BY promedio_estudiante DESC;
```

La evidencia debe mostrar los alias utilizados para construir un reporte claro.

---

## 9. Evidencias recomendadas

Las capturas de pantalla deben mostrar claramente:

* Herramienta utilizada para ejecutar MySQL.
* Consulta ejecutada.
* Resultado obtenido.
* Columnas relevantes.
* Valores obtenidos.

Las evidencias deben ser suficientes para demostrar el funcionamiento del ejercicio.

No se deben guardar capturas innecesarias.

---

## 10. Validación final

Antes de realizar el commit se recomienda ejecutar:

```sql
SELECT COUNT(*) AS total_registros
FROM estudiantes_academia;
```

El resultado esperado es:

```text
10
```

Comprobar también:

```sql
DESCRIBE estudiantes_academia;
```

y:

```sql
SHOW CREATE TABLE estudiantes_academia;
```

Finalmente ejecutar:

```sql
SOURCE ./basico/ejercicio-028/resoluciones/pablo-lopez/dql/consultas.sql;
```

y confirmar que todas las consultas se ejecutan sin errores.

---

## 11. Comprobaciones antes del Pull Request

Antes de subir el ejercicio comprobar:

* `schema.sql` se ejecuta sin errores.
* `inserts.sql` inserta los 10 registros.
* `consultas.sql` contiene al menos 5 consultas.
* Las consultas de estado funcionan correctamente.
* Los filtros producen resultados útiles.
* Los ordenamientos funcionan.
* Los cálculos funcionan.
* El ranking Top 5 funciona.
* La carpeta pertenece a `resoluciones/pablo-lopez/`.
* No se modificó `plantilla/`.
* No se modificó el README base.
* No se modificaron resoluciones de otros estudiantes.
* No se agregaron archivos innecesarios.
* El Pull Request apunta a `dev`.

---

## 12. Ubicación

Todas las evidencias correspondientes al ejercicio deben mantenerse dentro de:

```text
basico/ejercicio-028/resoluciones/pablo-lopez/evidencias/
```

No deben almacenarse evidencias fuera de la resolución personal.
