---------------------------------------------------------------------------------------------------------------
-- Apache Sqoop
---------------------------------------------------------------------------------------------------------------
use proyecto_matias_alvarez_sqoop_to_hive;

-- Dim_Cliente
CREATE TABLE Dim_Cliente (
    clientesk INT,
    idcliente INT,
    nombre_y_apellido STRING,
    edad INT,
    grupo_etario STRING,
    mayor_edad BOOLEAN,
    domicilio STRING,
    provincia STRING,
    localidad STRING,
    latitud STRING,
    longitud STRING,
    alta STRING,
    baja STRING,
    version_actual BOOLEAN
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ';' 
STORED AS TEXTFILE;

-- Dim_Empleado
CREATE TABLE Dim_Empleado (
    empleadosk INT,
    idempleado INT,
    nombre_y_apellido STRING,
    apellido STRING,
    nombre STRING,
    sucursal_completa STRING,
    sucursal STRING,
    numero_sucursal TINYINT,
    sector STRING,
    cargo STRING,
    salario DOUBLE,
    sigue_trabajando BOOLEAN,
    alta STRING,
    baja STRING,
    version_actual BOOLEAN
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ',' 
STORED AS TEXTFILE;

-- Dim_Fecha
CREATE TABLE Dim_Fecha (
    idfecha INT,
    fecha STRING,
    dia INT,
    mes INT,
    anio INT,
    nombre_dia STRING,
    numero_dia_semana STRING,
    nombre_mes STRING,
    num_semana_anio INT,
    periodo INT,
    trimestre INT,
    feriado BOOLEAN
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ',' 
STORED AS TEXTFILE;

-- Dim_Producto
CREATE TABLE Dim_Producto (
    productosk INT,
    idproducto INT,
    idtipoproducto INT,
    producto STRING,
    tipoproducto STRING,
    precio DOUBLE,
    producto_descartado BOOLEAN,
    alta STRING,
    baja STRING,
    version_actual BOOLEAN
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ',' 
STORED AS TEXTFILE;

-- Dim_Proveedor
CREATE TABLE Dim_Proveedor (
    proveedorsk INT,
    idproveedor INT,
    sociedad_completa STRING,
    nombre STRING,
    tipo_sociedad STRING,
    direccion STRING,
    ciudad STRING,
    provincia STRING,
    pais STRING,
    departamento STRING,
    alta STRING,
    baja STRING,
    version_actual BOOLEAN
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ',' 
STORED AS TEXTFILE;

-- Dim_Sucursal
CREATE TABLE Dim_Sucursal (
    sucursalsk INT,
    idsucursal INT,
    sucursal STRING,
    numero_sucursal TINYINT,
    sucursal_completa STRING,
    direccion STRING,
    localidad STRING,
    provincia STRING,
    latitud STRING,
    longitud STRING,
    alta STRING,
    baja STRING,
    version_actual BOOLEAN
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ';' 
STORED AS TEXTFILE;

-- Fact_Compras
CREATE TABLE Fact_Compras (
    comprask INT,
    idcompra INT,
    productosk INT,
    proveedorsk INT,
    idfecha INT,
    cantidad INT,
    precio DOUBLE,
    compra_total DOUBLE,
    outlier BOOLEAN
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ',' 
STORED AS TEXTFILE;

-- Fact_Gastos
CREATE TABLE Fact_Gastos (
    gastosk INT,
    idgasto INT,
    sucursalsk INT,
    idfecha INT,
    idtipogasto INT,
    tipogasto STRING,
    monto DOUBLE,
    outlier BOOLEAN
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ',' 
STORED AS TEXTFILE;

-- Fact_Ventas
CREATE TABLE Fact_Ventas (
    ventask INT,
    idventa INT,
    clientesk INT,
    sucursalsk INT,
    empleadosk INT,
    productosk INT,
    idfecha_venta INT,
    idfecha_entrega INT,
    dias_entregado INT,
    precio DOUBLE,
    cantidad INT,
    compra_total DOUBLE,
    outlier BOOLEAN,
    idcanal INT,
    tipo_canal STRING
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ',' 
STORED AS TEXTFILE;

---------------------------------------------------------------------------------------------------------------
-- BASH [BCP]
---------------------------------------------------------------------------------------------------------------
use proyecto_matias_alvarez_bcp_to_hive;

-- Dim_Cliente
CREATE TABLE Dim_Cliente (
    clientesk INT,
    idcliente INT,
    nombre_y_apellido STRING,
    edad INT,
    grupo_etario STRING,
    mayor_edad BOOLEAN,
    domicilio STRING,
    provincia STRING,
    localidad STRING,
    latitud STRING,
    longitud STRING,
    alta STRING,
    baja STRING,
    version_actual BOOLEAN
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ';' 
STORED AS TEXTFILE;

-- Dim_Empleado
CREATE TABLE Dim_Empleado (
    empleadosk INT,
    idempleado INT,
    nombre_y_apellido STRING,
    apellido STRING,
    nombre STRING,
    sucursal_completa STRING,
    sucursal STRING,
    numero_sucursal TINYINT,
    sector STRING,
    cargo STRING,
    salario DOUBLE,
    sigue_trabajando BOOLEAN,
    alta STRING,
    baja STRING,
    version_actual BOOLEAN
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ',' 
STORED AS TEXTFILE;

-- Dim_Fecha
CREATE TABLE Dim_Fecha (
    idfecha INT,
    fecha STRING,
    dia INT,
    mes INT,
    anio INT,
    nombre_dia STRING,
    numero_dia_semana STRING,
    nombre_mes STRING,
    num_semana_anio INT,
    periodo INT,
    trimestre INT,
    feriado BOOLEAN
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ',' 
STORED AS TEXTFILE;

-- Dim_Producto
CREATE TABLE Dim_Producto (
    productosk INT,
    idproducto INT,
    idtipoproducto INT,
    producto STRING,
    tipoproducto STRING,
    precio DOUBLE,
    producto_descartado BOOLEAN,
    alta STRING,
    baja STRING,
    version_actual BOOLEAN
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ',' 
STORED AS TEXTFILE;

-- Dim_Proveedor
CREATE TABLE Dim_Proveedor (
    proveedorsk INT,
    idproveedor INT,
    sociedad_completa STRING,
    nombre STRING,
    tipo_sociedad STRING,
    direccion STRING,
    ciudad STRING,
    provincia STRING,
    pais STRING,
    departamento STRING,
    alta STRING,
    baja STRING,
    version_actual BOOLEAN
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ',' 
STORED AS TEXTFILE;

-- Dim_Sucursal
CREATE TABLE Dim_Sucursal (
    sucursalsk INT,
    idsucursal INT,
    sucursal STRING,
    numero_sucursal TINYINT,
    sucursal_completa STRING,
    direccion STRING,
    localidad STRING,
    provincia STRING,
    latitud STRING,
    longitud STRING,
    alta STRING,
    baja STRING,
    version_actual BOOLEAN
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ';' 
STORED AS TEXTFILE;

-- Fact_Compras
CREATE TABLE Fact_Compras (
    comprask INT,
    idcompra INT,
    productosk INT,
    proveedorsk INT,
    idfecha INT,
    cantidad INT,
    precio DOUBLE,
    compra_total DOUBLE,
    outlier BOOLEAN
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ',' 
STORED AS TEXTFILE;

-- Fact_Gastos
CREATE TABLE Fact_Gastos (
    gastosk INT,
    idgasto INT,
    sucursalsk INT,
    idfecha INT,
    idtipogasto INT,
    tipogasto STRING,
    monto DOUBLE,
    outlier BOOLEAN
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ',' 
STORED AS TEXTFILE;

-- Fact_Ventas
CREATE TABLE Fact_Ventas (
    ventask INT,
    idventa INT,
    clientesk INT,
    sucursalsk INT,
    empleadosk INT,
    productosk INT,
    idfecha_venta INT,
    idfecha_entrega INT,
    dias_entregado INT,
    precio DOUBLE,
    cantidad INT,
    compra_total DOUBLE,
    outlier BOOLEAN,
    idcanal INT,
    tipo_canal STRING
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ',' 
STORED AS TEXTFILE;
---------------------------------------------------------------------------------------------------------------

---------------------------------------------------------------------------------------------------------------
-- PYTHON
---------------------------------------------------------------------------------------------------------------
use proyecto_matias_alvarez_py_to_hive;

-- Dim_Cliente
CREATE TABLE Dim_Cliente (
    clientesk INT,
    idcliente INT,
    nombre_y_apellido STRING,
    edad INT,
    grupo_etario STRING,
    mayor_edad BOOLEAN,
    domicilio STRING,
    provincia STRING,
    localidad STRING,
    latitud STRING,
    longitud STRING,
    alta STRING,
    baja STRING,
    version_actual BOOLEAN
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ';' 
STORED AS TEXTFILE;

-- Dim_Empleado
CREATE TABLE Dim_Empleado (
    empleadosk INT,
    idempleado INT,
    nombre_y_apellido STRING,
    apellido STRING,
    nombre STRING,
    sucursal_completa STRING,
    sucursal STRING,
    numero_sucursal TINYINT,
    sector STRING,
    cargo STRING,
    salario DOUBLE,
    sigue_trabajando BOOLEAN,
    alta STRING,
    baja STRING,
    version_actual BOOLEAN
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ',' 
STORED AS TEXTFILE;

-- Dim_Fecha
CREATE TABLE Dim_Fecha (
    idfecha INT,
    fecha STRING,
    dia INT,
    mes INT,
    anio INT,
    nombre_dia STRING,
    numero_dia_semana STRING,
    nombre_mes STRING,
    num_semana_anio INT,
    periodo INT,
    trimestre INT,
    feriado BOOLEAN
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ',' 
STORED AS TEXTFILE;

-- Dim_Producto
CREATE TABLE Dim_Producto (
    productosk INT,
    idproducto INT,
    idtipoproducto INT,
    producto STRING,
    tipoproducto STRING,
    precio DOUBLE,
    producto_descartado BOOLEAN,
    alta STRING,
    baja STRING,
    version_actual BOOLEAN
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ',' 
STORED AS TEXTFILE;

-- Dim_Proveedor
CREATE TABLE Dim_Proveedor (
    proveedorsk INT,
    idproveedor INT,
    sociedad_completa STRING,
    nombre STRING,
    tipo_sociedad STRING,
    direccion STRING,
    ciudad STRING,
    provincia STRING,
    pais STRING,
    departamento STRING,
    alta STRING,
    baja STRING,
    version_actual BOOLEAN
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ',' 
STORED AS TEXTFILE;

-- Dim_Sucursal
CREATE TABLE Dim_Sucursal (
    sucursalsk INT,
    idsucursal INT,
    sucursal STRING,
    numero_sucursal TINYINT,
    sucursal_completa STRING,
    direccion STRING,
    localidad STRING,
    provincia STRING,
    latitud STRING,
    longitud STRING,
    alta STRING,
    baja STRING,
    version_actual BOOLEAN
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ';' 
STORED AS TEXTFILE;

-- Fact_Compras
CREATE TABLE Fact_Compras (
    comprask INT,
    idcompra INT,
    productosk INT,
    proveedorsk INT,
    idfecha INT,
    cantidad INT,
    precio DOUBLE,
    compra_total DOUBLE,
    outlier BOOLEAN
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ',' 
STORED AS TEXTFILE;

-- Fact_Gastos
CREATE TABLE Fact_Gastos (
    gastosk INT,
    idgasto INT,
    sucursalsk INT,
    idfecha INT,
    idtipogasto INT,
    tipogasto STRING,
    monto DOUBLE,
    outlier BOOLEAN
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ',' 
STORED AS TEXTFILE;

-- Fact_Ventas
CREATE TABLE Fact_Ventas (
    ventask INT,
    idventa INT,
    clientesk INT,
    sucursalsk INT,
    empleadosk INT,
    productosk INT,
    idfecha_venta INT,
    idfecha_entrega INT,
    dias_entregado INT,
    precio DOUBLE,
    cantidad INT,
    compra_total DOUBLE,
    outlier BOOLEAN,
    idcanal INT,
    tipo_canal STRING
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ',' 
STORED AS TEXTFILE;

---------------------------------------------------------------------------------------------------------------
-- Apache NIFI
---------------------------------------------------------------------------------------------------------------
use proyecto_matias_alvarez_nifi_to_hive;
-- Dim_Cliente
CREATE TABLE Dim_Cliente (
    clientesk INT,
    idcliente INT,
    nombre_y_apellido STRING,
    edad INT,
    grupo_etario STRING,
    mayor_edad BOOLEAN,
    domicilio STRING,
    provincia STRING,
    localidad STRING,
    latitud STRING,
    longitud STRING,
    alta STRING,
    baja STRING,
    version_actual BOOLEAN
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ';' 
STORED AS TEXTFILE;

-- Dim_Empleado
CREATE TABLE Dim_Empleado (
    empleadosk INT,
    idempleado INT,
    nombre_y_apellido STRING,
    apellido STRING,
    nombre STRING,
    sucursal_completa STRING,
    sucursal STRING,
    numero_sucursal TINYINT,
    sector STRING,
    cargo STRING,
    salario DOUBLE,
    sigue_trabajando BOOLEAN,
    alta STRING,
    baja STRING,
    version_actual BOOLEAN
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ',' 
STORED AS TEXTFILE;

-- Dim_Fecha
CREATE TABLE Dim_Fecha (
    idfecha INT,
    fecha STRING,
    dia INT,
    mes INT,
    anio INT,
    nombre_dia STRING,
    numero_dia_semana STRING,
    nombre_mes STRING,
    num_semana_anio INT,
    periodo INT,
    trimestre INT,
    feriado BOOLEAN
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ',' 
STORED AS TEXTFILE;

-- Dim_Producto
CREATE TABLE Dim_Producto (
    productosk INT,
    idproducto INT,
    idtipoproducto INT,
    producto STRING,
    tipoproducto STRING,
    precio DOUBLE,
    producto_descartado BOOLEAN,
    alta STRING,
    baja STRING,
    version_actual BOOLEAN
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ',' 
STORED AS TEXTFILE;

-- Dim_Proveedor
CREATE TABLE Dim_Proveedor (
    proveedorsk INT,
    idproveedor INT,
    sociedad_completa STRING,
    nombre STRING,
    tipo_sociedad STRING,
    direccion STRING,
    ciudad STRING,
    provincia STRING,
    pais STRING,
    departamento STRING,
    alta STRING,
    baja STRING,
    version_actual BOOLEAN
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ',' 
STORED AS TEXTFILE;

-- Dim_Sucursal
CREATE TABLE Dim_Sucursal (
    sucursalsk INT,
    idsucursal INT,
    sucursal STRING,
    numero_sucursal TINYINT,
    sucursal_completa STRING,
    direccion STRING,
    localidad STRING,
    provincia STRING,
    latitud STRING,
    longitud STRING,
    alta STRING,
    baja STRING,
    version_actual BOOLEAN
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ';' 
STORED AS TEXTFILE;

-- Fact_Compras
CREATE TABLE Fact_Compras (
    comprask INT,
    idcompra INT,
    productosk INT,
    proveedorsk INT,
    idfecha INT,
    cantidad INT,
    precio DOUBLE,
    compra_total DOUBLE,
    outlier BOOLEAN
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ',' 
STORED AS PARQUET;

-- Fact_Gastos
CREATE TABLE Fact_Gastos (
    gastosk INT,
    idgasto INT,
    sucursalsk INT,
    idfecha INT,
    idtipogasto INT,
    tipogasto STRING,
    monto DOUBLE,
    outlier BOOLEAN
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ',' 
STORED AS PARQUET;

-- Fact_Ventas
CREATE TABLE Fact_Ventas (
    ventask INT,
    idventa INT,
    clientesk INT,
    sucursalsk INT,
    empleadosk INT,
    productosk INT,
    idfecha_venta INT,
    idfecha_entrega INT,
    dias_entregado INT,
    precio DOUBLE,
    cantidad INT,
    compra_total DOUBLE,
    outlier BOOLEAN,
    idcanal INT,
    tipo_canal STRING
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ',' 
STORED AS PARQUET;

