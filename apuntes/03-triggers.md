# Triggers

La parte más importante del examen (**2 puntos**).

## Estructura

```sql
DELIMITER $$
CREATE TRIGGER trigger_control_stock_insert
AFTER INSERT ON detalle_pedido
FOR EACH ROW
BEGIN
    UPDATE productos
    SET cantidad_en_stock = cantidad_en_stock - NEW.cantidad
    WHERE codigo_producto = NEW.codigo_producto;
END$$
DELIMITER ;
```

Para el `DELETE` se crea **otro trigger** que sume en vez de restar
y use `OLD` en vez de `NEW`:

```sql
CREATE TRIGGER trigger_control_stock_delete
AFTER DELETE ON detalle_pedido
FOR EACH ROW
BEGIN
    UPDATE productos
    SET cantidad_en_stock = cantidad_en_stock + OLD.cantidad
    WHERE codigo_producto = OLD.codigo_producto;
END;
```

## NEW vs OLD

| Evento   | `NEW` | `OLD` |
| -------- | :---: | :---: |
| INSERT   |   ✔   |   ✘   |
| UPDATE   |   ✔   |   ✔   |
| DELETE   |   ✘   |   ✔   |

En un trigger de `DELETE` **solo existe `OLD`**.

## Momento del disparo

- `BEFORE` — se ejecuta antes del cambio. Permite validar o modificar `NEW`.
- `AFTER`  — se ejecuta después. Para propagar cambios a otras tablas
  (es lo que usamos en el control de stock).

## Errores típicos

- Olvidar `FOR EACH ROW`.
- Usar `NEW.x` en un trigger de DELETE.
- Crear un único trigger para INSERT y DELETE — no se puede.
  Hay que crear dos triggers separados.
- No hacer `DROP TRIGGER IF EXISTS` antes y obtener
  *"trigger already exists"* al reejecutar el script.
