USE campuslands_mysql;

INSERT INTO streamers
    (nombre, canal, plataforma, estado)
VALUES
    ('Carlos Mendoza', 'CarlosPlay', 'Twitch', 'activo'),
    ('Laura Castillo', 'LauraStream', 'YouTube', 'activo'),
    ('Diego Ramirez', 'DiegoGaming', 'Twitch', 'activo'),
    ('Sofia Herrera', 'SofiaLive', 'Kick', 'activo'),
    ('Andres Morales', 'AndresTech', 'YouTube', 'inactivo');


INSERT INTO equipos_streaming
    (streamer_id, nombre_equipo, categoria, precio, cantidad, estado)
VALUES
    (1, 'PC Gaming Ryzen 7', 'Computador', 8500.00, 1, 'operativo'),
    (1, 'Microfono HyperX', 'Audio', 950.00, 1, 'operativo'),
    (1, 'Webcam Logitech C920', 'Camara', 750.00, 1, 'operativo'),

    (2, 'PC Gaming Core i7', 'Computador', 7800.00, 1, 'operativo'),
    (2, 'Microfono Blue Yeti', 'Audio', 1100.00, 1, 'mantenimiento'),
    (2, 'Aro de luz LED', 'Iluminacion', 450.00, 2, 'operativo'),

    (3, 'PC Gaming Ryzen 5', 'Computador', 6200.00, 1, 'operativo'),
    (3, 'Audifonos Gaming', 'Audio', 650.00, 1, 'operativo'),

    (4, 'Camara Sony Streaming', 'Camara', 5200.00, 1, 'operativo'),
    (4, 'Brazo para microfono', 'Accesorios', 380.00, 1, 'operativo'),
    (4, 'Panel LED RGB', 'Iluminacion', 600.00, 3, 'operativo'),

    (5, 'Capturadora de video', 'Video', 1400.00, 1, 'reemplazado');