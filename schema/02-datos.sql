-- =============================================================
-- Datos de prueba para jardineria.
--
-- Diseñados para que las comprobaciones de los ejercicios cuadren:
--
--   E1: total_ventas_producto('Mejorana')        -> 17
--   E2: obtener_numero_empleados('TOK-JP', @t)   -> 3
--   E4: calcular_precio_total_pedido(15)         -> 214.00
--   E5: calcular_suma_pedidos_cliente(7)         -> 2390.00
--   E6: 2 clientes con pagos pendientes (1 y 7)
--   E7: 3 productos con stock < 5 (AR-002, AR-003, AR-005)
--
-- IMPORTANTE: si los triggers del E3 ya están creados, los
-- INSERT de detalle_pedido reducirán el stock automáticamente.
-- Por eso este archivo debe cargarse ANTES de crear los triggers.
-- =============================================================

USE jardineria;

-- Oficinas
INSERT INTO oficina (codigo_oficina, ciudad, pais, region, codigo_postal, telefono, linea_direccion1) VALUES
    ('TOK-JP', 'Tokyo',     'Japón',    'Chiyoda-Ku',  '102-8578', '+81 33 224 5000', '4-2-2 Marunouchi'),
    ('BCN-ES', 'Barcelona', 'España',   'Cataluña',    '08019',    '+34 93 555 1234', 'Av. Diagonal 1'),
    ('MAD-ES', 'Madrid',    'España',   'Madrid',      '28013',    '+34 91 555 5678', 'Gran Vía 1');

-- Empleados — TOK-JP debe tener 3 (E2)
INSERT INTO empleado (codigo_empleado, nombre, apellido1, apellido2, extension, email, codigo_oficina, codigo_jefe, puesto) VALUES
    (1, 'Marcus',  'Paxton',   'Cruz',     'x101', 'm.paxton@jardineria.com', 'TOK-JP', NULL, 'Director General'),
    (2, 'Akiko',   'Tanaka',   'Sato',     'x102', 'a.tanaka@jardineria.com', 'TOK-JP', 1,    'Representante Ventas'),
    (3, 'Hiroshi', 'Yamamoto', 'Kobayashi','x103', 'h.yamamoto@jardineria.com','TOK-JP', 1,   'Representante Ventas'),
    (4, 'Marta',   'Cebrián',  'Romero',   'x201', 'm.cebrian@jardineria.com','BCN-ES', 1,    'Representante Ventas'),
    (5, 'Carlos',  'Soria',    'Jiménez',  'x202', 'c.soria@jardineria.com',  'BCN-ES', 1,    'Representante Ventas'),
    (6, 'Lucía',   'Gómez',    'Pérez',    'x301', 'l.gomez@jardineria.com',  'MAD-ES', 1,    'Representante Ventas');

-- Clientes (cliente 7 será el de la comprobación del E5)
INSERT INTO cliente (codigo_cliente, nombre_cliente, nombre_contacto, apellido_contacto, telefono, ciudad, pais, codigo_empleado_rep_ventas, limite_credito) VALUES
    (1, 'Gardens Direct',   'John',   'Smith',    '+34 600 000 001', 'Madrid',     'España', 4, 5000.00),
    (2, 'Flora Boutique',   'Emma',   'Johnson',  '+34 600 000 002', 'Barcelona',  'España', 5, 4000.00),
    (3, 'Verde Plaza',      'Olivia', 'Williams', '+34 600 000 003', 'Valencia',   'España', 4, 3000.00),
    (4, 'Jardín Express',   'Liam',   'Brown',    '+34 600 000 004', 'Sevilla',    'España', 6, 2000.00),
    (5, 'Casa Botánica',    'Noah',   'Davis',    '+34 600 000 005', 'Bilbao',     'España', 6, 6000.00),
    (6, 'Plantas y Más',    'Ava',    'Miller',   '+34 600 000 006', 'Zaragoza',   'España', 5, 1500.00),
    (7, 'El Vivero Real',   'Sophia', 'Wilson',   '+34 600 000 007', 'Madrid',     'España', 4, 8000.00),
    (8, 'Garden Center XL', 'Mason',  'Moore',    '+34 600 000 008', 'Málaga',     'España', 6, 7000.00);

-- Productos
INSERT INTO producto (codigo_producto, nombre, gama, dimensiones, cantidad_en_stock, precio_venta, precio_proveedor) VALUES
    ('AR-001', 'Mejorana', 'Herbaceas',   '15cm', 50,  50.00, 25.00),  -- E1
    ('AR-002', 'Romero',   'Herbaceas',   '20cm', 3,   21.40, 10.00),  -- E7 (stock < 5)
    ('AR-003', 'Tomillo',  'Herbaceas',   '12cm', 2,   15.00,  7.00),  -- E7 (stock < 5)
    ('AR-004', 'Albahaca', 'Herbaceas',   '18cm', 20, 100.00, 45.00),
    ('AR-005', 'Laurel',   'Aromaticas',  '25cm', 4,   10.00,  4.00),  -- E7 (stock < 5)
    ('AR-006', 'Lavanda',  'Aromaticas',  '30cm', 30,  35.00, 15.00);

-- Pedidos
INSERT INTO pedido (codigo_pedido, fecha_pedido, fecha_esperada, fecha_entrega, estado, codigo_cliente) VALUES
    (10, '2025-01-10', '2025-01-15', '2025-01-14', 'Entregado', 1),
    (15, '2025-02-01', '2025-02-08', '2025-02-07', 'Entregado', 1),   -- E4: total 214.00
    (16, '2025-02-10', '2025-02-17', NULL,         'Pendiente',  2),
    (20, '2025-03-01', '2025-03-08', '2025-03-07', 'Entregado', 7),   -- E5
    (21, '2025-03-15', '2025-03-22', '2025-03-21', 'Entregado', 7),   -- E5
    (22, '2025-04-01', '2025-04-08', NULL,         'Pendiente',  7),  -- E5
    (30, '2025-04-15', '2025-04-22', '2025-04-21', 'Entregado', 5),
    (1000, '2025-05-01', '2025-05-08', NULL, 'Pendiente', 1);          -- E3 (vacío, para test del trigger)

-- Detalle de pedido — diseñado para que:
--   * Mejorana (AR-001) sume 10+7 = 17 unidades vendidas  -> E1
--   * Pedido 15 sume 10 * 21.40 = 214.00                  -> E4
--   * Cliente 7 (pedidos 20,21,22) sume 1000+500+890=2390 -> E5
INSERT INTO detalle_pedido (codigo_pedido, codigo_producto, cantidad, precio_unidad, numero_linea) VALUES
    (10, 'AR-004',  2, 100.00, 1),
    (15, 'AR-002', 10,  21.40, 1),    -- 214.00
    (16, 'AR-006',  5,  35.00, 1),
    (20, 'AR-004', 10, 100.00, 1),    -- 1000.00 (cliente 7)
    (21, 'AR-001', 10,  50.00, 1),    --  500.00 (cliente 7, Mejorana qty=10)
    (22, 'AR-001',  7,  70.00, 1),    --  490.00 (cliente 7, Mejorana qty=7)
    (22, 'AR-004',  4, 100.00, 2),    --  400.00 (cliente 7)
    (30, 'AR-006',  3,  35.00, 1);

-- Pagos — diseñados para que clientes 1 y 7 queden con saldo pendiente.
INSERT INTO pago (codigo_cliente, forma_pago, id_transaccion, fecha_pago, total) VALUES
    (1, 'Transferencia', 'TR-0001', '2025-01-20', 100.00),   -- pedidos cliente 1 = 200+214 = 414, paga 100 -> pendiente 314
    (2, 'PayPal',        'PP-0001', '2025-02-12', 175.00),   -- pedido = 175.00, paga 175 -> sin pendiente
    (5, 'PayPal',        'PP-0002', '2025-04-25', 105.00),   -- pedido 30 = 105.00 -> sin pendiente
    (7, 'Transferencia', 'TR-0002', '2025-03-15', 800.00),   -- cliente 7 pedidos = 2390, paga 1500 -> pendiente 890
    (7, 'Cheque',        'CH-0001', '2025-03-30', 700.00);
