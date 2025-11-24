FROM mcr.microsoft.com/mssql/server:2022-latest

WORKDIR /home

USER root

RUN mkdir -p /home/bash_script && mkdir /home/data && mkdir /home/OUT_DATA && mkdir /home/scripts

# Se copia los scripts SQL 
COPY ./data/sql_server/scripts/sql /home/scripts

# Se copia el archivo de configuración y otros datos que se necesiten
COPY ./data/sql_server/dataset /home/data
COPY ./data/sql_server/scripts/bash/ /home/bash_script


# Se copia el script para procesar el área de preparación y carga al moedlo dimensional
RUN chmod -R +x /home/bash_script/ && chown -R mssql:mssql /home/bash_script

ENV ACCEPT_EULA=Y
ENV MSSQL_PID=Express
ENV MSSQL_SA_PASSWORD=Sqlserver2024)

# Se instala las herramientas de mssql-tools para poder ejecutar sqlcmd
RUN ACCEPT_EULA=Y && \
    apt-get update && apt-get install -y \
    mssql-tools18 \
    unixodbc-dev \
    && rm -rf /var/lib/apt/lists/*

USER mssql
