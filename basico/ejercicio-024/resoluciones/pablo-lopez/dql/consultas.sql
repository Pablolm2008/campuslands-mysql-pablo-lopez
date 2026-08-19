USE campuslands_mysql;

-- =========================================================
-- CONSULTA 1
-- Mostrar todos los trabajos antes de realizar DELETE.
-- Sirve como comprobacion del estado inicial.
-- =========================================================

SELECT
    id_trabajo,
    nombre_trabajo,
    soldador,
    tipo_soldadura,
    material,
    costo,
    estado
FROM trabajos_soldadura
ORDER BY id_trabajo;


-- =========================================================
-- CONSULTA 2
-- Identificar los trabajos que se encuentran cancelados.
-- Esta consulta permite comprobar previamente los registros
-- que seran eliminados.
-- =========================================================

SELECT
    id_trabajo,
    nombre_trabajo,
    soldador,
    estado
FROM trabajos_soldadura
WHERE estado = 'cancelado'
ORDER BY id_trabajo;


-- =========================================================
-- CONSULTA 3
-- Eliminar de manera controlada los trabajos cancelados.
-- El WHERE evita eliminar registros de otros estados.
-- =========================================================

DELETE FROM trabajos_soldadura
WHERE estado = 'cancelado';


-- =========================================================
-- CONSULTA 4
-- Comprobar que ya no existen trabajos cancelados.
-- =========================================================

SELECT
    id_trabajo,
    nombre_trabajo,
    estado
FROM trabajos_soldadura
WHERE estado = 'cancelado';


-- =========================================================
-- CONSULTA 5
-- Mostrar los trabajos que permanecen en la tabla
-- despues del DELETE.
-- =========================================================

SELECT
    id_trabajo,
    nombre_trabajo,
    soldador,
    tipo_soldadura,
    material,
    horas_trabajo,
    costo,
    estado
FROM trabajos_soldadura
ORDER BY id_trabajo;


-- =========================================================
-- CONSULTA 6
-- Contar los trabajos restantes agrupados por estado.
-- Permite comprobar el estado general de los datos.
-- =========================================================

SELECT
    estado,
    COUNT(*) AS total_trabajos
FROM trabajos_soldadura
GROUP BY estado
ORDER BY total_trabajos DESC;


-- =========================================================
-- CONSULTA 7
-- Mostrar los trabajos restantes ordenados por costo
-- de mayor a menor.
-- =========================================================

SELECT
    id_trabajo,
    nombre_trabajo,
    soldador,
    costo,
    estado
FROM trabajos_soldadura
ORDER BY costo DESC;