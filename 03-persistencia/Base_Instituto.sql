
/*
    Proyecto: Sistema Integral de Gestión de Atención Universitaria
    Base de datos: atencion_universitaria
    Motor: SQL Server

    Este script contiene la estructura de la base de datos
    necesaria para administrar las solicitudes de atención,
    los usuarios, las citas y el historial de los estudiantes.
*/

-- Crear la base de datos si todavía no existe
IF DB_ID(N'atencion_universitaria') IS NULL
BEGIN
    CREATE DATABASE atencion_universitaria;
END;
GO

-- Seleccionar la base de datos que se va a utilizar
USE atencion_universitaria;
GO

-- 1. Crear las tablas para administrar los roles y permisos
CREATE TABLE rol (
    id_rol INT IDENTITY(1,1) PRIMARY KEY,
    nombre_rol NVARCHAR(50) NOT NULL UNIQUE,
    descripcion NVARCHAR(255) NULL
);
GO

CREATE TABLE permiso (
    id_permiso INT IDENTITY(1,1) PRIMARY KEY,
    codigo_permiso NVARCHAR(60) NOT NULL UNIQUE,
    descripcion NVARCHAR(255) NULL
);
GO

-- Relacionar los roles con los permisos que tiene cada uno
CREATE TABLE rol_permiso (
    id_rol INT NOT NULL,
    id_permiso INT NOT NULL,
    CONSTRAINT pk_rol_permiso PRIMARY KEY (id_rol, id_permiso),
    CONSTRAINT fk_rol_permiso_rol FOREIGN KEY (id_rol)
        REFERENCES rol(id_rol) ON DELETE CASCADE,
    CONSTRAINT fk_rol_permiso_permiso FOREIGN KEY (id_permiso)
        REFERENCES permiso(id_permiso) ON DELETE CASCADE
);
GO

-- 2. Registrar las cuentas de usuario del sistema
CREATE TABLE usuario (
    id_usuario INT IDENTITY(1,1) PRIMARY KEY,
    nombre_usuario NVARCHAR(80) NOT NULL UNIQUE,
    correo_institucional NVARCHAR(150) NOT NULL UNIQUE,
    activo BIT NOT NULL DEFAULT 1,
    fecha_creacion DATETIME2 NOT NULL DEFAULT GETDATE()
);
GO

-- Asignar los roles correspondientes a cada usuario
CREATE TABLE usuario_rol (
    id_usuario INT NOT NULL,
    id_rol INT NOT NULL,
    CONSTRAINT pk_usuario_rol PRIMARY KEY (id_usuario, id_rol),
    CONSTRAINT fk_usuario_rol_usuario FOREIGN KEY (id_usuario)
        REFERENCES usuario(id_usuario) ON DELETE CASCADE,
    CONSTRAINT fk_usuario_rol_rol FOREIGN KEY (id_rol)
        REFERENCES rol(id_rol) ON DELETE CASCADE
);
GO

-- 3. Crear los perfiles específicos que pueden tener los usuarios
CREATE TABLE personal_atencion (
    id_personal INT IDENTITY(1,1) PRIMARY KEY,
    id_usuario INT NOT NULL UNIQUE,
    especialidad NVARCHAR(100) NOT NULL,
    disponible BIT NOT NULL DEFAULT 1,
    CONSTRAINT fk_personal_usuario FOREIGN KEY (id_usuario)
        REFERENCES usuario(id_usuario)
);
GO

CREATE TABLE coordinador (
    id_coordinador INT IDENTITY(1,1) PRIMARY KEY,
    id_usuario INT NOT NULL UNIQUE,
    area NVARCHAR(100) NOT NULL,
    CONSTRAINT fk_coordinador_usuario FOREIGN KEY (id_usuario)
        REFERENCES usuario(id_usuario)
);
GO

CREATE TABLE administrador (
    id_admin INT IDENTITY(1,1) PRIMARY KEY,
    id_usuario INT NOT NULL UNIQUE,
    nivel_acceso NVARCHAR(50) NOT NULL DEFAULT 'TOTAL',
    CONSTRAINT fk_admin_usuario FOREIGN KEY (id_usuario)
        REFERENCES usuario(id_usuario)
);
GO

-- 4. Guardar la información de los estudiantes
-- Se utiliza un código único para identificar a cada estudiante (RN-01)
CREATE TABLE estudiante (
    id_estudiante INT IDENTITY(1,1) PRIMARY KEY,
    codigo_unico NVARCHAR(30) NOT NULL UNIQUE,
    nombre_completo NVARCHAR(150) NOT NULL,
    correo_institucional NVARCHAR(150) NOT NULL UNIQUE,
    carrera NVARCHAR(120) NULL,
    activo BIT NOT NULL DEFAULT 1
);
GO

-- 5. Registrar las diferentes categorías de atención
CREATE TABLE categoria_solicitud (
    id_categoria INT IDENTITY(1,1) PRIMARY KEY,
    nombre_categoria NVARCHAR(80) NOT NULL UNIQUE,
    descripcion NVARCHAR(255) NULL,
    activa BIT NOT NULL DEFAULT 1
);
GO

-- 6. Crear las solicitudes realizadas por los estudiantes
CREATE TABLE solicitud (
    id_solicitud INT IDENTITY(1,1) PRIMARY KEY,
    id_estudiante INT NOT NULL,
    id_categoria INT NOT NULL,
    id_personal_asignado INT NULL,
    asunto NVARCHAR(150) NOT NULL,
    descripcion NVARCHAR(MAX) NOT NULL,
    fecha_registro DATETIME2 NOT NULL DEFAULT GETDATE(),
    estado_actual NVARCHAR(30) NOT NULL DEFAULT 'Registrada'
        CONSTRAINT chk_solicitud_estado CHECK (estado_actual IN (
            'Registrada', 'Asignada', 'PendienteCita', 'EnAtencion', 'Cerrada', 'Reabierta'
        )),
    observaciones NVARCHAR(1000) NULL,
    resultado NVARCHAR(1000) NULL,
    fecha_cierre DATETIME2 NULL,
    CONSTRAINT chk_solicitud_cierre CHECK (
        (estado_actual <> 'Cerrada')
        OR (resultado IS NOT NULL AND fecha_cierre IS NOT NULL AND fecha_cierre >= fecha_registro)
    ),
    CONSTRAINT fk_solicitud_estudiante FOREIGN KEY (id_estudiante)
        REFERENCES estudiante(id_estudiante),
    CONSTRAINT fk_solicitud_categoria FOREIGN KEY (id_categoria)
        REFERENCES categoria_solicitud(id_categoria),
    CONSTRAINT fk_solicitud_personal FOREIGN KEY (id_personal_asignado)
        REFERENCES personal_atencion(id_personal)
);
GO

-- 7. Programar las citas y evitar cruces de horarios
-- para una misma persona encargada de la atención (RN-04)
CREATE TABLE cita (
    id_cita INT IDENTITY(1,1) PRIMARY KEY,
    id_solicitud INT NOT NULL,
    id_personal INT NOT NULL,
    fecha_hora_inicio DATETIME2 NOT NULL,
    fecha_hora_fin DATETIME2 NOT NULL,
    estado_cita NVARCHAR(25) NOT NULL DEFAULT 'Programada'
        CONSTRAINT chk_cita_estado CHECK (estado_cita IN ('Programada', 'Reprogramada', 'Cancelada', 'Atendida')),
    motivo_cambio NVARCHAR(500) NULL,
    CONSTRAINT chk_cita_horario CHECK (fecha_hora_fin > fecha_hora_inicio),
    CONSTRAINT fk_cita_solicitud FOREIGN KEY (id_solicitud)
        REFERENCES solicitud(id_solicitud),
    CONSTRAINT fk_cita_personal FOREIGN KEY (id_personal)
        REFERENCES personal_atencion(id_personal)
);
GO

-- Crear un índice para facilitar las consultas de citas por responsable y horario
CREATE INDEX idx_cita_personal_horario
    ON cita (id_personal, fecha_hora_inicio, fecha_hora_fin);
GO

-- 8. Guardar los cambios y movimientos realizados en las solicitudes
-- Esto permite consultar el historial de cada caso (RN-05 y RN-06)
CREATE TABLE historial_solicitud (
    id_historial INT IDENTITY(1,1) PRIMARY KEY,
    id_solicitud INT NOT NULL,
    id_usuario_accion INT NULL,
    fecha_evento DATETIME2 NOT NULL DEFAULT GETDATE(),
    estado_anterior NVARCHAR(30) NULL,
    estado_nuevo NVARCHAR(30) NOT NULL,
    detalle NVARCHAR(1000) NOT NULL,
    CONSTRAINT fk_historial_solicitud FOREIGN KEY (id_solicitud)
        REFERENCES solicitud(id_solicitud),
    CONSTRAINT fk_historial_usuario FOREIGN KEY (id_usuario_accion)
        REFERENCES usuario(id_usuario)
);
GO

-- 9. Registrar las notificaciones relacionadas con las solicitudes
-- Este apartado contempla la integración con un servicio externo (RF-10)
CREATE TABLE notificacion (
    id_notificacion INT IDENTITY(1,1) PRIMARY KEY,
    id_solicitud INT NOT NULL,
    canal NVARCHAR(20) NOT NULL DEFAULT 'CORREO',
    fecha_envio DATETIME2 NOT NULL DEFAULT GETDATE(),
    estado_envio NVARCHAR(25) NOT NULL DEFAULT 'Pendiente'
        CONSTRAINT chk_notificacion_estado CHECK (estado_envio IN ('Pendiente', 'Enviada', 'Fallida')),
    CONSTRAINT fk_notificacion_solicitud FOREIGN KEY (id_solicitud)
        REFERENCES solicitud(id_solicitud)
);
GO
