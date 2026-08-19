USE laboratorio_formulas_quimicas;

-- Consulta 1:
-- Contar el total de formulas registradas.
SELECT
    COUNT(*) AS total_formulas
FROM formulas_quimicas;


-- Consulta 2:
-- Contar cuantas formulas se encuentran activas.
SELECT
    COUNT(*) AS formulas_activas
FROM formulas_quimicas
WHERE estado = 'activa';


-- Consulta 3:
-- Calcular la cantidad total de muestras disponibles.
SELECT
    SUM(cantidad_muestras) AS total_muestras
FROM formulas_quimicas;


-- Consulta 4:
-- Calcular el valor total de las muestras por formula.
SELECT
    nombre_formula,
    formula,
    cantidad_muestras,
    costo_muestra,
    cantidad_muestras * costo_muestra AS costo_total
FROM formulas_quimicas
ORDER BY costo_total DESC;


-- Consulta 5:
-- Obtener cantidad de formulas y muestras agrupadas por categoria.
SELECT
    categoria,
    COUNT(*) AS total_formulas,
    SUM(cantidad_muestras) AS total_muestras
FROM formulas_quimicas
GROUP BY categoria
ORDER BY total_muestras DESC;


-- Consulta 6:
-- Obtener las categorias que tienen al menos dos formulas.
SELECT
    categoria,
    COUNT(*) AS total_formulas
FROM formulas_quimicas
GROUP BY categoria
HAVING COUNT(*) >= 2
ORDER BY total_formulas DESC;


-- Consulta 7:
-- Obtener un ranking de las formulas activas con mayor cantidad de muestras.
SELECT
    nombre_formula,
    formula,
    categoria,
    cantidad_muestras
FROM formulas_quimicas
WHERE estado = 'activa'
ORDER BY cantidad_muestras DESC
LIMIT 5;