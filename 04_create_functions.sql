-- Función para calcular el descuento aplicado a un producto.
CREATE OR REPLACE FUNCTION calcular_precio_final(
    precio_original NUMERIC,
    porcentaje_descuento NUMERIC
)
RETURNS NUMERIC AS $$
DECLARE
    precio_final NUMERIC;
BEGIN
    -- Validar que el porcentaje de descuento esté entre 0 y 100.
    IF porcentaje_descuento < 0 OR porcentaje_descuento > 100 THEN
        RAISE EXCEPTION 'El porcentaje de descuento debe estar entre 0 y 100.';
    END IF;

    -- Calcular el precio final
    precio_final := precio_original * (1 - porcentaje_descuento / 100);

    RETURN precio_final;
END;
$$ LANGUAGE plpgsql;
