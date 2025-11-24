# **Infraestructura Big Data: Cluster Hadoop & Estrategías De Migración Multi-Herramienta**

Buenas a todos, bienvenido a otro proyecto más de ingeniería de datos, esta vez enfocado a la implementación, configuración y gestión de un ecosistema Hadoop y la aplicación de distintas estrategias de migración de datos hacia el mismo donde observaremos cual es la mejor para cada caso de uso, compensaciones, ventajas y desventajas, entre otros datos de interés.    

> [!TIP]   
> Este proyecto esta enfocado para organizaciones con data warehouses tradicionales que enfrentan limitaciones críticas de escalabilidad cuando los volúmenes de datos superan la capacidad de sistemas relacionales convencionales.     
> La migración hacia entornos Big Data representa un desafío técnico complejo que consume meses de planificación y ejecución, con altos riesgos de interrupción operativa y pérdida de integridad de datos.      
> La falta de estrategias de migración probadas genera incertidumbre en la transición, mientras la carencia de interfaces unificadas limita el acceso a datos distribuidos para equipos de negocio.       
> La dependencia de soluciones propietarias incrementa costos de licenciamiento y reduce flexibilidad arquitectónica, afectando la capacidad de adaptación a nuevas fuentes de datos y casos de uso analítico.   

La idea es migrar los datos generados en otros proyectos al HDFS (Hadoop File System) obteniendo almacenamiento escalable para manejar el crecimiento continuo de datos operativos, permitir procesamiento distribuido para reducir drásticamente los tiempos de consulta en análisis complejos, alta disponibilidad y tolerancia a fallos para garantizar continuidad operativa utilizando distintas estrategias y herramientas de migración como Apache Sqoop, Apache NiFi y BCP (Bulk Copy Program).     
Estos datos almacenados serán consultados a través de Apache Hive y Apache Hue.   
De esta forma podemos consultar todos nuestros datos con consultas parecidas a SQL que serán transformadas por Hive a jobs de MapReduce.  
El cluster hadoop será desplegado a través de un Name Node, tres Data Node, un Node Manager y un Resource Manager.   
Se implementa un gestor para gestionar el ciclo de vida del proyecto, desde creación, migración y destrucción.   

Para profundizar en el contexto empresarial específico y los desafíos técnicos que motivaron este desarrollo, puede consultar la sección de [**Descripción del Proyecto**](#descripción-del-proyecto), donde se presenta un análisis detallado del caso de estudio que fundamenta esta implementación.

> [!TIP]  
> Si es la primera vez que lees alguno de mis proyectos, me presento (caso contrario, puede ir directamente a la [**Tabla De Contenido**](#tabla-de-contenido)).      
> Soy Matías Alvarez, Ingeniero de Datos con experiencia en diseñar e implementar arquitecturas de datos end-to-end.      
> Mi trayectoria abarca desde arquitecturas ETL, Data Warehousing corporativo (CIF, Kimball, Data Vault) hasta plataformas Big Data distribuidas, siempre buscando transformar datos crudos en activos estratégicos con alto impacto medible. También realizo consultorías a pequeñas empresas que quieren empezar a gestionar su infraestructura de datos o mejorar lo ya realizado.   
> No solo he realizado soluciones con enfoque corporativo, también he realizado modelados de datos para juegos móviles y dado clases particulares para materias de programación, donde he guiado a estudiantes no solo hacia la comprensión de conceptos técnicos, sino hacia el autoconocimiento de sus propios procesos de aprendizaje, capacitándolos para alcanzar sus metas académicas y desarrollar una base sólida para su crecimiento profesional continuo.   
>   
> Considero que para entender un poco mejor mis proyectos es importante entender mi filosofía en este mundo de data engineering.   
> Para mí, la ingeniería de datos va más allá de ETLs y transformaciones.    
> Es un ejercicio de creatividad técnica metódica donde cada componente arquitectónico debe cumplir tres principios fundamentales:
> - Resolución Elegante de Problemas:     
>   No se trata solo de mover datos, sino de diseñar soluciones que escalen, se mantengan y evolucionen.    
>   Desafíos de performance, requisitos de latencia, calidad de los datos, entre otros son una oportunidad para innovar dentro de parámetros técnicos sólidos.
> - Linaje como Narrativa:     
>   El recorrido de los datos desde su origen hasta el insight accionable cuenta una historia.    
>   Documento meticulosamente cada transformación porque entiendo que la transparencia en el procesamiento es lo que convierte datos en información confiable.    
> - La Belleza de los Detalles:    
>    Esas pequeñas decisiones que a primera vista parecen insignificantes como una política de caching, una estrategia de indexación, un algoritmo de deduplicación, son las que en conjunto determinan si una arquitectura es meramente funcional o realmente excepcional.
>   
> Otra cosa que te encontrarás en mis proyectos es la forma de realizarlos, notarás que la documentación es tan importante como el código mismo.       
> He navegado por muchos repositorios que se limitaban a ser "un puñado de código" donde eran funcionales técnicamente, pero mudos narrativamente.     
> No revelaban el razonamiento detrás de las decisiones, no explicaban el "por qué" de cada arquitectura, el cómo se resolvieron los desafíos de rendimiento, o el para qué de cada transformación de datos.     
> Me parece paradójico que en una era con herramientas que facilitan más que nunca que "hablemos el mismo idioma técnico", parece que nos estamos alejando del significado detrás del código.     
> Por eso en cada proyecto me esfuerzo por:      
> - Contextualizar el problema de negocio antes de presentar la solución técnica.     
> - Realizar una implementación teórica fundamental relacionado a los temas de interés del proyecto que puede ser al inicio o en la sección especifica de una tecnología.       
>  Para evitar redundancias simplemente se hace una única vez en el proyecto más representativo, y utilizo etiquetas !TIP para referenciarlos cruzadamente, evitando redundancias y garantizando coherencia.    
> - Implementar una tabla de contenido que le permita observar lo realizado en el proyecto y le permita ir a la sección de su interés.     
> - Exponer mi proceso de pensamiento: por qué esta tecnología, por qué este enfoque.
> - Incluir evidencias visuales del funcionamiento para diferentes audiencias porque sé que no todos podrán o querrán clonar y ejecutar el código.     
> - Trazar el linaje completo desde el dato crudo hasta el insight accionable con transparencia y rigor.
> - Mencionar los aciertos, desaciertos, soluciones funcionales antes que elegantes (como excepción) y los desafíos superados.       
>    
> En cada uno de mis proyectos hay una historia de resolución de problemas donde los datos son el protagonista.    
> Siéntete libre de explorar, y ojalá encuentres tanto valor en leer estos proyectos como yo en crearlos.    

> [!IMPORTANT]    
> GitHub presenta limitaciones en la carga de imágenes en READMEs.       
> Esto hace que no se puedan visualizar todas las fotos del proyecto, que son un complemento importante para explicar y desarrollar el mismo.        
> Mi solución fue cargarlas a un servicio de hosting externo y utilizar las URLs para incrustarlas en el README.     
> Esto hace que las imágenes funcionen en su mayoría pero hay algunos pocos casos donde se visualiza con pequeñas porciones de fondos blancos.       
> Para esos casos, puede abrir la imagen en una nueva pestaña.    
> Se deja un link en la parte inferior o superior de la imagen bajo la leyenda "Link Imagen".    
> En el caso que se borraran las imágenes desde el host puede buscar su versión análoga en la carpeta de imágenes/images.
> Véra que la parte final de la URL tiene definido el mismo nombre en la carpeta en cuestión.
>
> Mi recomendación es descargar el proyecto y visualizar el README usando una función de previsualización, por ejemplo en Visual Studio Code puede utilizar CTRL+SHIFT+V o su correspondiente combinación definida, de esta forma podrá visualizar todo el contenido y probar el proyecto.
>   
> Encontrará que en el README tendrá dos versiones de carga de imágenes:        
> - Una comentada que hace referencia a la versión en ./images.     
> - La utilizada que hace referencia a la URL externa de la imagen.         
>     
> Puede utilizar la versión local en caso que la segunda opción falle o no tenga internet.

## **Tabla De Contenido**
- [**Descripción del Proyecto**](#descripción-del-proyecto)
- [**Objetivos del Proyecto**](#objetivos)
- [**Tecnologías**](#tecnologías)
- [**Estructura del Proyecto**](#estructura-del-proyecto)
- [**Credenciales del proyecto**](#credenciales-del-proyecto)
- [**Desafíos**](#desafíos)
  - [**Creación y Configuración de Hadoop**](#desafíos)
  - [**Configuración de Apache HIVE**](#desafíos)
  - [**Configuración de Apache Sqoop**](#desafíos)
  - [**Insertar Datos en Apache HIVE desde Apache NiFi**](#desafíos)
- [**Arquitectura de carpetas**](#arquitectura-de-carpetas)
- [**Scripts del proyecto**](#scripts-del-proyecto)
- [**Modelo Dimensional en SQL Server**](#modelo-dimensional-en-sql-server)
  - [**Tablas de Hechos**](#modelo-dimensional-en-sql-server)
    - [**fact_gastos**](#modelo-dimensional-en-sql-server)
    - [**fact_compras**](#modelo-dimensional-en-sql-server)
    - [**fact_ventas**](#modelo-dimensional-en-sql-server)
  - [**Tablas de Dimensiones**](#modelo-dimensional-en-sql-server)
    - [**dim_clientes**](#modelo-dimensional-en-sql-server)
    - [**dim_empleado**](#modelo-dimensional-en-sql-server)
    - [**dim_producto**](#modelo-dimensional-en-sql-server)
    - [**dim_proveedor**](#modelo-dimensional-en-sql-server)
    - [**dim_sucursal**](#modelo-dimensional-en-sql-server)
    - [**dim_fecha**](#modelo-dimensional-en-sql-server)
- [**Implementación Del Ecosistema**](#implementación-del-ecosistema)
  - [**Implementación De Hadoop**](#implementación-de-hadoop)
    - [**Diseño Del DockerFile**](#implementación-de-hadoop)
    - [**Archivos de configuración**](#archivos-de-configuración)
      - [**Configuración Core (core-site.xml)**](#configuración-core-core-sitexml)
      - [**Configuración HDFS (hdfs-site.xml)**](#configuración-hdfs-hdfs-sitexml)
      - [**Configuración YARN (yarn-site.xml)**](#configuración-yarn-yarn-sitexml)
      - [**Configuración MapReduce (mapred-site.xml)**](#configuración-mapreduce-mapred-sitexml)
    - [**Entrypoint: Iniciando el servicio correspondiente**](#entrypoint-iniciando-el-servicio-correspondiente)
  - [**Implementación De Apache Hive**](#implementación-de-apache-hive)
    - [**Diseño Del DockerFile**](#implementación-de-apache-hive)
    - [**Configuración de Hive (hive-site.xml)**](#configuración-de-hive-hive-sitexml)
    - [**Entrypoint de Hive**](#entrypoint-de-hive)
  - [**Implementación De Sqoop**](#implementación-de-apache-sqoop)
    - [**Diseño Del DockerFile**](#implementación-de-apache-sqoop)
    - [**Dependencias necesarias para Apache Sqoop**](#dependencias-necesarias-para-apache-sqoop)
    - [**Script de Migración (migrate_db.sh)**](#script-de-migración-migrate_dbsh)
  - [**Implementación De Apache NiFi**](#implementación-de-apache-nifi)
  - [**Implementación De Apache Hue**](#implementación-de-apache-hue)
- [**Ecosistema En Funcionamiento**](#ecosistema-en-funcionamiento)
  - [**Apache Hadoop**](#funcionamiento-de-apache-hadoop)
    - [**Java Virtual Machine Process Status (JPS)**](#java-virtual-machine-process-status-jps)
    - [**Namenode**](#funcionamiento-namenode)
    - [**DataNodes**](#funcionamiento-datanode)
    - [**Resourcemanager**](#funcionamiento-resourcemanager)
    - [**NodeManager**](#funcionamiento-nodemanager)
  - [**Apache Hive**](#funcionamiento-apache-hive)
  - [**Apache HUE**](#funcionamiento-apache-hue)
  - [**Apache Sqoop**](#funcionamiento-apache-sqoop)
  - [**Apache Nifi**](#funcionamiento-apache-nifi)
- [**Migraciones**](#migraciones)
  - [**Migración con Apache Sqoop**](#migración-con-apache-sqoop)
  - [**Migración con Apache NiFi**](#migración-con-apache-nifi)
     - [**Grupo de Migración: Dimensión**](#grupo-de-migración-dimensión)
     - [**Metadatos**](#metadatos)
     - [**Grupo de Migración: Hecho**](#grupo-de-migración-hecho)
     - [**Grupo de inserción en HDFS / Apache HIVE**](#grupo-de-inserción-en-hdfs--apache-hive)
     - [**Controladores**](#controladores)
  - [**Migración con BASH**](#migración-con-bash)
- [**Gestor Del Proyecto**](#gestor-del-proyecto)
- [**Cómo Ejecutar el Proyecto**](#cómo-ejecutar-el-proyecto)
  - [**¿Qué hacer si todo falla?**](#qué-hacer-si-todo-falla)
- [**Conclusión**](#conclusión)
- [**Otros Proyectos**](#otros-proyectos)

## **Descripción del Proyecto**

El proyecto se enfoca en "Global Distributors Corp", una organización multinacional cuyo Data Warehouse tradicional había alcanzado límites críticos de escalabilidad después de años de crecimiento sostenido.     
La empresa enfrentaba desafíos operativos severos con su infraestructura de datos existente, donde los tiempos de consulta se habían incrementado exponencialmente, pasando de segundos a horas para reportes analíticos complejos.

La compañía operaba con un Data Warehouse dimensional en SQL Server que gestionaba volúmenes significativos de datos históricos de ventas, compras, inventario y operaciones multicanal.    
El sistema presentaba graves limitaciones de rendimiento durante periodos de alta demanda, con consultas que frecuentemente agotaban los recursos disponibles y afectaban las operaciones transaccionales.    
La incapacidad para procesar datos de manera eficiente impedía la generación de insights oportunos para la toma de decisiones estratégicas.

Los requerimientos empresariales específicos demandan una solución Big Data que incluya capacidad de almacenamiento escalable para manejar el crecimiento continuo de datos operativos, permitir procesamiento distribuido para reducir drásticamente los tiempos de consulta en análisis complejos, y alta disponibilidad y tolerancia a fallos para garantizar continuidad operativa.    
También requieren flexibilidad arquitectónica para incorporar nuevas fuentes de datos estructurados y semi-estructurados, capacidades de análisis avanzado sobre datos históricos completos sin necesidad de muestreo, interfaces accesibles para equipos de negocio con diferentes niveles de expertise técnico, y optimización de costos mediante adopción de tecnologías eficientes.   
Por último desean automatizar todo el proceso.   

La solución implementada consistirá en una migración completa del Data Warehouse corporativo hacia un ecosistema Hadoop distribuido.      

> [!TIP]    
> Para entender el almacén de datos puede leer los proyectos:
> - **Plataforma de Datos Empresarial: Pipeline E2E, ETL Vectorizado, Orquestación Airflow, DW Dimensional y BI**     
> - **Enterprise Data Factory: ETL Automatizado Y Análisis Dimensional**    
>     
> En los dos se implementa, desarrolla y gestiona todo el proceso de ingeniería, arquitectura y modelado de datos para realizar el Data Warehouse de este proyecto, junto a otras soluciones.     
> Los dos proyectos difieren en el enfoque inicial y uso de tecnologías para resolver los problemas pero llegan al mismo punto.  

Se diseñará, configurará e implementará un cluster con Hadoop 3.4.1 configurado con múltiples nodos especializados que brindará disponibilidad, redundancia, tolerancia a fallo y permitirá procesar la información de forma distribuida a través de varios DataNodes.     

> [!NOTE]   
> Para este proyecto utilizaremos el motor de MapReduce.     
> En un tiempo realizaré un proyecto enfocado en los distintos motores que pueden utilizarse con hadoop como Tez, Spark y (naturalmente) MapReduce.   
> Enfocándonos en los casos de usos cada uno, ventajas y desventajas, facilidad de implementación, entre otros datos de interés.       

Para la capa de Data Warehouse distribuido se implementará Apache Hive con metastore en PostgreSQL, manteniendo capacidades SQL sobre los datos distribuidos en HDFS.       
La migración se ejecutará mediante tres estrategias: Apache Sqoop para transferencia batch masiva optimizada, Apache NiFi para orquestación visual con capacidades de transformación en tiempo real, y BCP para transferencias críticas de alto rendimiento.

La capa de acceso y visualización se implementará con Apache Hue, proporcionando una interfaz unificada que permite a equipos de negocio realizar análisis de forma autónoma sin dependencia de especialistas técnicos.       
Se desplegará todos los servicios a través de Docker para optimizar los tiempos de despliegue a la vez que se utiliza un CLI realizado en Bash para gestionar todo el ciclo de vida desde construcción, configuración y migración.     

> [!IMPORTANT]   
> A diferencia de otros proyectos para la implementación del cluster hadoop, hive y sqoop no se utilizarán imágenes docker oficiales o de terceros.   
> Toda la implementación será implementada a través del uso de los binarios oficiales y la configuración de los distintos archivos necesarios para poder interactuar con los mismos.   
> Para el caso de MSSQL, Hue y NiFi si se utilizarán sus imágenes oficiales. 

## **Objetivos**
- **Desarrollo del Cluster Hadoop Pseudo-Distribuido**
  - **Implementar Apache Hadoop 3.4.1** desde los binarios oficiales en configuración pseudo-distribuida.
  - **Configurar y desplegar** los componentes del cluster:.
    - 1 NameNode como coordinador maestro.
    - 3 DataNodes para almacenamiento distribuido.
    - 1 ResourceManager para gestión de recursos.
    - 1 NodeManager para ejecución de tareas.
  - **Garantizar alta disponibilidad y tolerancia a fallos** mediante replicación triple de datos.
  - **Configurar YARN y MapReduce** para ejecución distribuida de procesos.

- **Implementación de Apache Hive con Metastore en PostgreSQL**
  - **Desplegar Apache Hive 3.1.3** desde binarios oficiales.
  - **Configurar el metastore** en PostgreSQL 17.5 para gestión de metadatos.
  - **Establecer la integración** entre Hive y HDFS para consultas SQL sobre datos distribuidos.
  - **Implementar HiveServer2** para proporcionar interfaz JDBC/ODBC.

- **Desarrollo de Estrategias de Migración Multi-herramienta**
  - **Implementar Apache Sqoop 1.4.7** para migración masiva mediante MapReduce.
  - **Implementar Apache NiFi 1.27** para orquestación visual de flujos de migración.
    - **Configuración**
    - **Creación del flujo**
    - **Automatización de carga del template**
  - **Desarrollar scripts** 
    - **Bash** utilizando Bulk Copy Program (BCP) para transferencia eficiente.

- **Configuración de Herramientas de Visualización y Monitoreo**
  - **Implementar Apache Hue 4.11.0** como interfaz web unificada.
  - **Configurar pgAdmin4** para administración del metastore de PostgreSQL.
  - **Establecer paneles de monitoreo** para HDFS, YARN y servicios del cluster.

- **Automatización y Gestión del Ciclo de Vida**
  - **Desarrollar un gestor integral** en Bash para todo el ciclo del proyecto.
  - **Implementar sistema de configuración** centralizado mediante archivo conf.dat.
  - **Automatizar despliegue y configuración** de todos los componentes.
  - **Gestionar estados de migración** para evitar re-procesamientos.

- **Garantías de Calidad y Robustez**
  - **Asegurar integridad de datos** durante todo el proceso de migración.
  - **Implementar manejo de errores** y reintentos automáticos.
  - **Configurar permisos y seguridad** multi-usuario sin Kerberos.
  - **Validar consistencia** entre metadatos de Hive y datos en HDFS.

- **Optimización de Rendimiento**
  - **Configurar parámetros de memoria** para MapReduce (4GB Map, 8GB Reduce), nifi, etc.
  - **Establecer límites de recursos** en YARN (8GB por NodeManager).
  - **Optimizar transferencias** mediante paralelización con Sqoop.
  - **Configurar balanceador** de cluster con threshold del 10%.

- **Documentación y Operacionalización**
  - **Documentar procedimientos** de instalación, configuración y operación.
  - **Proveer scripts de verificación** del estado del ecosistema.
  - **Establecer procedimientos** de monitoreo y mantenimiento.
  - **Documentar lecciones aprendidas** y soluciones a desafíos técnicos.

## **Tecnologías**

- **Ecosistema Hadoop**
  - **Apache Hadoop (3.4.1)**
  - **Apache Hive (3.1.3)**
    - **Metastore**:
      - **PostgreSQL (17.5)**
      - **pgAdmin 4 (9.0)**
  - **Apache Sqoop (1.4.7)**
  - **Apache Nifi (1.27)**
  - **Apache Hue (4.11.0)**
- **SQL Server 2022**
- **Bash (5.2.21)**
- **Docker (28.2.2)**

## **Estructura del Proyecto**

El proyecto está estructurado de manera modular y flexible, utilizando contenedores Docker para cada uno de los componentes principales del ecosistema.    

Los contenedores están configurados para interactuar entre sí de manera eficiente, simulando un entorno pseudo distribuido con los siguientes elementos clave:
- **Ecosistema Hadoop**
    - **Apache Hadoop (3.4.1)**: El sistema distribuido para el almacenamiento y procesamiento de datos. El mismo contendrá:
        - **1 NameNode**: Que es el coordinador del clúster de Hadoop. Es el nodo maestro.
        - **3 DataNodes**: Nodos de almacenamiento distribuidos. Son los nodos esclavos.
        - **1 ResourceManager**: Se encarga de la gestión de recursos.
        - **1 NodeManager**: Se encarga de administrar los contenedores y recursos en nodos individuales en YARN.
    - **Apache Hive (3.1.3)**:   
      Base de datos SQL distribuida sobre Hadoop, utilizada para consultar los datos migrados y realizar análisis sobre ellos.   
      El metastore está configurado en PostgreSQL 17.5.   
    - **Apache Hue (4.11.0)**:    
      Interfaz gráfica de usuario (GUI) que permite la visualización y administración de Hive y otros componentes de Hadoop, facilitando el acceso y análisis de datos para los usuarios.
    - **Apache Sqoop (1.4.7)**:    
      Herramienta de transferencia de datos para mover grandes volúmenes de datos entre SQL Server y Hadoop.    
      Se utiliza para importar tablas del modelo dimensional de MSSQL hacia Apache Hive.
    - **Apache Nifi (1.27)**:   
      Herramienta de integración y automatización de flujos de datos.    
      Se utiliza para orquestar la migración de datos entre MSSQL y Hive a través de un flujo de trabajo visual, flexible y automatizado.
- **pgAdmin4**: Interfaz gráfica para administrar la base de datos PostgreSQL que gestiona el metastore de Hive.
- **Docker**: Todos los componentes están desplegados en contenedores Docker, lo que permite un entorno aislado y fácil de escalar.

## **Credenciales del proyecto**
Si desea interactuar con cualquier parte del proyecto, aquí encontrará todas las credenciales necesarias:   

- **SQL Server**:  
  - (A)  usuario: **sa** , contraseña: **Sqlserver2024)** , privilegios: todos.  
  - (B) usuario: **migrar_modelo** , contraseña: **migr4r_mod3lo_p4ssw0rd.** , privilegios: Consultar solo las tablas del modelo dimensional de la base de datos "proyecto_matias_alvarez".  
  - (C) usuario: **dashboard** , contraseña:**D4shBoard)2024** , privilegios: únicamente consultas a las tablas del modelo dimensional (dimensiones y hechos) de la base de datos "proyecto_matias_alvarez".  
- **Apache NiFi**:   
    - (A) usuario: **nifi** , contraseña: **nifinifinifi**.  
- **Apache Hadoop**:  
  En este proyecto no se utilizará kerberos por lo tanto se configuró para que pueda interactuar con ciertos usuarios.  
  Estos son:  
  - (A) **hadoop**
  - (B) **hive**
  - (C) **hue**  

> [!IMPORTANT]      
> En ciertos casos en el contenedor de otros servicios debe utilizarse el usuario **hadoop** para interactuar con el HDFS y HIVE.  
> El usuario **hadoop** siempre será creado en los Dockerfiles.
<!-- > Por ejemplo, al utilizar el script python para migrar los datos.    -->

- **Apache Hive**:  
  - (A)  Usuario: **hadoop** , Contraseña: **hadoop**  

> [!TIP]   
> Esto es necesario para interactuar con beeline:    
> beeline -u jdbc:hive2://localhost:10000 -n hadoop -p hadoop    

- **Apache Hue**:  
  - (A) Usuario: **hadoop** , Contraseña: **hadoop**   

> [!IMPORTANT]    
> Estas credenciales deberá proveerse en su primer inicio a la WebUI.   
> Caso contrario generará error de privilegios al intentar interactuar con HIVE.   

- **PostgresSQL**:
    - Base de Datos:**metastore**
    - Usuario:**hiveuser**
    - Contraseña:**hivepassword**

- **PgAdmin4**:
    - Usuario:**matias_alvarez@dataengineer.com**
    - Contraseña:**pgadmin**

## **Desafíos** 
A continuación se enumeran algunos de los desafíos obtenidos a lo largo del proyecto.   

- **Creación y Configuración de Hadoop**:     
  El plan inicial del proyecto era utilizar las imágenes oficiales de Apache y configurarlas según mis necesidades, agilizando el proceso.    
  Sin embargo, al intentar utilizarlas, me encontré con que el OS de las imágenes de Hadoop era CENT 7, el cual ya fue descontinuado, lo que generaba errores al intentar instalar cualquier tipo de paquete.   
  Incluso después de actualizar los mirrors, solo podía descargar algunos paquetes, lo que dificulta la instalación de otros componentes necesarios.    
  Dado esto, decidí montar el ecosistema completo desde los binarios en un entorno pseudo-distribuido, lo que se convirtió en una excelente oportunidad para profundizar y aprender en el proceso.    
  Como es común en las tecnologías de Apache, Hadoop tiene una gran cantidad de configuraciones y detalles a tener en cuenta.    
  Si no te adhieres estrictamente a la documentación y al proceso de prueba y error, no lograrás hacer funcionar correctamente cada uno de sus servicios.    
  En particular, no es lo mismo trabajar en modo "single node", que en modo "pseudo-distribuido" o "cluster".    
  Cada uno de estos modos requiere configuraciones específicas y atención al detalle para que todo funcione de manera óptima.
  Entre los principales problemas que encontré, destacan los siguientes:
  - Lograr que todos los servicios se comunicasen entre sí.   
    Por ejemplo, asegurar que Apache Hue pudiera leer y escribir en una base de datos en Apache Hive, la cual a su vez accede a los servicios de DataNode en Hadoop.    
    Cabe recordar que Apache Hive no almacena datos directamente, sino que guarda "metadatos" sobre las tablas, como su esquema y su ubicación física en el HDFS.
  - Conseguir que YARN y MapReduce funcionaran correctamente.    
    En ocasiones, los trabajos solo se ejecutaban parcialmente (un 50%), lo que imposibilitaba la ejecución completa de los procesos.   
  - La ausencia de directorios específicos generaba errores que impedían el inicio de Hadoop.
  - Los problemas de permisos en HDFS dificultaron que los diferentes servicios pudieran escribir o leer los datos.

- **Configuración de Apache HIVE**  
  En general, la configuración de Apache Hive no presentó mayores complicaciones.    
  La configuración del metastore en PostgreSQL y el archivo hive-core.xml fueron procesos sencillos.   
  Sin embargo, encontré un inconveniente al interactuar con el comando beeline.    
  En algunos casos, la sesión se iniciaba correctamente, pero otras veces arrojaba un error.    
  Esto se soluciona configurando a Hive para iniciarlo como el usuario hadoop. 

- **Configuración de Apache Sqoop**:  
  La configuración básica de Apache Sqoop es bastante sencilla en términos de archivos de configuración.       
  Sin embargo, al principio, no lograba hacerlo funcionar correctamente.    
  Esto se debe a que es necesario que existan las carpetas de Hadoop y Hive dentro del contenedor para que algunos archivos necesarios estuvieran disponibles.   
  Posteriormente, enfrenté problemas con los comandos utilizados para iniciar la migración.    
  Aunque la documentación de Sqoop es bastante clara en cuanto a los comandos de uso, tuve dificultades específicas con la integración con MSSQL.    
  Además, una vez conseguí que la conexión fuera exitosa, me encontré con errores al generar los archivos .jar para cada tabla.    
  Este problema se soluciona especificando algunos argumentos adicionales al comando de Sqoop.
  Finalmente, también encontré problemas al intentar almacenar los datos en Hive y en HDFS debido a cuestiones de permisos.     

- **Insertar Datos en Apache HIVE desde Apache NiFi**:  
  Las versiones actuales de Apache NiFi eliminaron los procesadores encargados de la comunicación/inserción de datos a hive (HiveQL, PutHiveStreaming, etc).    
  Por ende encontré dos soluciones, donde una fue la que me generó más oportunidades de aprendizaje.    
  La primera solución, más sencilla y utilizada fue utilizar el procesador PutHDFS y almacenar el FLOWFILE encargado en su correspondiente carpeta (esto se logra inicialmente almacenando el metadato \${tabla} en cada flowfile que especifica a donde se debe almacenar, haciendo que en la propiedad "directory" del procesador se tenga lo siguiente: /user/hive/warehouse/proyecto_matias_alvarez_nifi_to_hive.db/\${TABLA}), dado que el metastore tiene almacenado la ubicación de donde se almacena cada tabla entonces al realizar la carga exitosa ya se puede observar los datos almacenados en Hive (desde Apache HUE).     
  La otra solución fue utilizar el procesador "ExecuteSQL" y configurar un controlador DBCPConnectionPool para HIVE, donde obtuve problemas al intentar obtener el JDBC completo para la interacción con el mismo, esto sucede ya que el JDBC "hive-jdbc-3.1.3.jar" no es suficiente, debe pasarse un conjunto de librerías para que este funcione, mi idea inicial fue utilizar el controlador "hive-jdbc-3.1.3-standalone.jar" que trae todo lo necesario pero esto generaba errores fatales en NiFi haciendo que se cerrara apenas se iniciara el servicio.     
  Para encontrar esta solución tuve que ir depurando error por error y encontrar las librerías necesarias hasta lograr generar la conexión exitosa entre Apache Nifi y Apache Hive.     
  Como aprendí de los demás casos, también se tuvo que dar permisos a la carpeta del HDFS de la base de datos pero esta vez para apache nifi.     

## **Arquitectura De Carpetas**
``` bash
.
├── ejecutar_proyecto.sh # Gestor del proyecto
├── conf.dat # Archivo de configuración necesario para el gestor
├── paso_0_descargar_binarios.sh # Descarga los binarios y los extrae en /data/{hive,hadoop}/bin
├── data
│   ├── hadoop
│   │   ├── bin # Binario
│   │   ├── config # Archivos de configuración
│   │   └── scripts
│   │       ├── actualizar_version.sh # Actualiza clusterID en Datanodes (obsoleto, problema resuelto)
│   │       └── entrypoint.sh # Inicia servicios Hadoop (Namenode, Datanode, ResourceManager, NodeManager)
│   ├── hive
│   │   ├── bin 
│   │   ├── config 
│   │   ├── scripts
│   │   │   ├── bash
│   │   │   │   └── entrypoint.sh # Inicia Hive Metastore y HiveServer2
│   │   │   └── hql
│   │   │       ├── crear_db.hql # Crea las bases de datos
│   │   │       ├── crear_tablas.hql # Crea las tablas en todas las bases de datos Hive
│   │   │       └── migrar_tablas_bcp_to_hive.hql # Migra datos BCP a tablas Hive correspondientes
│   │   └── utils
│   ├── hue
│   │   └── config
│   ├── nifi
│   │   ├── lib
│   │   └── template
│   │       └── cargar_template.sh # Carga el template en el canvas 
│   ├── others
│   │   └── bash
│   │       ├── data
│   │       └── scripts
│   │           └── migrate_bcp_to_hive.sh # Descarga tablas via BCP y las carga a Hive
│   ├── sql_server
│   │   ├── dataset
│   │   └── scripts
│   │       ├── bash
│   │       │   ├── cargar_script.sh # Ejecuta los scripts SQL en orden secuencial
│   │       │   └── procesar_y_cargar_modelo_dimensional.sh # Procesa y carga modelo dimensional completo
│   │       └── sql
│   │           ├── 0_DB.sql # Creación de la base de datos
│   │           ├── 1_DDL.sql # Definición de las tablas
│   │           ├── 2_Usuarios_y_Roles.sql # Gestión de usuarios y roles
│   │           ├── 3_Funciones_y_Procedimientos.sql # Creación de funciones y procedimientos almacenados
│   │           ├── 4_Triggers.sql #  Creación de los Triggers 
│   │           ├── 5_Transformacion_Datos_tablas_temporales.sql # Transformación de datos
│   │           └── 6_Carga_a_Modelo_Dimensional.sql # Carga al modelo dimensional
│   └── sqoop
│       ├── bin
│       └── scripts
│           └── migrate_db.sh # Migra tablas de SQL Server a Hive usando Sqoop
└── dockerfiles # Define los Dockerfile de cada servicio
    ├── hadoop
    ├── hive
    ├── nifi
    ├── sql_server
    └── sqoop
```

## **Modelo Dimensional en SQL Server**
Para realizar la migración utilizaremos un modelo dimensional curado y procesado realizado en otro proyecto.   
El mismo se organiza en un Esquema en Estrella es decir que las tablas de hechos visualmente estarán rodeadas de tablas de dimensiones.    
Se utiliza una estrategia SCD de tipo 2 para gestionar los cambios en las dimensiones.   

> [!IMPORTANT]   
> Voy a realizar un pequeño resumen de las tablas pero si le interesa aprender o observar el modelado desde las toma de decisiones, diseño e implementación por favor diríjase a los proyectos:  
> 
> - **Enterprise Data Factory: ETL Automatizado Y Análisis Dimensional**:   
> Muestra el flujo completo de ETL (ANSI SQL, PathRecord, Groovy, Jolt, expresiones nifi, etc) y de integración de datos utilizando Apache Nifi.    
> - **Plataforma de Datos Empresarial: Pipeline E2E, ETL Vectorizado, Orquestación Airflow, DW Dimensional y BI**:     
>Presenta el proceso ETL implementado en Python con Airflow, junto con pruebas unitarias para asegurar la calidad del flujo de trabajo.      
> 
> En  los dos casos se almacena en un modelo dimensional que pasa previamente por un área de preparación donde se finiquitan los últimos detalles.
> - **Arquitecturas y Modelado de Datos para Data Warehouse**:   
> Donde se exploran las diferentes arquitecturas y modelos de datos modernos para crear y gestionar almacenes de datos.    
> El proyecto utiliza el mismo conjunto de datos de este proyecto en todas las arquitecturas y modelos, lo que permite observar cómo varían las soluciones en función de las necesidades y tecnologías empleadas.   
> Este proyecto contiene los mejores patrones de diseño para cada tipo de modelado, notará cambios importantes en relación a los otros dos proyectos.  

- **Tablas de Hechos**
  - **fact_gastos**: Almacena los registros de gastos (no relacionados a productos) de las distintas sucursales: Contiene enlaces a las dimensiones de fecha: Contiene sucursal y tipo de gasto.
  - **fact_compras**: Contiene registros de compras (de productos) para las sucursales, vinculados con dimensiones de fecha, producto, y proveedor.
  - **fact_ventas**: Registra todas las ventas realizadas (de productos), incluyendo detalles de cliente, canal de venta, empleado y sucursal y fechas de venta y entrega.

- **Tablas de Dimensiones**
  - **dim_clientes**: Detalles de cada cliente.
  - **dim_empleado**: Información de los empleados.
  - **dim_producto**: Datos de los productos.
  - **dim_proveedor**: Información sobre los proveedores.
  - **dim_sucursal**: Datos de cada sucursal.
  - **dim_fecha**: Estructura temporal con detalles de fechas que permite realizar análisis por día, mes, trimestre, etc.

> [!TIP]     
> Cada tabla de dimensión (a excepción de Dim_Fecha) incluye un sistema de control de cambios de tipo SCD 2.     
> De esta forma se permite realizar un seguimiento de los cambios históricos en los datos.   

> [!IMPORTANT]     
> Para que este proyecto tenga sentido asumimos que el modelo de datos cumple con los requisitos mínimos para realizar una migración a un entorno big data.   

## **Implementación Del Ecosistema**

### **Implementación De Hadoop**

El cluster Hadoop sigue una arquitectura maestro-esclavo distribuida, compuesta por seis componentes principales que trabajan en conjunto para proporcionar almacenamiento y procesamiento escalable de grandes volúmenes de datos.   
El despliegue, configuración y gestión realizada permitirán tener alta disponibilidad, tolerancia a fallo y redundancia mediante replicación (triple), gestión eficiente de recursos con YARN, persistencia robusta de datos y seguridad para entorno multi-usuario.

Servirá como base para la capa de data warehouse implementada con Hive y las herramientas de migración con Sqoop y NiFi, formando un ecosistema completo.

Los componentes son los siguientes:    
- **NameNode**: Nodo maestro del HDFS (1 instancia).
- **DataNodes**: Nodos de almacenamiento (3 instancias).  
- **ResourceManager**: Gestor de recursos YARN (1 instancia).
- **NodeManager**: Ejecutor de tareas YARN (1 instancia).

Todos los servicios se crean bajo el mismo Dockerfile y son ejecutados a través del entrypoint.sh.   

> [!TIP]    
> Para simplificar el entrypoint el mismo utiliza el hostname para decidir que servicio específico desplegar.     

La implementación de la imagen sigue un conjunto de pasos que permiten desplegar hadoop de forma correcta y sin problema.   
La imagen base es ubuntu 22.04, inicialmente el proyecto funcionaba con la versión 20.04 pero dado que ya terminó su ciclo de vida empieza a suceder lo mismo que con CENT 7.   
Esto significa que se empieza a dar de baja los mirrors y empiezan a fallar las distintas necesidades o dependencias.    
Para evitar tener problemas se actualizó la imagen base del proyecto a 22.04.   

> [!IMPORTANT]   
> Si bien se puede cambiar la dirección de los espejos a un nuevo link no necesariamente esto soluciona los problemas.   
> En el caso de CENT 7 había dependencias o soluciones que no podía satisfacer.      
>   
> Tenga en cuenta que con esta solución el problema volverá a ocurrir cuando se acabe el ciclo de vida de esta versión.   

``` dockerfile
FROM ubuntu:22.04
ENV DEBIAN_FRONTEND=noninteractive

# Se instalan las necesidades
RUN apt-get update -y && apt-get upgrade -y && \
    apt-get install -y openjdk-8-jdk wget ssh rsync  \
                       sudo nano ufw iptables python3 \
                       python3-pip python3-dev && \
    apt-get clean
```

En este punto es importante:
- **Java 8**: Versión compatible y estable con Hadoop 3.4.1
- **SSH y rsync**: Comunicación segura entre nodos del cluster.
- **Utilidades**
    - **Firewall**: ufw y iptables.

> [!TIP]   
> Tenga en cuenta que dependiendo de la versión de ubuntu instalada puede tener una versión distinta de python.   
> Por ejemplo:   
> - ubuntu 20.04: Python 3.8
> - ubuntu 22.04: Python 3.10   
> No es un detalle menor ya que hay ciertas dependencias que no funcionan con una versión exacta de python.     

Para trabajar de forma más cómoda al inicio se instala nano para interactuar y probar las distintas propiedades.

Una vez resueltas estas primeras necesidades se debe crear y configurar un usuario.    
Para mi caso, simplemente elegí el nombre "hadoop" para usuario y contraseña.  

``` dockerfile
RUN useradd -m hadoop && usermod -aG sudo hadoop
ENV HADOOP_USER_NAME=hadoop
ENV HDFS_NAMENODE_USER=hadoop
ENV HDFS_DATANODE_USER=hadoop
ENV HDFS_SECONDARYNAMENODE_USER=hadoop
```

De esta forma obtengo las siguientes ventajas:
- Usuario dedicado para operaciones del cluster.
- Privilegios sudo controlados para operaciones administrativas.
- Variables de entorno para identidad consistente.

Para utilizar hadoop nos basamos en el binario oficial propuesto por Apache Hadoop.   

> [!NOTE]   
> La url es: https://dlcdn.apache.org/hadoop/common/hadoop-3.4.1/hadoop-3.4.1.tar.gz

Mi idea para evitar el repositorio que pesará mucho fue que el usuario al momento de probar e instalar el proyecto deba descargar previamente los binarios.   

> [!TIP]   
> De este apartado se encarga el script "paso_0_descargar_binarios.sh".      
>
> Cuando lo ejecute verá algo como lo siguiente:   
> <p align="center">  <img s$rc="./images/ejemplo_paso_0_descargando_hadoop_1.png" width="auto" height="auto"> </p>   
> <p align="center">  <img src="https://i.ibb.co/DHrBKNJN/ejemplo-paso-0-descargando-hadoop-1.png" width="auto" height="auto"> </p>   
>
> [Link Imagen](https://i.ibb.co/DHrBKNJN/ejemplo-paso-0-descargando-hadoop-1.png)   
>   
> <p align="center">  <img s$rc="./images/ejemplo_paso_0_descargando_hadoop_2.png" width="auto" height="auto"> </p>   
> <p align="center">  <img src="https://i.ibb.co/bg58JZp6/ejemplo-paso-0-descargando-hadoop-2.png" width="auto" height="auto"> </p>   
>
> [Link Imagen](https://i.ibb.co/bg58JZp6/ejemplo-paso-0-descargando-hadoop-2.png)   
>   
> Luego se descarga Hive y paso siguiente extraerá los dos binarios en la carpeta "bin" de cada servicio.      
> Si el script no funciona o se cambiaron las URLs, cuando descargue manualmente los binarios y los almacene en la carpeta bin de su servicio utilice los nombres definidos en los dockerfile de sqoop, hadoop y hive.     

Inicialmente se realizaba lo siguiente:

``` dockerfile
# Se copiaba el binario al contenedor
COPY ./data/hadoop/bin/hadoop-3.4.1.tar.gz /home/hadoop/

# Se extrae
RUN tar -xvzf /home/hadoop/hadoop-3.4.1.tar.gz

# Se mueve lo extraído a la carpeta /usr/local/hadoop
RUN mv /home/hadoop/hadoop-3.4.1 /usr/local/hadoop
```

Si bien esto funciona genera tiempo de espera innecesario.     
Actualmente se realiza la extracción directamente en la carpeta host y luego se carga directamente a /usr/local/hadoop.   
De esta forma nos ahorramos un poco de tiempo de creación, es decir, si bien al momento de descomprimirlo vamos a tener una carpeta final un poco más pesada, ahora no tenemos que gastar el tiempo de cargar hadoop-3.4.1.tar.gz al contendor, descomprimirlo y moverla, que lleva más tiempo que cargar la carpeta descomprimida directamente.   

``` dockerfile
# Se carga la carpeta directamente
COPY /data/hadoop/bin/hadoop-3.4.1 /usr/local/hadoop/
```

Si observamos la carpeta de hadoop tendremos algo como esto:  
``` bash
/usr/local/hadoop/
├── bin/           # Comandos ejecutables
├── sbin/          # Scripts administrativos  
├── etc/hadoop/    # Configuraciones
├── lib/           # Bibliotecas
└── logs/          # Archivos de registro
```

Para poder ejecutar las distintas necesidades debemos definir una cierta cantidad de variables de entornos críticas.   
En caso de no hacerlo no podremos ejecutar ningún servicio o utilidad específica de hadoop.   

``` bash
JAVA_HOME=/usr/lib/jvm/java-8-openjdk-amd64 # Ruta del JDK
HADOOP_HOME=/usr/local/hadoop # Directorio raíz de Hadoop
HADOOP_INSTALL=\$HADOOP_HOME
HADOOP_MAPRED_HOME=\$HADOOP_HOME # Configuración MapReduce
HADOOP_COMMON_HOME=\$HADOOP_HOME
HADOOP_HDFS_HOME=\$HADOOP_HOME
HADOOP_YARN_HOME=\$HADOOP_HOME
HADOOP_COMMON_LIB_NATIVE_DIR=\$HADOOP_HOME/lib/native
PATH=\$PATH:\$HADOOP_HOME/sbin:\$HADOOP_HOME/bin # Inclusión de binarios Hadoop
HADOOP_OPTS=\"-Djava.library.path=\$HADOOP_HOME/lib/native\"
HADOOP_LOG_DIR=\$HADOOP_HOME/logs
HADOOP_NAMENODE_FORMATEADO=0 # Variable de entorno propia para dejar constancia que el NameNode fue formateado.
                             # Quedó despreciado ante otras soluciones, como verá en el entrypoint.sh
``` 

El paso siguiente es la configuración del sistema de archivos HDFS.
Se crea una carpeta con el nombre que queramos, en mi caso "hadoopdata" que debe contener una carpeta para el NameNode (donde almacena los metadatos) y para los DataNodes (bloques de datos por cada uno de ellos).  
En mi caso la definí de la siguiente manera:

``` dockerfile
RUN mkdir -p /usr/local/hadoop/hadoopdata/hdfs/namenode && mkdir /usr/local/hadoop/hadoopdata/hdfs/datanode && \
    chown -R hadoop:hadoop /usr/local/hadoop/hadoopdata/hdfs

## No se puede realizar la siguiente acción:
# RUN mkdir -p /usr/local/hadoop/hadoopdata/hdfs/{namenode,datanode} && \
#     chown -R hadoop:hadoop /usr/local/hadoop/hadoopdata/hdfs
# Si bien esto funciona en bash al realizarlo en un Dockerfile lo más probable es que cree la carpeta "{namenode,datanode}"
# En vez de crear las carpetas hijas namenode y datanode en hadoop.
```

> [!IMPORTANT]   
> Es importante hacer propietario de las carpetas a hadoop.   
> Caso contrario, es posible que encuentre problemas en algún momento.

A partir de ahora nos toca cargar los archivos de configuración.   
Se provee los mismos para evitar tener que modificar los archivos desde adentro del contenedor.  
``` dockerfile
COPY ./data/hadoop/config/core-site.xml \
     ./data/hadoop/config/hdfs-site.xml \
     ./data/hadoop/config/yarn-site.xml \
     ./data/hadoop/config/mapred-site.xml \
     ./data/hadoop/config/hadoop-env.sh \
     /usr/local/hadoop/etc/hadoop/
``` 

> [!TIP]   
> En las siguientes líneas se explicará las configuraciones realizadas.     

Para finalizar el Dockerfile solo nos queda definir algunas necesidades: 

``` dockerfile

# Se crea una carpeta para los scripts y los logs
RUN mkdir -p /home/hadoop/scripts && mkdir -p /usr/local/hadoop/logs/

# NOTA: Se almacena tambien entrypoint aunque este se carga en /entrypoint.sh
COPY ./data/hadoop/scripts/ /home/hadoop/scripts
RUN chmod +x /home/hadoop/scripts/*


# Privilegios a hadoop para ciertas carpetas de interés
RUN chown -R hadoop:hadoop \
    /usr/local/hadoop/logs/ \
    /home/hadoop/ && \
    chown hadoop:hadoop /usr/local/hadoop/etc/hadoop/

# Exponemos algunos puertos, algunos realmente no hace falta porque se realizan en docker-compose.yml 
EXPOSE 22 9870 9864 9000 

# Se vuelve a copiar el script entrypoint
COPY ./data/hadoop/scripts/entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

# Se establece como archivo de inicio al momento de iniciarse el contenedor
ENTRYPOINT ["/entrypoint.sh"]

``` 

> [!NOTE]   
> Inicialmente se cambiaba el privilegio de forma recursiva a toda la carpeta /usr/local/hadoop.     
> A través de : RUN chown -R hadoop:hadoop /usr/local/hadoop/    
> Esto hacía que se aumentara un montón los tiempos de creación de los contenedores, además de crear posibles problemas/brechas de seguridad.  

### **Archivos de configuración**
Para que nuestro entorno Hadoop funcione debemos realizar la correcta configuración para nuestro caso de uso en los distintos archivos de "/usr/local/hadoop/etc/hadoop/".  

- **core-site.xml**: Define el sistema de archivos por defecto y configuración global del cluster.
- **hdfs-site.xml**: Configura el HDFS, replicación, directorios de datos namenode/datanode y ajustes de red.
- **yarn-site.xml**: Configura YARN para el ResourceManager y recursos de memoria para NodeManager.
- **mapred-site.xml**: Configura MapReduce para ejecutar en YARN con memoria asignada a tareas Map/Reduce.
- **hadoop-env.sh**: Establece variables de entorno como JAVA_HOME y opciones JVM para todos los servicios Hadoop.

#### **Configuración Core (core-site.xml)**
```xml
<configuration>
    <property>
        <name>fs.defaultFS</name>
        <value>hdfs://namenode:9000</value>
        <description>Define el sistema de archivos por defecto para Hadoop.   
        Especifica que el NameNode está disponible en el host 'namenode' puerto 9000, 
        estableciendo la dirección base para todas las operaciones HDFS.</description>
    </property>

    <property>
        <name>hadoop.proxyuser.hadoop.hosts</name>
        <value>*</value>
        <description>Permite al usuario 'hadoop' actuar como proxy desde cualquier host.   
        Habilita la suplantación de identidad para operaciones que requieren ejecutar 
        tareas en nombre de otros usuarios en el cluster.</description>
    </property>

    <property>
        <name>hadoop.proxyuser.hadoop.groups</name>
        <value>*</value>
        <description>Autoriza al usuario 'hadoop' a suplantar a usuarios de cualquier grupo.  
        Facilita la ejecución de jobs y operaciones que requieren acceso a múltiples grupos de usuarios.</description>
    </property>

    <property>
        <name>hadoop.proxyuser.hue.hosts</name>
        <value>*</value>
        <description>Configura HUE como usuario proxy desde cualquier host.  
        Permite a la interfaz web de HUE ejecutar operaciones en el cluster en nombre de los usuarios.</description>
    </property>

    <property>
        <name>hadoop.proxyuser.hue.groups</name>
        <value>*</value>
        <description>Habilita a HUE para suplantar usuarios de cualquier grupo.  
        Esencial para que la interfaz web pueda realizar operaciones HDFS y YARN para diferentes usuarios.</description>
    </property>

    <property>
        <name>hadoop.proxyuser.hive.hosts</name>
        <value>*</value>
        <description>Permite a Hive actuar como usuario proxy desde cualquier host.  
        Necesario para que Hive pueda ejecutar consultas y operaciones MapReduce en el cluster.</description>
    </property>

    <property>
        <name>hadoop.proxyuser.hive.groups</name>
        <value>*</value>
        <description>Autoriza a Hive a suplantar usuarios de cualquier grupo.  
        Fundamental para la ejecución de consultas SQL que se transforman en jobs MapReduce/Tez.</description>
    </property>
</configuration>
```

Con estas propiedades definimos el sistema de archivos por defecto (hdfs://namenode:9000), y el proxy de usuarios y grupos que pueden interactuar (Hadoop, HUE, Hive).   

> [!IMPORTANT]    
> Esto último es necesario ya que no utilizamos Kerberos para la autentificación.    

#### **Configuración HDFS (hdfs-site.xml)**
```xml
<configuration>
    <property>
        <name>dfs.replication</name>
        <value>3</value>
        <description>Establece el factor de replicación por defecto para los bloques de datos en HDFS.  
         Un valor de 3 significa que cada bloque se almacena en 3 DataNodes diferentes,   
         proporcionando tolerancia a fallos y alta disponibilidad.</description>
    </property>
    
    <property>
        <name>dfs.namenode.name.dir</name>
        <value>file:///usr/local/hadoop/hadoopdata/hdfs/namenode</value>
        <description>Define el directorio local donde el NameNode almacena los   
        metadatos del sistema de archivos (imagen FS y edit logs).   
        Contiene información crítica sobre la estructura del filesystem HDFS.</description>
    </property>
    
    <property>
        <name>dfs.datanode.data.dir</name>
        <value>file:///usr/local/hadoop/hadoopdata/hdfs/datanode</value>
        <description>Especifica el directorio local donde los DataNodes almacenan los bloques de datos reales.     
        Cada DataNode guarda aquí los bloques asignados por el NameNode.</description>
    </property>

    <property>
        <name>dfs.namenode.datanode.registration.ip-hostname-check</name>
        <value>false</value>
        <description>Desactiva la verificación estricta de coincidencia entre IP y   
        hostname durante el registro de DataNodes.   
        Esencial en entornos Docker donde los contenedores tienen IPs dinámicas y resolución DNS interna.</description>
    </property>

    <property>
        <name>dfs.webhdfs.enabled</name>
        <value>true</value>
        <description>Habilita WebHDFS, la API REST HTTP para operaciones HDFS.   
        Permite acceso via HTTP/HTTPS a los datos,   
        necesario para herramientas como HUE, NiFi y clientes REST.</description>
    </property>
</configuration>
```

Con estas configuraciones definimos la cantidad de copias/replicas que debe contener cada bloque, los directorios para almacenar la metadata (NameNode) y los bloques de datos (DataNodes), la activación de la web y una solución que puede ser útil o no que es la desactivación de la verificación de hostname durante el registro de los DataNodes.   
Hay casos que al utilizar docker el no habilitar esta opción genera problemas, esto se debe a que los contenedores tienen IPs dinámicas.  

> [!NOTE]    
> Una solución para este caso es como realice en mi proyecto "Enterprise Streaming Platform - Arquitectura Kappa: Procesamiento En Tiempo Real Para Mu Online".   
> Donde tuve que definir una IP estática para el servicio master de Apache Spark.   

#### **Configuración YARN (yarn-site.xml)**
```xml
<configuration>

    <property>
        <name>yarn.nodemanager.aux-services</name>
        <value>mapreduce_shuffle</value>
        <description> Habilita el servicio de shuffle para MapReduce,   
        permitiendo transferir datos entre las fases Map y Reduce. </description>
    </property>

    <property>
        <name>yarn.resourcemanager.hostname</name>
        <value>resourcemanager</value>
        <description> Todos los nodos del cluster saben que conectarse a 
        resourcemanager para gestión de recursos. </description>
    </property>

    <property>
        <name>yarn.resourcemanager.address</name>
        <value>resourcemanager:8032</value>
        <description> Los clientes (jobs, aplicaciones) se conectan aquí para enviar trabajos. </description>
    </property>

    <property>
        <name>yarn.resourcemanager.scheduler.address</name>
        <value>resourcemanager:8030</value>
        <description> Los NodeManagers consultan aquí para obtener asignaciones de contenedores. </description>
    </property>

    <property>
        <name>yarn.resourcemanager.resource-tracker.address</name>
        <value>resourcemanager:8031</value>
        <description> Los NodeManagers reportan sus recursos disponibles aquí. </description>
    </property>

    <property>
        <name>yarn.nodemanager.resource.memory-mb</name>
        <value>8192</value>
        <description> Cada NodeManager puede asignar hasta 8GB total para contenedores YARN. </description>
    </property>

    <property>
        <name>yarn.admin.acl</name>
        <value>*</value> 
        <description> Permite a cualquier usuario realizar operaciones administrativas. </description>
    </property>

    <property>
        <name>yarn.resourcemanager.webapp.address</name>
        <value>resourcemanager:8088</value>
        <description> La UI web está disponible en http://resourcemanager:8088 para monitoreo. </description>
    </property>

</configuration>
```

De esta forma se configura YARN con ResourceManager en resourcemanager, servicios en puertos específicos (8030-8032, 8088), 8GB de memoria por nodo, y acceso administrativo abierto.

#### **Configuración MapReduce (mapred-site.xml)**
```xml
<configuration>
   <property>
      <name>yarn.app.mapreduce.am.env</name>
      <value>HADOOP_MAPRED_HOME=$HADOOP_HOME</value>
      <description>Establece la variable de entorno HADOOP_MAPRED_HOME para el   
      Application Master de MapReduce, asegurando que encuentre las bibliotecas y   
      configuraciones necesarias durante la ejecución en YARN.</description>
   </property>
   
   <property>
      <name>mapreduce.map.env</name>
      <value>HADOOP_MAPRED_HOME=$HADOOP_HOME</value>
      <description>Configura las variables de entorno para los contenedores que   
      ejecutan tareas Map, garantizando que tengan acceso a las dependencias   
      de MapReduce durante el procesamiento distribuido.</description>
   </property>

   <property>
      <name>mapreduce.map.memory.mb</name>
      <value>4096</value>
      <description>Define la memoria máxima asignada para cada contenedor de tarea Map (4GB).   
      Controla la cantidad de memoria física que YARN asigna   
      para la ejecución de operaciones de mapeo.</description>
   </property>
   
   <property>
      <name>mapreduce.reduce.memory.mb</name>
      <value>8192</value>
      <description>Especifica la memoria máxima para cada contenedor de tarea Reduce (8GB).    
      Las tareas Reduce típicamente requieren más memoria debido   
      a operaciones de shuffling y sorting de datos.</description>
   </property>

   <property>
      <name>mapreduce.framework.name</name>
      <value>yarn</value>
      <description>Indica que MapReduce debe ejecutarse en el framework YARN    
      en lugar del modo clásico.    
      Habilita la ejecución distribuida y gestión de recursos a través del ResourceManager de YARN.</description>
    </property>
    
    <property>
      <name>mapreduce.admin.user.env</name>
      <value>HADOOP_MAPRED_HOME=$HADOOP_COMMON_HOME</value>
      <description>Configura el entorno para usuarios administrativos de MapReduce,    
      asegurando que las variables de entorno apunten a las    
      ubicaciones correctas de las bibliotecas comunes de Hadoop.</description>
    </property>
    
    <property>
      <name>yarn.app.mapreduce.am.env</name>
      <value>HADOOP_MAPRED_HOME=$HADOOP_COMMON_HOME</value>
      <description>Establece las variables de entorno específicas    
      para el Application Master de MapReduce en YARN, garantizando acceso a las bibliotecas    
      comunes necesarias para la coordinación de tareas.</description>
    </property>

</configuration>
```
De esta forma configuramos la gestión de memoria en 4GB para tareas Map y 8GB para Reduce, optimizando el uso de recursos según los requerimientos de cada fase.    
Se define MapReduce para utilizar YARN como framework de ejecución, permitiendo una gestión centralizada de recursos.      
Las variables de entorno se definen para que todos los componentes (Application Master, tareas Map, usuarios admin, etc) tengan las variables de entorno correctamente configuradas para localizar bibliotecas y dependencias necesarias.

> [!TIP]    
> La definición de variables de entorno es importante para servicios como Apache Sqoop.   

### **Entrypoint: Iniciando el servicio correspondiente**
Como mencioné al inicio de este apartado de implementación se realizó un entrypoint general.   
Su diseño sigue una arquitectura de autoconfiguración donde cada contenedor descubre su identidad y propósito dentro del ecosistema Hadoop.    

El script comienza con la inicialización del servicio SSH que permite comunicarse con los demás nodos.   

> [!TIP]   
> Se verifica la existencia del directorio /var/run/sshd, creándolo si es necesario.    
> En caso de ser necesario se realiza la generación de claves SSH para el usuario hadoop.    
> De esta forma se genera un par de claves RSA sin frase de contraseña, configurando automáticamente la autenticación mediante clave pública.    

Utilizando la variable de entorno HOSTNAME, el script bifurca su ejecución en distintos caminos especializados, cada uno diseñado para un componente específico del cluster.

Por ejemplo para el caso de:    
- **NameNode**:  
    Antes de iniciar cualquier servicio, el script verifica la existencia del directorio "/usr/local/hadoop/hadoopdata/hdfs/namenode/current".     
    Esta verificación determina si el NameNode requiere el formateo inicial (el cual es obligatorio).     
    De esta forma se previene la pérdida de metadatos al evitar re-formateos accidentales mientras garantiza la inicialización correcta en nuevos despliegues.   
    Una vez formateado o verificado que no hace falta formatear se inicia todos los servicios HDFS para luego ejecutar el NameNode en primer plano.   

- **ResourceManager**:  
    El ResourceManager sigue un patrón de ejecución diferente.   
    Como gestor de recursos de YARN, se inicia como daemon utilizando yarn-daemon.sh.   

- **NodeManager**:   
    El NodeManager sigue una estrategia similar al ResourceManager, iniciándose como daemon.

- **DataNodes**:   
    Inicia los DataNodes a través del deamon correspondiente, quedando en segundo plano.

> [!NOTE]   
> En todos los casos se mantiene con vida la ejecución del contenedor a través del uso del comando "tail -f /dev/null".   

### **Implementación De Apache Hive**

Apache Hive constituye la capa de data warehouse del ecosistema, proporcionando una interfaz SQL para consultar y analizar datos almacenados en HDFS.   
En este caso la implementación sigue una arquitectura cliente-servidor donde HiveServer2 actúa como punto de acceso principal, mientras que el Hive Metastore (que está basado en PostgreSQL) gestiona los metadatos de forma transaccional.

La implementación de Hive permite transformar el cluster Hadoop en un data warehouse completo, capaz de ejecutar consultas SQL sobre datos distribuidos y ofrecer capacidades de business intelligence a través de herramientas como HUE.

Los componentes principales son:
- **HiveServer2**: Servicio principal que provee interfaz JDBC/ODBC.   
- **Hive Metastore**: Gestión de metadatos en PostgreSQL.   
- **PostgreSQL**: Base de datos para almacenar metadatos de Hive.   

La imagen de Hive se construye nuevamente sobre Ubuntu 22.04.   
Instalando necesidades y dependencias parecidas a las realizadas en el Dockerfile de hadoop.  
``` dockerfile
FROM ubuntu:22.04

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
```
> [!NOTE]     
> También se debe instalar postgresql-client, el cual previamente se debe establecer el repositorio oficial para descargarlo de forma segura.    

Nuevamente volvemos a configurar el usuario hadoop.    
De esta forma se mantiene consistencia con el usuario utilizado en los contenedores Hadoop, facilitando la integración y permisos cruzados.

``` dockerfile
RUN useradd -m hadoop && usermod -aG sudo hadoop
ENV HADOOP_USER_NAME=hadoop
ENV HDFS_NAMENODE_USER=hadoop
ENV HDFS_DATANODE_USER=hadoop
ENV HDFS_SECONDARYNAMENODE_USER=hadoop
```

Luego cargamos la carpetas de Hadoop y Hive

``` dockerfile
COPY ./data/hadoop/bin/hadoop-3.4.1 /usr/local/hadoop/
COPY ./data/hive/bin/apache-hive-3.1.3-bin /usr/local/hive/
```

> [!NOTE]      
> Al igual que con Hadoop, se cargan los binarios ya extraídos para optimizar el tiempo de construcción de la imagen.   
> Recuerde utilizar el símbolo '/' al final de la carpeta destino, esto evita problemas.   

Se establecen las siguientes variables de entorno que son esenciales para que Hive pueda localizar sus bibliotecas, configuraciones e integrarse correctamente con Hadoop. 

``` dockerfile
ENV HIVE_HOME=/usr/local/hive
ENV HADOOP_HOME=/usr/local/hadoop
ENV PATH=$HIVE_HOME/bin:$PATH
ENV HIVE_CONF_DIR=/usr/local/hive/conf
ENV HIVE_LOGS=/usr/local/hive/logs
```

Cargamos todas las configuraciones y necesidades al contenedor 
``` dockerfile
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
COPY ./data/hive/utils/postgresql-42.7.8.jar /usr/local/hive/lib/
```

Ultimamos los últimos detalles, carpetas necesarias, privilegios, carga de scripts y la definición del entrypoint.sh
``` dockerfile
# Recuerde que no se puede utilizar mkdir -p /usr/local/hive/{logs,warehouse} para simplificar
RUN mkdir -p /usr/local/hive/logs && mkdir -p /usr/local/hive/warehouse/ && \
    mkdir -p /tmp/hive && \ 
    mkdir -p /usr/local/hadoop/logs && \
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

COPY ./data/hive/scripts/entrypoint.sh /home/hadoop/entrypoint.sh

RUN mkdir -p /home/hadoop/scripts/hql && mkdir /home/hadoop/scripts/bash

COPY ./data/hive/scripts/hql /home/hadoop/scripts/hql
COPY ./data/hive/scripts/bash /home/hadoop/scripts/bash

RUN chmod +x /home/hadoop/entrypoint.sh && chmod +x /home/hadoop/scripts/bash/*

EXPOSE 10000 10002

ENTRYPOINT ["/home/hadoop/entrypoint.sh"]
```

> [!TIP]    
> Es importante a nivel performance no crear muchas capas de forma innecesaria.   
> Por ejemplo, imagine al comando RUN que crea carpetas y cambia privilegios, si realizamos RUN para cada una de las acciones realizadas generaría muchas capas y generamos que se tarde más en crear la imagen.   
> Si bien podría abstraer mejor los comandos RUN para ejecutar todos los procesos en muy pocos de ellos, esto haría que fuera un poco difícil entender lo que se está haciendo.   
> También puede generar que si algún punto falla no se pueda saber exactamente dónde falló.   

### **Configuración de Hive (hive-site.xml)**
Al igual que con hadoop se debe realizar la carga de un archivo de configuración denominado hive-site.xml.       
El siguiente esta definido de la siguiente forma:   

```xml
<configuration>
    <property>
        <name>hive.server2.thrift.bind.host</name>
        <value>0.0.0.0</value>
        <description>Configura HiveServer2 para escuchar en todas las interfaces de red, 
        permitiendo conexiones desde cualquier host del cluster.</description>
    </property>

    <property>
        <name>hive.server2.thrift.port</name>
        <value>10000</value>
        <description>Establece el puerto donde HiveServer2 acepta conexiones 
        JDBC/ODBC de clientes como beeline, HUE y aplicaciones personalizadas.</description>
    </property>

    <property>
        <name>javax.jdo.option.ConnectionURL</name>
        <value>jdbc:postgresql://postgres:5432/metastore</value>
        <description>Define la URL de conexión JDBC para el metastore de Hive 
        en PostgreSQL. Especifica el host 'postgres', puerto 5432 y base de datos 'metastore'.</description>
    </property>

    <property>
        <name>javax.jdo.option.ConnectionDriverName</name>
        <value>org.postgresql.Driver</value>
        <description>Especifica el controlador JDBC para PostgreSQL 
        que Hive utilizará para conectarse al metastore.</description>
    </property>

    <property>
        <name>javax.jdo.option.ConnectionUserName</name>
        <value>hiveuser</value>
        <description>Usuario de PostgreSQL con permisos para acceder 
        y modificar la base de datos del metastore.</description>
    </property>

    <property>
        <name>javax.jdo.option.ConnectionPassword</name>
        <value>hivepassword</value>
        <description>Contraseña del usuario de PostgreSQL para autenticación en el metastore.</description>
    </property>

    <property>
        <name>datanucleus.autoCreateSchema</name>
        <value>false</value>
        <description>Desactiva la creación automática del esquema de base de datos. 
        El esquema debe crearse manualmente antes del primer uso.</description>
    </property>

    <property>
        <name>hive.metastore.schema.verification</name>
        <value>true</value>
        <description>Habilita la verificación del esquema del metastore al iniciar, 
        asegurando compatibilidad entre versiones.</description>
    </property>

    <property>
        <name>hive.metastore.warehouse.dir</name>
        <value>hdfs://namenode:9000/user/hive/warehouse</value>
        <description>Define la ubicación en HDFS donde Hive almacenará los datos de las tablas. 
        Apunta al NameNode del cluster.</description>
    </property>

    <property>
        <name>hive.server2.enable.doAs</name>
        <value>true</value>
        <description>Habilita la suplantación de usuarios, permitiendo que Hive ejecute operaciones 
        en nombre del usuario que realiza la consulta.</description>
    </property>
</configuration>
```

### **Entrypoint de Hive**

El script entrypoint.sh es bastante simple, solo inicia:
- Metastore
- Hiveserver2

> [!IMPORTANT]       
> El Metastore debe iniciarse antes que HiveServer2, ya que este último depende de los metadatos para procesar consultas.

De esta forma el flujo seguido para ejecutar de forma correcta es el siguiente:   
1. **PostgreSQL**: Inicia y prepara la base de datos metastore.
2. **Hadoop HDFS**: Configura el directorio /user/hive/warehouse.
3. **Hive Metastore**: Se conecta a PostgreSQL e inicializa esquema.
4. **HiveServer2**: Inicia y queda listo para conexiones cliente.
5. **Clientes**: Se conectan vía JDBC/ODBC para ejecutar las consultas.

> [!NOTE]       
> Como ya habrá notado el servicio de postgres debe construirse e iniciarse antes que el de hive.      
> El mismo creará la base de datos "metastore", el usuario "hiveuser" y la contraseña "hivepassword".      

Ahora hive se integrará con HDFS para leer y escribir, utilizando la ruta "/user/hive/warehouse/".    
Esta integración permite que hive aproveche la replicación y tolerancia a fallos.      

Para realizar estas acciones de consulta/escritura utiliza YARN para iniciar jobs en MapReduce y ResourceManager gestiona los recursos.   

Con estas bases ya podemos iniciar nuestras estrategias de migración con Apache Sqoop, Apache NiFi y los script diseñados para la migración.    
Recuerde que puede utilizar apache Hue que le proporciona interfaz web para ejecutar consultas Hive o el cliente JDBC Beeline que provee Hive.   

> [!IMPORTANT]   
> La carpeta del HDFS "/user/hive/warehouse" será creada a través del gestor del proyecto.   
> La misma se le dará privilegios al usuario hive para que interactúe con ella.   
> A su vez se crearán las distintas bases de datos y los esquemas de las mismas.   

### **Implementación De Apache Sqoop**

Apache Sqoop constituye una herramienta especializada para migración de datos entre bases de datos relacionales y el ecosistema Hadoop.    
Su implementación nos permitirá transferir los datos de forma masiva desde SQL Server hacia HDFS y crear los metadatos en Hive de manera eficiente y paralelizada, completando el flujo de migración.

> [!TIP]    
> Sqoop utiliza MapReduce internamente para paralelizar las transferencias, lo que le permite manejar grandes volúmenes de datos de manera eficiente.

La definición del Dockerfile sigue los mismos patrones iniciales que el de Hadoop, se utiliza ubuntu 22.04, se instalan las mismas dependencias y se cargan las carpetas de hadoop y hive con sus correspondientes archivos de configuración.   
La diferencia radica que ahora se configura SSH para la comunicación interna, generando también las claves necesarias.

``` dockerfile
RUN mkdir /var/run/sshd
EXPOSE 22
RUN service ssh start
RUN sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config

# Generación de claves SSH
RUN mkdir -p ~/.ssh && \
    ssh-keygen -q -t rsa -N "" -f ~/.ssh/id_rsa && \
    cat ~/.ssh/id_rsa.pub >> ~/.ssh/authorized_keys && \
    chmod 0600 ~/.ssh/authorized_keys
```

> [!NOTE]       
> Se sigue el mismo proceso que el entrypoint de hadoop pero solo que aquí se define en el Dockerfile.   

Las variables de entornos son las mismas pero ahora además se utiliza
``` dockerfile
SQOOP_HOME=/usr/local/sqoop # Directorio base de Sqoop
PATH=\$PATH:\$SQOOP_HOME/bin # Inclusión de binarios de Sqoop para acceso directo
```

Agregamos la carpeta de Apache Sqoop, hive y hadoop
``` dockerfile
COPY ./data/hadoop/bin/hadoop-3.4.1 /usr/local/hadoop/
COPY ./data/hive/bin/apache-hive-3.1.3-bin /usr/local/hive/
COPY ./data/sqoop/bin/sqoop-1.4.7 /usr/local/sqoop/
```

> [!TIP]      
> Es importante agregar las carpetas de hadoop y hive, caso contrario la migración fallará.   

Por último se agregan las configuraciones y los scripts para sqoop
``` dockerfile
# Configuraciones Hadoop y Hive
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

# Copiamos los archivos desde la fuente original
# De esta forma no perdemos configuraciones necesarias en caso de cambios
RUN cp /usr/local/hive/conf/hive-site.xml /usr/local/sqoop/conf && \
    cp /usr/local/hadoop/etc/hadoop/core-site.xml /usr/local/sqoop/conf && \
    cp /usr/local/hadoop/etc/hadoop/mapred-site.xml /usr/local/sqoop/conf 


# Se cargan los script
RUN mkdir /home/hadoop/scripts
COPY data/sqoop/scripts/migrate_db.sh /home/hadoop/scripts

RUN chmod +x /home/hadoop/scripts/migrate_db.sh && chmod +x /usr/local/sqoop/bin/sqoop

# Aplicamos privilegios necesarios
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

CMD ["tail", "-f", "/dev/null"]
``` 

> [!TIP]     
> Vuelvo a utilizar la estrategia de tail para mantener el contenedor activo para realizar ejecuciones manuales o automáticas del script de migración.  

Tenga en cuenta que para que Sqoop pueda iniciarse se estableció que debe esperar que los servicios de Hadoop (NameNode y Resource Manager) y Hive estén ejecutándose.   

> [!IMPORTANT]   
> Es importante eliminar aquellas dependencias o librerías que vienen originalmente con Hive.   
> Por ejemplo: postgresql-9.4.1208.jre7.jar & postgresql-metadata-storage-0.12.0.jar.   
> Si las mismas se  dejan cuando se quiera migrar con Apache Sqoop no se va a poder realizar.   
> Esto se debe a que la versión postgresql-9.4.1208.jre7.jar no funciona para Postgres 17.   
> Por ejemplo observe la siguiente imagen, en el caso de iniciar el proceso de migración sin actualizar el jar:    
> <p align="center">  <img s$rc="./images/ejemplo_sqoop_migracion_fallida_por_jar_obsoleto.png" width="auto" height="auto"> </p>     
> <p align="center">  <img src="https://i.ibb.co/yBpc4wnH/ejemplo-sqoop-migracion-fallida-por-jar-obsoleto.png" width="auto" height="auto"> </p>     
>
> [Link Imagen](https://i.ibb.co/yBpc4wnH/ejemplo-sqoop-migracion-fallida-por-jar-obsoleto.png)     
>
> Observe que a partir de la cuarta línea ("Loggin initialized...") se inicia a las 19:37:32 y la siguiente línea a las 19:39:05 mencionando el error HiveException en relación a la conexión con el metastore de HIVE.      
>  
> Ahora observe que pasa si se actualiza el driver por una versión compatible (al día de la fecha es la última versión lanzada).      
> <p align="center">  <img s$rc="./images/ejemplo_sqoop_migracion_exitosa_por_jar_actualizado.png" width="auto" height="auto"> </p>     
> <p align="center">  <img src="https://i.ibb.co/vCFsSTxX/ejemplo-sqoop-migracion-exitosa-por-jar-actualizado.png" width="auto" height="auto"> </p>     
> Observe que la verificación ahora solo toma un segundo y se lleva a cabo el proceso correctamente.       
> [Link Imagen](https://i.ibb.co/vCFsSTxX/ejemplo-sqoop-migracion-exitosa-por-jar-actualizado.png)     


### **Dependencias necesarias para Apache Sqoop**
Para que Apache Sqoop funcione de forma correcta necesitamos que existan las siguientes bibliotecas en "/usr/local/sqoop/lib/":

- **mssql-jdbc-12.8.1.jre8.jar**: Controlador JDBC oficial para SQL Server 2022.
- **hive-common-3.1.3.jar**: Permite la integración con Hive para importación directa, soporte para creación automática de tablas Hive y manejo de tipos de datos y metastore.  
- **sqoop-1.4.7.jar**: Bibliotecas core de Sqoop, contiene las clases principales y conectores.  
- **ant-contrib-1.0b3.jar**: Utilidades Ant para construcción.
- **commons-lang-2.6.jar**: Utilidades comunes de Apache.
- **ant-eclipse-1.0-jvm1.2.jar**: Soporte para herramientas de desarrollo.

### **Script de Migración (migrate_db.sh)**   
Apache Sqoop maneja las migraciones a través de la ejecución de su binario ("/usr/local/sqoop/bin/sqoop").   
El mismo provee un conjunto de comandos que permiten conectarse e interactuar con distintas bases de datos, como por ejemplo, conectarse a una base de datos y migrar su información a otra.   

Para evitar que el usuario esté realizando las peticiones a mano, que pueden estar propensas a errores, se desarrolla un script encargado de la migración.   
El mismo se conectará a MSSQL a la base de datos "proyecto_matias_alvarez" y migrará todas las tablas al HDFS a través de Apache Hive, creando los metadatos en la misma.   

Al ejecutarse el script seguirá el siguiente flujo:
- Establece una conexión segura a través del JDBC (mssql-jdbc-12.8.1.jre8.jar).
- Sqoop genera las clases Java y JARs para el mapeo de datos.
- El motor YARN crea y ejecuta los jobs MapReduce para la transferencia paralela. 
  - Esto ocurre gracias a que Hadoop contacta a ResourceManager, el cual asigna contenedores en NodeManagers y los Map Tasks se ejecutan en paralelo.  
- Se importa a HDFS almacenando los datos.
- Se crean los metadatos en Hive.  

> [!TIP]   
> La información será almacenada en HDFS en: "/user/hive/warehouse/proyecto_matias_alvarez_sqoop_to_hive.db"   
> A la vez que se crea el esquema de la tabla y los metadatos en hive.   

El comando a utilizar sigue la siguiente lógica:

``` bash
  /usr/local/sqoop/bin/sqoop import \
    --connect $URI \ # Conexión a MSSQL
    --username $USER_MSSQL \ # Credenciales
    --password $PASS_MSSQL \ # Credenciales
    --table $tabla \ # Tabla a consultar
    --hive-import \ # Crea la tabla en Hive con metadatos (genera el DDL y carga los datos)
    --hive-database $DB_HIVE \ # Ubicación de la Base de datos Hive
    --fields-terminated-by $SEP \ # Separador 
    --warehouse-dir $DIR_DB \ # Directorio HDFS temporal
    --bindir /usr/local/sqoop/lib \ # Directorio para JARs generados
    --delete-target-dir \ # Eliminar directorio existente
    --outdir /home/hadoop/libjars #  Directorio para archivos Java
``` 

De esta forma se logra migrar de forma exitosa cada tabla de la base de datos de MSSQL.   

> [!TIP]   
> El argumento --table puede cambiarse por --all-tables para migrar todas las tablas de una sola vez.      
> Otra estrategia podría ser utilizar una query especifica a través de --query "SELECT ...".   
> Esta estrategía puede ser útil si se desea solo migrar cierta información.   
>      
> El argumento --hive-import determina que debe crearse los metadatos en hive, caso contrario solo se migran los datos al HDFS.   
>   
> El argumento --delete-target-dir es necesario para aquellos casos donde falla la migración, permitiendo que al volver a ejecutarse elimine inicialmente el directorio.     
> Por ejemplo, cuando se elimine el directorio verá un mensaje como el siguiente:      
> <p align="center">  <img s$rc="./images/ejemplo_sqoop_eliminacion_directorio_existente.png" width="auto" height="auto"> </p>      
> <p align="center">  <img src="https://i.ibb.co/6cLwJGnR/ejemplo-sqoop-eliminacion-directorio-existente.png" width="auto" height="auto"> </p>      
> 
> [Link Imagen](https://i.ibb.co/6cLwJGnR/ejemplo-sqoop-eliminacion-directorio-existente.png)      
> 
> Sin este argumento generaría un error.  
>      
> Caso contrario verá algo como esto:     
> <p align="center">  <img s$rc="./images/ejemplo_sqoop_no_existencia_del_directorio_previamente.png" width="auto" height="auto"> </p>   
> <p align="center">  <img src="https://i.ibb.co/hRbkY17s/ejemplo-sqoop-no-existencia-del-directorio-previamente.png" width="auto" height="auto"> </p>   
>
> 
> [Link Imagen](https://i.ibb.co/hRbkY17s/ejemplo-sqoop-no-existencia-del-directorio-previamente.png)   


### **Implementación De Apache NiFi**
Para implementar Apache NiFi se utilizó la misma estrategia que en otros proyectos, se utiliza la imagen de la versión 1.27 oficial provista por Apache.

Se realiza la carga de template a través de un script bash, de esta forma no deberá cargar el template al canvas de forma manual.  
El script se encuentra en "./data/nifi/template/cargar_template.sh"

A diferencia de otros proyectos, las dependencias necesarias son las siguientes:  

- **mssql-jdbc-12.8.1.jre8.jar**: Controlador JDBC para SQL Server compatible con Java 8.  
- **mssql-jdbc-12.8.1.jre11.jar**: Controlador JDBC para SQL Server compatible con Java 11.  
- **hive-common-3.1.3.jar**: Utilidades compartidas de Hive necesarias para procesadores PutHiveQL y conexiones Hive.
- **hive-jdbc-3.1.3.jar**: Controlador JDBC de Hive para conectarse a HiveServer2 desde procesadores ExecuteSQL.
- **hive-metastore-3.1.3.jar**: Cliente del metastore de Hive para operaciones de metadatos en procesadores PutHiveQL.
- **hive-service-3.1.3.jar**: Implementación de servicios Thrift de Hive para comunicación con servicios Hive.
- **hive-service-rpc-3.1.3.jar**: Componentes RPC específicos para comunicación remota con servicios Hive.
- **commons-lang-2.6.jar**: Utilidades extendidas de Apache Commons para manipulación de strings y objetos.
- **curator-client-2.12.0.jar**: Cliente ZooKeeper para coordinación en clústeres NiFi distribuidos.
- **curator-framework-2.12.0.jar**: Framework simplificado para operaciones ZooKeeper en entornos distribuidos.
- **curator-recipes-2.12.0.jar**: Patrones implementados de ZooKeeper como locks y líder election.
- **httpclient-4.5.13.jar**: Cliente HTTP para procesadores InvokeHTTP y conexiones REST.
- **httpcore-4.4.13.jar**: Componentes core HTTP para manejo de protocolos y parsing.
- **libthrift-0.9.3.jar**: Framework Thrift RPC para comunicación con Hive Metastore y otros servicios.

> [!IMPORTANT]   
> Al igual que sucedió en el proyecto "Enterprise Streaming Platform - Arquitectura Kappa: Procesamiento En Tiempo Real Para Mu Online" tuve que probar las distintas versiones de las dependencias para encontrar aquellas que funcionan en conjunto.   

### **Implementación De Apache Hue**
La implementación de Hue es bastante sencilla, simplemente se utiliza la imagen oficial de "gethue/hue".

> [!NOTE]   
> La versión utilizada es la 4.11.0

Para poder interactuar con Apache Hive y Apache Hadoop es necesario realizar la configuración del archivo "hue.ini".   
El mismo se actualiza las secciones "hadoop", "database" y "yarn_clusters":

``` bash
  # Configuraciones relacionadas a Hadoop
  [hadoop]
  [[[default]]]
  fs_defaultfs=hdfs://namenode:9000 
  
  [[yarn_clusters]]

  [[[default]]]
  resourcemanager_host=resourcemanager
  resourcemanager_port=8032
  submit_to=True
  resourcemanager_api_url=http://resourcemanager:8088
  proxy_api_url=http://resourcemanager:8088

  # Configuraciones relacionadas a la base de datos de metadata de Hive
  [[database]]
  engine=postgresql_psycopg2
  host=postgres
  port=5432
  user=hiveuser
  password=hivepassword
  name=metastore
```

> [!IMPORTANT]   
> (1)   
> Si modifica los host en el docker-compose.yml para el namenode, y resourcemanager debe actualizar con sus nuevos valores aquí.   
> (2)   
> Al momento de ingresar a la WebUI de Apache Hue debe crear un usuario y contraseña, utilice para ambos:"hadoop" (sin comillas).  


## **Ecosistema En Funcionamiento**
La idea de esta sección es mostrar el ecosistema funcionando.   
Si a leido algunos de mis proyectos a veces hago una mención a que entiendo que no todo el mundo va a probar el proyecto, a algunos solo le interesa ver como se diseñó, o como se implementó, a otros ver como diseño mis ideas, o incluso algunos solo buscan una solución específica a su caso de uso, por ejemplo que configuraciones utilizar para que funcione su diseño/idea/proyecto/etc.   

Por ende, realizar explicaciones de diseño, de que es lo que realiza cada configuración, que problemas puede traer una solución y que beneficio trae, y por supuesto una evidencia de que todo funciona me parece un pilar importante en la realización de mis proyectos.   

### **Funcionamiento De Apache Hadoop**

#### **Java Virtual Machine Process Status (JPS)**
El Jps es una herramienta de monitoreo importante para verificar los procesos Java del ecosistema Hadoop en ejecución.   
Proporciona una vista instantánea de todos los procesos Java ejecutándose en cada nodo del cluster, mostrando PID y nombre de clase principal.

Como se implementó un cluster donde cada nodo despliega un componente importante de hadoop deberá ver que se está ejecutando Jps y su servicio específico.  

<p align="center">  <img s$rc="./images/jps_namenode.png" width="auto" height="auto"> </p>
<p align="center">  <img src="https://i.ibb.co/ccjT8wZY/jps-namenode.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/ccjT8wZY/jps-namenode.png)

<p align="center"><em>NameNode</em></p>

<p align="center">   <img s$rc="./images/jps_datanodes.png" width="auto" height="auto"> </p>
<p align="center">   <img src="https://i.ibb.co/5xFfSgyY/jps-datanodes.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/5xFfSgyY/jps-datanodes.png)

<p align="center"><em> Datanodes</em></p>

> [!TIP]   
> Lo rojo es una separación, recuerde que se desplegaron 3 DataNode.   

<p align="center">   <img s$rc="./images/jps_resourcemanager.png" width="auto" height="auto"> </p>
<p align="center">   <img src="https://i.ibb.co/LzHxW3jK/jps-resourcemanager.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/LzHxW3jK/jps-resourcemanager.png)

<p align="center"><em>ResourceManager</em></p>

<p align="center">  <img s$rc="./images/jps_nodemanager.png" width="auto" height="auto"> </p>
<p align="center">  <img src="https://i.ibb.co/Jjwy7yhR/jps-nodemanager.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/Jjwy7yhR/jps-nodemanager.png)

<p align="center"><em>NodeManager</em></p>

#### **Funcionamiento Namenode**
<p align="center">  <img s$rc="./images/hadoop_namenode_informacion_resumen.png" width="auto" height="auto"> </p>
<p align="center">  <img src="https://i.ibb.co/CpFfBBms/hadoop-namenode-informacion-resumen.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/CpFfBBms/hadoop-namenode-informacion-resumen.png)

<p align="center"><em>Información NameNode</em></p>

> [!TIP]   
> Para ingresar a la WebUI del Namenode ingrese a "http://localhost:9870"

Si desearamos ver como se encuentra el namenode podemos realizar las siguientes peticiones:

> [!IMPORTANT]     
> Todos los comandos utilizados en este ejemplo fueron realizados dentro del contenedor.     
> Puede realizarlo de la misma forma utilizando docker exec.  

- Estado General del Cluster: Nos permite observar el estado del cluster.

```bash
  hdfs dfsadmin -report
```

<p align="center">  <img s$rc="./images/ejemplo_namenode_report_1.png" width="auto" height="auto"> </p>
<p align="center">  <img src="https://i.ibb.co/nNKZ4H5v/ejemplo-namenode-report-1.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/nNKZ4H5v/ejemplo-namenode-report-1.png)

<p align="center">  <img s$rc="./images/ejemplo_namenode_report_2.png" width="auto" height="auto"> </p>
<p align="center">  <img src="https://i.ibb.co/wFks6pqX/ejemplo-namenode-report-2.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/wFks6pqX/ejemplo-namenode-report-2.png)

<p align="center">  <img s$rc="./images/ejemplo_namenode_report_3.png" width="auto" height="auto"> </p>
<p align="center">  <img src="https://i.ibb.co/FLvzYbVy/ejemplo-namenode-report-3.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/FLvzYbVy/ejemplo-namenode-report-3.png)

<p align="center">  <img s$rc="./images/ejemplo_namenode_report_4.png" width="auto" height="auto"> </p>
<p align="center">  <img src="https://i.ibb.co/jZHtzmGR/ejemplo-namenode-report-4.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/jZHtzmGR/ejemplo-namenode-report-4.png)


También podemos ver la información más resumida:  
```bash
  hdfs dfsadmin -report | grep -E "Live|Dead|Configured Capacity|Present Capacity"
```
<p align="center">  <img s$rc="./images/ejemplo_namenode_report_resumido.png" width="auto" height="auto"> </p>
<p align="center">  <img src="https://i.ibb.co/60b0yFSM/ejemplo-namenode-report-resumido.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/60b0yFSM/ejemplo-namenode-report-resumido.png)

- Estado de Salud del sistema de archivos: Verificamos la integridad del HDFS.
``` bash
  hdfs fsck / -files -blocks -locations
``` 
<p align="center">  <img s$rc="./images/ejemplo_namenode_chequeo_fs.png" width="auto" height="auto"> </p>
<p align="center">  <img src="https://i.ibb.co/Fk2SnSz8/ejemplo-namenode-chequeo-fs.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/Fk2SnSz8/ejemplo-namenode-chequeo-fs.png)


> [!TIP]   
> El Status: HEALTHY determina que todos los bloques tienen réplicas completas.

- Verificamos si el cluster está en modo seguro
``` bash
  hdfs dfsadmin -safemode get
``` 
<p align="center">  <img s$rc="./images/ejemplo_namenode_verificar_modo_seguro.png" width="auto" height="auto"> </p>
<p align="center">  <img src="https://i.ibb.co/fd4sPXxJ/ejemplo-namenode-verificar-modo-seguro.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/fd4sPXxJ/ejemplo-namenode-verificar-modo-seguro.png)


> [!NOTE]   
> El Modo Seguro es un estado de protección del NameNode en Hadoop donde el sistema de archivos HDFS es solo de lectura.   
> De esta forma solo consultas al HDFS pero no se puede agregar o modificar metadatos.     
> Este modo es importante cuando es Namenode se inicia ya que necesita reconstruir el estado del sistema de archivos desde el FsImage (imagen persistente de metadata) y del EditLogs (registros de operaciones pendientes).   
> Mientras esto sucede el NameNode no conoce la ubicación exacta de todos los bloques de datos hasta que los DataNodes reportan su estado.   
> Se puede forzar la salida a través del comando: hdfs dfsadmin -safemode leave

- Balancear Datanodes
``` bash
  hdfs balancer -threshold 10
``` 
<p align="center">  <img s$rc="./images/ejemplo_namenode_threshold.png" width="auto" height="auto"> </p>
<p align="center">  <img src="https://i.ibb.co/ccfpcR6H/ejemplo-namenode-threshold.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/ccfpcR6H/ejemplo-namenode-threshold.png)


> [!NOTE]   
> El balanceo es un procedimiento necesario para mantener el cluster saludable y garantizar que el procesamiento distribuido funcione de manera óptima.   
> De esta forma se mejora el rendimiento de escritura y lectura y se optimiza la utilización de recursos.   
> Debe tenerse en cuenta que es un proceso que debe realizarse en momento de bajo uso ya que consume ancho de red y CPU.   
>   
> El flujo es el siguiente:     
> Se analiza cuánto espacio está utilizando cada datanode, a partir de ahí se calcula la desviación promedio del cluster.      
> De esta forma se identifica que nodos están sobre utilizados o subutilizados.      
> En base a estos datos se transfiere los bloque de datos desde aquellos nodos subutilizados a los subutilizados, mientras se mantiene la replicación durante el proceso.     
> El threshold es el porcentaje máximo de desviación permitida, en nuestro caso de ejemplo es un umbral de 10%.     
> Su cálculo es: (utilización_nodo - utilización_promedio) / utilización_promedio * 100.   


#### **Funcionamiento DataNode**

<p align="center"> <img s$rc="./images/hadoop_datanode2_estado.png" width="auto" height="auto"> </p>
<p align="center"> <img src="https://i.ibb.co/gMKDckGg/hadoop-datanode2-estado.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/gMKDckGg/hadoop-datanode2-estado.png)

<p align="center"><em>DataNode 2</em></p>

<p align="center"> <img s$rc="./images/hadoop_datanode3_estado.png" width="auto" height="auto"> </p>
<p align="center"> <img src="https://i.ibb.co/bgPrTG09/hadoop-datanode3-estado.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/bgPrTG09/hadoop-datanode3-estado.png)

<p align="center"><em>DataNode 3</em></p>

#### **Funcionamiento Resourcemanager**
<p align="center"> <img s$rc="./images/hadoop_ResourceManager_despues_de_carga_migracion_sqoop_to_hive.png" width="auto" height="auto"> </p>
<p align="center"> <img src="https://i.ibb.co/k28cnVyp/hadoop-Resource-Manager-despues-de-carga-migracion-sqoop-to-hive.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/k28cnVyp/hadoop-Resource-Manager-despues-de-carga-migracion-sqoop-to-hive.png)


> [!TIP]   
> Lo que se observa en la parte inferior es la migración realizada con Apache Sqoop.   
> Note que como se mencionó varias veces se utilizan los nombres de ciertos usuarios para realizar ciertas acciones, en este caso se utiliza el usuario "hadoop".

#### **Funcionamiento NodeManager**
<p align="center"> <img s$rc="./images/hadoop_nodemanager_information.png" width="auto" height="auto"> </p>
<p align="center"> <img src="https://i.ibb.co/PZQBJLTZ/hadoop-nodemanager-information.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/PZQBJLTZ/hadoop-nodemanager-information.png)

<p align="center"><em>Información NodeManager</em></p>

### **Funcionamiento Apache Hive**

<p align="center"> <img s$rc="./images/hive_db_hdfs.png" width="auto" height="auto"> </p>
<p align="center"> <img src="https://i.ibb.co/CgkvhDV/hive-db-hdfs.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/CgkvhDV/hive-db-hdfs.png)

<p align="center"><em>Base de Datos creadas en Apache HIVE</em></p>

> [!IMPORTANT]    
> (1)    
> Observará que existen cuatro bases de datos pero al final no se utilizará la migración a través de Python.   
> Esto se debe a que no pude garantizar que en todos los sistemas a probar la migración se pueda llevar a cabo.   
> Al inicio del diseño se utilizó la librería PyHive pero esta fallaba, los jobs del Resource Manager indican que se realizaba una acción map hasta alcanzar el 50% y luego se bloqueaba sin avanzar.   
> No pude encontrar de donde nace el problema, por lo que no pude darle una solución.   
> A partir de ahí descarté esta opción y utilice pandas junto a sqlalchemy, funcionando de forma general.   
> Por ejemplo, probando el proyecto a través de WSL este generalmente funcionaba de forma perfecta, pero no si lo realizaba desde una máquina virtual con ubuntu.   
> Por otro lado, si utilizaba ubuntu como host principal (sin VM) este funcionaba algunas veces y otras no.  
> Como mencioné en otros proyectos, no me gusta dejar soluciones que se que pueden funcionar en algunos sistemas y en otros no, o que no se porque fallan y no puedo dar una solución para el usuario que verifique el proyecto.   
> 
> (2)    
> Estas bases de datos son creados con el gestor del proyecto al momento de iniciarse la primera vez Apache Hive.   
> Gracias a que se crean las distintas bases de datos, ya se posee los metadatos, haciendo que no haga falta gestionarlo de forma manual.   
> Si no realizáramos este proceso inicialmente, al momento de cargar los dataset al HDFS tendríamos que crear los metadatos en hive.    
> La única excepción sería con Apache Sqoop que permite crear los metadatos de forma automatizada.   

### **Funcionamiento Apache HUE**
<p align="center"> <img s$rc="./images/web_hue.png" width="auto" height="auto"> </p>
<p align="center"> <img src="https://i.ibb.co/yBg9wd50/web-hue.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/yBg9wd50/web-hue.png)

<p align="center"><em>Apache HUE con usuario hadoop</em></p>

<p align="center"> <img s$rc="./images/hue_consulta_dim_ventas_recortado.png" width="auto" height="auto"> </p>
<p align="center"> <img src="https://i.ibb.co/tTKHRm5s/hue-consulta-dim-ventas-recortado.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/tTKHRm5s/hue-consulta-dim-ventas-recortado.png)

<p align="center"><em>Base de Datos creadas en Apache HIVE</em></p>

### **Funcionamiento Apache Sqoop**

<p align="center"> <img s$rc="./images/sqoop_version.png" width="auto" height="auto"> </p>
<p align="center"> <img src="https://i.ibb.co/155NK7y/sqoop-version.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/155NK7y/sqoop-version.png)

<p align="center"><em>Ejecución de sqoop version</em></p>

### **Funcionamiento Apache Nifi**
<p align="center"> <img s$rc="./images/nifi_canvas_principal.png" width="auto" height="auto"> </p>
<p align="center"> <img src="https://i.ibb.co/dwBzhvX0/nifi-canvas-principal.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/dwBzhvX0/nifi-canvas-principal.png)

<p align="center"><em>Canvas Principal</em></p>


<p align="center"> <img s$rc="./images/nifi_canvas_migrar_modelo.png" width="auto" height="auto"> </p>
<p align="center"> <img src="https://i.ibb.co/CK9rmGZG/nifi-canvas-migrar-modelo.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/CK9rmGZG/nifi-canvas-migrar-modelo.png)

<p align="center"><em>Grupo para iniciar la migración en apache nifi</em></p>

## **Migraciones**

### **Migración con Apache Sqoop**

La migración con apache sqoop inicia desde la llamada del script gestor (./ejecutar_proyecto.sh -n) o la ejecución del script "migrate_db.sh" desde adentro del contenedor.   
En cuestión de un par de minutos se completará con éxito toda la migración de MSSQL a Apache HIVE a la base de datos proyecto_matias_alvarez_sqoop_to_hive.    

Recuerde que no solo se contendrá la información en el HDFS sino que también se crearán las tablas en hive y se almacenarán los metadatos necesarios en el metastore de postgres.   

<p align="center">  <img s$rc="./images/sqoop_carga_fact_ventas_migrate_db_a_hive.png" width="auto" height="auto"> </p>
<p align="center">  <img src="https://i.ibb.co/mVBpD7Wj/sqoop-carga-fact-ventas-migrate-db-a-hive.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/mVBpD7Wj/sqoop-carga-fact-ventas-migrate-db-a-hive.png)

<p align="center"><em>Ejemplo de migración exitosa de la última tabla (fact_ventas)</em></p>

Como siempre puede ir a la WEB del servicio Apache HUE para consultar la base de datos y observar con éxito la migración.   
<p align="center">  <img s$rc="./images/ejemlo_hue_tabla_fact_venta_sqoop.png" width="auto" height="auto"> </p>
<p align="center">  <img src="https://i.ibb.co/bjvr0wCT/ejemlo-hue-tabla-fact-venta-sqoop.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/bjvr0wCT/ejemlo-hue-tabla-fact-venta-sqoop.png)


Al utilizar esta estrategia podemos ver que Apache Sqoop ofrece una integración nativa y optimizada con el ecosistema Hadoop, aprovechando la arquitectura MapReduce para paralelizar las transferencias de datos de manera automática.    
Su capacidad para generar automáticamente el código Java necesario para el mapeo de tipos de datos entre SQL Server y Hive elimina la necesidad de desarrollar conversores manuales.    
La característica de importación directa a Hive es muy útil ya que crea automáticamente las tablas en el metastore y gestiona los metadatos sin intervención manual.   
También maneja de forma inteligente la partición de datos, dividiendo automáticamente las tablas grandes en chunks que son procesados en paralelo por diferentes mappers, optimizando el rendimiento en datasets grandes.    
La herramienta incluye capacidades de reinicio integradas, permitiendo recuperar transferencias interrumpidas sin duplicar datos.    
Su naturaleza declarativa simplifica los comandos, haciendo que operaciones complejas se expresen en una sola línea, y mantiene un logging detallado que facilita el monitoreo y detección de problemas.   

Dicho esto, esta arquitectura basada en MapReduce introduce una sobrecarga significativa, especialmente para datasets pequeños o medianos, donde el overhead de lanzar jobs en el cluster puede superar el tiempo de transferencia mismo.     
Sqoop opera principalmente en modo batch, careciendo de capacidades nativas para streaming o procesamiento en tiempo real.     
La herramienta muestra limitaciones en transformaciones complejas durante la migración, requiriendo frecuentemente etapas adicionales de procesamiento.     
Su dependencia del JDBC puede convertirse en un cuello de botella para transferencias masivas, y la configuración de conectores específicos para diferentes bases de datos añade complejidad.     
El manejo de errores, aunque es robusto, puede resultar en mensajes que requieren conocimiento especializado para su interpretación.     
Además, Sqoop no proporciona una interfaz visual nativa para monitoreo, dependiendo de la inspección de logs y la interfaz web de YARN.   

### **Migración con Apache NiFi**
Inicie la migración ejecutando ./ejecutar_proyecto.sh -n.       
A partir de ahí se iniciaran los servicios si es que se encuentra apagados, y en caso que sea la primera vez que se inicie se iniciará el proceso de carga de MSSQL y la carga del Template al canvas.    

<p align="center">  <img s$rc="./images/ejemplo_nifi_cargando_template.png" width="auto" height="auto"> </p>
<p align="center">  <img src="https://i.ibb.co/23y8cwtT/ejemplo-nifi-cargando-template.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/23y8cwtT/ejemplo-nifi-cargando-template.png)


La migración con Apache NiFi es bastante sencilla, dado que se carga el template y se inserta en el canvas automáticamente simplemente hay que hacer unos simples pasos:

0) Ingresar al canvas 
1) Iniciar todos los controladores (clic derecho en el fondo blanco)   
<p align="center">  <img s$rc="./images/ejemplo_nifi_iniciar_todos_los_controladores.png" width="auto" height="auto"> </p>
<p align="center">  <img src="https://i.ibb.co/twKJKqRN/ejemplo-nifi-iniciar-todos-los-controladores.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/twKJKqRN/ejemplo-nifi-iniciar-todos-los-controladores.png)


2) Iniciar el grupo "Proyecto Matías Alvarez"   

<p align="center">  <img s$rc="./images/ejemplo_nifi_iniciando_migracion_1.png" width="auto" height="auto"> </p>
<p align="center">  <img src="https://i.ibb.co/wNQRtZqQ/ejemplo-nifi-iniciando-migracion-1.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/wNQRtZqQ/ejemplo-nifi-iniciando-migracion-1.png)


<p align="center">  <img s$rc="./images/ejemplo_nifi_migracion_iniciada.png" width="auto" height="auto"> </p>
<p align="center">  <img src="https://i.ibb.co/ns93K0Hb/ejemplo-nifi-migracion-iniciada.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/ns93K0Hb/ejemplo-nifi-migracion-iniciada.png)


Luego iniciará el proceso de migración de todas las tablas a la vez.   
El flujo como también la configuración de la memoria de la maquina virtual de java fue generado para poder soportar muchas veces más la cantidad de registros a migrar.
Cada tabla se migrará exactamente una sola vez.

> [!IMPORTANT]      
> En caso muy puntuales puede aparecer el siguiente error:    
> <p align="center">  <img s$rc="./images/ejemplo_nifi_error_obtener_datos_mssql.png" width="auto" height="auto"> </p>   
> <p align="center">  <img src="https://i.ibb.co/TMQps11W/ejemplo-nifi-error-obtener-datos-mssql.png" width="auto" height="auto"> </p>   
> 
> [Link Imagen](https://i.ibb.co/TMQps11W/ejemplo-nifi-error-obtener-datos-mssql.png)   
> 
> Simplemente espere unos segundos y reinicie el procesador.   
> Verá que ahora se carga de forma correcta.   
> <p align="center">  <img s$rc="./images/ejemplo_nifi_cola_final_con_tabla_faltante.png" width="auto" height="auto"> </p>     
> <p align="center">  <img src="https://i.ibb.co/RknX07Mp/ejemplo-nifi-cola-final-con-tabla-faltante.png" width="auto" height="auto"> </p>     
> 
> [Link Imagen](https://i.ibb.co/RknX07Mp/ejemplo-nifi-cola-final-con-tabla-faltante.png)     
>
> Recuerde que puede leer los metadatos haciendo clic en el simbolo izquierdo.    
> <p align="center">  <img s$rc="./images/ejemplo_nifi_observando_metadata_venta.png" width="auto" height="auto"> </p>   
> <p align="center">  <img src="https://i.ibb.co/qY8Lw1dn/ejemplo-nifi-observando-metadata-venta.png" width="auto" height="auto"> </p>   
> 
> [Link Imagen](https://i.ibb.co/qY8Lw1dn/ejemplo-nifi-observando-metadata-venta.png)   

La abstracción general del flujo de todos los FLOWFILE es la misma:
1) Se obtiene una tabla en cuestión.
2) Se cambia el esquema AVRO al esquema necesitado (CSV ó PARQUET).
3) Se agregan metadatos necesarios.
4) Se carga a Apache Hive

<p align="center">  <img s$rc="./images/ejemplo_nifi_flujo_general_1.png" width="auto" height="auto"> </p>
<p align="center">  <img src="https://i.ibb.co/4nPxbpCV/ejemplo-nifi-flujo-general-1.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/4nPxbpCV/ejemplo-nifi-flujo-general-1.png)

<p align="center">  <img s$rc="./images/ejemplo_nifi_puthdfs_cargando_datos.png" width="auto" height="auto"> </p>
<p align="center">  <img src="https://i.ibb.co/SwP2DVgd/ejemplo-nifi-puthdfs-cargando-datos.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/SwP2DVgd/ejemplo-nifi-puthdfs-cargando-datos.png)


En caso de error se mencionará donde se generó el mismo.

#### **Grupo de Migración: Dimensión**

<p align="center"> <img s$rc="./images/nifi_migrar_dimensiones.png" width="auto" height="auto"> </p>
<p align="center"> <img src="https://i.ibb.co/4RdVP33R/nifi-migrar-dimensiones.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/4RdVP33R/nifi-migrar-dimensiones.png)

<p align="center"><em>Migración en apache nifi - Grupo para migrar las tablas de dimensiones</em></p>

<p align="center"> <img s$rc="./images/nifi_migrar_dimension_sucursal.png" width="auto" height="auto"> </p>
<p align="center"> <img src="https://i.ibb.co/nNGF6rNq/nifi-migrar-dimension-sucursal.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/nNGF6rNq/nifi-migrar-dimension-sucursal.png)

<p align="center"><em>Migración en apache nifi - Grupo para migrar la dimensión sucursal</em></p>

Se opta por utilizar grupos que internamente son muy parecidos para permitir la migración no lineal de los datos, la idea es que se pueda iniciar el proceso de migración de todas las tablas de forma automática. Gracias a HDFS y Metastore de apache hive (en PostgreSQL) se puede escribir de forma simultánea sin problema alguno. 

#### **Metadatos**

Todos los FLOWFILE se le agregan 3 metadatos:
- **\${CLASE}** : Se refiere al tipo/nombre del objeto en cuestión.
- **\${TABLA}** : Nombre de la tabla a insertar en Apache Hive (en este caso también corresponden a las tablas en SQL Server).
- **\${TIPO}** : Hace referencia al tipo de clase del modelo dimensional: 'Dimensión' ó 'Hecho'.

Estos metadatos tiene tres funciones:
- 1. Proporcionar información para un tercero.
- 2. En el caso de \${TABLA} permite cargar/enrutar la tabla de una manera simple y rápida a HDFS en el grupo "Cargar HDFS y Hive" en el procesador PutHDFS.    
  Al utilizar el lenguaje de expresión NiFi se puede simplificar el proceso con un solo procesador.
- 3. Permitir el uso de enrutadores en caso que se necesite agregar complejidad al flujo en un futuro.

<p align="center">   <img s$rc="./images/nifi_atributos_flowfile_sucursal.png" width="auto" height="auto"> </p>
<p align="center">   <img src="https://i.ibb.co/DfYvsx36/nifi-atributos-flowfile-sucursal.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/DfYvsx36/nifi-atributos-flowfile-sucursal.png)

<p align="center"><em>Metadatos en el flowfile encargado de la migración de la dimensión Sucursal.</em></p>

#### **Grupo de Migración: Hecho**
<p align="center"> <img s$rc="./images/nifi_migrar_hechos.png" width="auto" height="auto"> </p>
<p align="center"> <img src="https://i.ibb.co/tpr9bMx4/nifi-migrar-hechos.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/tpr9bMx4/nifi-migrar-hechos.png)

<p align="center"><em>Migración en apache nifi - Grupo para migrar las tablas de hechos</em></p>

<p align="center"> <img s$rc="./images/nifi_migrar_fact_ventas.png" width="auto" height="auto"> </p>
<p align="center"> <img src="https://i.ibb.co/tMYDMWNM/nifi-migrar-fact-ventas.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/tMYDMWNM/nifi-migrar-fact-ventas.png)

<p align="center"><em>Migración en apache nifi - Grupo para migrar fact_ventas</em></p>

> [!TIP]     
> Para las tablas más grandes utilizamos parquet en vez de AVRO.    

#### **Grupo de inserción en HDFS / Apache HIVE**
<p align="center"> <img s$rc="./images/nifi_grupo_cargar_hdfs_y_hive.png" width="auto" height="auto"> </p>
<p align="center"> <img src="https://i.ibb.co/jvfCZrwX/nifi-grupo-cargar-hdfs-y-hive.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/jvfCZrwX/nifi-grupo-cargar-hdfs-y-hive.png)

<p align="center"><em>Migración en apache nifi - Grupo para cargar las tablas a Hive</em></p>

Se explica en el "label" del canvas que se opta por utilizar el procesador "PutHDFS" por simplicidad ya que de esta forma no hace falta utilizar el jdbc para interactuar con HIVE sumado a evitar tener que iniciar un controlador extra (DBCPConnectionPool). Esto se mencionó más arriba en el apartado "Desafíos".   

#### **Controladores**

Se utilizarán solo unos pocos controladores para realizar la migración.  
Estos serán:
- (1) **AvroReader** : Al consultarla base de de datos MSSQL se obtiene un esquema AVRO.    
- (2) **CSVRecordSetWriter** :    
  Se utilizan dos ya que uno utilizará un separador con coma (',') y otro de punto y coma (';').   
  Esto es así ya que hay columnas (tabla cliente y sucursal) que contiene un valor separado por coma (latitud y longitud), entonces para evitar problemas se utilizarán dos separadores distintos.    
  Se utilizan en las tablas de dimensión.   
- (2) **DBCPConnectionPool** : Se utiliza un conector para cada base de datos.    
- (1) **ParquetRecordSetWriter** : Se utilizan en las tablas de hechos. De esta forma se almacena la información gastando menos espacio.   

<p align="center"> <img s$rc="./images/nifi_controladores.png" width="auto" height="auto"> </p>
<p align="center"> <img src="https://i.ibb.co/5xxdCGGD/nifi-controladores.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/5xxdCGGD/nifi-controladores.png)

<p align="center"><em>Todos los controladores utilizados.</em></p>

<p align="center"> <img s$rc="./images/nifi_controlador_DBCPConnectionPool_mssql_1.png" width="auto" height="auto"> </p>
<p align="center"> <img src="https://i.ibb.co/d4m2Hw4R/nifi-controlador-DBCPConnection-Pool-mssql-1.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/d4m2Hw4R/nifi-controlador-DBCPConnection-Pool-mssql-1.png)

<p align="center"> <img s$rc="./images/nifi_controlador_DBCPConnectionPool_mssql_2.png" width="auto" height="auto"> </p>
<p align="center"> <img src="https://i.ibb.co/W4BG6x6V/nifi-controlador-DBCPConnection-Pool-mssql-2.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/W4BG6x6V/nifi-controlador-DBCPConnection-Pool-mssql-2.png)

<p align="center"><em>Controlador DBCPConnectionPool para MSSQL y test de conexión exitosa</em></p>

<p align="center"> <img s$rc="./images/nifi_controlador_DBCPConnectionPool_hive.png" width="auto" height="auto"> </p>
<p align="center"> <img src="https://i.ibb.co/KxpdNb7G/nifi-controlador-DBCPConnection-Pool-hive.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/KxpdNb7G/nifi-controlador-DBCPConnection-Pool-hive.png)

<p align="center"><em>Controlador DBCPConnectionPool para Apache HIVE</em></p>


Ahora podemos consultar en Apache Hue sobre las tablas cargadas, por ejemplo:
<p align="center"> <img s$rc="./images/ejemplo_hue_consultando_migracion_nifi_dim_cliente.png" width="auto" height="auto"> </p>
<p align="center"> <img src="https://i.ibb.co/C57bWrkr/ejemplo-hue-consultando-migracion-nifi-dim-cliente.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/C57bWrkr/ejemplo-hue-consultando-migracion-nifi-dim-cliente.png)

<p align="center"> <img s$rc="./images/ejemplo_hue_consultando_migracion_nifi_dim_fecha.png" width="auto" height="auto"> </p>
<p align="center"> <img src="https://i.ibb.co/zhxmDqxR/ejemplo-hue-consultando-migracion-nifi-dim-fecha.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/zhxmDqxR/ejemplo-hue-consultando-migracion-nifi-dim-fecha.png)

<p align="center"> <img s$rc="./images/ejemplo_hue_consultando_migracion_nifi_dim_sucursal.png" width="auto" height="auto"> </p>
<p align="center"> <img src="https://i.ibb.co/mCZ2Vgrx/ejemplo-hue-consultando-migracion-nifi-dim-sucursal.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/mCZ2Vgrx/ejemplo-hue-consultando-migracion-nifi-dim-sucursal.png)



Al utilizar esta estrategia nos damos cuenta que Apache NiFi destaca por su interfaz visual intuitiva que permite diseñar, monitorear y gestionar flujos de datos mediante la utilización de procesadores, colas y controladores, haciendo "accesible" la migración a usuarios con diferentes niveles de conocimiento.    
Su arquitectura está específicamente diseñada para procesamiento en tiempo real, ofreciendo capacidades de streaming que los demás enfoques del proyecto no poseen.    
Es interesante las capacidades avanzadas de transformación de datos que ofrece al flujo, permitiendo el enriquecimiento, filtrado, y conversión de formatos sin etapas adicionales.    
Las características de backpressure y buffering automático previenen la pérdida de datos durante picos de carga o caídas de sistemas destino.   
Otra característica es que mantiene un provenance tracking exhaustivo, rastreando cada dato a través del pipeline y permitiendo auditar su procedencia y transformaciones.    
Ofreciendo un control granular de prioridades y cuello de botella, permitiendo optimizar el uso de recursos según las necesidades del caso de uso.    
Su arquitectura es escalable soportando el clustering para alta disponibilidad y mayor rendimiento.   
Por último el uso de templates y procesadores permite la reutilización y modulación.   

Por otro lado, la curva de aprendizaje inicial es significativa, requiriendo familiarización con una cantidad importante de procesadores y sus configuraciones específicas.       
La implementación consume recursos de memoria, especialmente con flujos complejos o grandes volúmenes de datos en buffering.      
Para migraciones batch simples, la sobrecarga de NiFi puede ser desproporcionada comparada con herramientas más especializadas.      
La configuración de controladores JDBC y la gestión de dependencias de librerías puede volverse compleja en entornos con múltiples fuentes de datos.      
El desempeño en transferencias masivas puras puede ser inferior al de Sqoop debido a la capa adicional de procesamiento.      
Tenga en cuenta que la administración del cluster añade complejidad operacional.   

> [!TIP]  
> Si quiere aprender mas sobre Apache NiFi diríjase al proyecto mencionado "**Enterprise Data Factory: ETL Automatizado Y Análisis Dimensional**".   

### **Migración con BASH**
Para iniciar esta migración debe ejecutar: ./ejecutar_proyecto.sh -b.   
Este script ejecutará "./data/others/bash/migrate_bcp_to_hive.sh".   

La lógica detrás del Script es sencilla:
- Se inicia en el contenedor de SQL Server el comando BCP (Bulk Copy Program) para cada tabla.

- Se descarga cada tabla y se determina su separador (',' ó ';' siguiendo la misma lógica que en Apache NiFi).    
  La ubicación de almacenamiento es "/home/OUT_DATA" del contenedor y su extensión será csv. 

- Una vez finalizada simplemente se copia el contenido de "/home/OUT_DATA" al sistema host a través del uso del comando "docker cp".    
  La carpeta a almacenar es "./others/bash/data".

- En este paso se migran los archivos csv al contenedor de Hive.

- Por último se llama a Beeline Shell para cargar el script "/home/hadoop/scripts/hql/migrar_tablas_bcp_to_hive.hql".   
  Este paso se realiza de esta manera para especificar la base de datos "proyecto_matias_alvarez_bcp_to_hive" a cargar.

> [!TIP]     
> Hay por lo menos dos opciones mejores para utilizar BCP con esta idea.   
> La primera es utilizar BCP desde el contenedor de hadoop y realizar la descarga de los dataset y almacenarlo en el data warehouse.   
> Para lograr esto hay que realizar en el Dockerfile una acción parecida al de la configuración para descargar Postgres en hive.   
> Debemos agregar la clave de GPG de Microsoft, su repositorio, actualizar los paquetes y finalmente descargar MSSQL Tools 18.   
> De esta forma podremos interactuar con BCP.   
> 
> La segunda opción se debe a la naturaleza del docker, en vez de copiar los dataset al contenedor (una vez descargados desde MSSQL), es utilizar una carpeta que contenga un volumen de tipo "bind mount" para ambos contenedores.    
> Esto significa que ambos pueden ver y interactuar con la misma, simplemente debemos cambiar el script "migrar_tablas_bcp_to_hive.hql" por la carpeta que decidamos, aunque podemos mantener la actual.    


Las ventajas de utilizar BCP son:
- Alto rendimiento
- Simplicidad y flexibilidad
- Compatibilidad con múltiples formatos de datos
- Eficiencia en la migración de datos
- Optimización para operaciones sin transacciones   
- Bajo consumo de recursos
- Control sobre la configuración de la copia
- Reducción del bloqueo de recursos

A diferencia de la migración con Apache NiFi la obtención de cada tabla en formato CSV si es lineal.
Si existe algún error el Script seguirá trabajando y no fallará generando un exit 1.
El problema principal con esta forma es que debe descargar una cantidad significativa de datos desde un punto y moverlos a otro.   

El proceso de migración se verá así:
<p align="center"> <img s$rc="./images/script_bcp_to_hive_inicio_descarga_tablas_mssql.png" width="auto" height="auto"> </p>
<p align="center"> <img src="https://i.ibb.co/Df6SLH64/script-bcp-to-hive-inicio-descarga-tablas-mssql.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/Df6SLH64/script-bcp-to-hive-inicio-descarga-tablas-mssql.png)

<p align="center"><em>Paso 1 y 2 - Inicio de la obtención de las tablas de MSSQL</em></p>

<p align="center"> <img s$rc="./images/script_bcp_to_hive_inicio_carga_a_hive.png" width="auto" height="auto"> </p>
<p align="center"> <img src="https://i.ibb.co/nMC5GCLc/script-bcp-to-hive-inicio-carga-a-hive.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/nMC5GCLc/script-bcp-to-hive-inicio-carga-a-hive.png)

<p align="center"><em>Paso 4 y 5</em></p>

<p align="center"> <img s$rc="./images/script_bcp_to_hive_final_carga_exitosa.png" width="auto" height="auto"> </p>
<p align="center"> <img src="https://i.ibb.co/JR1tMvVC/script-bcp-to-hive-final-carga-exitosa.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/JR1tMvVC/script-bcp-to-hive-final-carga-exitosa.png)

<p align="center"><em>Migración Finalizada</em></p>

<p align="center"> <img s$rc="./images/hue_consulta_fact_ventas_bcp_to_hive.png" width="auto" height="auto"> </p>
<p align="center"> <img src="https://i.ibb.co/352fmNd4/hue-consulta-fact-ventas-bcp-to-hive.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/352fmNd4/hue-consulta-fact-ventas-bcp-to-hive.png)

<p align="center"><em>Consultando la tabla Fact_Ventas de la base de datos proyecto_matias_alvarez_bcp_to_hive</em></p>

## **Gestor Del Proyecto**

Se realiza un gestor del proyecto para gestionar todo el ciclo de vida del mismo.     
La ubicación se encuentra en la carpeta raíz del proyecto bajo el nombre "ejecutar_proyecto.sh".  

> [!IMPORTANT]    
> (1)    
> Este gestor a diferencia de la mayoría de los realizados en mis proyectos contiene otro formato de argumentos.     
> (2)     
> Es importante que utilice el gestor y no efectúe la ejecución del proyecto manualmente.   

> [!TIP]  
> La decisión de utilizar bash está basada en la experiencia con otros proyectos armando distintos casos de usos de gestores.     
> En general, si no hay que gestionar muchas automatizaciones a través de la interacción con un archivo de configuración de distintos dominios usar bash simplifica el proceso.     
> Aun así, siempre depende de las necesidades de cada proyecto para tomar la mejor decisión sobre el diseño e implementación de un gestor.     

Las funcionalidades son las siguientes:

- Construir el proyecto 
  ``` bash
      $ ./ejecutar_proyecto.sh -B
  ``` 
    <p align="center"> <img s$rc="./images/ejemplo_gestor_constuir_proyecto.png" width="auto" height="auto"> </p>
    <p align="center"> <img src="https://i.ibb.co/gbLZb42K/ejemplo-gestor-constuir-proyecto.png" width="auto" height="auto"> </p>

    [Link Imagen](https://i.ibb.co/gbLZb42K/ejemplo-gestor-constuir-proyecto.png)


- Desinstalar el proyecto
  - Borrando todos los volúmenes
    ``` bash
        $ ./ejecutar_proyecto.sh -D
    ``` 
    <p align="center"> <img s$rc="./images/ejemplo_gestor_eliminando_proyecto_y_volumen.png" width="auto" height="auto"> </p>
    <p align="center"> <img src="https://i.ibb.co/BVwBLYph/ejemplo-gestor-eliminando-proyecto-y-volumen.png" width="auto" height="auto"> </p>

    [Link Imagen](https://i.ibb.co/BVwBLYph/ejemplo-gestor-eliminando-proyecto-y-volumen.png)


  - Sin borrar los volúmenes
    ``` bash
        $ ./ejecutar_proyecto.sh -d
    ``` 
    <p align="center"> <img s$rc="./images/ejemplo_gestor_eliminando_proyecto.png" width="auto" height="auto"> </p>
    <p align="center"> <img src="https://i.ibb.co/S7WGtshH/ejemplo-gestor-eliminando-proyecto.png" width="auto" height="auto"> </p>

    [Link Imagen](https://i.ibb.co/S7WGtshH/ejemplo-gestor-eliminando-proyecto.png)

- Iniciar servicios
  - Iniciar todos los servicios (no inicia ninguna migración)
    ``` bash
        $ ./ejecutar_proyecto.sh -A
    ``` 
    <p align="center"> <img s$rc="./images/ejemplo_gestor_iniciar_todos_los_servicios.png" width="auto" height="auto"> </p>
    <p align="center"> <img src="https://i.ibb.co/7J3DyFN5/ejemplo-gestor-iniciar-todos-los-servicios.png" width="auto" height="auto"> </p>

    [Link Imagen](https://i.ibb.co/7J3DyFN5/ejemplo-gestor-iniciar-todos-los-servicios.png)

  - Iniciar solo Hadoop+Hive[postgreSQL]+HUE+MSSQL.
      ``` bash
          $ ./ejecutar_proyecto.sh -C
      ``` 
    <p align="center"> <img s$rc="./images/ejemplo_gestor_iniciar_ecosistema_hadoop.png" width="auto" height="auto"> </p>
    <p align="center"> <img src="https://i.ibb.co/WN9R7XyK/ejemplo-gestor-iniciar-ecosistema-hadoop.png" width="auto" height="auto"> </p>

    [Link Imagen](https://i.ibb.co/WN9R7XyK/ejemplo-gestor-iniciar-ecosistema-hadoop.png)

 
> [!TIP]    
> Al momento de iniciar por primera vez Apache Hive creará las bases de datos y sus esquemas.  

- Detener todos los servicios 
  ``` bash
      $ ./ejecutar_proyecto.sh -S
  ``` 
    <p align="center"> <img s$rc="./images/ejemplo_gestor_detener_todos_los_servicios.png" width="auto" height="auto"> </p>
    <p align="center"> <img src="https://i.ibb.co/3m02YmKn/ejemplo-gestor-detener-todos-los-servicios.png" width="auto" height="auto"> </p>

    [Link Imagen](https://i.ibb.co/3m02YmKn/ejemplo-gestor-detener-todos-los-servicios.png)

- Iniciar Migraciones
  - Migración con Apache NiFi
    ``` bash
        $ ./ejecutar_proyecto.sh -n
    ``` 
    <p align="center"> <img s$rc="./images/ejemplo_nifi_cargando_template.png" width="auto" height="auto"> </p>
    <p align="center"> <img src="https://i.ibb.co/23y8cwtT/ejemplo-nifi-cargando-template.png" width="auto" height="auto"> </p>

    [Link Imagen](https://i.ibb.co/23y8cwtT/ejemplo-nifi-cargando-template.png)


  - Migración con Apache Sqoop
      ``` bash
          $ ./ejecutar_proyecto.sh -s
      ```
    <p align="center"> <img s$rc="./images/ejemplo_gestor_migrar_sqoop.png" width="auto" height="auto"> </p>
    <p align="center"> <img src="https://i.ibb.co/n8Vgp0HR/ejemplo-gestor-migrar-sqoop.png" width="auto" height="auto"> </p>

    [Link Imagen](https://i.ibb.co/n8Vgp0HR/ejemplo-gestor-migrar-sqoop.png)

  - Migración con bash
      ``` bash
          $ ./ejecutar_proyecto.sh -b
      ```  
    <p align="center"> <img s$rc="./images/ejemplo_gestor_migrar_bash.png" width="auto" height="auto"> </p>
    <p align="center"> <img src="https://i.ibb.co/MkJT5ptF/ejemplo-gestor-migrar-bash.png" width="auto" height="auto"> </p>

    [Link Imagen](https://i.ibb.co/MkJT5ptF/ejemplo-gestor-migrar-bash.png)

- Modo de ayuda
  ``` bash
      $ ./ejecutar_proyecto.sh -h
  ``` 
  <p align="center"> <img s$rc="./images/ejemplo_gestor_mensaje_de_ayuda.png" width="auto" height="auto"> </p>
  <p align="center"> <img src="https://i.ibb.co/pjpgtc6r/ejemplo-gestor-mensaje-de-ayuda.png" width="auto" height="auto"> </p>

  [Link Imagen](https://i.ibb.co/pjpgtc6r/ejemplo-gestor-mensaje-de-ayuda.png)

> [!IMPORTANT]    
> El proyecto verifica si las configuraciones o migraciones fueron realizadas previamente, en caso negativo lo realiza y en caso positivo no.   
> Lo mismo si inicia servicios, si este se encuentra Online no se vuelve a iniciar.

Para llevar a cabo todo este proceso se utiliza un archivo de configuración llamado conf.dat.    
El mismo se divide en "secciones" donde se define una característica en especial, de esta forma se tiene el archivo de configuración ordenado.      
Se definen a través de un sistema de doble corchetes.     
Estas secciones son:  
- **[[CONF]]** : Propiedades relacionadas a configuraciones, para el proyecto hace referencia a si se construyeron los servicios y si algún servicio fue configurado.  
- **[[MIGRATES]]** : Propiedades relacionadas a las migraciones. En nuestro caso definen si ya se realizó la migración con algún servicio. Evita realizar nuevamente la migración.
- **[[DIRS]]** : Propiedades relacionadas a rutas de interés del proyecto.  
- **[[FILES]]** : Propiedades relacionadas a archivos de interés del proyecto.
- **[[DB-NAMES]]** : Propiedades relacionadas a las distintas bases de datos del proyectos.
- **[[SERVICES-NAMES]]** : Nombre de los servicios definidos en el docker-compose.yml.
- **[[SERVICES-HOSTS]]** : Nombre de host de los servicios definidos en docker-compose.yml.
- **[[UTILS]]** : Propiedades de utilidad para el gestor, por ejemplo, cantidad de reintentos para la carga del template de Apache NiFi al canvas.
- **[[HADOOP-CONF]]** : Propiedades relacionadas al ecosistema Hadoop, por ejemplo, cantidad de datanodes, namenodes, replicas, etc.
- **[[PROJECT]]** : Información del proyecto.

Encontrará que en algunas secciones se dejan explicaciones y precauciones de uso.  

<p align="center"> <img s$rc="./images/ejemplo_conf_data_procesado.png" width="auto" height="auto"> </p>
<p align="center"> <img src="https://i.ibb.co/238v1ZsY/ejemplo-conf-data-procesado.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/238v1ZsY/ejemplo-conf-data-procesado.png)



> [!CAUTION]   
> No recomiendo modificar los nombres de los servicios, host, etc, en docker-compose.yml.   
> En caso que lo haga debe actualizar los nuevos valores en conf.dat en su correspondiente propiedad.   
> El gestor del proyecto se alimenta de estos valores para inicializar todos los procesos, ya sea iniciar todos los servicios y nodos hasta iniciar todas las migraciones.   

## **Cómo Ejecutar el Proyecto**
Una vez descargado y clonado el proyecto, realice lo siguiente:

``` bash
  # 0. Cambie el nombre a la carpeta del proyecto, esto puede ayudar a evitar ciertos errores
  $ mv $DIR_DEL_PROYECTO /home/proyecto_migracion_matias_alvarez 
  
  # Ingrese a la nueva ubicación
  $ cd /home/proyecto_migracion_matias_alvarez 

  # 1. De permisos de ejecución a los scripts bash
  $ chmod +x ejecutar_proyecto.sh
  $ chmod +x paso_0_descargar_binarios.sh
  $ chmod +x data/others/bash/scripts/migrate_bcp_to_hive.sh

  # 2. Descargue los binarios y construya los servicios
  $ ./paso_0_descargar_binarios.sh && ./ejecutar_proyecto.sh -B

  # 3. Inicie la migración de su interés
  $ ./ejecutar_proyecto.sh -s # Migración con Sqoop
  $ ./ejecutar_proyecto.sh -b # Migración con Bash
  $ ./ejecutar_proyecto.sh -n # Migración con NiFI
                              # Debe realizar la migración desde la webUI de NiFi
                              # Recuerde que tiene la explicación en la sección de migraciones

  # 4. Si desea consultar las migraciones, vaya a su navegador e ingrese a :
  http://localhost:8888/hue # NOTA: es posible que deba crear un usuario y contraseña, utilice para las dos "hadoop", sin comillas.  
                            # En caso que no pueda ingresar a través de localhost ejecute hostname -I | awk '{print $1}' y cambie
                            #  el valor de localhost por la salida del mismo

  # 5. Una vez satisfecho su curiosidad puede eliminar el proyecto
  $ ./ejecutar_proyecto.sh -D # Eliminando todos los volúmenes (recomendado)
  $ ./ejecutar_proyecto.sh -d # Sin eliminar los volúmenes

``` 

> [!IMPORTANT]  
> Tenga en cuenta que la descarga de los servicios requieren tiempo y espacio en la máquina host.      
> La primera vez al crear todos los contenedores puede llevar un tiempo considerable dependiendo de las característica de su computadora, sistema host a utilizar (WSL o unix), hardware, etc.        
> En mi caso cuento con 32GB de RAM DDR4, procesador i5 7400, 2TB HDD 7200RMP y 250GB SSD y 500GB HDD 5400RPM.  
> Al usar el disco SSD el proyecto tarda entre 5 y 10 minutos en construirse (con servicios ya descargados), caso contrario a si utilizo los HDDs donde el tiempo final crece mucho.   
> Por otro lado, con el resto de los componentes es suficiente para que todo funcione a la vez sin generar cuelgues o problemas.     
> Aún as, recomendaría iniciar el proyecto si se tiene por lo menos 8 GB de RAM ya que con menos los servicios serían inestables (y se deberían iniciar los servicios de migración por partes además de hacerlo con menos servicios de hadoop, por ejemplo, posiblemente iniciar solo un datanode).   

### **¿Qué hacer si todo falla?**
En el caso que el gestor falle o los tiempo de espera no son suficiente para su caso de uso deberá realizar las siguientes acciones manuales:   

> [!TIP]     
> Recuerde ignorar el símbolo '$'.      
> Para la ubicación del proyecto se asume que se encuentra en /home bajo el nombre recomendado "proyecto_migracion_matias_alvarez".     
> Recuerde que no realizar el cambio de nombre puede generar que el script gestor no se ejecute de forma correcta.   

``` bash
  # Diríjase al directorio raíz del proyecto 
  $ cd /home/proyecto_migracion_matias_alvarez  # o en la ruta que se encuentre

  ### Descargue los binarios 
  ## Desde el script propuesto
  $ ./paso_0_descargar_binarios.sh

  ## En caso que no funcione el script
  # Descargar Hadoop 3.4.1 (cambie la ruta "/home/proyecto_migracion_matias_alvarez" por la que utilice pero mantenga data/.../bin)
  $ wget -P "/home/proyecto_migracion_matias_alvarez/data/hadoop/bin" "https://dlcdn.apache.org/hadoop/common/hadoop-3.4.1/hadoop-3.4.1.tar.gz"
  # Descargar Hive 3.1.3
  $ wget -P "/home/proyecto_migracion_matias_alvarez/data/hive/bin" "https://archive.apache.org/dist/hive/hive-3.1.3/apache-hive-3.1.3-bin.tar.gz"

  # Descomprimir Hadoop
  $ tar -xzf "/home/proyecto_migracion_matias_alvarez/data/hadoop/bin/hadoop-3.4.1.tar.gz" -C "/home/proyecto_migracion_matias_alvarez/data/hadoop/bin/"
  # Descomprimir Hive
  $ tar -xzf "/home/proyecto_migracion_matias_alvarez/data/hive/bin/apache-hive-3.1.3-bin.tar.gz" -C "/home/proyecto_migracion_matias_alvarez/data/hive/bin/"

  # Construya los servicios
  $ docker compose up --build --no-start # Es importante que utilice --no-start 

  # Inicie Hadoop
  $ docker start namenode_proyecto_migracion_matias_alvarez && sleep 15 \
    docker start datanode_proyecto_migracion_matias_alvarez_1 && sleep 15 \
    docker start datanode_proyecto_migracion_matias_alvarez_2 && sleep 15 \
    docker start datanode_proyecto_migracion_matias_alvarez_3 && sleep 15 \
    docker start resourcemanager_proyecto_migracion_matias_alvarez && sleep 15 \
    docker start nodemanager_proyecto_migracion_matias_alvarez && sleep 15 

  # Creamos la carpeta para el almacén de datos y le damos permisos a hive
  $ docker exec -ti namenode_proyecto_migracion_matias_alvarez /usr/local/hadoop/bin/hdfs dfs -mkdir -p /user/hive/warehouse &&  \
    docker exec -ti namenode_proyecto_migracion_matias_alvarez /usr/local/hadoop/bin/hdfs dfs -chown hive:hive /user/hive/warehouse  && \
    docker exec -ti namenode_proyecto_migracion_matias_alvarez /usr/local/hadoop/bin/hdfs dfs -chmod -R 777 /user/hive/warehouse 

  # Iniciamos Postgres (debe iniciarse antes que Hive)
  $ docker start postgres_proyecto_migracion_matias_alvarez && sleep 20

  # Iniciamos Apache Hive
  $ docker start hive_server_proyecto_migracion_matias_alvarez && sleep 20

  # Creamos el directorio temporal
  $ docker exec -ti hive_server_proyecto_migracion_matias_alvarez /usr/local/hadoop/bin/hdfs dfs -mkdir /tmp

  # Le damos permisos
  $ docker exec -ti hive_server_proyecto_migracion_matias_alvarez /usr/local/hadoop/bin/hdfs dfs -chmod -R 777 /tmp && sleep 47 

  # Creamos las bases de datos y su esquemas
  $ docker exec -ti hive_server_proyecto_migracion_matias_alvarez bash -c "beeline -u jdbc:hive2://localhost:10000 -n hadoop -p hadoop -f /home/hadoop/scripts/hql/crear_db.hql" && \
    docker exec -ti hive_server_proyecto_migracion_matias_alvarez bash -c "beeline -u jdbc:hive2://localhost:10000 -n hadoop -p hadoop -f /home/hadoop/scripts/hql/crear_tablas.hql" && \
    docker exec -ti namenode_proyecto_migracion_matias_alvarez /usr/local/hadoop/bin/hdfs dfs -chown -R nifi:nifi /user/hive/warehouse/proyecto_matias_alvarez_nifi_to_hive.db 

  # Iniciamos MSSQL
  $ docker compose start sql_server_proyecto_migracion_matias_alvarez && sleep 150 # Se le da un tiempo necesario para que se inicie y configure

  # Creamos la base de datos y poblamos el modelo dimensional
  $ docker exec -ti sql_server_proyecto_migracion_matias_alvarez bash -c "/home/bash_script/cargar_script.sh && /home/bash_script/procesar_y_cargar_modelo_dimensional.sh" 

  ### Procesos de migración

  ## Apache NiFi
  # Iniciamos NiFi
  $ docker start nifi_proyecto_migracion_matias_alvarez && sleep 60

  # Cargamos el Template
  $ docker exec -ti nifi_proyecto_migracion_matias_alvarez bash -c "/opt/nifi/nifi-current/templates/cargar_template.sh"

  # Ahora se puede ir a localhost:8080/nifi y seguír el proceso explicado en su correspondiente sección del proyecto.   

  ## Apache Sqoop
  # Iniciamos el contenedor
  $ docker start sqoop_proyecto_migracion_matias_alvarez && sleep 5

  # Creamos la carpeta libjars
  $ docker exec -ti sqoop_proyecto_migracion_matias_alvarez mkdir /home/hadoop/libjars

  # Iniciamos la migración
  # Opcion 1 (desde fuera del contenedor)
  $ docker exec -ti -u hadoop sqoop_proyecto_migracion_matias_alvarez bash -c "/home/hadoop/scripts/migrate_db.sh"

  # Opcion 2 (desde adentro del contenedor)
  $ docker exec -ti -u hadoop sqoop_proyecto_migracion_matias_alvarez bash
  $ ./home/hadoop/scripts/migrate_db.sh 
  
  # Bash (a través de BCP)
  $ ./data/others/bash/scripts/migrate_bcp_to_hive.sh

  # Iniciar los servicios de monitoreo
  docker start hue_proyecto_migracion_matias_alvarez pgadmin_proyecto_migracion_matias_alvarez

  # Eliminar el proyecto
  docker compose down -v
``` 

> [!CAUTION]   
> Darle todos los permisos a la carpeta (y subcarpetas) de /user/hive/warehouse y de /tmp para Hive es un error, pero dado que es un proyecto no es un problema.   
> Tenga en cuenta que en un entorno real no debe realizar esta acción.     

## **Conclusión**
El objetivo principal de migrar el data warehouse relacional hacia un entorno distribuido se cumplió exitosamente mediante la implementación de un cluster Hadoop pseudo-distribuido compuesto por un NameNode, tres DataNodes, ResourceManager y NodeManager.    
Esta arquitectura no solo proporcionó la base para el almacenamiento distribuido con replicación triple, sino que establece el procesamiento paralelo mediante YARN y MapReduce.   
La elección de construir los componentes desde los binarios oficiales para Hadoop, Hive y Sqoop, en lugar de utilizar imágenes preconfiguradas, dio pie a aprender y entender las distintas configuraciones necesarias para distintos casos de usos, como la configuración para un motor de procesamiento específico, memorias, etc.  
 
La capa de data warehouse se realizó con la versión de Apache Hive 3.1.3, configurado con un metastore en PostgreSQL 17.5, permitiendo ejecutar consultas SQL sobre los datos distribuidos en HDFS.      

Para esta implementación también se consideraron aspectos como la gestión de memoria para tareas MapReduce (4GB para Map y 8GB para Reduce) y la configuración de YARN para una gestión eficiente de recursos.    
Se realiza la integración de Apache Hue que proporciona una interfaz accesible para cualquier usuario del negocio, permitiendo además expandir distintos formatos/motores de consulta si se deseara.  

Otros de los objetivos logrados fue el diseño e implementación de múltiples estrategias de migración, cada una con sus ventajas específicas y casos de uso.     

- Apache Sqoop demostró su eficiencia en la migración masiva mediante jobs MapReduce paralelizados, manejando automáticamente la creación de metadatos en Hive y la transferencia optimizada de datos.   

- Apache NiFi, por su parte, ofreció una solución de orquestación visual con capacidades de transformación en tiempo real, manejo de errores y monitoreo granular de cada paso del proceso.    

- La utilización de BCP mostró otra manera de gestionar la migración pero mas orientado a la migración de partes criticas del almacén de datos, el enfoque utilizado si bien simplifica el proceso de migración recuerde que lo correcto sería instalar las herramientas de MSSQL y realizar la descarga directamente conectandose al servidor.   

Para lograr llevar a cabo la implementación del proyecto se debieron superar distintos desafíos técnicos.   
Desde la configuración manual de Hadoop en Ubuntu 22.04 hasta la integración de componentes heterogéneos.   
Se aplicaron distintas estrategias para solucionar problemas como el de compatibilidad de dependencias en NiFi, el manejo de permisos multi-usuario sin Kerberos, errores en Apache Sqoop basado en la falta de driver de Postgres, detectar y aplicar todas las configuraciones necesarias para cada archivo de configuración, etc.     

Para gestionar el ciclo de vida del proyecto se desarrolló un gestor que interactúa con archivo de configuración llamada conf.dat que permite automatizar todo el proceso necesario.
De esta forma no solo se simplifica la operación del sistema sino que incorpora mejores prácticas de DevOps/DataOps, permitiendo despliegues consistentes, monitoreo del estado del cluster y gestión de migraciones.     

Desde la perspectiva de calidad de datos, el proyecto implementó mecanismos de validación, manejo de errores y preservación de la integridad durante todo el proceso de migración.   

> [!TIP]   
> Recuerde aplicar la verificación del safe mode de Hadoop, realizar las estrategias de balanceo y la gestión de réplicas aseguran la confiabilidad del sistema en producción.   
> Estas buenas prácticas no son únicas de este proyecto sino para cualquier ecosistema hadoop en el que se encuentre.       

También se realizó una documentación exhaustiva, incluyendo procedimientos de instalación, configuración y operación, garantizando la mantenibilidad y escalabilidad de las soluciones realizadas.    

Los resultados obtenidos validaron la efectividad del enfoque multi-estrategia para migraciones Big Data.    
La implementación demostró capacidad de escalabilidad significativa con configuración optimizada, estableciendo una base sólida para analytics avanzado.    
El análisis comparativo de las tres estrategias de migración permitió documentar trade-offs críticos: Sqoop para transferencias masivas batch con máxima velocidad, NiFi para transformaciones complejas en tiempo real con monitoreo granular, y BCP para casos específicos que requieren precisión absoluta.    
La solución logró reducir drásticamente los tiempos de procesamiento de consultas complejas mientras garantizaba integridad de datos durante la transición, validando que la selección estratégica de herramientas según el caso de uso específico es fundamental para el éxito en proyectos de migración a entornos distribuidos.    

Como resultado final se obtiene una plataforma de datos que permite a la organización aprovechar las oportunidades del entorno big data.   
La arquitectura implementada soporta no solo los requerimientos actuales sino que proporciona la flexibilidad para incorporar nuevas fuentes de datos, herramientas de procesamiento y casos de uso analítico.   

## **Otros Proyectos**   
En esta sección encontrará los distintos proyecto que he realizado, puede ver el de su interés o aquellos que permiten solucionar alguna problematica de su empresa.   
Cada uno de ellos representan arquitecturas de referencia diseñadas específicamente para resolver problemáticas empresariales reales como: lentitud en procesos de datos, mala gobernanza o calidad de datos después de aplicar procesos de transformación, reporting inconsistente, infraestructuras frágiles y con falta de escalabilidad, problemas disponibilización de datos, patrones correctos de modelados, almacén de datos correcto para su caso de uso y su implementación, migración a entornos big data, etc.   

Cada desarrollo ofrece una solución completa (end-to-end), robusta y eficiente, implementada con tecnología de vanguardia y explicada en detalle desde el principio hasta el final.    
Encontrarás documentación exhaustiva que cubre la toma de decisiones, diseño arquitectónico, selección de tecnologías y proceso de implementación, complementada con fundamentos teóricos para facilitar su comprensión tanto para perfiles técnicos como de negocio.  
Puede utilizar la tabla de contenido para avanzar a las secciones de su interés y observar las imagenes de ejecución real del proyecto a medida que avanza en el.   

Todos los proyectos se resuelven de forma automatizada ya que incorporan un gestor CLI que automatiza completamente el despliegue, configuraciones, operaciones y cualquier otra necesidad.    
De esta forma con un solo comando cualquier usuario puede tener el sistema funcionando en minutos, sin necesidad de intervención manual o conocimiento técnico especializado, permitiendo evaluar la solución en condiciones reales de operación.

Recuerde que estas implementaciones no son solo demostraciones técnicas, sino propuestas prácticas y extrapolables que muestran diferentes enfoques para resolver desafíos complejos en entornos empresariales.

Le invito a explorar los repositorios para descubrir cómo estas soluciones pueden aplicarse en su contexto específico.   

Estos Proyectos son:   
- **Enterprise Streaming Platform - Arquitectura Kappa: Procesamiento En Tiempo Real Para Mu Online**       
   Enfocado para organizaciones que enfrentan desafíos críticos en la transformación de flujos masivos de datos operativos en inteligencia empresarial accionable en tiempo real.    
   Empresas que dependen de plataformas digitales y sistemas transaccionales sufren consecuencias directas por la incapacidad de procesar eventos en tiempo real como: pérdida de oportunidades de monetización por falta de personalización inmediata, experiencias de usuario subóptimas que impactan retención, toma de decisiones reactiva basada en datos históricos en lugar de insights actualizados, e ineficiencias operativas por arquitecturas batch tradicionales que introducen latencias de horas o días.    
   El status quo de procesamiento por lotes limita la capacidad de reaccionar a patrones emergentes y comportamientos críticos, mientras la falta de escalabilidad en sistemas monolíticos impide manejar picos de carga impredecibles, resultando en pérdida de datos valiosos y erosión de la ventaja competitiva.   

   La solución implementa una plataforma de streaming enterprise que redefine el procesamiento de eventos mediante arquitectura Kappa completa, transformando datos operativos en inteligencia empresarial sub-minuto.    
   El núcleo tecnológico integra un cluster Kafka 3.7.2 con protocolo KRaft que elimina la dependencia de ZooKeeper garantizando 99.95% de disponibilidad y throughput de +10K eventos/segundo y menos gasto de recursos y fallos de un solo punto al evitar ZooKeeper, Apache Spark 3.5.7 con Structured Streaming para procesamiento exactly-once con micro-lotes de 30 segundos, y Delta Lake 3.3.2 con transacciones ACID y time travel para análisis históricos.     
   Un simulador avanzado modela entidades complejas con coherencia fuerte a través de pseudo-ORM personalizado y sistema de caché LRU que reduce consultas a base de datos en 80%, mientras la arquitectura sigue el flujo completo desde generación de eventos hasta almacenamiento multi-capa con MongoDB para auditoría paralela.   

   La automatización integral abarca gestor Bash unificado con comandos para despliegue completo en 5 minutos, orquestación Docker con 8 servicios containerizados y health checks automáticos, sistema de logs asíncrono con reducción del 70% en impacto I/O, y checkpointing robusto para garantizar procesamiento exactly-once.     
   Las innovaciones en gestión de datos incluyen coherencia fuerte sin distributed transactions mediante patrón CQRS optimizado, cache warming predictivo  basado en patrones temporales (precarga la memoria caché con datos que se espera que se necesiten), schema evolution sin downtime para migración gradual en streaming, graceful degradation que mantiene funcionalidad crítica durante fallos parciales y graceful shutdown para apagado seguro.     

   Las capacidades de escalabilidad demuestran escalado horizontal ilimitado para picos de carga con distribución automática, tolerancia a fallos N-1 en cluster Kafka con replicación factor 3, procesamiento distribuido en cluster Spark, y almacenamiento multi-capa que separa operacional, RAW y procesado.     

   Tecnologías: Python 3.12, Apache Kafka 3.7.2 (KRaft), Apache Spark 3.5.7, Delta Lake 3.3.2, MongoDB 8.0.9, SQLite3, Docker 28.2.2, Bash 5.2.21, con componentes especializados de procesamiento (Structured Streaming, Micro-batches, Watermarks), almacenamiento (Delta Lake ACID, MongoDB Document Store), mensajería (Kafka KRaft Cluster, Exactly-Once Semantics), y dependencias críticas como Spark SQL Kafka 0.10, Delta Spark, y Kafka Clients.

- **Plataforma de Datos Empresarial: Pipeline E2E, ETL Vectorizado, Orquestación Airflow, DW Dimensional y BI**
  Enfocado para organizaciones que enfrentan desafíos críticos en la gestión integral de datos empresariales, donde la información proveniente de múltiples fuentes operativas (ventas, compras, proveedores, empleados, gastos) converge sin una estrategia unificada.   
  Estas empresas sufren consecuencias directas como reporting inconsistente entre áreas, procesos ETL manuales que consumen días de procesamiento y son propensos a errores, falta de visibilidad unificada del negocio para la toma de decisiones estratégicas, y arquitecturas frágiles sin automatización que imposibilitan la escalabilidad.   
  La incapacidad para transformar datos crudos distribuidos en inteligencia accionable impacta directamente en la ventaja competitiva y eficiencia operacional, generando pérdidas financieras por decisiones basadas en información desactualizada o incompleta.

  La solución implementa una plataforma de datos empresarial completa que transforma datos operativos en inteligencia estratégica mediante un pipeline E2E automatizado.   
  El núcleo tecnológico integra un framework ETL modular en pandas con procesamiento vectorizado que acelera transformaciones en 40% y mejora la calidad de datos en 85%, procesando datasets heterogéneos (CSV, XLSX, etc) con detección automática de encoding y separadores (en caso de ser necesario).   
  La orquestación con 5 DAGs complejos en Apache Airflow logra 70% de mejora en velocidad mediante procesamiento concurrente y automatiza +20 horas semanales de trabajo manual, mientras el data warehouse dimensional Kimball implementado en SQL Server con SCD Tipo 2 optimiza el rendimiento de consultas en 60% y garantiza historización completa.

  La arquitectura en capas segmenta responsabilidades mediante redes Docker especializadas, donde la capa de orquestación gestiona Airflow con metadatos en MySQL y procesamiento Python, la capa de almacenamiento implementa el DW con modelo dimensional y sistema de comunicación event-driven, y la capa de visualización proporciona BI self-service con Apache Superset.   
  El sistema identifica y corrige 95% de incidencias en tiempo real mediante validación multi-capa que incluye detección de outliers por método IQR, gestión avanzada de duplicados (directos y no directos) con trazabilidad completa, normalización de formatos geográficos y desnormalización inteligente de fechas, nombres, productos y sociedades.

  La innovación clave incluye el sistema de comunicación event-driven mediante Listener Python que garantiza coordinación síncrona entre Airflow y SQL Server a través de base de datos dedicada, permitiendo solicitudes de creación de infraestructura, procesamiento de áreas de preparación y carga dimensional con confirmación de estado en tiempo real.   
  El framework de calidad establece data lineage completo desde datos brutos hasta dashboards ejecutivos mediante columnas de auditoría especializadas (Error_{campo}, {ID}_Actualizado, {ID}_Correcto), mientras el gestor CLI (en python usando el modulo Click) automatiza el ciclo de vida completo desde despliegue containerizado hasta operaciones de DAGs y monitoreo de servicios.

  Métricas de impacto cuantificables reportan procesamiento de 11 datasets empresariales con +50 atributos mediante +15 scripts especializados, eliminación de 20 horas semanales de trabajo manual, identificación y corrección de 12 tipos de errores críticos con trazabilidad completa en tablas auxiliares (tbl_errores), y establecimiento de un nuevo estándar de confiabilidad para la toma de decisiones ejecutivas.    
  La plataforma proporciona capacidades de self-service para usuarios no técnicos mediante dimensiones y hechos conformados en esquema estrella con Enterprise Bus Matrix definido, mientras el sistema de comunicación garantiza resiliencia mediante patrón productor-consumer con tabla de mensajes y estados (pendiente/procesado, OK/FAIL/ALREADY DONE).

  Tecnologías: Python 3.11-3.12, Apache Airflow 2.10.3, SQL Server 2022, MySQL 8.4.3, Apache Superset 3.1.3, Docker 26.1.1, con componentes especializados de procesamiento (pandas 2.1.4, numpy 1.26.3, chardet, openpyxl), almacenamiento (modelo dimensional Kimball, SCD Tipo 2, triggers, procedimientos almacenados, tablas auxiliares), orquestación (DAGs con BranchPythonOperator, TriggerDagRunOperator, PythonOperator y BashOperator) y sistema de comunicación (Listener). 

- **Sistemas de Replicación MySQL Enterprise: Alta Disponibilidad, Escritura y Automatización Avanzada**    
  Enfocado para organizaciones que dependen de bases de datos críticas que enfrentan desafíos operativos severos en gestión de alta disponibilidad y escalabilidad.   
  Las configuraciones manuales de replicación consumen horas de especialistas y son propensas a errores humanos que generan downtime costoso.   
  La falta de automatización en failover y recuperación ante desastres impacta directamente la continuidad del negocio, mientras la incapacidad para escalar dinámicamente limita el crecimiento y adaptación a demandas fluctuantes.   
  Sistemas legacy sin monitoreo unificado imposibilitan la detección temprana de problemas, generando pérdidas financieras por interrupciones no planificadas y afectando la experiencia del usuario final.   

  Se diseña e implementa una plataforma enterprise de replicación MySQL que redefine la gestión de bases de datos distribuidas mediante automatización integral.   
  La misma implementa 4 arquitecturas avanzadas (Maestro-Esclavo, Maestro-Maestro, Circular, Grupo) con capacidades de failover automático en menos de 30 segundos y sistema de versionado con snapshots para rollback inmediato, también permite configurar el nivel de sincronización.       
  La solución combina scripts Bash que reducen despliegues de horas a segundos y eliminan 90% de errores de configuración manual, con framework Python especializado que aplica patrones Singleton y Observer para validación de consistencia transaccional entre nodos.   
  La arquitectura diferenciadora incluye sistema de gestión de ciclo de vida completo que automatiza configuración, operación y mantenimiento de clusters, escalado dinámico de 1 a 9 nodos con distribución inteligente de carga y tolerancia a fallos N-1, stack de monitoreo enterprise con Prometheus, Grafana y cAdvisor que reduce detección de problemas en 70% mediante métricas en tiempo real, implementación de replicación por grupo con algoritmos de consenso para alta disponibilidad automática, e integración MySQL Router con AdminAPI e InnoDB Cluster para enrutamiento inteligente de conexiones.   
  Los procesos de automatización clave abarcan configuración automática de métodos de replicación (Bin-Log y GTID) según topología, bootstrapping inteligente que adapta procedimientos por tipo de nodo y modelo, sistema de backups versionado con gestión de estados y recuperación granular, y framework de testing que valida consistencia transaccional y detecta inconsistencias pre-producción.    
  Métricas de impacto cuantificables: 90% reducción en errores de configuración, failover automático en menos de 30 segundos, 99.95% uptime, 40% mejora en rendimiento de escritura, 70% reducción en tiempo de detección de problemas.

  Tecnologías: MySQL 8.4.3 (Server, Router, Shell, AdminAPI), Docker, Python 3.10-3.12, Bash 5.1.16, Prometheus 3.2.0, Grafana 11.5.2, cAdvisor 0.49.1, SQLAlchemy, MySQL-Connector-Python, Docker-Compose

- **Enterprise Data Factory: ETL Automatizado Y Análisis Dimensional**     
  Enfocado a empresas de distribución multicanal con graves problemas de calidad de datos que le impiden la realización de análisis confiables, creando reporting inconsistente entre áreas, con realización de procesos ETL manuales propensos a errores que consumen días de procesamiento, y falta de visibilidad unificada del negocio para la toma de decisiones estratégicas.    
  Es la versión paralela de "Enterprise Streaming Platform - Arquitectura Kappa: Procesamiento En Tiempo Real Para Mu Online" pero utilizando otras tecnologías.   

  Se abordará una arquitectura frágil sin automatización, con fuentes de datos dispersas en formatos inconsistentes, duplicados críticos en registros maestros, falta de integridad referencial, y incapacidad para escalar procesamientos que realizan transformaciones manuales sin trazabilidad de errores que generaban desconfianza en los datos.       
  Se implementa una plataforma ETL industrializada que transforma los procesos manuales en flujos automatizados, reduciendo tiempos de procesamiento de días a minutos mediante grupos especializados en Apache NiFi con transformaciones multi-estrategia (ANSI SQL, Groovy, RecordPath y Expresiones REGEX).      
  Cada FlowFile es enriquecido con metadatos dinámicos que permiten enrutamiento automático y procesamiento contextual a través del lenguaje de expresión NiFi, permitiendo bifurcaciones condicionales y manejo granular de errores.        
  Se implementa controladores especializados para las conexiones JDBC optimizadas y la creación de esquema y serialización eficiente.      
  Los esquemas serán capas dinámica progresivas (Inicial, Intermedio, Final) que se adaptan a cada etapa de transformación manteniendo integridad de datos.     
  Cada transformación mantiene trazabilidad completa mediante columnas de error especializadas que permiten auditar el cambio de cada dato desde su origen hasta el modelo dimensional, facilitando la identificación de problemas upstream y la recuperación de falsos positivos.
  Se configura la infraestructura para procesamiento masivo sin pérdida de datos.    
  Se diseña e implementa un DW a través del modelado dimensional propuesto por Kimball con historización completa a través de SCD Tipo 2 mediante triggers automatizados y Enterprise Bus Matrix, logrando 92% de mejora en calidad de datos mediante normalización de formatos y gestión avanzada de duplicados (directos y no directos).   
  Toda esta información permite el BI self-service con Apache Superset, que ya estará configurado, con las credenciales y base de datos a consultar.   
  Sistema completamente autogestionado con gestor Bash que orquesta ciclo completo desde despliegue containerizado, la carga del template al canvas, configuración necesario para cada servicio, etc.  

  Tecnologías: Docker, Apache NiFi 1.27, SQL Server 2022, Apache Superset 3.1.3, Adminer 5.3.0, Bash 5.2.21.
  
- **Enterprise Data Warehouse: Implementación de Arquitecturas CIF, Kimball & Data Vault 2.0**      
  Enfocado para empresas que enfrentan desafíos críticos en la selección e implementación de su arquitectura de data warehouse: corporaciones que requieren una única fuente de la verdad pero no saben si invertir en un EDW normalizado, empresas en crecimiento que necesitan agilidad analítica sin comprometer escalabilidad, y organizaciones con entornos complejos que buscan máxima flexibilidad para integrar adquisiciones y cambios regulatorios.

  Se abordará la falta de criterios objetivos para seleccionar entre arquitecturas CIF, Multidimensional o Data Vault según contexto específico, el desconocimiento de trade-offs reales entre normalización, rendimiento y flexibilidad, y la dificultad para evaluar impactos en tiempo de implementación, costos de mantenimiento y complejidad técnica antes del despliegue.

  Dado estas problemáticas se implementa una plataforma comparativa que implementa tres arquitecturas completas de data warehouse sobre el mismo dataset empresarial, permitiendo evaluación real de cada enfoque:

  - Corporate Information Factory - CIF (Inmon) - Enfoque Corporativo:   
    Se diseña e implementa un EDW normalizado en 3NF/BCNF con +70 tablas que elimina 85% de redundancia a través de un modelo entidad-relación con integridad referencial estricta.   
    Se desarrollan Data Marts dependientes con modelado dimensional y estrategia SCD Tipo 2 para historización completa.    
    Ideal para corporaciones que priorizan consistencia y gobierno de datos como única fuente de la verdad.

  - Multidimensional (Kimball) - Enfoque Ágil:       
    Se construyen Data Marts independientes con esquemas estrella y copo de nieve optimizados para análisis.   
    Se implementa Enterprise Bus Matrix con dimensiones conformadas que permiten integración futura.   
    Enfoque Bottom-Up que reduce time-to-value de meses a semanas, perfecto para empresas medianas que buscan velocidad e insights rápidos.

  - Data Vault 2.0 - Enfoque Escalable:    
    Se implementa estructura Hubs-Links-Satellites con hash SHA256 unificado a través de +45 tablas especializadas.   
    Se modela capas RAW Vault para datos crudos y Business Vault para transformaciones con reglas de negocio.   
    Optimizado para entornos dinámicos con integraciones complejas, proporcionando trazabilidad 100% de cambios.

  Todos los DW consumiran un sistema fuente en MySQL con tablas transaccionales que simulan operaciones empresariales reales.   
  Se utilizará PostgreSQL para EDW normalizado y Data Vault, ClickHouse para Data Marts dimensionales.        
  Cada base de datos soportará la carga incremental a través de estrategía con Hash SHA256 calculado en base a sus atributos.   
  Se desplegará todos los servicios a través de docker utilizando el gestor Bash que orquesta y configura el despliegue multi-arquitectura.   

  Al final del proyecto se tendrán conocimientos de selección arquitectónica a través de la evaluación de 7 dimensiones: caso de uso, tamaño organizacional, presupuesto, equipo técnico, complejidad de fuentes, tiempo de implementación y flexibilidad requerida.   

  De esta forma se proporciona evidencia concreta y métricas reales para tomar decisiones de inversión en arquitectura de datos, demostrando capacidad para evaluar trade-offs complejos y alinear tecnología con objetivos estratégicos, reduciendo la incertidumbre en proyectos de data warehouse mediante comparativa empírica de enfoques.

  Tecnologías: Docker, MySQL 8.4.3, PostgreSQL 17.5, ClickHouse 25.6.2.5, Python, Bash 5.2.21, Adminer 5.3.0, DBeaver Cloud.   

- **Disponibilización De Datos - API de catálogo de contenido: EDA, canalización ETL y FastAPI con Redis**      
  Enfocado para aquellas organizaciones que manejan grandes volúmenes de datos distribuidos que enfrentan desafíos críticos en la disponibilización de información para la toma de decisiones.   
  Que pueden todavía tener procesos manuales de transformación que consumen tiempo y son propensos a errores, mientras la falta de una API unificada limita la integración con sistemas corporativos y la experiencia de usuario final.   
  La latencia en consultas impide análisis en tiempo real y reduce la capacidad de respuesta operativa, generando reporting inconsistente entre áreas y duplicación de esfuerzos en el procesamiento de datos.   
  Esta incapacidad para acceder a información confiable y actualizada impacta directamente en la ventaja competitiva y la eficiencia operacional.

  De esta forma se implementa una solución end-to-end que transforma datos crudos distribuidos en información estructurada y disponible mediante API REST de alto rendimiento con las mejores practicas.    
  La arquitectura orientada a servicios integra un pipeline ETL automatizado con Python y Pandas que procesa miles de registros aplicando reglas de calidad basadas en análisis exploratorio (EDA) comprehensivo, eliminando valores nulos, duplicados y redundancias mediante normalización de formatos y corrección de inconsistencias, logrando 85% de mejora en calidad de datos.    
  Se diseña e implementa modelo relacional avanzado en PostgreSQL con 15 tablas normalizadas que capturan relaciones complejas entre entidades sin redundancia.    
  La API FastAPI modular con +20 endpoints organizados en dominios funcionales implementa validación estricta con Pydantic, inyección de dependencias y documentación OpenAPI automática.    
  El sistema de caché Redis con políticas de expiración diferenciadas optimiza acceso a datos frecuentes, reduciendo latencia de segundos a milisegundos y mejorando rendimiento en 60% para consultas concurrentes.    
  La solución completa se containeriza con Docker y se automatiza mediante gestor Bash unificado que orquesta el ciclo completo desde transformación hasta despliegue, incluyendo sistema resiliente con reintentos automáticos y degradación elegante ante fallos de servicios dependientes.

  Tecnologías: Docker, Python 3.12, PostgreSQL 17, FastAPI, Redis, SQLAlchemy ORM, Uvicorn, Pydantic, FastAPI-Cache2, Pandas, PickleCoder, Bash 5.2

> [!TIP]   
> Si tienes alguna duda o quieres hacer networking puedes agregarme:  
> - [**Linkedin**](https://www.linkedin.com/in/matias-alvarez-g/)   