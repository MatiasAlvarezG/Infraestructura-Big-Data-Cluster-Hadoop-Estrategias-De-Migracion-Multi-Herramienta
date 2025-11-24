use proyecto_matias_alvarez_bcp_to_hive;

-- Dim Fecha
LOAD DATA LOCAL INPATH '/home/hadoop/data/Dim_Fecha.csv' INTO TABLE dim_fecha;

-- Dim Producto
LOAD DATA LOCAL INPATH '/home/hadoop/data/Dim_Producto.csv' INTO TABLE dim_producto;

-- Dim Cliente
LOAD DATA LOCAL INPATH '/home/hadoop/data/Dim_Cliente.csv' INTO TABLE dim_cliente;

-- Dim Proveedor
LOAD DATA LOCAL INPATH '/home/hadoop/data/Dim_Proveedor.csv' INTO TABLE dim_proveedor;

-- Dim Sucursal
LOAD DATA LOCAL INPATH '/home/hadoop/data/Dim_Sucursal.csv' INTO TABLE dim_sucursal;

-- Dim Empleado
LOAD DATA LOCAL INPATH '/home/hadoop/data/Dim_Empleado.csv' INTO TABLE dim_empleado;

-- Fact Gastos
LOAD DATA LOCAL INPATH '/home/hadoop/data/Fact_Gastos.csv' INTO TABLE fact_gastos;

-- Fact Compras
LOAD DATA LOCAL INPATH '/home/hadoop/data/Fact_Compras.csv' INTO TABLE fact_compras;

-- Fact Ventas
LOAD DATA LOCAL INPATH '/home/hadoop/data/Fact_Ventas.csv' INTO TABLE fact_ventas;






