#!/bin/bash
# ejecutar_proyecto.sh

usage(){
  printf "Para ejecutar el proyecto puede utilizar los siguiente flag para pasar los parámetros:
	-B : Construye todos los servicios. Debe hacerse la primera vez.
	-d : Detiene y remueve todos los contenedores. No elimina Volumenes.
	-D : Detiene y remueve todos los contendores. Elimina los volumenes.
	-S : Detiene todos los contenedores.
	-A : Inicia todos los servicios pero no inicia ninguna migración. [Opción menos recomendada].
	-C : Inicia solo Hadoop+Hive[postgreSQL]+HUE+MSSQL.
	-n : Migración con Apache Nifi. Inicia todos los servicios necesarios. La migración debe iniciarse desde la WebUI.
	-b : Migración usando bash. Inicia todos los servicios necesarios. Inicia la migración automáticamente.
	-s : Migración con Apache Sqoop. Inicia todos los servicios necesarios. Inicia la migración de datos automáticamente.
	-h : Abre el modo de uso.
	Por ejemplo: 
		(1) ./ejecutar_proyecto.sh -B : Construye todos los servicios
		(2) ./ejecutar_proyecto.sh -s : Se inicia Hadoop[Namenode,Datanode,ResourceManager&NodeMangar]+Hive+PostgreSQL+MSSQL+ApacheSqoop y inicia la migración.
		(3) ./ejecutar_proyecto.sh -b : Se inicia Hadoop[Namenode,Datanode,ResourceManager&NodeMangar]+Hive+PostgreSQL+MSSQL y inicia la migración.
		(4) ./ejecutar_proyecto.sh -A : Se inicia todos los servicios pero no inicia ninguna migración.
"
}

escribir_comentario() {
  printf "===========================================================================\n$1\n===========================================================================\n"
}

######################################################################################################################
########################################## Funciones de verificación #################################################
######################################################################################################################


verificar_migracion_realizada_previamente(){
  # ARGs: $PROP_NAME ({SQOOP|NIFI|BASH|PYTHON}_MIGRATE)$ 
  se_realizo_migracion=$(grep "^$1=" "${FILE_CONF}" | cut -d'=' -f2)
  
  if [[ $se_realizo_migracion -eq 1 ]]; then
    escribir_comentario "INFO ::: La migración ya fue realizada anteriormente! Abortando..."
    usage
    exit 0
  fi
}


verificar_contenedores_instalados_previamente(){
  if [[ $(grep '^BUILD=' "${FILE_CONF}" | cut -d'=' -f2) -eq 1 ]]; then
    echo 1
  else
    echo 0
  fi
}



verificar_estado_servicio(){
  # ARG : $NOMBRE_CONTENEDOR
  resultado=$(docker ps --filter "name=$1" --format "{{.Names}}")
  if [[ -z "$resultado" ]]; then
    echo 0
  else
    echo 1
  fi
}


verificar_web_nifi(){
  # ARGs: $IP $MAX_INTENTOS 
  echo $@
  MAX_INTENTOS=$2
  if [[ -z $MAX_INTENTOS ]]; then
    MAX_INTENTOS=3
  fi

  intento=1
  status_code=-1
  while [ $status_code -ne 200 ] && [ $intento -le $MAX_INTENTOS ]
  do
    status_code=$(curl -o /dev/null -s -w "%{http_code}\n" $1)

    if [[ $status_code -ne 200 ]]; then
      echo " => La WebUI de NiFi todavía no se encuentra Online intento: $intento de $2"
      sleep 47 
      ((intento++))
    fi

    if [[ $status_code -eq 1 ]]; then
      echo 0
    else
      echo 1
    fi
  done
}


_verificar_carpetas_necesarias(){
  # Se verifica que existan las carpetas necesarias del proyecto
  # Algunas veces el .gitkeep puede no cargarse al repositorio
  local LISTA=("data/hadoop/bin"
               "data/hive/bin"
               "data/others/bash/data" )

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

########################################################################################################################
########################################## Funciones de creación y destrución ##########################################
########################################################################################################################
construir_servicios(){
  # Se verifica si ya se realizó el proceso anteriormente
  if [[ $(verificar_contenedores_instalados_previamente) -eq 1 ]]; then
    escribir_comentario "INFO ::: Los servicios ya fueron construidos!"
    usage
    exit 0
  fi

  escribir_comentario "INFO ::: Iniciando la construcción de los servicios. Esto puede llevar varios minutos."
  echo "Recuerde que previamente debió descargar los binarios con 'paso_0_descargar_binarios.sh'!" 
  echo "Caso contrario, toque la combinación de teclas: CTRL+C"
  sleep 3
  echo "[Iniciando construcción de los servicios]"
  sleep 1 && _verificar_carpetas_necesarias
  docker compose up --build --no-start

  if [[ $? -eq 0 ]]; then
    escribir_comentario "INFO ::: Se creo con éxito todos los servicios!"
    sed -i 's/^BUILD=[^ ]*/BUILD=1/' "${FILE_CONF}"
    usage
    exit 0
  else
    escribir_comentario "ERROR ::: No se pudo crear con éxito los contenedores!"
    exit 1
  fi
}


destruir_servicios(){
  # arg: "-v" o ""
  if [[ $(verificar_contenedores_instalados_previamente) -eq 0 ]]; then
    escribir_comentario "INFO ::: Los servicios ya fueron eliminados o nunca se construyeron! "
    usage
    exit 0
  fi

  escribir_comentario "INFO ::: Frenando y removiendo los servicios. Esto puede llevar un poco de tiempo."
  docker compose down $1

  if [[ $? -eq 0 ]]; then
    # Se deja los valores de configuración por defecto
    # Configuraciones
    sed -i 's/^BUILD=[^ ]*/BUILD=0/' "${FILE_CONF}"
    sed -i 's/^HADOOP_CONF_INIT=[^ ]*/HADOOP_CONF_INIT=0/' "${FILE_CONF}"
    sed -i 's/^HIVE_CONF_INIT=[^ ]*/HIVE_CONF_INIT=0/' "${FILE_CONF}"
    sed -i 's/^SQOOP_CONF_INIT=[^ ]*/SQOOP_CONF_INIT=0/' "${FILE_CONF}"
    sed -i 's/^NIFI_CONF_INIT=[^ ]*/NIFI_CONF_INIT=0/' "${FILE_CONF}"
    sed -i 's/^MSSQL_CONF_INIT=[^ ]*/MSSQL_CONF_INIT=0/' "${FILE_CONF}"   

    # Migraciones
    sed -i 's/^SQOOP_MIGRATE=[^ ]*/SQOOP_MIGRATE=0/' "${FILE_CONF}"
    sed -i 's/^NIFI_MIGRATE=[^ ]*/NIFI_MIGRATE=0/' "${FILE_CONF}"
    sed -i 's/^BASH_MIGRATE=[^ ]*/BASH_MIGRATE=0/' "${FILE_CONF}"
    sed -i 's/^PYTHON_MIGRATE=[^ ]*/PYTHON_MIGRATE=0/' "${FILE_CONF}"  

    escribir_comentario "INFO ::: Se eliminó con éxito todos los contenedores!"
    usage
    exit 0
  else
    escribir_comentario "ERROR ::: No se pudo eliminar con éxito los contenedores!"
    exit 1
  fi

}


######################################################################################################################
########################################## Funciones de inicio de servicios ##########################################
######################################################################################################################
iniciar_bucle_servicio_hadoop() {
  # ARGS: $MAX_SERVICE $NAME_SERV $INT_SLEEP
  # EJ:   "$MAX_NAMENODE" "$NAME_SERV_NAMENODE" "5" 

  local MAX_SERVICE=$1
  local NAME_SERV=$2
  local INT_SLEEP=$3
  local SERVICE_NAME="${NAME_SERV}"

  for (( i=1; i<=$MAX_SERVICE; i++ ));
  do
    # Para mantener la idea original del script (donde solo se pensaba tener multiples datanodes y no el resto de servicios)
    # Se "formatea" los nombres para que tengan como sufijo el valor númerico del nodo al que pertenece.
    # En un futuro se eliminará ya que puede generar confusión (debe modificarse los nombre de contendores y servicio
    #  por ejemplo namenode_proyecto_migrate modificarse a namenode_proyecto_migrate_1 y el hostname a namenode_1).
    if [[ ${MAX_SERVICE} -gt 1 ]]; then
      # Varios servicios a iniciar, se agrega el sufijo
      SERVICE_NAME="${NAME_SERV}_${i}"
    # else
    #   SERVICE_NAME="${NAME_SERV}"
    fi
    
    docker compose start "${SERVICE_NAME}" &&
    sleep ${INT_SLEEP}
  done
}


iniciar_hadoop(){
  if [[ $(verificar_estado_servicio "$NAME_SERV_NAMENODE") -eq 0 ]]; then
    # Namenode
    iniciar_bucle_servicio_hadoop "${MAX_NAMENODES}" "${NAME_SERV_NAMENODE}" "15" # $MAX_SERVICE $NAME_SERVICIO $INT_SLEEP

    # DataNodes
    iniciar_bucle_servicio_hadoop "${MAX_DATANODES}" "${NAME_SERV_DATANODE}" "15"  

    # Resource Manager 
    iniciar_bucle_servicio_hadoop "${MAX_RESOURCE_MANAGER}" "${NAME_SERV_RESOURCE_MANAGER}" "15" 

    # Node Manager 
    iniciar_bucle_servicio_hadoop "${MAX_NODE_MANAGER}" "${NAME_SERV_NODE_MANAGER}" "30"

    # Se verifica si es la primera vez que se inicia hadoop
    HADOOP_CONF_INIT=$(grep '^HADOOP_CONF_INIT=' "${FILE_CONF}" | cut -d'=' -f2)
    if [[ $HADOOP_CONF_INIT -eq 0 ]]; then
      docker exec -ti "${NAME_SERV_DATANODE_1}" /usr/local/hadoop/bin/hdfs dfs -mkdir -p /user/hive/warehouse && 
      docker exec -ti "${NAME_SERV_DATANODE_1}" /usr/local/hadoop/bin/hdfs dfs -chown hive:hive /user/hive/warehouse  &&
      docker exec -ti "${NAME_SERV_DATANODE_1}" /usr/local/hadoop/bin/hdfs dfs -chmod -R 777 /user/hive/warehouse &&

       # Se actualiza el estado para no volver a configurar la proxima vez
       sed -i 's/^HADOOP_CONF_INIT=[^ ]*/HADOOP_CONF_INIT=1/' "${FILE_CONF}"
    fi

  fi
}


iniciar_postgres(){
  if [[ $(verificar_estado_servicio "${NAME_SERV_POSTGRES}") -eq 0 ]]; then
    docker compose start "${NAME_SERV_POSTGRES}" &&
    sleep 15  
  fi

  if [[ $(verificar_estado_servicio ""${NAME_SERV_POSTGRES}"") -eq 1 ]]; then
    escribir_comentario "INFO ::: El servicio PostgreSQL se encuentra ONLINE"
  else
    escribir_comentario "ERROR ::: El servicio PostgreSQL NO SE ENCUENTRA ONLINE"
    exit 1
  fi  
}


# NOTA: Hive además inicia: PostgreSQL y HUE
iniciar_hive(){
  if [[ $(verificar_estado_servicio "${NAME_SERV_POSTGRES}") -eq 0 ]]; then
    iniciar_postgres
  fi

  if [[ $(verificar_estado_servicio "${NAME_SERV_HIVE}") -eq 0 ]]; then
    docker compose start "${NAME_SERV_HIVE}" &&
    sleep 5
    
    if [[ $(verificar_estado_servicio "${NAME_SERV_HIVE}") -eq 0 ]]; then
      escribir_comentario "ERROR ::: El servicio HIVE-SERVER NO SE ENCUENTRA ONLINE"
      exit 1
    fi

    # Se verifica si es la primera vez que se inicia hive
    HIVE_CONF_INIT=$(grep '^HIVE_CONF_INIT=' "${FILE_CONF}" | cut -d'=' -f2)

    if [[ $HIVE_CONF_INIT -eq 0 ]]; then
       docker exec -ti "${NAME_SERV_HIVE}" /usr/local/hadoop/bin/hdfs dfs -test -d /tmp
       # Se verifica si existe la carpeta tmp
       if [[ $? -eq 1 ]]; then
        docker exec -ti "${NAME_SERV_HIVE}" /usr/local/hadoop/bin/hdfs dfs -mkdir /tmp
       fi 

       docker exec -ti "${NAME_SERV_HIVE}" /usr/local/hadoop/bin/hdfs dfs -chmod -R 777 /tmp &&
       sleep 47 &&
       docker exec -ti "${NAME_SERV_HIVE}" bash -c "beeline -u jdbc:hive2://localhost:10000 -n hadoop -p hadoop -f /home/hadoop/scripts/hql/crear_db.hql" &&
       docker exec -ti "${NAME_SERV_HIVE}" bash -c "beeline -u jdbc:hive2://localhost:10000 -n hadoop -p hadoop -f /home/hadoop/scripts/hql/crear_tablas.hql" &&
       docker exec -ti "${NAME_SERV_DATANODE_1}" /usr/local/hadoop/bin/hdfs dfs -chown -R nifi:nifi /user/hive/warehouse/proyecto_matias_alvarez_nifi_to_hive.db &&

       # Se actualiza el estado para no volver a configurar la proxima vez
       sed -i 's/^HIVE_CONF_INIT=[^ ]*/HIVE_CONF_INIT=1/' "${FILE_CONF}"
    fi
    escribir_comentario "INFO ::: El servicio HIVE-SERVER se encuentra ONLINE"
  fi

  if [[ $(verificar_estado_servicio "$NAME_SERV_HUE") -eq 0 ]]; then
    docker compose start $NAME_SERV_HUE
    escribir_comentario "INFO ::: El servicio HUE se encuentra ONLINE"
  fi
}

iniciar_mssql(){
  if [[ $(verificar_estado_servicio "${NAME_SERV_MSSQL}") -eq 0 ]]; then
    docker compose start "${NAME_SERV_MSSQL}" &&
    sleep 60 
    if [[ $(verificar_estado_servicio "${NAME_SERV_MSSQL}") -eq 1 ]]; then
      escribir_comentario "INFO ::: El servicio MSSQL se encuentra ONLINE"
    else
      escribir_comentario "ERROR ::: El servicio MSSQL NO SE ENCUENTRA ONLINE"
      exit 1
    fi
  fi

  MSSQL_CONF_INIT=$(grep '^MSSQL_CONF_INIT=' "${FILE_CONF}" | cut -d'=' -f2)
  if [[ $MSSQL_CONF_INIT -eq 0 ]]; then
     echo "INFO ::: Iniciando creación y configuración del Data Warehouse! Esto puede llevar varios minutos"
     sleep 120 # Se da tiempo suficiente para que MSSQL se inicie correctamente
     docker exec -it "${NAME_SERV_MSSQL}" bash -c "/home/bash_script/cargar_script.sh && /home/bash_script/procesar_y_cargar_modelo_dimensional.sh" &&
     sed -i 's/^MSSQL_CONF_INIT=[^ ]*/MSSQL_CONF_INIT=1/' "${FILE_CONF}"
  fi

}


iniciar_sqoop(){
  verificar_migracion_realizada_previamente "SQOOP_MIGRATE"

  if [[ $(verificar_estado_servicio "${NAME_SERV_SQOOP}") -eq 0 ]]; then
    docker compose start "${NAME_SERV_SQOOP}"
    
    SQOOP_CONF_INIT=$(grep '^SQOOP_CONF_INIT=' "${FILE_CONF}" | cut -d'=' -f2)
    if  [[ "$SQOOP_CONF_INIT" -eq 0 ]]; then
      docker exec -ti "${NAME_SERV_SQOOP}" mkdir /home/hadoop/libjars &&

      # Se actualiza el estado para no volver a configurar la proxima vez
      sed -i 's/^SQOOP_CONF_INIT=[^ ]*/SQOOP_CONF_INIT=1/' "${FILE_CONF}"
    
      if [[ $(verificar_estado_servicio "${NAME_SERV_SQOOP}") -eq 1 ]]; then
        escribir_comentario "INFO ::: El servicio Apache SQOOP se encuentra ONLINE"
      else
        escribir_comentario "ERROR ::: El servicio Apache SQOOP NO SE ENCUENTRA ONLINE"
        exit 1
      fi

    fi
  fi

}


iniciar_nifi(){

  NIFI_UI_URL="http://$(hostname -I | awk '{print $1}'):8080/nifi" 

  if [[ $(verificar_estado_servicio "${NAME_SERV_NIFI}") -eq 0 ]]; then
    docker compose start "${NAME_SERV_NIFI}" && sleep 47 
  fi

  NIFI_CONF_INIT=$(grep '^NIFI_CONF_INIT=' "${FILE_CONF}" | cut -d'=' -f2)

  if  [[ $NIFI_CONF_INIT -eq 0 ]]; then
    echo "=> Iniciando configuración de Apache NiFi"
    if [[ $(verificar_web_nifi "${NIFI_UI_URL}" "3") ]]; then
      docker exec -it "${NAME_SERV_NIFI}" bash -c "/opt/nifi/nifi-current/templates/cargar_template.sh" &&

      # Se actualiza el estado para no volver a configurar la proxima vez
      sed -i 's/^NIFI_CONF_INIT=[^ ]*/NIFI_CONF_INIT=1/' "${FILE_CONF}"
      echo " => Se cargó complemante el template!" && sleep 2.5 
    else
      echo " => Fallo la carga del template a la WebUI de NiFi. Carguelo manulamente"
    fi
  fi

  if [[ $(verificar_estado_servicio "${NAME_SERV_NIFI}") -eq 1 ]]; then
    escribir_comentario "INFO ::: El servicio Apache NIFI se encuentra ONLINE.\n         Recuerde que la migracion se realiza en ${NIFI_UI_URL}"
  else
    escribir_comentario "ERROR ::: El servicio Apache NIFI NO SE ENCUENTRA ONLINE"
    exit 1
  fi
}


# Inicia: Hadoop[NN,DN,RM&NM]+HIVE+PostgreSQL+HUE+MSSQL
iniciar_servicios_comunes() {
  if [[ $(verificar_contenedores_instalados_previamente) -eq 0 ]]; then
      escribir_comentario "ERROR ::: No puede iniciar los servicios porque NO FUERON MONTADOS!"
      usage
      exit 1
  fi
  iniciar_hadoop &&
  iniciar_hive &&
  iniciar_mssql
}

iniciar_pgadmin() {
  if [[ $(verificar_estado_servicio "${NAME_SERV_PGADMIN4}") -eq 0 ]]; then
    docker compose start "${NAME_SERV_PGADMIN4}"
  fi

  if [[ $(verificar_estado_servicio "${NAME_SERV_PGADMIN4}") -eq 1 ]]; then
    escribir_comentario "INFO ::: El servicio PgAdmin4 se encuentra ONLINE."
  else
    escribir_comentario "ERROR ::: El servicio PgAdmin4 NO SE ENCUENTRA ONLINE."
    exit 1
  fi

}
########################################## Funciones de migración ##########################################
migrar_sqoop() {
  #arg: $NAME_SERV_SQOOP
  verificar_migracion_realizada_previamente "SQOOP_MIGRATE"
  escribir_comentario "INFO ::: Iniciando Migración con Apache SQOOP..."
  sleep 1.5
  docker exec -ti -u hadoop "${NAME_SERV_SQOOP}" bash -c "/home/hadoop/scripts/migrate_db.sh" &&
  sed -i 's/^SQOOP_MIGRATE=[^ ]*/SQOOP_MIGRATE=1/' "${FILE_CONF}"
}

migrar_bash(){
  verificar_migracion_realizada_previamente "BASH_MIGRATE"

  escribir_comentario "INFO ::: Iniciando Migración con BASH"
  ./data/others/bash/scripts/migrate_bcp_to_hive.sh

  sed -i 's/^BASH_MIGRATE=[^ ]*/BASH_MIGRATE=1/' "${FILE_CONF}"
}

### Constantes

# Directorios
DIR_PROYECTO=$(dirname "$(realpath "$0")")
DIR_CONF="${DIR_PROYECTO}" 

# Archivos
FILE_CONF="${DIR_CONF}"/conf.dat
FILE_BIN_HIVE=$(grep '^FILE_BIN_HIVE=' "${FILE_CONF}" | cut -d'=' -f2) 
FILE_BIN_HADOOP=$(grep '^FILE_BIN_HADOOP=' "${FILE_CONF}" | cut -d'=' -f2) 

# Nombre Servicios
NAME_SERV_NAMENODE=$(grep '^NAME_SERV_NAMENODE=' "${FILE_CONF}" | cut -d'=' -f2)
NAME_SERV_DATANODE=$(grep '^NAME_SERV_DATANODE=' "${FILE_CONF}" | cut -d'=' -f2)
NAME_SERV_DATANODE_1=$(grep '^NAME_SERV_DATANODE_1=' "${FILE_CONF}" | cut -d'=' -f2)
NAME_SERV_DATANODE_2=$(grep '^NAME_SERV_DATANODE_2=' "${FILE_CONF}" | cut -d'=' -f2)
NAME_SERV_DATANODE_3=$(grep '^NAME_SERV_DATANODE_3=' "${FILE_CONF}" | cut -d'=' -f2)
NAME_SERV_RESOURCE_MANAGER=$(grep '^NAME_SERV_RESOURCE_MANAGER=' "${FILE_CONF}" | cut -d'=' -f2)
NAME_SERV_NODE_MANAGER=$(grep '^NAME_SERV_NODE_MANAGER=' "${FILE_CONF}" | cut -d'=' -f2)
NAME_SERV_MSSQL=$(grep '^NAME_SERV_MSSQL=' "${FILE_CONF}" | cut -d'=' -f2)
NAME_SERV_HIVE=$(grep '^NAME_SERV_HIVE=' "${FILE_CONF}" | cut -d'=' -f2)
NAME_SERV_NIFI=$(grep '^NAME_SERV_NIFI=' "${FILE_CONF}" | cut -d'=' -f2)
NAME_SERV_SQOOP=$(grep '^NAME_SERV_SQOOP=' "${FILE_CONF}" | cut -d'=' -f2)
NAME_SERV_POSTGRES=$(grep '^NAME_SERV_POSTGRES=' "${FILE_CONF}" | cut -d'=' -f2)
NAME_SERV_HUE=$(grep '^NAME_SERV_HUE=' "${FILE_CONF}" | cut -d'=' -f2)
NAME_SERV_PGADMIN4=$(grep '^NAME_SERV_PGADMIN4=' "${FILE_CONF}" | cut -d'=' -f2)

# Cantidad de nodos 
MAX_NAMENODES=$(grep '^MAX_NAMENODES=' "${FILE_CONF}" | cut -d'=' -f2)
MAX_DATANODES=$(grep '^MAX_DATANODES=' "${FILE_CONF}" | cut -d'=' -f2)
MAX_RESOURCE_MANAGER=$(grep '^MAX_RESOURCE_MANAGER=' "${FILE_CONF}" | cut -d'=' -f2)
MAX_NODE_MANAGER=$(grep '^MAX_NODE_MANAGER=' "${FILE_CONF}" | cut -d'=' -f2)

## Utils
# Cantidad de intentos para cargar el template a Apache Nifi
MAX_TRY_LOAD_TEMPLATE_NIFI=$(grep '^MAX_TRY_LOAD_TEMPLATE_NIFI=' "${FILE_CONF}" | cut -d'=' -f2)

# Sirve para mostrar los nombre de los servicios utilizados en el gestor. Modifique su valor a 1 en conf.dat si desea verlos.
# Es de utilidad cuando hizo modificaciones en los nombre de los contenedores en docker-compose.yml
# permitiendole observar si esta ejecutando los servicios esperados
MOSTRAR_NOMBRE_SERVICIOS=$(grep '^MOSTRAR_NOMBRE_SERVICIOS=' "${FILE_CONF}" | cut -d'=' -f2)

if [[ "${MOSTRAR_NOMBRE_SERVICIOS}" -eq 1 ]]; then 
  escribir_comentario "INFO ::: Nombre de los servicios:"

  echo "NAMENODE: ${NAME_SERV_NAMENODE}"
  echo "Prefijo-DATANODE: ${NAME_SERV_DATANODE}"
  echo "DATANODE_1: ${NAME_SERV_DATANODE_1}"
  echo "DATANODE_2: ${NAME_SERV_DATANODE_2}"
  echo "DATANODE_3: ${NAME_SERV_DATANODE_3}"
  echo "RESOURCE_MANAGER: ${NAME_SERV_RESOURCE_MANAGER}"
  echo "NODE_MANAGER: ${NAME_SERV_NODE_MANAGER}"
  echo "MSSQL: ${NAME_SERV_MSSQL}"
  echo "HIVE: ${NAME_SERV_HIVE}"
  echo "NIFI: ${NAME_SERV_NIFI}"
  echo "SQOOP ${NAME_SERV_SQOOP}"
  echo "POSTGRESQL: ${NAME_SERV_POSTGRES}"
  echo "HUE: ${NAME_SERV_HUE}"
  echo "PGADMIN4: ${NAME_SERV_PGADMIN4}"

fi 

if [[ $# -eq 0 ]]; then
  usage
  exit 0
fi

FLAG_A_UTILIZAR=$1

case "${FLAG_A_UTILIZAR}" in
  "-B")   # Construye todos los servicios. Debe hacerse la primera vez.
    construir_servicios ;;
  "-d")   # Detiene y remueve todos los contenedores. No elimina Volumenes.
    destruir_servicios "" ;;
  "-D")   # Detiene y remueve todos los contendores. Elimina los volumenes
    destruir_servicios "-v" ;;
  "-A")   # Inicia todos los servicios pero no inicia ninguna migración. [Opción menos recomendada].
    escribir_comentario "INFO ::: Iniciando TODOS LOS SERVICIOS (pero ninguna migración)."
    # Hadoop+HIVE+PostgreSQL+HUE+MSSQL
    iniciar_servicios_comunes &&
    iniciar_sqoop &&
    iniciar_nifi &&
    iniciar_pgadmin ;;
  "-C")   # Inicia solo Hadoop+Hive[postgreSQL]+HUE+MSSQL
    escribir_comentario "INFO ::: Iniciando Hadoop+Hive[postgres]+HUE."
    iniciar_servicios_comunes ;; 
  "-n")   # Migración con Apache Nifi. Inicia el servicio y carga el Template necesario (si es la primera). La migración debe iniciarse desde la WebUI.
    escribir_comentario "INFO ::: Iniciando Hadoop+Hive[postgres]+HUE+NiFi."
    iniciar_servicios_comunes &&
    iniciar_nifi ;;
  "-b")   # Migración usando bash. Inicia la migración automáticamente.
    escribir_comentario "INFO ::: Iniciando Hadoop+Hive[postgres]+HUE+Migracion[BASH]."
    iniciar_servicios_comunes &&
    migrar_bash ;;
  "-s")   # Migración con Apache Sqoop. Inicia el servicio y la migración de datos automáticamente.
    escribir_comentario "INFO ::: Iniciando Hadoop+Hive[postgres]+Sqoop."
    iniciar_servicios_comunes &&
    iniciar_sqoop &&
    migrar_sqoop "$NAME_SERV_SQOOP" ;;
  "-S")   # Detiene todos los contenedores
    escribir_comentario "INFO ::: Deteniendo todos los contenedores"
    docker compose stop $NAME_SERV_NAMENODE #&&
      docker compose stop $NAME_SERV_DATANODE_1 #&&
    docker compose stop $NAME_SERV_DATANODE_2 #&&
    docker compose stop $NAME_SERV_DATANODE_3 #&&
    docker compose stop $NAME_SERV_RESOURCE_MANAGER #&&
    docker compose stop $NAME_SERV_NODE_MANAGER #&&
    docker compose stop $NAME_SERV_HIVE #&&
    docker compose stop $NAME_SERV_MSSQL #&
    docker compose stop $NAME_SERV_NIFI #&
    docker compose stop $NAME_SERV_SQOOP #&
    docker compose stop $NAME_SERV_POSTGRES #&
    docker compose stop $NAME_SERV_HUE #&
    docker compose stop $NAME_SERV_PGADMIN4 ;;
*) usage ;; 
esac


