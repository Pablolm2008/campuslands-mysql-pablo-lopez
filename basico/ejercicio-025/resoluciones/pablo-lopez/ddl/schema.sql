CREATE DATABASE IF NOT EXISTS laboratorio_formulas_quimicas;

USE laboratorio_formulas_quimicas;

DROP TABLE IF EXISTS formulas_quimicas;

CREATE TABLE formulas_quimicas (
    id_formula INT AUTO_INCREMENT PRIMARY KEY,
    nombre_formula VARCHAR(100) NOT NULL,
    formula VARCHAR(50) NOT NULL UNIQUE,
    categoria VARCHAR(50) NOT NULL,
    cantidad_muestras INT NOT NULL,
    costo_muestra DECIMAL(10,2) NOT NULL,
    estado ENUM('activa', 'inactiva') NOT NULL DEFAULT 'activa',
    fecha_registro DATE NOT NULL,

    CONSTRAINT chk_cantidad_muestras
        CHECK (cantidad_muestras >= 0),

    CONSTRAINT chk_costo_muestra
        CHECK (costo_muestra >= 0)
);