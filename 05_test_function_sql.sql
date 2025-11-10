-- 1. PRUEBA DIRECTA: Verificar la función con valores fijos
SELECT 'Prueba 1: 100 con 15% de descuento' AS test_case,
       calcular_precio_final(100.00, 15) AS resultado_esperado_85_00;

SELECT 'Prueba 2: 350.50 con 5% de descuento' AS test_case,
       calcular_precio_final(350.50, 5) AS resultado;

-- 2. CREAR VISTA: Usar la función con los datos de la tabla 'productos'
CREATE OR REPLACE VIEW productos_con_descuento_10 AS
SELECT
    id,
    nombre,
    precio AS precio_original,
    calcular_precio_final(precio, 10) AS precio_con_descuento_10
FROM
    productos;

-- 3. CONSULTAR LA VISTA
SELECT * FROM productos_con_descuento_10;
