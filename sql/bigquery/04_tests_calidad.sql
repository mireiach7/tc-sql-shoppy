SELECT id_categoria, COUNT(*) AS veces
FROM shoppy.categorias
GROUP BY id_categoria
HAVING COUNT(*) > 1;

SELECT id_proveedor, COUNT(*) AS veces
FROM shoppy.proveedores
GROUP BY id_proveedor
HAVING COUNT(*) > 1;

SELECT id_pieza, COUNT(*) AS veces
FROM shoppy.piezas
GROUP BY id_pieza
HAVING COUNT(*) > 1;

SELECT id_proveedor, id_pieza, fecha, COUNT(*) AS veces
FROM shoppy.suministros
GROUP BY id_proveedor, id_pieza, fecha
HAVING COUNT(*) > 1;

SELECT p.id_pieza, p.id_categoria
FROM shoppy.piezas AS p
LEFT JOIN shoppy.categorias AS c ON c.id_categoria = p.id_categoria
WHERE c.id_categoria IS NULL;

SELECT s.id_proveedor, s.id_pieza, s.fecha
FROM shoppy.suministros AS s
LEFT JOIN shoppy.proveedores AS pr ON pr.id_proveedor = s.id_proveedor
WHERE pr.id_proveedor IS NULL;

SELECT s.id_proveedor, s.id_pieza, s.fecha
FROM shoppy.suministros AS s
LEFT JOIN shoppy.piezas AS p ON p.id_pieza = s.id_pieza
WHERE p.id_pieza IS NULL;

SELECT tabla, filas, esperadas
FROM (
  SELECT 'categorias' AS tabla, COUNT(*) AS filas, 6 AS esperadas FROM shoppy.categorias
  UNION ALL
  SELECT 'proveedores', COUNT(*), 30 FROM shoppy.proveedores
  UNION ALL
  SELECT 'piezas', COUNT(*), 100 FROM shoppy.piezas
  UNION ALL
  SELECT 'suministros', COUNT(*), 3000 FROM shoppy.suministros
)
WHERE filas != esperadas;