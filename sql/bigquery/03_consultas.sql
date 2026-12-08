-- 1. Los cinco proveedores con mas importe suministrado en 2025
SELECT
  proveedor,
  SUM(importe) AS importe
FROM shoppy.vw_resumen_mensual_proveedor
WHERE mes >= DATE '2025-01-01'
  AND mes < DATE '2026-01-01'
GROUP BY id_proveedor, proveedor
ORDER BY importe DESC
LIMIT 5;

-- 2. Unidades suministradas por categoria y año
SELECT
  categoria,
  EXTRACT(YEAR FROM fecha) AS anio,
  SUM(cantidad) AS unidades
FROM shoppy.vw_suministros_detalle
GROUP BY categoria, anio
ORDER BY categoria, anio;

-- 3. Las diez piezas de riesgo con mas unidades
SELECT
  pieza,
  categoria,
  unico_proveedor,
  unidades_totales
FROM shoppy.vw_riesgo_proveedor_unico
ORDER BY unidades_totales DESC
LIMIT 10;

-- 4. Las diez piezas que llevan mas dias sin recibir suministro, a 30 de noviembre de 2026
SELECT
  pieza,
  categoria,
  MAX(fecha) AS ultimo_suministro,
  DATE_DIFF(DATE '2026-11-30', MAX(fecha), DAY) AS dias_sin_suministro
FROM shoppy.vw_suministros_detalle
GROUP BY id_pieza, pieza, categoria
ORDER BY dias_sin_suministro DESC
LIMIT 10;

-- 5. El proveedor principal de cada categoria
WITH importe_por_proveedor AS (
  SELECT
    categoria,
    proveedor,
    SUM(importe) AS importe
  FROM shoppy.vw_suministros_detalle
  GROUP BY categoria, proveedor
)
SELECT
  categoria,
  proveedor,
  importe
FROM importe_por_proveedor
QUALIFY ROW_NUMBER() OVER (PARTITION BY categoria ORDER BY importe DESC) = 1
ORDER BY categoria;