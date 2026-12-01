-- ====================================================================
-- LABORATORIO 3: Inserciones Transaccionales (Pedidos y Detalles)
-- bq query --use_legacy_sql=false < labs/lab03-dml-ingestion/01_insert_transacciones.sql
-- ====================================================================

-- 1. Insertar Pedidos Cabecera
INSERT INTO `cloudmart_db.pedidos` (pedido_id, cliente_id, fecha_pedido, estado, total)
VALUES
  (1001, 101, TIMESTAMP '2023-07-01 10:15:00', 'PAGADO', 1329.98),
  (1002, 102, TIMESTAMP '2023-07-02 11:30:00', 'PAGADO', 89.50),
  (1003, 103, TIMESTAMP '2023-07-03 16:45:00', 'ENVIADO', 598.99),
  (1004, 104, TIMESTAMP '2023-07-04 09:20:00', 'PENDIENTE', 34.90),
  (1005, 101, TIMESTAMP '2023-07-05 18:00:00', 'CANCELADO', 1299.99),
  (1006, 106, TIMESTAMP '2023-07-06 14:10:00', 'PAGADO', 273.50);

-- 2. Insertar Detalle de cada Pedido (Líneas de Compra)
-- Nota: Calculamos subtotal = cantidad * precio_unitario
INSERT INTO `cloudmart_db.detalle_pedidos` 
  (detalle_id, pedido_id, producto_id, cantidad, precio_unitario, subtotal, descuento)
VALUES
  -- Pedido 1001: 1 Portátil (1299.99) + 1 Ratón (29.99)
  (1, 1001, 1, 1, 1299.99, 1299.99, 0.00),
  (2, 1001, 2, 1, 29.99, 29.99, 0.00),

  -- Pedido 1002: 1 Teclado Mecánico
  (3, 1002, 3, 1, 89.50, 89.50, 0.00),

  -- Pedido 1003: 1 Monitor 4K (349.00) + 1 Silla Ergonómica (249.00)
  (4, 1003, 4, 1, 349.00, 349.00, 0.00),
  (5, 1003, 6, 1, 249.00, 249.00, 0.00),

  -- Pedido 1004: 1 Lámpara LED
  (6, 1004, 8, 1, 34.90, 34.90, 0.00),

  -- Pedido 1005: 1 Portátil Pro
  (7, 1005, 1, 1, 1299.99, 1299.99, 0.00),

  -- Pedido 1006: 1 Silla (249.00) + 1 Esterilla Yoga (24.50)
  (8, 1006, 6, 1, 249.00, 249.00, 0.00),
  (9, 1006, 10, 1, 24.50, 24.50, 0.00);
