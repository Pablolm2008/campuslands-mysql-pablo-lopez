USE campuslands_mysql;

INSERT INTO personajes_rpg
    (nombre, clase, nivel, puntos_vida, ataque, defensa, estado)
VALUES
    ('Arthas', 'Guerrero', 25, 1800, 320, 280, 'activo'),
    ('Lyra', 'Maga', 18, 950, 410, 140, 'activo'),
    ('Kael', 'Arquero', 22, 1200, 360, 190, 'activo'),
    ('Mira', 'Cleriga', 15, 1100, 220, 250, 'activo'),
    ('Draven', 'Guerrero', 30, 2100, 450, 350, 'activo'),
    ('Selene', 'Asesina', 27, 1050, 480, 180, 'activo'),
    ('Borin', 'Paladin', 20, 1750, 290, 390, 'inactivo'),
    ('Neria', 'Maga', 12, 800, 280, 120, 'derrotado'),
    ('Ragnar', 'Guerrero', 35, 2400, 520, 420, 'activo'),
    ('Elara', 'Arquera', 16, 1000, 330, 170, 'inactivo');