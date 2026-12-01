
# Diccionario de datos – Sistema Integral de Gestión de Atención Universitaria

[Ir a la página principal](../README.md)

En este apartado se detallan las tablas que forman parte de la base de datos del sistema, junto con sus campos, tipos de datos, restricciones y una breve explicación de la información que almacena cada uno. Se toma como referencia SQL Server para mantener una estructura organizada.

| Tabla | Campo | Tipo de dato (SQL Server) | Nulo | Clave / Restricción | Descripción |
| :--- | :--- | :--- | :---: | :--- | :--- |
| `ESTUDIANTE` | `id_estudiante` | `INT` | No | `PK`, `IDENTITY` | Código interno que identifica de manera única a cada estudiante. |
| `ESTUDIANTE` | `codigo_unico` | `VARCHAR(30)` | No | `UK` | Código o carné institucional que distingue a cada estudiante y no se puede repetir (`RN-01`). |
| `ESTUDIANTE` | `nombre_completo` | `VARCHAR(150)` | No | — | Guarda los nombres y apellidos completos del estudiante. |
| `ESTUDIANTE` | `correo_institucional` | `VARCHAR(150)` | No | — | Dirección de correo institucional utilizada como medio de contacto. |
| `USUARIO` | `id_usuario` | `INT` | No | `PK`, `IDENTITY` | Número interno que permite identificar cada cuenta registrada en el sistema. |
| `USUARIO` | `nombre_usuario` | `VARCHAR(80)` | No | `UK` | Nombre que utiliza cada persona para ingresar a la plataforma. |
| `USUARIO` | `activo` | `BIT` | No | `DEFAULT 1` | Indica si la cuenta se encuentra habilitada para utilizar el sistema. |
| `ROL` | `id_rol` | `INT` | No | `PK`, `IDENTITY` | Identificador asignado a cada rol, como Estudiante, PersonalAtencion, Coordinador y Administrador. |
| `ROL` | `nombre_rol` | `VARCHAR(50)` | No | `UK` | Nombre que permite reconocer el tipo de rol asignado al usuario. |
| `PERMISO` | `id_permiso` | `INT` | No | `PK`, `IDENTITY` | Número que identifica cada permiso disponible dentro de la plataforma. |
| `PERMISO` | `codigo_permiso` | `VARCHAR(60)` | No | `UK` | Código utilizado para identificar las acciones que puede realizar un usuario, por ejemplo, `CITA_PROGRAMAR` y `SOLICITUD_REABRIR`. |
| `CATEGORIA_SOLICITUD` | `id_categoria` | `INT` | No | `PK`, `IDENTITY` | Identificador único que se asigna a cada categoría de atención. |
| `CATEGORIA_SOLICITUD` | `nombre_categoria` | `VARCHAR(80)` | No | `UK` | Nombre de la categoría a la que pertenece una solicitud, como Trámites, Orientación o Becas. |
| `SOLICITUD` | `id_solicitud` | `INT` | No | `PK`, `IDENTITY` | Número que identifica cada solicitud realizada por los estudiantes. |
| `SOLICITUD` | `id_estudiante` | `INT` | No | `FK -> ESTUDIANTE` | Permite identificar al estudiante que realizó la solicitud (`RN-02`). |
| `SOLICITUD` | `id_categoria` | `INT` | No | `FK -> CATEGORIA_SOLICITUD` | Indica la categoría que se le asignó a la solicitud (`RN-02`). |
| `SOLICITUD` | `id_personal_asignado` | `INT` | Sí | `FK -> PERSONAL_ATENCION` | Identifica al integrante del personal que tiene asignada la atención del caso. |
| `SOLICITUD` | `fecha_registro` | `DATETIME2` | No | — | Registra la fecha y hora en que el estudiante ingresó su solicitud (`RN-02`). |
| `SOLICITUD` | `estado_actual` | `VARCHAR(30)` | No | `CHECK` | Muestra la situación en la que se encuentra la solicitud: `Registrada`, `Asignada`, `PendienteCita`, `EnAtencion`, `Cerrada` o `Reabierta`. |
| `SOLICITUD` | `observaciones` | `VARCHAR(1000)` | Sí | — | Espacio para guardar comentarios o información adicional durante el proceso de atención. |
| `SOLICITUD` | `resultado` | `VARCHAR(1000)` | Sí | — | Contiene la respuesta o resultado final que se registra al momento de cerrar una solicitud (`RF-08`). |
| `CITA` | `id_cita` | `INT` | No | `PK`, `IDENTITY` | Identificador que permite distinguir cada cita programada. |
| `CITA` | `id_solicitud` | `INT` | No | `FK -> SOLICITUD` | Relaciona la cita con la solicitud correspondiente (`RF-05`). |
| `CITA` | `id_personal` | `INT` | No | `FK -> PERSONAL_ATENCION` | Identifica a la persona encargada de atender la cita y verificar su disponibilidad (`RN-04`). |
| `CITA` | `fecha_hora_inicio` | `DATETIME2` | No | `CHECK` | Guarda la fecha y hora establecidas para comenzar la cita. |
| `CITA` | `fecha_hora_fin` | `DATETIME2` | No | `CHECK (> inicio)` | Indica la fecha y hora en que debe finalizar la cita. |
| `CITA` | `estado_cita` | `VARCHAR(25)` | No | `CHECK` | Permite conocer la situación de la cita: `Programada`, `Reprogramada`, `Cancelada` o `Atendida`. |
| `HISTORIAL_SOLICITUD` | `id_historial` | `INT` | No | `PK`, `IDENTITY` | Número que identifica cada registro guardado en el historial de solicitudes. |
| `HISTORIAL_SOLICITUD` | `id_solicitud` | `INT` | No | `FK -> SOLICITUD` | Señala a qué solicitud pertenece el cambio o evento registrado (`RN-05`). |
| `HISTORIAL_SOLICITUD` | `fecha_evento` | `DATETIME2` | No | — | Almacena la fecha y hora en que se realizó el cambio o sucedió el evento. |
| `HISTORIAL_SOLICITUD` | `estado_anterior` | `VARCHAR(30)` | Sí | — | Guarda el estado que tenía la solicitud antes de realizar alguna modificación, cuando corresponde. |
| `HISTORIAL_SOLICITUD` | `estado_nuevo` | `VARCHAR(30)` | No | — | Indica el nuevo estado que adquiere la solicitud después de un cambio. |
| `HISTORIAL_SOLICITUD` | `detalle` | `VARCHAR(1000)` | No | — | Describe los movimientos realizados, como cambios de estado, asignaciones, citas, cierres o reaperturas. |
| `NOTIFICACION` | `id_notificacion` | `INT` | No | `PK`, `IDENTITY` | Identificador que permite reconocer cada notificación generada por el sistema. |
| `NOTIFICACION` | `id_solicitud` | `INT` | No | `FK -> SOLICITUD` | Relaciona la notificación con la solicitud que originó el aviso (`RF-10`). |
| `NOTIFICACION` | `fecha_envio` | `DATETIME2` | No | — | Registra cuándo se realizó el envío o intento de envío de la notificación. |
| `NOTIFICACION` | `estado_envio` | `VARCHAR(25)` | No | `CHECK` | Permite identificar el resultado de la notificación: `Pendiente`, `Enviada` o `Fallida`. |
