# Cursores

Obligatorio en el **ejercicio 7**.

## Plantilla canónica

```sql
DELIMITER $$
CREATE PROCEDURE compras_inmediatas()
BEGIN
    DECLARE v_codigo   VARCHAR(15);
    DECLARE v_nombre   VARCHAR(70);
    DECLARE v_cantidad INT;
    DECLARE fin        INT DEFAULT 0;

    DECLARE cur CURSOR FOR
        SELECT codigo_producto, nombre, cantidad_en_stock
        FROM productos
        WHERE cantidad_en_stock < 5;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET fin = 1;

    DELETE FROM productos_sin_stock;    -- limpiar antes

    OPEN cur;
    bucle: LOOP
        FETCH cur INTO v_codigo, v_nombre, v_cantidad;
        IF fin = 1 THEN LEAVE bucle; END IF;

        INSERT INTO productos_sin_stock(codigo_producto, nombre_producto, cantidad)
        VALUES (v_codigo, v_nombre, v_cantidad);
    END LOOP;
    CLOSE cur;
END$$
DELIMITER ;
```

## Orden OBLIGATORIO de los `DECLARE`

MySQL es muy estricto con el orden dentro de `BEGIN ... END`:

1. `DECLARE` de **variables**.
2. `DECLARE` del **cursor**.
3. `DECLARE` del **HANDLER** (`CONTINUE HANDLER FOR NOT FOUND`).
4. El resto del código (`OPEN`, `FETCH`, `CLOSE`, ...).

Si los pones desordenados → error de sintaxis.

## Flujo del cursor

1. `OPEN cur;` — abre el cursor.
2. `FETCH cur INTO v1, v2, ...;` — copia la fila actual a las
   variables y avanza una posición.
3. Cuando ya no quedan filas, el handler `NOT FOUND` pone `fin = 1`.
4. `LEAVE bucle;` sale del bucle.
5. `CLOSE cur;` libera el cursor.

## Cuándo usar cursor y cuándo no

- **Sin cursor (preferible):** cuando puedes resolverlo con un
  `INSERT ... SELECT` o un `UPDATE ... JOIN`. Es más rápido y corto.
- **Con cursor (obligatorio en el examen):** cuando lo pide
  explícitamente el enunciado, o cuando por cada fila tienes que
  ejecutar lógica condicional compleja que no cabe en un `SELECT`.
