#!/bin/bash
# cargar_script.sh

ejecutar_script(){
  # ARGs $NOMBRE_SCRIPT
  NOMBRE_SCRIPT=$1
  SCRIPT="${DIR_SCRIPT}/${NOMBRE_SCRIPT}"
  # Se ejecuta el script establecido
  /opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -P 'Sqlserver2024)' -C -i "$SCRIPT"

  if [[ $? -eq 0 ]]; then
    echo "  [OK]"
  else
    echo "  [ERROR] - $SCRIPT"
    exit 1
  fi
}

DIR_SCRIPT=/home/scripts

echo "INFO ::: Creando el almacén de datos..."
ejecutar_script "0_DB.sql"

echo "INFO ::: Creando las tablas del área de preparación y modelo dimensional..."
ejecutar_script "1_DDL.sql"

echo "INFO ::: Creando los usuarios necesarios..."
ejecutar_script "2_Usuarios_y_Roles.sql"

echo "INFO ::: Creando las utilidades (funciones y procedimientos almacenados)..."
ejecutar_script "3_Funciones_y_Procedimientos.sql"

echo "INFO ::: Creando los triggers..."
ejecutar_script "4_Triggers.sql"

exit 0
