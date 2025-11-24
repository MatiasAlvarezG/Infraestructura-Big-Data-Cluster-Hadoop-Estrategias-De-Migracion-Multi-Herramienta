FROM apache/nifi:1.27.0

# Utilizo al usuario root para poder crear carpetas y asignar permisos
USER root

# Crea la carpeta donde voy a almacenar las configuraciones de hadoop y hive
# Esto es necesario para utilizar el procesador PutHDFS o ExecuteSQL con la configuración para Hive
RUN mkdir -p /home/conf

# Se copian los archivos necesarios al contenedor
COPY ./data/nifi/lib/ /opt/nifi/nifi-current/lib/
RUN chown -R nifi:nifi /opt/nifi/nifi-current/lib/

# Se copia la configuración de hadoop y hive
COPY ./data/hadoop/config/hadoop-env.sh \
     ./data/hadoop/config/core-site.xml \
     ./data/hadoop/config/hdfs-site.xml \
     ./data/hadoop/config/yarn-site.xml \
     ./data/hadoop/config/mapred-site.xml \
     ./data/hive/config/hive-site.xml \
     /home/conf

# Se copia el template del canvas y el script para automatizar la carga
COPY ./data/nifi/template /opt/nifi/nifi-current/templates

# Se da permiso de ejecución al script para cargar los template
RUN chmod +x /opt/nifi/nifi-current/templates/cargar_template.sh && chown -R nifi:nifi /opt/nifi/nifi-current/templates

USER nifi