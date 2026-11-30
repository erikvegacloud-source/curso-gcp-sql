-- ====================================================================
-- LABORATORIO 2: DDL y Definición de Esquemas para CloudMart
-- Motor: Google Cloud BigQuery
-- bq query --use_legacy_sql=false < labs/lab02-ddl/01_creacion_tablas.sql
-- ====================================================================

-- 1. Creación del Dataset
CREATE SCHEMA IF NOT EXISTS `cloudmart_db`
OPTIONS (
  location = 'US',
  description = 'Base de datos transaccional central de CloudMart'
);

-- 2. Tabla Clientes
CREATE OR REPLACE TABLE `cloudmart_db.clientes` (
  cliente_id INT64 NOT NULL OPTIONS(description="Identificador único del cliente"),
  nombre STRING NOT NULL,
  email STRING NOT NULL,
  pais STRING DEFAULT 'España',
  fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP(),
  activo BOOL DEFAULT TRUE,
  PRIMARY KEY (cliente_id) NOT ENFORCED
)
OPTIONS (
  description = "Tabla de clientes registrados en CloudMart"
);

-- 3. Tabla Productos
CREATE OR REPLACE TABLE `cloudmart_db.productos` (
  producto_id INT64 NOT NULL,
  nombre_producto STRING NOT NULL,
  categoria STRING NOT NULL,
  precio NUMERIC(10, 2) NOT NULL,
  coste NUMERIC(10, 2) NOT NULL,
  stock INT64 DEFAULT 0,
  PRIMARY KEY (producto_id) NOT ENFORCED
)
OPTIONS (
  description = "Catálogo maestro de productos y precios"
);

-- 4. Tabla Pedidos (Cabecera)
CREATE OR REPLACE TABLE `cloudmart_db.pedidos` (
  pedido_id INT64 NOT NULL,
  cliente_id INT64 NOT NULL,
  fecha_pedido TIMESTAMP DEFAULT CURRENT_TIMESTAMP(),
  estado STRING NOT NULL, -- 'PENDIENTE', 'PAGADO', 'CANCELADO', 'ENVIADO'
  total NUMERIC(12, 2) DEFAULT 0.00,
  PRIMARY KEY (pedido_id) NOT ENFORCED,
  FOREIGN KEY (cliente_id) REFERENCES `cloudmart_db.clientes`(cliente_id) NOT ENFORCED
)
OPTIONS (
  description = "Cabecera de pedidos realizados por los clientes"
);

-- 5. Tabla Detalle Pedidos (Líneas de Compra)
CREATE OR REPLACE TABLE `cloudmart_db.detalle_pedidos` (
  detalle_id INT64 NOT NULL,
  pedido_id INT64 NOT NULL,
  producto_id INT64 NOT NULL,
  cantidad INT64 NOT NULL,
  precio_unitario NUMERIC(10, 2) NOT NULL,
  subtotal NUMERIC(12, 2) NOT NULL,
  PRIMARY KEY (detalle_id) NOT ENFORCED,
  FOREIGN KEY (pedido_id) REFERENCES `cloudmart_db.pedidos`(pedido_id) NOT ENFORCED,
  FOREIGN KEY (producto_id) REFERENCES `cloudmart_db.productos`(producto_id) NOT ENFORCED
)
OPTIONS (
  description = "Detalle de artículos por pedido"
);
