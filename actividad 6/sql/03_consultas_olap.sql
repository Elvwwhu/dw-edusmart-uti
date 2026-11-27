-- A: Slice. Esperado 162000.
SELECT SUM(ventas) AS ventas_quito FROM electro_olap.fact_resumen WHERE ciudad='Quito';
-- B: Dice. Esperado 70000.
SELECT SUM(ventas) AS ventas_smartphones_q1 FROM electro_olap.fact_resumen WHERE categoria='Smartphones' AND trimestre='Q1';
-- C: Drill-down. Solo devuelve datos si se cargan ventas de detalle reales.
SELECT t.anio,t.mes,SUM(f.monto_total) AS ventas FROM electro_olap.fact_ventas f JOIN electro_olap.dim_tiempo t ON f.fecha_venta=t.fecha GROUP BY t.anio,t.mes ORDER BY t.anio,t.mes;
-- D: Pivot. Ciudades en filas; trimestres en columnas.
SELECT ciudad,SUM(ventas) FILTER(WHERE trimestre='Q1') AS q1,SUM(ventas) FILTER(WHERE trimestre='Q2') AS q2,SUM(ventas) AS total FROM electro_olap.fact_resumen GROUP BY ciudad ORDER BY ciudad;
-- Roll-up: eliminar el detalle por ciudad/categoría; 360000 total.
SELECT trimestre,SUM(ventas) AS ventas FROM electro_olap.fact_resumen GROUP BY ROLLUP(trimestre) ORDER BY trimestre NULLS LAST;
-- KPIs de detalle (sin valores numéricos hasta disponer de transacciones).
SELECT p.categoria_producto,SUM(v.margen_bruto) AS margen_bruto,AVG(v.descuento_pct) AS descuento_promedio_pct,SUM(v.ventas_netas) AS ventas_netas,100*SUM(v.descuento_aplicado)/NULLIF(SUM(v.monto_total),0) AS descuento_ponderado_pct FROM electro_olap.v_ventas_detalle v JOIN electro_olap.dim_producto p USING(id_producto) GROUP BY p.categoria_producto;
