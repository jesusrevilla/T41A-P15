-- Eliminar tabla si existe
DROP TABLE IF EXISTS productos;

-- Crear la tabla de productos
CREATE TABLE productos (
    id SERIAL PRIMARY KEY,
    nombre TEXT NOT NULL,
    precio NUMERIC(10, 2) NOT NULL,
    stock INT DEFAULT 0
);
