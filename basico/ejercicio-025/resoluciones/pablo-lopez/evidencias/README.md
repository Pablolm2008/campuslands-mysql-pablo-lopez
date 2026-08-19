# Ejercicio 025 - COUNT y SUM para laboratorio de formulas quimicas

## Descripcion

Esta solucion implementa una base de datos sencilla para almacenar formulas quimicas utilizadas en un laboratorio academico.

El ejercicio esta orientado a practicar las funciones de agregacion `COUNT` y `SUM`, junto con filtros, agrupaciones, ordenamientos y calculos sobre los registros.

## Estructura

```text
pablo-lopez/
├── README.md
├── ddl/
│   └── schema.sql
├── dml/
│   └── inserts.sql
└── dql/
    └── consultas.sql
```

## Modelo utilizado

La tabla `formulas_quimicas` almacena:

* Nombre de la formula.
* Formula quimica.
* Categoria.
* Cantidad de muestras.
* Costo por muestra.
* Estado.
* Fecha de registro.

Se utilizan restricciones `NOT NULL`, `UNIQUE` y `CHECK` para mantener datos coherentes.

## Datos

Se incluyen 10 registros de formulas quimicas, con diferentes categorias, cantidades, costos y estados para permitir probar las consultas.

## Ejecucion

Los scripts deben ejecutarse en este orden:

1. `ddl/schema.sql`
2. `dml/inserts.sql`
3. `dql/consultas.sql`

## Consultas realizadas

Las consultas permiten:

* Contar todas las formulas registradas.
* Contar formulas activas.
* Obtener la cantidad total de muestras.
* Calcular el costo total de las muestras por formula.
* Agrupar formulas y muestras por categoria.
* Filtrar categorias mediante `HAVING`.
* Crear un ranking de las formulas activas con mayor cantidad de muestras.

## Decisiones tecnicas

Se utilizo `DECIMAL(10,2)` para los costos debido a que representa valores monetarios con precision.

La columna `estado` utiliza `ENUM` para limitar los valores posibles a `activa` e `inactiva`.

Las restricciones `CHECK` impiden registrar cantidades o costos negativos.

## Validacion

Los scripts fueron diseñados para ejecutarse desde cero en MySQL y contienen suficientes registros para comprobar `COUNT`, `SUM`, filtros, agrupaciones y ordenamientos.
