SELECT *
FROM skins;

SELECT
    nombre AS Skin,
    arma AS Arma,
    precio AS Precio
FROM skins
WHERE estado = 'Disponible';

SELECT
    nombre AS Skin,
    arma AS Arma,
    precio AS Precio
FROM skins
ORDER BY precio DESC
LIMIT 5;

SELECT
    rareza,
    COUNT(*) AS total_skins
FROM skins
GROUP BY rareza;

SELECT
    arma,
    AVG(precio) AS precio_promedio
FROM skins
GROUP BY arma
ORDER BY precio_promedio DESC;