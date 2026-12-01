-- ====================================================================
-- LABORATORIO 3: Operación MERGE (Upsert de Catálogo e Inventario)
-- bq query --use_legacy_sql=false < labs/lab03-dml-ingestion/03_merge_upsert.sql
-- ====================================================================

-- 1. Creamos una tabla staging que simula datos recibidos de un proveedor
CREATE OR REPLACE TEMP TABLE staging_novedades_productos AS
SELECT 1 AS producto_id, 'Portátil Pro 15 (v2024)' AS nombre_producto, 'Tecnología' AS categoria, NUMERIC '1399.99' AS precio, NUMERIC '880.00' AS coste, 50 AS stock
UNION ALL
SELECT 2, 'Ratón Inalámbrico Ergonómico Pro', 'Tecnología', NUMERIC '34.99', NUMERIC '14.00', 200
UNION ALL
-- Este es un producto totalmente nuevo (ID 11):
SELECT 11, 'Webcam 4K Ultra HD', 'Tecnología', NUMERIC '119.00', NUMERIC '65.00', 40;

-- 2. Aplicamos la sentencia MERGE
MERGE `cloudmart_db.productos` AS target
USING staging_novedades_productos AS source
ON target.producto_id = source.producto_id

-- Si el producto ya existe: actualizamos nombre, precio, coste y sumamos stock
WHEN MATCHED THEN
  UPDATE SET 
    target.nombre_producto = source.nombre_producto,
    target.precio = source.precio,
    target.coste = source.coste,
    target.stock = target.stock + source.stock

-- Si el producto es nuevo: lo insertamos en el catálogo
WHEN NOT MATCHED THEN
  INSERT (producto_id, nombre_producto, categoria, precio, coste, stock)
  VALUES (source.producto_id, source.nombre_producto, source.categoria, source.precio, source.coste, source.stock);

-- 3. Comprobamos el resultado: el producto 11 debe existir y el 1 y 2 deben estar actualizados
SELECT producto_id, nombre_producto, precio, stock 
FROM `cloudmart_db.productos`
WHERE producto_id IN (1, 2, 11)
ORDER BY producto_id;
