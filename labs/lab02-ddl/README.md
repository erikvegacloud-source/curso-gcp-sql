# Lab 02: DDL (Data Definition Language) y Diseño de Esquemas

## Objetivos Cumplidos:
- Creación del dataset analítico `cloudmart_db` en BigQuery.
- Modelado relacional e-commerce compuesto por 4 entidades:
  - `clientes`
  - `productos`
  - `pedidos`
  - `detalle_pedidos`
- Implementación de tipos de datos estrictos: `INT64`, `NUMERIC(10,2)` para finanzas, `TIMESTAMP`, `STRING` y `BOOL`.
- Uso de restricciones modernas: `NOT NULL`, `DEFAULT` y claves primarias/foráneas analíticas (`NOT ENFORCED`).
- Evolución de esquema mediante sentencias `ALTER TABLE`.
- Auditoría del diccionario de datos usando vistas `INFORMATION_SCHEMA.COLUMNS`.

## Diagrama Lógico:
```text
clientes (1) ───< (N) pedidos (1) ───< (N) detalle_pedidos (N) >─── (1) productos