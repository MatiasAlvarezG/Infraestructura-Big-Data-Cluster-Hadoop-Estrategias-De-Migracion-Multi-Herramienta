FROM ubuntu:22.04

# Se instalan las dependencias necesarias
RUN apt-get update -y && apt-get upgrade -y && apt-get install -y \
    openjdk-8-jdk \
    wget \
    nano \
    unzip \
    sudo \
    ssh \
    curl gpg gnupg2 gnupg software-properties-common apt-transport-https lsb-release ca-certificates && \
    curl -fsSL https://www.postgresql.org/media/keys/ACCC4CF8.asc | sudo gpg --dearmor -o /etc/apt/trusted.gpg.d/postgresql-key.gpg && \
    echo "deb http://apt.postgresql.org/pub/repos/apt/ $(lsb_release -cs)-pgdg main" > /etc/apt/sources.list.d/pgdg.list && \
    apt-get update -y && apt-get install -y postgresql-client-17
    
# Se crea el usuario hadoop
RUN useradd -m hadoop && usermod -aG sudo hadoop

# Se definen las variables de entorno necesarias
ENV HADOOP_USER_NAME=hadoop
ENV HDFS_NAMENODE_USER=hadoop
ENV HDFS_DATANODE_USER=hadoop
ENV HDFS_SECONDARYNAMENODE_USER=hadoop
ENV POSTGRES_DB=metastore
ENV POSTGRES_USER=hiveuser
ENV POSTGRES_PASSWORD=hivepassword

# Se establece el directorio de trabajo
WORKDIR /home/hadoop

# Se cargan los binarios
COPY ./data/hadoop/bin/hadoop-3.4.1 /usr/local/hadoop/
COPY ./data/hive/bin/apache-hive-3.1.3-bin /usr/local/hive/

# Se establece las variables de entorno
ENV HIVE_HOME=/usr/local/hive
ENV HADOOP_HOME=/usr/local/hadoop
ENV PATH=$HIVE_HOME/bin:$PATH
ENV HIVE_CONF_DIR=/usr/local/hive/conf
ENV HIVE_LOGS=/usr/local/hive/logs

# Se cargan todas las configuraciones necesarias
# Para Hive
COPY ./data/hive/config/hive-site.xml /usr/local/hive/conf/hive-site.xml
# Para Hadoop
COPY ./data/hadoop/config/hadoop-env.sh \
     ./data/hadoop/config/core-site.xml \
     ./data/hadoop/config/hdfs-site.xml \
     ./data/hadoop/config/yarn-site.xml \
     ./data/hadoop/config/mapred-site.xml \
     /usr/local/hadoop/etc/hadoop/
# Driver de postgres compatible con la versión 17.5
COPY ./data/hive/utils/postgresql-42.7.8.jar /usr/local/hive/lib

# Se crean las carpetas necesarias y se dan los permisos necesarios
RUN mkdir -p /usr/local/hive/logs && mkdir -p /usr/local/hive/warehouse/ && mkdir -p /tmp/hive && mkdir -p /usr/local/hadoop/logs && \
    chown -R hadoop:hadoop \
        /usr/local/hadoop/logs/ \
        /usr/local/hive/logs/ \
        /usr/local/hive/conf/ \
        /usr/local/hive/warehouse/ \
        /home/hadoop/ \
        /tmp/hive/ && \
    chown hadoop:hadoop /usr/local/hadoop/etc/hadoop/ && \
    chmod 755 /usr/local/hive/ && \
    chmod 755 /usr/local/hive/bin/ && \
    chmod 755 /usr/local/hive/lib/

# Se copia el entrypoint del contendor
COPY ./data/hive/scripts/entrypoint.sh /home/hadoop/entrypoint.sh

# Se crea la carpeta scripts donde se almacenarán los scripts hql
RUN mkdir -p /home/hadoop/scripts/hql && mkdir /home/hadoop/scripts/bash
# Se cargan todos los scripts hql que se hayan creado
COPY ./data/hive/scripts/hql /home/hadoop/scripts/hql

# Se cargan todos los scripts bash que se hayan creado
# COPY ./data/hive/scripts/bash /home/hadoop/scripts/bash

RUN chmod +x /home/hadoop/entrypoint.sh && chmod -R +x /home/hadoop/scripts/bash

# Se exponen los puertos
EXPOSE 22 10000 10002

# Se establece el Entrypoint
ENTRYPOINT ["/home/hadoop/entrypoint.sh"]