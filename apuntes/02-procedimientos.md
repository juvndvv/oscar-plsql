# Procedimientos (MySQL)

## Procedimiento con parámetro `OUT`

```sql
DELIMITER $$
CREATE PROCEDURE mi_proc(IN codigo VARCHAR(10), OUT total INT)
BEGIN
    SELECT COUNT(*) INTO total
    FROM empleados
    WHERE codigo_oficina = codigo;
END$$
DELIMITER ;

-- Llamada:
CALL mi_proc('TOK-JP', @resultado);
SELECT @resultado;
```

## Tipos de parámetros

- `IN`    — el procedimiento recibe el valor (por defecto).
- `OUT`   — el procedimiento devuelve un valor por ese parámetro.
- `INOUT` — recibe y devuelve.

## Patrón típico: rellenar una tabla de resultados sin cursor

Como en el ejercicio 6, suele bastar con un `INSERT ... SELECT`:

```sql
CREATE PROCEDURE calcular_pagos_pendientes()
BEGIN
    TRUNCATE TABLE clientes_con_pagos_pendientes;

    INSERT INTO clientes_con_pagos_pendientes
        (id_cliente, suma_total_pedidos, suma_total_pagos, pendiente_de_pago)
    SELECT
        c.codigo_cliente,
        IFNULL(SUM(DISTINCT total_pedido.total), 0)     AS suma_pedidos,
        IFNULL(SUM(DISTINCT pa.total), 0)               AS suma_pagos,
        ...
    FROM cliente c
    LEFT JOIN ...
    GROUP BY c.codigo_cliente
    HAVING suma_pedidos > suma_pagos;
END
```

> Truco: si vas a sumar dos cosas que vienen de JOINs distintos,
> calcula cada suma en una **subconsulta** para no duplicar filas.

## Variables locales y de sesión

- `DECLARE v INT;`  → variable local del procedimiento.
- `SET v = 0;`      → asignación.
- `@total`          → variable de sesión, vive fuera del procedimiento.

## Bucles disponibles

```sql
-- LOOP con LEAVE
bucle: LOOP
    ...
    IF condicion THEN LEAVE bucle; END IF;
END LOOP;

-- WHILE
WHILE condicion DO
    ...
END WHILE;

-- REPEAT
REPEAT
    ...
UNTIL condicion END REPEAT;
```
