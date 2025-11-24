#!/bin/bash
# entrypoint.sh

set -e

# Se inicia Hadoop, caso contrario no se puede inicializar hive
/usr/local/hadoop/sbin/start-dfs.sh

# Inicializamos el esquema de postgres (metastore)
if schematool -dbType postgres -info | grep -q "Schema version"; then
    echo "INFO ::: El esquema ya fue inicializado!"
else
    echo "INFO ::: Inicializando el esquema..."
    schematool -dbType postgres -initSchema || echo "INFO ::: El esquema esta inicializado!"
fi

# Se inicia el metastore 
hive --service metastore &

# Se inicia HiveServer2 (siempre debe ir después de iniciar el metastore!)
hive --service hiveserver2

