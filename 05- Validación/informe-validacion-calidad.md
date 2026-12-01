
# Informe de Validación y Decisiones de Calidad

[Ir a la página principal](../README.md)

## 1. Coherencia entre el análisis, los diagramas UML y la base de datos

- **Actores y roles:** Los participantes identificados durante el análisis (`Estudiante`, `Personal de atención`, `Coordinador`, `Administrador` y `Servicio externo de notificaciones`) están representados en los diagramas de casos de uso y en los escenarios de interacción. También se encuentran relacionados con la estructura de usuarios, roles y permisos definida en el modelo lógico y en el script SQL.

- **Estados de las solicitudes:** Los estados establecidos en el diagrama de máquina de estados coinciden con los valores considerados en la tabla `solicitud` (`Registrada`, `Asignada`, `PendienteCita`, `EnAtencion`, `Cerrada` y `Reabierta`). Además, los cambios realizados pueden consultarse mediante los registros almacenados en `historial_solicitud`.

- **Citas, historial y notificaciones:** Los procesos de creación, modificación y cancelación de citas, así como el cierre de solicitudes, mantienen relación con las tablas `cita`, `historial_solicitud` y `notificacion`. Estos procesos también están vinculados con las reglas de negocio identificadas desde `RN-01` hasta `RN-07`.

- **Relaciones y cardinalidades:** Las entidades, claves primarias, claves foráneas y tablas intermedias (`rol_permiso` y `usuario_rol`) mantienen correspondencia con el modelo de clases y con la estructura de la base de datos normalizada hasta la tercera forma normal (3FN) en SQL Server.

## 2. Matriz de validación cruzada de los artefactos

| Aspecto revisado | Artefacto de origen | Artefacto relacionado | Resultado |
| :--- | :--- | :--- | :--- |
| Identificación única de estudiantes (`RN-01`) | `requisitos.md` (`RF-01`) | Clase `Estudiante` y campo `estudiante.codigo_unico` con restricción `UNIQUE` | **Aprobado:** Se estableció una restricción para evitar códigos duplicados. |
| Evitar conflictos en las citas (`RN-04`) | `reglas-y-criterios.md` (`CA-02`) | `03-secuencia.png` (`validarConflicto`) e índice de la tabla `cita` | **Aprobado:** La validación está contemplada en el flujo y en la estructura de datos. |
| Registro de auditoría e historial (`RN-05`, `RN-06`) | `05-estados-solicitud.png` | `04-comunicacion.png` y tabla `historial_solicitud` | **Aprobado:** Los cambios de las solicitudes cuentan con un registro de eventos. |
| Separación del servicio de notificaciones (`RF-10`) | `01-casos-de-uso.png` (`<<extend>>`) | `08-componentes.png` (`AdaptadorNotificaciones`) y tabla `notificacion` | **Aprobado:** La conexión con el servicio externo se mantiene separada de la lógica principal. |

## 3. Decisiones de diseño orientadas a la calidad

### Decisión 1: Separación del servicio de notificaciones mediante un adaptador (Modularidad y mantenibilidad)

- **Situación identificada:** El envío de notificaciones cuando cambia el estado de una solicitud o se modifica una cita depende de un servicio externo institucional, como el correo electrónico o el portal. Esto podría generar dependencia entre el funcionamiento principal del sistema y un proveedor tecnológico específico.

- **Solución definida:** Mantener la comunicación externa dentro del paquete `Integracion`, utilizando el componente `AdaptadorNotificaciones`. Antes de realizar el envío, cada evento se registra en la tabla `notificacion`, indicando su estado (`Pendiente`, `Enviada` o `Fallida`).

- **Resultado esperado:** Esta separación facilita cambiar el proveedor de mensajería y volver a intentar los envíos que presenten errores, sin tener que modificar los procesos principales de atención ni perder el registro de las notificaciones.

### Decisión 2: Administración de accesos mediante roles y permisos RBAC (Seguridad)

- **Situación identificada:** Algunas funciones requieren autorización especial, como reabrir solicitudes cerradas (`RN-06`), asignar casos o consultar reportes generales. Por esta razón, no todos los usuarios deben tener acceso a estas operaciones.

- **Solución definida:** Concentrar la validación de accesos en el paquete `Seguridad`, mediante el componente `ModuloSeguridadAccesos`. Para ello, se utiliza la relación de muchos a muchos entre `Rol` y `Permiso`, representada en la tabla `rol_permiso`. Antes de ejecutar un cambio de estado, el sistema debe comprobar que el usuario tenga los permisos necesarios.

- **Resultado esperado:** Esta medida permite cumplir con el requisito `RNF-02`, que establece la verificación del 100% de las operaciones críticas, y ayuda a prevenir cambios no autorizados en solicitudes cerradas o agendas de otros responsables.

### Decisión 3: Uso de índices y registro histórico independiente (Rendimiento y escalabilidad)

- **Situación identificada:** La consulta de horarios disponibles del personal para evitar cruces de citas (`RN-04`), así como la revisión del historial de cada solicitud, podría volverse más lenta a medida que aumente la cantidad de registros durante los períodos académicos.

- **Solución definida:** Mantener la tabla `historial_solicitud` de forma independiente y relacionada mediante una clave foránea. También se contempla el uso de índices compuestos en los campos `(id_personal, fecha_hora_inicio, fecha_hora_fin)` de la tabla `cita` y `(id_solicitud, fecha_evento)` de la tabla `historial_solicitud`.

- **Resultado esperado:** Estas medidas buscan conservar los tiempos de consulta por debajo de los 3 segundos, según lo establecido en `RNF-03`, y facilitar la elaboración de reportes relacionados con la carga laboral y los tiempos de atención (`RF-11`).

## 4. Hallazgos identificados y ajustes realizados

- **Nombres y presentación de los diagramas:** Revisé los nombres, las etiquetas y las conexiones de los diagramas UML elaborados en StarUML v5, procurando que los casos de uso, los mensajes de secuencia y comunicación, y las operaciones de las clases mantuvieran coherencia.

- **Integridad de la base de datos:** Comprobé las restricciones `CHECK` y `UNIQUE`, las claves foráneas y los índices utilizados en las tablas `solicitud`, `cita`, `historial_solicitud` y `notificacion`.

- **Organización de la documentación en GitHub:** Revisé los enlaces internos, la información del `README.md`, los documentos de seguimiento y retrospectiva de Scrum, así como la distribución de los archivos correspondientes a la presentación y al video explicativo.

## 5. Comprobaciones finales antes de la entrega

- Verifiqué que el repositorio público pudiera consultarse desde una ventana privada, sin necesidad de iniciar sesión, y que incluyera los archivos principales: `README.md`, `proyecto.mdj`, imágenes de los diagramas, documentos de persistencia, archivos de Scrum y el informe de validación.

- La entrega se completó antes de la fecha límite establecida: **30 de noviembre de 2026 a las 23:59 horas (hora de El Salvador)**, sin considerar una prórroga.
