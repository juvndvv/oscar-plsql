-- =============================================================
-- Ejercicio 6 — Procedimiento sin cursor (2 ptos)
--
-- Escribe un procedimiento llamado `calcular_pagos_pendientes` que
-- calcule los pagos pendientes de todos los clientes e inserte los
-- resultados en una tabla.
--
-- Antes de crear el procedimiento, crea esta tabla:
--   CREATE TABLE IF NOT EXISTS clientes_con_pagos_pendientes (
--       id_cliente         INT,
--       suma_total_pedidos DECIMAL(15,2),
--       suma_total_pagos   DECIMAL(15,2),
--       pendiente_de_pago  DECIMAL(15,2)
--   );
--
-- Lógica del procedimiento:
--   1. Al inicio, borrar el contenido de
--      `clientes_con_pagos_pendientes`.
--   2. Para cada cliente, calcular la suma total de sus pedidos y
--      la suma total de sus pagos.
--   3. Si `suma_pedidos > suma_pagos`, insertar el cliente en la
--      tabla con sus datos y la diferencia.
--
-- Restricción: NO puedes usar cursores en este ejercicio.
--
-- Comprobación:
--   CALL calcular_pagos_pendientes();
--   SELECT * FROM clientes_con_pagos_pendientes LIMIT 10;
-- =============================================================

CREATE TABLE IF NOT EXISTS clientes_con_pagos_pendientes (
    id_cliente         INT,
    suma_total_pedidos DECIMAL(15,2),
    suma_total_pagos   DECIMAL(15,2),
    pendiente_de_pago  DECIMAL(15,2)
);

DELIMITER $$
DROP PROCEDURE IF EXISTS calcular_pagos_pendientes$$
CREATE PROCEDURE calcular_pagos_pendientes()
BEGIN
    TRUNCATE TABLE clientes_con_pagos_pendientes;
    -- TODO: INSERT ... SELECT uniendo pedidos+pagos agrupados por
    --       cliente, filtrando donde total_pedidos > total_pagos.
END$$
DELIMITER ;
