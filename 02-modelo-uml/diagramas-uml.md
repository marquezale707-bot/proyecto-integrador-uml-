
# Desarrollo y explicación de los diagramas UML del Sistema de Gestión de Atención Directa

**[Página principal](../README.md)**

Para representar cómo estará organizado y cómo funcionará el sistema, se utilizaron diferentes diagramas UML. Estos permiten mostrar las actividades que se realizarán, las personas que tendrán acceso, la comunicación entre los elementos y la estructura general de la plataforma.

Para elaborar estos modelos utilicé **StarUML versión 5**, donde se encuentra el proyecto editable [proyecto.mdj](./proyecto.mdj).

**Cómo abrir el proyecto:**

Primero se debe descargar el archivo `proyecto.mdj` y abrirlo desde la aplicación StarUML versión 5.1.0. Una vez abierto, se pueden revisar los diferentes diagramas desde la sección llamada **Working Diagrams**, seleccionando cada uno por separado.

## 1. Diagrama de casos de uso

**Archivo:** ![Diagrama de casos de uso](./IMGs/01-Caso-de-uso.png)

Este diagrama permite identificar quiénes utilizarán el sistema y cuáles serán las principales actividades que podrán realizar dentro de él.

**Elementos que se representan:**

- **Límite del sistema:** Se establece como Sistema Integral de Gestión de Atención Universitaria, mostrando las funciones que forman parte de la plataforma.
- **Actores:** Estudiante, Personal de atención, Coordinador, Administrador y Servicio externo de notificaciones.
- **Requisitos relacionados:** [Consultar requisitos funcionales](../01-analisis/requisitos.md).

**Principales acciones que se pueden realizar:**

- Crear solicitudes de atención y seleccionar su categoría (`RF-02`, `RF-03`).
- Revisar el estado de una solicitud y consultar sus registros anteriores (`RF-07`).
- Designar a la persona que se encargará de atender cada caso (`RF-04`).
- Crear citas, cambiar sus horarios o cancelarlas (`RF-05`, `RF-06`).
- Guardar los resultados de una atención y finalizar la solicitud (`RF-08`).
- Volver a habilitar una solicitud que ya fue cerrada, siempre que exista autorización (`RF-08`).
- Gestionar las cuentas de los usuarios y sus respectivos permisos (`RF-09`).
- Consultar informes sobre el funcionamiento del servicio (`RF-11`).

**Relaciones entre los casos de uso:**

Se utilizan relaciones `<<include>>` cuando una actividad necesita realizar otra acción obligatoriamente, como comprobar los permisos de un usuario o guardar información en el historial.

También se utiliza `<<extend>>` para representar acciones adicionales que pueden ocurrir dependiendo de la situación, como enviar una notificación cuando se realiza algún cambio importante.

<img width="100%" height="relative" alt="01-Caso-de-uso.png" src="./IMGs/01-Caso-de-uso.png" />

## 2. Diagrama de actividades

**Archivo:** `02-actividad.png`

Este modelo representa los pasos que se siguen desde que un estudiante realiza una solicitud hasta que el personal encargado termina de atenderla.

**Proceso representado:**

Se muestra el recorrido completo de una solicitud, comenzando con su registro, pasando por la asignación del responsable y la organización de una posible cita, hasta llegar a la solución y finalización del caso.

**Participantes del proceso:**

- Estudiante.
- Coordinador.
- Personal de atención.
- Sistema.

**Decisiones que se presentan durante el proceso:**

- Comprobar si la categoría seleccionada es válida.
- Revisar si la solicitud ya tiene una persona responsable.
- Verificar que no exista otro compromiso en el horario elegido.
- Determinar si la atención necesita una cita presencial o virtual.
- Revisar si corresponde finalizar o volver a abrir una solicitud.

De esta manera, el diagrama permite observar las diferentes rutas que puede seguir una solicitud dependiendo de las decisiones que se tomen durante su atención.

<img width="100%" height="relative" alt="02-Actividad" src="./IMGs/02-Actividad.png" />

## 3. Diagrama de secuencia

**Archivo:** `03-Secuencia.png`

Este diagrama permite observar cómo se comunican los diferentes elementos del sistema cuando se realiza una actividad específica.

**Documentos relacionados:**

- [Reglas de negocio](../01-analisis/reglas-y-criterios.md).
- [Requisitos del sistema](../01-analisis/requisitos.md).

**Situación representada:**

Se toma como ejemplo la programación o el cambio de horario de una cita que pertenece a una solicitud (`RF-05`, `RF-06`, `RN-04`, `RN-05`, `RF-10`).

**Orden de las acciones:**

1. El Personal de atención o el Coordinador solicita registrar una cita o modificar una que ya existe desde la interfaz del sistema.
2. El controlador revisa si la persona tiene los permisos necesarios (`RN-03`, `RN-07`) y comprueba que el responsable no tenga otra cita en el horario seleccionado (`RN-04`).
3. Si encuentra un cruce de horarios, el sistema informa que no es posible continuar. Si el horario está disponible, guarda la cita, registra el movimiento en el historial (`RN-05`) y solicita el envío de una notificación mediante el servicio externo (`RF-10`).

Este diagrama ayuda a comprender en qué orden se realizan las operaciones y qué elementos intervienen para completar correctamente la programación de una cita.

<img width="100%" height="relative" alt="03-Secuencia" src="./IMGs/03-Secuencia.png" />

## 4. Diagrama de comunicación

**Archivo:** `04-Comunicacion.png`

En este diagrama se muestra cómo interactúan los diferentes objetos del sistema para completar una actividad. A diferencia del diagrama de secuencia, aquí se da mayor importancia a las conexiones entre los elementos y a los mensajes que intercambian.

**Documentos relacionados:**

- [Reglas de negocio](../01-analisis/reglas-y-criterios.md).
- [Requisitos del sistema](../01-analisis/requisitos.md).

**Situación utilizada como ejemplo:**

Se representa el proceso de guardar los resultados de una atención y finalizar una solicitud (`RF-08`, `RN-05`, `RN-06`, `RF-10`).

**Elementos que participan:**

- `ControladorAtencion`
- `Solicitud`
- `HistorialSolicitud`
- `NotificadorExterno`

Durante este proceso, los objetos intercambian mensajes siguiendo un orden establecido para guardar las observaciones y el resultado de la atención, actualizar el estado de la solicitud a `Cerrada`, conservar el movimiento en el historial y enviar la notificación correspondiente.

<img width="100%" height="relative" alt="04-Comunicacion" src="./IMGs/04-Comunicacion.png" />

## 5. Diagrama de máquina de estados

**Archivo:** `05-Estados-solicitud.png`

Este diagrama permite visualizar los diferentes estados por los que puede pasar una solicitud desde que se registra hasta que se finaliza o se vuelve a habilitar.

**Elemento principal representado:** `Solicitud`.

**Estados considerados:**

- `Registrada`: Es el primer estado que recibe una solicitud cuando se guarda por primera vez (`RF-02`).
- `Asignada`: Se utiliza cuando ya se ha seleccionado al personal encargado de atenderla (`RF-04`).
- `EnAtencion`: Indica que el personal ya comenzó a trabajar en el caso o que se encuentra en proceso de atención.
- `PendienteCita`: Se puede utilizar cuando la solicitud necesita esperar a que se programe una cita.
- `Cerrada`: Representa una solicitud que ya fue atendida y finalizada. Su información anterior debe permanecer guardada (`RF-08`, `RN-06`).
- `Reabierta`: Se utiliza cuando una solicitud cerrada necesita volver a atenderse. Este cambio solamente puede realizarse con los permisos correspondientes.

**Cambios entre estados:**

Cada transición representa un cambio que puede realizarse durante el proceso. Para identificar cuándo se permite pasar de un estado a otro, se consideran los eventos que ocurren, las condiciones que deben cumplirse y las acciones que se ejecutan, como guardar un movimiento en el historial.

<img width="100%" height="relative" alt="05-Estados-solicitud" src="./IMGs/05-Estados-solicitud.png" />

## 6. Diagrama de clases

**Archivo:** `06-Clases.png`

Este diagrama muestra cómo está organizada la estructura interna del sistema. Aquí se representan las clases principales, sus características, las acciones que pueden realizar y la forma en que se relacionan entre sí.

**Clases principales:**

- `Estudiante`: Guarda los datos de identificación del estudiante, como código único, nombre y correo electrónico. También permite consultar sus solicitudes.

  Atributos: `idEstudiante`, `codigoUnico`, `nombre`, `correo`.

  Operación: `consultarSolicitudes()`.

- `Usuario`: Contiene la información necesaria para identificar a las personas que pueden ingresar al sistema y comprobar sus accesos.

  Atributos: `idUsuario`, `nombreUsuario`, `activo`.

  Operaciones: `autenticar()`, `tienePermiso(permiso)`.

- `Rol` y `Permiso`: Permiten organizar los perfiles de acceso y las acciones que puede realizar cada usuario.

  Atributos de `Rol`: `idRol`, `nombre`.

  Atributos de `Permiso`: `idPermiso`, `codigo`.

- `PersonalAtencion`: Representa al trabajador encargado de gestionar y dar seguimiento a las solicitudes. Puede relacionarse con la clase `Usuario` o heredar de ella.

  Atributos: `idPersonal`, `especialidad`, `disponible`.

  Operación: `atenderSolicitud()`.

- `Coordinador`: Representa a la persona que supervisa las actividades y puede distribuir solicitudes y consultar reportes. Se relaciona con `Usuario` o puede heredar de esta clase.

  Atributos: `idCoordinador`, `area`.

  Operaciones: `asignarSolicitud()`, `generarReporte()`.

- `Administrador`: Se encarga de las funciones relacionadas con la administración de las cuentas y los accesos.

  Atributo: `idAdmin`.

  Operación: `administrarUsuarios()`.

- `Solicitud`: Contiene la información de cada caso registrado, su fecha, estado, observaciones y resultado.

  Atributos: `idSolicitud`, `fechaRegistro`, `estado`, `observaciones`, `resultado`.

  Operaciones: `asignarResponsable()`, `cambiarEstado()`, `cerrar()`, `reabrir()`.

- `CategoriaSolicitud`: Permite identificar y organizar los diferentes tipos de solicitudes que pueden registrar los estudiantes.

  Atributos: `idCategoria`, `nombre`, `descripcion`.

- `Cita`: Guarda los datos de las citas programadas, incluyendo sus horarios, estado y motivo.

  Atributos: `idCita`, `fechaHoraInicio`, `fechaHoraFin`, `estadoCita`, `motivo`.

  Operaciones: `validarConflicto()`, `reprogramar()`, `cancelar()`.

- `HistorialSolicitud`: Conserva los registros de los cambios y movimientos realizados durante la atención de cada solicitud.

  Atributos: `idHistorial`, `fechaCambio`, `estadoAnterior`, `estadoNuevo`, `detalle`.

  Operación: `registrarEvento()`.

- `Notificacion`: Almacena la información de los avisos que se envían cuando ocurre algún evento importante.

  Atributos: `idNotificacion`, `fechaEnvio`, `canal`, `estadoEnvio`.

  Operación: `enviar()`.

**Relaciones entre las clases:**

Las relaciones permiten mostrar cuántos registros pueden estar vinculados entre una clase y otra:

- Un estudiante puede tener varias solicitudes: `Estudiante "1-M" Solicitud`.
- Una categoría puede estar relacionada con diferentes solicitudes: `CategoriaSolicitud "1-M" Solicitud`.
- Un trabajador puede tener asignadas varias solicitudes y cada solicitud puede tener cero o un responsable: `PersonalAtencion "0/1-M" Solicitud`.
- Una solicitud puede tener diferentes citas programadas: `Solicitud "1-M" Cita`.
- Un trabajador puede encargarse de varias citas: `PersonalAtencion "1-M" Cita`.
- Cada solicitud puede guardar varios registros de seguimiento: `Solicitud "1-M" HistorialSolicitud`.
- Una solicitud puede generar diferentes notificaciones: `Solicitud "1-M" Notificacion`.
- Los roles pueden tener varios permisos y un mismo permiso puede estar asociado a diferentes roles: `Rol "1/M-M" Permiso`. Esta relación se organiza mediante una tabla intermedia en la base de datos.

En el diagrama también se representa la visibilidad de los atributos y operaciones mediante los símbolos `+`, `-` y `#`.

<img width="100%" height="relative" alt="06-Clases" src="./IMGs/06-Clases.png" />

## 7. Diagrama de paquetes

**Archivo:** `07-Paquetes.png`

Este diagrama permite organizar las diferentes partes del sistema en grupos, facilitando la comprensión de cómo se encuentra distribuida su estructura y qué dependencias existen entre los módulos.

**Organización propuesta:**

- `Presentacion / Interfaz`: Contiene los elementos con los que interactúan los usuarios y utiliza los servicios de la aplicación.
- `Aplicacion / Servicios`: Se encarga de coordinar las operaciones del sistema y se relaciona con el dominio y las integraciones externas.
- `Dominio`: Agrupa las entidades principales, los estados y las reglas que determinan cómo funciona el sistema.
- `Persistencia`: Se ocupa de guardar y consultar la información, siguiendo la estructura definida en el dominio.
- `Integracion`: Contiene los elementos necesarios para comunicarse con el servicio externo de notificaciones.
- `Seguridad`: Reúne las funciones relacionadas con las cuentas, los roles y los permisos.
- `Reportes`: Organiza las funciones utilizadas para consultar y presentar información sobre la atención estudiantil.

La relación entre los paquetes permite mantener cada parte organizada y facilita identificar de dónde obtiene la información y qué otros módulos necesita para funcionar.

<img width="100%" height="relative" alt="07-Paquetes" src="./IMGs/07-Paquetes.png" />

## 8. Diagrama de componentes

**Archivo:** `08-Componentes.png`

En este modelo se identifican las partes principales que conforman el sistema y cómo se conectan para trabajar de manera conjunta.

**Componentes representados:**

- `ModuloGestionSolicitudes`: Se encarga de las operaciones relacionadas con el registro y seguimiento de los casos.
- `ModuloGestionCitas`: Contiene las funciones para programar, modificar y cancelar citas.
- `ModuloSeguridadAccesos`: Controla el ingreso de los usuarios y revisa los roles y permisos que tienen asignados.
- `ModuloReportes`: Permite organizar la información y generar los informes necesarios.
- `AdaptadorNotificaciones`: Funciona como conexión entre el sistema y el servicio externo encargado de enviar avisos.
- `AccesoDatos`: Permite guardar, consultar y recuperar la información almacenada en la base de datos.

También se muestran las interfaces que necesita cada componente y las conexiones que permiten que todos puedan trabajar correctamente.

<img width="100%" height="relative" alt="08-Componentes" src="./IMGs/08-Componentes.png" />

## 9. Diagrama de despliegue

**Archivo:** `09-Despliegue.png`

Este último diagrama representa cómo estarían distribuidos los elementos tecnológicos necesarios para que el sistema pueda funcionar. Se muestran los equipos o servidores que participan y la comunicación que existe entre ellos.

**Nodos principales:**

- **Cliente / Navegador Web:** Es el medio desde el cual los estudiantes, el personal de atención, los coordinadores y los administradores podrán ingresar y utilizar el sistema.
- **Servidor de Aplicaciones:** Se encarga de ejecutar las funciones principales, incluyendo la lógica del sistema, el control de accesos, la generación de reportes y la conexión con las notificaciones.
- **Servidor de Base de Datos:** Es donde se almacenará toda la información del sistema mediante una base de datos relacional en Microsoft SQL Server.
- **Servicio externo de notificaciones:** Es una plataforma externa con la que el sistema se comunicará mediante una conexión de red o API para realizar el envío de avisos.

La finalidad de este modelo es mostrar cómo se conectan los diferentes elementos y dónde se encontraría cada parte del sistema al momento de su funcionamiento.

<img width="100%" height="relative" alt="09-Despliegue" src="./IMGs/09-Despliegue.png" />
