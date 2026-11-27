# Actividad 5 — Ingesta masiva con Pentaho

- `transformaciones/`: archivo KTR para abrir en Spoon.
- `sql/`: preparación, validación y prueba incremental.
- `documentacion/`: diagramas de diseño y resultados previstos.
- `evidencias/`: instrucciones para capturar la ejecución real.

## Ejecución
1. Crear la base `ciencia_datos` en PostgreSQL y ejecutar `sql/01_preparar.sql`.
2. Abrir la transformación en Spoon y editar la conexión PostgreSQL_Lab. Introducir la contraseña local y probar la conexión. No publicar credenciales.
3. Verificar Select Values, Null if, If field value is null, Sort rows, Unique rows y Table Output. Ejecutar con WATERMARK inicial.
4. Ejecutar `sql/02_validar.sql`. Se esperan 6 filas, 6 IDs únicos, 0 nulos críticos y un total de 458,25.
5. Para la prueba incremental ejecutar `sql/03_prueba_incremental.sql` y usar la marca indicada. No repetir la misma carga sin limpiar staging: Table Output no realiza upsert.

El KTR se ha preparado como XML; falta comprobarlo en Spoon. Los diagramas documentan el diseño y los resultados previstos, no una ejecución observada.
