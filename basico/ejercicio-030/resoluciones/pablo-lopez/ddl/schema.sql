CREATE DATABASE IF NOT EXISTS campuslands_mysql;

USE campuslands_mysql;

DROP TABLE IF EXISTS equipos_streaming;
DROP TABLE IF EXISTS streamers;

CREATE TABLE streamers (
    id_streamer INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    canal VARCHAR(100) NOT NULL UNIQUE,
    plataforma VARCHAR(50) NOT NULL,
    estado VARCHAR(20) NOT NULL DEFAULT 'activo',

    CONSTRAINT chk_streamers_estado
        CHECK (estado IN ('activo', 'inactivo'))
);

CREATE TABLE equipos_streaming (
    id_equipo INT AUTO_INCREMENT PRIMARY KEY,
    streamer_id INT NOT NULL,
    nombre_equipo VARCHAR(100) NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    precio DECIMAL(10, 2) NOT NULL,
    cantidad INT NOT NULL DEFAULT 1,
    estado VARCHAR(20) NOT NULL DEFAULT 'operativo',

    CONSTRAINT fk_equipo_streamer
        FOREIGN KEY (streamer_id)
        REFERENCES streamers(id_streamer)
        ON UPDATE CASCADE
        ON DELETE CASCADE,

    CONSTRAINT chk_equipo_precio
        CHECK (precio >= 0),

    CONSTRAINT chk_equipo_cantidad
        CHECK (cantidad > 0),

    CONSTRAINT chk_equipo_estado
        CHECK (estado IN ('operativo', 'mantenimiento', 'reemplazado'))
);