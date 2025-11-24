#!/bin/bash
# migrate_db.sh

escribir_mensaje(){
  # ARGs $APLICAR_DOBLE_LINEA $MSG
  LINE="====================================="
  if [[ $1 -ne 0 ]]; then
    LINE="$LINE====================================="    
  fi
  printf "$LINE\n$2\n$LINE\n"
}

# Variables de entornos necesarias
export HADOOP_MAPRED_HOME=/usr/local/hadoop
export HADOOP_COMMON_HOME=/usr/local/hadoop
export HIVE_HOME=/usr/local/hive

# Constantes

### MSSQL
USER_MSSQL=migrar_modelo
PASS_MSSQL=migr4r_mod3lo_p4ssw0rd.
HOSTNAME_MSSQL=sql_server
PORT_MSSQL=1433
DB_MSSQL=proyecto_matias_alvarez
ENCRYPT=true
TRUST_SERVER_CERTIFICATE=true
URI="jdbc:sqlserver://$HOSTNAME_MSSQL:$PORT_MSSQL;databaseName=$DB_MSSQL;encrypt=$ENCRYPT;trustServerCertificate=$TRUST_SERVER_CERTIFICATE"

### HIVE
DB_HIVE=proyecto_matias_alvarez_sqoop_to_hive
DIR_DB=/user/hive/warehouse/proyecto_matias_alvarez_sqoop_to_hive.db

### Tablas a procesar
TABLAS=("Dim_Fecha" "Dim_Producto" "Dim_Cliente" "Dim_Proveedor" "Dim_Sucursal" "Dim_Empleado" "Fact_Gastos" "Fact_Compras" "Fact_Ventas")

escribir_mensaje "1" "[Iniciando Migración con Apache Sqoop]"
echo "[INFO] Esto puede llevar unos minutos..." 
sleep 1
for tabla in "${TABLAS[@]}"; do
  escribir_mensaje "1" "= ${tabla^^}"

  if [ "$tabla" == "Dim_Sucursal" ] || [ "$tabla" == "Dim_Cliente" ]; then
    SEP=';'
  else
    SEP=','
  fi

  /usr/local/sqoop/bin/sqoop import \
    --connect $URI \
    --username $USER_MSSQL \
    --password $PASS_MSSQL \
    --table $tabla \
    --hive-import \
    --hive-database $DB_HIVE \
    --fields-terminated-by $SEP \
    --warehouse-dir $DIR_DB \
    --bindir /usr/local/sqoop/lib \
    --delete-target-dir \
    --outdir /home/hadoop/libjars

  if [[ $? -eq 0 ]]; then
    escribir_mensaje "1" "INFO ::: Se migró correctamente la tabla $tabla!"
  else
    escribir_mensaje "1" "ERROR ::: Algo FALLÓ y no se migró correctamente la tabla $tabla!"
  fi 
  echo
done

