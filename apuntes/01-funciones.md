# Funciones (MySQL)

Estructura mínima:

```sql
DELIMITER $$
DROP FUNCTION IF EXISTS mi_funcion$$
CREATE FUNCTION mi_funcion(param INT)
RETURNS INT
READS SQL DATA
BEGIN
    DECLARE resultado INT;
    SELECT COUNT(*) INTO resultado FROM tabla WHERE columna = param;
    RETURN resultado;
END$$
DELIMITER ;

-- Llamada:
SELECT mi_funcion(7);
```

## Puntos clave

- **Una función siempre devuelve un valor** con `RETURN`.
- Solo admite parámetros `IN` (no se ponen las palabras `IN`/`OUT`).
- Hay que declarar la característica de acceso a datos:
  `READS SQL DATA` (lee), `MODIFIES SQL DATA` (escribe),
  `NO SQL`, `CONTAINS SQL`, o `DETERMINISTIC`. Sin esto MySQL
  lanza el **error 1418**.
- Solo puedes usar `SELECT ... INTO variable`. Un `SELECT` que
  devuelva filas dentro de una función da error.
- Las variables se declaran al inicio del `BEGIN` con `DECLARE`.

## Llamar a una función desde otra (ejercicio 5)

Dentro de un procedimiento o de otra función puedes invocarla
como cualquier expresión:

```sql
SET v_total = v_total + calcular_precio_total_pedido(v_codigo_pedido);
```
