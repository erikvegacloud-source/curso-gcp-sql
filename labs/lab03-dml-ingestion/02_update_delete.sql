-- ====================================================================
-- LABORATORIO 3: Actualizaciones y Borrados Controlados
-- bq query --use_legacy_sql=false < labs/lab03-dml-ingestion/02_update_delete.sql
-- ====================================================================

-- 1. UPDATE: El pedido 1004 pasa de PENDIENTE a PAGADO
UPDATE `cloudmart_db.pedidos`
SET estado = 'PAGADO'
WHERE pedido_id = 1004;

-- 2. UPDATE condicional con cálculo:
-- Incrementamos un 5% el precio de todos los productos de categoría 'Tecnología'
UPDATE `cloudmart_db.productos`
SET precio = ROUND(precio * 1.05, 2)
WHERE categoria = 'Tecnología';

-- 3. UPDATE con subconsulta: Desactivar clientes que no tengan ningún pedido
UPDATE `cloudmart_db.clientes`
SET activo = FALSE
WHERE cliente_id NOT IN (
  SELECT DISTINCT cliente_id FROM `cloudmart_db.pedidos`
);

-- 4. DELETE: Borrar líneas de pedidos que pertenezcan a pedidos CANCELADOS
-- Primero localizamos las líneas asociadas al pedido 1005 (CANCELADO)
DELETE FROM `cloudmart_db.detalle_pedidos`
WHERE pedido_id IN (
  SELECT pedido_id FROM `cloudmart_db.pedidos` WHERE estado = 'CANCELADO'
);
