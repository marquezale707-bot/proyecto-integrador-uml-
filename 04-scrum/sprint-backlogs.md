
# Sprint Backlogs y seguimiento del proyecto

[Ir a la página principal](../README.md)

En esta sección se describe cómo se organizó el trabajo del proyecto mediante cinco sprints. En cada uno se establecieron las actividades que se debían realizar y los resultados que se esperaban obtener. También se incluye el seguimiento de los avances, las dificultades encontradas y las decisiones tomadas para resolverlas.

## 1. Organización de los Sprints

* **Sprint 1 — Análisis de requisitos y definición del alcance:**
  * **Actividades:** Identificar el problema, establecer los objetivos, definir el alcance y las limitaciones del proyecto, reconocer a los actores involucrados y elaborar los requisitos funcionales (`RF-01`–`RF-11`), no funcionales (`RNF-01`–`RNF-06`), reglas de negocio, criterios de aceptación y primeros casos de uso.
  * **Resultado esperado:** Documentación correspondiente al análisis inicial, guardada en `01-analisis/`.

* **Sprint 2 — Modelado del comportamiento del sistema:**
  * **Actividades:** Desarrollar los diagramas de casos de uso, actividades, secuencia, comunicación y estados utilizando StarUML versión 5.
  * **Resultado esperado:** Diagramas que representen el funcionamiento del sistema, organizados en `02-modelo-uml/`.

* **Sprint 3 — Diseño de la estructura y arquitectura:**
  * **Actividades:** Elaborar los diagramas de clases, paquetes, componentes y despliegue, procurando que todos mantengan relación con el comportamiento definido anteriormente.
  * **Resultado esperado:** Modelos estructurales y de arquitectura almacenados en `02-modelo-uml/`.

* **Sprint 4 — Diseño de la base de datos e integración:**
  * **Actividades:** Preparar el modelo lógico, el diccionario de datos, las decisiones relacionadas con la calidad y el script de SQL Server, tomando como referencia las clases del modelo UML.
  * **Resultado esperado:** Documentos y archivos correspondientes a la base de datos, organizados en `03-persistencia/`.

* **Sprint 5 — Revisión final y presentación del proyecto:**
  * **Actividades:** Comprobar que exista coherencia entre los documentos y modelos, revisar la trazabilidad, grabar el video de 2 minutos, preparar la presentación y dejar publicado el repositorio en GitHub.
  * **Resultado esperado:** Proyecto completo, organizado y preparado para su entrega y exposición.

---

## 2. Seguimiento de avances, dificultades y acuerdos

En esta parte se registran los resultados obtenidos durante cada sprint, los problemas que surgieron y las medidas que se establecieron para solucionarlos.

| Sprint | Actividades realizadas | Dificultades encontradas | Acuerdos y soluciones |
| :--- | :--- | :--- | :--- |
| **Sprint 1** | Se definió el problema, el alcance, las exclusiones, los 11 requisitos funcionales, los 6 no funcionales, las reglas del negocio y los casos de uso iniciales. | No estaban completamente claros los criterios para volver a abrir solicitudes cerradas ni la forma de controlar los horarios de las citas. | Se establecieron las reglas `RN-04` y `RN-06`, indicando que las reaperturas necesitan autorización del coordinador y que se deben evitar las citas con horarios simultáneos. |
| **Sprint 2** | Se elaboraron los diagramas de actividades, secuencia, comunicación y estados utilizando StarUML versión 5. | Al inicio se encontraron diferencias entre los estados de las solicitudes y los mensajes representados en el diagrama de secuencia. | Se acordó utilizar los mismos nombres para los estados en todos los diagramas: `Registrada`, `Asignada`, `En Atención`, `Cerrada` y `Reabierta`. |
| **Sprint 3** | Se diseñaron los diagramas de clases, paquetes, componentes y despliegue para representar la estructura del sistema. | Surgieron dudas sobre cómo representar el envío de notificaciones sin depender directamente de un proveedor externo. | Se decidió utilizar una interfaz que permita conectar el sistema con un servicio externo de notificaciones, evitando depender de una empresa específica. |
| **Sprint 4** | Se desarrollaron el modelo lógico, el diccionario de datos, las decisiones de calidad y el script de SQL Server. | Se identificaron algunas diferencias entre los tipos de datos, las relaciones de las clases y las claves foráneas definidas en SQL. | Se acordó comparar los modelos UML con la estructura de la base de datos para verificar que los atributos y las claves primarias y foráneas coincidan. |
| **Sprint 5** | Se revisó la relación entre los documentos, se actualizó la información en GitHub y se prepararon el video y la presentación. | El tiempo disponible para revisar y reunir todos los archivos antes de la entrega era limitado. | Se organizó la revisión por carpetas y se estableció reunir los documentos finales con anticipación para evitar inconvenientes al momento de entregar. |
