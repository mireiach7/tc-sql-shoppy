-- Clave primaria duplicada en categorias
SELECT id_categoria, COUNT(*) AS veces
FROM categorias
GROUP BY id_categoria
HAVING COUNT(*) > 1;

-- Clave primaria duplicada en proveedores
SELECT id_proveedor, COUNT(*) AS veces
FROM proveedores
GROUP BY id_proveedor
HAVING COUNT(*) > 1;

-- Clave primaria duplicada en piezas
SELECT id_pieza, COUNT(*) AS veces
FROM piezas
GROUP BY id_pieza
HAVING COUNT(*) > 1;

-- Clave primaria duplicada en suministros
SELECT id_proveedor, id_pieza, fecha, COUNT(*) AS veces
FROM suministros
GROUP BY id_proveedor, id_pieza, fecha
HAVING COUNT(*) > 1;

-- Campos vacios en proveedores
SELECT *
FROM proveedores
WHERE nombre IS NULL
   OR direccion IS NULL
   OR ciudad IS NULL
   OR provincia IS NULL;

-- Campos vacios en piezas
SELECT *
FROM piezas
WHERE nombre IS NULL
   OR precio IS NULL
   OR id_categoria IS NULL;

-- Campos vacios en suministros
SELECT *
FROM suministros
WHERE fecha IS NULL
   OR cantidad IS NULL;

-- Piezas con una categoria que no existe
SELECT p.*
FROM piezas AS p
LEFT JOIN categorias AS c ON c.id_categoria = p.id_categoria
WHERE c.id_categoria IS NULL;

-- Suministros de un proveedor que no existe
SELECT s.*
FROM suministros AS s
LEFT JOIN proveedores AS pr ON pr.id_proveedor = s.id_proveedor
WHERE pr.id_proveedor IS NULL;

-- Suministros de una pieza que no existe
SELECT s.*
FROM suministros AS s
LEFT JOIN piezas AS p ON p.id_pieza = s.id_pieza
WHERE p.id_pieza IS NULL;

-- Cantidades no positivas
SELECT *
FROM suministros
WHERE cantidad <= 0;

-- Precios negativos
SELECT *
FROM piezas
WHERE precio < 0;

-- Fechas futuras
SELECT *
FROM suministros
WHERE fecha > DATE('now');

-- Una misma ciudad con mas de una provincia
SELECT ciudad, COUNT(DISTINCT provincia) AS provincias
FROM proveedores
GROUP BY ciudad
HAVING COUNT(DISTINCT provincia) > 1;