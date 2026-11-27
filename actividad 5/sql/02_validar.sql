SELECT * FROM stg_transacciones ORDER BY id_transaccion;
SELECT COUNT(*) AS registros, COUNT(DISTINCT id_transaccion) AS ids_unicos,
 COUNT(*) FILTER (WHERE monto_total IS NULL OR estado IS NULL) AS nulos_criticos,
 SUM(monto_total) AS monto_total, MAX(fecha_actualizacion) AS watermark
FROM stg_transacciones;
SELECT id_transaccion, COUNT(*) FROM stg_transacciones GROUP BY id_transaccion HAVING COUNT(*) > 1;
-- Esperado primera carga: 6 registros, 6 IDs, 0 nulos críticos, suma 458.25.
