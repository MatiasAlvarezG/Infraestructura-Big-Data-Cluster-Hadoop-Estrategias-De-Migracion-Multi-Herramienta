#!/bin/bash
# entrypoint.sh

set -e

if [[ ! -d /var/run/sshd ]]; then
  mkdir -p /var/run/sshd
fi

service ssh start

if ! grep -q 'PermitRootLogin yes' /etc/ssh/sshd_config; then
  sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config
fi

su - hadoop -c '
if [[ ! -d ~/.ssh ]]; then
  mkdir -p ~/.ssh && \
  ssh-keygen -q -t rsa -N "" -f ~/.ssh/id_rsa && \
  cat ~/.ssh/id_rsa.pub >> ~/.ssh/authorized_keys && \
  chmod 0600 ~/.ssh/authorized_keys
fi
'

service ssh restart
sleep 1.5

## Iniciando el servicio adecuado según el HOSTNAME
# Namenode
if [[ $HOSTNAME == "namenode" ]]; then
  if [ ! -d "/usr/local/hadoop/hadoopdata/hdfs/namenode/current" ]; then
    echo "INFO ::: Formateando NameNode..."
    /usr/local/hadoop/bin/hdfs namenode -format -force -nonInteractive
  else
    echo "INFO ::: El NameNode se encuentra formateado"
  fi

  /usr/local/hadoop/sbin/start-dfs.sh

  echo "Iniciando NameNode..."
  /usr/local/hadoop/bin/hdfs namenode

# ResourceManager 
elif [[ $HOSTNAME == "resourcemanager" ]]; then
  echo "INFO ::: Iniciando ResourceManager..."
  /usr/local/hadoop/sbin/yarn-daemon.sh start resourcemanager
  tail -f /dev/null 

# NodeManager 
elif [[ $HOSTNAME == "nodemanager" ]]; then
  echo "INFO ::: Iniciando NodeManager..."
  /usr/local/hadoop/sbin/yarn-daemon.sh start nodemanager
  tail -f /dev/null  

# Datanodes
else 
  echo "INFO ::: Iniciando Datanode"
  /usr/local/hadoop/sbin/hadoop-daemon.sh start datanode
  tail -f /dev/null
fi