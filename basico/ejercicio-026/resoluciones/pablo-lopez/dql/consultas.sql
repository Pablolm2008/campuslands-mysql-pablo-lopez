USE campuslands_mysql;

-- =========================================================
-- CONSULTA 1
-- Mostrar todos los personajes activos.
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
FROM personajes_rpg
WHERE estado = 'activo'
ORDER BY nivel DESC;


-- =========================================================
-- CONSULTA 2
-- Mostrar los personajes ordenados por nivel.
-- =========================================================

SELECT
    nombre,
    clase,
    nivel,
    estado
FROM personajes_rpg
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
FROM personajes_rpg
ORDER BY ataque DESC
LIMIT 5;


-- =========================================================
-- CONSULTA 4
-- Calcular el poder de combate de cada personaje.
-- El poder se obtiene sumando ataque y defensa.
-- =========================================================

SELECT
    nombre,
    clase,
    nivel,
    ataque,
    defensa,
    (ataque + defensa) AS poder_combate
FROM personajes_rpg
ORDER BY poder_combate DESC;


-- =========================================================
-- CONSULTA 5
-- Mostrar personajes de nivel 20 o superior
-- que estén activos.
-- =========================================================

SELECT
    nombre,
    clase,
    nivel,
    puntos_vida,
    estado
FROM personajes_rpg
WHERE nivel >= 20
  AND estado = 'activo'
ORDER BY nivel DESC;


-- =========================================================
-- CONSULTA 6
-- Calcular indicadores generales de los personajes.
-- =========================================================

SELECT
    COUNT(*) AS total_personajes,
    AVG(nivel) AS nivel_promedio,
    AVG(puntos_vida) AS vida_promedio,
    MAX(ataque) AS ataque_maximo,
    MIN(defensa) AS defensa_minima
FROM personajes_rpg;


-- =========================================================
-- CONSULTA 7
-- Contar personajes por clase.
-- =========================================================

SELECT
    clase,
    COUNT(*) AS total_personajes,
    AVG(nivel) AS nivel_promedio
FROM personajes_rpg
GROUP BY clase
ORDER BY total_personajes DESC, clase ASC;


-- =========================================================
-- CONSULTA 8
-- Mostrar un reporte resumido de los personajes
-- activos con alias claros.
-- =========================================================

SELECT
    nombre AS personaje,
    clase AS clase_personaje,
    nivel AS nivel_actual,
    puntos_vida AS vida,
    (ataque + defensa) AS poder_combate,
    estado AS estado_actual
FROM personajes_rpg
WHERE estado = 'activo'
ORDER BY poder_combate DESC;