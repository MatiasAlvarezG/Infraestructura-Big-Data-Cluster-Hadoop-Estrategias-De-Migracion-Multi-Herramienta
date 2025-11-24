#!/bin/bash
# migrate_bcp_to_hive.sh

SCRIPT_DIR=$(dirname "$(realpath "$0")")

# Se obtiene la carpeta a almacenar los archivos
DIR_HOST_DATA=$(dirname "${SCRIPT_DIR}")/data

descargar_tablas(){
  TABLAS=("Dim_Fecha" "Dim_Producto" "Dim_Cliente" "Dim_Proveedor" "Dim_Sucursal" "Dim_Empleado" "Fact_Gastos" "Fact_Compras" "Fact_Ventas")
  IP=sql_server
  USER=migrar_modelo
  PASS=migr4r_mod3lo_p4ssw0rd.


  DIR_CONT="/home/OUT_DATA"

  for tabla in "${TABLAS[@]}"; do
    echo "==========================================================================="
    echo "= ${tabla^^}                                                              "
    echo "==========================================================================="
    if [ "${tabla}" == "Dim_Sucursal" ] || [ "${tabla}" == "Dim_Cliente" ]; then
      SEP="-t \";\""
    else
      SEP="-t ,"
    fi
   
    echo "Descargando la tabla ${tabla} en el DIR: ${DIR_CONT}"
    docker exec -ti -u root $NAME_SERV_MSSQL bash -c "/opt/mssql-tools18/bin/bcp \"SELECT * FROM $DB_MSSQL.dbo.${tabla}\" queryout \"$DIR_CONT/${tabla}.csv\" -c ${SEP} -S ${IP} -C -U ${USER} -P  ${PASS} -u"
  done

  echo

  echo "==========================================================================="
  echo "= Copiando los archivos a "${DIR_HOST_DATA}""
  echo "==========================================================================="

  docker cp "${NAME_SERV_MSSQL}":"${DIR_CONT}"/. "${DIR_HOST_DATA}"

}

cargar_tablas_a_hive(){
  echo "==========================================================================="
  echo "= Iniciando proceso de carga a Apache Hive"
  echo "==========================================================================="

  # Se copian los archivos csv
  docker cp "${DIR_HOST_DATA}"/. "${NAME_SERV_HIVE}":/home/hadoop/data

  echo "==========================================================================="
  echo "= Cargando Tablas"
  echo "==========================================================================="
 
  # Se carga la tabla 
  docker exec -ti "${NAME_SERV_HIVE}" bash -c "/usr/local/hive/bin/beeline -u jdbc:hive2://localhost:10000 -n hadoop -p hadoop -f /home/hadoop/scripts/hql/migrar_tablas_bcp_to_hive.hql"

}

main(){
  # Se descargan las tablas del modelo en formato csv y se almacenan en la carpeta others/bash/data
  descargar_tablas

  # Se cargan a Hive
  cargar_tablas_a_hive
}


# Constantes
DIR_PROYECTO=$(dirname "$(realpath "$0")")/../../../..
# DIR_CONF="${DIR_PROYECTO}" 
FILE_CONF="${DIR_PROYECTO}"/conf.dat

NAME_SERV_MSSQL=$(grep '^NAME_SERV_MSSQL=' "${FILE_CONF}" | cut -d'=' -f2)
NAME_SERV_HIVE=$(grep '^NAME_SERV_HIVE=' "${FILE_CONF}" | cut -d'=' -f2)
DB_MSSQL=$(grep '^DB_MSSQL=' "${FILE_CONF}" | cut -d'=' -f2)

main
