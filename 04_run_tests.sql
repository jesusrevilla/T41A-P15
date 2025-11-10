-- CREAR VISTA: Muestra el precio con un 10% de descuento aplicado
CREATE OR REPLACE VIEW productos_con_descuento_10 AS
SELECT
    id,
    nombre,
    precio AS precio_original,
    calcular_precio_final(precio, 10) AS precio_con_descuento_10
FROM
    productos;

-- PRUEBA RÁPIDA: Invocar la función directamente para verificar
SELECT 'Prueba de 100 con 15% de descuento' AS test_case,
       calcular_precio_final(100.00, 15) AS resultado;

SELECT 'Prueba de 1200 con 25% de descuento' AS test_case,
       calcular_precio_final(1200.00, 25) AS resultado;

-- CONSULTAR LA VISTA
SELECT * FROM productos_con_descuento_10;
