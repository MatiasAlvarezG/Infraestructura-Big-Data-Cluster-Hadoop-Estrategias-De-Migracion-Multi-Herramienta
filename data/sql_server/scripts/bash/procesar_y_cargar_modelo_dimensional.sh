#!/bin/bash
# procesar_y_cargar_modelo_dimensional.sql

ejecutar_script(){
  # ARGs $NOMBRE_SCRIPT

  SCRIPT="${DIR_SCRIPT}$1"
  # Se ejecuta el script establecido
  /opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -P 'Sqlserver2024)' -C -i "$SCRIPT"

  if [[ $? -eq 0 ]]; then
    echo "  [OK]"
  else
    echo "  [ERROR] - $SCRIPT"
    exit 1
  fi
}

DIR_SCRIPT="/home/scripts/"

echo "INFO ::: Cargando tablas temporales..."
ejecutar_script "5_Carga_Tablas_Temporales.sql"

echo "INFO ::: Cargando modelo dimensional..."
ejecutar_script "6_Carga_a_Modelo_Dimensional.sql"

exit 0