-- =============================================================
-- Ejercicio 7 — Procedimiento con cursor (2 ptos)
--
-- Paso 1 — Crea la tabla:
--   CREATE TABLE IF NOT EXISTS productos_sin_stock (
--       id               INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
--       codigo_producto  VARCHAR(15),
--       nombre_producto  VARCHAR(70),
--       cantidad         INT
--   );
--
-- Paso 2 — Crea el procedimiento:
--   Escribe un procedimiento llamado `compras_inmediatas` que:
--     1. Borre el contenido de `productos_sin_stock` al inicio.
--     2. Recorra con un cursor todos los productos cuyo stock sea
--        inferior a 5 unidades.
--     3. Inserte cada uno de esos productos en
--        `productos_sin_stock`.
--
-- Restricción: ES OBLIGATORIO usar un cursor en este ejercicio.
--
-- Comprobación:
--   CALL compras_inmediatas();
--   SELECT * FROM productos_sin_stock;
-- =============================================================

CREATE TABLE IF NOT EXISTS productos_sin_stock (
    id               INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    codigo_producto  VARCHAR(15),
    nombre_producto  VARCHAR(70),
    cantidad         INT
);

DELIMITER $$
DROP PROCEDURE IF EXISTS compras_inmediatas$$
CREATE PROCEDURE compras_inmediatas()
BEGIN
    DECLARE v_done            INT DEFAULT 0;
    DECLARE v_codigo_producto VARCHAR(15);
    DECLARE v_nombre          VARCHAR(70);
    DECLARE v_cantidad        INT;

    DECLARE cur_bajo_stock CURSOR FOR
        SELECT codigo_producto, nombre, cantidad_en_stock
        FROM productos
        WHERE cantidad_en_stock < 5;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_done = 1;

    TRUNCATE TABLE productos_sin_stock;

    OPEN cur_bajo_stock;
    bucle: LOOP
        FETCH cur_bajo_stock INTO v_codigo_producto, v_nombre, v_cantidad;
        IF v_done = 1 THEN
            LEAVE bucle;
        END IF;
        -- TODO: INSERT INTO productos_sin_stock (...)
    END LOOP;
    CLOSE cur_bajo_stock;
END$$
DELIMITER ;
