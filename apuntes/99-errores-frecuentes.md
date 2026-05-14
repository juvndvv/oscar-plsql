# Errores frecuentes en el examen

## 1. Olvidar `READS SQL DATA` (o `DETERMINISTIC`) en funciones

Sin eso MySQL responde con el **error 1418**:

> *This function has none of DETERMINISTIC, NO SQL, or READS SQL DATA
> in its declaration...*

Solución: añade siempre `READS SQL DATA` justo después de `RETURNS`.

```sql
CREATE FUNCTION f(...)
RETURNS INT
READS SQL DATA       -- <-- esto
BEGIN ...
```

## 2. Usar un `SELECT` sin `INTO` dentro de una función

Una función **no puede devolver un conjunto de filas**, solo un valor.

```sql
-- MAL: error de "Not allowed to return a result set from a function"
SELECT codigo_producto FROM productos WHERE ...;

-- BIEN
SELECT codigo_producto INTO v_codigo
FROM productos
WHERE ...;
```

Si lo que necesitas es producir filas, usa un **procedimiento**.

## 3. Confundir `NEW` y `OLD` en triggers

- `NEW`: existe en `INSERT` y `UPDATE`.
- `OLD`: existe en `DELETE` y `UPDATE`.

En un trigger `AFTER DELETE`, `NEW` **no existe**; usa `OLD`.

## 4. Olvidar `DELIMITER $$ ... DELIMITER ;`

Sin redefinir el delimitador, el primer `;` interno corta la
definición y MySQL falla. Recuerda devolverlo a `;` al terminar.

## 5. Olvidar `DROP ... IF EXISTS` antes del `CREATE`

Al reejecutar el script falla con *"already exists"*. Pon siempre:

```sql
DROP FUNCTION  IF EXISTS nombre$$
DROP PROCEDURE IF EXISTS nombre$$
DROP TRIGGER   IF EXISTS nombre$$
```

## 6. Orden incorrecto de `DECLARE` en cursores

Tiene que ser: variables → cursor → handler. Ver
[04 — Cursores](04-cursores.md).

## 7. Variables de sesión (`@x`) vs locales (`DECLARE x`)

- `@x` vive durante la conexión. Útil para recoger un `OUT`:
  `CALL p(arg, @r); SELECT @r;`
- `DECLARE x` solo vive dentro del `BEGIN ... END`. Más rápido y
  correcto dentro de funciones/procedimientos.
