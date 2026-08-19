USE laboratorio_formulas_quimicas;

INSERT INTO formulas_quimicas
    (nombre_formula, formula, categoria, cantidad_muestras, costo_muestra, estado, fecha_registro)
VALUES
    ('Agua', 'H2O', 'Oxidos', 25, 12.50, 'activa', '2026-08-01'),
    ('Dioxido de carbono', 'CO2', 'Oxidos', 18, 15.00, 'activa', '2026-08-02'),
    ('Cloruro de sodio', 'NaCl', 'Sales', 30, 8.75, 'activa', '2026-08-03'),
    ('Acido clorhidrico', 'HCl', 'Acidos', 12, 22.50, 'activa', '2026-08-04'),
    ('Acido sulfurico', 'H2SO4', 'Acidos', 10, 35.00, 'activa', '2026-08-05'),
    ('Hidroxido de sodio', 'NaOH', 'Bases', 20, 18.25, 'activa', '2026-08-06'),
    ('Amoniaco', 'NH3', 'Bases', 15, 16.50, 'inactiva', '2026-08-07'),
    ('Carbonato de calcio', 'CaCO3', 'Sales', 22, 11.75, 'activa', '2026-08-08'),
    ('Metano', 'CH4', 'Hidrocarburos', 14, 19.50, 'activa', '2026-08-09'),
    ('Etanol', 'C2H5OH', 'Alcoholes', 16, 25.00, 'inactiva', '2026-08-10');