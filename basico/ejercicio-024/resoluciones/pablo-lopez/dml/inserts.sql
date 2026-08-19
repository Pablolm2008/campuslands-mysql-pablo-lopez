USE campuslands_mysql;

INSERT INTO trabajos_soldadura (
    nombre_trabajo,
    soldador,
    tipo_soldadura,
    material,
    horas_trabajo,
    costo,
    fecha_trabajo,
    estado
) VALUES
(
    'Estructura Metalica A',
    'Carlos Ramirez',
    'MIG',
    'Acero',
    8.50,
    850.00,
    '2026-08-05',
    'finalizado'
),
(
    'Puerta Industrial',
    'Laura Martinez',
    'TIG',
    'Acero inoxidable',
    5.00,
    620.00,
    '2026-08-07',
    'finalizado'
),
(
    'Baranda Residencial',
    'Daniel Lopez',
    'MIG',
    'Hierro',
    6.50,
    480.00,
    '2026-08-10',
    'en_proceso'
),
(
    'Reparacion de Maquinaria',
    'Sofia Hernandez',
    'Electrodo',
    'Acero',
    4.00,
    550.00,
    '2026-08-11',
    'pendiente'
),
(
    'Marco Metalico',
    'Mateo Garcia',
    'MIG',
    'Aluminio',
    3.50,
    390.00,
    '2026-08-12',
    'finalizado'
),
(
    'Soporte Industrial',
    'Camila Rodriguez',
    'TIG',
    'Acero inoxidable',
    7.00,
    780.00,
    '2026-08-13',
    'en_proceso'
),
(
    'Reja de Seguridad',
    'Andres Castillo',
    'Electrodo',
    'Hierro',
    9.00,
    720.00,
    '2026-08-14',
    'cancelado'
),
(
    'Tanque Metalico',
    'Valentina Gomez',
    'MIG',
    'Acero',
    12.00,
    1350.00,
    '2026-08-15',
    'finalizado'
),
(
    'Escalera Metalica',
    'Sebastian Perez',
    'TIG',
    'Aluminio',
    10.50,
    1120.00,
    '2026-08-16',
    'en_proceso'
),
(
    'Reparacion de Reja',
    'Natalia Sanchez',
    'Electrodo',
    'Hierro',
    2.50,
    250.00,
    '2026-08-17',
    'cancelado'
);