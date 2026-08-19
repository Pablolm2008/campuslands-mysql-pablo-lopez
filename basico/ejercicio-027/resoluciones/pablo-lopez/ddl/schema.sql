CREATE DATABASE IF NOT EXISTS campuslands_mysql;

USE campuslands_mysql;

DROP TABLE IF EXISTS personajes_aventura;

CREATE TABLE personajes_aventura (
    id_personaje INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE,
    clase VARCHAR(30) NOT NULL,
    nivel TINYINT UNSIGNED NOT NULL,
    puntos_vida INT UNSIGNED NOT NULL,
    ataque INT UNSIGNED NOT NULL,
    defensa INT UNSIGNED NOT NULL,
    estado VARCHAR(20) NOT NULL,

    CONSTRAINT chk_nivel
        CHECK (nivel BETWEEN 1 AND 100),

    CONSTRAINT chk_puntos_vida
        CHECK (puntos_vida > 0),

    CONSTRAINT chk_ataque
        CHECK (ataque >= 0),

    CONSTRAINT chk_defensa
        CHECK (defensa >= 0),

    CONSTRAINT chk_estado
        CHECK (estado IN ('activo', 'inactivo', 'derrotado'))
);