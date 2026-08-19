USE campuslands_mysql;

-- ============================================================
-- EJERCICIO 029 - FECHAS BASICAS
-- Marketplace de accesorios
-- ============================================================


-- ============================================================
-- CONSULTA 1
-- Mostrar todos los accesorios ordenados por fecha
-- de publicación, desde el más reciente al más antiguo.
-- ============================================================

SELECT
    id_accesorio,
    nombre,
    categoria,
    precio,
    fecha_publicacion,
    estado
FROM accesorios
ORDER BY fecha_publicacion DESC;


-- ============================================================
-- CONSULTA 2
-- Mostrar los accesorios publicados durante el segundo
-- trimestre de 2026.
-- ============================================================

SELECT
    id_accesorio,
    nombre,
    categoria,
    fecha_publicacion,
    precio
FROM accesorios
WHERE fecha_publicacion BETWEEN '2026-04-01' AND '2026-06-30'
ORDER BY fecha_publicacion ASC;


-- ============================================================
-- CONSULTA 3
-- Mostrar los accesorios publicados después del
-- 30 de junio de 2026.
-- ============================================================

SELECT
    id_accesorio,
    nombre,
    categoria,
    fecha_publicacion,
    estado
FROM accesorios
WHERE fecha_publicacion > '2026-06-30'
ORDER BY fecha_publicacion ASC;


-- ============================================================
-- CONSULTA 4
-- Mostrar los accesorios activos y calcular cuántos días
-- han transcurrido desde su publicación hasta una fecha
-- de referencia.
--
-- Se utiliza una fecha fija para que el resultado sea
-- reproducible durante la revisión del ejercicio.
-- ============================================================

SELECT
    nombre,
    categoria,
    fecha_publicacion,
    DATEDIFF('2026-08-18', fecha_publicacion) AS dias_desde_publicacion
FROM accesorios
WHERE estado = 'activo'
ORDER BY dias_desde_publicacion DESC;


-- ============================================================
-- CONSULTA 5
-- Mostrar los accesorios que fueron actualizados después
-- de su fecha de publicación.
-- ============================================================

SELECT
    nombre,
    fecha_publicacion,
    fecha_actualizacion,
    DATEDIFF(fecha_actualizacion, fecha_publicacion) AS dias_hasta_actualizacion
FROM accesorios
WHERE fecha_actualizacion IS NOT NULL
  AND fecha_actualizacion > fecha_publicacion
ORDER BY fecha_actualizacion ASC;


-- ============================================================
-- CONSULTA 6
-- Contar cuántos accesorios fueron publicados durante
-- cada mes del año 2026.
-- ============================================================

SELECT
    MONTH(fecha_publicacion) AS numero_mes,
    MONTHNAME(fecha_publicacion) AS mes,
    COUNT(*) AS total_accesorios
FROM accesorios
WHERE YEAR(fecha_publicacion) = 2026
GROUP BY
    MONTH(fecha_publicacion),
    MONTHNAME(fecha_publicacion)
ORDER BY numero_mes ASC;


-- ============================================================
-- CONSULTA 7
-- Obtener el accesorio más recientemente publicado.
-- ============================================================

SELECT
    nombre,
    categoria,
    precio,
    fecha_publicacion,
    estado
FROM accesorios
ORDER BY fecha_publicacion DESC
LIMIT 1;


-- ============================================================
-- CONSULTA 8
-- Obtener un reporte de accesorios activos agrupados
-- por categoría, mostrando cantidad y precio promedio.
-- ============================================================

SELECT
    categoria,
    COUNT(*) AS total_accesorios,
    AVG(precio) AS precio_promedio
FROM accesorios
WHERE estado = 'activo'
GROUP BY categoria
ORDER BY precio_promedio DESC;