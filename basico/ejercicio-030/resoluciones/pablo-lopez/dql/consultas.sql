USE campuslands_mysql;


-- ============================================================
-- CONSULTA 1
-- Mostrar todos los streamers junto con los equipos
-- que utilizan.
-- ============================================================

SELECT
    s.nombre AS streamer,
    s.canal,
    s.plataforma,
    e.nombre_equipo AS equipo,
    e.categoria,
    e.estado
FROM streamers AS s
INNER JOIN equipos_streaming AS e
    ON s.id_streamer = e.streamer_id
ORDER BY s.nombre ASC, e.nombre_equipo ASC;


-- ============================================================
-- CONSULTA 2
-- Mostrar los equipos operativos con su streamer,
-- ordenados de mayor a menor precio.
-- ============================================================

SELECT
    s.nombre AS streamer,
    e.nombre_equipo AS equipo,
    e.categoria,
    e.precio,
    e.estado
FROM streamers AS s
INNER JOIN equipos_streaming AS e
    ON s.id_streamer = e.streamer_id
WHERE e.estado = 'operativo'
ORDER BY e.precio DESC;


-- ============================================================
-- CONSULTA 3
-- Calcular el valor total de cada equipo considerando
-- su precio y cantidad.
-- ============================================================

SELECT
    s.nombre AS streamer,
    e.nombre_equipo AS equipo,
    e.precio,
    e.cantidad,
    e.precio * e.cantidad AS valor_total
FROM streamers AS s
INNER JOIN equipos_streaming AS e
    ON s.id_streamer = e.streamer_id
ORDER BY valor_total DESC;


-- ============================================================
-- CONSULTA 4
-- Obtener el valor total de los equipos de cada streamer.
-- ============================================================

SELECT
    s.nombre AS streamer,
    COUNT(e.id_equipo) AS total_equipos,
    SUM(e.precio * e.cantidad) AS inversion_total
FROM streamers AS s
INNER JOIN equipos_streaming AS e
    ON s.id_streamer = e.streamer_id
GROUP BY
    s.id_streamer,
    s.nombre
ORDER BY inversion_total DESC;


-- ============================================================
-- CONSULTA 5
-- Mostrar las categorías de equipos y la cantidad
-- de equipos registrados en cada una.
-- ============================================================

SELECT
    e.categoria,
    COUNT(e.id_equipo) AS total_equipos,
    SUM(e.cantidad) AS unidades_totales
FROM equipos_streaming AS e
GROUP BY e.categoria
ORDER BY unidades_totales DESC;


-- ============================================================
-- CONSULTA 6
-- Mostrar los streamers activos y la cantidad de equipos
-- que tienen registrados.
-- ============================================================

SELECT
    s.nombre AS streamer,
    s.plataforma,
    COUNT(e.id_equipo) AS cantidad_equipos
FROM streamers AS s
LEFT JOIN equipos_streaming AS e
    ON s.id_streamer = e.streamer_id
WHERE s.estado = 'activo'
GROUP BY
    s.id_streamer,
    s.nombre,
    s.plataforma
ORDER BY cantidad_equipos DESC;


-- ============================================================
-- CONSULTA 7
-- Mostrar los equipos cuyo precio sea superior al
-- promedio de todos los equipos.
-- ============================================================

SELECT
    s.nombre AS streamer,
    e.nombre_equipo AS equipo,
    e.categoria,
    e.precio
FROM streamers AS s
INNER JOIN equipos_streaming AS e
    ON s.id_streamer = e.streamer_id
WHERE e.precio > (
    SELECT AVG(precio)
    FROM equipos_streaming
)
ORDER BY e.precio DESC;


-- ============================================================
-- CONSULTA 8
-- Obtener el equipo más costoso del inventario.
-- ============================================================

SELECT
    s.nombre AS streamer,
    e.nombre_equipo AS equipo,
    e.categoria,
    e.precio,
    e.estado
FROM streamers AS s
INNER JOIN equipos_streaming AS e
    ON s.id_streamer = e.streamer_id
ORDER BY e.precio DESC
LIMIT 1;