-- Vista 1: un lote por fila, con todo el contexto
CREATE OR REPLACE VIEW shoppy.vw_suministros_detalle AS
SELECT
  ROW_NUMBER() OVER (ORDER BY s.fecha, s.id_proveedor, s.id_pieza) AS id_suministro,
  s.fecha,
  DATE_TRUNC(s.fecha, MONTH) AS mes,
  s.id_proveedor,
  pr.nombre AS proveedor,
  pr.ciudad,
  pr.provincia,
  s.id_pieza,
  p.nombre AS pieza,
  p.color,
  c.nombre AS categoria,
  s.cantidad,
  p.precio,
  s.cantidad * p.precio AS importe
FROM shoppy.suministros AS s
JOIN shoppy.proveedores AS pr ON pr.id_proveedor = s.id_proveedor
JOIN shoppy.piezas AS p ON p.id_pieza = s.id_pieza
JOIN shoppy.categorias AS c ON c.id_categoria = p.id_categoria;

-- Vista 2: un proveedor en un mes
CREATE OR REPLACE VIEW shoppy.vw_resumen_mensual_proveedor AS
SELECT
  mes,
  id_proveedor,
  proveedor,
  COUNT(*) AS lotes,
  SUM(cantidad) AS unidades,
  SUM(importe) AS importe
FROM shoppy.vw_suministros_detalle
GROUP BY mes, id_proveedor, proveedor;

-- Vista 3: piezas que solo nos sirve un proveedor
CREATE OR REPLACE VIEW shoppy.vw_riesgo_proveedor_unico AS
SELECT
  id_pieza,
  pieza,
  categoria,
  ANY_VALUE(proveedor) AS unico_proveedor,
  SUM(cantidad) AS unidades_totales,
  MAX(fecha) AS ultimo_suministro
FROM shoppy.vw_suministros_detalle
GROUP BY id_pieza, pieza, categoria
HAVING COUNT(DISTINCT id_proveedor) = 1;