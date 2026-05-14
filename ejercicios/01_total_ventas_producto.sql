-- =============================================================
-- Ejercicio 1 — Función simple (1 pto)
--
-- Escribe una función llamada `total_ventas_producto` que reciba
-- como parámetro de entrada el nombre de un producto y devuelva la
-- cantidad total de unidades vendidas de ese producto en todos los
-- pedidos.
--
-- Requisitos:
--   - Parámetro de entrada: nombre del producto (VARCHAR)
--   - Retorna: entero con la suma de unidades vendidas
--
-- Comprobación esperada:
--   SELECT total_ventas_producto('Mejorana');
--   -- Resultado: 17
-- =============================================================

DELIMITER $$
DROP FUNCTION IF EXISTS total_ventas_producto$$
CREATE FUNCTION total_ventas_producto(p_nombre VARCHAR(70))
    RETURNS INT
    READS SQL DATA
BEGIN
    DECLARE v_total INT;
    -- TODO
    RETURN v_total;
END$$
DELIMITER ;
