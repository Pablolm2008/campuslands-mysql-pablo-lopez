DROP TABLE IF EXISTS equipos_futbol;

CREATE TABLE equipos_futbol(
    id INT AUTO_INCREMENT PRIMARY KEY,
    equipo VARCHAR(60) NOT NULL,
    ciudad VARCHAR(50) NOT NULL,
    partidos_jugados INT NOT NULL,
    puntos INT NOT NULL,
    goles_favor INT NOT NULL,
    goles_contra INT NOT NULL,
    estado ENUM('Activo','Suspendido') NOT NULL
);