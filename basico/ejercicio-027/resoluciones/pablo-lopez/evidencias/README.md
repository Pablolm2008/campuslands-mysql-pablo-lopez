# Evidencias - Ejercicio 027

## Objetivo

Esta carpeta contiene las evidencias relacionadas con la ejecución y validación de la solución del Ejercicio 027.

Las evidencias deben demostrar que los archivos SQL fueron ejecutados correctamente y que los resultados obtenidos cumplen los requisitos establecidos.

La ejecución debe realizarse en este orden:

```text
DDL → DML → DQL
```

---

## 1. Evidencia de ejecución del DDL

Ejecutar el archivo:

```text
ddl/schema.sql
```

Comando recomendado desde MySQL:

```sql
SOURCE ./basico/ejercicio-027/resoluciones/pablo-lopez/ddl/schema.sql;
```

Después comprobar las tablas existentes:

```sql
SHOW TABLES;
```

Debe aparecer:

```text
personajes_aventura
```

También se recomienda comprobar la estructura:

```sql
DESCRIBE personajes_aventura;
```

La evidencia debe permitir verificar que:

* La base de datos `campuslands_mysql` está seleccionada.
* La tabla `personajes_aventura` fue creada.
* Las columnas existen.
* Los tipos de datos son correctos.
* La clave primaria está definida.

---

## 2. Evidencia de restricciones

Para comprobar las restricciones definidas en la tabla ejecutar:

```sql
SHOW CREATE TABLE personajes_aventura;
```

La evidencia debe mostrar las restricciones relacionadas con:

* Nivel.
* Puntos de vida.
* Ataque.
* Defensa.
* Estado.
* Nombre único.

Las validaciones principales son:

```sql
CHECK (nivel BETWEEN 1 AND 100)
```

```sql
CHECK (puntos_vida > 0)
```

```sql
CHECK (ataque >= 0)
```

```sql
CHECK (defensa >= 0)
```

```sql
CHECK (estado IN ('activo', 'inactivo', 'derrotado'))
```

---

## 3. Evidencia de inserción de datos

Ejecutar:

```sql
SOURCE ./basico/ejercicio-027/resoluciones/pablo-lopez/dml/inserts.sql;
```

Después comprobar la cantidad de registros:

```sql
SELECT COUNT(*) AS total_registros
FROM personajes_aventura;
```

El resultado esperado es:

```text
10
```

También se puede ejecutar:

```sql
SELECT *
FROM personajes_aventura;
```

para demostrar que los registros fueron insertados correctamente.

La evidencia debe mostrar que existen al menos los 8 registros exigidos por el ejercicio.

---

## 4. Evidencia de consultas

Ejecutar:

```sql
SOURCE ./basico/ejercicio-027/resoluciones/pablo-lopez/dql/consultas.sql;
```

Se recomienda guardar evidencias de los resultados más importantes.

### Consulta de personajes activos

Debe demostrar que el filtro:

```sql
WHERE estado = 'activo'
```

funciona correctamente.

### Consulta de ordenamiento

Debe demostrar que los personajes aparecen ordenados por nivel.

### Consulta Top 5

Debe demostrar que:

```sql
LIMIT 5
```

devuelve como máximo cinco personajes.

### Consulta de poder total

Debe mostrar el cálculo:

```sql
ataque + defensa
```

con el alias:

```text
poder_total
```

### Consulta de personajes de nivel alto

Debe demostrar el funcionamiento combinado de:

```sql
nivel >= 20
```

y:

```sql
estado = 'activo'
```

### Consulta de indicadores

Debe mostrar los resultados de funciones como:

```sql
COUNT()
AVG()
MAX()
```

### Consulta agrupada

Debe mostrar los personajes agrupados por clase.

### Reporte final

Debe mostrar los alias definidos para presentar la información de los personajes activos.

---

## 5. Evidencias recomendadas

Las capturas de pantalla deben mostrar claramente:

* La herramienta utilizada para ejecutar MySQL.
* La consulta ejecutada.
* El resultado obtenido.
* Las columnas relevantes.
* Los valores resultantes.

No es necesario guardar capturas innecesarias.

Las evidencias deben ser claras y suficientes para comprobar el funcionamiento del ejercicio.

---

## 6. Validación final

Antes de realizar la entrega se recomienda ejecutar:

```sql
SELECT COUNT(*) AS total_registros
FROM personajes_aventura;
```

El resultado esperado es:

```text
10
```

También ejecutar:

```sql
DESCRIBE personajes_aventura;
```

y:

```sql
SHOW CREATE TABLE personajes_aventura;
```

Finalmente ejecutar nuevamente:

```sql
SOURCE ./basico/ejercicio-027/resoluciones/pablo-lopez/dql/consultas.sql;
```

y verificar que las consultas no generen errores.

---

## 7. Comprobaciones antes del Pull Request

Antes de crear el Pull Request comprobar:

* `schema.sql` funciona correctamente.
* `inserts.sql` inserta los 10 registros.
* `consultas.sql` contiene al menos 5 consultas.
* Las consultas generan resultados útiles.
* La carpeta está dentro de `resoluciones/pablo-lopez/`.
* No se modificó `plantilla/`.
* No se modificó el README base.
* No se modificaron resoluciones de otros estudiantes.
* No se agregaron archivos innecesarios.
* El Pull Request será dirigido hacia `dev`.

---

## 8. Ubicación de las evidencias

Las evidencias correspondientes al ejercicio deben mantenerse dentro de:

```text
basico/ejercicio-027/resoluciones/pablo-lopez/evidencias/
```

No se deben guardar evidencias fuera de la resolución personal del estudiante.
