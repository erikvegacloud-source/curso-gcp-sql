-- ====================================================================
-- LABORATORIO 2: Evolución de Esquemas e Inspección de Metadatos
-- bq query --use_legacy_sql=false < labs/lab02-ddl/02_alter_y_metadatos.sql
-- ====================================================================

-- 1. Añadir columna de teléfono y código postal a clientes
ALTER TABLE `cloudmart_db.clientes`
ADD COLUMN IF NOT EXISTS telefono STRING,
ADD COLUMN IF NOT EXISTS codigo_postal STRING;

-- 2. Añadir columna de descuento aplicado en detalle de pedido
ALTER TABLE `cloudmart_db.detalle_pedidos`
ADD COLUMN IF NOT EXISTS descuento NUMERIC(5, 2);

-- 3. Modificar la descripción de una columna
ALTER TABLE `cloudmart_db.pedidos`
ALTER COLUMN estado SET OPTIONS (description = "Valores permitidos: PENDIENTE, PAGADO, ENVIADO, CANCELADO");

-- 4. Consulta a INFORMATION_SCHEMA: Inspeccionar todas las columnas del dataset
SELECT 
  table_name,
  column_name,
  data_type,
  is_nullable
FROM 
  `cloudmart_db.INFORMATION_SCHEMA.COLUMNS`
ORDER BY 
  table_name, ordinal_position;
