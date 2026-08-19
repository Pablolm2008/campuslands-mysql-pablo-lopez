USE campuslands_mysql;

-- =========================================================
-- CONSULTA 1
-- Mostrar todos los estudiantes activos.
-- =========================================================

SELECT
    id_estudiante,
    nombre,
    programa,
    nivel,
    promedio,
    estado
FROM estudiantes_academia
WHERE estado = 'activo'
ORDER BY nombre ASC;


-- =========================================================
-- CONSULTA 2
-- Mostrar los estudiantes graduados.
-- =========================================================

SELECT
    nombre,
    programa,
    nivel,
    promedio,
    estado
FROM estudiantes_academia
WHERE estado = 'graduado'
ORDER BY promedio DESC;


-- =========================================================
-- CONSULTA 3
-- Mostrar estudiantes que no están retirados.
-- =========================================================

SELECT
    nombre,
    programa,
    nivel,
    promedio,
    estado
FROM estudiantes_academia
WHERE estado <> 'retirado'
ORDER BY promedio DESC;


-- =========================================================
-- CONSULTA 4
-- Mostrar estudiantes activos con promedio igual
-- o superior a 4.50.
-- =========================================================

SELECT
    nombre,
    programa,
    nivel,
    promedio,
    estado
FROM estudiantes_academia
WHERE estado = 'activo'
  AND promedio >= 4.50
ORDER BY promedio DESC;


-- =========================================================
-- CONSULTA 5
-- Obtener los 5 estudiantes con mayor promedio.
-- =========================================================

SELECT
    nombre,
    programa,
    nivel,
    promedio,
    estado
FROM estudiantes_academia
ORDER BY promedio DESC
LIMIT 5;


-- =========================================================
-- CONSULTA 6
-- Contar estudiantes según su estado.
-- =========================================================

SELECT
    estado,
    COUNT(*) AS total_estudiantes
FROM estudiantes_academia
GROUP BY estado
ORDER BY total_estudiantes DESC;


-- =========================================================
-- CONSULTA 7
-- Obtener indicadores generales de la academia.
-- =========================================================

SELECT
    COUNT(*) AS total_estudiantes,
    AVG(promedio) AS promedio_general,
    MAX(promedio) AS promedio_maximo,
    MIN(promedio) AS promedio_minimo
FROM estudiantes_academia;


-- =========================================================
-- CONSULTA 8
-- Generar un reporte de estudiantes activos.
-- =========================================================

SELECT
    nombre AS estudiante,
    programa AS programa_academico,
    nivel AS nivel_academico,
    promedio AS promedio_estudiante,
    estado AS estado_actual
FROM estudiantes_academia
WHERE estado = 'activo'
ORDER BY promedio_estudiante DESC;