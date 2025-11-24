use proyecto_matias_alvarez;

-------------------------------------------------------------------------------------------------------------------------
-- Usuario para Apache NiFi (heredado del proyecto : nifi-sql_server-superset-STACK-Matias_Alvarez)
-------------------------------------------------------------------------------------------------------------------------
-- Se crea inicio de sesión para la instancia de SQL Server
CREATE LOGIN nifi WITH PASSWORD = 'NiF1_p4ssw0rd.';

-- Se crea el usuario nifi
CREATE USER nifi FOR LOGIN nifi;

-- Se agrega el privilegio INSERT para el usuario
GRANT INSERT ON dbo.tmp_tipo_producto TO nifi;
GRANT INSERT ON dbo.tmp_producto TO nifi;
GRANT INSERT ON dbo.tmp_canal_venta TO nifi;
GRANT INSERT ON dbo.tmp_tipo_gasto TO nifi;
GRANT INSERT ON dbo.tmp_proveedor TO nifi;
GRANT INSERT ON dbo.tmp_sucursal TO nifi;
GRANT INSERT ON dbo.tmp_cliente TO nifi;
GRANT INSERT ON dbo.tmp_empleado TO nifi;
GRANT INSERT ON dbo.tmp_gasto TO nifi;
GRANT INSERT ON dbo.tmp_compra TO nifi;
GRANT INSERT ON dbo.tmp_venta TO nifi;


-------------------------------------------------------------------------------------------------------------------------
-- Usuario para servicios de migración
-------------------------------------------------------------------------------------------------------------------------
-- Se crea inicio de sesión para la instancia de SQL Server
CREATE LOGIN migrar_modelo WITH PASSWORD = 'migr4r_mod3lo_p4ssw0rd.';

-- Se crea el usuario migrar_modelo
CREATE USER migrar_modelo FOR LOGIN migrar_modelo;

GRANT SELECT ON dbo.Dim_Producto TO migrar_modelo;
GRANT SELECT ON dbo.Dim_Proveedor TO migrar_modelo;
GRANT SELECT ON dbo.Dim_Sucursal TO migrar_modelo;
GRANT SELECT ON dbo.Dim_Cliente TO migrar_modelo;
GRANT SELECT ON dbo.Dim_Empleado TO migrar_modelo;
GRANT SELECT ON dbo.Dim_Fecha TO migrar_modelo;
GRANT SELECT ON dbo.Fact_Gastos TO migrar_modelo;
GRANT SELECT ON dbo.Fact_Compras TO migrar_modelo;
GRANT SELECT ON dbo.Fact_Ventas TO migrar_modelo;

-------------------------------------------------------------------------------------------------------------------------
-- Usuario para servicio de análisis de datos y dashboard
-------------------------------------------------------------------------------------------------------------------------

-- Se crea inicio de sesión para la instancia de SQL Server
CREATE LOGIN dashboard WITH PASSWORD = 'D4shBoard)2024'; 

-- Se crea el usuario dashboard
CREATE USER dashboard FOR LOGIN dashboard;

-- Se agrega los privilegios SELECT y VIEW DEFINITION para el usuario
GRANT SELECT, VIEW DEFINITION ON dbo.Dim_Producto TO dashboard;
GRANT SELECT, VIEW DEFINITION ON dbo.Dim_Cliente TO dashboard;
GRANT SELECT, VIEW DEFINITION ON dbo.Dim_Empleado TO dashboard;
GRANT SELECT, VIEW DEFINITION ON dbo.Dim_Fecha TO dashboard;
GRANT SELECT, VIEW DEFINITION ON dbo.Dim_Proveedor TO dashboard;
GRANT SELECT, VIEW DEFINITION ON dbo.Dim_Sucursal TO dashboard;
GRANT SELECT, VIEW DEFINITION ON dbo.Fact_Compras TO dashboard;
GRANT SELECT, VIEW DEFINITION ON dbo.Fact_Gastos TO dashboard;
GRANT SELECT, VIEW DEFINITION ON dbo.Fact_Ventas TO dashboard;
GRANT SELECT, VIEW DEFINITION ON dbo.tmp_venta TO dashboard;