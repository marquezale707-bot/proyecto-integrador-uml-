
# proyecto-integrador-uml-Grupo

## Descripción del proyecto

El **Sistema Integral de Gestión de Atención Universitaria (Gestión de Atención Directa)** es un proyecto que busca mejorar la forma en que se atienden las solicitudes de los estudiantes dentro de la universidad.

La idea principal es tener toda la información organizada en un solo sistema, ya que cuando los datos se manejan por separado o de forma manual pueden surgir problemas, como perder información, olvidar dar seguimiento a una solicitud, tener inconvenientes con los horarios de las citas o presentar dificultades al momento de realizar reportes.

En este proyecto trabajamos en el análisis de los requisitos, la elaboración de los diagramas UML en StarUML versión 5, el diseño de la estructura del sistema, la organización de la base de datos en SQL Server y la planificación del trabajo utilizando la metodología Scrum.

## Objetivo y alcance

### Objetivo general

Diseñar una propuesta de sistema que permita organizar mejor la atención a los estudiantes, registrar sus solicitudes, asignar a las personas encargadas de atenderlas, programar citas sin que se crucen los horarios y guardar toda la información de cada atención. También se busca que sea más fácil consultar los datos y generar reportes cuando sean necesarios.

### Alcance funcional

El sistema contará con las siguientes funciones:

* Registrar y consultar la información de los estudiantes en un solo lugar (`RF-01`).
* Registrar las solicitudes de atención que realicen los estudiantes (`RF-02`, `RF-03`).
* Asignar las solicitudes al personal encargado y permitir cambiar al responsable cuando sea necesario (`RF-04`).
* Programar, modificar y cancelar citas, verificando que los horarios estén disponibles (`RF-05`, `RF-06`).
* Consultar el estado de las solicitudes y revisar su historial de seguimiento (`RF-07`).
* Registrar los resultados de cada atención, agregar observaciones, cerrar solicitudes y permitir su reapertura cuando esté autorizada (`RF-08`).
* Administrar los usuarios del sistema y definir sus roles y permisos (`RF-09`).
* Enviar notificaciones cuando existan cambios importantes en las solicitudes o citas (`RF-10`).
* Crear reportes sobre las solicitudes recibidas, los tiempos de atención y el trabajo realizado por el personal (`RF-11`).

### Fuera del alcance

En esta parte se encuentran las funciones que no se desarrollarán dentro del proyecto:

* No se realizará la instalación del sistema en servidores reales ni se desarrollará completamente el código de la página o plataforma. El trabajo se enfoca en el análisis, los diagramas UML, el diseño del sistema y la estructura de la base de datos.
* No se incluirán funciones relacionadas con pagos, cobros de aranceles o contabilidad de la universidad.
* No se crearán aplicaciones móviles para Android o iOS ni se conectará el sistema con otras plataformas académicas que no estén contempladas en el proyecto.

## Integrantes y roles de trabajo

Como el equipo está formado por tres integrantes, algunas responsabilidades se comparten para poder cubrir los seis roles definidos en la guía del proyecto.

### Alexa Nicole Marquez Fernandez. (CARNET: 17-3920-2025)
**Roles y responsabilidades:**
* **Arquitecta de Software y Modeladora UML:** Encargada de realizar el diagrama de clases general, organizar la arquitectura del sistema y elaborar los diagramas de paquetes, componentes y despliegue.
* **Analista de Sistemas y Requisitos:** Responsable de identificar las necesidades del sistema, definir el alcance, elaborar los requisitos funcionales y no funcionales, organizar la matriz de trazabilidad y desarrollar los diagramas de comportamiento.
* **Diseñadora de Datos y Persistencia:** Encargada de diseñar el modelo lógico de la base de datos, elaborar el diccionario de datos y preparar el script SQL para SQL Server.
* **Scrum Master y Coordinadora:** Responsable de organizar las actividades del equipo, administrar el Product Backlog y los Sprint Backlogs, dar seguimiento al trabajo y coordinar las retrospectivas.
* **Analista de Procesos e Interacciones:** Encargada de revisar las reglas de negocio y analizar cómo se relacionan los diferentes procesos y usuarios dentro del sistema.
* **Responsable de Calidad, Integración y Documentación:** Encargada de revisar que las diferentes partes del proyecto estén completas y relacionadas entre sí, realizar la validación general y organizar la documentación y los archivos en el repositorio de GitHub.


## Herramientas utilizadas

Para realizar el proyecto utilizamos diferentes herramientas que nos ayudaron a organizar la información y desarrollar cada parte del trabajo:

* **StarUML versión 5.1.0:** Lo utilizamos para crear los diagramas UML y representar cómo estará organizado y cómo funcionará el sistema.
* **Microsoft SQL Server:** Se utilizará para diseñar y organizar la base de datos donde se guardará la información.
* **GitHub:** Nos sirve para guardar los archivos del proyecto, organizar los documentos y llevar un control de los cambios realizados por el equipo.

## Enlaces a documentos y diagramas

A continuación, se presenta la organización de las carpetas y documentos que forman parte del proyecto:

* **01. Análisis (`01-analisis/`)**
  * [Problema, objetivos y alcance](01-analisis/problema-y-alcance.md)
  * [Reglas de negocio y criterios de aceptación](01-analisis/reglas-y-criterios.md)
  * [Requisitos funcionales y no funcionales](01-analisis/requisitos.md)
  * [Matriz de trazabilidad](01-analisis/trazabilidad.md)

* **02. Modelado UML (`02-modelo-uml/`)**
  * [Diagramas UML: Casos de uso, Actividad, Secuencia, Comunicación, Estados, Clases, Paquetes, Componentes y Despliegue](02-modelo-uml/diagramas-uml.md)
  * [Archivo editable de StarUML (`proyecto.mdj`)](02-modelo-uml/proyecto.mdj)

* **03. Base de datos (`03-persistencia/`)**
  * [Modelo lógico de datos](03-persistencia/modelo-logico.md)
  * [Diccionario de datos](03-persistencia/diccionario-datos.md)
  * [Script de SQL Server (`Base_Instituto.sql`)](03-persistencia/Base_Instituto.sql)

* **04. Organización del proyecto con Scrum (`04-scrum/`)**
  * [Product Backlog](04-scrum/product-backlog.md)
  * [Sprint Backlogs y seguimiento](04-scrum/sprint-backlogs.md)
  * [Retrospectiva del equipo](04-scrum/retrospectiva.md)

* **05. Validación y calidad (`05-validacion/`)**
  * [05. Informe de Validación y Decisiones de Calidad](./05-%20Validaci%C3%B3n/informe-validacion-calidad.md)

* **06. Video explicativo (`06-video/`)**
  * [Guion y enlace al video de 2 minutos](06-video/README.md)

* **07. Presentación y defensa (`07-presentacion/`)**
  * [Guía de presentación y distribución de la defensa](07-presentacion/README.md)

## Instrucciones para abrir el archivo `.mdj`

Para poder ver y editar los diagramas del proyecto en StarUML, se deben seguir estos pasos:

1. Descargar el proyecto desde GitHub o descargar directamente el archivo `proyecto.mdj`, que se encuentra dentro de la carpeta `02-modelo-uml/`.
2. Abrir el programa **StarUML versión 5.1.0** o una versión compatible.
3. Seleccionar la opción **File > Open** y buscar el archivo `proyecto.mdj` que se descargó.
4. Una vez abierto, aparecerán las carpetas del proyecto en el panel izquierdo. Desde ahí se pueden seleccionar los diferentes paquetes para revisar y editar los 9 diagramas del sistema.

## Descripción del modelo de datos

Para organizar la información que utilizará el sistema, se diseñó un modelo de base de datos tomando como referencia el diagrama de clases.

Dentro de este modelo se encuentran las principales tablas que permitirán guardar la información, como usuarios, roles, permisos, estudiantes, categorías de solicitudes, solicitudes, citas, historial de solicitudes y notificaciones.

También se incluyeron tablas adicionales para relacionar los usuarios con sus roles y los roles con sus respectivos permisos.

La base de datos está organizada siguiendo la Tercera Forma Normal (3FN), con el objetivo de evitar información repetida y mantener los datos ordenados. Además, se utilizan claves primarias (PK), claves foráneas (FK) y restricciones CHECK en SQL Server para mantener las relaciones correctas y evitar registros que no cumplan con las condiciones establecidas.

## Video explicativo (2 minutos)

* **Ubicación en el repositorio:** [Carpeta `06-video/`](06-video/guion-video.md) (`01-Video.mp4`).
* **Contenido:** En el video se explica brevemente cuál es el problema que se busca solucionar dentro de la universidad, cómo funcionaría el sistema propuesto, cuáles son los diagramas UML más importantes, cómo está organizada la base de datos y qué beneficios tendría utilizar este sistema.

[![Ver video](PENDIENTE )
