# Ejercicio 007 - ORDER BY para liga de fútbol

## Autor

Pablo López

## Descripción

Se creó una tabla llamada `equipos_futbol` para almacenar información de una liga de fútbol.

La solución incluye:

- Creación de la tabla.
- Inserción de 8 registros.
- Consultas utilizando `ORDER BY` para ordenar la información según distintos criterios.

## Archivos

- `ddl/schema.sql`
- `dml/inserts.sql`
- `dql/consultas.sql`

## Orden de ejecución

1. Ejecutar `ddl/schema.sql`
2. Ejecutar `dml/inserts.sql`
3. Ejecutar `dql/consultas.sql`

## Decisiones técnicas

- Se utilizó `AUTO_INCREMENT` para la clave primaria.
- Se aplicó `NOT NULL` en los campos obligatorios.
- Se utilizó `ENUM` para controlar el estado del equipo.
- Se utilizaron consultas con `ORDER BY` para mostrar rankings.