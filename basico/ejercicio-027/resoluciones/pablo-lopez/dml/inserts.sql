USE campuslands_mysql;

INSERT INTO personajes_aventura
    (nombre, clase, nivel, puntos_vida, ataque, defensa, estado)
VALUES
    ('Aldric', 'Guerrero', 28, 1900, 360, 310, 'activo'),
    ('Elena', 'Exploradora', 21, 1350, 340, 220, 'activo'),
    ('Kael', 'Mago', 25, 1050, 450, 160, 'activo'),
    ('Brina', 'Arquera', 18, 1150, 380, 190, 'activo'),
    ('Darius', 'Guerrero', 35, 2300, 510, 390, 'activo'),
    ('Lyra', 'Asesina', 30, 1000, 540, 170, 'activo'),
    ('Orin', 'Paladin', 24, 2100, 320, 430, 'inactivo'),
    ('Nadia', 'Exploradora', 16, 1200, 290, 210, 'derrotado'),
    ('Ragnar', 'Guerrero', 40, 2600, 580, 450, 'activo'),
    ('Selene', 'Maga', 14, 850, 300, 130, 'inactivo');