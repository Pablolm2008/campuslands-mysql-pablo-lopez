CREATE DATABASE IF NOT EXISTS campuslands_mysql;

USE campuslands_mysql;

DROP TABLE IF EXISTS accesorios;

CREATE TABLE accesorios (
    id_accesorio INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    precio DECIMAL(10, 2) NOT NULL,
    fecha_publicacion DATE NOT NULL,
    fecha_actualizacion DATE,
    estado VARCHAR(20) NOT NULL DEFAULT 'activo',
    
    CONSTRAINT chk_accesorios_precio
        CHECK (precio >= 0),
    
    CONSTRAINT chk_accesorios_estado
        CHECK (estado IN ('activo', 'agotado', 'inactivo')),
    
    CONSTRAINT chk_accesorios_fechas
        CHECK (
            fecha_actualizacion IS NULL
            OR fecha_actualizacion >= fecha_publicacion
        )
);