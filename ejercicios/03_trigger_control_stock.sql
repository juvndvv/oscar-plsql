-- =============================================================
-- Ejercicio 3 — Trigger de control de stock (2 ptos)
--
-- Crea un trigger (o dos triggers separados) llamado
-- `trigger_control_stock` que mantenga actualizado el stock de
-- productos automáticamente:
--
--   - Cuando se inserta una fila en `detalle_pedido` -> restar la
--     cantidad al stock del producto.
--   - Cuando se elimina una fila de `detalle_pedido` -> sumar la
--     cantidad al stock del producto.
--
-- Tabla afectada:           `productos` (columna `cantidad_en_stock`)
-- Tabla que dispara trigger: `detalle_pedido`
--
-- Comprobación:
--   Anota el stock de un producto, inserta una línea de pedido con
--   ese producto y verifica que el stock ha bajado. Luego elimina
--   la línea y verifica que el stock ha vuelto al valor original.
-- =============================================================

DELIMITER $$

DROP TRIGGER IF EXISTS trigger_control_stock_insert$$
CREATE TRIGGER trigger_control_stock_insert
AFTER INSERT ON detalle_pedido
FOR EACH ROW
BEGIN
    -- TODO: restar NEW.cantidad a productos.cantidad_en_stock
END$$

DROP TRIGGER IF EXISTS trigger_control_stock_delete$$
CREATE TRIGGER trigger_control_stock_delete
AFTER DELETE ON detalle_pedido
FOR EACH ROW
BEGIN
    -- TODO: sumar OLD.cantidad a productos.cantidad_en_stock
END$$

DELIMITER ;
