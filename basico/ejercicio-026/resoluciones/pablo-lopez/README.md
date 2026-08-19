Ejercicio 026 - Validaciones simples para videojuego RPG
Descripción y Objetivo

Este ejercicio implementa una solución básica en MySQL inspirada en un videojuego RPG.

El objetivo principal es practicar la creación de una estructura de datos sencilla aplicando validaciones y restricciones relacionadas con la información de personajes de un videojuego.

La solución permite almacenar información de personajes RPG como su nombre, clase, nivel, puntos de vida, ataque, defensa y estado actual.

Además de crear la tabla, se incluyen datos suficientes para probar diferentes situaciones y consultas que permiten obtener información útil sobre los personajes.

El ejercicio busca demostrar:

Diseño básico de una tabla.
Uso correcto de tipos de datos.
Aplicación de restricciones.
Inserción de datos coherentes.
Uso de filtros.
Ordenamiento de resultados.
Cálculos mediante expresiones SQL.
Agregaciones.
Agrupamiento.
Uso de alias en reportes.
Organización de DDL, DML y DQL en archivos separados.
Modelo de Datos y Estructura

La solución utiliza una única tabla:

personajes_rpg

Esta tabla representa los personajes disponibles dentro del videojuego RPG.

Tabla personajes_rpg
Columna	Tipo	Restricciones	Descripción
id_personaje	INT UNSIGNED	PK, AUTO_INCREMENT	Identificador único
nombre	VARCHAR(50)	NOT NULL, UNIQUE	Nombre del personaje
clase	VARCHAR(30)	NOT NULL	Clase del personaje
nivel	TINYINT UNSIGNED	NOT NULL, CHECK	Nivel actual
puntos_vida	INT UNSIGNED	NOT NULL, CHECK	Puntos de vida
ataque	INT UNSIGNED	NOT NULL, CHECK	Valor de ataque
defensa	INT UNSIGNED	NOT NULL, CHECK	Valor de defensa
estado	VARCHAR(20)	NOT NULL, CHECK	Estado actual
Clave primaria

La columna id_personaje funciona como clave primaria.

Se utiliza:

PRIMARY KEY

para garantizar que cada personaje tenga un identificador único.

Además, AUTO_INCREMENT permite que MySQL genere automáticamente el identificador.

Restricción NOT NULL

Los campos principales utilizan NOT NULL porque la información es necesaria para describir correctamente un personaje.

Restricción UNIQUE

El nombre del personaje utiliza:

UNIQUE

para evitar que existan dos personajes con exactamente el mismo nombre.

Validación del nivel

El nivel está restringido mediante:

CHECK (nivel BETWEEN 1 AND 100)

Esto evita niveles menores que 1 o superiores a 100.

Validación de puntos de vida

Los puntos de vida deben ser mayores que cero:

CHECK (puntos_vida > 0)
Validación de ataque y defensa

Los valores de ataque y defensa no pueden ser negativos.

Validación del estado

El estado solamente puede tener uno de los valores establecidos:

activo
inactivo
derrotado

Esto evita inconsistencias como escribir diferentes valores para representar el mismo estado.