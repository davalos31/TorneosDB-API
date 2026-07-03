-- ============================================================
-- BASE DE DATOS - SCRIPT FINAL CORREGIDO
-- Cubre todos los modulos RF 1.1 al RF 10.3
-- Incluye correcciones de brechas identificadas en revision
-- Motor: SQL Server (T-SQL)
-- ============================================================
-- ORDEN DE EJECUCION:
--   Capa 0  : Catalogos sin dependencias
--   Capa 1  : Permisos + Usuarios
--   Capa 2  : Tablas dependientes de usuarios
--   Capa 3  : Torneos + Equipos
--   Capa 4  : Configuraciones de torneo
--   Capa 5  : Jugadores, multas config, anuncios
--   Capa 6  : Partidos + Suspensiones
--   Capa 7  : Eventos, actas, estadisticas, multas
--   Capa 8  : Penales, pagos
--   Capa 9  : Notificaciones, IA, credenciales, auditoria
--   Capa 10 : Penales detalle
--   Capa FK : ALTER TABLE para FK diferidas por circularidad
-- ============================================================
-- CORRECCION APLICADA (2026-07-02):
-- Se elimino el bloque "USE master; CREATE DATABASE ...; USE TorneosDB;"
-- que existia al inicio del script original.
--
-- Motivo del error: DbUp ejecuta este script dentro de una transaccion
-- (.WithTransaction() en DbUpExtensions.BuildUpgradeEngine). SQL Server
-- NO permite la sentencia CREATE DATABASE dentro de una transaccion
-- explicita/implicita ("CREATE DATABASE statement not allowed within
-- multi-statement transaction"). Esto provocaba que la transaccion se
-- revirtiera completa: la base de datos quedaba creada (por la Opcion 2
-- del menu / DatabaseService.CreateDatabase, que corre fuera de DbUp),
-- pero NINGUNA tabla se llegaba a crear, y el script ni siquiera se
-- marcaba como ejecutado en SchemaVersions.
--
-- Con la base ya creada previamente (Opcion 2, o automaticamente antes
-- de correr los scripts, ver nota al final de este archivo / Program.cs),
-- la cadena de conexion de la app ya apunta directo a TorneosDB, por lo
-- que no hace falta USE ni CREATE DATABASE aqui.
-- ============================================================

-- ============================================================
-- CAPA 0: CATALOGOS - SIN DEPENDENCIAS EXTERNAS
-- ============================================================

-- RF 1.1 - Tipos de documento de identidad
CREATE TABLE tipos_documento (
    id               INT            IDENTITY(1,1) PRIMARY KEY,
    codigo           VARCHAR(50)    NOT NULL,
    nombre           VARCHAR(100)   NOT NULL,
    descripcion      NVARCHAR(MAX),
    patron_validacion VARCHAR(200),
    activo           BIT            NOT NULL DEFAULT 1,
    CONSTRAINT uq_tipos_documento_codigo UNIQUE (codigo)
);
GO

-- RF 1.1 - Tipos de usuario del sistema
CREATE TABLE tipos_usuario (
    id          INT          IDENTITY(1,1) PRIMARY KEY,
    codigo      VARCHAR(50)  NOT NULL,
    nombre      VARCHAR(100) NOT NULL,
    descripcion NVARCHAR(MAX),
    activo      BIT          NOT NULL DEFAULT 1,
    CONSTRAINT uq_tipos_usuario_codigo UNIQUE (codigo)
);
GO

-- RF 1.6 - Roles del sistema (JUGADOR, ARBITRO, CAPITAN, ADMIN, SUPERADMIN, SUBADMIN)
CREATE TABLE tipos_rol (
    id              INT          IDENTITY(1,1) PRIMARY KEY,
    codigo          VARCHAR(50)  NOT NULL,
    nombre          VARCHAR(100) NOT NULL,
    descripcion     NVARCHAR(MAX),
    nivel_jerarquia INT          NOT NULL,
    es_rol_base     BIT          NOT NULL DEFAULT 0,
    activo          BIT          NOT NULL DEFAULT 1,
    CONSTRAINT uq_tipos_rol_codigo UNIQUE (codigo)
);
GO

-- RF 2.1, 4.3 - Deportes del catalogo
CREATE TABLE deportes (
    id                        INT           IDENTITY(1,1) PRIMARY KEY,
    codigo                    VARCHAR(50)   NOT NULL,
    nombre                    VARCHAR(100)  NOT NULL,
    descripcion               NVARCHAR(MAX),
    jugadores_por_equipo      INT           NOT NULL,
    permite_empate            BIT           NOT NULL DEFAULT 1,
    tiempo_partido_minutos    INT           NOT NULL,
    tiempo_medio_tiempo_minutos INT         NOT NULL DEFAULT 0,
    permite_prorroga          BIT           NOT NULL DEFAULT 0,
    tiempo_prorroga_minutos   INT           NOT NULL DEFAULT 0,
    permite_penales           BIT           NOT NULL DEFAULT 0,
    icono_url                 NVARCHAR(MAX),
    activo                    BIT           NOT NULL DEFAULT 1,
    CONSTRAINT uq_deportes_codigo UNIQUE (codigo)
);
GO

-- RF 2.1 - Formatos de torneo (LIGA, ELIMINATORIA, GRUPOS_ELIMINATORIA)
CREATE TABLE tipos_formato_torneo (
    id          INT          IDENTITY(1,1) PRIMARY KEY,
    codigo      VARCHAR(50)  NOT NULL,
    nombre      VARCHAR(100) NOT NULL,
    descripcion NVARCHAR(MAX),
    activo      BIT          NOT NULL DEFAULT 1,
    CONSTRAINT uq_tipos_formato_torneo_codigo UNIQUE (codigo)
);
GO

-- RF 2.1 - Fases de torneo (GRUPOS, OCTAVOS, CUARTOS, SEMIFINAL, FINAL, etc.)
CREATE TABLE fases_torneo_catalogo (
    id                INT          IDENTITY(1,1) PRIMARY KEY,
    codigo            VARCHAR(50)  NOT NULL,
    nombre            VARCHAR(100) NOT NULL,
    orden             INT          NOT NULL,
    equipos_requeridos INT,
    descripcion       NVARCHAR(MAX),
    activo            BIT          NOT NULL DEFAULT 1,
    CONSTRAINT uq_fases_torneo_catalogo_codigo UNIQUE (codigo)
);
GO

-- RF 7.1 - Tipos de notificacion del sistema
CREATE TABLE tipos_notificacion (
    id          INT          IDENTITY(1,1) PRIMARY KEY,
    codigo      VARCHAR(50)  NOT NULL,
    nombre      VARCHAR(100) NOT NULL,
    descripcion NVARCHAR(MAX),
    categoria   VARCHAR(50),
    prioridad   VARCHAR(20)  NOT NULL DEFAULT 'MEDIA',
    activo      BIT          NOT NULL DEFAULT 1,
    CONSTRAINT uq_tipos_notificacion_codigo UNIQUE (codigo),
    CONSTRAINT ck_tipos_notificacion_prioridad CHECK (prioridad IN ('BAJA','MEDIA','ALTA','CRITICA'))
);
GO

-- RF 6.1 - Tipos de multa del catalogo general
CREATE TABLE tipos_multa (
    id          INT          IDENTITY(1,1) PRIMARY KEY,
    codigo      VARCHAR(50)  NOT NULL,
    nombre      VARCHAR(100) NOT NULL,
    descripcion NVARCHAR(MAX),
    categoria   VARCHAR(50),
    activo      BIT          NOT NULL DEFAULT 1,
    CONSTRAINT uq_tipos_multa_codigo UNIQUE (codigo)
);
GO

-- RF 6.3 - Metodos de pago disponibles
CREATE TABLE metodos_pago (
    id                   INT          IDENTITY(1,1) PRIMARY KEY,
    codigo               VARCHAR(50)  NOT NULL,
    nombre               VARCHAR(100) NOT NULL,
    descripcion          NVARCHAR(MAX),
    requiere_comprobante BIT          NOT NULL DEFAULT 0,
    es_automatico        BIT          NOT NULL DEFAULT 0,
    activo               BIT          NOT NULL DEFAULT 1,
    CONSTRAINT uq_metodos_pago_codigo UNIQUE (codigo)
);
GO

-- RF 4.2 - Motivos de reprogramacion de partidos
CREATE TABLE motivos_reprogramacion (
    id                  INT          IDENTITY(1,1) PRIMARY KEY,
    codigo              VARCHAR(50)  NOT NULL,
    nombre              VARCHAR(100) NOT NULL,
    descripcion         NVARCHAR(MAX),
    requiere_aprobacion BIT          NOT NULL DEFAULT 0,
    activo              BIT          NOT NULL DEFAULT 1,
    CONSTRAINT uq_motivos_reprogramacion_codigo UNIQUE (codigo)
);
GO

-- RF 1.7 - Tipos de documento adjunto (Certificacion, Licencia, Diploma, etc.)
CREATE TABLE tipos_documento_adjunto (
    id          INT          IDENTITY(1,1) PRIMARY KEY,
    codigo      VARCHAR(50)  NOT NULL,
    nombre      VARCHAR(100) NOT NULL,
    descripcion NVARCHAR(MAX),
    activo      BIT          NOT NULL DEFAULT 1,
    CONSTRAINT uq_tipos_documento_adjunto_codigo UNIQUE (codigo)
);
GO

-- ============================================================
-- RF 1.6 CORRECCION: Tabla de permisos atomicos del sistema
-- Permite al administrador ver y gestionar permisos desde panel
-- ============================================================
CREATE TABLE permisos (
    id          INT          IDENTITY(1,1) PRIMARY KEY,
    codigo      VARCHAR(100) NOT NULL,
    nombre      VARCHAR(150) NOT NULL,
    descripcion NVARCHAR(MAX),
    modulo      VARCHAR(50)  NOT NULL,
    accion      VARCHAR(50)  NOT NULL,
    activo      BIT          NOT NULL DEFAULT 1,
    CONSTRAINT uq_permisos_codigo UNIQUE (codigo)
);
GO

-- ============================================================
-- CAPA 1: USUARIOS
-- Auto-referencia en id_usuario_verificador permitida (NULL)
-- ============================================================

-- RF 1.1, 1.2, 1.3, 1.9 - Tabla central de usuarios
CREATE TABLE usuarios (
    id                                   INT            IDENTITY(1,1) PRIMARY KEY,
    codigo                               VARCHAR(50)    NOT NULL,
    id_tipo_usuario                      INT            NOT NULL,

    -- RF 1.1 - Datos personales
    nombres                              VARCHAR(100)   NOT NULL,
    apellidos                            VARCHAR(100)   NOT NULL,
    fecha_nacimiento                     DATE,
    genero                               VARCHAR(30),

    -- RF 1.1 - Documento de identidad
    id_tipo_documento                    INT,
    numero_documento                     VARCHAR(50),

    -- RF 1.1 - Contacto
    email                                VARCHAR(255)   NOT NULL,
    codigo_pais_telefono                 VARCHAR(10)    NOT NULL DEFAULT '+57',
    telefono                             VARCHAR(20),
    telefono_emergencia                  VARCHAR(20),

    -- RF 1.3 - Ubicacion
    pais                                 VARCHAR(100),
    ciudad                               VARCHAR(100),
    direccion                            NVARCHAR(MAX),

    -- RF 1.1 - Credenciales de acceso
    password_hash                        VARCHAR(255)   NOT NULL,
    salt                                 VARCHAR(100)   NOT NULL,

    -- RF 1.3 - Perfil publico
    foto_perfil_url                      NVARCHAR(MAX),
    biografia                            NVARCHAR(MAX),

    -- RF 1.9 - Verificacion de identidad
    identidad_verificada                 BIT            NOT NULL DEFAULT 0,
    fecha_verificacion_identidad         DATETIME2,
    id_usuario_verificador               INT,
    motivo_rechazo_verificacion          NVARCHAR(MAX),

    -- RF 1.2 - Autenticacion de dos factores
    fa2_activado                         BIT            NOT NULL DEFAULT 0,
    fa2_secreto                          VARCHAR(100),
    fa2_codigos_respaldo                 NVARCHAR(MAX),

    -- RF 1.1 - Verificacion de contacto
    email_verificado                     BIT            NOT NULL DEFAULT 0,
    telefono_verificado                  BIT            NOT NULL DEFAULT 0,
    codigo_verificacion_email            VARCHAR(10),
    fecha_expiracion_verificacion_email  DATETIME2,
    intentos_verificacion_email          INT            NOT NULL DEFAULT 0,

    -- RF 1.2 - Control de seguridad en login
    intentos_fallidos_login              INT            NOT NULL DEFAULT 0,
    fecha_ultimo_intento_fallido         DATETIME2,
    captcha_requerido                    BIT            NOT NULL DEFAULT 0,
    bloqueado                            BIT            NOT NULL DEFAULT 0,
    fecha_bloqueo                        DATETIME2,
    motivo_bloqueo                       NVARCHAR(MAX),

    -- RF 1.1 - Terminos y condiciones
    terminos_aceptados                   BIT            NOT NULL DEFAULT 0,
    fecha_aceptacion_terminos            DATETIME2,

    -- RF 1.1 - Metadata de registro para auditoria
    ip_registro                          VARCHAR(50),
    user_agent_registro                  NVARCHAR(MAX),
    ubicacion_registro                   NVARCHAR(MAX),

    -- Estado general
    activo                               BIT            NOT NULL DEFAULT 1,
    fecha_ultima_conexion                DATETIME2,

    -- Auditoria
    fecha_registro                       DATETIME2      NOT NULL DEFAULT GETDATE(),
    fecha_modificacion                   DATETIME2      NOT NULL DEFAULT GETDATE(),
    metadata                             NVARCHAR(MAX)  NOT NULL DEFAULT '{}',

    CONSTRAINT uq_usuarios_codigo        UNIQUE (codigo),
    CONSTRAINT uq_usuarios_email         UNIQUE (email),
    CONSTRAINT uq_usuarios_documento     UNIQUE (id_tipo_documento, numero_documento),
    CONSTRAINT ck_usuarios_genero        CHECK (genero IN ('MASCULINO','FEMENINO','NO_ESPECIFICAR') OR genero IS NULL),
    CONSTRAINT fk_usuarios_tipo_usuario  FOREIGN KEY (id_tipo_usuario)    REFERENCES tipos_usuario(id),
    CONSTRAINT fk_usuarios_tipo_doc      FOREIGN KEY (id_tipo_documento)   REFERENCES tipos_documento(id),
    CONSTRAINT fk_usuarios_verificador   FOREIGN KEY (id_usuario_verificador) REFERENCES usuarios(id)
);

CREATE INDEX idx_usuarios_email          ON usuarios(email);
CREATE INDEX idx_usuarios_documento      ON usuarios(id_tipo_documento, numero_documento);
CREATE INDEX idx_usuarios_nombres        ON usuarios(nombres, apellidos);
CREATE INDEX idx_usuarios_telefono       ON usuarios(telefono);
GO

-- ============================================================
-- RF 1.6 CORRECCION: Relacion roles-permisos
-- Tabla que define que permisos tiene cada rol
-- ============================================================
CREATE TABLE roles_permisos (
    id               INT          IDENTITY(1,1) PRIMARY KEY,
    id_rol           INT          NOT NULL,
    id_permiso       INT          NOT NULL,
    fecha_asignacion DATETIME2    NOT NULL DEFAULT GETDATE(),
    id_usuario_asignador INT,
    activo           BIT          NOT NULL DEFAULT 1,
    CONSTRAINT uq_roles_permisos UNIQUE (id_rol, id_permiso),
    CONSTRAINT fk_roles_permisos_rol     FOREIGN KEY (id_rol)    REFERENCES tipos_rol(id),
    CONSTRAINT fk_roles_permisos_permiso FOREIGN KEY (id_permiso) REFERENCES permisos(id)
);
GO

-- ============================================================
-- CAPA 2: TABLAS DEPENDIENTES DE USUARIOS
-- ============================================================

-- RF 1.3 - Configuracion de privacidad por usuario
CREATE TABLE configuracion_privacidad (
    id                      INT       IDENTITY(1,1) PRIMARY KEY,
    id_usuario              INT       NOT NULL,
    mostrar_estadisticas    BIT       NOT NULL DEFAULT 1,
    mostrar_historial_torneos BIT     NOT NULL DEFAULT 1,
    mostrar_logros          BIT       NOT NULL DEFAULT 1,
    mostrar_contacto        BIT       NOT NULL DEFAULT 1,
    mostrar_edad            BIT       NOT NULL DEFAULT 1,
    mostrar_ubicacion       BIT       NOT NULL DEFAULT 0,
    perfil_publico_visible  BIT       NOT NULL DEFAULT 1,
    fecha_modificacion      DATETIME2 NOT NULL DEFAULT GETDATE(),
    CONSTRAINT uq_configuracion_privacidad_usuario UNIQUE (id_usuario),
    CONSTRAINT fk_configuracion_privacidad_usuario FOREIGN KEY (id_usuario) REFERENCES usuarios(id)
);
GO

-- RF 1.4 - Historial de contrasenas (ultimas 5 para validacion)
CREATE TABLE historial_contrasenas (
    id                         INT           IDENTITY(1,1) PRIMARY KEY,
    codigo                     VARCHAR(50)   NOT NULL,
    id_usuario                 INT           NOT NULL,
    password_hash              VARCHAR(255)  NOT NULL,
    salt                       VARCHAR(100)  NOT NULL,
    fecha_cambio               DATETIME2     NOT NULL DEFAULT GETDATE(),
    ip_cambio                  VARCHAR(50),
    user_agent                 NVARCHAR(MAX),
    cerro_sesion_dispositivos  BIT           NOT NULL DEFAULT 0,
    CONSTRAINT uq_historial_contrasenas_codigo   UNIQUE (codigo),
    CONSTRAINT fk_historial_contrasenas_usuario  FOREIGN KEY (id_usuario) REFERENCES usuarios(id)
);

CREATE INDEX idx_historial_contrasenas_usuario ON historial_contrasenas(id_usuario);
GO

-- RF 1.5 - Tokens OTP para recuperacion de contrasena
CREATE TABLE recuperaciones_contrasena (
    id              INT           IDENTITY(1,1) PRIMARY KEY,
    codigo          VARCHAR(50)   NOT NULL,
    id_usuario      INT           NOT NULL,
    codigo_otp      VARCHAR(10)   NOT NULL,
    fecha_expiracion DATETIME2    NOT NULL,
    metodo          VARCHAR(10)   NOT NULL,
    destino         VARCHAR(255)  NOT NULL,
    usado           BIT           NOT NULL DEFAULT 0,
    fecha_uso       DATETIME2,
    ip_uso          VARCHAR(50),
    user_agent      NVARCHAR(MAX),
    intentos        INT           NOT NULL DEFAULT 0,
    fecha_solicitud DATETIME2     NOT NULL DEFAULT GETDATE(),
    ip_solicitud    VARCHAR(50),
    metadata        NVARCHAR(MAX) NOT NULL DEFAULT '{}',
    CONSTRAINT uq_recuperaciones_contrasena_codigo UNIQUE (codigo),
    CONSTRAINT ck_recuperaciones_metodo CHECK (metodo IN ('EMAIL','SMS')),
    CONSTRAINT fk_recuperaciones_usuario FOREIGN KEY (id_usuario) REFERENCES usuarios(id)
);

CREATE INDEX idx_recuperaciones_usuario ON recuperaciones_contrasena(id_usuario);
CREATE INDEX idx_recuperaciones_otp     ON recuperaciones_contrasena(codigo_otp);
GO

-- RF 1.10 - Dispositivos y sesiones activas por usuario
CREATE TABLE dispositivos_usuarios (
    id                      INT           IDENTITY(1,1) PRIMARY KEY,
    codigo                  VARCHAR(50)   NOT NULL,
    id_usuario              INT           NOT NULL,
    device_id               VARCHAR(255)  NOT NULL,
    device_name             VARCHAR(255),
    device_type             VARCHAR(50),
    os                      VARCHAR(100),
    browser                 VARCHAR(100),
    refresh_token           VARCHAR(500),
    token_expiracion        DATETIME2,
    ip_address              VARCHAR(50),
    ubicacion_aproximada    NVARCHAR(MAX),
    confiable               BIT           NOT NULL DEFAULT 0,
    fecha_marcado_confiable DATETIME2,
    fecha_ultima_actividad  DATETIME2     NOT NULL DEFAULT GETDATE(),
    activo                  BIT           NOT NULL DEFAULT 1,
    fecha_creacion          DATETIME2     NOT NULL DEFAULT GETDATE(),
    fecha_cierre_sesion     DATETIME2,
    metadata                NVARCHAR(MAX) NOT NULL DEFAULT '{}',
    CONSTRAINT uq_dispositivos_codigo         UNIQUE (codigo),
    CONSTRAINT uq_dispositivos_usuario_device UNIQUE (id_usuario, device_id),
    CONSTRAINT fk_dispositivos_usuario        FOREIGN KEY (id_usuario) REFERENCES usuarios(id)
);

CREATE INDEX idx_dispositivos_usuario ON dispositivos_usuarios(id_usuario);
GO

-- RF 1.6 - Asignacion de roles a usuarios (acumulables)
-- CORRECCION: Se agrega indice unico condicional para evitar duplicados por contexto.
-- Los NULLs en id_torneo/id_equipo no participan en UNIQUE en SQL Server,
-- por eso se usan indices filtrados separados para cada caso.
CREATE TABLE usuarios_roles (
    id                  INT           IDENTITY(1,1) PRIMARY KEY,
    codigo              VARCHAR(50)   NOT NULL,
    id_usuario          INT           NOT NULL,
    id_rol              INT           NOT NULL,
    -- Contexto: NULL = global, valor = especifico para ese torneo o equipo
    id_torneo           INT,
    id_equipo           INT,
    fecha_asignacion    DATETIME2     NOT NULL DEFAULT GETDATE(),
    fecha_inicio        DATE          NOT NULL,
    fecha_fin           DATE,
    estado              VARCHAR(20)   NOT NULL DEFAULT 'ACTIVO',
    id_usuario_asignador INT,
    motivo_cambio       NVARCHAR(MAX),
    fecha_modificacion  DATETIME2     NOT NULL DEFAULT GETDATE(),
    metadata            NVARCHAR(MAX) NOT NULL DEFAULT '{}',
    activo              BIT           NOT NULL DEFAULT 1,
    CONSTRAINT uq_usuarios_roles_codigo UNIQUE (codigo),
    CONSTRAINT ck_usuarios_roles_estado CHECK (estado IN ('ACTIVO','INACTIVO','EXPIRADO')),
    CONSTRAINT fk_usuarios_roles_usuario   FOREIGN KEY (id_usuario)          REFERENCES usuarios(id),
    CONSTRAINT fk_usuarios_roles_rol       FOREIGN KEY (id_rol)              REFERENCES tipos_rol(id),
    CONSTRAINT fk_usuarios_roles_asignador FOREIGN KEY (id_usuario_asignador) REFERENCES usuarios(id)
    -- FK a torneos y equipos se agregan en la seccion ALTER TABLE al final
);

-- Indice: rol global (sin torneo ni equipo) - no puede duplicarse
CREATE UNIQUE INDEX uq_usuarios_roles_global
    ON usuarios_roles(id_usuario, id_rol)
    WHERE id_torneo IS NULL AND id_equipo IS NULL AND activo = 1;

-- Indice: rol con torneo especifico
CREATE UNIQUE INDEX uq_usuarios_roles_torneo
    ON usuarios_roles(id_usuario, id_rol, id_torneo)
    WHERE id_torneo IS NOT NULL AND id_equipo IS NULL AND activo = 1;

-- Indice: rol con equipo especifico
CREATE UNIQUE INDEX uq_usuarios_roles_equipo
    ON usuarios_roles(id_usuario, id_rol, id_equipo)
    WHERE id_equipo IS NOT NULL AND id_torneo IS NULL AND activo = 1;

CREATE INDEX idx_usuarios_roles_usuario ON usuarios_roles(id_usuario);
GO

-- RF 1.7 - Solicitudes para obtener rol de arbitro
-- CORRECCION: Se elimina UNIQUE(id_usuario). Se usa indice filtrado que solo
-- impide una solicitud activa (BORRADOR o PENDIENTE) por usuario, permitiendo
-- nuevas solicitudes despues de un rechazo.
CREATE TABLE solicitudes_arbitros (
    id                      INT           IDENTITY(1,1) PRIMARY KEY,
    codigo                  VARCHAR(50)   NOT NULL,
    id_usuario              INT           NOT NULL,
    anios_experiencia       VARCHAR(10),
    deportes_arbitra        NVARCHAR(MAX) NOT NULL,
    disponibilidad_horaria  NVARCHAR(MAX),
    motivo                  NVARCHAR(MAX),
    estado                  VARCHAR(20)   NOT NULL DEFAULT 'BORRADOR',
    fecha_aprobacion        DATETIME2,
    id_usuario_aprobador    INT,
    motivo_rechazo          NVARCHAR(MAX),
    comentarios_aprobacion  NVARCHAR(MAX),
    fecha_creacion          DATETIME2     NOT NULL DEFAULT GETDATE(),
    fecha_modificacion      DATETIME2     NOT NULL DEFAULT GETDATE(),
    metadata                NVARCHAR(MAX) NOT NULL DEFAULT '{}',
    CONSTRAINT uq_solicitudes_arbitros_codigo UNIQUE (codigo),
    CONSTRAINT ck_solicitudes_arbitros_estado CHECK (estado IN ('BORRADOR','PENDIENTE','EN_REVISION','APROBADA','RECHAZADA')),
    CONSTRAINT ck_solicitudes_arbitros_exp    CHECK (anios_experiencia IN ('0-5','5-10','10-20','20+') OR anios_experiencia IS NULL),
    CONSTRAINT fk_solicitudes_arbitros_usuario   FOREIGN KEY (id_usuario)         REFERENCES usuarios(id),
    CONSTRAINT fk_solicitudes_arbitros_aprobador FOREIGN KEY (id_usuario_aprobador) REFERENCES usuarios(id)
);

CREATE UNIQUE INDEX uq_solicitudes_arbitros_activa
    ON solicitudes_arbitros(id_usuario)
    WHERE estado IN ('BORRADOR','PENDIENTE','EN_REVISION');

CREATE INDEX idx_solicitudes_arbitros_usuario ON solicitudes_arbitros(id_usuario);
CREATE INDEX idx_solicitudes_arbitros_estado  ON solicitudes_arbitros(estado);
GO

-- RF 1.7 - Documentos adjuntos genericos (solicitudes, verificaciones, etc.)
CREATE TABLE documentos_adjuntos (
    id                       INT           IDENTITY(1,1) PRIMARY KEY,
    codigo                   VARCHAR(50)   NOT NULL,
    tabla_origen             VARCHAR(100)  NOT NULL,
    id_origen                INT           NOT NULL,
    id_tipo_documento_adjunto INT,
    nombre_documento         VARCHAR(200)  NOT NULL,
    entidad_emisora          VARCHAR(200),
    numero_documento_adjunto VARCHAR(100),
    fecha_emision            DATE,
    archivo_url              NVARCHAR(MAX) NOT NULL,
    archivo_nombre           VARCHAR(255),
    archivo_tipo             VARCHAR(100),
    archivo_tamano_bytes     BIGINT,
    verificado               BIT           NOT NULL DEFAULT 0,
    fecha_verificacion       DATETIME2,
    id_usuario_verificador   INT,
    fecha_carga              DATETIME2     NOT NULL DEFAULT GETDATE(),
    id_usuario_carga         INT,
    metadata                 NVARCHAR(MAX) NOT NULL DEFAULT '{}',
    CONSTRAINT uq_documentos_adjuntos_codigo         UNIQUE (codigo),
    CONSTRAINT fk_documentos_tipo_adjunto            FOREIGN KEY (id_tipo_documento_adjunto) REFERENCES tipos_documento_adjunto(id),
    CONSTRAINT fk_documentos_verificador             FOREIGN KEY (id_usuario_verificador)    REFERENCES usuarios(id),
    CONSTRAINT fk_documentos_carga                   FOREIGN KEY (id_usuario_carga)          REFERENCES usuarios(id)
);

CREATE INDEX idx_documentos_adjuntos_origen ON documentos_adjuntos(tabla_origen, id_origen);
GO

-- RF 1.9 - Solicitudes de verificacion de identidad
CREATE TABLE solicitudes_verificacion (
    id                        INT           IDENTITY(1,1) PRIMARY KEY,
    codigo                    VARCHAR(50)   NOT NULL,
    id_usuario                INT           NOT NULL,
    id_documento_frente       INT,
    id_documento_dorso        INT,
    id_selfie                 INT,
    numero_documento_visible  VARCHAR(50),
    declara_autenticidad      BIT           NOT NULL DEFAULT 0,
    fecha_declaracion         DATETIME2,
    estado                    VARCHAR(20)   NOT NULL DEFAULT 'PENDIENTE',
    fecha_revision            DATETIME2,
    id_usuario_revisor        INT,
    motivo_rechazo            NVARCHAR(MAX),
    comentarios_revision      NVARCHAR(MAX),
    fecha_solicitud           DATETIME2     NOT NULL DEFAULT GETDATE(),
    fecha_modificacion        DATETIME2     NOT NULL DEFAULT GETDATE(),
    metadata                  NVARCHAR(MAX) NOT NULL DEFAULT '{}',
    CONSTRAINT uq_solicitudes_verificacion_codigo   UNIQUE (codigo),
    CONSTRAINT ck_solicitudes_verificacion_estado   CHECK (estado IN ('PENDIENTE','EN_REVISION','VERIFICADO','RECHAZADO')),
    CONSTRAINT fk_solicitudes_verif_usuario         FOREIGN KEY (id_usuario)          REFERENCES usuarios(id),
    CONSTRAINT fk_solicitudes_verif_frente          FOREIGN KEY (id_documento_frente) REFERENCES documentos_adjuntos(id),
    CONSTRAINT fk_solicitudes_verif_dorso           FOREIGN KEY (id_documento_dorso)  REFERENCES documentos_adjuntos(id),
    CONSTRAINT fk_solicitudes_verif_selfie          FOREIGN KEY (id_selfie)           REFERENCES documentos_adjuntos(id),
    CONSTRAINT fk_solicitudes_verif_revisor         FOREIGN KEY (id_usuario_revisor)  REFERENCES usuarios(id)
);

CREATE INDEX idx_solicitudes_verificacion_usuario ON solicitudes_verificacion(id_usuario);
CREATE INDEX idx_solicitudes_verificacion_estado  ON solicitudes_verificacion(estado);
GO

-- RF 10.3 - Politicas de seguridad configurables
CREATE TABLE configuracion_seguridad (
    id                        INT       IDENTITY(1,1) PRIMARY KEY,
    codigo                    VARCHAR(50) NOT NULL,
    longitud_minima           INT       NOT NULL DEFAULT 8,
    requiere_mayusculas       BIT       NOT NULL DEFAULT 1,
    requiere_minusculas       BIT       NOT NULL DEFAULT 1,
    requiere_numeros          BIT       NOT NULL DEFAULT 1,
    requiere_caracteres_especiales BIT  NOT NULL DEFAULT 1,
    no_permite_comunes        BIT       NOT NULL DEFAULT 1,
    expiracion_dias           INT       NOT NULL DEFAULT 90,
    historial_contrasenas     INT       NOT NULL DEFAULT 5,
    intentos_maximos          INT       NOT NULL DEFAULT 5,
    tiempo_bloqueo_minutos    INT       NOT NULL DEFAULT 30,
    fa2_obligatorio           BIT       NOT NULL DEFAULT 0,
    captcha_despues_intentos  INT       NOT NULL DEFAULT 3,
    fecha_actualizacion       DATETIME2 NOT NULL DEFAULT GETDATE(),
    id_usuario_actualizacion  INT,
    activo                    BIT       NOT NULL DEFAULT 1,
    CONSTRAINT uq_configuracion_seguridad_codigo UNIQUE (codigo),
    CONSTRAINT fk_config_seguridad_usuario FOREIGN KEY (id_usuario_actualizacion) REFERENCES usuarios(id)
);
GO

-- RF 9.1 - Canchas deportivas (sin dimensiones segun especificacion)
CREATE TABLE canchas (
    id                      INT           IDENTITY(1,1) PRIMARY KEY,
    codigo                  VARCHAR(50)   NOT NULL,
    nombre                  VARCHAR(200)  NOT NULL,
    direccion               NVARCHAR(MAX),
    latitud                 DECIMAL(10,8),
    longitud                DECIMAL(11,8),
    tipo_superficie         VARCHAR(100),
    capacidad_espectadores  INT,
    servicios_disponibles   NVARCHAR(MAX),
    horario_funcionamiento  NVARCHAR(MAX),
    contacto_nombre         VARCHAR(100),
    contacto_telefono       VARCHAR(20),
    fotos_url               NVARCHAR(MAX),
    activo                  BIT           NOT NULL DEFAULT 1,
    fecha_creacion          DATETIME2     NOT NULL DEFAULT GETDATE(),
    fecha_modificacion      DATETIME2     NOT NULL DEFAULT GETDATE(),
    id_usuario_creacion     INT,
    metadata                NVARCHAR(MAX) NOT NULL DEFAULT '{}',
    CONSTRAINT uq_canchas_codigo  UNIQUE (codigo),
    CONSTRAINT uq_canchas_nombre  UNIQUE (nombre),
    CONSTRAINT fk_canchas_usuario FOREIGN KEY (id_usuario_creacion) REFERENCES usuarios(id)
);

CREATE INDEX idx_canchas_nombre ON canchas(nombre);
GO

-- RF 7.4 - Plantillas de correo electronico personalizables
CREATE TABLE plantillas_email (
    id                       INT           IDENTITY(1,1) PRIMARY KEY,
    codigo                   VARCHAR(50)   NOT NULL,
    nombre                   VARCHAR(100)  NOT NULL,
    tipo                     VARCHAR(50)   NOT NULL,
    asunto                   VARCHAR(200)  NOT NULL,
    cuerpo_html              NVARCHAR(MAX) NOT NULL,
    variables_disponibles    NVARCHAR(MAX),
    activo                   BIT           NOT NULL DEFAULT 1,
    fecha_creacion           DATETIME2     NOT NULL DEFAULT GETDATE(),
    fecha_modificacion       DATETIME2     NOT NULL DEFAULT GETDATE(),
    id_usuario_modificacion  INT,
    metadata                 NVARCHAR(MAX) NOT NULL DEFAULT '{}',
    CONSTRAINT uq_plantillas_email_codigo UNIQUE (codigo),
    CONSTRAINT ck_plantillas_email_tipo   CHECK (tipo IN ('REGISTRO','RECUPERACION','NOTIFICACION','ANUNCIO','VERIFICACION','RESULTADO','MULTA')),
    CONSTRAINT fk_plantillas_email_usuario FOREIGN KEY (id_usuario_modificacion) REFERENCES usuarios(id)
);
GO

-- ============================================================
-- CAPA 3: TORNEOS Y EQUIPOS
-- ============================================================

-- RF 2.1 - Torneos (todos publicos segun especificacion)
CREATE TABLE torneos (
    id                          INT           IDENTITY(1,1) PRIMARY KEY,
    codigo                      VARCHAR(50)   NOT NULL,
    nombre                      VARCHAR(200)  NOT NULL,
    descripcion                 NVARCHAR(MAX),
    id_deporte                  INT           NOT NULL,
    id_formato                  INT           NOT NULL,

    fecha_inicio                DATE          NOT NULL,
    fecha_fin                   DATE,
    fecha_limite_inscripcion    DATE,

    ubicacion                   VARCHAR(255),
    ciudad                      VARCHAR(100),
    pais                        VARCHAR(100),
    latitud                     DECIMAL(10,8),
    longitud                    DECIMAL(11,8),

    equipos_minimos             INT           NOT NULL,
    equipos_maximos             INT,
    permite_equipos_impares     BIT           NOT NULL DEFAULT 1,
    edad_minima                 INT,
    edad_maxima                 INT,
    genero_permitido            VARCHAR(20),

    duracion_partido            INT,
    tiempo_medio_tiempo         INT,
    permite_prorroga            BIT           NOT NULL DEFAULT 0,
    tiempo_prorroga             INT,
    permite_penales             BIT           NOT NULL DEFAULT 0,
    num_sustituciones           INT,
    jugadores_cancha            INT,

    estado                      VARCHAR(30)   NOT NULL DEFAULT 'PLANIFICACION',
    fase_actual                 VARCHAR(50),
    fixture_publicado           BIT           NOT NULL DEFAULT 0,
    fecha_publicacion_fixture   DATETIME2,
    id_usuario_publica_fixture  INT,

    es_publico                  BIT           NOT NULL DEFAULT 1,
    requiere_aprobacion_equipos BIT           NOT NULL DEFAULT 0,

    id_organizador              INT           NOT NULL,
    logo_url                    NVARCHAR(MAX),
    banner_url                  NVARCHAR(MAX),

    fecha_creacion              DATETIME2     NOT NULL DEFAULT GETDATE(),
    fecha_modificacion          DATETIME2     NOT NULL DEFAULT GETDATE(),
    id_usuario_modificacion     INT,
    activo                      BIT           NOT NULL DEFAULT 1,
    metadata                    NVARCHAR(MAX) NOT NULL DEFAULT '{}',

    CONSTRAINT uq_torneos_codigo       UNIQUE (codigo),
    CONSTRAINT uq_torneos_nombre       UNIQUE (nombre),
    CONSTRAINT ck_torneos_fechas       CHECK (fecha_fin IS NULL OR fecha_fin >= fecha_inicio),
    CONSTRAINT ck_torneos_estado       CHECK (estado IN ('PLANIFICACION','INSCRIPCIONES','EN_CURSO','FINALIZADO','CANCELADO')),
    CONSTRAINT ck_torneos_genero       CHECK (genero_permitido IN ('MASCULINO','FEMENINO','MIXTO') OR genero_permitido IS NULL),
    CONSTRAINT fk_torneos_deporte      FOREIGN KEY (id_deporte)               REFERENCES deportes(id),
    CONSTRAINT fk_torneos_formato      FOREIGN KEY (id_formato)               REFERENCES tipos_formato_torneo(id),
    CONSTRAINT fk_torneos_organizador  FOREIGN KEY (id_organizador)           REFERENCES usuarios(id),
    CONSTRAINT fk_torneos_modificacion FOREIGN KEY (id_usuario_modificacion)  REFERENCES usuarios(id),
    CONSTRAINT fk_torneos_publica      FOREIGN KEY (id_usuario_publica_fixture) REFERENCES usuarios(id)
);

CREATE INDEX idx_torneos_organizador ON torneos(id_organizador);
CREATE INDEX idx_torneos_estado      ON torneos(estado);
CREATE INDEX idx_torneos_nombre      ON torneos(nombre);
GO

-- RF 3.1 - Equipos deportivos (sin estadio_habitual segun especificacion)
CREATE TABLE equipos (
    id                  INT           IDENTITY(1,1) PRIMARY KEY,
    codigo              VARCHAR(50)   NOT NULL,
    nombre              VARCHAR(200)  NOT NULL,
    nombre_corto        VARCHAR(50),
    escudo_url          NVARCHAR(MAX),
    color_primario      VARCHAR(50),
    color_secundario    VARCHAR(50),
    fecha_fundacion     DATE,
    ciudad              VARCHAR(100),
    pais                VARCHAR(100),
    email               VARCHAR(255),
    telefono            VARCHAR(20),
    sitio_web           NVARCHAR(MAX),
    id_capitan          INT,
    id_creador          INT           NOT NULL,
    estado              VARCHAR(20)   NOT NULL DEFAULT 'ACTIVO',
    verificado          BIT           NOT NULL DEFAULT 0,
    fecha_creacion      DATETIME2     NOT NULL DEFAULT GETDATE(),
    fecha_modificacion  DATETIME2     NOT NULL DEFAULT GETDATE(),
    activo              BIT           NOT NULL DEFAULT 1,
    metadata            NVARCHAR(MAX) NOT NULL DEFAULT '{}',
    CONSTRAINT uq_equipos_codigo   UNIQUE (codigo),
    CONSTRAINT ck_equipos_estado   CHECK (estado IN ('ACTIVO','INACTIVO','SUSPENDIDO')),
    CONSTRAINT fk_equipos_capitan  FOREIGN KEY (id_capitan) REFERENCES usuarios(id),
    CONSTRAINT fk_equipos_creador  FOREIGN KEY (id_creador) REFERENCES usuarios(id)
);

CREATE INDEX idx_equipos_nombre ON equipos(nombre);
GO

-- ============================================================
-- CAPA 4: CONFIGURACIONES DE TORNEO
-- ============================================================

-- RF 2.9 - Historial de clonacion de torneos
CREATE TABLE torneos_historial_clonacion (
    id                  INT           IDENTITY(1,1) PRIMARY KEY,
    codigo              VARCHAR(50)   NOT NULL,
    id_torneo_origen    INT           NOT NULL,
    id_torneo_clonado   INT           NOT NULL,
    id_usuario_clonador INT           NOT NULL,
    fecha_clonacion     DATETIME2     NOT NULL DEFAULT GETDATE(),
    clon_equipos        BIT           NOT NULL DEFAULT 1,
    clon_jugadores      BIT           NOT NULL DEFAULT 0,
    clon_configuracion  BIT           NOT NULL DEFAULT 1,
    clon_multas         BIT           NOT NULL DEFAULT 1,
    clon_canchas        BIT           NOT NULL DEFAULT 1,
    nombre_anterior     VARCHAR(200),
    nombre_nuevo        VARCHAR(200),
    notas               NVARCHAR(MAX),
    metadata            NVARCHAR(MAX) NOT NULL DEFAULT '{}',
    CONSTRAINT uq_torneos_clonacion_codigo      UNIQUE (codigo),
    CONSTRAINT fk_clonacion_origen              FOREIGN KEY (id_torneo_origen)    REFERENCES torneos(id),
    CONSTRAINT fk_clonacion_clonado             FOREIGN KEY (id_torneo_clonado)   REFERENCES torneos(id),
    CONSTRAINT fk_clonacion_usuario             FOREIGN KEY (id_usuario_clonador) REFERENCES usuarios(id)
);
GO

-- RF 2.1 - Configuracion de formato Liga
CREATE TABLE torneos_config_liga (
    id                      INT          IDENTITY(1,1) PRIMARY KEY,
    codigo                  VARCHAR(50)  NOT NULL,
    id_torneo               INT          NOT NULL,
    ida_y_vuelta            BIT          NOT NULL DEFAULT 0,
    puntos_victoria         INT          NOT NULL DEFAULT 3,
    puntos_empate           INT          NOT NULL DEFAULT 1,
    puntos_derrota          INT          NOT NULL DEFAULT 0,
    puntos_wo_ganador       INT          NOT NULL DEFAULT 3,
    puntos_wo_perdedor      INT          NOT NULL DEFAULT 0,
    criterio_desempate_1    VARCHAR(50)  NOT NULL DEFAULT 'PUNTOS',
    criterio_desempate_2    VARCHAR(50)           DEFAULT 'DIFERENCIA_GOLES',
    criterio_desempate_3    VARCHAR(50)           DEFAULT 'GOLES_FAVOR',
    criterio_desempate_4    VARCHAR(50)           DEFAULT 'ENFRENTAMIENTO_DIRECTO',
    aplica_penales_empate   BIT          NOT NULL DEFAULT 0,
    jornadas_totales        INT,
    descansos_por_equipo    INT          NOT NULL DEFAULT 0,
    fecha_creacion          DATETIME2    NOT NULL DEFAULT GETDATE(),
    activo                  BIT          NOT NULL DEFAULT 1,
    CONSTRAINT uq_torneos_config_liga_codigo   UNIQUE (codigo),
    CONSTRAINT uq_torneos_config_liga_torneo   UNIQUE (id_torneo),
    CONSTRAINT fk_torneos_config_liga_torneo   FOREIGN KEY (id_torneo) REFERENCES torneos(id)
);
GO

-- RF 2.1 - Configuracion de formato Eliminatoria Directa
CREATE TABLE torneos_config_eliminatoria (
    id                      INT          IDENTITY(1,1) PRIMARY KEY,
    codigo                  VARCHAR(50)  NOT NULL,
    id_torneo               INT          NOT NULL,
    ida_y_vuelta            BIT          NOT NULL DEFAULT 0,
    aplica_gol_visitante    BIT          NOT NULL DEFAULT 0,
    aplica_penales_empate   BIT          NOT NULL DEFAULT 1,
    aplica_muerte_subita    BIT          NOT NULL DEFAULT 0,
    tiene_dieciseisavos     BIT          NOT NULL DEFAULT 0,
    tiene_octavos           BIT          NOT NULL DEFAULT 0,
    tiene_cuartos           BIT          NOT NULL DEFAULT 1,
    tiene_semifinales       BIT          NOT NULL DEFAULT 1,
    tiene_tercer_lugar      BIT          NOT NULL DEFAULT 1,
    tiene_final             BIT          NOT NULL DEFAULT 1,
    sistema_bye             VARCHAR(30)  NOT NULL DEFAULT 'MEJOR_RANKING',
    fecha_creacion          DATETIME2    NOT NULL DEFAULT GETDATE(),
    activo                  BIT          NOT NULL DEFAULT 1,
    CONSTRAINT uq_torneos_config_elim_codigo  UNIQUE (codigo),
    CONSTRAINT uq_torneos_config_elim_torneo  UNIQUE (id_torneo),
    CONSTRAINT ck_torneos_config_elim_bye     CHECK (sistema_bye IN ('ALEATORIO','MEJOR_RANKING','PEOR_RANKING')),
    CONSTRAINT fk_torneos_config_elim_torneo  FOREIGN KEY (id_torneo) REFERENCES torneos(id)
);
GO

-- RF 2.1 - Configuracion de formato Grupos + Eliminatoria
CREATE TABLE torneos_config_grupos_eliminatoria (
    id                              INT          IDENTITY(1,1) PRIMARY KEY,
    codigo                          VARCHAR(50)  NOT NULL,
    id_torneo                       INT          NOT NULL,
    numero_grupos                   INT          NOT NULL,
    equipos_por_grupo               INT          NOT NULL,
    grupos_ida_y_vuelta             BIT          NOT NULL DEFAULT 0,
    equipos_clasifican_por_grupo    INT          NOT NULL DEFAULT 2,
    aplica_mejores_terceros         BIT          NOT NULL DEFAULT 0,
    cantidad_mejores_terceros       INT          NOT NULL DEFAULT 0,
    puntos_victoria                 INT          NOT NULL DEFAULT 3,
    puntos_empate                   INT          NOT NULL DEFAULT 1,
    puntos_derrota                  INT          NOT NULL DEFAULT 0,
    criterio_desempate_grupos_1     VARCHAR(50)  NOT NULL DEFAULT 'PUNTOS',
    criterio_desempate_grupos_2     VARCHAR(50)           DEFAULT 'DIFERENCIA_GOLES',
    criterio_desempate_grupos_3     VARCHAR(50)           DEFAULT 'GOLES_FAVOR',
    criterio_desempate_grupos_4     VARCHAR(50)           DEFAULT 'ENFRENTAMIENTO_DIRECTO',
    eliminatoria_ida_y_vuelta       BIT          NOT NULL DEFAULT 0,
    eliminatoria_gol_visitante      BIT          NOT NULL DEFAULT 0,
    eliminatoria_penales            BIT          NOT NULL DEFAULT 1,
    tiene_tercer_lugar              BIT          NOT NULL DEFAULT 1,
    tipo_sorteo                     VARCHAR(30)  NOT NULL DEFAULT 'AUTOMATICO',
    fecha_creacion                  DATETIME2    NOT NULL DEFAULT GETDATE(),
    activo                          BIT          NOT NULL DEFAULT 1,
    CONSTRAINT uq_torneos_config_ge_codigo  UNIQUE (codigo),
    CONSTRAINT uq_torneos_config_ge_torneo  UNIQUE (id_torneo),
    CONSTRAINT ck_torneos_config_ge_sorteo  CHECK (tipo_sorteo IN ('AUTOMATICO','MANUAL')),
    CONSTRAINT fk_torneos_config_ge_torneo  FOREIGN KEY (id_torneo) REFERENCES torneos(id)
);
GO

-- RF 2.1 CORRECCION: Configuracion de cruces entre grupos en fase eliminatoria
CREATE TABLE torneos_config_cruces_grupos (
    id                      INT          IDENTITY(1,1) PRIMARY KEY,
    codigo                  VARCHAR(50)  NOT NULL,
    id_torneo               INT          NOT NULL,
    posicion_local          INT          NOT NULL,
    letra_grupo_local       VARCHAR(5),
    posicion_visitante      INT          NOT NULL,
    letra_grupo_visitante   VARCHAR(5),
    fase_eliminatoria       VARCHAR(50)  NOT NULL,
    numero_llave            INT          NOT NULL DEFAULT 1,
    tipo_cruce              VARCHAR(30)  NOT NULL DEFAULT 'FIJO',
    fecha_creacion          DATETIME2    NOT NULL DEFAULT GETDATE(),
    activo                  BIT          NOT NULL DEFAULT 1,
    CONSTRAINT uq_torneos_config_cruces_codigo  UNIQUE (codigo),
    CONSTRAINT ck_torneos_config_cruces_tipo    CHECK (tipo_cruce IN ('FIJO','SORTEO_LIBRE')),
    CONSTRAINT fk_torneos_config_cruces_torneo  FOREIGN KEY (id_torneo) REFERENCES torneos(id)
);

CREATE INDEX idx_torneos_config_cruces ON torneos_config_cruces_grupos(id_torneo, fase_eliminatoria);
GO

-- RF 2.1 - Fases del torneo (instancias concretas: Grupo A, Grupo B, Cuartos, etc.)
CREATE TABLE torneos_fases (
    id                  INT           IDENTITY(1,1) PRIMARY KEY,
    codigo              VARCHAR(50)   NOT NULL,
    id_torneo           INT           NOT NULL,
    id_fase_catalogo    INT           NOT NULL,
    nombre              VARCHAR(100)  NOT NULL,
    orden               INT           NOT NULL,
    letra_grupo         VARCHAR(5),
    fecha_inicio        DATE,
    fecha_fin           DATE,
    estado              VARCHAR(20)   NOT NULL DEFAULT 'PENDIENTE',
    esta_activa         BIT           NOT NULL DEFAULT 0,
    metadata            NVARCHAR(MAX) NOT NULL DEFAULT '{}',
    activo              BIT           NOT NULL DEFAULT 1,
    CONSTRAINT uq_torneos_fases_codigo   UNIQUE (codigo),
    CONSTRAINT ck_torneos_fases_estado   CHECK (estado IN ('PENDIENTE','EN_CURSO','FINALIZADA','CANCELADA')),
    CONSTRAINT uq_torneos_fases_torneo   UNIQUE (id_torneo, id_fase_catalogo, letra_grupo),
    CONSTRAINT fk_torneos_fases_torneo   FOREIGN KEY (id_torneo)        REFERENCES torneos(id),
    CONSTRAINT fk_torneos_fases_catalogo FOREIGN KEY (id_fase_catalogo) REFERENCES fases_torneo_catalogo(id)
);

CREATE INDEX idx_torneos_fases ON torneos_fases(id_torneo);
GO

-- RF 9.2 - Asignacion de canchas a torneos
CREATE TABLE torneos_canchas (
    id                      INT           IDENTITY(1,1) PRIMARY KEY,
    codigo                  VARCHAR(50)   NOT NULL,
    id_torneo               INT           NOT NULL,
    id_cancha               INT           NOT NULL,
    capacidad_asignada      INT,
    horarios_configuracion  NVARCHAR(MAX),
    activo                  BIT           NOT NULL DEFAULT 1,
    fecha_asignacion        DATETIME2     NOT NULL DEFAULT GETDATE(),
    id_usuario_asignacion   INT,
    metadata                NVARCHAR(MAX) NOT NULL DEFAULT '{}',
    CONSTRAINT uq_torneos_canchas_codigo   UNIQUE (codigo),
    CONSTRAINT uq_torneos_canchas_torneo   UNIQUE (id_torneo, id_cancha),
    CONSTRAINT fk_torneos_canchas_torneo   FOREIGN KEY (id_torneo)           REFERENCES torneos(id),
    CONSTRAINT fk_torneos_canchas_cancha   FOREIGN KEY (id_cancha)           REFERENCES canchas(id),
    CONSTRAINT fk_torneos_canchas_usuario  FOREIGN KEY (id_usuario_asignacion) REFERENCES usuarios(id)
);
GO

-- RF 9.3 - Bloqueos de canchas en fechas especificas
CREATE TABLE bloqueos_canchas (
    id                  INT           IDENTITY(1,1) PRIMARY KEY,
    codigo              VARCHAR(50)   NOT NULL,
    id_cancha           INT           NOT NULL,
    fecha_inicio        DATETIME2     NOT NULL,
    fecha_fin           DATETIME2     NOT NULL,
    motivo              NVARCHAR(MAX) NOT NULL,
    activo              BIT           NOT NULL DEFAULT 1,
    fecha_creacion      DATETIME2     NOT NULL DEFAULT GETDATE(),
    id_usuario_creacion INT,
    metadata            NVARCHAR(MAX) NOT NULL DEFAULT '{}',
    CONSTRAINT uq_bloqueos_canchas_codigo      UNIQUE (codigo),
    CONSTRAINT ck_bloqueos_canchas_fechas      CHECK (fecha_fin > fecha_inicio),
    CONSTRAINT fk_bloqueos_canchas_cancha      FOREIGN KEY (id_cancha)           REFERENCES canchas(id),
    CONSTRAINT fk_bloqueos_canchas_usuario     FOREIGN KEY (id_usuario_creacion) REFERENCES usuarios(id)
);

CREATE INDEX idx_bloqueos_canchas ON bloqueos_canchas(id_cancha, fecha_inicio, fecha_fin);
GO

-- RF 2.3, 4.1 - Franjas horarias configuradas por torneo y dia de semana
CREATE TABLE torneos_horarios (
    id                      INT          IDENTITY(1,1) PRIMARY KEY,
    codigo                  VARCHAR(50)  NOT NULL,
    id_torneo               INT          NOT NULL,
    dia_semana              INT          NOT NULL,
    hora_inicio             TIME         NOT NULL,
    hora_fin                TIME         NOT NULL,
    duracion_partido        INT,
    tiempo_entre_partidos   INT          NOT NULL DEFAULT 0,
    max_partidos_simultaneos INT         NOT NULL DEFAULT 1,
    activo                  BIT          NOT NULL DEFAULT 1,
    fecha_creacion          DATETIME2    NOT NULL DEFAULT GETDATE(),
    id_usuario_creacion     INT,
    metadata                NVARCHAR(MAX) NOT NULL DEFAULT '{}',
    CONSTRAINT uq_torneos_horarios_codigo   UNIQUE (codigo),
    CONSTRAINT ck_torneos_horarios_dia      CHECK (dia_semana BETWEEN 1 AND 7),
    CONSTRAINT ck_torneos_horarios_horas    CHECK (hora_fin > hora_inicio),
    CONSTRAINT fk_torneos_horarios_torneo   FOREIGN KEY (id_torneo)           REFERENCES torneos(id),
    CONSTRAINT fk_torneos_horarios_usuario  FOREIGN KEY (id_usuario_creacion) REFERENCES usuarios(id)
);

CREATE INDEX idx_torneos_horarios ON torneos_horarios(id_torneo, dia_semana);
GO

-- RF 2.3 CORRECCION: Fechas bloqueadas globales del torneo (feriados, descansos)
CREATE TABLE torneos_fechas_bloqueadas (
    id                  INT           IDENTITY(1,1) PRIMARY KEY,
    codigo              VARCHAR(50)   NOT NULL,
    id_torneo           INT           NOT NULL,
    fecha_inicio        DATE          NOT NULL,
    fecha_fin           DATE          NOT NULL,
    motivo              VARCHAR(200)  NOT NULL,
    activo              BIT           NOT NULL DEFAULT 1,
    fecha_creacion      DATETIME2     NOT NULL DEFAULT GETDATE(),
    id_usuario_creacion INT,
    metadata            NVARCHAR(MAX) NOT NULL DEFAULT '{}',
    CONSTRAINT uq_torneos_fechas_bloq_codigo   UNIQUE (codigo),
    CONSTRAINT ck_torneos_fechas_bloq_fechas   CHECK (fecha_fin >= fecha_inicio),
    CONSTRAINT fk_torneos_fechas_bloq_torneo   FOREIGN KEY (id_torneo)           REFERENCES torneos(id),
    CONSTRAINT fk_torneos_fechas_bloq_usuario  FOREIGN KEY (id_usuario_creacion) REFERENCES usuarios(id)
);

CREATE INDEX idx_torneos_fechas_bloq ON torneos_fechas_bloqueadas(id_torneo, fecha_inicio, fecha_fin);
GO

-- RF 2.7 - Reglamentos del torneo con control de versiones
CREATE TABLE torneos_reglamentos (
    id                  INT           IDENTITY(1,1) PRIMARY KEY,
    codigo              VARCHAR(50)   NOT NULL,
    id_torneo           INT           NOT NULL,
    titulo              VARCHAR(200)  NOT NULL,
    version             VARCHAR(20)   NOT NULL,
    fecha_vigencia      DATE          NOT NULL,
    archivo_url         NVARCHAR(MAX) NOT NULL,
    version_anterior_id INT,
    notas_cambios       NVARCHAR(MAX),
    activo              BIT           NOT NULL DEFAULT 1,
    fecha_carga         DATETIME2     NOT NULL DEFAULT GETDATE(),
    id_usuario_carga    INT,
    metadata            NVARCHAR(MAX) NOT NULL DEFAULT '{}',
    CONSTRAINT uq_torneos_reglamentos_codigo   UNIQUE (codigo),
    CONSTRAINT fk_torneos_reglamentos_torneo   FOREIGN KEY (id_torneo)        REFERENCES torneos(id),
    CONSTRAINT fk_torneos_reglamentos_anterior FOREIGN KEY (version_anterior_id) REFERENCES torneos_reglamentos(id),
    CONSTRAINT fk_torneos_reglamentos_usuario  FOREIGN KEY (id_usuario_carga) REFERENCES usuarios(id)
);

CREATE INDEX idx_torneos_reglamentos ON torneos_reglamentos(id_torneo, activo);
GO

-- RF 2.8 - Categorias dentro de un torneo (Sub-15, Sub-20, etc.)
CREATE TABLE torneos_categorias (
    id                  INT          IDENTITY(1,1) PRIMARY KEY,
    codigo              VARCHAR(50)  NOT NULL,
    id_torneo           INT          NOT NULL,
    nombre              VARCHAR(100) NOT NULL,
    edad_minima         INT,
    edad_maxima         INT,
    genero_permitido    VARCHAR(20),
    id_formato          INT,
    fecha_inicio        DATE,
    fecha_fin           DATE,
    activo              BIT          NOT NULL DEFAULT 1,
    fecha_creacion      DATETIME2    NOT NULL DEFAULT GETDATE(),
    id_usuario_creacion INT,
    metadata            NVARCHAR(MAX) NOT NULL DEFAULT '{}',
    CONSTRAINT uq_torneos_categorias_codigo    UNIQUE (codigo),
    CONSTRAINT ck_torneos_categorias_genero    CHECK (genero_permitido IN ('MASCULINO','FEMENINO','MIXTO') OR genero_permitido IS NULL),
    CONSTRAINT fk_torneos_categorias_torneo    FOREIGN KEY (id_torneo)           REFERENCES torneos(id),
    CONSTRAINT fk_torneos_categorias_formato   FOREIGN KEY (id_formato)          REFERENCES tipos_formato_torneo(id),
    CONSTRAINT fk_torneos_categorias_usuario   FOREIGN KEY (id_usuario_creacion) REFERENCES usuarios(id)
);

CREATE INDEX idx_torneos_categorias ON torneos_categorias(id_torneo);
GO

-- RF 2.2 CORRECCION: Configuracion de arbitros por torneo
CREATE TABLE torneos_arbitros_config (
    id                      INT          IDENTITY(1,1) PRIMARY KEY,
    codigo                  VARCHAR(50)  NOT NULL,
    id_torneo               INT          NOT NULL,
    id_usuario_arbitro      INT          NOT NULL,
    max_partidos_por_dia    INT          NOT NULL DEFAULT 3,
    max_partidos_por_semana INT,
    roles_asignados         NVARCHAR(MAX),
    activo                  BIT          NOT NULL DEFAULT 1,
    fecha_asignacion        DATETIME2    NOT NULL DEFAULT GETDATE(),
    id_usuario_asignador    INT,
    metadata                NVARCHAR(MAX) NOT NULL DEFAULT '{}',
    CONSTRAINT uq_torneos_arbitros_config_codigo   UNIQUE (codigo),
    CONSTRAINT uq_torneos_arbitros_config_torneo   UNIQUE (id_torneo, id_usuario_arbitro),
    CONSTRAINT fk_torneos_arbitros_config_torneo   FOREIGN KEY (id_torneo)           REFERENCES torneos(id),
    CONSTRAINT fk_torneos_arbitros_config_arbitro  FOREIGN KEY (id_usuario_arbitro)  REFERENCES usuarios(id),
    CONSTRAINT fk_torneos_arbitros_config_asignador FOREIGN KEY (id_usuario_asignador) REFERENCES usuarios(id)
);

CREATE INDEX idx_torneos_arbitros_config ON torneos_arbitros_config(id_torneo);
GO

-- RF 3.5 CORRECCION: Reglas de suspension automatica por torneo
CREATE TABLE reglas_suspension (
    id                          INT          IDENTITY(1,1) PRIMARY KEY,
    codigo                      VARCHAR(50)  NOT NULL,
    id_torneo                   INT          NOT NULL,
    tipo_tarjeta                VARCHAR(20)  NOT NULL,
    cantidad_tarjetas           INT          NOT NULL,
    partidos_suspension         INT          NOT NULL,
    aplica_acumulado            BIT          NOT NULL DEFAULT 1,
    reinicia_al_cumplir         BIT          NOT NULL DEFAULT 1,
    descripcion                 VARCHAR(200),
    activo                      BIT          NOT NULL DEFAULT 1,
    fecha_creacion              DATETIME2    NOT NULL DEFAULT GETDATE(),
    id_usuario_creacion         INT,
    metadata                    NVARCHAR(MAX) NOT NULL DEFAULT '{}',
    CONSTRAINT uq_reglas_suspension_codigo  UNIQUE (codigo),
    CONSTRAINT ck_reglas_suspension_tarjeta CHECK (tipo_tarjeta IN ('AMARILLA','ROJA_DIRECTA','DOBLE_AMARILLA')),
    CONSTRAINT ck_reglas_suspension_cant    CHECK (cantidad_tarjetas > 0),
    CONSTRAINT ck_reglas_suspension_partidos CHECK (partidos_suspension > 0),
    CONSTRAINT fk_reglas_suspension_torneo  FOREIGN KEY (id_torneo)           REFERENCES torneos(id),
    CONSTRAINT fk_reglas_suspension_usuario FOREIGN KEY (id_usuario_creacion) REFERENCES usuarios(id)
);

CREATE INDEX idx_reglas_suspension ON reglas_suspension(id_torneo, tipo_tarjeta);
GO

-- RF 3.1, 3.2 - Inscripcion de equipos en torneos
CREATE TABLE equipos_torneos (
    id                      INT           IDENTITY(1,1) PRIMARY KEY,
    codigo                  VARCHAR(50)   NOT NULL,
    id_equipo               INT           NOT NULL,
    id_torneo               INT           NOT NULL,
    id_categoria            INT,
    fecha_inscripcion       DATETIME2     NOT NULL DEFAULT GETDATE(),
    aprobado                BIT           NOT NULL DEFAULT 0,
    fecha_aprobacion        DATETIME2,
    id_usuario_aprobacion   INT,
    motivo_rechazo          NVARCHAR(MAX),
    detalle_validaciones    NVARCHAR(MAX),
    letra_grupo             VARCHAR(5),
    tiene_bye               BIT           NOT NULL DEFAULT 0,
    id_fase_bye             INT,
    estado                  VARCHAR(20)   NOT NULL DEFAULT 'INSCRITO',
    motivo_estado           NVARCHAR(MAX),
    metadata                NVARCHAR(MAX) NOT NULL DEFAULT '{}',
    activo                  BIT           NOT NULL DEFAULT 1,
    CONSTRAINT uq_equipos_torneos_codigo   UNIQUE (codigo),
    CONSTRAINT uq_equipos_torneos          UNIQUE (id_equipo, id_torneo),
    CONSTRAINT ck_equipos_torneos_estado   CHECK (estado IN ('INSCRITO','PENDIENTE_APROBACION','APROBADO','RECHAZADO','ELIMINADO','RETIRADO')),
    CONSTRAINT fk_equipos_torneos_equipo   FOREIGN KEY (id_equipo)            REFERENCES equipos(id),
    CONSTRAINT fk_equipos_torneos_torneo   FOREIGN KEY (id_torneo)            REFERENCES torneos(id),
    CONSTRAINT fk_equipos_torneos_cat      FOREIGN KEY (id_categoria)         REFERENCES torneos_categorias(id),
    CONSTRAINT fk_equipos_torneos_aprob    FOREIGN KEY (id_usuario_aprobacion) REFERENCES usuarios(id),
    CONSTRAINT fk_equipos_torneos_fase_bye FOREIGN KEY (id_fase_bye)           REFERENCES torneos_fases(id)
);

CREATE INDEX idx_equipos_torneos_torneo   ON equipos_torneos(id_torneo);
CREATE INDEX idx_equipos_torneos_aprobado ON equipos_torneos(aprobado, id_torneo);
GO

-- ============================================================
-- CAPA 5: JUGADORES, MULTAS CONFIG, ANUNCIOS
-- ============================================================

-- RF 3.3 - Jugadores pertenecientes a equipos
CREATE TABLE jugadores_equipos (
    id              INT           IDENTITY(1,1) PRIMARY KEY,
    codigo          VARCHAR(50)   NOT NULL,
    id_jugador      INT           NOT NULL,
    id_equipo       INT           NOT NULL,
    numero_camiseta INT,
    posicion        VARCHAR(50),
    es_capitan      BIT           NOT NULL DEFAULT 0,
    estado          VARCHAR(20)   NOT NULL DEFAULT 'ACTIVO',
    fecha_inicio    DATETIME2     NOT NULL DEFAULT GETDATE(),
    fecha_fin       DATETIME2,
    motivo_fin      NVARCHAR(MAX),
    activo          BIT           NOT NULL DEFAULT 1,
    metadata        NVARCHAR(MAX) NOT NULL DEFAULT '{}',
    CONSTRAINT uq_jugadores_equipos_codigo    UNIQUE (codigo),
    CONSTRAINT uq_jugadores_equipos           UNIQUE (id_jugador, id_equipo),
    CONSTRAINT ck_jugadores_equipos_estado    CHECK (estado IN ('ACTIVO','INACTIVO','TRANSFERIDO','SUSPENDIDO')),
    CONSTRAINT fk_jugadores_equipos_jugador   FOREIGN KEY (id_jugador) REFERENCES usuarios(id),
    CONSTRAINT fk_jugadores_equipos_equipo    FOREIGN KEY (id_equipo)  REFERENCES equipos(id)
);

CREATE UNIQUE INDEX uq_jugadores_equipos_camiseta
    ON jugadores_equipos(id_equipo, numero_camiseta)
    WHERE numero_camiseta IS NOT NULL AND activo = 1;

CREATE INDEX idx_jugadores_equipos_equipo   ON jugadores_equipos(id_equipo);
CREATE INDEX idx_jugadores_equipos_jugador  ON jugadores_equipos(id_jugador);
GO

-- RF 6.1 - Configuracion de multas por torneo
CREATE TABLE torneos_config_multas (
    id                      INT            IDENTITY(1,1) PRIMARY KEY,
    codigo                  VARCHAR(50)    NOT NULL,
    id_torneo               INT            NOT NULL,
    id_tipo_multa           INT            NOT NULL,
    monto                   DECIMAL(12,2)  NOT NULL,
    moneda                  VARCHAR(10)    NOT NULL DEFAULT 'USD',
    descripcion             NVARCHAR(MAX),
    aplica_automaticamente  BIT            NOT NULL DEFAULT 0,
    trigger_automatico      VARCHAR(50),
    condiciones_aplicacion  NVARCHAR(MAX),
    plazo_pago_dias         INT            NOT NULL DEFAULT 7,
    fecha_creacion          DATETIME2      NOT NULL DEFAULT GETDATE(),
    activo                  BIT            NOT NULL DEFAULT 1,
    CONSTRAINT uq_torneos_config_multas_codigo   UNIQUE (codigo),
    CONSTRAINT uq_torneos_config_multas          UNIQUE (id_torneo, id_tipo_multa),
    CONSTRAINT ck_torneos_config_multas_monto    CHECK (monto > 0),
    CONSTRAINT fk_torneos_config_multas_torneo   FOREIGN KEY (id_torneo)     REFERENCES torneos(id),
    CONSTRAINT fk_torneos_config_multas_tipo     FOREIGN KEY (id_tipo_multa) REFERENCES tipos_multa(id)
);

CREATE INDEX idx_torneos_config_multas ON torneos_config_multas(id_torneo);
GO

-- RF 7.2 CORRECCION: Tabla de anuncios y comunicados del administrador
CREATE TABLE anuncios (
    id                  INT           IDENTITY(1,1) PRIMARY KEY,
    codigo              VARCHAR(50)   NOT NULL,
    id_torneo           INT,
    id_autor            INT           NOT NULL,
    titulo              VARCHAR(200)  NOT NULL,
    mensaje             NVARCHAR(MAX) NOT NULL,
    prioridad           VARCHAR(20)   NOT NULL DEFAULT 'NORMAL',
    audiencia           VARCHAR(30)   NOT NULL DEFAULT 'TODOS',
    adjuntos_url        NVARCHAR(MAX),
    programado_para     DATETIME2,
    estado              VARCHAR(20)   NOT NULL DEFAULT 'BORRADOR',
    fecha_envio_real    DATETIME2,
    fecha_creacion      DATETIME2     NOT NULL DEFAULT GETDATE(),
    fecha_modificacion  DATETIME2     NOT NULL DEFAULT GETDATE(),
    metadata            NVARCHAR(MAX) NOT NULL DEFAULT '{}',
    CONSTRAINT uq_anuncios_codigo     UNIQUE (codigo),
    CONSTRAINT ck_anuncios_prioridad  CHECK (prioridad  IN ('BAJA','NORMAL','ALTA','URGENTE')),
    CONSTRAINT ck_anuncios_audiencia  CHECK (audiencia  IN ('TODOS','CAPITANES','ARBITROS','JUGADORES','EQUIPOS_ESPECIFICOS')),
    CONSTRAINT ck_anuncios_estado     CHECK (estado     IN ('BORRADOR','PROGRAMADO','ENVIADO','CANCELADO')),
    CONSTRAINT fk_anuncios_torneo     FOREIGN KEY (id_torneo) REFERENCES torneos(id),
    CONSTRAINT fk_anuncios_autor      FOREIGN KEY (id_autor)  REFERENCES usuarios(id)
);

CREATE INDEX idx_anuncios_torneo ON anuncios(id_torneo);
CREATE INDEX idx_anuncios_estado  ON anuncios(estado);
GO

-- RF 7.2 - Destinatarios especificos de anuncios
CREATE TABLE anuncios_destinatarios (
    id          INT       IDENTITY(1,1) PRIMARY KEY,
    id_anuncio  INT       NOT NULL,
    id_usuario  INT,
    id_equipo   INT,
    leido       BIT       NOT NULL DEFAULT 0,
    fecha_lectura DATETIME2,
    CONSTRAINT fk_anuncios_dest_anuncio FOREIGN KEY (id_anuncio) REFERENCES anuncios(id),
    CONSTRAINT fk_anuncios_dest_usuario FOREIGN KEY (id_usuario) REFERENCES usuarios(id),
    CONSTRAINT fk_anuncios_dest_equipo  FOREIGN KEY (id_equipo)  REFERENCES equipos(id)
);

CREATE INDEX idx_anuncios_destinatarios ON anuncios_destinatarios(id_anuncio);
GO

-- ============================================================
-- CAPA 6: PARTIDOS Y SUSPENSIONES
-- ============================================================

-- RF 2.4, 4.2, 4.3, 4.4, 4.5 - Partidos del torneo
CREATE TABLE partidos (
    id                          INT           IDENTITY(1,1) PRIMARY KEY,
    codigo                      VARCHAR(50)   NOT NULL,
    id_torneo                   INT           NOT NULL,
    id_torneo_fase              INT,
    id_categoria                INT,

    id_equipo_local             INT           NOT NULL,
    id_equipo_visitante         INT           NOT NULL,

    fecha_hora                  DATETIME2     NOT NULL,
    jornada                     INT,
    es_ida_vuelta               BIT           NOT NULL DEFAULT 0,
    es_partido_vuelta           BIT           NOT NULL DEFAULT 0,
    id_partido_ida              INT,

    id_cancha                   INT,
    ubicacion_alternativa       VARCHAR(255),

    goles_local                 INT,
    goles_visitante             INT,
    goles_local_prorroga        INT                    DEFAULT 0,
    goles_visitante_prorroga    INT                    DEFAULT 0,
    hubo_penales                BIT           NOT NULL DEFAULT 0,
    goles_local_penales         INT,
    goles_visitante_penales     INT,

    estado                      VARCHAR(30)   NOT NULL DEFAULT 'PROGRAMADO',
    minuto_actual               INT,
    tiempo_actual                VARCHAR(20),
    hora_inicio_real            DATETIME2,
    hora_fin_real                DATETIME2,

    es_wo                       BIT           NOT NULL DEFAULT 0,
    id_equipo_ganador_wo        INT,
    id_equipo_ausente           INT,
    motivo_wo                   NVARCHAR(MAX),

    id_arbitro_principal        INT,
    id_arbitro_asistente1       INT,
    id_arbitro_asistente2       INT,
    id_cuarto_arbitro           INT,

    fecha_creacion              DATETIME2     NOT NULL DEFAULT GETDATE(),
    fecha_modificacion          DATETIME2     NOT NULL DEFAULT GETDATE(),
    id_usuario_modificacion     INT,
    activo                      BIT           NOT NULL DEFAULT 1,
    metadata                    NVARCHAR(MAX) NOT NULL DEFAULT '{}',

    CONSTRAINT uq_partidos_codigo          UNIQUE (codigo),
    CONSTRAINT ck_partidos_equipos         CHECK (id_equipo_local != id_equipo_visitante),
    CONSTRAINT ck_partidos_estado          CHECK (estado IN ('PROGRAMADO','EN_CURSO','PRIMER_TIEMPO','MEDIO_TIEMPO','SEGUNDO_TIEMPO','PRORROGA','PENALES','FINALIZADO','SUSPENDIDO','WO','CANCELADO')),
    CONSTRAINT fk_partidos_torneo          FOREIGN KEY (id_torneo)               REFERENCES torneos(id),
    CONSTRAINT fk_partidos_fase            FOREIGN KEY (id_torneo_fase)           REFERENCES torneos_fases(id),
    CONSTRAINT fk_partidos_categoria       FOREIGN KEY (id_categoria)             REFERENCES torneos_categorias(id),
    CONSTRAINT fk_partidos_local           FOREIGN KEY (id_equipo_local)          REFERENCES equipos(id),
    CONSTRAINT fk_partidos_visitante       FOREIGN KEY (id_equipo_visitante)      REFERENCES equipos(id),
    CONSTRAINT fk_partidos_ida             FOREIGN KEY (id_partido_ida)           REFERENCES partidos(id),
    CONSTRAINT fk_partidos_cancha          FOREIGN KEY (id_cancha)                REFERENCES canchas(id),
    CONSTRAINT fk_partidos_ganador_wo      FOREIGN KEY (id_equipo_ganador_wo)     REFERENCES equipos(id),
    CONSTRAINT fk_partidos_ausente_wo      FOREIGN KEY (id_equipo_ausente)        REFERENCES equipos(id),
    CONSTRAINT fk_partidos_arbitro1        FOREIGN KEY (id_arbitro_principal)     REFERENCES usuarios(id),
    CONSTRAINT fk_partidos_arbitro2        FOREIGN KEY (id_arbitro_asistente1)    REFERENCES usuarios(id),
    CONSTRAINT fk_partidos_arbitro3        FOREIGN KEY (id_arbitro_asistente2)    REFERENCES usuarios(id),
    CONSTRAINT fk_partidos_arbitro4        FOREIGN KEY (id_cuarto_arbitro)        REFERENCES usuarios(id),
    CONSTRAINT fk_partidos_modificacion    FOREIGN KEY (id_usuario_modificacion)  REFERENCES usuarios(id)
);

CREATE INDEX idx_partidos_torneo   ON partidos(id_torneo);
CREATE INDEX idx_partidos_fecha    ON partidos(fecha_hora);
CREATE INDEX idx_partidos_estado   ON partidos(estado);
CREATE INDEX idx_partidos_jornada  ON partidos(jornada, id_torneo);
GO

-- RF 3.5 - Suspensiones de jugadores (manual y automatica)
CREATE TABLE suspensiones (
    id                  INT           IDENTITY(1,1) PRIMARY KEY,
    codigo              VARCHAR(50)   NOT NULL,
    id_jugador          INT           NOT NULL,
    id_torneo           INT           NOT NULL,
    id_equipo           INT,
    tipo                VARCHAR(20)   NOT NULL,
    partidos_suspension INT,
    fecha_inicio        DATE          NOT NULL,
    fecha_fin           DATE,
    id_partido_origen   INT,
    id_evento_origen    INT,
    motivo              NVARCHAR(MAX) NOT NULL,
    id_regla_suspension INT,
    estado              VARCHAR(20)   NOT NULL DEFAULT 'ACTIVA',
    partidos_cumplidos  INT           NOT NULL DEFAULT 0,
    fecha_creacion      DATETIME2     NOT NULL DEFAULT GETDATE(),
    id_usuario_creacion INT,
    metadata            NVARCHAR(MAX) NOT NULL DEFAULT '{}',
    CONSTRAINT uq_suspensiones_codigo    UNIQUE (codigo),
    CONSTRAINT ck_suspensiones_tipo      CHECK (tipo   IN ('MANUAL','AUTOMATICA')),
    CONSTRAINT ck_suspensiones_estado    CHECK (estado IN ('ACTIVA','CUMPLIDA','ANULADA')),
    CONSTRAINT fk_suspensiones_jugador   FOREIGN KEY (id_jugador)          REFERENCES usuarios(id),
    CONSTRAINT fk_suspensiones_torneo    FOREIGN KEY (id_torneo)           REFERENCES torneos(id),
    CONSTRAINT fk_suspensiones_equipo    FOREIGN KEY (id_equipo)           REFERENCES equipos(id),
    CONSTRAINT fk_suspensiones_partido   FOREIGN KEY (id_partido_origen)   REFERENCES partidos(id),
    CONSTRAINT fk_suspensiones_regla     FOREIGN KEY (id_regla_suspension) REFERENCES reglas_suspension(id),
    CONSTRAINT fk_suspensiones_usuario   FOREIGN KEY (id_usuario_creacion) REFERENCES usuarios(id)
);

CREATE INDEX idx_suspensiones_jugador ON suspensiones(id_jugador, id_torneo);
CREATE INDEX idx_suspensiones_activas ON suspensiones(estado, fecha_fin) WHERE estado = 'ACTIVA';
GO

-- ============================================================
-- CAPA 7: EVENTOS, ACTAS, CONVOCATORIAS, ESTADISTICAS, MULTAS
-- ============================================================

-- RF 4.3 - Eventos registrados durante el partido en tiempo real
CREATE TABLE partidos_eventos (
    id                      INT           IDENTITY(1,1) PRIMARY KEY,
    codigo                  VARCHAR(50)   NOT NULL,
    id_partido              INT           NOT NULL,
    id_equipo               INT           NOT NULL,
    id_jugador              INT,
    tipo_evento             VARCHAR(30)   NOT NULL,
    minuto                  INT           NOT NULL,
    tiempo                  VARCHAR(20),
    descripcion             NVARCHAR(MAX),
    id_jugador_sale         INT,
    id_jugador_entra        INT,
    es_autogol              BIT           NOT NULL DEFAULT 0,
    es_penal                BIT           NOT NULL DEFAULT 0,
    id_jugador_asistencia   INT,
    fecha_registro          DATETIME2     NOT NULL DEFAULT GETDATE(),
    id_usuario_registro     INT,
    metadata                NVARCHAR(MAX) NOT NULL DEFAULT '{}',
    CONSTRAINT uq_partidos_eventos_codigo     UNIQUE (codigo),
    CONSTRAINT ck_partidos_eventos_tipo       CHECK (tipo_evento IN ('GOL','TARJETA_AMARILLA','TARJETA_ROJA','DOBLE_AMARILLA','SUSTITUCION','INICIO_PARTIDO','FIN_PRIMER_TIEMPO','INICIO_SEGUNDO_TIEMPO','FIN_PARTIDO','INICIO_PRORROGA','FIN_PRORROGA','PENALES')),
    CONSTRAINT ck_partidos_eventos_minuto     CHECK (minuto >= 0),
    CONSTRAINT fk_partidos_eventos_partido    FOREIGN KEY (id_partido)           REFERENCES partidos(id),
    CONSTRAINT fk_partidos_eventos_equipo     FOREIGN KEY (id_equipo)            REFERENCES equipos(id),
    CONSTRAINT fk_partidos_eventos_jugador    FOREIGN KEY (id_jugador)           REFERENCES usuarios(id),
    CONSTRAINT fk_partidos_eventos_sale       FOREIGN KEY (id_jugador_sale)      REFERENCES usuarios(id),
    CONSTRAINT fk_partidos_eventos_entra      FOREIGN KEY (id_jugador_entra)     REFERENCES usuarios(id),
    CONSTRAINT fk_partidos_eventos_asistencia FOREIGN KEY (id_jugador_asistencia) REFERENCES usuarios(id),
    CONSTRAINT fk_partidos_eventos_registro   FOREIGN KEY (id_usuario_registro)  REFERENCES usuarios(id)
);

CREATE INDEX idx_partidos_eventos_partido ON partidos_eventos(id_partido);
GO

-- RF 4.2 - Historial de reprogramaciones de partidos
CREATE TABLE partidos_reprogramaciones (
    id                      INT           IDENTITY(1,1) PRIMARY KEY,
    codigo                  VARCHAR(50)   NOT NULL,
    id_partido              INT           NOT NULL,
    id_motivo               INT,
    fecha_hora_original     DATETIME2     NOT NULL,
    fecha_hora_nueva        DATETIME2     NOT NULL,
    id_usuario_solicitud    INT,
    fecha_solicitud         DATETIME2     NOT NULL DEFAULT GETDATE(),
    motivo_detallado        NVARCHAR(MAX),
    requiere_aprobacion     BIT           NOT NULL DEFAULT 1,
    estado                  VARCHAR(20)   NOT NULL DEFAULT 'PENDIENTE',
    id_usuario_aprobacion   INT,
    fecha_aprobacion        DATETIME2,
    motivo_rechazo          NVARCHAR(MAX),
    metadata                NVARCHAR(MAX) NOT NULL DEFAULT '{}',
    CONSTRAINT uq_partidos_reprog_codigo      UNIQUE (codigo),
    CONSTRAINT ck_partidos_reprog_estado      CHECK (estado IN ('PENDIENTE','APROBADA','RECHAZADA')),
    CONSTRAINT fk_partidos_reprog_partido     FOREIGN KEY (id_partido)           REFERENCES partidos(id),
    CONSTRAINT fk_partidos_reprog_motivo      FOREIGN KEY (id_motivo)            REFERENCES motivos_reprogramacion(id),
    CONSTRAINT fk_partidos_reprog_solicitud   FOREIGN KEY (id_usuario_solicitud) REFERENCES usuarios(id),
    CONSTRAINT fk_partidos_reprog_aprobacion  FOREIGN KEY (id_usuario_aprobacion) REFERENCES usuarios(id)
);

CREATE INDEX idx_partidos_reprog ON partidos_reprogramaciones(id_partido);
GO

-- RF 3.8 - Convocatorias enviadas por el capitan 24h antes del partido
CREATE TABLE convocatorias (
    id                  INT           IDENTITY(1,1) PRIMARY KEY,
    codigo              VARCHAR(50)   NOT NULL,
    id_partido          INT           NOT NULL,
    id_equipo           INT           NOT NULL,
    fecha_convocatoria  DATETIME2     NOT NULL DEFAULT GETDATE(),
    id_capitan          INT           NOT NULL,
    titulares           NVARCHAR(MAX) NOT NULL,
    suplentes           NVARCHAR(MAX),
    estado              VARCHAR(20)   NOT NULL DEFAULT 'PENDIENTE',
    fecha_confirmacion  DATETIME2,
    fecha_creacion      DATETIME2     NOT NULL DEFAULT GETDATE(),
    fecha_modificacion  DATETIME2     NOT NULL DEFAULT GETDATE(),
    metadata            NVARCHAR(MAX) NOT NULL DEFAULT '{}',
    CONSTRAINT uq_convocatorias_codigo          UNIQUE (codigo),
    CONSTRAINT uq_convocatorias_partido_equipo  UNIQUE (id_partido, id_equipo),
    CONSTRAINT ck_convocatorias_estado          CHECK (estado IN ('PENDIENTE','CONFIRMADA','CERRADA','VENCIDA')),
    CONSTRAINT fk_convocatorias_partido         FOREIGN KEY (id_partido) REFERENCES partidos(id),
    CONSTRAINT fk_convocatorias_equipo          FOREIGN KEY (id_equipo)  REFERENCES equipos(id),
    CONSTRAINT fk_convocatorias_capitan         FOREIGN KEY (id_capitan) REFERENCES usuarios(id)
);

CREATE INDEX idx_convocatorias_partido ON convocatorias(id_partido, id_equipo);
GO

-- RF 3.8 - Registro de asistencia confirmado por el arbitro el dia del partido
CREATE TABLE asistencias_partido (
    id                  INT           IDENTITY(1,1) PRIMARY KEY,
    codigo              VARCHAR(50)   NOT NULL,
    id_partido          INT           NOT NULL,
    id_equipo           INT           NOT NULL,
    fecha_asistencia    DATETIME2     NOT NULL DEFAULT GETDATE(),
    id_arbitro          INT,
    jugadores_presentes NVARCHAR(MAX) NOT NULL,
    firma_capitan_url   NVARCHAR(MAX),
    fecha_firma_capitan DATETIME2,
    estado              VARCHAR(20)   NOT NULL DEFAULT 'PENDIENTE',
    fecha_creacion      DATETIME2     NOT NULL DEFAULT GETDATE(),
    metadata            NVARCHAR(MAX) NOT NULL DEFAULT '{}',
    CONSTRAINT uq_asistencias_partido_codigo        UNIQUE (codigo),
    CONSTRAINT uq_asistencias_partido_equipo        UNIQUE (id_partido, id_equipo),
    CONSTRAINT ck_asistencias_partido_estado        CHECK (estado IN ('PENDIENTE','CONFIRMADA')),
    CONSTRAINT fk_asistencias_partido_partido       FOREIGN KEY (id_partido) REFERENCES partidos(id),
    CONSTRAINT fk_asistencias_partido_equipo        FOREIGN KEY (id_equipo)  REFERENCES equipos(id),
    CONSTRAINT fk_asistencias_partido_arbitro       FOREIGN KEY (id_arbitro) REFERENCES usuarios(id)
);

CREATE INDEX idx_asistencias_partido ON asistencias_partido(id_partido, id_equipo);
GO

-- RF 4.4 CORRECCION: Acta digital del partido como entidad persistente
CREATE TABLE actas_partidos (
    id                      INT           IDENTITY(1,1) PRIMARY KEY,
    codigo                  VARCHAR(50)   NOT NULL,
    id_partido              INT           NOT NULL,
    marcador_final_local    INT           NOT NULL,
    marcador_final_visitante INT          NOT NULL,
    observaciones           NVARCHAR(MAX),
    incidencias             NVARCHAR(MAX),
    pdf_url                 NVARCHAR(MAX),
    estado                  VARCHAR(20)   NOT NULL DEFAULT 'BORRADOR',
    fecha_creacion          DATETIME2     NOT NULL DEFAULT GETDATE(),
    fecha_cierre            DATETIME2,
    id_usuario_creacion     INT,
    metadata                NVARCHAR(MAX) NOT NULL DEFAULT '{}',
    CONSTRAINT uq_actas_partidos_codigo    UNIQUE (codigo),
    CONSTRAINT uq_actas_partidos_partido   UNIQUE (id_partido),
    CONSTRAINT ck_actas_partidos_estado    CHECK (estado IN ('BORRADOR','FIRMADA','CERRADA')),
    CONSTRAINT fk_actas_partidos_partido   FOREIGN KEY (id_partido)         REFERENCES partidos(id),
    CONSTRAINT fk_actas_partidos_usuario   FOREIGN KEY (id_usuario_creacion) REFERENCES usuarios(id)
);
GO

-- RF 4.4 - Firmas digitales del acta
CREATE TABLE actas_firmas (
    id              INT           IDENTITY(1,1) PRIMARY KEY,
    id_acta         INT           NOT NULL,
    id_usuario      INT           NOT NULL,
    rol_firmante    VARCHAR(30)   NOT NULL,
    firma_url       NVARCHAR(MAX),
    fecha_firma     DATETIME2     NOT NULL DEFAULT GETDATE(),
    ip_firma        VARCHAR(50),
    metadata        NVARCHAR(MAX) NOT NULL DEFAULT '{}',
    CONSTRAINT uq_actas_firmas          UNIQUE (id_acta, id_usuario),
    CONSTRAINT ck_actas_firmas_rol      CHECK (rol_firmante IN ('ARBITRO_PRINCIPAL','CAPITAN_LOCAL','CAPITAN_VISITANTE')),
    CONSTRAINT fk_actas_firmas_acta     FOREIGN KEY (id_acta)    REFERENCES actas_partidos(id),
    CONSTRAINT fk_actas_firmas_usuario  FOREIGN KEY (id_usuario) REFERENCES usuarios(id)
);

CREATE INDEX idx_actas_firmas ON actas_firmas(id_acta);
GO

-- RF 2.4 CORRECCION: Registro de sorteos realizados
CREATE TABLE torneos_sorteos (
    id                  INT           IDENTITY(1,1) PRIMARY KEY,
    codigo              VARCHAR(50)   NOT NULL,
    id_torneo           INT           NOT NULL,
    tipo_sorteo         VARCHAR(30)   NOT NULL,
    resultado           NVARCHAR(MAX) NOT NULL,
    fecha_sorteo        DATETIME2     NOT NULL DEFAULT GETDATE(),
    id_usuario_ejecuta  INT,
    semilla_aleatoria   VARCHAR(100),
    anulado             BIT           NOT NULL DEFAULT 0,
    motivo_anulacion    NVARCHAR(MAX),
    metadata            NVARCHAR(MAX) NOT NULL DEFAULT '{}',
    CONSTRAINT uq_torneos_sorteos_codigo    UNIQUE (codigo),
    CONSTRAINT ck_torneos_sorteos_tipo      CHECK (tipo_sorteo IN ('GRUPOS','CRUCES_ELIMINATORIA','BYE')),
    CONSTRAINT fk_torneos_sorteos_torneo    FOREIGN KEY (id_torneo)           REFERENCES torneos(id),
    CONSTRAINT fk_torneos_sorteos_usuario   FOREIGN KEY (id_usuario_ejecuta)  REFERENCES usuarios(id)
);

CREATE INDEX idx_torneos_sorteos ON torneos_sorteos(id_torneo);
GO

-- RF 4.5 - Soporte documental para declaraciones de Walk Over
CREATE TABLE wo_documentos_soporte (
    id                  INT           IDENTITY(1,1) PRIMARY KEY,
    codigo              VARCHAR(50)   NOT NULL,
    id_partido          INT           NOT NULL,
    archivo_url         NVARCHAR(MAX) NOT NULL,
    archivo_nombre      VARCHAR(255),
    archivo_tipo        VARCHAR(100),
    archivo_tamano_bytes BIGINT,
    descripcion         VARCHAR(200),
    fecha_carga         DATETIME2     NOT NULL DEFAULT GETDATE(),
    id_usuario_carga    INT,
    metadata            NVARCHAR(MAX) NOT NULL DEFAULT '{}',
    CONSTRAINT uq_wo_documentos_codigo   UNIQUE (codigo),
    CONSTRAINT fk_wo_documentos_partido  FOREIGN KEY (id_partido)       REFERENCES partidos(id),
    CONSTRAINT fk_wo_documentos_usuario  FOREIGN KEY (id_usuario_carga) REFERENCES usuarios(id)
);

CREATE INDEX idx_wo_documentos ON wo_documentos_soporte(id_partido);
GO

-- RF 6.2 - Multas aplicadas a equipos o jugadores
CREATE TABLE multas (
    id                          INT            IDENTITY(1,1) PRIMARY KEY,
    codigo                      VARCHAR(50)    NOT NULL,
    id_torneo                   INT            NOT NULL,
    id_tipo_multa               INT            NOT NULL,
    id_equipo                   INT,
    id_jugador                  INT,
    id_partido                  INT,
    id_evento                   INT,
    generada_automaticamente    BIT            NOT NULL DEFAULT 0,
    monto                       DECIMAL(12,2)  NOT NULL,
    moneda                      VARCHAR(10)    NOT NULL DEFAULT 'USD',
    estado                      VARCHAR(20)    NOT NULL DEFAULT 'PENDIENTE',
    fecha_limite_pago           DATE,
    fecha_aplicacion            DATETIME2      NOT NULL DEFAULT GETDATE(),
    descripcion                 NVARCHAR(MAX),
    notas_internas              NVARCHAR(MAX),
    id_usuario_registro         INT,
    fecha_creacion              DATETIME2      NOT NULL DEFAULT GETDATE(),
    metadata                    NVARCHAR(MAX)  NOT NULL DEFAULT '{}',
    CONSTRAINT uq_multas_codigo          UNIQUE (codigo),
    CONSTRAINT ck_multas_monto           CHECK (monto > 0),
    CONSTRAINT ck_multas_estado          CHECK (estado IN ('PENDIENTE','PROCESANDO','PAGADA','ANULADA','VENCIDA')),
    CONSTRAINT fk_multas_torneo          FOREIGN KEY (id_torneo)          REFERENCES torneos(id),
    CONSTRAINT fk_multas_tipo            FOREIGN KEY (id_tipo_multa)      REFERENCES tipos_multa(id),
    CONSTRAINT fk_multas_equipo          FOREIGN KEY (id_equipo)          REFERENCES equipos(id),
    CONSTRAINT fk_multas_jugador         FOREIGN KEY (id_jugador)         REFERENCES usuarios(id),
    CONSTRAINT fk_multas_partido         FOREIGN KEY (id_partido)         REFERENCES partidos(id),
    CONSTRAINT fk_multas_evento          FOREIGN KEY (id_evento)          REFERENCES partidos_eventos(id),
    CONSTRAINT fk_multas_registro        FOREIGN KEY (id_usuario_registro) REFERENCES usuarios(id)
);

CREATE INDEX idx_multas_torneo  ON multas(id_torneo);
CREATE INDEX idx_multas_estado  ON multas(estado);
CREATE INDEX idx_multas_equipo  ON multas(id_equipo) WHERE id_equipo IS NOT NULL;
CREATE INDEX idx_multas_jugador ON multas(id_jugador) WHERE id_jugador IS NOT NULL;
GO

-- RF 5.1, 5.2 - Estadisticas de equipos por torneo y fase (tabla de posiciones)
CREATE TABLE estadisticas_equipos_torneos (
    id                  INT           IDENTITY(1,1) PRIMARY KEY,
    codigo              VARCHAR(50)   NOT NULL,
    id_equipo           INT           NOT NULL,
    id_torneo           INT           NOT NULL,
    id_torneo_fase      INT,
    partidos_jugados    INT           NOT NULL DEFAULT 0,
    partidos_ganados    INT           NOT NULL DEFAULT 0,
    partidos_empatados  INT           NOT NULL DEFAULT 0,
    partidos_perdidos   INT           NOT NULL DEFAULT 0,
    goles_favor         INT           NOT NULL DEFAULT 0,
    goles_contra        INT           NOT NULL DEFAULT 0,
    diferencia_goles    AS (goles_favor - goles_contra) PERSISTED,
    puntos              INT           NOT NULL DEFAULT 0,
    tarjetas_amarillas  INT           NOT NULL DEFAULT 0,
    tarjetas_rojas      INT           NOT NULL DEFAULT 0,
    posicion            INT,
    racha_actual        VARCHAR(20),
    fecha_actualizacion DATETIME2     NOT NULL DEFAULT GETDATE(),
    metadata            NVARCHAR(MAX) NOT NULL DEFAULT '{}',
    CONSTRAINT uq_estadisticas_equipos_codigo   UNIQUE (codigo),
    CONSTRAINT uq_estadisticas_equipos          UNIQUE (id_equipo, id_torneo, id_torneo_fase),
    CONSTRAINT fk_estadisticas_equipos_equipo   FOREIGN KEY (id_equipo)      REFERENCES equipos(id),
    CONSTRAINT fk_estadisticas_equipos_torneo   FOREIGN KEY (id_torneo)      REFERENCES torneos(id),
    CONSTRAINT fk_estadisticas_equipos_fase     FOREIGN KEY (id_torneo_fase) REFERENCES torneos_fases(id)
);

CREATE INDEX idx_estadisticas_equipos ON estadisticas_equipos_torneos(id_equipo, id_torneo);
GO

-- RF 5.2, 5.3 - Estadisticas individuales de jugadores por torneo
CREATE TABLE estadisticas_jugadores (
    id                  INT           IDENTITY(1,1) PRIMARY KEY,
    codigo              VARCHAR(50)   NOT NULL,
    id_jugador          INT           NOT NULL,
    id_equipo           INT           NOT NULL,
    id_torneo           INT           NOT NULL,
    partidos_jugados    INT           NOT NULL DEFAULT 0,
    minutos_jugados     INT           NOT NULL DEFAULT 0,
    goles               INT           NOT NULL DEFAULT 0,
    asistencias         INT           NOT NULL DEFAULT 0,
    autogoles           INT           NOT NULL DEFAULT 0,
    tarjetas_amarillas  INT           NOT NULL DEFAULT 0,
    tarjetas_rojas      INT           NOT NULL DEFAULT 0,
    penales_marcados    INT           NOT NULL DEFAULT 0,
    penales_fallados    INT           NOT NULL DEFAULT 0,
    fecha_actualizacion DATETIME2     NOT NULL DEFAULT GETDATE(),
    metadata            NVARCHAR(MAX) NOT NULL DEFAULT '{}',
    CONSTRAINT uq_estadisticas_jugadores_codigo  UNIQUE (codigo),
    CONSTRAINT uq_estadisticas_jugadores         UNIQUE (id_jugador, id_equipo, id_torneo),
    CONSTRAINT fk_estadisticas_jugadores_jugador FOREIGN KEY (id_jugador) REFERENCES usuarios(id),
    CONSTRAINT fk_estadisticas_jugadores_equipo  FOREIGN KEY (id_equipo)  REFERENCES equipos(id),
    CONSTRAINT fk_estadisticas_jugadores_torneo  FOREIGN KEY (id_torneo)  REFERENCES torneos(id)
);

CREATE INDEX idx_estadisticas_jugadores ON estadisticas_jugadores(id_jugador, id_torneo);
GO

-- ============================================================
-- CAPA 8: PENALES Y PAGOS
-- ============================================================

-- RF 4.4 - Resultado de la tanda de penales
CREATE TABLE penales_tanda (
    id                      INT       IDENTITY(1,1) PRIMARY KEY,
    codigo                  VARCHAR(50) NOT NULL,
    id_partido              INT       NOT NULL,
    id_equipo_ganador       INT       NOT NULL,
    goles_equipo_local      INT       NOT NULL,
    goles_equipo_visitante  INT       NOT NULL,
    hubo_muerte_subita      BIT       NOT NULL DEFAULT 0,
    numero_rondas           INT       NOT NULL,
    fecha_registro          DATETIME2 NOT NULL DEFAULT GETDATE(),
    metadata                NVARCHAR(MAX) NOT NULL DEFAULT '{}',
    CONSTRAINT uq_penales_tanda_codigo   UNIQUE (codigo),
    CONSTRAINT uq_penales_tanda_partido  UNIQUE (id_partido),
    CONSTRAINT fk_penales_tanda_partido  FOREIGN KEY (id_partido)        REFERENCES partidos(id),
    CONSTRAINT fk_penales_tanda_ganador  FOREIGN KEY (id_equipo_ganador) REFERENCES equipos(id)
);
GO

-- RF 6.3 - Historial de pagos de multas con comprobantes
CREATE TABLE multas_historial_pagos (
    id                      INT            IDENTITY(1,1) PRIMARY KEY,
    codigo                  VARCHAR(50)    NOT NULL,
    id_multa                INT            NOT NULL,
    id_metodo_pago          INT            NOT NULL,
    monto_pagado            DECIMAL(12,2)  NOT NULL,
    moneda                  VARCHAR(10)    NOT NULL DEFAULT 'USD',
    fecha_pago              DATETIME2      NOT NULL DEFAULT GETDATE(),
    codigo_transaccion      VARCHAR(200),
    comprobante_url         NVARCHAR(MAX),
    comprobante_verificado  BIT            NOT NULL DEFAULT 0,
    fecha_verificacion      DATETIME2,
    id_usuario_verificacion INT,
    estado                  VARCHAR(20)    NOT NULL DEFAULT 'PROCESANDO',
    motivo_rechazo          NVARCHAR(MAX),
    id_usuario_pago         INT,
    metadata                NVARCHAR(MAX)  NOT NULL DEFAULT '{}',
    CONSTRAINT uq_multas_pagos_codigo        UNIQUE (codigo),
    CONSTRAINT ck_multas_pagos_estado        CHECK (estado IN ('PROCESANDO','APROBADO','RECHAZADO')),
    CONSTRAINT ck_multas_pagos_monto         CHECK (monto_pagado > 0),
    CONSTRAINT fk_multas_pagos_multa         FOREIGN KEY (id_multa)                REFERENCES multas(id),
    CONSTRAINT fk_multas_pagos_metodo        FOREIGN KEY (id_metodo_pago)          REFERENCES metodos_pago(id),
    CONSTRAINT fk_multas_pagos_verificacion  FOREIGN KEY (id_usuario_verificacion) REFERENCES usuarios(id),
    CONSTRAINT fk_multas_pagos_pago          FOREIGN KEY (id_usuario_pago)         REFERENCES usuarios(id)
);

CREATE INDEX idx_multas_pagos ON multas_historial_pagos(id_multa);
GO

-- ============================================================
-- CAPA 9: NOTIFICACIONES, IA, CREDENCIALES, AUDITORIA
-- ============================================================

-- RF 7.1, 7.3 - Notificaciones automaticas del sistema
CREATE TABLE notificaciones (
    id                      INT           IDENTITY(1,1) PRIMARY KEY,
    codigo                  VARCHAR(50)   NOT NULL,
    id_tipo_notificacion    INT           NOT NULL,
    id_usuario_destino      INT           NOT NULL,
    titulo                  VARCHAR(200)  NOT NULL,
    mensaje                 NVARCHAR(MAX) NOT NULL,
    prioridad               VARCHAR(20)   NOT NULL DEFAULT 'MEDIA',
    id_torneo               INT,
    id_equipo               INT,
    id_partido               INT,
    id_multa                INT,
    id_anuncio               INT,
    accion_url               NVARCHAR(MAX),
    accion_tipo               VARCHAR(50),
    leida                    BIT           NOT NULL DEFAULT 0,
    fecha_lectura             DATETIME2,
    archivada                 BIT           NOT NULL DEFAULT 0,
    fecha_creacion            DATETIME2     NOT NULL DEFAULT GETDATE(),
    fecha_programada_envio   DATETIME2,
    enviada                   BIT           NOT NULL DEFAULT 0,
    fecha_envio                DATETIME2,
    metadata                  NVARCHAR(MAX) NOT NULL DEFAULT '{}',
    CONSTRAINT uq_notificaciones_codigo          UNIQUE (codigo),
    CONSTRAINT ck_notificaciones_prioridad       CHECK (prioridad IN ('BAJA','MEDIA','ALTA','CRITICA')),
    CONSTRAINT fk_notificaciones_tipo            FOREIGN KEY (id_tipo_notificacion) REFERENCES tipos_notificacion(id),
    CONSTRAINT fk_notificaciones_usuario         FOREIGN KEY (id_usuario_destino)   REFERENCES usuarios(id),
    CONSTRAINT fk_notificaciones_torneo          FOREIGN KEY (id_torneo)            REFERENCES torneos(id),
    CONSTRAINT fk_notificaciones_equipo          FOREIGN KEY (id_equipo)            REFERENCES equipos(id),
    CONSTRAINT fk_notificaciones_partido         FOREIGN KEY (id_partido)           REFERENCES partidos(id),
    CONSTRAINT fk_notificaciones_multa           FOREIGN KEY (id_multa)             REFERENCES multas(id),
    CONSTRAINT fk_notificaciones_anuncio         FOREIGN KEY (id_anuncio)           REFERENCES anuncios(id)
);

CREATE INDEX idx_notificaciones_usuario ON notificaciones(id_usuario_destino);
CREATE INDEX idx_notificaciones_no_leidas ON notificaciones(id_usuario_destino, leida) WHERE leida = 0;
GO

-- RF 7.3 - Preferencias de notificacion por usuario y tipo
CREATE TABLE preferencias_notificaciones (
    id                      INT       IDENTITY(1,1) PRIMARY KEY,
    id_usuario              INT       NOT NULL,
    id_tipo_notificacion    INT       NOT NULL,
    push_activado           BIT       NOT NULL DEFAULT 1,
    email_activado          BIT       NOT NULL DEFAULT 1,
    sms_activado            BIT       NOT NULL DEFAULT 0,
    fecha_modificacion      DATETIME2 NOT NULL DEFAULT GETDATE(),
    CONSTRAINT uq_preferencias_notificaciones UNIQUE (id_usuario, id_tipo_notificacion),
    CONSTRAINT fk_preferencias_notif_usuario  FOREIGN KEY (id_usuario)           REFERENCES usuarios(id),
    CONSTRAINT fk_preferencias_notif_tipo     FOREIGN KEY (id_tipo_notificacion) REFERENCES tipos_notificacion(id)
);
GO

-- RF 3.7 - Credenciales oficiales con QR para jugadores
CREATE TABLE credenciales (
    id                  INT           IDENTITY(1,1) PRIMARY KEY,
    codigo              VARCHAR(50)   NOT NULL,
    id_torneo           INT           NOT NULL,
    id_jugador          INT           NOT NULL,
    id_equipo           INT,
    codigo_qr           NVARCHAR(MAX),
    pdf_url             NVARCHAR(MAX),
    plantilla_utilizada VARCHAR(100),
    version             INT           NOT NULL DEFAULT 1,
    activo              BIT           NOT NULL DEFAULT 1,
    fecha_generacion    DATETIME2     NOT NULL DEFAULT GETDATE(),
    fecha_expiracion    DATE,
    id_usuario_generador INT,
    metadata            NVARCHAR(MAX) NOT NULL DEFAULT '{}',
    CONSTRAINT uq_credenciales_codigo    UNIQUE (codigo),
    CONSTRAINT fk_credenciales_torneo    FOREIGN KEY (id_torneo)           REFERENCES torneos(id),
    CONSTRAINT fk_credenciales_jugador   FOREIGN KEY (id_jugador)          REFERENCES usuarios(id),
    CONSTRAINT fk_credenciales_equipo    FOREIGN KEY (id_equipo)           REFERENCES equipos(id),
    CONSTRAINT fk_credenciales_generador FOREIGN KEY (id_usuario_generador) REFERENCES usuarios(id)
);

CREATE INDEX idx_credenciales_torneo  ON credenciales(id_torneo);
CREATE INDEX idx_credenciales_jugador ON credenciales(id_jugador);
GO

-- RF 8.1 - Planes de alimentacion generados por IA (con historial)
CREATE TABLE planes_alimentacion (
    id                          INT            IDENTITY(1,1) PRIMARY KEY,
    codigo                      VARCHAR(50)    NOT NULL,
    id_jugador                  INT            NOT NULL,
    version                     INT            NOT NULL DEFAULT 1,
    peso_kg                     DECIMAL(5,2),
    altura_cm                   DECIMAL(5,2),
    objetivo_deportivo          VARCHAR(100),
    restricciones_alimentarias  NVARCHAR(MAX),
    id_deporte                  INT,
    calorias_diarias            INT,
    macros                      NVARCHAR(MAX),
    comidas_diarias             NVARCHAR(MAX),
    pdf_url                     NVARCHAR(MAX),
    activo                      BIT            NOT NULL DEFAULT 1,
    fecha_creacion              DATETIME2      NOT NULL DEFAULT GETDATE(),
    fecha_modificacion          DATETIME2      NOT NULL DEFAULT GETDATE(),
    metadata                    NVARCHAR(MAX)  NOT NULL DEFAULT '{}',
    CONSTRAINT uq_planes_alimentacion_codigo   UNIQUE (codigo),
    CONSTRAINT fk_planes_alimentacion_jugador  FOREIGN KEY (id_jugador)  REFERENCES usuarios(id),
    CONSTRAINT fk_planes_alimentacion_deporte  FOREIGN KEY (id_deporte)  REFERENCES deportes(id)
);

CREATE INDEX idx_planes_alimentacion ON planes_alimentacion(id_jugador, activo);
GO

-- RF 8.2 - Rutinas de entrenamiento generadas por IA (con historial)
CREATE TABLE rutinas_entrenamiento (
    id                  INT            IDENTITY(1,1) PRIMARY KEY,
    codigo              VARCHAR(50)    NOT NULL,
    id_jugador          INT            NOT NULL,
    version             INT            NOT NULL DEFAULT 1,
    id_deporte          INT,
    posicion            VARCHAR(50),
    objetivo_deportivo  VARCHAR(100),
    dias_disponibles    INT,
    tiempo_disponible   INT,
    rutina_diaria       NVARCHAR(MAX),
    pdf_url             NVARCHAR(MAX),
    activo              BIT            NOT NULL DEFAULT 1,
    fecha_creacion      DATETIME2      NOT NULL DEFAULT GETDATE(),
    fecha_modificacion  DATETIME2      NOT NULL DEFAULT GETDATE(),
    metadata            NVARCHAR(MAX)  NOT NULL DEFAULT '{}',
    CONSTRAINT uq_rutinas_entrenamiento_codigo   UNIQUE (codigo),
    CONSTRAINT fk_rutinas_entrenamiento_jugador  FOREIGN KEY (id_jugador) REFERENCES usuarios(id),
    CONSTRAINT fk_rutinas_entrenamiento_deporte  FOREIGN KEY (id_deporte) REFERENCES deportes(id)
);

CREATE INDEX idx_rutinas_entrenamiento ON rutinas_entrenamiento(id_jugador, activo);
GO

-- RF 8.3 - Analisis predictivos de rendimiento por jugador
CREATE TABLE analisis_predictivos (
    id                  INT           IDENTITY(1,1) PRIMARY KEY,
    codigo              VARCHAR(50)   NOT NULL,
    id_jugador          INT           NOT NULL,
    id_torneo           INT,
    proyeccion          NVARCHAR(MAX),
    areas_mejora        NVARCHAR(MAX),
    riesgos_lesion      NVARCHAR(MAX),
    metricas_analizadas NVARCHAR(MAX),
    fecha_analisis      DATETIME2     NOT NULL DEFAULT GETDATE(),
    metadata            NVARCHAR(MAX) NOT NULL DEFAULT '{}',
    CONSTRAINT uq_analisis_predictivos_codigo   UNIQUE (codigo),
    CONSTRAINT fk_analisis_predictivos_jugador  FOREIGN KEY (id_jugador) REFERENCES usuarios(id),
    CONSTRAINT fk_analisis_predictivos_torneo   FOREIGN KEY (id_torneo)  REFERENCES torneos(id)
);

CREATE INDEX idx_analisis_predictivos ON analisis_predictivos(id_jugador);
GO

-- RF 10.1, 10.2 - Registro de auditoria de todas las acciones del sistema
CREATE TABLE auditoria_acciones (
    id                  INT           IDENTITY(1,1) PRIMARY KEY,
    codigo              VARCHAR(50)   NOT NULL,
    id_usuario          INT,
    email_usuario       VARCHAR(255),
    tipo_accion         VARCHAR(30)   NOT NULL,
    modulo              VARCHAR(50)   NOT NULL,
    entidad_afectada    VARCHAR(100)  NOT NULL,
    id_entidad          INT,
    datos_anteriores    NVARCHAR(MAX),
    datos_nuevos        NVARCHAR(MAX),
    ip_address          VARCHAR(50),
    user_agent          NVARCHAR(MAX),
    ubicacion           NVARCHAR(MAX),
    fecha_accion        DATETIME2     NOT NULL DEFAULT GETDATE(),
    metadata            NVARCHAR(MAX) NOT NULL DEFAULT '{}',
    CONSTRAINT uq_auditoria_codigo        UNIQUE (codigo),
    CONSTRAINT ck_auditoria_tipo_accion   CHECK (tipo_accion IN ('CREATE','UPDATE','DELETE','LOGIN','LOGOUT','EXPORT','VERIFY','APPROVE','REJECT')),
    CONSTRAINT fk_auditoria_usuario       FOREIGN KEY (id_usuario) REFERENCES usuarios(id)
);

CREATE INDEX idx_auditoria_usuario ON auditoria_acciones(id_usuario);
CREATE INDEX idx_auditoria_fecha   ON auditoria_acciones(fecha_accion);
CREATE INDEX idx_auditoria_modulo  ON auditoria_acciones(modulo);
GO

-- ============================================================
-- CAPA 10: PENALES DETALLE
-- ============================================================

-- RF 4.4 - Detalle de cada cobro de penal en la tanda
CREATE TABLE penales_detalle (
    id              INT       IDENTITY(1,1) PRIMARY KEY,
    codigo          VARCHAR(50) NOT NULL,
    id_tanda        INT       NOT NULL,
    id_equipo       INT       NOT NULL,
    id_jugador      INT       NOT NULL,
    numero_orden    INT       NOT NULL,
    anotado         BIT       NOT NULL,
    resultado       VARCHAR(30),
    fecha_registro  DATETIME2 NOT NULL DEFAULT GETDATE(),
    metadata        NVARCHAR(MAX) NOT NULL DEFAULT '{}',
    CONSTRAINT uq_penales_detalle_codigo   UNIQUE (codigo),
    CONSTRAINT uq_penales_detalle_orden    UNIQUE (id_tanda, id_equipo, numero_orden),
    CONSTRAINT ck_penales_detalle_resultado CHECK (resultado IN ('GOLA','ATAJADO','POSTE','FUERA','DESCALIFICADO') OR resultado IS NULL),
    CONSTRAINT fk_penales_detalle_tanda    FOREIGN KEY (id_tanda)    REFERENCES penales_tanda(id),
    CONSTRAINT fk_penales_detalle_equipo   FOREIGN KEY (id_equipo)   REFERENCES equipos(id),
    CONSTRAINT fk_penales_detalle_jugador  FOREIGN KEY (id_jugador)  REFERENCES usuarios(id)
);

CREATE INDEX idx_penales_detalle ON penales_detalle(id_tanda);
GO

-- ============================================================
-- CAPA FK: FOREIGN KEYS DIFERIDAS POR REFERENCIAS CIRCULARES
-- ============================================================

ALTER TABLE usuarios_roles
    ADD CONSTRAINT fk_usuarios_roles_torneo
    FOREIGN KEY (id_torneo) REFERENCES torneos(id);
GO

ALTER TABLE usuarios_roles
    ADD CONSTRAINT fk_usuarios_roles_equipo
    FOREIGN KEY (id_equipo) REFERENCES equipos(id);
GO

ALTER TABLE roles_permisos
    ADD CONSTRAINT fk_roles_permisos_asignador
    FOREIGN KEY (id_usuario_asignador) REFERENCES usuarios(id);
GO

ALTER TABLE suspensiones
    ADD CONSTRAINT fk_suspensiones_evento
    FOREIGN KEY (id_evento_origen) REFERENCES partidos_eventos(id);
GO

-- ============================================================
-- VISTA: Ayuda para validar jugador en un solo equipo por torneo (RF 3.3)
-- ============================================================
CREATE VIEW v_jugadores_activos_por_torneo AS
SELECT
    je.id_jugador,
    et.id_torneo,
    je.id_equipo,
    je.numero_camiseta,
    je.posicion
FROM jugadores_equipos je
INNER JOIN equipos_torneos et ON et.id_equipo = je.id_equipo
WHERE je.activo = 1
  AND je.estado = 'ACTIVO'
  AND et.activo = 1;
GO

-- ============================================================
-- INDICES ADICIONALES PARA RENDIMIENTO EN CONSULTAS FRECUENTES
-- ============================================================

CREATE INDEX idx_solicitudes_verif_estado ON solicitudes_verificacion(estado);
CREATE INDEX idx_equipos_torneos_grupo    ON equipos_torneos(id_torneo, letra_grupo);
CREATE INDEX idx_partidos_equipos         ON partidos(id_equipo_local, id_equipo_visitante);
CREATE INDEX idx_multas_fecha_limite      ON multas(fecha_limite_pago) WHERE estado = 'PENDIENTE';
CREATE INDEX idx_notificaciones_programadas ON notificaciones(fecha_programada_envio) WHERE enviada = 0;
CREATE INDEX idx_anuncios_programados     ON anuncios(programado_para) WHERE estado = 'PROGRAMADO';
CREATE INDEX idx_planes_alimentacion_hist ON planes_alimentacion(id_jugador, fecha_creacion DESC);
CREATE INDEX idx_rutinas_entrenamiento_hist ON rutinas_entrenamiento(id_jugador, fecha_creacion DESC);
GO

-- ============================================================
-- FIN DEL SCRIPT
-- Total de tablas: 51
-- Total de vistas:  1
-- ============================================================