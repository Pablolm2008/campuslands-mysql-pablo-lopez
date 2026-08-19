USE campuslands_mysql;

-- =========================================================
-- CONSULTA 1
-- Mostrar los personajes que se encuentran activos.
-- =========================================================

SELECT
    id_personaje,
    nombre,
    clase,
    nivel,
    puntos_vida,
    ataque,
    defensa,
    estado
FROM personajes_aventura
WHERE estado = 'activo'
ORDER BY nivel DESC;


-- =========================================================
-- CONSULTA 2
-- Mostrar todos los personajes ordenados por nivel.
-- =========================================================

SELECT
    nombre,
    clase,
    nivel,
    estado
FROM personajes_aventura
ORDER BY nivel DESC, nombre ASC;


-- =========================================================
-- CONSULTA 3
-- Obtener los 5 personajes con mayor ataque.
-- =========================================================

SELECT
    nombre,
    clase,
    nivel,
    ataque
FROM personajes_aventura
ORDER BY ataque DESC
LIMIT 5;


-- =========================================================
-- CONSULTA 4
-- Calcular el poder total de cada personaje.
-- =========================================================

SELECT
    nombre,
    clase,
    nivel,
    ataque,
    defensa,
    (ataque + defensa) AS poder_total
FROM personajes_aventura
ORDER BY poder_total DESC;


-- =========================================================
-- CONSULTA 5
-- Mostrar personajes activos de nivel 20 o superior.
-- =========================================================

SELECT
    nombre,
    clase,
    nivel,
    puntos_vida,
    estado
FROM personajes_aventura
WHERE nivel >= 20
  AND estado = 'activo'
ORDER BY nivel DESC;


-- =========================================================
-- CONSULTA 6
-- Obtener indicadores generales de los personajes.
-- =========================================================

SELECT
    COUNT(*) AS total_personajes,
    AVG(nivel) AS nivel_promedio,
    AVG(puntos_vida) AS vida_promedio,
    MAX(ataque) AS ataque_maximo,
    MAX(defensa) AS defensa_maxima
FROM personajes_aventura;


-- =========================================================
-- CONSULTA 7
-- Obtener cantidad de personajes por clase.
-- =========================================================

SELECT
    clase,
    COUNT(*) AS total_personajes,
    AVG(nivel) AS nivel_promedio
FROM personajes_aventura
GROUP BY clase
ORDER BY total_personajes DESC, clase ASC;


-- =========================================================
-- CONSULTA 8
-- Generar un reporte de personajes activos.
-- =========================================================

SELECT
    nombre AS personaje,
    clase AS clase_personaje,
    nivel AS nivel_actual,
    puntos_vida AS vida,
    ataque AS poder_ataque,
    defensa AS poder_defensa,
    (ataque + defensa) AS poder_total,
    estado AS estado_actual
FROM personajes_aventura
WHERE estado = 'activo'
ORDER BY poder_total DESC;