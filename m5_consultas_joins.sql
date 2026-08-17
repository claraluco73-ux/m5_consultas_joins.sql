USE Ventas_Tech_DB
GO
/*creación de columnas y tabla territorios*/

ALTER TABLE dbo.clientes
ADD segmento VARCHAR (50);

ALTER TABLE dbo.ventas
ADD canal VARCHAR(20);

UPDATE dbo.ventas
SET canal = 'Online'
WHERE id_venta IN (1, 2, 3, 4, 5);

UPDATE dbo.ventas
SET canal = 'Presencial'
WHERE id_venta IN (6, 7, 8, 9, 10);

CREATE TABLE dbo.territorios (
    id_territorio INT PRIMARY KEY,
    region VARCHAR(50),
    );

ALTER TABLE dbo.ventas
ADD id_territorio INT;

ALTER TABLE dbo.ventas
ADD CONSTRAINT FK_ventas_territorios
FOREIGN KEY (id_territorio)
REFERENCES dbo.territorios(id_territorio);
;

/*CONSULTA 1*/

SELECT
    v.fecha_venta AS fecha,
    c.nombre AS nombre_cliente,
    c.segmento,
    t.region,
    p.nombre_producto,
    cat.nombre_categoria AS categoria,
    v.cantidad,
    v.precio_unitario,
    v.cantidad * v.precio_unitario AS total_venta,
    v.canal
FROM dbo.ventas AS v
INNER JOIN dbo.clientes AS c
    ON v.id_cliente = c.id_cliente
INNER JOIN dbo.productos AS p
    ON v.id_producto = p.id_producto
INNER JOIN dbo.categorias AS cat
    ON p.id_categoria = cat.id_categoria
INNER JOIN dbo.territorios AS t
    ON v.id_territorio = t.id_territorio;

/* CONSULTA 2 */

SELECT c.nombre, c. email, c.fecha_registro
FROM dbo.clientes c
LEFT JOIN dbo.ventas v ON c.id_cliente = v.id_cliente
WHERE v.id_cliente IS NULL;

/*Consulta 3 */

SELECT p.nombre_producto, p.id_categoria, p.precio
FROM dbo.productos p
LEFT JOIN dbo.ventas v ON p.id_producto = v.id_producto
WHERE v.id_producto IS NULL; 

/*Consulta 4 */

SELECT canal, SUM(total_venta) AS total_por_canal
FROM ( SELECT cantidad * precio_unitario AS total_venta, 'Online' AS canal
    FROM dbo.ventas
    WHERE canal = 'Online'

    UNION ALL

    SELECT cantidad * precio_unitario AS total_venta, 'Presencial' AS canal
    FROM dbo.ventas
    WHERE canal = 'Presencial'
) AS resultado
GROUP BY canal;
