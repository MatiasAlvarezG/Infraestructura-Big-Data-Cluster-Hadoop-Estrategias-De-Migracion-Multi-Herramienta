FROM ubuntu:22.04

# Se establece no interactivo para evitar prompts durante la instalación
ENV DEBIAN_FRONTEND=noninteractive

# Se actualiza el sistema y se instala las dependencias necesarias
RUN apt-get update -y && apt-get upgrade -y && \
    apt-get install -y openjdk-8-jdk wget ssh rsync sudo nano ufw iptables python3 python3-pip python3-dev && \
    apt-get clean

# Se crea el usuario 'hadoop' y se agrega al grupo sudo
RUN useradd -m hadoop && usermod -aG sudo hadoop

# Se establece el directorio de trabajo
WORKDIR /home/hadoop

# Se copian los binarios 
COPY ./data/hadoop/bin/hadoop-3.4.1 /usr/local/hadoop/
COPY ./data/hive/bin/apache-hive-3.1.3-bin /usr/local/hive/
COPY ./data/sqoop/bin/sqoop-1.4.7 /usr/local/sqoop/

RUN mkdir -p /var/run/sshd
EXPOSE 22

# Se inicia ssh
RUN service ssh start
RUN sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config

# Se crea las claves rsa
RUN mkdir -p ~/.ssh && \
    ssh-keygen -q -t rsa -N "" -f ~/.ssh/id_rsa && \
    cat ~/.ssh/id_rsa.pub >> ~/.ssh/authorized_keys && \
    chmod 0600 ~/.ssh/authorized_keys

# Se establece las variables de entorno de Hadoop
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
    echo "export YARN_HOME=\$HADOOP_HOME" >> ~/.bashrc && \
    echo "export SQOOP_HOME=/usr/local/sqoop" >> ~/.bashrc && \
    echo "export PATH=\$PATH:\$SQOOP_HOME/bin" >> ~/.bashrc
ENV HADOOP_USER_NAME=hadoop
ENV HDFS_NAMENODE_USER=hadoop
ENV HDFS_DATANODE_USER=hadoop
ENV HDFS_SECONDARYNAMENODE_USER=hadoop

# Hadoop
COPY ./data/hadoop/config/core-site.xml \
     ./data/hadoop/config/hdfs-site.xml \
     ./data/hadoop/config/yarn-site.xml \
     ./data/hadoop/config/mapred-site.xml \
     ./data/hadoop/config/hadoop-env.sh \
     /usr/local/hadoop/etc/hadoop/
# Hive
COPY ./data/hive/config/hive-site.xml /usr/local/hive/conf/hive-site.xml
COPY ./data/hive/utils/postgresql-42.7.8.jar /usr/local/hive/lib/postgresql-42.7.8.jar

# Se copian los archivos desde la fuente original
# De esta forma no perdemos configuraciones necesarias en caso de cambios
RUN cp /usr/local/hive/conf/hive-site.xml /usr/local/sqoop/conf && \
    cp /usr/local/hadoop/etc/hadoop/core-site.xml /usr/local/sqoop/conf && \
    cp /usr/local/hadoop/etc/hadoop/mapred-site.xml /usr/local/sqoop/conf 
    
# Se crea el directorio para los scripts
RUN mkdir /home/hadoop/scripts 

# Se carga el script para migrar la base de datos
COPY data/sqoop/scripts/migrate_db.sh /home/hadoop/scripts

# Se crean carpetas, eliminamos .jar obsoletos y actualizamos privilegios
RUN mkdir -p /usr/local/hadoop/logs/ && \ 
    mkdir -p /usr/local/hive/conf/ && \
    mkdir -p /usr/local/hive/logs/ && \
    mkdir -p /usr/local/hive/warehouse/ && mkdir -p /tmp/hive/ && \
    rm -f /usr/local/hive/lib/postgresql-9.4.1208.jre7.jar && \
    rm -f /usr/local/hive/lib/postgresql-metadata-storage-0.12.0.jar && \
    chown -R hadoop:hadoop \
    /usr/local/hadoop/logs/ \
    /usr/local/hive/logs/ \
    /usr/local/hive/conf/ \
    /usr/local/hive/lib/ \
    /usr/local/hive/warehouse/ \
    /home/hadoop/ \
    /tmp/hive/ \
    /usr/local/hadoop/etc/hadoop/ \
    /usr/local/sqoop/conf/ \
    /usr/local/sqoop/lib/ \
    /usr/local/sqoop/bin/ && \
    chmod +x /home/hadoop/scripts/migrate_db.sh && chmod +x /usr/local/sqoop/bin/ && \
    chmod 755 /usr/local/hive/ && \
    chmod 755 /usr/local/hive/bin/ && \
    chmod 755 /usr/local/hive/lib/

# Se mantiene encendido el contendor a la espera del llamado de migrate_db.sh
CMD ["tail", "-f", "/dev/null"]

