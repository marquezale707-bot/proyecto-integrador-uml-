
# Reglas de negocio y condiciones para aceptar el sistema

**[Página principal](../README.md)**

## 1. Reglas que deberá cumplir el sistema

Para que el sistema funcione de manera ordenada y no se presenten problemas durante la atención de los estudiantes, se deben tomar en cuenta las siguientes reglas:

- **RN-01:** Cada estudiante debe contar con un registro propio, evitando que existan dos registros con la misma identificación.
- **RN-02:** Todas las solicitudes deben tener la información necesaria para poder identificarlas, incluyendo el estudiante que la realizó, la fecha, el tipo de solicitud y su estado actual.
- **RN-03:** Únicamente el personal que tenga autorización podrá consultar y realizar cambios en las solicitudes que tenga asignadas.
- **RN-04:** Al momento de programar las citas, el sistema debe revisar los horarios para evitar que un mismo encargado tenga dos citas al mismo tiempo.
- **RN-05:** Cada vez que se realice un cambio importante en una solicitud o se registre alguna atención, la información deberá quedar guardada para poder consultarla después.
- **RN-06:** Cuando una solicitud se marque como finalizada, sus datos y el registro de lo que ocurrió deben mantenerse guardados. Si se necesita volver a abrir, solamente podrá hacerlo una persona que tenga autorización.
- **RN-07:** Cada usuario podrá utilizar únicamente las opciones que le correspondan según el rol y los permisos que tenga dentro del sistema.

## 2. Criterios para comprobar que el sistema funciona correctamente

En esta sección se describen algunas situaciones que permitirán comprobar si las funciones principales del sistema se están realizando de la manera esperada.

- **CA-01 (Registro de solicitudes):** Cuando un estudiante ya esté registrado y complete correctamente los datos de su solicitud, el sistema deberá guardarla, colocar la fecha correspondiente y asignarle un estado inicial. Después de esto, la solicitud deberá aparecer disponible para su consulta.

- **CA-02 (Control de horarios de citas):** Si un encargado ya tiene una cita programada y se intenta registrar otra para el mismo horario, el sistema deberá detectar que existe un cruce de horarios, impedir que se guarde la nueva cita y mostrar un aviso indicando el problema.

- **CA-03 (Finalización y seguimiento de solicitudes):** Cuando una solicitud se finalice, el sistema deberá conservar toda la información y las observaciones registradas anteriormente. Si una persona que no tiene autorización intenta volver a abrirla, el sistema deberá impedirlo.

- **CA-04 (Permisos de los usuarios):** Cuando un usuario intente utilizar una función que no tiene permitida, el sistema deberá bloquear esa acción. Además, deberá asegurarse de que la información de las solicitudes y las citas no sufra ningún cambio por ese intento.

## 3. Supuestos y restricciones del proyecto

Para poder trabajar en el diseño del sistema, se toman en cuenta algunas condiciones que se consideran necesarias desde el inicio.

### Supuestos

- Se considera que la universidad ya cuenta con una lista inicial de los tipos de atención que se pueden ofrecer a los estudiantes, la cual servirá para organizar y clasificar las solicitudes.
- Se espera contar con una forma de conexión o interfaz que permita al sistema comunicarse con un servicio externo para enviar notificaciones cuando sea necesario.

### Restricciones

- Todos los diagramas UML del proyecto deberán realizarse utilizando StarUML versión 5. También se deberá entregar el archivo editable con extensión `.mdj` y las imágenes exportadas de los diagramas.
- El repositorio del proyecto deberá mantenerse público en GitHub y estar completo antes de la fecha establecida para la entrega, que es el 30 de noviembre de 2026 a las 23:59, hora de El Salvador.
- No se contempla una prórroga para la fecha de entrega establecida.
