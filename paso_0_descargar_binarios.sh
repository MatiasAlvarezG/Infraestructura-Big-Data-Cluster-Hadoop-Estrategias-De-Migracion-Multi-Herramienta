#!/bin/bash
# paso_0_descargar_binarios.sh
# Se descargan y descomprimen los binarios. 

_verificar_carpetas_necesarias(){
  # Se verifica que existan las carpetas necesarias del proyecto
  # Algunas veces el .gitkeep puede no cargarse al repositorio
  local LISTA=("data/hadoop/bin"
               "data/hive/bin" )

  echo "INFO ::: Verificando que existan todas las carpetas necesarias ..." && sleep 0.3

  for RUTA in ${LISTA[@]}; do
    local RUTA_MKDIR="${DIR_PROYECTO}/${RUTA}"
    echo "  Verificando: ${RUTA_MKDIR}"
    mkdir -p "${RUTA_MKDIR}"
    if [[ $? -eq 0 ]]; then
      echo "  [OK]"
    else
      echo "  [FAIL]"
    fi
  done

  echo "INFO ::: Proceso finalizado!"
}

descargar_binarios(){
  # ARGs $DIR_BIN $URL_DESCARGA
  local DIR_BIN=$1
  local URL_DESCARGA=$2

  echo ""
  echo "INFO ::: Descargando..."
  wget -P "${DIR_BIN}" "${URL_DESCARGA}"
  echo ""
}


extraer_binarios(){
  # ARG $DIR_EXACTA $DIR_EXTRACCION
  local DIR_EXACTA=$1
  local DIR_EXTRACCION=$2

  echo "INFO ::: Extrayendo .tar.gz ..."
  tar -xzf "${DIR_EXACTA}" -C "${DIR_EXTRACCION}"
}


descargar_hadoop(){
  descargar_binarios "${RUTA_BIN_HADOOP}" "${RUTA_DESC_HADOOP}" # $DIR_BIN $URL_DESCARGA
}


descargar_hive(){
  descargar_binarios "${RUTA_BIN_HIVE}" "${RUTA_DESC_HIVE}"
}


main(){
  _verificar_carpetas_necesarias
  echo "INFO ::: [HADOOP]"
  descargar_hadoop 
  extraer_binarios "${DIR_FINAL_HADOOP}" "${RUTA_BIN_HADOOP}" # $DIR_EXACTA $DIR_EXTRACCION

  echo "INFO ::: [HIVE]"
  descargar_hive 
  extraer_binarios "${DIR_FINAL_HIVE}" "${RUTA_BIN_HIVE}"
}

# Se definen las rutas
RUTA_PROYECTO=$(dirname "$(realpath "$0")")
RUTA_BIN_HIVE="${RUTA_PROYECTO}"/data/hive/bin
RUTA_BIN_HADOOP="${RUTA_PROYECTO}"/data/hadoop/bin

# Nombre de los binarios
BIN_HADOOP=hadoop-3.4.1.tar.gz
BIN_HIVE=apache-hive-3.1.3-bin.tar.gz

# Rutas finales
DIR_FINAL_HIVE="${RUTA_BIN_HIVE}"/"${BIN_HIVE}"
DIR_FINAL_HADOOP="${RUTA_BIN_HADOOP}"/"${BIN_HADOOP}"

# Dado la fecha en que se pruebe el proyecto puede que hayan cambiado las rutas de descarga.
# En ese caso se deberá encontrar el o las nuevas URLs y descargarlas.   
# Recuerde que la extracción de los binarios debe hacerse en su respectiva carpeta /bin de cada 
#  servicio del proyecto. 
# La carpeta bin debe ser almacenada con el nombre "hadoop-3.4.1" para hadoop y "apache-hive-3.1.3-bin" para hive
# Esto se debe a que los dockerfile de hadoop, hive y sqoop esperan estos nombres
RUTA_DESC_HIVE=https://archive.apache.org/dist/hive/hive-3.1.3/apache-hive-3.1.3-bin.tar.gz
RUTA_DESC_HADOOP=https://dlcdn.apache.org/hadoop/common/hadoop-3.4.1/hadoop-3.4.1.tar.gz

main
