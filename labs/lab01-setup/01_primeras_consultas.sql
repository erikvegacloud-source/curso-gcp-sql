-- ====================================================================
-- LABORATORIO 1: Verificación de Entorno y Primeras Consultas
-- Proyecto: sql-gcp-cloudmart
-- Motor: Google Cloud BigQuery
-- ====================================================================

-- 1. Hola Mundo de SQL (Constantes y Aritmética)
SELECT 
  '¡Bienvenido al curso de SQL en GCP!' AS mensaje,
  CURRENT_TIMESTAMP() AS fecha_servidor,
  (10 * 5) / 2 AS calculo_prueba;

-- 2. Exploración de Dataset Público: TheLook eCommerce
-- Nota: Usaremos este esquema como inspiración para CloudMart
SELECT 
  order_id,
  user_id,
  status,
  num_of_item,
  created_at
FROM 
  `bigquery-public-data.thelook_ecommerce.orders`
ORDER BY 
  created_at DESC
LIMIT 5;

-- 3. Métricas rápidas: Total de usuarios por país
SELECT 
  country,
  COUNT(id) AS total_usuarios
FROM 
  `bigquery-public-data.thelook_ecommerce.users`
GROUP BY 
  country
ORDER BY 
  total_usuarios DESC
LIMIT 10;
