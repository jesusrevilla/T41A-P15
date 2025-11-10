-- Ejemplo de una vista simple (ajusta según tus necesidades)
CREATE OR REPLACE VIEW vista_productos_caros AS
SELECT id, nombre, precio FROM productos WHERE precio > 100.00;
