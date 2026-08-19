# Ejercicio 024 - DELETE controlado para soldadura

## Descripcion y Objetivo

Este proyecto corresponde al Ejercicio 024 del nivel basico aplicado de Campuslands y utiliza como tematica la soldadura.

El objetivo principal es practicar la sentencia `DELETE` de MySQL de manera controlada y segura.

La base de datos representa trabajos realizados en un entorno de soldadura. Cada registro contiene informacion sobre el trabajo, el soldador responsable, el tipo de soldadura utilizada, el material trabajado, las horas empleadas, el costo, la fecha y el estado del trabajo.

La solucion esta organizada en tres responsabilidades:

- `ddl/schema.sql`: crea la tabla y sus restricciones.
- `dml/inserts.sql`: inserta los datos iniciales.
- `dql/consultas.sql`: realiza consultas de comprobacion y el `DELETE` controlado.

La solucion contiene:

- 1 tabla.
- 10 registros iniciales.
- 7 consultas.
- Validaciones mediante `CHECK`.
- Filtros mediante `WHERE`.
- Eliminacion controlada mediante `DELETE`.
- Consultas para verificar los datos antes y despues de eliminar registros.
- Agrupacion mediante `GROUP BY`.
- Ordenamiento mediante `ORDER BY`.

El ejercicio demuestra especialmente la importancia de utilizar una condicion `WHERE` al ejecutar un `DELETE`.

---

## Modelo de Datos y Estructura

La solucion utiliza una unica tabla denominada:

`trabajos_soldadura`

Esta tabla representa trabajos relacionados con procesos de soldadura.

El README del ejercicio no exige relaciones entre diferentes entidades, por lo que se mantiene un diseño sencillo con una sola tabla.

### Tabla `trabajos_soldadura`

| Columna | Tipo | Descripcion |
|---|---|---|
| `id_trabajo` | `INT UNSIGNED` | Identificador unico del trabajo |
| `nombre_trabajo` | `VARCHAR(100)` | Nombre descriptivo del trabajo |
| `soldador` | `VARCHAR(100)` | Nombre del soldador responsable |
| `tipo_soldadura` | `VARCHAR(50)` | Tipo de soldadura utilizada |
| `material` | `VARCHAR(50)` | Material trabajado |
| `horas_trabajo` | `DECIMAL(6,2)` | Cantidad de horas utilizadas |
| `costo` | `DECIMAL(10,2)` | Costo del trabajo |
| `fecha_trabajo` | `DATE` | Fecha en que se realiza el trabajo |
| `estado` | `VARCHAR(20)` | Estado actual del trabajo |

---

## Clave Primaria

La columna:

`id_trabajo`

funciona como clave primaria.

Se define mediante:

```sql
id_trabajo INT UNSIGNED AUTO_INCREMENT PRIMARY KEY