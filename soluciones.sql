-- ══════════════════════════════════════════
-- MiniStore — Soluciones con Outer JOINs
-- Autor: Emiliano Rodriguez
-- Fecha: 12/07/2026
-- ══════════════════════════════════════════
-- ── CONSULTA 1: LEFT JOIN ─────────────────
-- Pregunta de negocio: ¿Qué productos del catálogo nunca fueron vendidos?
-- Mostrá todos los productos y sus ventas asociadas.
-- Los productos sin ventas aparecerán con NULL en las columnas de ventas.
-- [Tu consulta aquí]

--¿Qué productos del catálogo nunca fueron vendidos?

SELECT p.producto_id, p.nombre, p.categoria
FROM productos AS p
LEFT JOIN ventas AS v
ON p.producto_id = v.producto_id
WHERE v.producto_id IS NULL;

-- Mostrá todos los productos y sus ventas asociadas
-- Los productos sin ventas aparecerán con NULL en las columnas de ventas

SELECT p.producto_id, p.nombre, p.categoria, v.venta_id, v.fecha_venta, v.cantidad, (v.cantidad*p.precio) AS total_ventas
FROM productos AS p
LEFT JOIN ventas AS v
ON p.producto_id = v.producto_id
ORDER BY p.producto_id;


-- ── CONSULTA 2: RIGHT JOIN ────────────────
-- Pregunta de negocio: ¿Existen ventas registradas con productos
-- que no figuran en nuestro catálogo? (posible error de carga de datos)
-- Los registros huérfanos aparecerán con NULL en las columnas de productos.
-- [Tu consulta aquí]

SELECT v.venta_id, v.fecha_venta, v.producto_id, p.nombre
FROM productos AS p
RIGHT JOIN ventas AS v
ON p.producto_id = v.producto_id
WHERE p.producto_id IS NULL;


-- ── CONSULTA 3: FULL OUTER JOIN ───────────
-- Pregunta de negocio: Vista completa de auditoría que muestre
-- todos los productos y todas las ventas sin perder ninguna fila,
-- identificando tanto productos sin ventas como ventas sin producto.
-- [Tu consulta aquí]

SELECT v.venta_id, v.producto_id, p.nombre, p.categoria, p.precio, v.cantidad, (p.precio*v.cantidad) AS total, v.fecha_venta
FROM ventas AS v
FULL OUTER JOIN productos AS p
ON v.producto_id = p.producto_id
ORDER BY v.venta_id;
