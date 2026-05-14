-- =============================================================
-- Ejercicio 4 — Función con JOIN (1 pto)
--
-- Escribe una función llamada `calcular_precio_total_pedido` que
-- dado un código de pedido devuelva el importe total del pedido.
--
-- Ten en cuenta que:
--   - Un pedido puede tener varios productos diferentes.
--   - Cada línea tiene una cantidad y un precio unitario.
--   - El importe de cada línea es `cantidad × precio_unidad`.
--
-- Comprobación esperada:
--   SELECT calcular_precio_total_pedido(15);
--   -- Resultado: 214.00
-- =============================================================

DELIMITER $$
DROP FUNCTION IF EXISTS calcular_precio_total_pedido$$
CREATE FUNCTION calcular_precio_total_pedido(p_codigo_pedido INT)
    RETURNS DECIMAL(15,2)
    READS SQL DATA
BEGIN
    DECLARE v_total DECIMAL(15,2);
    -- TODO
    RETURN v_total;
END$$
DELIMITER ;
