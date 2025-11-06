INSERT INTO productos (nombre, precio, stock) VALUES
('Laptop Dell XPS 15', 1499.99, 10),
('Monitor Samsung 27"', 249.50, 25),
('Teclado Mecánico Keychron', 85.00, 50),
('Mouse Logitech MX Master 3', 99.90, 45),
('Audífonos Sony WH-1000XM4', 348.00, 30),
('Silla de Oficina Ergonómica', 215.75, 15),
('Disco Duro Externo 1TB', 59.99, 100),
('Smartphone Google Pixel 7', 599.00, 20),
('Cargador Anker USB-C 65W', 39.99, 70),
('Mochila para Laptop', 45.20, 5);

INSERT INTO departamentos (nombre_depto) VALUES
('Ventas'),
('Ingeniería'),
('Recursos Humanos');

INSERT INTO empleados (nombre, email, id_depto) VALUES
('Ana Pérez', 'ana@empresa.com', 2),    -- Ingeniería
('Luis Gómez', 'luis@empresa.com', 2),   -- Ingeniería
('Carla Díaz', 'carla@empresa.com', 1),  -- Ventas
('Marco Polo', 'marco@empresa.com', 2),  -- Ingeniería
('Sofía Rivas', 'sofia@empresa.com', 3); -- RRHH
