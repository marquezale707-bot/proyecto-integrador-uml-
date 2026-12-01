
# Modelo lógico de datos — Sistema de Gestión de Atención Directa

**Autora:** Alexa Nicole Marquez Fernandez

[Ir a la página principal](../README.md)

Para desarrollar este modelo de datos, tomé como referencia SQL Server y las clases UML que definí anteriormente para el sistema.

## 1. Diagrama lógico (relaciones y cardinalidades)

En este diagrama muestro cómo se conectan las diferentes entidades del sistema y las relaciones que existen entre ellas.

```mermaid
erDiagram
    ESTUDIANTE ||--o{ SOLICITUD : "crea"
    CATEGORIA_SOLICITUD ||--o{ SOLICITUD : "clasifica"
    USUARIO ||--o| PERSONAL_ATENCION : "corresponde"
    USUARIO ||--o| COORDINADOR : "corresponde"
    USUARIO ||--o| ADMINISTRADOR : "corresponde"
    USUARIO ||--|{ USUARIO_ROL : "tiene"
    ROL ||--|{ USUARIO_ROL : "se asigna"
    ROL }o--o{ ROL_PERMISO : "incluye"
    PERMISO }o--o{ ROL_PERMISO : "habilita"
    PERSONAL_ATENCION |o--o{ SOLICITUD : "atiende"
    SOLICITUD ||--o{ CITA : "genera"
    PERSONAL_ATENCION ||--o{ CITA : "atiende"
    SOLICITUD ||--|{ HISTORIAL_SOLICITUD : "conserva"
    SOLICITUD ||--o{ NOTIFICACION : "genera"
```
