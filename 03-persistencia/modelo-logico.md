
# Modelo lógico de datos – Sistema de Gestión de Atención Directa

**Autora:** Alexa Nicole Marquez Fernandez

[Ir a la página principal](../README.md)

Para elaborar este modelo de datos, tomé como referencia SQL Server y las clases UML que definí anteriormente para el sistema de Gestión de Atención Directa.

## 1. Diagrama lógico de datos (relaciones y cardinalidades)

En este diagrama se representa cómo se relacionan las diferentes entidades del sistema y cómo se conecta la información que se maneja en cada una.

**Motor de base de datos:** SQL Server.

```mermaid
erDiagram
    ESTUDIANTE ||--o{ SOLICITUD : "registra"
    CATEGORIA_SOLICITUD ||--o{ SOLICITUD : "clasifica"

    USUARIO ||--o| PERSONAL_ATENCION : "corresponde"
    USUARIO ||--o| COORDINADOR : "corresponde"
    USUARIO ||--o| ADMINISTRADOR : "corresponde"

    USUARIO ||--|{ USUARIO_ROL : "posee"
    ROL ||--|{ USUARIO_ROL : "se asigna"

    ROL ||--o{ ROL_PERMISO : "incluye"
    PERMISO ||--o{ ROL_PERMISO : "se relaciona"

    PERSONAL_ATENCION |o--o{ SOLICITUD : "atiende"
    SOLICITUD ||--o{ CITA : "genera"
    PERSONAL_ATENCION ||--o{ CITA : "atiende"

    SOLICITUD ||--|{ HISTORIAL_SOLICITUD : "conserva"
    SOLICITUD ||--o{ NOTIFICACION : "genera"
```

## 2. Descripción de las relaciones

- **Estudiante y Solicitud:** un estudiante puede registrar varias solicitudes dentro del sistema.
- **Categoría y Solicitud:** cada solicitud pertenece a una categoría determinada.
- **Usuario y Personal de Atención:** un usuario puede tener un perfil asociado al personal encargado de atender las solicitudes.
- **Usuario y Coordinador:** permite identificar a los usuarios que cumplen funciones de coordinación.
- **Usuario y Administrador:** identifica a los usuarios que tienen permisos administrativos.
- **Usuario y Rol:** permite asignar roles para establecer las funciones de cada usuario.
- **Rol y Permiso:** define los permisos que corresponden a cada rol.
- **Personal de Atención y Solicitud:** permite asignar solicitudes al personal responsable de atenderlas.
- **Solicitud y Cita:** una solicitud puede generar una o varias citas.
- **Personal de Atención y Cita:** el personal encargado puede atender las citas programadas.
- **Solicitud e Historial:** conserva los cambios y registros relacionados con cada solicitud.
- **Solicitud y Notificación:** permite generar notificaciones relacionadas con los movimientos de una solicitud.

## 3. Consideraciones del modelo

El modelo lógico permite organizar la información del sistema y establecer las relaciones necesarias para evitar duplicidad de datos y facilitar su consulta.

También sirve como referencia para desarrollar posteriormente las tablas, claves primarias y claves foráneas en SQL Server.
