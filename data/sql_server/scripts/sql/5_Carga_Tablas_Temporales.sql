/*########################################################################
 ###################### Carga Tablas Temporales #########################
 ########################################################################
Dado que el fin de este proyecto es hacer migración de datos simplemente 
 se van a cargar las tablas temporales con sus respectivos CSV transformados 
 en su versión final en otros proyectos (Recuerde leerlos para entender todo el procedimiento).
Luego se cargará al modelo dimensional manteniendo así la integridad referencial 
 del proyecto.
*/

use proyecto_matias_alvarez;
GO

--##
-- Tablas temporales
--##

-- tmp_tipo_producto
BULK INSERT tmp_tipo_producto FROM '/home/data/tmp_tipo_producto.csv' WITH (FIELDTERMINATOR = ',', ROWTERMINATOR = '\n', FIRSTROW = 1);

-- tmp_producto
BULK INSERT tmp_producto FROM '/home/data/tmp_producto.csv' WITH (FIELDTERMINATOR = ',', ROWTERMINATOR = '\n', FIRSTROW = 1);

-- tmp_tipo_gasto
BULK INSERT tmp_tipo_gasto FROM '/home/data/tmp_tipo_gasto.csv' WITH (FIELDTERMINATOR = ',', ROWTERMINATOR = '\n', FIRSTROW = 1);

-- tmp_canal_venta
BULK INSERT tmp_canal_venta FROM '/home/data/tmp_canal_venta.csv' WITH (FIELDTERMINATOR = ',', ROWTERMINATOR = '\n', FIRSTROW = 1);

-- tmp_sucursal
BULK INSERT tmp_sucursal FROM '/home/data/tmp_sucursal.csv' WITH (FIELDTERMINATOR = ';', ROWTERMINATOR = '\n', FIRSTROW = 1);

-- tmp_proveedor
BULK INSERT tmp_proveedor FROM '/home/data/tmp_proveedor.csv' WITH (FIELDTERMINATOR = ',', ROWTERMINATOR = '\n', FIRSTROW = 1);

-- tmp_cliente
BULK INSERT tmp_cliente FROM '/home/data/tmp_cliente.csv' WITH (FIELDTERMINATOR = ';', ROWTERMINATOR = '\n', FIRSTROW = 1);

-- tmp_empleado
BULK INSERT tmp_empleado FROM '/home/data/tmp_empleado.csv' WITH (FIELDTERMINATOR = ',', ROWTERMINATOR = '\n', FIRSTROW = 1);

-- tmp_gasto
BULK INSERT tmp_gasto FROM '/home/data/tmp_gasto.csv' WITH (FIELDTERMINATOR = ',', ROWTERMINATOR = '\n', FIRSTROW = 1);

-- tmp_compra
BULK INSERT tmp_compra FROM '/home/data/tmp_compra.csv' WITH (FIELDTERMINATOR = ',', ROWTERMINATOR = '\n', FIRSTROW = 1);

-- tmp_venta
BULK INSERT tmp_venta FROM '/home/data/tmp_venta.csv' WITH (FIELDTERMINATOR = ',', ROWTERMINATOR = '\n', FIRSTROW = 1);

