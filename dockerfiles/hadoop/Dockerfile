FROM ubuntu:22.04

# Se establece no interactivo para evitar prompts durante la instalación
ENV DEBIAN_FRONTEND=noninteractive

# Se actualiza el sistema y se instala las dependencias necesarias
RUN apt-get update -y && apt-get upgrade -y && \
    apt-get install -y openjdk-8-jdk wget ssh rsync sudo nano ufw iptables python3 python3-pip python3-dev && \
    apt-get clean

# Se crea el usuario hadoop
# Recuerde que se usa las credenciales a nivel de usuario y no un servicio como Kerberos
RUN useradd -m hadoop && usermod -aG sudo hadoop

# Se establece el directorio de trabajo
WORKDIR /home/hadoop

# Se carga el binario al contenedor
COPY ./data/hadoop/bin/hadoop-3.4.1 /usr/local/hadoop

# Se establecen algunas variables de entorno 
RUN echo "export JAVA_HOME=/usr/lib/jvm/java-8-openjdk-amd64" >> ~/.bashrc && \
    echo "export HADOOP_HOME=/usr/local/hadoop" >> ~/.bashrc && \
    echo "export HADOOP_INSTALL=\$HADOOP_HOME" >> ~/.bashrc && \
    echo "export HADOOP_MAPRED_HOME=\$HADOOP_HOME" >> ~/.bashrc && \
    echo "export HADOOP_COMMON_HOME=\$HADOOP_HOME" >> ~/.bashrc && \
    echo "export HADOOP_HDFS_HOME=\$HADOOP_HOME" >> ~/.bashrc && \
    echo "export HADOOP_YARN_HOME=\$HADOOP_HOME" >> ~/.bashrc && \
    echo "export HADOOP_COMMON_LIB_NATIVE_DIR=\$HADOOP_HOME/lib/native" >> ~/.bashrc && \
    echo "export PATH=\$PATH:\$HADOOP_HOME/sbin:\$HADOOP_HOME/bin" >> ~/.bashrc && \
    echo "export HADOOP_OPTS=\"-Djava.library.path=\$HADOOP_HOME/lib/native\"" >> ~/.bashrc && \
    echo "export HADOOP_LOG_DIR=\$HADOOP_HOME/logs" >> ~/.bashrc && \
    echo "export HADOOP_NAMENODE_FORMATEADO=0" >> ~/.bashrc

ENV HADOOP_USER_NAME=hadoop
ENV HDFS_NAMENODE_USER=hadoop
ENV HDFS_DATANODE_USER=hadoop
ENV HDFS_SECONDARYNAMENODE_USER=hadoop

# Se crean las carpetas para almacenar los metadatos y bloques de datos
RUN mkdir -p /usr/local/hadoop/hadoopdata/hdfs/namenode && mkdir /usr/local/hadoop/hadoopdata/hdfs/datanode && \
    chown -R hadoop:hadoop /usr/local/hadoop/hadoopdata/hdfs

# Se cargan las configuraciones necesarias para nuestro caso de uso
COPY ./data/hadoop/config/core-site.xml \
     ./data/hadoop/config/hdfs-site.xml \
     ./data/hadoop/config/yarn-site.xml \
     ./data/hadoop/config/mapred-site.xml \
     ./data/hadoop/config/hadoop-env.sh \
     /usr/local/hadoop/etc/hadoop/

# Se crea una carpeta para los scripts y los logs de hadoop
RUN mkdir -p /home/hadoop/scripts && mkdir -p /usr/local/hadoop/logs/

# NOTA: Se almacena tambien entrypoint aunque este se carga en /entrypoint.sh
COPY ./data/hadoop/scripts/ /home/hadoop/scripts
RUN chmod +x /home/hadoop/scripts/*

# Se cambian los permisos a los directorios de Hadoop
RUN chown -R hadoop:hadoop \
    /usr/local/hadoop/logs/ \
    /home/hadoop/ && \
    chown hadoop:hadoop /usr/local/hadoop/etc/hadoop/

EXPOSE 22 9870 9864 9000 

# Se carga el entrypoint encargado de iniciar cada servicio
COPY ./data/hadoop/scripts/entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

# Se establece que el entrypoint se inicie al encender el contendor
ENTRYPOINT ["/entrypoint.sh"]

