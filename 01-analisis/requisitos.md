
# Funciones y características que debe tener el sistema

**[Página principal](../README.md)**

## 1. Requisitos funcionales

Los requisitos funcionales describen las actividades que se podrán realizar dentro del sistema. Es decir, son las funciones que tendrá disponibles para facilitar el proceso de atención a los estudiantes.

- **RF-01 — Información de los estudiantes:** El sistema permitirá agregar nuevos estudiantes, asegurándose de que cada uno tenga una identificación diferente. También se podrá consultar su información cuando sea necesario.

- **RF-02 — Ingreso de solicitudes:** Se podrá crear una nueva solicitud indicando quién la realiza, cuándo fue registrada, a qué categoría pertenece y cuál será su estado al momento de guardarla.

- **RF-03 — Organización de solicitudes por categoría:** Cada solicitud podrá clasificarse de acuerdo con el tipo de atención que necesita. También será posible modificar su categoría cuando sea necesario, siempre que el usuario tenga los permisos correspondientes.

- **RF-04 — Distribución del trabajo:** El sistema permitirá elegir qué persona del área de atención se encargará de cada solicitud. Si es necesario, también se podrá cambiar al responsable para distribuir mejor las actividades.

- **RF-05 — Organización de citas:** Se podrán programar citas relacionadas con las solicitudes de los estudiantes, seleccionando al encargado y verificando que tenga disponible el horario elegido.

- **RF-06 — Cambios en las citas:** Los usuarios autorizados podrán cambiar la fecha u hora de una cita, o cancelarla cuando sea necesario. También se deberá registrar la razón del cambio y enviar los avisos correspondientes.

- **RF-07 — Seguimiento de solicitudes:** Se podrá revisar cómo se encuentra cada solicitud y consultar todo lo que ha sucedido desde que fue registrada, incluyendo los cambios realizados y las acciones que se han llevado a cabo.

- **RF-08 — Registro y finalización de atenciones:** El personal podrá agregar comentarios, observaciones y resultados de cada atención. Cuando el caso esté resuelto, podrá marcarse como finalizado y, si existe autorización, volver a abrirse.

- **RF-09 — Control de cuentas y accesos:** El sistema permitirá crear y administrar usuarios, asignarles diferentes roles y establecer qué funciones podrá utilizar cada persona según sus responsabilidades.

- **RF-10 — Avisos y notificaciones:** Cuando ocurra algún cambio importante, como la asignación de una solicitud, la programación de una cita, una modificación de estado o la finalización de un caso, se podrán enviar notificaciones utilizando un servicio externo.

- **RF-11 — Elaboración de reportes:** Se podrán generar informes para conocer cuántas solicitudes se han recibido, cuánto tiempo toma atenderlas y cómo está distribuido el trabajo entre el personal.

## 2. Requisitos no funcionales

Además de las funciones anteriores, el sistema debe cumplir con ciertas características que permitan que su funcionamiento sea seguro, rápido y fácil de utilizar.

- **RNF-01 — Disponibilidad del sistema:** Se espera que el sistema pueda estar funcionando correctamente al menos el 99 % del tiempo durante el horario de atención de la institución.

- **RNF-02 — Protección y seguridad:** Para realizar acciones importantes, como administrar solicitudes, finalizarlas o volver a abrirlas, será necesario comprobar la identidad del usuario y verificar que tenga los permisos necesarios. Este control deberá aplicarse en todas las operaciones de este tipo.

- **RNF-03 — Velocidad de respuesta:** Al consultar solicitudes, revisar citas o generar reportes normales, el sistema deberá mostrar los resultados en un tiempo máximo de 3 segundos, siempre que esté trabajando en condiciones normales.

- **RNF-04 — Conservación de la información:** Los datos relacionados con los cambios realizados y las citas programadas deberán mantenerse guardados correctamente. La información anterior no deberá eliminarse ni reemplazarse cuando se registren nuevos movimientos.

- **RNF-05 — Facilidad de uso:** Las actividades más comunes, como registrar una solicitud o programar una cita, deberán poder realizarse de manera sencilla, sin necesitar más de 4 pasos principales.

- **RNF-06 — Facilidad para realizar mejoras:** El sistema deberá tener una estructura organizada por partes, de manera que en el futuro se puedan agregar nuevas categorías o reportes sin tener que modificar el funcionamiento principal del inicio de sesión ni afectar las relaciones de la base de datos.
