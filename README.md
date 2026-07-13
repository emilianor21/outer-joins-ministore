¿Por qué usaste LEFT JOIN para la Consulta 1 y no INNER JOIN? ¿Qué se perdería si usaras INNER JOIN?
En la consulta 1 utilicé LEFT JOIN con la condición WHERE IS NULL para obtener los productos que aún no presentan ventas.
Si utilizaría INNER JOIN solo conserva las filas donde el producto_id existe en ambas tablas al mismo tiempo. Es decir, solo te devolvería los productos que sí tuvieron ventas.
Lo que se perdería: se eliminarían por completo del resultado todos los productos del catálogo que nunca se vendieron, 
porque el motor de la base de datos no encontraría ninguna coincidencia para ellos en la tabla ventas.

¿Por qué usaste RIGHT JOIN para la Consulta 2? ¿Qué tabla está a la izquierda y cuál a la derecha en tu consulta?
En la consulta 2 utilicé RIGHT JOIN para obtener todas las filas de la tabla de la derecha (ventas), incluso aquellas que no están registradas en el catálogo de la tabla de la izquierda (productos).
La consulta RIGHT JOIN busca traer todas las ventas (tabla derecha) junto con su producto asociado (tabla izquierda), 
pero si una venta tiene un código que no existe en el catálogo, me devolverá los valores de la tabla izquierda (productos) como NULL.
En esta consulta utilicé la condición WHERE p.producto_id IS NULL para filtrar la tabla completa y mostrar únicamente las ventas que no tienen un producto asociado.

¿Qué representan los valores NULL en cada resultado?
Los valores NULLS representan ausencia de datos o no coincidencias en la tabla relacionada.

Explicá con un ejemplo concreto de los datos qué significa que venta_id sea NULL en la Consulta 1 y que producto_id de productos sea NULL en la Consulta 2.
Consulta 1 - venta_id is NULL: significa que el producto existe en nuestro catálogo, pero nunca se ha vendido. 
El NULL no es un error de ID, sino el resultado del LEFT JOIN al no encontrar ningún registro correspondiente en la tabla ventas.
Ejemplo: Imaginemos que en la tabla productos tenemos el producto ID 50: "Teclado Gamer". Si nadie compró nunca ese teclado, la tabla ventas no tendrá ninguna fila con el producto_id = 50. 
Al hacer el LEFT JOIN, la consulta mostrará el Teclado Gamer, pero las columnas de la venta (como venta_id o cantidad) aparecerán vacías (NULL).

Consulta 2 - producto_id is NULL: significa que se registró una venta de un producto que no existe en el catálogo. 
Es un error de integridad de datos (una venta "huérfana"), donde el código de producto anotado en la venta no figura en la tabla de productos.
Ejemplo: Imaginemos que en la tabla ventas se registra la id_venta=100 especificando que se vendió el producto_id=999. 
Si vamos a revisar la tabla productos y el ID 999 no está cargado, el RIGHT JOIN traerá la fila de la Venta 100, pero la columna p.producto_id y todo el detalle del producto se mostrarán como NULL.

¿Cuándo usarías FULL OUTER JOIN en un caso real de negocio?
Utilizaría FULL OUTER en esceinarios de conciliación, auditorias siempre y cuando necesitemos comparar dos fuentes de datos y detectar inconsistencias en ambas direcciones al mismo tiempo.
