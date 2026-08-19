CREATE DATABASE IF NOT EXISTS campuslands_mysql;

USE campuslands_mysql;

DROP TABLE IF EXISTS estudiantes_academia;

CREATE TABLE estudiantes_academia (
    id_estudiante INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(60) NOT NULL,
    correo VARCHAR(100) NOT NULL UNIQUE,
    programa VARCHAR(50) NOT NULL,
    nivel VARCHAR(20) NOT NULL,
    promedio DECIMAL(4,2) NOT NULL,
    estado VARCHAR(20) NOT NULL,

    CONSTRAINT chk_promedio
        CHECK (promedio BETWEEN 0.00 AND 5.00),

    CONSTRAINT chk_estado
        CHECK (estado IN ('activo', 'inactivo', 'graduado', 'retirado'))
);