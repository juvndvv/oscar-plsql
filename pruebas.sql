-- Quick verification queries for each exercise.

USE jardineria;

-- E1
SELECT total_ventas_producto('Mejorana') AS e1_esperado_17;

-- E2
CALL obtener_numero_empleados('TOK-JP', @total);
SELECT @total AS e2_esperado_3;

-- E3: pick a product, insert+delete a detalle_pedido row, check stock.

-- E4
SELECT calcular_precio_total_pedido(15) AS e4_esperado_214_00;

-- E5
SELECT calcular_suma_pedidos_cliente(7) AS e5_esperado_2390_00;

-- E6
CALL calcular_pagos_pendientes();
SELECT * FROM clientes_con_pagos_pendientes LIMIT 10;

-- E7
CALL compras_inmediatas();
SELECT * FROM productos_sin_stock;
