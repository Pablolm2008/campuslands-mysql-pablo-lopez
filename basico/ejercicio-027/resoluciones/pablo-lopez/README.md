# Ejercicio 027 - Modelado de entidad para videojuego de acción y aventura

## Descripción y Objetivo

Este ejercicio implementa una solución de base de datos en MySQL inspirada en un videojuego de acción y aventura.

El objetivo es practicar el modelado de una entidad principal, definiendo atributos claros, tipos de datos adecuados y restricciones que permitan mantener la integridad de la información.

La entidad principal del ejercicio es `personajes_aventura`, que almacena información relacionada con los personajes de un videojuego.

La base de datos permite registrar:

* Nombre del personaje.
* Clase del personaje.
* Nivel.
* Puntos de vida.
* Ataque.
* Defensa.
* Estado.

La solución también incluye datos suficientes para probar filtros, ordenamientos y cálculos, además de consultas orientadas a responder preguntas útiles sobre los personajes.

---

## Modelo de Datos y Estructura

La solución utiliza una única entidad:

```text
personajes_aventura
```

Esta decisión se toma porque el README del ejercicio no exige múltiples entidades ni relaciones entre tablas.

### Tabla `personajes_aventura`

| Columna        | Tipo de dato       | Restricciones               | Descripción          |
| -------------- | ------------------ | --------------------------- | -------------------- |
| `id_personaje` | `INT UNSIGNED`     | PRIMARY KEY, AUTO_INCREMENT | Identificador único  |
| `nombre`       | `VARCHAR(50)`      | NOT NULL, UNIQUE            | Nombre del personaje |
| `clase`        | `VARCHAR(30)`      | NOT NULL                    | Clase o especialidad |
| `nivel`        | `TINYINT UNSIGNED` | NOT NULL, CHECK             | Nivel del personaje  |
| `puntos_vida`  | `INT UNSIGNED`     | NOT NULL, CHECK             | Puntos de vida       |
| `ataque`       | `INT UNSIGNED`     | NOT NULL, CHECK             | Capacidad de ataque  |
| `defensa`      | `INT UNSIGNED`     | NOT NULL, CHECK             | Capacidad defensiva  |
| `estado`       | `VARCHAR(20)`      | NOT NULL, CHECK             | Estado actual        |

### Clave primaria

La columna `id_personaje` es la clave primaria de la entidad.

Se utiliza:

```sql
PRIMARY KEY
```

para garantizar que cada registro pueda identificarse de forma única.

Además, `AUTO_INCREMENT` permite que MySQL genere automáticamente los identificadores.

### Nombre único

La columna `nombre` utiliza la restricción `UNIQUE`.

Esto evita que existan dos personajes con exactamente el mismo nombre.

### Restricción de nivel

El nivel se encuentra limitado entre 1 y 100:

```sql
CHECK (nivel BETWEEN 1 AND 100)
```

Esta validación evita almacenar niveles fuera del rango definido para los personajes.

### Restricción de puntos de vida

Los puntos de vida deben ser mayores que cero:

```sql
CHECK (puntos_vida > 0)
```

### Restricciones de ataque y defensa

Los valores de ataque y defensa no pueden ser negativos.

### Restricción de estado

El estado está limitado a tres valores:

```text
activo
inactivo
derrotado
```

Esto ayuda a mantener consistencia en los datos y permite realizar filtros por estado.

---

## Instrucciones de Ejecución Paso a Paso

Los archivos deben ejecutarse en el siguiente orden:

```text
DDL → DML → DQL
```

### Paso 1. Ejecutar el DDL

El primer archivo que debe ejecutarse es:

```text
ddl/schema.sql
```

Este archivo:

1. Crea la base de datos `campuslands_mysql` si no existe.
2. Selecciona la base de datos.
3. Elimina la tabla anterior si existe.
4. Crea la tabla `personajes_aventura`.
5. Define la clave primaria.
6. Define las restricciones de validación.

Puede ejecutarse desde MySQL mediante:

```sql
SOURCE ./basico/ejercicio-027/resoluciones/pablo-lopez/ddl/schema.sql;
```

También puede ejecutarse desde MySQL Workbench copiando el contenido del archivo.

---

### Paso 2. Ejecutar el DML

Después de crear la estructura se ejecuta:

```text
dml/inserts.sql
```

Este archivo inserta 10 personajes.

Puede ejecutarse mediante:

```sql
SOURCE ./basico/ejercicio-027/resoluciones/pablo-lopez/dml/inserts.sql;
```

Después se puede comprobar la cantidad de registros:

```sql
SELECT COUNT(*) AS total_registros
FROM personajes_aventura;
```

El resultado esperado es:

```text
10
```

---

### Paso 3. Ejecutar el DQL

Finalmente se ejecuta:

```text
dql/consultas.sql
```

Este archivo contiene las consultas necesarias para comprobar el funcionamiento de la base de datos.

Puede ejecutarse mediante:

```sql
SOURCE ./basico/ejercicio-027/resoluciones/pablo-lopez/dql/consultas.sql;
```

---

## Decisiones Técnicas y Arquitectura

### Base de datos

La solución utiliza:

```text
campuslands_mysql
```

porque corresponde al entorno de trabajo definido para los ejercicios.

### Entidad principal

Se utiliza la entidad:

```text
personajes_aventura
```

porque representa directamente el objeto principal del contexto del ejercicio.

### Diseño sencillo

El ejercicio pertenece al nivel básico aplicado.

Por esta razón no se agregan tablas, relaciones, procedimientos almacenados, triggers, CTE o subconsultas que no sean necesarios para cumplir los requisitos.

### Identificador

Se utiliza:

```sql
id_personaje INT UNSIGNED AUTO_INCREMENT PRIMARY KEY
```

Esto proporciona una identificación numérica sencilla y única para cada personaje.

### Integridad de los datos

Se utilizan restricciones `CHECK` para evitar valores incoherentes.

Por ejemplo:

```sql
CHECK (nivel BETWEEN 1 AND 100)
```

y:

```sql
CHECK (puntos_vida > 0)
```

También se utiliza:

```sql
CHECK (estado IN ('activo', 'inactivo', 'derrotado'))
```

para controlar los estados permitidos.

---

## Datos de Prueba

La solución contiene 10 registros.

Los personajes utilizan diferentes clases:

* Guerrero.
* Exploradora.
* Mago.
* Arquera.
* Asesina.
* Paladin.

También se utilizan diferentes estados:

* Activo.
* Inactivo.
* Derrotado.

Los valores de nivel, vida, ataque y defensa son diferentes para permitir probar los filtros, ordenamientos y cálculos solicitados.

---

## Desglose de Consultas DQL

### Consulta 1 - Personajes activos

Esta consulta obtiene los personajes cuyo estado es `activo`.

También ordena los resultados de mayor a menor nivel.

Pregunta que responde:

> ¿Qué personajes se encuentran actualmente activos y cuáles tienen mayor nivel?

---

### Consulta 2 - Personajes ordenados por nivel

Muestra los personajes ordenados desde el nivel más alto hasta el más bajo.

Pregunta que responde:

> ¿Cuáles son los personajes con mayor nivel?

---

### Consulta 3 - Top 5 de ataque

Utiliza:

```sql
ORDER BY ataque DESC
LIMIT 5
```

para obtener los cinco personajes con mayor ataque.

Pregunta que responde:

> ¿Cuáles son los cinco personajes con mayor capacidad ofensiva?

---

### Consulta 4 - Poder total

Calcula el poder total utilizando:

```sql
ataque + defensa
```

El resultado recibe el alias:

```text
poder_total
```

Pregunta que responde:

> ¿Qué personajes tienen la mayor combinación de ataque y defensa?

---

### Consulta 5 - Personajes activos de nivel alto

Filtra personajes que cumplan simultáneamente:

```text
nivel >= 20
```

y:

```text
estado = activo
```

Pregunta que responde:

> ¿Qué personajes activos tienen un nivel igual o superior a 20?

---

### Consulta 6 - Indicadores generales

Utiliza funciones de agregación:

```sql
COUNT()
AVG()
MAX()
```

Permite obtener indicadores generales sobre los personajes.

Pregunta que responde:

> ¿Cuántos personajes existen y cuáles son algunos de sus principales valores promedio y máximos?

---

### Consulta 7 - Personajes por clase

Utiliza:

```sql
GROUP BY clase
```

para agrupar los personajes por clase.

También calcula el nivel promedio de cada clase.

Pregunta que responde:

> ¿Cuántos personajes existen de cada clase y cuál es su nivel promedio?

---

### Consulta 8 - Reporte de personajes activos

Genera un reporte utilizando alias claros para presentar la información.

Incluye:

* Personaje.
* Clase.
* Nivel.
* Vida.
* Ataque.
* Defensa.
* Poder total.
* Estado.

Pregunta que responde:

> ¿Cómo se puede presentar un reporte ordenado de los personajes activos según su poder total?

---

## Cumplimiento de Requisitos

La solución cumple los requisitos indicados en el README del ejercicio:

* Utiliza MySQL.
* Utiliza nombres consistentes.
* Define una entidad principal.
* Aplica restricciones relacionadas con el problema.
* Contiene 10 registros, superando el mínimo de 8.
* Contiene 8 consultas, superando el mínimo de 5.
* Incluye filtros.
* Incluye ordenamientos.
* Incluye cálculos.
* Utiliza alias claros en reportes.
* Permite probar diferentes estados.
* Separa DDL, DML y DQL.
* Puede ejecutarse desde cero.
* Mantiene una solución sencilla acorde con el nivel básico.

---

## Orden de Ejecución

La ejecución correcta es:

```text
1. ddl/schema.sql
2. dml/inserts.sql
3. dql/consultas.sql
```

No se debe ejecutar el DML antes del DDL porque la tabla debe existir previamente.

---

## Validación Final

Para comprobar que existen los registros:

```sql
SELECT COUNT(*) AS total_registros
FROM personajes_aventura;
```

Debe devolver:

```text
10
```

También se puede comprobar la estructura mediante:

```sql
DESCRIBE personajes_aventura;
```

Y revisar las restricciones mediante:

```sql
SHOW CREATE TABLE personajes_aventura;
```

La solución se considera correcta cuando los tres archivos SQL se ejecutan sin errores y las consultas producen resultados útiles.
