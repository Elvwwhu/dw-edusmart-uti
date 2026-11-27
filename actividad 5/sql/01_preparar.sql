-- Ejecutar conectado a una base de prueba llamada ciencia_datos.
CREATE TABLE IF NOT EXISTS transacciones_origen (
 id_transaccion INT NOT NULL, id_cliente VARCHAR(50) NOT NULL,
 monto_total NUMERIC(12,2), fecha_transaccion DATE NOT NULL,
 estado VARCHAR(30), fecha_actualizacion TIMESTAMP NOT NULL);
CREATE TABLE IF NOT EXISTS stg_transacciones (
 id_transaccion INT, id_cliente VARCHAR(50), monto_total NUMERIC(12,2),
 fecha_transaccion DATE, estado VARCHAR(30),
 fecha_actualizacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
CREATE INDEX IF NOT EXISTS idx_stg_fch_act ON stg_transacciones(fecha_actualizacion);
-- Solo datos de laboratorio: reinicia ambas tablas.
TRUNCATE transacciones_origen, stg_transacciones;
INSERT INTO transacciones_origen VALUES
(101,'C001',100.00,'2026-11-20','Pendiente','2026-11-20 08:00:00'),
(101,'C001',125.50,'2026-11-20','Pagado','2026-11-21 09:00:00'),
(102,'C002',NULL,'2026-11-20','N/A','2026-11-21 10:00:00'),
(103,'C003',42.75,'2026-11-21','','2026-11-21 11:00:00'),
(104,'C004',80.00,'2026-11-21','Pagado','2026-11-21 12:00:00'),
(105,'C005',NULL,'2026-11-22',NULL,'2026-11-22 08:00:00'),
(104,'C004',90.00,'2026-11-21','Anulado','2026-11-22 09:00:00'),
(106,'C006',200.00,'2026-11-22','Pagado','2026-11-22 10:00:00');
