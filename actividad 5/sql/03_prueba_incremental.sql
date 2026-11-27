-- Ejecutar SOLO después de la primera carga exitosa.
INSERT INTO transacciones_origen VALUES
(107,'C007',55.00,'2026-11-23','Pagado','2026-11-23 08:00:00');
-- En Spoon ejecutar con WATERMARK = 2026-11-22 10:00:00.000001.
-- Esperado: 1 fila nueva; staging acumulado 7 filas, suma 513.25.
