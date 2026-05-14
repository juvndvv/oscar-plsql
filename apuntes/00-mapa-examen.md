# Mapa del examen

Los 4 bloques que entran:

1. **Procedimiento vs función** — la diferencia que más cae.
2. **Funciones** (ejercicios 1, 4, 5).
3. **Procedimientos** con `OUT` y/o cursor (ejercicios 2, 6, 7).
4. **Triggers** sobre `detalle_pedido` (ejercicio 3, 2 puntos).

## Procedimiento vs Función

|                          | Procedimiento        | Función              |
| ------------------------ | -------------------- | -------------------- |
| Se llama con             | `CALL nombre()`      | `SELECT nombre()`    |
| Devuelve valor           | No (usa `OUT`)       | Sí, con `RETURN`     |
| Parámetros               | `IN`, `OUT`, `INOUT` | Solo `IN`            |
| Uso dentro de SQL        | No                   | Sí                   |

> **Regla rápida:** ¿quieres usarlo dentro de un `SELECT`? Función.
> ¿Quieres modificar tablas o devolver varios valores? Procedimiento.

## Índice de apuntes

- [01 — Funciones](01-funciones.md)
- [02 — Procedimientos](02-procedimientos.md)
- [03 — Triggers](03-triggers.md)
- [04 — Cursores](04-cursores.md)
- [99 — Errores frecuentes](99-errores-frecuentes.md)
