#!/bin/bash
# actualizar_version.sh

RUTA_SYNC=/home/hadoop/sync_version
FILE_GET_CID=$RUTA_SYNC/VERSION
RUTA_HDFS=/usr/local/hadoop/hadoopdata/hdfs
RUTA_DATANODE=$RUTA_HDFS/datanode
FILE_PUT_CID=$RUTA_DATANODE/current/VERSION

# NOTA: Estas carpetas ya no existen, dado que se soluciono el problema 
# y este script quedó despreciado.
verificar_carpetas(){
  # Se verifica si la carpeta "current" existe
  if [ ! -d "$RUTA_DATANODE/current" ]; then
    echo "INFO ::: Primera vez que se inicia el datanode, no existe la carpeta current"
    exit 0
  fi

  # Se verifica si la carpeta sync_version existe
  if [ ! -d "$RUTA_SYNC" ]; then
    echo "ERROR ::: NO EXISTE LA CARPETA sync_version en /home/hadoop"
    exit 1
  fi

  # Verificar si el archivo VERSION existe y no está vacío
  if [ ! -s "$FILE_GET_CID" ]; then
    echo "ERROR ::: No se puede obtener el CID ya que falta el archivo en cuestión!"
    exit 2
  fi
}


obtener_cid(){
  CID=$(awk -F'=' '/^clusterID=/ {print $2}' "$1")
  echo $CID
}


actualizar_cid(){
  # Se actualiza el clusterID
  sed -i "s/^clusterID=.*/clusterID=$1/" "$FILE_PUT_CID"

  # Se verifica si el archivo se actualizó correctamente
  nuevo_cid=$(awk -F"=" "/^clusterID=/ {print $2}" "$FILE_PUT_CID")
  if [ "$nuevo_cid" != "clusterID=$CID" ]; then
    echo "ERROR ::: No se actualizó correctamente el CID!"
    exit 3
  fi
  echo "INFO ::: Se actualizó correctamente el CID! El nuevo valor es:$nuevo_cid"
}


main(){
  verificar_carpetas
  CID=$(obtener_cid "$FILE_GET_CID")
  actualizar_cid "$CID"
}


main 
