
# Relación y seguimiento de los requisitos del sistema

**[Página principal](../README.md)**

## 1. Matriz de relación entre los elementos del proyecto

En esta parte se muestra cómo se conectan los diferentes requisitos del sistema con las reglas que debe cumplir, los casos de uso, los diagramas UML y las tablas que forman parte de la base de datos.

Esta organización permite revisar que cada función propuesta tenga relación con el diseño del sistema y que la información esté distribuida correctamente. También facilita comprobar que los requisitos estén representados en los diferentes documentos y diagramas del proyecto.

| Función del sistema | Reglas que debe cumplir | Casos de uso relacionados | Diagramas donde se representa | Datos que intervienen |
| :--- | :--- | :--- | :--- | :--- |
| **RF-01** | RN-01, RN-07 | CU-01, CU-07 | Clases, Casos de Uso | `Estudiante`, `Usuario` |
| **RF-02** | RN-01, RN-02, RN-05 | CU-01 | Actividad, Secuencia, Estados, Clases | `Solicitud`, `HistorialSolicitud` |
| **RF-03** | RN-02, RN-07 | CU-01, CU-03 | Actividad, Clases | `Solicitud`, `Categoria` |
| **RF-04** | RN-03, RN-05, RN-07 | CU-03 | Actividad, Secuencia, Estados, Clases | `Solicitud`, `PersonalAtencion`, `HistorialSolicitud` |
| **RF-05** | RN-03, RN-04, RN-05 | CU-04 | Actividad, Secuencia, Comunicación, Clases | `Cita`, `Solicitud`, `PersonalAtencion` |
| **RF-06** | RN-03, RN-04, RN-05 | CU-04 | Secuencia, Comunicación, Estados, Clases | `Cita`, `HistorialSolicitud` |
| **RF-07** | RN-05, RN-07 | CU-02 | Secuencia, Estados, Clases | `Solicitud`, `HistorialSolicitud`, `Cita` |
| **RF-08** | RN-03, RN-05, RN-06, RN-07 | CU-05, CU-06 | Actividad, Secuencia, Estados, Clases | `Solicitud`, `ResultadoAtencion`, `HistorialSolicitud` |
| **RF-09** | RN-07 | CU-07 | Casos de Uso, Clases, Paquetes | `Usuario`, `Rol`, `Permiso` |
| **RF-10** | RN-05 | CU-04, CU-05 | Secuencia, Comunicación, Componentes, Despliegue | `Notificacion`, `Solicitud`, `Cita` |
| **RF-11** | RN-02, RN-05, RN-07 | CU-08 | Casos de Uso, Clases, Paquetes | `Solicitud`, `Cita`, `PersonalAtencion` |

## 2. Importancia de esta relación

Esta matriz sirve para tener una mejor organización de todos los elementos que forman parte del sistema. A través de ella se puede identificar qué reglas se relacionan con cada requisito, qué casos de uso representan sus funciones y cuáles son los diagramas y datos necesarios para su funcionamiento.

De esta manera, puedo llevar un control más claro de lo que se ha definido durante el análisis y verificar que exista una relación entre los requisitos, el diseño UML y la estructura de la base de datos.
