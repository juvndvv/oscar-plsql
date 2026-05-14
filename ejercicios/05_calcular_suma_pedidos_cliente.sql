-- =============================================================
-- Ejercicio 5 — Función que llama a otra función (1 pto)
--
-- Escribe una función llamada `calcular_suma_pedidos_cliente` que
-- dado un código de cliente devuelva el importe total de todos sus
-- pedidos.
--
-- Requisito importante: debes reutilizar la función
-- `calcular_precio_total_pedido` del ejercicio anterior dentro de
-- esta función.
--
-- Pista: necesitarás recorrer los pedidos del cliente. Piensa cómo
-- obtener todos los códigos de pedido de un cliente y sumar sus
-- importes.
--
-- Comprobación esperada:
--   SELECT calcular_suma_pedidos_cliente(7);
--   -- Resultado: 2390.00
-- =============================================================

DELIMITER $$
DROP FUNCTION IF EXISTS calcular_suma_pedidos_cliente$$
CREATE FUNCTION calcular_suma_pedidos_cliente(p_codigo_cliente INT)
    RETURNS DECIMAL(15,2)
    READS SQL DATA
BEGIN
    DECLARE v_total DECIMAL(15,2) DEFAULT 0;
    -- TODO: recorrer los pedidos del cliente y acumular
    --       calcular_precio_total_pedido(codigo_pedido)
    RETURN v_total;
END$$
DELIMITER ;
