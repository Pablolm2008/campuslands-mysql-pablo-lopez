SELECT *
FROM equipos_futbol
ORDER BY puntos DESC;

SELECT
equipo,
ciudad
FROM equipos_futbol
ORDER BY equipo ASC;

SELECT
equipo,
goles_favor
FROM equipos_futbol
ORDER BY goles_favor DESC;

SELECT
equipo,
ciudad
FROM equipos_futbol
ORDER BY ciudad ASC;

SELECT
equipo,
puntos,
estado
FROM equipos_futbol
WHERE estado='Activo'
ORDER BY puntos DESC;