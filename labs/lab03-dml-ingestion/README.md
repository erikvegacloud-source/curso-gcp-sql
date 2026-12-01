# Lab 03: Ingesta Masiva y DML (Data Manipulation Language)

## Objetivos Cumplidos:
- Creación de datasets sintéticos de prueba en formato CSV (`clientes.csv`, `productos.csv`).
- Ingesta masiva directa a tablas existentes mediante el comando `bq load`.

bq load \
--source_format=CSV \
--skip_leading_rows=1 \
cloudmart_db.clientes \
datasets/clientes.csv

bq load \
--source_format=CSV \
--skip_leading_rows=1 \
cloudmart_db.productos \
datasets/productos.csv

- Inserción de cabeceras y detalles transaccionales con `INSERT INTO ... VALUES`.
- Modificación y saneamiento de registros con `UPDATE` y `DELETE` mediante subconsultas.
- Implementación de la instrucción avanzada `MERGE` (Upsert) para sincronización de inventarios y catálogos.

## Comandos Clave:
- `bq load --source_format=CSV --skip_leading_rows=1 <DATASET.TABLA> <ARCHIVO.CSV>`
- `MERGE INTO ... USING ... ON ... WHEN MATCHED ... WHEN NOT MATCHED ...`
