-- =============================================================
-- Ejercicio 2 — Procedimiento con OUT (1 pto)
--
-- Escribe un procedimiento llamado `obtener_numero_empleados` que
-- reciba el código de una oficina y devuelva como parámetro de
-- salida el número de empleados que trabajan en ella.
--
-- Requisitos:
--   - Parámetro IN:  código de oficina (VARCHAR)
--   - Parámetro OUT: número de empleados (INT)
--
-- Comprobación esperada:
--   CALL obtener_numero_empleados('TOK-JP', @total);
--   SELECT @total;
--   -- Resultado: 3
-- =============================================================

DELIMITER $$
DROP PROCEDURE IF EXISTS obtener_numero_empleados$$
CREATE PROCEDURE obtener_numero_empleados(
    IN  p_codigo_oficina VARCHAR(10),
    OUT p_total          INT
)
BEGIN
    -- TODO
END$$
DELIMITER ;
